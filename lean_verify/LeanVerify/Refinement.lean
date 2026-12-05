import LeanVerify.Correctness
namespace LeanVerify
def attestx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (attestx_lensMint attestx_lensInit 2 (2 * attestx_lensUnitCostWei)).isSome = true := by decide
example : attestx_lensMint { attestx_lensInit with locked := 2 } 1 attestx_lensUnitCostWei = none := by decide
example : attestx_lensAcceptOwner attestx_lensInit 0 = none := by decide
end LeanVerify
