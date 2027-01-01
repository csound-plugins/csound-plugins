<CsTest>
description = "else quantilerank opcode with init-time and k-rate arrays"
[expect]
exit = 0
output = ["quantilerank ok"]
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
    ivals[] fillarray 1, 2, 3, 4
    ir1 = quantilerank(1, ivals)
    ir2 = quantilerank(2, ivals)
    ir3 = quantilerank(2.5, ivals)
    ir4 = quantilerank(4, ivals)
    ir5 = quantilerank(10, ivals)
    idup[] fillarray 1, 2, 2, 3
    ir6 = quantilerank(2, idup)

    kval = 2
    karr[] fillarray 1, 2, 3, 4
    kr1 = quantilerank(kval, ivals)
    kr2 = quantilerank(2.5, karr)
    kr3 = quantilerank(10, karr)

    ir1v = abs(ir1 - 0)
    ir2v = abs(ir2 - 0.333333333333)
    ir3v = abs(ir3 - 0.5)
    ir4v = abs(ir4 - 1)
    ir5v = abs(ir5 - 1)
    ir6v = abs(ir6 - 0.5)
    kr1v = abs(kr1 - 0.333333333333)
    kr2v = abs(kr2 - 0.5)
    kr3v = abs(kr3 - 1)

    if ir1v + ir2v + ir3v + ir4v + ir5v + ir6v + kr1v + kr2v + kr3v < 0.000001 then
        println "quantilerank ok"
    else
        println "quantilerank FAIL: %f %f %f %f %f %f %f %f %f", \
            ir1v, ir2v, ir3v, ir4v, ir5v, ir6v, kr1v, kr2v, kr3v
    endif
    turnoff
endin
</CsInstruments>
<CsScore>
i 1 0 0.1
</CsScore>
</CsoundSynthesizer>
