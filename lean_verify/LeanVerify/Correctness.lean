import LeanVerify.Security
namespace LeanVerify
theorem copenhagen_collapse_engine_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : copenhagen_collapse_engineMint st amt val = some st') :
    st'.totalSupply <= copenhagen_collapse_engineMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold copenhagen_collapse_engineMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem copenhagen_collapse_engine_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : copenhagen_collapse_engineMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold copenhagen_collapse_engineMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
