import LeanVerify.Correctness
namespace LeanVerify
def lootxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lootxMint lootxInit 2 (2 * lootxUnitCostWei)).isSome = true := by decide
example : lootxMint { lootxInit with locked := 2 } 1 lootxUnitCostWei = none := by decide
example : lootxAcceptOwner lootxInit 0 = none := by decide
end LeanVerify
