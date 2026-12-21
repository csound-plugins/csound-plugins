<CsTest>
description = "filereadmeta reads metadata from a sound file"
[expect]
exit = 0
output = ["sndmeta ok"]
</CsTest>
<CsoundSynthesizer>
<CsOptions>
-n -d -m0
</CsOptions>
<CsInstruments>
sr = 44100
ksmps = 64
nchnls = 1
0dbfs = 1

instr 1
  Sfile = "src/sndmeta/test/sfwithmeta.flac"
  ifile filevalid Sfile
  if ifile == 0 then
    Sfile = "sfwithmeta.flac"
  endif
  Stitle filereadmeta Sfile, "title"
  Sartist filereadmeta Sfile, "artist"
  Scomment filereadmeta Sfile, "comment"
  Skeys[], Svalues[] filereadmeta Sfile
  if strcmp(Stitle, "mytitle") == 0 && strcmp(Sartist, "ich") == 0 && strcmp(Scomment, "foo: \"1 2 3\", bar: \"4 5 6\"") == 0 && lenarray(Skeys) == 3 && lenarray(Svalues) == 3 then
    prints "sndmeta ok\n"
  else
    prints "sndmeta FAIL: title='%s' artist='%s' comment='%s' keys=%d values=%d\n", Stitle, Sartist, Scomment, lenarray(Skeys), lenarray(Svalues)
    exitnow(-1)
  endif
  turnoff
endin
</CsInstruments>
<CsScore>
i 1 0 0.1
</CsScore>
</CsoundSynthesizer>
