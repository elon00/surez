import LeanVerify.Correctness
namespace LeanVerify
def surezInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (surezMint surezInit 2 (2 * surezUnitCostWei)).isSome = true := by decide
example : surezMint { surezInit with locked := 2 } 1 surezUnitCostWei = none := by decide
example : surezAcceptOwner surezInit 0 = none := by decide
end LeanVerify
