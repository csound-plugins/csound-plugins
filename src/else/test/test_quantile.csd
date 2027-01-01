<CsTest>
description = "else quantile opcode with scalar varargs and arrays"
[expect]
exit = 0
output = ["quantile ok"]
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
    k1 quantile 0.5, 5, 1, 3
    k2 quantile 0.5, 1, 2, 3, 4
    k3 quantile 0, 1, 2, 3, 4
    k4 quantile 1, 1, 2, 3, 4
    k5 quantile 0.25, 1, 2, 3, 4
    k6 quantile 0.75, 1, 2, 3, 4
    k7 quantile 0.5, 10

    karr[] fillarray 4, 8, 1, 10
    k8 quantile 0.5, karr
    k9 quantile 0.25, karr
    iarr[] fillarray 4, 8, 1, 10
    k10 quantile 0.75, iarr

    kf1 = quantile(0.5, 1, 2, 3, 4)
    kf2 = quantile(0.5, karr)
    kmin quantile -0.5, 1, 2, 3
    kmax quantile 1.5, 1, 2, 3

    iq1 quantile 0.5, 1, 2, 3, 4
    iq2 quantile 0.25, 1, 2, 3, 4
    iq3 quantile 0.75, iarr
    iq4 quantile 0.5, 10
    iqf1 = quantile(0.5, 1, 2, 3, 4)
    iqf2 = quantile(0.25, iarr)

    k1v = abs(k1 - 3)
    k2v = abs(k2 - 2.5)
    k3v = abs(k3 - 1)
    k4v = abs(k4 - 4)
    k5v = abs(k5 - 1.75)
    k6v = abs(k6 - 3.25)
    k7v = abs(k7 - 10)
    k8v = abs(k8 - 6)
    k9v = abs(k9 - 3.25)
    k10v = abs(k10 - 8.5)
    kf1v = abs(kf1 - 2.5)
    kf2v = abs(kf2 - 6)
    kminv = abs(kmin - 1)
    kmaxv = abs(kmax - 3)
    iq1v = abs(iq1 - 2.5)
    iq2v = abs(iq2 - 1.75)
    iq3v = abs(iq3 - 8.5)
    iq4v = abs(iq4 - 10)
    iqf1v = abs(iqf1 - 2.5)
    iqf2v = abs(iqf2 - 3.25)

    if k1v + k2v + k3v + k4v + k5v + k6v + k7v + k8v + k9v + k10v + kf1v + kf2v + kminv + kmaxv + iq1v + iq2v + iq3v + iq4v + iqf1v + iqf2v < 0.000001 then
        println "quantile ok"
    else
        println "quantile FAIL: %f %f %f %f %f %f %f %f %f %f %f %f %f %f %f %f %f %f %f %f", \
            k1v, k2v, k3v, k4v, k5v, k6v, k7v, k8v, k9v, k10v, kf1v, kf2v, kminv, kmaxv, \
            iq1v, iq2v, iq3v, iq4v, iqf1v, iqf2v
    endif
    turnoff
endin
</CsInstruments>
<CsScore>
i 1 0 0.1
</CsScore>
</CsoundSynthesizer>
