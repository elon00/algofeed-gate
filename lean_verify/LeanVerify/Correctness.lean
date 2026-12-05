import LeanVerify.Security
namespace LeanVerify
theorem algofeed_gate_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : algofeed_gateMint st amt val = some st') :
    st'.totalSupply <= algofeed_gateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold algofeed_gateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem algofeed_gate_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : algofeed_gateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold algofeed_gateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
