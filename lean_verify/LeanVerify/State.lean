import LeanVerify.Types
namespace LeanVerify
structure NodeGuardState where
  paused : Bool
  spent : Nat
  usedNonces : List Nat
  deriving Repr, DecidableEq
end LeanVerify
