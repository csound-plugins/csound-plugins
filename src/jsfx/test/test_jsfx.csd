<CsTest>
description = "tubeharmonics adds distortion to the input signal"
[expect]
exit = 0
output = ["jsfx ok"]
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
  ain oscili 0.5, 440
  aout tubeharmonics ain, 0.5, 0.5, 0.1, 0, 0, 0
  adiff = aout - ain
  kt timeinsts
  kchecked init 0
  if kchecked == 0 && kt > 0.25 then
    kin peak ain
    kout peak aout
    kdiff peak adiff
    if kout > 0.05 && kdiff > 0.01 then
      printks "jsfx ok (in=%.4f out=%.4f diff=%.4f)\n", 0, kin, kout, kdiff
    else
      printks "jsfx FAIL (in=%.4f out=%.4f diff=%.4f)\n", 0, kin, kout, kdiff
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
