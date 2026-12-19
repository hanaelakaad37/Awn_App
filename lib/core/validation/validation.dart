import '../theme/text/app_text.dart';

class Validation {
  static String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valEnterFullName;
    }

    if (value.trim().length < 3) {
      return AppText.valFullNameLength;
    }

    return null;
  }

  static String? validateMobileNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valEnterPhone;
    }

    final regex = RegExp(r'^01[0125][0-9]{8}$');

    if (!regex.hasMatch(value.trim())) {
      return AppText.valInvalidPhone;
    }

    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valEnterEmail;
    }

    final regex = RegExp(r'^[\w.-]+@([\w-]+\.)+[\w-]{2,}$');

    if (!regex.hasMatch(value.trim())) {
      return AppText.valInvalidEmail;
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppText.valEnterPassword;
    }

    if (value.length < 6) {
      return AppText.valPasswordLength;
    }

    return null;
  }

  static String? validateConfirmPassword(
    String? value, {
    required String password,
  }) {
    if (value == null || value.isEmpty) {
      return AppText.valConfirmPassword;
    }

    if (value != password) {
      return AppText.valPasswordMismatch;
    }

    return null;
  }

  static String? validateCategory(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valSelectCategory;
    }
    return null;
  }

  static String? validateCampaign(String? value) {
    return null;
  }

  static String? validateItemName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valEnterItemName;
    }
    return null;
  }

  static String? validateItemDescription(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valEnterItemDesc;
    }
    return null;
  }

  static String? validateDropDownButtonFormField(String? value) {
    if (value == null || value.isEmpty) {
      return AppText.valSelectCategory;
    }
    return null;
  }

  static String? validateOtp(String? value, {int length = 6}) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valEnterOtp;
    }

    if (value.trim().length != length) {
      return 'رمز التحقق يجب أن يكون $length أرقام';
    }

    return null;
  }

  static String? validateDonationAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valEnterDonationAmount;
    }

    final amount = double.tryParse(value);

    if (amount == null) {
      return AppText.valEnterValidAmount;
    }

    if (amount <= 0) {
      return AppText.valAmountGreaterThanZero;
    }

    if (value.startsWith('0') && !value.startsWith('0.')) {
      return AppText.valAmountNoLeadingZero;
    }

    return null;
  }

  // التحقق من اختيار غرض التبرع
  static String? validateDonationPurpose(bool isSelected) {
    if (!isSelected) {
      return AppText.valSelectDonationPurpose;
    }
    return null;
  }

  // التحقق من اختيار الحملة
  static String? validateCampaigns(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valSelectCampaign;
    }

    if (int.tryParse(value) == null) {
      return AppText.valInvalidCampaign;
    }

    return null;
  }

  // التحقق من طريقة الدفع
  static String? validatePaymentMethod(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppText.valSelectPaymentMethod;
    }

    return null;
  }
}
