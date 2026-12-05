-- Grounded in zkroll (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zkrollUnitCostWei : Nat := 1
def zkrollMaxCap : Nat := 10000
def zkrollDecimals : Nat := 9
inductive ZkrollErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
