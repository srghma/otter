@[extern "lean_otter_main"]
opaque otterMain (argc : UInt32) (argv : List String) : IO UInt32

def runOtter (args : List String) : IO UInt32 := do
  otterMain (args.length.toUInt32 + 1) ("otter" :: args)
