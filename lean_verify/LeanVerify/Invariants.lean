import LeanVerify.Transitions
namespace LeanVerify
def spinorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= spinorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
