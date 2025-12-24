enum ChartPeriod {
  daily,
  weekly,
  monthly,
  yearly,
}

extension ChartPeriodExt on ChartPeriod {
  String get label {
    switch (this) {
      case ChartPeriod.daily:
        return 'يومي';
      case ChartPeriod.weekly:
        return 'أسبوعي';
      case ChartPeriod.monthly:
        return 'شهري';
      case ChartPeriod.yearly:
        return 'سنوي';
    }
  }
}
