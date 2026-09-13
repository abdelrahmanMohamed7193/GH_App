abstract class ListPropertyState {}

class ListPropertyInitial extends ListPropertyState {}

class ListPropertyLoadingState extends ListPropertyState {}

class ListPropertySuccessState extends ListPropertyState {}

class ListPropertyErrorState extends ListPropertyState {
  final String errorMessage;

  ListPropertyErrorState({required this.errorMessage});
}
