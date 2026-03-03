import 'package:bloc/bloc.dart';
part 'main_ui_cubit_state.dart';

class MainUiCubit extends Cubit<MainUiCubitState> {
  MainUiCubit() : super(MainUiCubitState(isDrawerOpen: false));

  void toggleDrawer() {
    emit(state.copyWith(isDrawerOpen: !state.isDrawerOpen));
  }

  void openDrawer() {
    emit(state.copyWith(isDrawerOpen: false));
  }

  void closeDrawer() {
    emit(state.copyWith(isDrawerOpen: true));
  }
}
