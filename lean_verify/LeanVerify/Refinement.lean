import LeanVerify.Correctness
namespace LeanVerify
def pepexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pepexMint pepexInit 2 (2 * pepexUnitCostWei)).isSome = true := by decide
example : pepexMint { pepexInit with locked := 2 } 1 pepexUnitCostWei = none := by decide
example : pepexAcceptOwner pepexInit 0 = none := by decide
end LeanVerify
