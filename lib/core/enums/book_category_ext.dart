import 'package:flutter/material.dart';

import '../../generated/l10n.dart';
import 'book_category.dart';

extension BookCategoryX on BookCategory {
  String title(BuildContext context) {
    final s = S.of(context);
    switch (this) {
      case BookCategory.fiction:
        return s.fiction;
      case BookCategory.nonFiction:
        return s.nonFiction;
      case BookCategory.technology:
        return s.technology;
      case BookCategory.science:
        return s.science;
      case BookCategory.history:
        return s.history;
      case BookCategory.biography:
        return s.biography;
      case BookCategory.business:
        return s.business;
      case BookCategory.selfHelp:
        return s.selfHelp;
    }
  }

  String get icon {
    switch (this) {
      case BookCategory.fiction:
        return 'assets/images/books.svg';
      case BookCategory.nonFiction:
        return 'assets/images/open_book.svg';
      case BookCategory.technology:
        return 'assets/images/laptop.svg';
      case BookCategory.science:
        return 'assets/images/microscope.svg';
      case BookCategory.history:
        return 'assets/images/building.svg';
      case BookCategory.biography:
        return 'assets/images/person.svg';
      case BookCategory.business:
        return 'assets/images/bag.svg';
      case BookCategory.selfHelp:
        return 'assets/images/star.svg';
    }
  }

  Color? get color {
    switch (this) {
      case BookCategory.biography:
        return Colors.deepPurple;
      case BookCategory.business:
        return Colors.brown;
      case BookCategory.selfHelp:
        return Colors.yellow;
      default:
        return null;
    }
  }

  Color get chartColor {
    switch (this) {
      case BookCategory.fiction:
        return Colors.green;
      case BookCategory.technology:
        return Colors.blue;
      case BookCategory.business:
        return Colors.orange;
      case BookCategory.science:
        return Colors.purple;
      case BookCategory.history:
        return Colors.red;
      case BookCategory.biography:
        return Colors.deepPurple;
      case BookCategory.selfHelp:
        return Colors.yellow;
      case BookCategory.nonFiction:
        return Colors.teal;
    }
  }
}
