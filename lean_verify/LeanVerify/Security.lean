import LeanVerify.Invariants
namespace LeanVerify
theorem custodix_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : custodix_runMint st amt val = none := by
  simp [custodix_runMint, hLock]

theorem custodix_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * custodix_runUnitCostWei) : custodix_runMint st amt val = none := by
  unfold custodix_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem custodix_run_zero_owner_rejected (st : ContractState) :
    custodix_runAcceptOwner st 0 = none := by
  simp [custodix_runAcceptOwner]
end LeanVerify
