<CsTest>
description = "zitarev produces a stereo reverberated output"
[expect]
exit = 0
output = ["poodle ok"]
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
  aL, aR zitarev ain, ain, "drywet", -1, "level", 0, "delayms", 20, "decaylow", 1, "decaymid", 1, "hfdamp", 6000, "decaylfx", 200
  kt timeinsts
  kchecked init 0
  if kchecked == 0 && kt > 0.5 then
    kL peak aL
    kR peak aR
    if kL > 0.01 && kR > 0.01 then
      printks "poodle ok (L=%.4f R=%.4f)\n", 0, kL, kR
    else
      printks "poodle FAIL (L=%.4f R=%.4f)\n", 0, kL, kR
      exitnowk(-1)
    endif
    kchecked = 1
  endif
  if kt > 0.8 then
    turnoff
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 1
</CsScore>
</CsoundSynthesizer>
