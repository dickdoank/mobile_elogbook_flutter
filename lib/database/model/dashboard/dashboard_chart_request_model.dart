enum ShowUpChart { procedureLogChart, researchChart, examRequiredChart }

enum PeriodicFilter { week, month, year }

extension ShowUpChartX on ShowUpChart {
  String get value => switch (this) {
    ShowUpChart.procedureLogChart => 'procedureLogChart',
    ShowUpChart.researchChart => 'researchChart',
    ShowUpChart.examRequiredChart => 'examRequiredChart',
  };
}

extension PeriodicFilterX on PeriodicFilter {
  String get value => switch (this) {
    PeriodicFilter.week => 'week',
    PeriodicFilter.month => 'month',
    PeriodicFilter.year => 'year',
  };
}

class DashboardChartRequest {
  final ShowUpChart chart;
  final PeriodicFilter period;

  DashboardChartRequest({required this.chart, required this.period});

  Map<String, dynamic> toJson() => {
    "showUpChart": chart.value,
    "periodicFilter": period.value,
  };
}
