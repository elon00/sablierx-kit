import LeanVerify.Transitions
namespace LeanVerify
def sablierx_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sablierx_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
