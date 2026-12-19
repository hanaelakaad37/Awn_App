import 'package:awn/modules/Layout/items_donation/domain/entities/item_donation_entity.dart';
import 'package:flutter/cupertino.dart';

class ResponseItemDonationModel extends ItemDonationEntity {
  ResponseItemDonationModel({
    required super.id,
    required super.userId,
    required super.donorName,
    super.campaignId,
    super.campaignTitle,
    required super.title,
    required super.description,
    required super.category,
    super.imageUrl,
    required super.status,
    required super.statusCode,
    super.assignedBeneficiaryId,
    super.assignedBeneficiaryName,
    required super.createdAt,
  });

  // تحويل القيمة إلى int بأمان
  static int? _parseInt(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    return int.tryParse(value.toString());
  }

  factory ResponseItemDonationModel.fromJson(Map<String, dynamic> json) {
    debugPrint('status: ${json['status']}');
    debugPrint('statusCode: ${json['statusCode']}');
    return ResponseItemDonationModel(
      id: _parseInt(json['id']) ?? 0,
      userId: _parseInt(json['userId']) ?? 0,
      donorName: json['donorName']?.toString() ?? '',
      campaignId: _parseInt(json['campaignId']),
      campaignTitle: json['campaignTitle']?.toString(),
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? '',
      imageUrl: json['imageUrl']?.toString(),
      status: json['status']?.toString() ?? '',
      statusCode: _parseInt(json['statusCode']) ?? 0,
      assignedBeneficiaryId: _parseInt(json['assignedBeneficiaryId']),
      assignedBeneficiaryName: json['assignedBeneficiaryName']?.toString(),
      createdAt: DateTime.parse(json['createdAt'].toString()),
    );
  }
}
