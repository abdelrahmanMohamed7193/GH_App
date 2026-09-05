import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'company_formation_states.dart';

class CompanyFormationCubit extends Cubit<CompanyFormationStates> {
  CompanyFormationCubit() : super(CompanyFormationInitial());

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
    await Future.delayed(const Duration(seconds: 2));
    // Simulate success - replace with repo call
    emit(CompanyFormationSuccessState('Success'));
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
