import LeanVerify.Correctness
namespace LeanVerify
def fightInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fightMint fightInit 2 (2 * fightUnitCostWei)).isSome = true := by decide
example : fightMint { fightInit with locked := 2 } 1 fightUnitCostWei = none := by decide
example : fightAcceptOwner fightInit 0 = none := by decide
end LeanVerify
