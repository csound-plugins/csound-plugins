<CsTest>
description = "pathtools path and string opcodes"
[expect]
exit = 0
output = ["pathtools ok"]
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
  Sparts[] strsplit "This;is;a;string!", ";"
  Sjoined strjoin "--", Sparts
  Sdir, Sbase pathSplit "/home/bar/filename.ext"
  SjoinedPath pathJoin Sdir, Sbase
  Splatform sysPlatform
  Srel pathRelative "/a/b/c", "/a/b"
  Sabs pathAbsolute "foo/bar.ext"
  if lenarray(Sparts) == 4 && strcmp(Sparts[0], "This") == 0 && strcmp(Sparts[3], "string!") == 0 && strcmp(Sjoined, "This--is--a--string!") == 0 && strcmp(Sdir, "/home/bar") == 0 && strcmp(Sbase, "filename.ext") == 0 && strcmp(SjoinedPath, "/home/bar/filename.ext") == 0 && strlen(Splatform) > 0 && strcmp(Srel, "c") == 0 && strlen(Sabs) > 0 then
    prints "pathtools ok\n"
  else
    prints "pathtools FAIL: joined='%s' dir='%s' base='%s' path='%s' platform='%s' rel='%s' abs='%s'\n", Sjoined, Sdir, Sbase, SjoinedPath, Splatform, Srel, Sabs
    exitnow(-1)
  endif
  turnoff
endin
</CsInstruments>
<CsScore>
i 1 0 0.1
</CsScore>
</CsoundSynthesizer>
