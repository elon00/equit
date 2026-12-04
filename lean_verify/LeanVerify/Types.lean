-- Grounded in equit (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def equitUnitCostWei : Nat := 1
def equitMaxCap : Nat := 10000
def equitDecimals : Nat := 9
inductive EquitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
