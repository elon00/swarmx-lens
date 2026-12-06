-- Grounded in swarmx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def swarmx_lensUnitCostWei : Nat := 100000
def swarmx_lensMaxCap : Nat := 10000
def swarmx_lensDecimals : Nat := 18
inductive SwarmxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
