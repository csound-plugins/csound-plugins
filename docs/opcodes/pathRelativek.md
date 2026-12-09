# pathRelativek

## Abstract

Returns a path relative to another path at performance time

## Description

Returns a relative path to `Spath` from `Sorig`, similar to Python's
`os.path.relpath`. If `Sorig` is omitted, the current working directory is
used as the origin.

The opcode runs at init and then at performance time, but recalculates the
result only when `Spath` or `Sorig` changes. See [pathRelative](pathRelative.md)
for the init-only version.

Both paths are converted to absolute paths and normalized lexically before
the relative path is calculated. This means that `.`, `..` and repeated path
separators are resolved. The paths do not need to exist, and symbolic links
are not resolved. A leading `~` is not expanded.

## Syntax

    Srel pathRelativek Spath
    Srel pathRelativek Spath, Sorig

## Arguments

* `Spath`: The path to be made relative
* `Sorig` (optional): The origin path. If omitted, the current working
  directory is used

## Output

* `Srel`: The relative path from `Sorig` to `Spath`

## Execution Time

* Init
* Performance (only when the arguments change)

## Examples

```csound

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
    printks "Spath: %s, relative: %s\n", 0.5, Spath, Srel
    turnoff
endin

</CsInstruments>

<CsScore>

i1 0 1

</CsScore>
</CsoundSynthesizer>

```

## See also

* [pathRelative](pathRelative.md)
* [pathAbsolute](pathAbsolute.md)
* [pathJoin](pathJoin.md)
* [scriptDir](scriptDir.md)

## Credits

Csound Plugins contributors, 2026
