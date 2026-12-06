import LeanVerify.Security
namespace LeanVerify
theorem asteroidea_star_regenerator_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : asteroidea_star_regeneratorMint st amt val = some st') :
    st'.totalSupply <= asteroidea_star_regeneratorMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold asteroidea_star_regeneratorMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem asteroidea_star_regenerator_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : asteroidea_star_regeneratorMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold asteroidea_star_regeneratorMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
