import LeanVerify.Correctness
namespace LeanVerify
def noetixInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (noetixMint noetixInit 2 (2 * noetixUnitCostWei)).isSome = true := by decide
example : noetixMint { noetixInit with locked := 2 } 1 noetixUnitCostWei = none := by decide
example : noetixAcceptOwner noetixInit 0 = none := by decide
end LeanVerify
