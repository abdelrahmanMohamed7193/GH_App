import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/properties_model.dart';
import '../../data/repos/properties_repos.dart';
import 'properties_states.dart';

class PropertiesCubit extends Cubit<PropertiesState> {
  final PropertiesRepo propertiesRepo;

  PropertiesCubit(this.propertiesRepo) : super(PropertiesInitial());

  // =========================================================
  // Properties
  // =========================================================

  /// جميع العقارات المحملة من جميع الصفحات
  final List<Items> properties = [];

  // =========================================================
  // Pagination
  // =========================================================

  int currentPage = 1;

  final int pageSize = 10;

  bool hasMore = true;

  bool isLoading = false;

  // =========================================================
  // Filters
  // =========================================================

  String? searchQuery;

  String? category;

  String? city;

  double? minPrice;

  double? maxPrice;

  double? minArea;

  double? maxArea;

  // =========================================================
  // Cities
  // =========================================================

  final List<String> cities = [];

  Future<void> getCities() async {
    if (cities.isNotEmpty) return;

    final result = await propertiesRepo.getCities();

    result.fold(
      (failure) {},
      (loadedCities) {
        cities..clear()..addAll(loadedCities);
      },
    );
  }

  // =========================================================
  // Get Properties
  // =========================================================

  Future<void> getAllProperties({
    bool refresh = false,
  }) async {
    // منع أكثر من request في نفس الوقت
    if (isLoading) return;

    // =======================================================
    // Refresh
    // =======================================================

    if (refresh) {
      currentPage = 1;
      hasMore = true;
      properties.clear();
    }

    // لا تعمل request لو مفيش صفحات تانية
    if (!hasMore) return;

    isLoading = true;

    // =======================================================
    // Loading State
    // =======================================================

    if (currentPage == 1) {
      emit(PropertiesLoading());
    } else {
      emit(
        PropertiesPaginationLoading(
          properties: _buildPropertiesModel(),
        ),
      );
    }

    // =======================================================
    // API
    // =======================================================

    final result = await propertiesRepo.getAllProperties(
      pageNumber: currentPage,
      pageSize: pageSize,
      name: searchQuery,
      category: category,
      city: city,
      minPrice: minPrice,
      maxPrice: maxPrice,
      minArea: minArea,
      maxArea: maxArea,
    );

    // =======================================================
    // Result
    // =======================================================

    result.fold(
      // =====================================================
      // Failure
      // =====================================================

          (failure) {
        isLoading = false;

        if (currentPage == 1) {
          emit(
            PropertiesFailure(
              message: failure.errMessage,
            ),
          );
        } else {
          emit(
            PropertiesPaginationFailure(
              properties: _buildPropertiesModel(),
              message: failure.errMessage,
            ),
          );
        }
      },

      // =====================================================
      // Success
      // =====================================================

          (newProperties) {
        isLoading = false;

        final newItems = newProperties.items ?? [];

        // إضافة العناصر الجديدة
        properties.addAll(newItems);

        // ===================================================
        // Pagination
        // ===================================================

        final totalPages = newProperties.totalPages ?? 1;

        final pageNumber = newProperties.pageNumber ?? currentPage;

        hasMore = pageNumber < totalPages;

        if (hasMore) {
          currentPage++;
        }

        // ===================================================
        // Success State
        // ===================================================

        emit(
          PropertiesSuccess(
            properties: _buildPropertiesModel(
              totalCount: newProperties.totalCount,
              pageNumber: pageNumber,
              pageSize: newProperties.pageSize,
              totalPages: totalPages,
            ),
            hasMore: hasMore,
          ),
        );
      },
    );
  }

  // =========================================================
  // Load More
  // =========================================================

  Future<void> loadMore() async {
    if (isLoading) return;

    if (!hasMore) return;

    await getAllProperties();
  }

  // =========================================================
  // Refresh
  // =========================================================

  Future<void> refreshProperties() async {
    await getAllProperties(
      refresh: true,
    );
  }

  // =========================================================
  // Set Filters
  // =========================================================

  void setFilters({
    String? searchQuery,
    String? category,
    String? city,
    double? minPrice,
    double? maxPrice,
    double? minArea,
    double? maxArea,
  }) {
    this.searchQuery = searchQuery;
    this.category = category;
    this.city = city;

    this.minPrice = minPrice;
    this.maxPrice = maxPrice;

    this.minArea = minArea;
    this.maxArea = maxArea;
  }

  // =========================================================
  // Apply Filters
  // =========================================================

  Future<void> applyFilters({
    String? searchQuery,
    String? category,
    String? city,
    double? minPrice,
    double? maxPrice,
    double? minArea,
    double? maxArea,
  }) async {
    setFilters(
      searchQuery: searchQuery,
      category: category,
      city: city,
      minPrice: minPrice,
      maxPrice: maxPrice,
      minArea: minArea,
      maxArea: maxArea,
    );

    await getAllProperties(
      refresh: true,
    );
  }

  // =========================================================
  // Clear Filters
  // =========================================================

  void clearFilters() {
    searchQuery = null;
    category = null;
    city = null;

    minPrice = null;
    maxPrice = null;

    minArea = null;
    maxArea = null;
  }

  // =========================================================
  // Clear Filters + Reload
  // =========================================================

  Future<void> clearFiltersAndReload() async {
    clearFilters();

    await getAllProperties(
      refresh: true,
    );
  }

  // =========================================================
  // Build Properties Model
  // =========================================================

  PropertiesModel _buildPropertiesModel({
    int? totalCount,
    int? pageNumber,
    int? pageSize,
    int? totalPages,
  }) {
    return PropertiesModel(
      items: List<Items>.from(properties),
      totalCount: totalCount,
      pageNumber: pageNumber,
      pageSize: pageSize,
      totalPages: totalPages,
    );
  }
}