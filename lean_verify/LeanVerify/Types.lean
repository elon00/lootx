-- Grounded in lootx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lootxUnitCostWei : Nat := 1
def lootxMaxCap : Nat := 10000
def lootxDecimals : Nat := 9
inductive LootxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
