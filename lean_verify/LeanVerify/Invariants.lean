import LeanVerify.Transitions
namespace LeanVerify
def remitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= remitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
