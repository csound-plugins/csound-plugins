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
    prints "pathRelative(\"/a/b/c\", \"/a/b\") = %s\n", pathRelative("/a/b/c", "/a/b")
    prints "pathRelative(\"/a/b\", \"/a/b/c\") = %s\n", pathRelative("/a/b", "/a/b/c")
    prints "pathRelative(\"/a/b\", \"/a/b\") = %s\n", pathRelative("/a/b", "/a/b")
    prints "pathRelative(\"foo/bar\", \"/foo\") = %s\n", pathRelative("foo/bar", "/foo")
    prints "pathRelative(\"foo/bar\") = %s\n", pathRelative("foo/bar")
    prints "pathRelative(\"/a/myfile\", \"/a/b/c\") = %s\n", pathRelative("/a/myfile", "/a/b/c")
    turnoff
endin

</CsInstruments>

<CsScore>

i1 0 1

</CsScore>
</CsoundSynthesizer>
