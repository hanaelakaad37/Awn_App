
import 'dart:io';

import 'package:awn/core/network/api_constants.dart';
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../manager/profile_bloc.dart';

class ProfileImgWidget extends StatefulWidget {
  final String? imageUrl;
  final String? fullName;
  final double size;
  final bool canEdit;

  const ProfileImgWidget({
    super.key,
    this.imageUrl,
    this.fullName,
    this.size = 140,
    this.canEdit = false,
  });

  @override
  State<ProfileImgWidget> createState() => _ProfileImgWidgetState();
}

class _ProfileImgWidgetState extends State<ProfileImgWidget> {
  final ImagePicker _picker = ImagePicker();

  String? _selectedImagePath;

  String? _resolveImageUrl(String? url) {
    if (url == null || url.trim().isEmpty) return null;

    final image = url.trim();

    if (image.startsWith('http://') ||
        image.startsWith('https://')) {
      return image;
    }

    final baseUrl = ApiConstants.baseURL.replaceAll(
      RegExp(r'/+$'),
      '',
    );

    final path = image.replaceFirst(RegExp(r'^/+'), '');

    return '$baseUrl/$path';
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedImage = await _picker.pickImage(
        source: source,
        imageQuality: 80,
      );

      if (pickedImage == null || !mounted) return;

      // عرض الصورة فور اختيارها
      setState(() {
        _selectedImagePath = pickedImage.path;
      });

      context.read<ProfileBloc>().add(
        UploadProfileImageEvent(imgPath: pickedImage.path),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppText.imagePickError),
        ),
      );
    }
  }

  Future<void> _deleteImage() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text(AppText.deleteProfileImageTitle),
          content: const Text(
            AppText.deleteProfileImageConfirm,
          ),
          actions: [
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, false),
              child: Text(AppText.cancel),
            ),
            TextButton(
              onPressed: () =>
                  Navigator.pop(dialogContext, true),
              child: const Text(
                AppText.delete,
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirm == true && mounted) {
      context.read<ProfileBloc>().add(
        DeleteProfileImageEvent(),
      );
    }
  }

  void _showImageOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      builder: (sheetContext) {
        final hasImage = widget.imageUrl != null &&
            widget.imageUrl!.trim().isNotEmpty;

        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(LucideIcons.image),
                title: const Text('اختيار صورة من المعرض'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickImage(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(LucideIcons.camera),
                title: const Text('التقاط صورة بالكاميرا'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _pickImage(ImageSource.camera);
                },
              ),
              if (hasImage)
                ListTile(
                  leading: const Icon(
                    LucideIcons.trash2,
                    color: Colors.red,
                  ),
                  title: const Text(
                    'حذف الصورة',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _deleteImage();
                  },
                ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final resolvedUrl = _resolveImageUrl(widget.imageUrl);

    ImageProvider? imageProvider;

    if (_selectedImagePath != null) {
      imageProvider = FileImage(File(_selectedImagePath!));
    }  else if (resolvedUrl != null) {
  imageProvider = CachedNetworkImageProvider(resolvedUrl);
  }

    final initial = widget.fullName != null &&
        widget.fullName!.trim().isNotEmpty
        ? widget.fullName!.trim()[0]
        : '؟';

    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileImageSuccess) {
          final newUrl = _resolveImageUrl(state.profile.imageUrl);

          if (newUrl != null) {
            CachedNetworkImageProvider(newUrl).evict();
          }

          setState(() {
            _selectedImagePath = null;
          });
        }

        if (state is ProfileImageError) {
          setState(() {
            _selectedImagePath = null;
          });
        }
      },
      child: GestureDetector(
        onTap: widget.canEdit ? _showImageOptions : null,
        child: Stack(
          children: [
            Container(
              width: widget.size,
              height: widget.size,
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.accent,
                  width: 2,
                ),
              ),
              child: CircleAvatar(
                backgroundColor: AppColors.mint,
                backgroundImage: imageProvider,
                child: imageProvider == null
                    ? Text(
                  initial,
                  style: TextStyle(
                    fontSize: widget.size * 0.3,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                )
                    : null,
              ),
            ),
            if (widget.canEdit)
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white,
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    LucideIcons.camera,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
