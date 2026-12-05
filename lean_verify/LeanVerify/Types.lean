-- Grounded in silox (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def siloxUnitCostWei : Nat := 1
def siloxMaxCap : Nat := 10000
def siloxDecimals : Nat := 9
inductive SiloxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
