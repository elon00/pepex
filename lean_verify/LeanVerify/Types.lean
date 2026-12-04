-- Grounded in pepex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pepexUnitCostWei : Nat := 1
def pepexMaxCap : Nat := 10000
def pepexDecimals : Nat := 9
inductive PepexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
