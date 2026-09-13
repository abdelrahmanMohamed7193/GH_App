import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/property_listing_request_model.dart';
import '../../data/repos/list_property_repo.dart';
import 'list_property_states.dart';

class ListPropertyCubit extends Cubit<ListPropertyState> {
  final ListPropertyRepo listPropertyRepo;

  ListPropertyCubit(this.listPropertyRepo) : super(ListPropertyInitial());

  static ListPropertyCubit get(BuildContext context) => BlocProvider.of(context);

  final titleController = TextEditingController();
  final priceController = TextEditingController();
  final cityController = TextEditingController();
  final addressController = TextEditingController();
  final areaController = TextEditingController();
  final descriptionController = TextEditingController();

  String? selectedCategory;
  String? selectedListingType = 'ForSale';

  void selectCategory(String? value) {
    selectedCategory = value;
    emit(ListPropertyInitial());
  }

  void selectListingType(String? value) {
    selectedListingType = value;
    emit(ListPropertyInitial());
  }

  Future<void> submitPropertyListing({
    required PropertyListingRequestModel requestModel,
  }) async {
    emit(ListPropertyLoadingState());

    final result = await listPropertyRepo.submitPropertyListing(
      requestModel: requestModel,
    );

    result.fold(
      (failure) =>
          emit(ListPropertyErrorState(errorMessage: failure.errMessage)),
      (_) => emit(ListPropertySuccessState()),
    );
  }

  Future<void> submitFromControllers() async {
    final request = PropertyListingRequestModel(
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      city: cityController.text.trim(),
      address: addressController.text.trim(),
      areaInMeters: double.tryParse(areaController.text.trim()),
      price: priceController.text.trim(),
      category: selectedCategory ?? 'Luxury',
      listingType: selectedListingType ?? 'ForSale',
    );
    await submitPropertyListing(requestModel: request);
  }

  @override
  Future<void> close() {
    titleController.dispose();
    priceController.dispose();
    cityController.dispose();
    addressController.dispose();
    areaController.dispose();
    descriptionController.dispose();
    return super.close();
  }
}
