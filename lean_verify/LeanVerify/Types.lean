-- Grounded in carbongreen (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def carbongreenUnitCostWei : Nat := 100000
def carbongreenMaxCap : Nat := 10000
def carbongreenDecimals : Nat := 18
inductive CarbongreenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
