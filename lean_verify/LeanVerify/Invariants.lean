import LeanVerify.Transitions
namespace LeanVerify
def hypercSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= hypercMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
