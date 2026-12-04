import LeanVerify.Security
namespace LeanVerify
theorem remit_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : remitMint st amt val = some st') :
    st'.totalSupply <= remitMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold remitMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem remit_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : remitMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold remitMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
