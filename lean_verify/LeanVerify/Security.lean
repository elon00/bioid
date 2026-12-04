import LeanVerify.Invariants
namespace LeanVerify
theorem bioid_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bioidMint st amt val = none := by
  simp [bioidMint, hLock]

theorem bioid_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bioidUnitCostWei) : bioidMint st amt val = none := by
  unfold bioidMint
  simp [Nat.not_le_of_lt hUnder]

theorem bioid_zero_owner_rejected (st : ContractState) :
    bioidAcceptOwner st 0 = none := by
  simp [bioidAcceptOwner]
end LeanVerify
