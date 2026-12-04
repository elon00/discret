-- Grounded in discret (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def discretUnitCostWei : Nat := 1
def discretMaxCap : Nat := 10000
def discretDecimals : Nat := 9
inductive DiscretErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
