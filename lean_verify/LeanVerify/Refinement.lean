import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_lending_testsInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_lending_testsMint qmoosa_lending_testsInit 2 (2 * qmoosa_lending_testsUnitCostWei)).isSome = true := by decide
example : qmoosa_lending_testsMint { qmoosa_lending_testsInit with locked := 2 } 1 qmoosa_lending_testsUnitCostWei = none := by decide
example : qmoosa_lending_testsAcceptOwner qmoosa_lending_testsInit 0 = none := by decide
end LeanVerify
