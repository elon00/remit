import LeanVerify.Invariants
namespace LeanVerify
theorem remit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : remitMint st amt val = none := by
  simp [remitMint, hLock]

theorem remit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * remitUnitCostWei) : remitMint st amt val = none := by
  unfold remitMint
  simp [Nat.not_le_of_lt hUnder]

theorem remit_zero_owner_rejected (st : ContractState) :
    remitAcceptOwner st 0 = none := by
  simp [remitAcceptOwner]
end LeanVerify
