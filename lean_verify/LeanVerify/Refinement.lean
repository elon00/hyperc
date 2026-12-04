import LeanVerify.Correctness
namespace LeanVerify
def hypercInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hypercMint hypercInit 2 (2 * hypercUnitCostWei)).isSome = true := by decide
example : hypercMint { hypercInit with locked := 2 } 1 hypercUnitCostWei = none := by decide
example : hypercAcceptOwner hypercInit 0 = none := by decide
end LeanVerify
