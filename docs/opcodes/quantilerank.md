# quantilerank

## Abstract

Calculate the quantile rank of a value within an array of values

## Description

`quantilerank` is the inverse of `quantile`: given a value `k` and an array
of values, it returns the probability `p` in `[0, 1]` corresponding to that
value within the distribution. Results are computed by linear interpolation
between sorted order statistics, consistent with `quantile`.

Values below the minimum return 0 and values above the maximum return 1.
When a value appears multiple times, the midpoint of the corresponding
order-statistic range is returned.

The opcode is available at init time and at performance time.

## Syntax

```csound
irank = quantilerank(ival, ivalues[])
krank = quantilerank(kval, ivalues[])
krank = quantilerank(kval, kvalues[])
```

## Arguments

* **ival** / **kval**: the value whose rank is queried
* **ivalues** / **kvalues**: a 1D array forming the distribution

## Output

* **irank** / **krank**: the quantile rank in the range 0 to 1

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



```

## See Also

* [quantile](quantile.md)
* [findarray](findarray.md)

## Credits

Eduardo Moguillansky, 2026
