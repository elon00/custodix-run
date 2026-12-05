import LeanVerify.Transitions
namespace LeanVerify
def custodix_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= custodix_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
