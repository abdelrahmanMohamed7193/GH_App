import 'package:aqarat/features/properties/data/repos/properties_repos.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../data/models/property_listing_request_model.dart';
import '../../data/repos/list_property_repo.dart';
import 'list_property_states.dart';

class ListPropertyCubit extends Cubit<ListPropertyState> {
  final ListPropertyRepo listPropertyRepo;
  final PropertiesRepo propertiesRepo;

  ListPropertyCubit(this.listPropertyRepo, this.propertiesRepo)
    : super(ListPropertyInitial());

  static ListPropertyCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final titleController = TextEditingController();
  final priceController = TextEditingController();
  final addressController = TextEditingController();
  final areaController = TextEditingController();
  final descriptionController = TextEditingController();
  final phoneController = TextEditingController();

  List<String> cities = [];
  String? selectedCity;
  String? selectedCategory;
  String? selectedListingType = 'ForSale';

  List<XFile> selectedImages = [];
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImages() async {
    try {
      final List<XFile> pickedFiles = await _picker.pickMultiImage();
      if (pickedFiles.isNotEmpty) {
        final availableSlots = 3 - selectedImages.length;
        if (availableSlots > 0) {
          final toAdd = pickedFiles.take(availableSlots);
          selectedImages.addAll(toAdd);
          emit(ListPropertyInitial());
        }
      }
    } catch (e) {
      debugPrint('Error picking images: $e');
    }
  }

  void removeImage(int index) {
    if (index >= 0 && index < selectedImages.length) {
      selectedImages.removeAt(index);
      emit(ListPropertyInitial());
    }
  }

  Future<void> getCities() async {
    final result = await propertiesRepo.getManagedCities();
    result.fold((failure) => null, (data) {
      cities = data;
      if (cities.isNotEmpty && selectedCity == null) {
        selectedCity = cities.first;
      }
      emit(ListPropertyInitial());
    });
  }

  void selectCity(String? value) {
    selectedCity = value;
    emit(ListPropertyInitial());
  }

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
      images: selectedImages,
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
      city: selectedCity ?? '',
      address: addressController.text.trim(),
      areaInMeters: double.tryParse(areaController.text.trim()),
      price: priceController.text.trim(),
      category: selectedCategory ?? 'Luxury',
      listingType: selectedListingType ?? 'ForSale',
      phoneNumber1: phoneController.text.trim(),
    );
    await submitPropertyListing(requestModel: request);
  }

  @override
  Future<void> close() {
    titleController.dispose();
    priceController.dispose();
    addressController.dispose();
    areaController.dispose();
    descriptionController.dispose();
    phoneController.dispose();
    return super.close();
  }
}
