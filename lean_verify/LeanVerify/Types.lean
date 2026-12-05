-- Grounded in attestx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def attestx_lensUnitCostWei : Nat := 100000
def attestx_lensMaxCap : Nat := 10000
def attestx_lensDecimals : Nat := 18
inductive AttestxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
