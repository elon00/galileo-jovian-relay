import LeanVerify.Invariants
namespace LeanVerify
theorem galileo_jovian_relay_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : galileo_jovian_relayMint st amt val = none := by
  simp [galileo_jovian_relayMint, hLock]

theorem galileo_jovian_relay_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * galileo_jovian_relayUnitCostWei) : galileo_jovian_relayMint st amt val = none := by
  unfold galileo_jovian_relayMint
  simp [Nat.not_le_of_lt hUnder]

theorem galileo_jovian_relay_zero_owner_rejected (st : ContractState) :
    galileo_jovian_relayAcceptOwner st 0 = none := by
  simp [galileo_jovian_relayAcceptOwner]
end LeanVerify
