-- Grounded in hyperc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def hypercUnitCostWei : Nat := 1
def hypercMaxCap : Nat := 10000
def hypercDecimals : Nat := 9
inductive HypercErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
