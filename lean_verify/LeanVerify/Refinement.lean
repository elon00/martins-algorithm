import LeanVerify.Correctness
namespace LeanVerify
def martins_algorithmInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (martins_algorithmExecute martins_algorithmInitNode 101 5 true).isSome = true := by decide
example : martins_algorithmExecute martins_algorithmInitNode 101 5 false = none := by decide
example : martins_algorithmExecute { martins_algorithmInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
