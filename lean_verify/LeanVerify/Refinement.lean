import LeanVerify.Correctness
namespace LeanVerify
def copenhagen_collapse_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (copenhagen_collapse_engineMint copenhagen_collapse_engineInit 2 (2 * copenhagen_collapse_engineUnitCostWei)).isSome = true := by decide
example : copenhagen_collapse_engineMint { copenhagen_collapse_engineInit with locked := 2 } 1 copenhagen_collapse_engineUnitCostWei = none := by decide
example : copenhagen_collapse_engineAcceptOwner copenhagen_collapse_engineInit 0 = none := by decide
end LeanVerify
