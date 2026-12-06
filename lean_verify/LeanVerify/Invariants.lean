import LeanVerify.Transitions
namespace LeanVerify
def rosetta_philae_landerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rosetta_philae_landerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
