import LeanVerify.Transitions
namespace LeanVerify
def discretSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= discretMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
