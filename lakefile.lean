import Lake
open Lake DSL

package lean_otter where

lean_lib LeanOtter where

target c_lib pkg : System.FilePath := Job.async do
  let leanInstall ← getLeanInstall
  let leanInclude := leanInstall.includeDir
  proc {
    cmd := "make",
    args := #[
      "-C", (pkg.dir / "source").toString,
      "libotter.a",
      s!"CFLAGS=-O -DTP_NAMES -DTP_SIGNAL -DTP_FORK -DTP_RUSAGE -I{leanInclude}"
    ]
  }
  return pkg.dir / "source" / "libotter.a"

@[default_target]
lean_exe otter where
  root := `Main
  extraDepTargets := #[`c_lib]
  moreLinkArgs := #["source/libotter.a"]
