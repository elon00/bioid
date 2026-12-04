import LeanVerify.Transitions
namespace LeanVerify
def bioidSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bioidMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
