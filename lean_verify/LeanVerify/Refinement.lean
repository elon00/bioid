import LeanVerify.Correctness
namespace LeanVerify
def bioidInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bioidMint bioidInit 2 (2 * bioidUnitCostWei)).isSome = true := by decide
example : bioidMint { bioidInit with locked := 2 } 1 bioidUnitCostWei = none := by decide
example : bioidAcceptOwner bioidInit 0 = none := by decide
end LeanVerify
