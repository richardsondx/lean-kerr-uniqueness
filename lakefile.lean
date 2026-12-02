import Lake
open Lake DSL

package «lean-kerr-uniqueness» where
  version := v!"0.1.0"

require mathlib from git
  "https://github.com/leanprover-community/mathlib4" @ "v4.36.0"

lean_lib KerrUniqueness where
  srcDir := "lean"
