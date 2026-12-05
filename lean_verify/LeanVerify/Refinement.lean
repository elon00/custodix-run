import LeanVerify.Correctness
namespace LeanVerify
def custodix_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (custodix_runMint custodix_runInit 2 (2 * custodix_runUnitCostWei)).isSome = true := by decide
example : custodix_runMint { custodix_runInit with locked := 2 } 1 custodix_runUnitCostWei = none := by decide
example : custodix_runAcceptOwner custodix_runInit 0 = none := by decide
end LeanVerify
