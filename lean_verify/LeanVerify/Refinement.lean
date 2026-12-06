import LeanVerify.Correctness
namespace LeanVerify
def swarmx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (swarmx_lensMint swarmx_lensInit 2 (2 * swarmx_lensUnitCostWei)).isSome = true := by decide
example : swarmx_lensMint { swarmx_lensInit with locked := 2 } 1 swarmx_lensUnitCostWei = none := by decide
example : swarmx_lensAcceptOwner swarmx_lensInit 0 = none := by decide
end LeanVerify
