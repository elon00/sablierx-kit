import LeanVerify.Correctness
namespace LeanVerify
def sablierx_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sablierx_kitMint sablierx_kitInit 2 (2 * sablierx_kitUnitCostWei)).isSome = true := by decide
example : sablierx_kitMint { sablierx_kitInit with locked := 2 } 1 sablierx_kitUnitCostWei = none := by decide
example : sablierx_kitAcceptOwner sablierx_kitInit 0 = none := by decide
end LeanVerify
