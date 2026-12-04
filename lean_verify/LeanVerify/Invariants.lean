import LeanVerify.Transitions
namespace LeanVerify
def tiddi_tokenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= tiddi_tokenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
