class DonationSummaryEntity {
  final int userId;
  final String currency;
  final double totalContributions;
  final int donationsCount;
  final int familiesReached;
  final int approvedInKindItemsCount;
  final int inKindItemsCount;
  final int year;
  final int month;
  final DateTime fromUtc;
  final DateTime toUtc;
  final double monthlyContributions;
  final int monthlyDonationsCount;
  final int monthlyFamiliesReached;
  final String familiesReachedBasis;
  final DateTime generatedAtUtc;

  const DonationSummaryEntity({
    required this.userId,
    required this.currency,
    required this.totalContributions,
    required this.donationsCount,
    required this.familiesReached,
    required this.approvedInKindItemsCount,
    required this.inKindItemsCount,
    required this.year,
    required this.month,
    required this.fromUtc,
    required this.toUtc,
    required this.monthlyContributions,
    required this.monthlyDonationsCount,
    required this.monthlyFamiliesReached,
    required this.familiesReachedBasis,
    required this.generatedAtUtc,
  });
}
