<CsTest>
description = "risset returns the risset root and assets paths"
[expect]
exit = 0
output = ["risset ok"]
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
  Sroot risset "root"
  Sassets risset "assets"
  Sexpected sprintf "%s/assets", Sroot
  if strlen(Sroot) > 0 && strcmp(Sassets, Sexpected) == 0 then
    prints "risset ok (%s)\n", Sroot
  else
    prints "risset FAIL: root='%s' assets='%s' expected='%s'\n", Sroot, Sassets, Sexpected
    exitnow(-1)
  endif
  turnoff
endin
</CsInstruments>
<CsScore>
i 1 0 0.1
</CsScore>
</CsoundSynthesizer>
