<CsoundSynthesizer>
<CsOptions>
--nosound
-m0 -d
</CsOptions>
<CsInstruments>

/*
    quantile - quantile of a variable number of values or an array

    Syntax
    ======

        iq = quantile(ip, i1, i2, ..., in)
        iq = quantile(ip, iarray)
        kq = quantile(kp, k1, k2, ..., kn)
        kq = quantile(kp, karray)

    kp is a value between 0 and 1. The median is quantile(0.5, ...).
*/

sr     = 44100
ksmps  = 64
nchnls = 1
0dbfs  = 1

instr 1
    ; Init-time version
    iq1 = quantile(0.25, 1, 2, 3, 4)
    iarray[] = [4, 8, 1, 10]
    iq2 = quantile(0.75, iarray)
    prints "init quantile: scalar=%f array=%f\n", iq1, iq2

    ; Performance-time version
    kmin = quantile(0, 5, 1, 8, 3)
    kmid = quantile(0.5, 5, 1, 8, 3)
    kmax = quantile(1, 5, 1, 8, 3)
    println "k-rate quantile: min=%f median=%f max=%f", kmin, kmid, kmax

    karray[] = [4, 8, 1, 10]
    kq1 = quantile(0.25, karray)
    kq2 = quantile(0.75, karray)
    println "k-rate array quantile: 25%%=%f, 75%%=%f", kq1, kq2
    turnoff
endin

</CsInstruments>
<CsScore>

i 1 0 0.1

</CsScore>
</CsoundSynthesizer>
