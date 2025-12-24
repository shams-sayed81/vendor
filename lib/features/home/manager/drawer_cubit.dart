import 'package:bloc/bloc.dart';
import 'package:ebook/features/home/data/models/comment.dart';
import 'package:meta/meta.dart';

part 'drawer_state.dart';

class DrawerCubit extends Cubit<DrawerState> {
  DrawerCubit() : super(DrawerInitial());

  final List<Comment> _comments = [];
  

  void addComment(String text, int currentPage) {
    if (text.trim().isEmpty) return;

    _comments.add(Comment(
      pageNum: currentPage,
      date: DateTime.now(),
      content: text,
    ));

    emit(DrawerUpdated(List.from(_comments)));
  }

  void removeComment(int index) {
    if (index < 0 || index >= _comments.length) return;

    _comments.removeAt(index);
    emit(DrawerUpdated(List.from(_comments)));
  }

}
