import '../../domain/entities/donation_summary_entity.dart';

class DonationSummaryModel extends DonationSummaryEntity {
  const DonationSummaryModel({
    required super.userId,
    required super.currency,
    required super.totalContributions,
    required super.donationsCount,
    required super.familiesReached,
    required super.approvedInKindItemsCount,
    required super.inKindItemsCount,
    required super.year,
    required super.month,
    required super.fromUtc,
    required super.toUtc,
    required super.monthlyContributions,
    required super.monthlyDonationsCount,
    required super.monthlyFamiliesReached,
    required super.familiesReachedBasis,
    required super.generatedAtUtc,
  });

  static int _parseInt(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }

  static double _parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is double) return value;
    if (value is int) return value.toDouble();
    return double.tryParse(value.toString()) ?? 0.0;
  }

  factory DonationSummaryModel.fromJson(Map<String, dynamic> json) {
    final thisMonth = json['thisMonth'] is Map<String, dynamic>
        ? json['thisMonth'] as Map<String, dynamic>
        : null;

    return DonationSummaryModel(
      userId: _parseInt(json['userId']),
      currency: json['currency']?.toString() ?? 'ج.م',
      totalContributions: _parseDouble(json['totalContributions']),
      donationsCount: _parseInt(json['donationsCount']),
      familiesReached: _parseInt(json['familiesReached']),
      approvedInKindItemsCount: _parseInt(json['approvedInKindItemsCount']),
      inKindItemsCount: _parseInt(json['inKindItemsCount']),
      year: _parseInt(thisMonth?['year']),
      month: _parseInt(thisMonth?['month']),
      fromUtc:
          DateTime.tryParse(thisMonth?['fromUtc']?.toString() ?? '') ??
          DateTime.now(),
      toUtc:
          DateTime.tryParse(thisMonth?['toUtc']?.toString() ?? '') ??
          DateTime.now(),
      monthlyContributions: _parseDouble(
        thisMonth?['contributions'] ?? thisMonth?['monthlyContributions'],
      ),
      monthlyDonationsCount: _parseInt(
        thisMonth?['donationsCount'] ?? thisMonth?['monthlyDonationsCount'],
      ),
      monthlyFamiliesReached: _parseInt(
        thisMonth?['familiesReached'] ?? thisMonth?['monthlyFamiliesReached'],
      ),
      familiesReachedBasis: json['familiesReachedBasis']?.toString() ?? '',
      generatedAtUtc:
          DateTime.tryParse(json['generatedAtUtc']?.toString() ?? '') ??
          DateTime.now(),
    );
  }
}
