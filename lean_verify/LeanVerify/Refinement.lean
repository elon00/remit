import LeanVerify.Correctness
namespace LeanVerify
def remitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (remitMint remitInit 2 (2 * remitUnitCostWei)).isSome = true := by decide
example : remitMint { remitInit with locked := 2 } 1 remitUnitCostWei = none := by decide
example : remitAcceptOwner remitInit 0 = none := by decide
end LeanVerify
