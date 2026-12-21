<CsTest>
description = "klib dict and pool opcodes"
[expect]
exit = 0
output = ["klib ok"]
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
  idict dict_new "sf"
  dict_set idict, "foo", 123.5
  dict_set idict, "bar", -2.25
  ifoo dict_get idict, "foo"
  ibar dict_get idict, "bar"
  imiss dict_get idict, "missing", -1
  isize dict_size idict
  dict_del idict, "bar"
  isize2 dict_size idict
  iexists dict_exists idict
  dict_free idict, 1

  ipool pool_gen 1, 4
  ipop1 pool_pop ipool
  ipop2 pool_pop ipool
  isizep1 pool_size ipool
  pool_push ipool, 42
  isizep2 pool_size ipool
  ipop3 pool_pop ipool

  if isize == 2 && isize2 == 1 && abs(ifoo - 123.5) < 0.001 && abs(ibar + 2.25) < 0.001 && abs(imiss + 1) < 0.001 && iexists == 1 && isizep1 == 2 && isizep2 == 3 && ipop1 == 1 && ipop2 == 2 && ipop3 == 42 then
    prints "klib ok\n"
  else
    prints "klib FAIL: size=%d/%d foo=%f bar=%f miss=%f exists=%d pool=%d/%d pops=%d,%d,%d\n", isize, isize2, ifoo, ibar, imiss, iexists, isizep1, isizep2, ipop1, ipop2, ipop3
    exitnow(-1)
  endif
  turnoff
endin
</CsInstruments>
<CsScore>
i 1 0 0.1
</CsScore>
</CsoundSynthesizer>
