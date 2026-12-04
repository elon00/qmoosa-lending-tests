-- Grounded in qmoosa-lending-tests (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_lending_testsUnitCostWei : Nat := 100000
def qmoosa_lending_testsMaxCap : Nat := 10000
def qmoosa_lending_testsDecimals : Nat := 18
inductive QmoosaLendingTestsErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
