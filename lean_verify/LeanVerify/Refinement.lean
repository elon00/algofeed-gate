import LeanVerify.Correctness
namespace LeanVerify
def algofeed_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algofeed_gateMint algofeed_gateInit 2 (2 * algofeed_gateUnitCostWei)).isSome = true := by decide
example : algofeed_gateMint { algofeed_gateInit with locked := 2 } 1 algofeed_gateUnitCostWei = none := by decide
example : algofeed_gateAcceptOwner algofeed_gateInit 0 = none := by decide
end LeanVerify
