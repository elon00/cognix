import LeanVerify.Transitions
namespace LeanVerify
def cognixSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cognixMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
