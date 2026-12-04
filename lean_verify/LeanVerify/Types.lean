-- Grounded in noetix (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def noetixUnitCostWei : Nat := 1
def noetixMaxCap : Nat := 10000
def noetixDecimals : Nat := 9
inductive NoetixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
