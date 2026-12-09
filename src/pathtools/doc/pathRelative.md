# pathRelative

## Abstract

Returns a path relative to another path

## Description

Returns a relative path to `Spath` from `Sorig`, similar to Python's
`os.path.relpath`. If `Sorig` is omitted, the current working directory is
used as the origin.

Both paths are converted to absolute paths and normalized lexically before
the relative path is calculated. This means that `.`, `..` and repeated path
separators are resolved. The paths do not need to exist, and symbolic links
are not resolved. A leading `~` is not expanded.

!!! note "Current working directory vs script directory"

    The current working directory is the directory in which csound was
    started, not necessarily the directory of the csd being run. To calculate
    a path relative to the script directory, use `scriptDir` as the origin.

## Syntax

    Srel pathRelative Spath
    Srel pathRelative Spath, Sorig

## Arguments

* `Spath`: The path to be made relative
* `Sorig` (optional): The origin path. If omitted, the current working
  directory is used

## Output

* `Srel`: The relative path from `Sorig` to `Spath`

## Execution Time

* Init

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
    prints "%s\n", pathRelative("/a/b/c", "/a/b")
    prints "%s\n", pathRelative("/a/b", "/a/b/c")
    prints "%s\n", pathRelative("/a/b", "/a/b")
    prints "%s\n", pathRelative("foo/bar", "/foo")
    turnoff
endin

</CsInstruments>

<CsScore>

i1 0 1

</CsScore>
</CsoundSynthesizer>

```

## See also

* [pathRelativek](pathRelativek.md)
* [pathAbsolute](pathAbsolute.md)
* [pathJoin](pathJoin.md)
* [scriptDir](scriptDir.md)

## Credits

Csound Plugins contributors, 2026
