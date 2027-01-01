<CsoundSynthesizer>
<CsOptions>
--nosound
-m0 -d
</CsOptions>
<CsInstruments>

/*
    quantilerank - quantile rank of a value within a distribution

    Syntax
    ======

        irank = quantilerank(ival, ivalues[])
        krank = quantilerank(kval, ivalues[])
        krank = quantilerank(kval, kvalues[])
*/

sr     = 44100
ksmps  = 64
nchnls = 1
0dbfs  = 1

instr 1
    ; Init-time version
    ivals[] = [1, 2, 3, 4]
    ir1 = quantilerank(2, ivals)
    ir2 = quantilerank(2.5, ivals)
    prints "init quantilerank: value 2=%f value 2.5=%f\n", ir1, ir2

    ; Performance-time versions
    kval = 3
    krank_i = quantilerank(kval, ivals)
    kvals[] = [1, 2, 3, 4]
    krank_k = quantilerank(kval, kvals)
    println "k-rate quantilerank: i-array=%f k-array=%f", krank_i, krank_k
    turnoff
endin

</CsInstruments>
<CsScore>

i 1 0 0.1

</CsScore>
</CsoundSynthesizer>
