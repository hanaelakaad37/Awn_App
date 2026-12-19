import 'dart:io';

import 'package:awn/core/theme/text/app_text.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/theme/app_colors/app_colors.dart';

class UploadImageWidget extends StatelessWidget {
  final void Function()? onTap;
  final String? imagePath;

  const UploadImageWidget({super.key, required this.onTap, this.imagePath});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: MediaQuery.sizeOf(context).height * 0.25,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: AppColors.circles.withValues(alpha: 0.4),
            width: 1.8,
          ),
        ),
        child: imagePath != null
            ? ClipRRect(
                borderRadius: BorderRadius.circular(26),
                child: Image.file(
                  File(imagePath!),
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: MediaQuery.sizeOf(context).width * 0.180,
                    height: MediaQuery.sizeOf(context).width * 0.180,
                    decoration: BoxDecoration(
                      color: AppColors.mint,
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: const Icon(
                      Icons.camera_alt_outlined,
                      color: AppColors.accent,
                      size: 38,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(AppText.addItemImage, style: theme.titleMedium),
                  const SizedBox(height: 6),
                  Text(
                    AppText.selectOrTakePhoto,
                    style: theme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
