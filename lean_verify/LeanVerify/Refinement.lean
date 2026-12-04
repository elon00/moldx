import LeanVerify.Correctness
namespace LeanVerify
def moldxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (moldxMint moldxInit 2 (2 * moldxUnitCostWei)).isSome = true := by decide
example : moldxMint { moldxInit with locked := 2 } 1 moldxUnitCostWei = none := by decide
example : moldxAcceptOwner moldxInit 0 = none := by decide
end LeanVerify
