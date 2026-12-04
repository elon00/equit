import LeanVerify.Correctness
namespace LeanVerify
def equitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (equitMint equitInit 2 (2 * equitUnitCostWei)).isSome = true := by decide
example : equitMint { equitInit with locked := 2 } 1 equitUnitCostWei = none := by decide
example : equitAcceptOwner equitInit 0 = none := by decide
end LeanVerify
