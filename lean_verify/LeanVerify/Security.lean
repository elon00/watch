import LeanVerify.Invariants
namespace LeanVerify
theorem watch_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : watchMint st amt val = none := by
  simp [watchMint, hLock]

theorem watch_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * watchUnitCostWei) : watchMint st amt val = none := by
  unfold watchMint
  simp [Nat.not_le_of_lt hUnder]

theorem watch_zero_owner_rejected (st : ContractState) :
    watchAcceptOwner st 0 = none := by
  simp [watchAcceptOwner]
end LeanVerify
