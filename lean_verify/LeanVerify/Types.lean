-- Grounded in algofeed-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def algofeed_gateUnitCostWei : Nat := 100000
def algofeed_gateMaxCap : Nat := 10000
def algofeed_gateDecimals : Nat := 18
inductive AlgofeedGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
