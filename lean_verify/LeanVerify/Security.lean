import LeanVerify.Invariants
namespace LeanVerify
theorem corx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : corxMint st amt val = none := by
  simp [corxMint, hLock]

theorem corx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * corxUnitCostWei) : corxMint st amt val = none := by
  unfold corxMint
  simp [Nat.not_le_of_lt hUnder]

theorem corx_zero_owner_rejected (st : ContractState) :
    corxAcceptOwner st 0 = none := by
  simp [corxAcceptOwner]
end LeanVerify
