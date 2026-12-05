-- Grounded in tiddi-token (contracts/Tiddi.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tiddi_tokenUnitCostWei : Nat := 100000
def tiddi_tokenMaxCap : Nat := 10000
def tiddi_tokenDecimals : Nat := 18
inductive TiddiTokenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
