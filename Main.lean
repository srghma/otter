import LeanOtter.Basic

def main (args : List String) : IO Unit := do
  let rc ← runOtter args
  if rc != 0 then
    IO.Process.exit rc.toUInt8
