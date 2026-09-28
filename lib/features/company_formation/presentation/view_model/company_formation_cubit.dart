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
  final companyTypeController = TextEditingController();
  final companyNameController = TextEditingController();
  final notesController = TextEditingController();

  String? selectedHqType;

  void selectHqType(String? value) {
    selectedHqType = value;
    emit(CompanyFormationInitial());
  }

  Future<void> submitCompanyFormationRequest() async {
    emit(CompanyFormationLoadingState());

    final result = await companyFormationRepo.createCompanyFormation(
      companyName: companyNameController.text.trim(),
      phoneNumber: phoneController.text.trim(),
      companyType: companyTypeController.text.trim(),
      hasOffice: selectedHqType == 'hasHQ' ? true : false,
      notes: notesController.text.trim(),
    );

    result.fold(
      (failure) => emit(CompanyFormationFailureState(failure.errMessage)),
      (model) => emit(CompanyFormationSuccessState('Success')),
    );
  }

  String? validateSelections() {
    if (selectedHqType == null || selectedHqType!.isEmpty) {
      return 'hqTypeRequired';
    }
    return null;
  }

  @override
  Future<void> close() {
    fullNameController.dispose();
    phoneController.dispose();
    companyTypeController.dispose();
    companyNameController.dispose();
    notesController.dispose();
    return super.close();
  }
}
