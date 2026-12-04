import LeanVerify.Invariants
namespace LeanVerify
theorem psion_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : psionMint st amt val = none := by
  simp [psionMint, hLock]

theorem psion_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * psionUnitCostWei) : psionMint st amt val = none := by
  unfold psionMint
  simp [Nat.not_le_of_lt hUnder]

theorem psion_zero_owner_rejected (st : ContractState) :
    psionAcceptOwner st 0 = none := by
  simp [psionAcceptOwner]
end LeanVerify
