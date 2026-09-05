abstract class CompanyFormationStates {}

class CompanyFormationInitial extends CompanyFormationStates {}

class CompanyFormationLoadingState extends CompanyFormationStates {}

class CompanyFormationSuccessState extends CompanyFormationStates {
  final String message;
  CompanyFormationSuccessState(this.message);
}

class CompanyFormationFailureState extends CompanyFormationStates {
  final String message;
  CompanyFormationFailureState(this.message);
}
