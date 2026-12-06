import LeanVerify.Security
namespace LeanVerify
theorem martins_algorithm_exec_preserves_quota (st st' : NodeGuardState) (n c : Nat) (sig : Bool)
    (hOk : martins_algorithmExecute st n c sig = some st') :
    martins_algorithmWithinQuota st' ∧ st'.spent = st.spent + c := by
  unfold martins_algorithmExecute at hOk
  split at hOk
  · contradiction
  · rename_i hCond
    simp only [Bool.or_eq_true, Bool.not_eq_true', decide_eq_true_eq, not_or] at hCond
    injection hOk with hEq
    subst hEq
    exact ⟨Nat.le_of_not_lt hCond.2, rfl⟩
end LeanVerify
