import LeanVerify.Security
namespace LeanVerify
theorem tiddi_token_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : tiddi_tokenMint st amt val = some st') :
    st'.totalSupply <= tiddi_tokenMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold tiddi_tokenMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem tiddi_token_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : tiddi_tokenMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold tiddi_tokenMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
