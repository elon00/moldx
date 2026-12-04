-- Grounded in moldx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def moldxUnitCostWei : Nat := 1
def moldxMaxCap : Nat := 10000
def moldxDecimals : Nat := 9
inductive MoldxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
