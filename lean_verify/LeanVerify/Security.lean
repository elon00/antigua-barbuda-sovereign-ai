import LeanVerify.Invariants
namespace LeanVerify
theorem antigua_barbuda_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : antigua_barbuda_sovereign_aiExecute st n c sig = none := by
  simp [antigua_barbuda_sovereign_aiExecute, hP]

theorem antigua_barbuda_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    antigua_barbuda_sovereign_aiExecute st n c false = none := by
  simp [antigua_barbuda_sovereign_aiExecute]

theorem antigua_barbuda_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : antigua_barbuda_sovereign_aiExecute st n c sig = none := by
  unfold antigua_barbuda_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
