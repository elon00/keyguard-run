-- Grounded in keyguard-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def keyguard_runUnitCostWei : Nat := 100000
def keyguard_runMaxCap : Nat := 10000
def keyguard_runDecimals : Nat := 18
inductive KeyguardRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
