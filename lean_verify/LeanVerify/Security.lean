import LeanVerify.Invariants
namespace LeanVerify
theorem cognix_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cognixMint st amt val = none := by
  simp [cognixMint, hLock]

theorem cognix_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cognixUnitCostWei) : cognixMint st amt val = none := by
  unfold cognixMint
  simp [Nat.not_le_of_lt hUnder]

theorem cognix_zero_owner_rejected (st : ContractState) :
    cognixAcceptOwner st 0 = none := by
  simp [cognixAcceptOwner]
end LeanVerify
