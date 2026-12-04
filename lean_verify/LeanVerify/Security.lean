import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_lending_tests_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_lending_testsMint st amt val = none := by
  simp [qmoosa_lending_testsMint, hLock]

theorem qmoosa_lending_tests_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_lending_testsUnitCostWei) : qmoosa_lending_testsMint st amt val = none := by
  unfold qmoosa_lending_testsMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_lending_tests_zero_owner_rejected (st : ContractState) :
    qmoosa_lending_testsAcceptOwner st 0 = none := by
  simp [qmoosa_lending_testsAcceptOwner]
end LeanVerify
