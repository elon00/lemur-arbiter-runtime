-- Grounded in lemur-arbiter-runtime (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lemur_arbiter_runtimeUnitCostWei : Nat := 100000
def lemur_arbiter_runtimeMaxCap : Nat := 10000
def lemur_arbiter_runtimeDecimals : Nat := 18
inductive LemurArbiterRuntimeErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
