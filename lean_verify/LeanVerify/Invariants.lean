import LeanVerify.Transitions
namespace LeanVerify
def sahakarchain_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= sahakarchain_aiQuotaCap
end LeanVerify
