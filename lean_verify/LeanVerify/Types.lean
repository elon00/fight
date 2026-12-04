-- Grounded in fight (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fightUnitCostWei : Nat := 1
def fightMaxCap : Nat := 10000
def fightDecimals : Nat := 9
inductive FightErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
