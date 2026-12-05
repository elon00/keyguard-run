import LeanVerify.Correctness
namespace LeanVerify
def keyguard_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (keyguard_runMint keyguard_runInit 2 (2 * keyguard_runUnitCostWei)).isSome = true := by decide
example : keyguard_runMint { keyguard_runInit with locked := 2 } 1 keyguard_runUnitCostWei = none := by decide
example : keyguard_runAcceptOwner keyguard_runInit 0 = none := by decide
end LeanVerify
