import LeanVerify.Invariants
namespace LeanVerify
theorem surez_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : surezMint st amt val = none := by
  simp [surezMint, hLock]

theorem surez_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * surezUnitCostWei) : surezMint st amt val = none := by
  unfold surezMint
  simp [Nat.not_le_of_lt hUnder]

theorem surez_zero_owner_rejected (st : ContractState) :
    surezAcceptOwner st 0 = none := by
  simp [surezAcceptOwner]
end LeanVerify
