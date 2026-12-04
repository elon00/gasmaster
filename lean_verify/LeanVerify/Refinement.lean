import LeanVerify.Correctness
namespace LeanVerify
def gasmasterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gasmasterMint gasmasterInit 2 (2 * gasmasterUnitCostWei)).isSome = true := by decide
example : gasmasterMint { gasmasterInit with locked := 2 } 1 gasmasterUnitCostWei = none := by decide
example : gasmasterAcceptOwner gasmasterInit 0 = none := by decide
end LeanVerify
