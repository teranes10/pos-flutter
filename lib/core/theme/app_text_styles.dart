import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  // Font Families
  static const String poppins = 'Poppins';
  static const String quicksand = 'Quicksand';

  // Logo Text
  static const TextStyle logo = TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: AppColors.primary, fontFamily: quicksand);

  // User Profile
  static const TextStyle userName = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
    fontFamily: quicksand,
  );

  static const TextStyle userRole = TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textMuted, fontFamily: quicksand);

  // Category
  static const TextStyle categoryTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
    fontFamily: quicksand,
  );

  static const TextStyle categorySubtitle = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.textAccent,
    fontFamily: quicksand,
  );

  static const TextStyle categoryViewAll = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.textSecondary,
    fontFamily: quicksand,
  );

  static const TextStyle categoryTab = TextStyle(fontSize: 12, fontWeight: FontWeight.w600, fontFamily: quicksand);

  // Product
  static const TextStyle productName = TextStyle(fontSize: 16, fontWeight: FontWeight.w600, fontFamily: quicksand);

  static const TextStyle productPrice = TextStyle(fontSize: 14, fontWeight: FontWeight.w700, fontFamily: quicksand);

  // Bill Header
  static const TextStyle billTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textSecondary,
    fontFamily: quicksand,
  );

  static const TextStyle billNumber = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.textTertiary,
    fontFamily: quicksand,
  );

  static const TextStyle billDateTime = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted,
    fontFamily: quicksand,
  );

  // Bill Item
  static const TextStyle billItemName = TextStyle(fontSize: 14, fontWeight: FontWeight.w700, fontFamily: quicksand);

  static const TextStyle billItemPrice = TextStyle(fontSize: 12, fontWeight: FontWeight.w700, fontFamily: quicksand);

  static const TextStyle billItemQuantity = TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textSecondary);

  static const TextStyle removeButton = TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.error, fontFamily: quicksand);

  // Payment
  static const TextStyle paymentLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    fontFamily: quicksand,
  );

  static const TextStyle paymentValue = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
    fontFamily: quicksand,
  );

  static const TextStyle paymentTotal = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
    fontFamily: quicksand,
  );

  static const TextStyle paymentTotalValue = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.success,
    fontFamily: quicksand,
  );

  static const TextStyle paymentSectionTitle = TextStyle(fontSize: 14, fontWeight: FontWeight.w700, fontFamily: quicksand);

  static const TextStyle paymentMethodLabel = TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.textDark);

  // Button
  static const TextStyle button = TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.white);

  // Search
  static const TextStyle searchHint = TextStyle(fontSize: 12, fontFamily: poppins);

  // Navbar
  static const TextStyle navLabel = TextStyle(fontSize: 12, fontWeight: FontWeight.w600, fontFamily: quicksand, color: AppColors.primary);
}
