import LeanVerify.Security
namespace LeanVerify
theorem rosetta_philae_lander_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : rosetta_philae_landerMint st amt val = some st') :
    st'.totalSupply <= rosetta_philae_landerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold rosetta_philae_landerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem rosetta_philae_lander_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : rosetta_philae_landerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold rosetta_philae_landerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
