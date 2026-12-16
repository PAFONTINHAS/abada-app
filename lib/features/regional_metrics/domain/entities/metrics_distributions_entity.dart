class MetricsDistributionsEntity {

  MetricsDistributionsEntity({
    required this.beltDistribution,
    required this.paymentDistribution,
  });

  Map<String, int> beltDistribution;
  Map<String, int> paymentDistribution;

}