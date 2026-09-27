import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/repos/company_formation_repo.dart';
import 'company_formation_states.dart';

class CompanyFormationCubit extends Cubit<CompanyFormationStates> {
  final CompanyFormationRepo companyFormationRepo;

  CompanyFormationCubit(this.companyFormationRepo)
      : super(CompanyFormationInitial());

  static CompanyFormationCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();
  final phoneController = TextEditingController();
  final companyNameController = TextEditingController();
  final notesController = TextEditingController();

  String? selectedCompanyType;
  String? selectedHqType;
  String? selectedDocumentPath;

  void selectCompanyType(String? value) {
    selectedCompanyType = value;
    emit(CompanyFormationInitial());
  }

  void selectHqType(String? value) {
    selectedHqType = value;
    emit(CompanyFormationInitial());
  }

  void pickDocument(String path) {
    selectedDocumentPath = path;
    emit(CompanyFormationInitial());
  }

  Future<void> submitCompanyFormationRequest() async {
    emit(CompanyFormationLoadingState());

    final result = await companyFormationRepo.createCompanyFormation(
      companyName: companyNameController.text.trim(),
      phoneNumber: phoneController.text.trim(),
      companyType: selectedCompanyType ?? '',
      // Repo contract takes String; 'hasHQ' -> has office, others -> needs one.
      hasOffice: selectedHqType == 'hasHQ' ? true : false,
      notes:notesController.text.trim(),
    );

    result.fold(
      (failure) => emit(CompanyFormationFailureState(failure.errMessage)),
      (model) => emit(CompanyFormationSuccessState('Success')),
    );
  }

  /// Validates dropdown/radio selections that [Form.validate] doesn't cover.
  /// Returns an error message key/value or null when everything is selected.
  String? validateSelections() {
    if (selectedCompanyType == null || selectedCompanyType!.isEmpty) {
      return 'companyTypeRequired';
    }
    if (selectedHqType == null || selectedHqType!.isEmpty) {
      return 'hqTypeRequired';
    }
    return null;
  }

  @override
  Future<void> close() {
    fullNameController.dispose();
    phoneController.dispose();
    companyNameController.dispose();
    notesController.dispose();
    return super.close();
  }
}
