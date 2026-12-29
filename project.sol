#!/usr/bin/env sol

C = use "sol/lib/project".

build u =
  C.setup Unit;
  extra = [];
  print (C.command (["fpr","build","src/inventory.fpr","-o","build/inventory"] + extra)) >>
  Unit.

start arguments =
  build Unit >>
  C.live (["./build/inventory"] + arguments).

>! case args Unit of
    ["build"] -> build Unit
  | "run" :: arguments -> _ = start arguments; Unit
  | ["test"] -> _ = build Unit; print (C.command ["sol","tests/check.sol"])
  | other -> print "Usage: sol project.sol build | run [application flags] | test".
