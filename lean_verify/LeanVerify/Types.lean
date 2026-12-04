-- Grounded in bioid (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def bioidUnitCostWei : Nat := 100000
def bioidMaxCap : Nat := 10000
def bioidDecimals : Nat := 18
inductive BioidErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
