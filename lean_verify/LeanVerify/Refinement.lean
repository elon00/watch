import LeanVerify.Correctness
namespace LeanVerify
def watchInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (watchMint watchInit 2 (2 * watchUnitCostWei)).isSome = true := by decide
example : watchMint { watchInit with locked := 2 } 1 watchUnitCostWei = none := by decide
example : watchAcceptOwner watchInit 0 = none := by decide
end LeanVerify
