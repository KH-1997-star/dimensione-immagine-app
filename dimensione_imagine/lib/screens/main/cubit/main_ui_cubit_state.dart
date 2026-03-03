part of 'main_ui_cubit.dart';

class MainUiCubitState {
  final bool isDrawerOpen;

  const MainUiCubitState({required this.isDrawerOpen});

  MainUiCubitState copyWith({bool? isDrawerOpen}) {
    return MainUiCubitState(isDrawerOpen: isDrawerOpen ?? this.isDrawerOpen);
  }
}
