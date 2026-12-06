import LeanVerify.Security
namespace LeanVerify
theorem galileo_jovian_relay_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : galileo_jovian_relayMint st amt val = some st') :
    st'.totalSupply <= galileo_jovian_relayMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold galileo_jovian_relayMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem galileo_jovian_relay_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : galileo_jovian_relayMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold galileo_jovian_relayMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
