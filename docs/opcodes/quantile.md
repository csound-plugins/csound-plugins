# quantile

## Abstract

Calculate the quantile of a variable number of values or of an array

## Description

`quantile` returns the quantile of its inputs for a probability `kp` between
0 and 1. The inputs are ordered and the result is linearly interpolated
between the two nearest order statistics. Values of `kp` outside the
`[0, 1]` range are clamped to 0 or 1.

The median corresponds to `quantile(0.5, ...)`.

The opcode is available at init time and at performance time.

## Syntax

```csound
iq = quantile(ip, i1, i2, ..., in)
iq = quantile(ip, iarray)
kq = quantile(kp, k1, k2, ..., kn)
kq = quantile(kp, karray)
```

## Arguments

* **ip** / **kp**: the quantile probability, from 0 (minimum) to 1 (maximum)
* **i1, ..., in** / **k1, ..., kn**: a variable number of values (at least one)
* **iarray** / **karray**: a 1D array

## Output

* **iq** / **kq**: the requested quantile of the input values

## Execution Time

* Init
* Performance

## Examples

```csound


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



```

## See Also

* [quantilerank](quantilerank.md)
* [findarray](findarray.md)
* [weightedsum](weightedsum.md)

## Credits

Eduardo Moguillansky, 2026
