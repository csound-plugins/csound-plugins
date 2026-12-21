<CsTest>
description = "beosc generates a unit-amplitude sine wave"
[expect]
exit = 0
output = ["beosc ok"]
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
  aout beosc 440, 0, -1, 0, 0
  kt timeinsts
  kchecked init 0
  if kchecked == 0 && kt > 0.25 then
    kpeak peak aout
    if kpeak > 0.95 && kpeak < 1.05 then
      printks "beosc ok (peak=%.4f)\n", 0, kpeak
    else
      printks "beosc FAIL (peak=%.4f)\n", 0, kpeak
      exitnowk(-1)
    endif
    kchecked = 1
  endif
  if kt > 0.5 then
    turnoff
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 0.6
</CsScore>
</CsoundSynthesizer>
