import LeanVerify.Invariants
namespace LeanVerify
theorem spinor_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : spinorMint st amt val = none := by
  simp [spinorMint, hLock]

theorem spinor_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * spinorUnitCostWei) : spinorMint st amt val = none := by
  unfold spinorMint
  simp [Nat.not_le_of_lt hUnder]

theorem spinor_zero_owner_rejected (st : ContractState) :
    spinorAcceptOwner st 0 = none := by
  simp [spinorAcceptOwner]
end LeanVerify
