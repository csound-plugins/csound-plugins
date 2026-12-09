<CsoundSynthesizer>
<CsOptions>
--nosound
</CsOptions>

<CsInstruments>
sr     = 44100
ksmps  = 64
nchnls = 2
0dbfs  = 1

instr 1
    k init 0
    k = k + 1
    Spath sprintfk "/a/b/%d", int(k / 10)
    Srel pathRelativek Spath, "/a"
    printks "Spath: \"%s\", relative: \"%s\"\n", 0.5, Spath, Srel
    turnoff
endin

</CsInstruments>

<CsScore>

i1 0 1

</CsScore>
</CsoundSynthesizer>
