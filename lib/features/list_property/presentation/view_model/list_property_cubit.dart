import 'package:flutter_bloc/flutter_bloc.dart';

import 'list_property_states.dart';

class ListPropertyCubit extends Cubit<ListPropertyState> {
  ListPropertyCubit() : super(ListPropertyInitial());
}
