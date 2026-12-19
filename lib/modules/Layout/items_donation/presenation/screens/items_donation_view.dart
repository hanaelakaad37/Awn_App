import 'package:awn/core/di/app_di.dart';
import 'package:awn/core/theme/app_colors/app_colors.dart';
import 'package:awn/core/theme/text/app_text.dart';
import 'package:awn/modules/Layout/profile/presentation/manager/profile_bloc.dart';
import 'package:awn/core/validation/validation.dart';
import 'package:awn/core/widgets/custom_button.dart';
import 'package:awn/core/widgets/custom_text_input.dart';
import 'package:awn/modules/Layout/items_donation/domain/entities/request_item_donation_entity.dart';
import 'package:awn/modules/Layout/items_donation/presenation/screens/widgets/custom_dropdown_button_form_field.dart';
import 'package:awn/modules/Layout/items_donation/presenation/screens/widgets/dropdown_skeleton_widget.dart';
import 'package:awn/modules/Layout/items_donation/presenation/screens/widgets/pickup_from_home_widget.dart';
import 'package:awn/modules/Layout/items_donation/presenation/screens/widgets/upload_image_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../../core/services/snackbar/Snackbar_service.dart';
import '../../../campaign/presentation/manager/campaigns_bloc.dart';
import '../manager/item_donation_bloc.dart';

class ItemsDonationView extends StatefulWidget {
  const ItemsDonationView({super.key});

  @override
  State<ItemsDonationView> createState() => _ItemsDonationViewState();
}

class _ItemsDonationViewState extends State<ItemsDonationView> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _itemNameController = TextEditingController();

  final TextEditingController _itemDescriptionController =
      TextEditingController();

  String? selectedCategory;
  String? selectedCampaign = 'general';

  String? _selectedImagePath;

  int? get selectedCampaignId {
    if (selectedCampaign == null || selectedCampaign == 'general') {
      return null;
    }

    return int.tryParse(selectedCampaign!);
  }

  @override
  void initState() {
    super.initState();

    final campaignsBloc = context.read<CampaignsBloc>();

    if (!campaignsBloc.state.categoriesLoaded &&
        !campaignsBloc.state.categoriesLoading) {
      campaignsBloc.add(const GetCategoriesEvent());
    }

    if (!campaignsBloc.state.inKindCampaignsLoaded &&
        !campaignsBloc.state.inKindCampaignsLoading) {
      campaignsBloc.add(const GetInKindCampaignsEvent());
    }
  }

  @override
  void dispose() {
    _itemNameController.dispose();
    _itemDescriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined),
                title: const Text('التقاط صورة بالكاميرا'),
                onTap: () {
                  Navigator.pop(context, ImageSource.camera);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined),
                title: const Text('اختيار صورة من المعرض'),
                onTap: () {
                  Navigator.pop(context, ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );

    if (source == null || !mounted) return;

    final picker = ImagePicker();

    final pickedImage = await picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (pickedImage != null && mounted) {
      setState(() {
        _selectedImagePath = pickedImage.path;
      });
    }
  }

  void _submitDonation() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedCategory == null) {
      return;
    }

    final request = RequestItemDonationEntity(
      title: _itemNameController.text.trim(),
      description: _itemDescriptionController.text.trim(),
      category: selectedCategory!,
      campaignId: selectedCampaignId,
      imagePath: _selectedImagePath,
    );

    context.read<ItemDonationBloc>().add(AddItemDonationEvent(data: request));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return BlocConsumer<ItemDonationBloc, ItemDonationState>(
      listener: (context, donationState) {
        if (donationState is ItemDonationSuccess) {
          getIt<ProfileBloc>().add(GetProfileEvent());

          BotToastService.showSuccessMessage('تم إرسال التبرع بنجاح');

          _formKey.currentState?.reset();
          _itemNameController.clear();
          _itemDescriptionController.clear();

          setState(() {
            selectedCategory = null;
            selectedCampaign = 'general';
            _selectedImagePath = null;
          });
        }

        if (donationState is ItemDonationFailure) {
          BotToastService.showErrorMessage(donationState.message);
        }
      },
      builder: (context, donationState) {
        final isLoading = donationState is ItemDonationLoading;

        return Scaffold(
          backgroundColor: AppColors.background,

          appBar: AppBar(
            leading: Padding(
              padding: const EdgeInsets.all(4.0),
              child: GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
              ),
            ),
            centerTitle: true,
            title: Column(
              spacing: 8,
              children: [
                Text(AppText.itemsDonationTitle, style: theme.titleSmall),
                Text(
                  AppText.itemsDonationSubtitle2,
                  style: theme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),

          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  spacing: 8,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    UploadImageWidget(
                      onTap: _pickImage,
                      imagePath: _selectedImagePath,
                    ),

                    Text(AppText.itemName, style: theme.titleSmall),
                    CustomTextInput(
                      hintText: AppText.itemNameHint,
                      controller: _itemNameController,
                      validator: Validation.validateItemName,
                    ),

                    BlocBuilder<CampaignsBloc, CampaignsState>(
                      builder: (context, state) {
                        final selectedCategoryEntity = state.categories
                            .where(
                              (category) => category.name == selectedCategory,
                            )
                            .firstOrNull;

                        final filteredCampaigns = state.inKindCampaigns.where((
                          campaign,
                        ) {
                          return selectedCategoryEntity != null &&
                              campaign.categoryId == selectedCategoryEntity.id;
                        }).toList();

                        final campaignValues = [
                          'general',
                          ...filteredCampaigns.map(
                            (campaign) => campaign.id.toString(),
                          ),
                        ];

                        final safeSelectedCampaign =
                            campaignValues.contains(selectedCampaign)
                            ? selectedCampaign
                            : 'general';

                        final campaignLabels = <String, String>{
                          'general': AppText.generalDonationOption,
                          for (var campaign in filteredCampaigns)
                            campaign.id.toString(): campaign.title,
                        };

                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(AppText.category, style: theme.titleSmall),

                            if (state.categoriesLoading)
                              const DropdownSkeletonWidget()
                            else
                              CustomDropdownButtonFormField(
                                selectedCategory: selectedCategory,
                                items: state.categories
                                    .map((category) => category.name)
                                    .toList(),
                                validator: Validation.validateCategory,
                                onChanged: (value) {
                                  setState(() {
                                    selectedCategory = value;
                                    selectedCampaign = 'general';
                                  });
                                },
                              ),

                            const SizedBox(height: 8),

                            Text(
                              AppText.targetCampaignOptional,
                              style: theme.titleSmall,
                            ),

                            if (state.inKindCampaignsLoading)
                              const DropdownSkeletonWidget()
                            else
                              CustomDropdownButtonFormField(
                                key: ValueKey(selectedCategory),
                                selectedCategory: safeSelectedCampaign,
                                items: campaignValues,
                                itemLabels: campaignLabels,
                                hintText: AppText.generalDonationOption,
                                validator: null,
                                onChanged: (value) {
                                  setState(() {
                                    selectedCampaign = value;
                                  });
                                },
                              ),

                            if (state.inKindCampaignsError != null)
                              Padding(
                                padding: const EdgeInsets.only(top: 8),
                                child: Text(
                                  state.inKindCampaignsError!,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              ),
                          ],
                        );
                      },
                    ),

                    Text(
                      AppText.itemDescriptionAndCondition,
                      style: theme.titleSmall,
                    ),
                    CustomTextInput(
                      hintText: AppText.itemDescriptionHint,
                      controller: _itemDescriptionController,
                      validator: Validation.validateItemDescription,
                      maxLines: 8,
                      minLines: 5,
                    ),

                    const PickupFromHomeWidget(),

                    CustomButton(
                      onPressed: isLoading ? null : _submitDonation,
                      text: isLoading
                          ? 'جاري إرسال التبرع...'
                          : AppText.submitDonation,
                      btnColor: AppColors.accent,
                      btnTextColor: AppColors.white,
                      radius: 16,
                      width: double.infinity,
                      height: MediaQuery.of(context).size.height * 0.064,
                      suffixIcon: isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                color: AppColors.white,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(
                              Icons.arrow_back_ios_new,
                              color: AppColors.white,
                            ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
