import LeanVerify.Invariants
namespace LeanVerify
theorem sahakarchain_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : sahakarchain_aiExecute st n c sig = none := by
  simp [sahakarchain_aiExecute, hP]

theorem sahakarchain_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    sahakarchain_aiExecute st n c false = none := by
  simp [sahakarchain_aiExecute]

theorem sahakarchain_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : sahakarchain_aiExecute st n c sig = none := by
  unfold sahakarchain_aiExecute
  rw [hSeen]
  simp
end LeanVerify
