-- Grounded in cognix (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cognixUnitCostWei : Nat := 1
def cognixMaxCap : Nat := 10000
def cognixDecimals : Nat := 9
inductive CognixErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
