<CsTest>
description = "pyin tracks the pitch of a 440 Hz tone with vibrato"
[expect]
exit = 0
output = ["pyin ok"]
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
  kvib oscili 1, 5
  kfreq = 440 * (1 + 0.01 * kvib)
  asig oscili 0.5, kfreq
  kpitch, kconf, kvoiced pyin asig, "framesize", 2048, "hop", 512, "fmin", 200, "fmax", 800
  kt timeinsts
  kchecked init 0
  if kchecked == 0 && kt > 1.5 then
    if abs(kpitch - 440) < 15 && kconf > 0.8 && kvoiced == 1 then
      printks "pyin ok (freq=%.1f conf=%.2f voiced=%d)\n", 0, kpitch, kconf, kvoiced
    else
      printks "pyin FAIL (freq=%.1f conf=%.2f voiced=%d)\n", 0, kpitch, kconf, kvoiced
      exitnowk(-1)
    endif
    kchecked = 1
  endif
  if kt > 2 then
    turnoff
  endif
endin
</CsInstruments>
<CsScore>
i 1 0 2.5
</CsScore>
</CsoundSynthesizer>
