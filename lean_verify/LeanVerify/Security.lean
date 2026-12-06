import LeanVerify.Invariants
namespace LeanVerify
theorem sablierx_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : sablierx_kitMint st amt val = none := by
  simp [sablierx_kitMint, hLock]

theorem sablierx_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * sablierx_kitUnitCostWei) : sablierx_kitMint st amt val = none := by
  unfold sablierx_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem sablierx_kit_zero_owner_rejected (st : ContractState) :
    sablierx_kitAcceptOwner st 0 = none := by
  simp [sablierx_kitAcceptOwner]
end LeanVerify
