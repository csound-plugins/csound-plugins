<CsTest>
description = "else opcodes frac2int and linexp"
[expect]
exit = 0
output = ["else ok"]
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
  i45 frac2int 1.45, 100
  i13 frac2int 0.134, 100
  iy linexp 2, 2, 1, 3, 0, 10
  if i45 == 45 && i13 == 13 && abs(iy - 2.5) < 0.0001 then
    prints "else ok\n"
  else
    prints "else FAIL: i45=%d i13=%d iy=%f\n", i45, i13, iy
    exitnow(-1)
  endif
  turnoff
endin
</CsInstruments>
<CsScore>
i 1 0 0.1
</CsScore>
</CsoundSynthesizer>
