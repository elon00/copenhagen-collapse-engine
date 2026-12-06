-- Grounded in copenhagen-collapse-engine (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def copenhagen_collapse_engineUnitCostWei : Nat := 100000
def copenhagen_collapse_engineMaxCap : Nat := 10000
def copenhagen_collapse_engineDecimals : Nat := 18
inductive CopenhagenCollapseEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
