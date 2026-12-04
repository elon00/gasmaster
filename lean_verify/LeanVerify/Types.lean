-- Grounded in gasmaster (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gasmasterUnitCostWei : Nat := 100000
def gasmasterMaxCap : Nat := 10000
def gasmasterDecimals : Nat := 18
inductive GasmasterErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
