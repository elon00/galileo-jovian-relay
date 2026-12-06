-- Grounded in galileo-jovian-relay (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def galileo_jovian_relayUnitCostWei : Nat := 100000
def galileo_jovian_relayMaxCap : Nat := 10000
def galileo_jovian_relayDecimals : Nat := 18
inductive GalileoJovianRelayErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
