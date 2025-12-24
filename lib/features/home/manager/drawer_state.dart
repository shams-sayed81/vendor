part of 'drawer_cubit.dart';

@immutable
sealed class DrawerState {}

final class DrawerInitial extends DrawerState {}
final class DrawerUpdated extends DrawerState {
  final List<Comment> comments;
  DrawerUpdated(this.comments);
}
