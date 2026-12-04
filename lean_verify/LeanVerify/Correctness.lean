import LeanVerify.Security
namespace LeanVerify
theorem oraclex_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : oraclexMint st amt val = some st') :
    st'.totalSupply <= oraclexMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold oraclexMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem oraclex_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : oraclexMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold oraclexMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
