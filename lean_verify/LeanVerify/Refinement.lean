import LeanVerify.Correctness
namespace LeanVerify
def corxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (corxMint corxInit 2 (2 * corxUnitCostWei)).isSome = true := by decide
example : corxMint { corxInit with locked := 2 } 1 corxUnitCostWei = none := by decide
example : corxAcceptOwner corxInit 0 = none := by decide
end LeanVerify
