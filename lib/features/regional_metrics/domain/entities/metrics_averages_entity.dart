class MetricsAveragesEntity {

  const MetricsAveragesEntity({
    required this.classesPerProfessor,
    required this.studentsPerClass,
    required this.subscriptionsPerEvent,
    required this.ticketAverage,
  });

  final double classesPerProfessor;
  final double studentsPerClass;
  final double subscriptionsPerEvent;
  final double ticketAverage;
}