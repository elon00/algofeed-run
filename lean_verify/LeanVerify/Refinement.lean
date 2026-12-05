import LeanVerify.Correctness
namespace LeanVerify
def algofeed_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (algofeed_runMint algofeed_runInit 2 (2 * algofeed_runUnitCostWei)).isSome = true := by decide
example : algofeed_runMint { algofeed_runInit with locked := 2 } 1 algofeed_runUnitCostWei = none := by decide
example : algofeed_runAcceptOwner algofeed_runInit 0 = none := by decide
end LeanVerify
