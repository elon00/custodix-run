-- Grounded in custodix-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def custodix_runUnitCostWei : Nat := 100000
def custodix_runMaxCap : Nat := 10000
def custodix_runDecimals : Nat := 18
inductive CustodixRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
