-- Grounded in sablierx-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def sablierx_kitUnitCostWei : Nat := 100000
def sablierx_kitMaxCap : Nat := 10000
def sablierx_kitDecimals : Nat := 18
inductive SablierxKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
