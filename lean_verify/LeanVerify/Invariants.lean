import LeanVerify.Transitions
namespace LeanVerify
def keyguard_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= keyguard_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
