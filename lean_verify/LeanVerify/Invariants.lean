import LeanVerify.Transitions
namespace LeanVerify
def reservSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reservMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
