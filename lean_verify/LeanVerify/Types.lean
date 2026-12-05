-- Grounded in algofeed-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def algofeed_runUnitCostWei : Nat := 100000
def algofeed_runMaxCap : Nat := 10000
def algofeed_runDecimals : Nat := 18
inductive AlgofeedRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
