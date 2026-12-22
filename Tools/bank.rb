# iOS AVMIDIPlayer requires a bank, unlike its macOS counterpart.
# Generate small periodic instruments and one-shot drums without external samples.
def chunk(tag,data)
  tag+[data.bytesize].pack('V')+data+(data.bytesize.odd? ? "\0" : '')
end
def list(tag,data)
  chunk('LIST',tag+data)
end
def generator(id,n)
  [id,n].pack('vv')
end
def label(name)
  [name].pack('a20')
end
def preset(name,program,bank,bag)
  label(name)+[program,bank,bag,0,0,0].pack('vvvVVV')
end
info=chunk('ifil',[2,1].pack('vv'))+chunk('isng',"EMU8000\0")+chunk('INAM',"Pocket Orchestra\0\0")
phdr=pbag=pgen=inst=ibag=igen=shdr=pcm=''.b
128.times do |i|
  phdr+=preset("Voice #{i}",i,0,i)
  pbag+=[i,0].pack('vv')
  pgen+=generator(41,i/8)
end
phdr+=preset('Drums',0,128,128)+preset('EOP',0,0,129)
pbag+=[128,0,129,0].pack('v*')
pgen+=generator(41,16)+generator(0,0)
rng=Random.new(60)
16.times do |i|
  inst+=label("Family #{i}")+[i].pack('v')
  ibag+=[igen.size/4,0].pack('vv')
  # Timecents: softer attack for strings/pads, quick decay for plucked voices.
  pluck=[0,1,3,4,13,14].include?(i)
  igen+=generator(34,[5,6,11].include?(i) ? -4300 : -9500)
  igen+=generator(36,pluck ? -1050 : -2400)+generator(37,pluck ? 480 : 42)
  igen+=generator(38,-3700)+generator(54,1)+generator(53,i)
  weights=[
    [1,0.44,0.18,0.09],[1,0,0.1,0.35],[1,0.65,0.5,0.25],
    [1,0.5,0.25,0.22,0.12],[1,0.33,0.12],[1,0.6,0.38,0.22,0.15],
    [1,0.23,0.16,0.05],[1,0.7,0.25,0.2,0.17,0.11],[1,0.11,0.39,0.04,0.17],
    [1,0.11],[1,0,0.33,0,0.2,0,0.14],[1,0.25,0.09],[1,0,0.22,0.16],
    [1,0.42,0.32,0.22],[1,0.2,0.44],[1,0.15,0,0.27]
  ][i]
  start=pcm.size/2
  wave=Array.new(100){|n| (weights.each_with_index.sum{|w,k|w*Math.sin(Math::PI*2*n*(k+1)/100)}*11000).round }
  pcm+=(wave*3+Array.new(46,0)).pack('s<*')
  shdr+=label("Wave #{i}")+[start,start+300,start+100,start+200,44000,69,0,0,1].pack('V5Cc vv')
end
inst+=label('Percussion')+[16].pack('v')
[[0,36],[37,40],[41,45],[46,127]].each_with_index do |(lo,hi),i|
  ibag+=[igen.size/4,0].pack('vv')
  igen+=generator(43,lo+256*hi)+generator(38,-2600)+generator(56,0)+generator(53,16+i)
  start=pcm.size/2
  samples=Array.new(11025) do |n|
    t=n/22050.0
    noise=rng.rand*2-1
    value=case i
    when 0 then Math.sin(2*Math::PI*(55*t+2*(1-Math.exp(-45*t))))*Math.exp(-14*t)
    when 1 then (0.65*noise+0.35*Math.sin(2*Math::PI*180*t))*Math.exp(-19*t)
    else noise*Math.exp(-(i==2 ? 48 : 12)*t)*0.45
    end
    (19000*value).round
  end
  pcm+=(samples+Array.new(46,0)).pack('s<*')
  shdr+=label("Drum #{i}")+[start,start+samples.size,start+8,start+samples.size-8,22050,60,0,0,1].pack('V5Cc vv')
end
inst+=label('EOI')+[20].pack('v')
ibag+=[igen.size/4,0].pack('vv')
igen+=generator(0,0)
shdr+=label('EOS')+"\0"*26
pdta={'phdr'=>phdr,'pbag'=>pbag,'pmod'=>"\0"*10,'pgen'=>pgen,'inst'=>inst,'ibag'=>ibag,'imod'=>"\0"*10,'igen'=>igen,'shdr'=>shdr}
bank='sfbk'+list('INFO',info)+list('sdta',chunk('smpl',pcm))+list('pdta',pdta.map{|k,v|chunk(k,v)}.join)
File.binwrite('App/dat/Pocket.sf2',chunk('RIFF',bank))
