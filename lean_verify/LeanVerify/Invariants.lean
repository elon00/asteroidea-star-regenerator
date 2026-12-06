import LeanVerify.Transitions
namespace LeanVerify
def asteroidea_star_regeneratorSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= asteroidea_star_regeneratorMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
