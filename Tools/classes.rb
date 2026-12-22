require 'stringio'
class Reader < StringIO
  def u1; read(1).unpack1('C'); end
  def u2; read(2).unpack1('n'); end
  def u4; read(4).unpack1('N'); end
  def i4; read(4).unpack1('l>'); end
  def attrs; Array.new(u2){ [@cp[u2],read(u4)] }.to_h; end
  def resolve(i)
    o=@cp[i]
    return o unless o.is_a?(Array)
    t,a,b=o
    case t
    when 7 then resolve(a)
    when 8 then [:str,resolve(a)]
    when 12 then [resolve(a),resolve(b)]
    else [resolve(a),*resolve(b)]
    end
  end
  def parse
    read(8)
    @cp=[nil]
    n=u2
    while @cp.length<n
      t=u1
      @cp << case t
      when 1 then read(u2)
      when 3 then i4
      when 5 then read(8).unpack1('q>')
      when 7,8 then [t,u2]
      when 9..12 then [t,u2,u2]
      else raise t.to_s
      end
      @cp << nil if t==5
    end
    u2
    name=resolve(u2)
    parent=resolve(u2)
    read(2*u2)
    fields=Array.new(u2){[u2,@cp[u2],@cp[u2],attrs]}
    methods=Array.new(u2) do
      flags,key,sig,code=u2,@cp[u2],@cp[u2],attrs['Code']
      next unless code
      r=Reader.new(code)
      stack,locals=r.u2,r.u2
      ins=decode(Reader.new(r.read(r.u4)))
      handlers=Array.new(r.u2){[r.u2,r.u2,r.u2,r.u2]}
      [[name,key,sig],flags,stack,locals,ins,handlers]
    end.compact
    [name,parent,fields,methods]
  end
  def decode(r)
    ins=[]
    until r.eof?
      pc=r.pos
      op=r.u1
      val=case op
      when 16 then r.read(1).unpack1('c')
      when 17 then r.read(2).unpack1('s>')
      when 18 then resolve(r.u1)
      when 19,20,178..184,187,189,192,193 then resolve(r.u2)
      when 185 then v=resolve(r.u2);r.read(2);v
      when 21..25,54..58,169,188 then r.u1
      when 132 then r.read(2).unpack('Cc')
      when 153..168,198,199 then pc+r.read(2).unpack1('s>')
      when 170,171
        r.pos=(r.pos+3)&~3
        d=pc+r.i4
        low=op==170 ? r.i4 : nil
        count=op==170 ? r.i4-low+1 : r.i4
        [d,Array.new(count){|idx|[low ? low+idx : r.i4,pc+r.i4]}]
      when 197 then [resolve(r.u2),r.u1]
      when 196,200,201 then raise 'wide'
      end
      ins << [pc,op,val]
    end
    ins
  end
end
CLASSES=Dir['.build/original/{?,MM}.class'].sort.map{|path|Reader.new(File.binread(path)).parse}
METHODS=CLASSES.flat_map(&:last)
if __FILE__==$0
  refs=[]; ops=[]
  CLASSES.each do |name,parent,fields,methods|
    puts "#{name} < #{parent}"
    File.open(".build/#{name}.txt",'w') do |out|
      methods.each do |key,flags,stack,locals,ins,h|
        out.puts "#{key.join(' ')} #{flags} #{h.inspect}"
        ins.each do |pc,op,v|
          refs<<v if (178..185).include?(op) && !METHODS.any?{|k,*_|k==v}
          ops<<op
          out.puts "  #{pc}: #{op} #{v.inspect}"
        end
      end
    end
  end
  p ops.uniq.sort
  puts refs.uniq.sort.map{|k|k.join(' ')}.reject{|s|s=~/^\w+ [a-z] /}
end
