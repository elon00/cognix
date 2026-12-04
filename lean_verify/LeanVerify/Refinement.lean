import LeanVerify.Correctness
namespace LeanVerify
def cognixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cognixMint cognixInit 2 (2 * cognixUnitCostWei)).isSome = true := by decide
example : cognixMint { cognixInit with locked := 2 } 1 cognixUnitCostWei = none := by decide
example : cognixAcceptOwner cognixInit 0 = none := by decide
end LeanVerify
