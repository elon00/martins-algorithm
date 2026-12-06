import LeanVerify.Invariants
namespace LeanVerify
theorem martins_algorithm_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : martins_algorithmExecute st n c sig = none := by
  simp [martins_algorithmExecute, hP]

theorem martins_algorithm_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    martins_algorithmExecute st n c false = none := by
  simp [martins_algorithmExecute]

theorem martins_algorithm_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : martins_algorithmExecute st n c sig = none := by
  unfold martins_algorithmExecute
  rw [hSeen]
  simp
end LeanVerify
