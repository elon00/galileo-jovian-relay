import LeanVerify.Correctness
namespace LeanVerify
def galileo_jovian_relayInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (galileo_jovian_relayMint galileo_jovian_relayInit 2 (2 * galileo_jovian_relayUnitCostWei)).isSome = true := by decide
example : galileo_jovian_relayMint { galileo_jovian_relayInit with locked := 2 } 1 galileo_jovian_relayUnitCostWei = none := by decide
example : galileo_jovian_relayAcceptOwner galileo_jovian_relayInit 0 = none := by decide
end LeanVerify
