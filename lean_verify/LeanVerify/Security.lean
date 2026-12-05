import LeanVerify.Invariants
namespace LeanVerify
theorem zkroll_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zkrollMint st amt val = none := by
  simp [zkrollMint, hLock]

theorem zkroll_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zkrollUnitCostWei) : zkrollMint st amt val = none := by
  unfold zkrollMint
  simp [Nat.not_le_of_lt hUnder]

theorem zkroll_zero_owner_rejected (st : ContractState) :
    zkrollAcceptOwner st 0 = none := by
  simp [zkrollAcceptOwner]
end LeanVerify
