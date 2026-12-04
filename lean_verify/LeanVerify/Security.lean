import LeanVerify.Invariants
namespace LeanVerify
theorem fight_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fightMint st amt val = none := by
  simp [fightMint, hLock]

theorem fight_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fightUnitCostWei) : fightMint st amt val = none := by
  unfold fightMint
  simp [Nat.not_le_of_lt hUnder]

theorem fight_zero_owner_rejected (st : ContractState) :
    fightAcceptOwner st 0 = none := by
  simp [fightAcceptOwner]
end LeanVerify
