import LeanVerify.Correctness
namespace LeanVerify
def antigua_barbuda_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (antigua_barbuda_sovereign_aiExecute antigua_barbuda_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : antigua_barbuda_sovereign_aiExecute antigua_barbuda_sovereign_aiInitNode 101 5 false = none := by decide
example : antigua_barbuda_sovereign_aiExecute { antigua_barbuda_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
