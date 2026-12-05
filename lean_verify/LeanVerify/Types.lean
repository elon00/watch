-- Grounded in watch (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def watchUnitCostWei : Nat := 1
def watchMaxCap : Nat := 10000
def watchDecimals : Nat := 9
inductive WatchErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
