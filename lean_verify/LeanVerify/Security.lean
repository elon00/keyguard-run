import LeanVerify.Invariants
namespace LeanVerify
theorem keyguard_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : keyguard_runMint st amt val = none := by
  simp [keyguard_runMint, hLock]

theorem keyguard_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * keyguard_runUnitCostWei) : keyguard_runMint st amt val = none := by
  unfold keyguard_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem keyguard_run_zero_owner_rejected (st : ContractState) :
    keyguard_runAcceptOwner st 0 = none := by
  simp [keyguard_runAcceptOwner]
end LeanVerify
