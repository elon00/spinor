-- Grounded in spinor (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def spinorUnitCostWei : Nat := 1
def spinorMaxCap : Nat := 10000
def spinorDecimals : Nat := 9
inductive SpinorErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
