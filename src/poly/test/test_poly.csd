<CsTest>
description = "poly creates parallel instances of a built-in opcode"
[expect]
exit = 0
output = ["poly ok"]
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
  kFreqs[] fillarray 1, 2
  kOut[] poly 2, "lfo", 0.5, kFreqs
  kRef0 lfo 0.5, 1
  kRef1 lfo 0.5, 2
  kt timeinsts
  kchecked init 0
  if kchecked == 0 && kt > 0.5 then
    kd0 = abs(kOut[0] - kRef0)
    kd1 = abs(kOut[1] - kRef1)
    if lenarray(kOut) == 2 && kd0 < 0.000001 && kd1 < 0.000001 then
      printks "poly ok (out0=%.4f out1=%.4f)\n", 0, kOut[0], kOut[1]
    else
      printks "poly FAIL (len=%d d0=%f d1=%f)\n", 0, lenarray(kOut), kd0, kd1
      exitnowk(-1)
    endif
    kchecked = 1
  endif
  if kt > 0.6 then
    turnoff
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 0.7
</CsScore>
</CsoundSynthesizer>
