import LeanVerify.Correctness
namespace LeanVerify
def hammerhead_wide_visionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (hammerhead_wide_visionMint hammerhead_wide_visionInit 2 (2 * hammerhead_wide_visionUnitCostWei)).isSome = true := by decide
example : hammerhead_wide_visionMint { hammerhead_wide_visionInit with locked := 2 } 1 hammerhead_wide_visionUnitCostWei = none := by decide
example : hammerhead_wide_visionAcceptOwner hammerhead_wide_visionInit 0 = none := by decide
end LeanVerify
