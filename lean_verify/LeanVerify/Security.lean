import LeanVerify.Invariants
namespace LeanVerify
theorem hyperc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : hypercMint st amt val = none := by
  simp [hypercMint, hLock]

theorem hyperc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * hypercUnitCostWei) : hypercMint st amt val = none := by
  unfold hypercMint
  simp [Nat.not_le_of_lt hUnder]

theorem hyperc_zero_owner_rejected (st : ContractState) :
    hypercAcceptOwner st 0 = none := by
  simp [hypercAcceptOwner]
end LeanVerify
