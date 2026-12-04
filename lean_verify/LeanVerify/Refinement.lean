import LeanVerify.Correctness
namespace LeanVerify
def psionInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (psionMint psionInit 2 (2 * psionUnitCostWei)).isSome = true := by decide
example : psionMint { psionInit with locked := 2 } 1 psionUnitCostWei = none := by decide
example : psionAcceptOwner psionInit 0 = none := by decide
end LeanVerify
