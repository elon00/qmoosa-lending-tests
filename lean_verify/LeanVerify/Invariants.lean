import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_lending_testsSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_lending_testsMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
