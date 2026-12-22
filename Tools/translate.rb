# Lower CLDC methods to native Swift. Stack depth is resolved at generation
# time, so operands become Swift locals, not a bytecode loop in the app.
require_relative 'classes'

METHOD_NAMES = {}
FIELDS = {}
GAME = METHODS.reject do |(owner, method, _), *rest|
  (owner == 'MM' && %w[startApp pauseApp].include?(method)) || method == 'run'
end
GAME.each_with_index do |((owner, method, sig), *rest), i|
  METHOD_NAMES[[owner, method, sig]] = "game_#{owner}_#{method.delete('<>')}_#{i}"
end
CLASSES.each do |owner, _, fields, _|
  fields.each { |_, name, sig, _| FIELDS[[owner, name, sig]] = FIELDS.size }
end

def params(sig)
  sig.split(')')[0].scan(/\[*(?:L[^;]+;|[BCISZJ])/)
end

def constant(ins)
  return unless ins
  _, op, v = ins
  case op
  when 2..8 then op - 3
  when 16..19 then v if v.is_a?(Integer)
  end
end

# Collapse the compiler's repeated dup/index/value/store sequences into
# literals. Never combine across a branch or exception boundary.
def fold_arrays(ins, labels)
  result = []
  i = 0
  while i < ins.size
    n = constant(ins[i])
    if n && n > 0 && ins[i+1][1] == 188
      values = []
      n.times do |idx|
        a,b,c,d = ins[i+2+idx*4,4]
        break unless d && a[1] == 89 && constant(b) == idx && constant(c) && [79,84,86].include?(d[1])
        values << constant(c)
      end
      if values.size == n && ins[i+1,1+4*n].none? { |pc,*_| labels[pc] }
        result << [ins[i][0], :literal, [values, ins[i+1][2]]]
        i += 2+4*n
        next
      end
    end
    result << ins[i]
    i += 1
  end
  result
end

def destinations(op, v)
  case op
  when 153..167,198,199 then [v]
  when 170,171 then [v.first] + v.last.map(&:last)
  else []
  end
end

def emit_method(out, key, flags, stack, locals, ins, handlers)
  owner, method, sig = key
  # The rest of destroyApp launches the retired ad SDK.
  if owner == 'MM' && method == 'destroyApp'
    ins = ins.take_while { |pc,*_| pc < 19 } + [[19,177,nil]]
  end
  labels = {0=>true}
  ins.each { |_,op,v| destinations(op,v).each { |x| labels[x] = true } }
  handlers.each { |a,b,d,_| labels[a] = labels[b] = labels[d] = true }
  ins = fold_arrays(ins, labels)
  blocks = ins.slice_before { |pc,*_| labels[pc] }.to_a
  indexed = blocks.map.with_index { |block,i| [block[0][0], i] }.to_h
  slot = 0
  args = ((flags & 8 == 0 ? ['this'] : []) + params(sig)).map do |type|
    name = "a#{slot}"
    slot += type == 'J' ? 2 : 1
    name
  end
  # Use a work list so back edges and branches that join mid-expression
  # agree on the same registers. Each handler receives one exception slot.
  pending = [[0,0]] + handlers.map { |h| [h[2],1] }
  depths, code = {}, {}
  until pending.empty?
    start, depth = pending.pop
    if depths.key?(start)
      raise "Inconsistent stack at #{key}:#{start}" unless depths[start] == depth
      next
    end
    depths[start] = depth
    index = indexed.fetch(start)
    lines = code[start] = []
    push = lambda do |expr|
      lines << "s#{depth} = #{expr}"
      depth += 1
      raise 'stack overflow' if depth > stack
    end
    pop = lambda do
      depth -= 1
      raise "stack underflow at #{key}:#{start}" if depth < 0
      "s#{depth}"
    end
    ended = false
    blocks[index].each do |pc,op,v|
      raise "unreachable instruction at #{key}:#{pc}" if ended
      case op
      when 0,133,192 then next
      when :literal then push.call("values([#{v[0].join(', ')}], #{v[1]==8 ? '"[B"' : '"array"'})")
      when 1 then push.call('0')
      when 2..8 then push.call(op-3)
      when 9,10 then push.call(op-9)
      when 16..20 then push.call(v.is_a?(Array) ? "string(#{v[1].dump})" : v)
      when 21,25,26..31,42..45 then push.call("l#{v || (op-26)%4}")
      when 46,50,51,53
        i,ref = pop.call,pop.call
        push.call("try element(#{ref}, #{i})")
      when 54,58,59..62,64,75..78 then lines << "l#{v || (op-59)%4} = #{pop.call}"
      when 79,83,84,86
        value,i,ref = pop.call,pop.call,pop.call
        value = "narrow#{op==84 ? 8 : 16}(#{value})" if [84,86].include?(op)
        lines << "try store(#{ref}, #{i}, #{value})"
      when 87 then pop.call
      when 89 then push.call("s#{depth-1}")
      when 91
        x,y,z = pop.call,pop.call,pop.call
        lines << "(#{z}, #{y}, #{x}, s#{depth+3}) = (#{x}, #{z}, #{y}, #{x})"
        depth += 4
      when 92 then 2.times { push.call("s#{depth-2}") }
      when 96,97,100,101,104,108,112,120,122,126,128,130
        b,a = pop.call,pop.call
        operator = {96=>'&+',97=>'&+',100=>'&-',101=>'&-',104=>'&*',108=>'/',112=>'%',120=>'&<<',122=>'&>>',126=>'&',128=>'|',130=>'^'}.fetch(op)
        b = "(try divisor(#{b}))" if [108,112].include?(op)
        b = "(#{b} & 31)" if [120,122].include?(op)
        expr = "#{a} #{operator} #{b}"
        push.call([97,101].include?(op) ? expr : "narrow32(#{expr})")
      when 116 then push.call("narrow32(0 &- #{pop.call})")
      when 132 then lines << "l#{v[0]} = narrow32(l#{v[0]} &+ (#{v[1]}))"
      when 136,145..147 then push.call("#{ {136=>'narrow32',145=>'narrow8',146=>'unsigned16',147=>'narrow16'}[op]}(#{pop.call})")
      when 148
        b,a = pop.call,pop.call
        push.call("#{a} == #{b} ? 0 : (#{a} > #{b} ? 1 : -1)")
      when 153..165,198,199
        binary = (159..165).include?(op)
        b = binary ? pop.call : '0'
        a = pop.call
        operator = %w[== != < >= > <= ==][op-(binary ? 159 : op>=198 ? 198 : 153)]
        lines << "if #{a} #{operator} #{b} { pc = #{v}; continue }"
      when 167
        lines << "pc = #{v}; continue"
        ended = true
      when 170,171
        lines << "switch #{pop.call} {"
        v.last.group_by(&:last).each { |d,pairs| lines << "case #{pairs.map(&:first).join(', ')}: pc = #{d}" }
        lines << "default: pc = #{v.first}" << "}" << "continue"
        ended = true
      when 172,176,177
        lines << (op==177 ? 'return 0' : "return #{pop.call}")
        ended = true
      when 178..181
        field = FIELDS.fetch(v)
        case op
        when 178 then push.call("globals[#{field}]")
        when 179 then lines << "globals[#{field}] = #{pop.call}"
        when 180 then push.call("try object(#{pop.call}).fields[#{field}] ?? 0")
        when 181
          value,ref = pop.call,pop.call
          lines << "try object(#{ref}).fields[#{field}] = #{value}"
        end
      when 182..185
        cls,name,desc = v
        count = params(desc).length + (op==184 ? 0 : 1)
        arguments = Array.new(count) { pop.call }.reverse
        target = METHOD_NAMES[v]
        if (cls=='j' && !target) || (cls.end_with?('/Canvas') && name.start_with?('key'))
          target = METHOD_NAMES.fetch(['d',name,desc])
        end
        if target
          call = "try #{target}(#{arguments.join(', ')})"
        else
          receiver = op==184 ? 'nil' : arguments.shift
          call = "try midp(#{cls.split('/').last.dump}, #{name.dump}, #{desc.dump}, #{receiver}, [#{arguments.join(', ')}])"
        end
        desc.end_with?('V') ? lines << call : push.call(call)
      when 187 then push.call("make(#{v.split('/').last.dump})")
      when 188,189 then push.call("try array(#{pop.call}, #{v==8 ? '"[B"' : '"array"'})")
      when 190 then push.call("try object(#{pop.call}).data.count")
      when 191
        lines << 'throw Fault.game'
        ended = true
      when 193 then push.call("isType(#{pop.call}, #{v.split('/').last.dump})")
      when 197
        raise unless v.last == 2
        cols,rows = pop.call,pop.call
        push.call("try matrix(#{rows}, #{cols}, #{v.first=='[[B' ? '"[B"' : '"array"'})")
      else raise op.to_s
      end
      destinations(op,v).each { |dest| pending << [dest,depth] }
    end
    unless ended
      next_pc = blocks.fetch(index+1)[0][0]
      pending << [next_pc,depth]
      lines << "pc = #{next_pc}; continue"
    end
  end
  out.puts "\n    // #{key.join(' ')}", "    @discardableResult func #{METHOD_NAMES[key]}(#{args.map{|a|"_ #{a}: Int"}.join(', ')}) throws -> Int {"
  # Ignore stores to dead locals left by the obfuscator. Preserve the
  # preceding evaluation, which may call a method or throw.
  %w[l s].each do |prefix|
    reads = code.values.flatten.flat_map { |line| line.sub(/^[ls]\d+ = /, '').scan(/\b[ls]\d+\b/) }.uniq
    code.each_value do |lines|
      lines.reject! { |line| line =~ /^(#{prefix}\d+) = s\d+$/ && !reads.include?($1) }
    end
  end
  body = code.values.flatten.join("\n")
  body.scan(/\b[sl]\d+\b/).uniq.sort.each do |var|
    arg = var.sub(/^l/,'a')
    init = args.include?(arg) ? arg : '0'
    mutable = body.match?(/^#{var} = /) || body.match?(/^\([^)]*\b#{var}\b[^)]*\) = /)
    out.puts "        #{mutable ? 'var' : 'let'} #{var} = #{init}"
  end
  if code.size == 1 && handlers.empty?
    code[0].each { |line| out.puts "        #{line}" }
  else
    out.puts '        var pc = 0', '        while true {'
    out.puts '            do {' unless handlers.empty?
    out.puts '            switch pc {'
    code.sort.each do |pc,lines|
      out.puts "            case #{pc}:"
      lines.each { |line| out.puts "                #{line}" }
    end
    out.puts '            default: throw Fault.game', '            }'
    unless handlers.empty?
      out.puts '            } catch {', '                s0 = 0'
      handlers.each { |a,b,d,_| out.puts "                if pc >= #{a} && pc < #{b} { pc = #{d}; continue }" }
      out.puts '                throw error', '            }'
    end
    out.puts '        }'
  end
  out.puts '    }'
end

File.open('App/Game.swift','w') do |out|
  out.puts '// Generated by Tools/translate.rb from build 1.9.2. Do not edit.', 'extension Game {'
  out.puts "    static let fieldCount = #{FIELDS.size}"
  {'canvas'=>%w[MM a Ld;], 'running'=>%w[d r Z], 'gameState'=>%w[d e B], 'busy'=>%w[d d Z], 'quitting'=>%w[d n Z], 'cash'=>%w[d q I]}.each do |n,k|
    slot = FIELDS.fetch(k)
    out.puts "    var #{n}: Int { get { globals[#{slot}] } set { globals[#{slot}] = newValue } }"
  end
  out.puts '    func initializeGame() throws {'
  %w[MM j d g b c e f h].each { |c| out.puts "        try #{METHOD_NAMES.fetch([c,'<clinit>','()V'])}()" }
  out.puts '    }'
  {'destroyGame'=>%w[MM destroyApp (Z)V], 'startGame'=>%w[MM startMainApp ()V],
   'updateGame'=>%w[d b (J)V], 'drawGame'=>%w[j g ()V], 'press'=>%w[j pointerPressed (II)V],
   'releaseTouch'=>%w[j pointerReleased (II)V], 'keyDown'=>%w[d keyPressed (I)V],
   'keyUp'=>%w[d keyReleased (I)V], 'pauseGame'=>%w[MM pauseMainApp ()V],
   'saveProgress'=>%w[f c ()V], 'loadProgress'=>%w[f b ()V]}.each do |n,k|
    METHOD_NAMES.fetch(k)
    METHOD_NAMES[k] = n
  end
  GAME.each { |entry| emit_method(out, *entry) }
  out.puts '}'
end
