part of 'navigation_cubit.dart';

@immutable
sealed class NavigationState {}

final class NavigationInitial extends NavigationState {}

final class NavigationChanged extends NavigationState {
  final int index;

  NavigationChanged(this.index);
}
