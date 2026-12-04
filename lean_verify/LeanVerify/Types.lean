-- Grounded in oraclex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def oraclexUnitCostWei : Nat := 1
def oraclexMaxCap : Nat := 10000
def oraclexDecimals : Nat := 9
inductive OraclexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
