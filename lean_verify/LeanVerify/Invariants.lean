import LeanVerify.Transitions
namespace LeanVerify
def pepexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pepexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
