import LeanVerify.Transitions
namespace LeanVerify
def fightSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fightMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
