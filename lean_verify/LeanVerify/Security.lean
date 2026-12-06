import LeanVerify.Invariants
namespace LeanVerify
theorem brazil_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : brazil_sovereign_aiExecute st n c sig = none := by
  simp [brazil_sovereign_aiExecute, hP]

theorem brazil_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    brazil_sovereign_aiExecute st n c false = none := by
  simp [brazil_sovereign_aiExecute]

theorem brazil_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : brazil_sovereign_aiExecute st n c sig = none := by
  unfold brazil_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
