import LeanVerify.Correctness
namespace LeanVerify
def oraclexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (oraclexMint oraclexInit 2 (2 * oraclexUnitCostWei)).isSome = true := by decide
example : oraclexMint { oraclexInit with locked := 2 } 1 oraclexUnitCostWei = none := by decide
example : oraclexAcceptOwner oraclexInit 0 = none := by decide
end LeanVerify
