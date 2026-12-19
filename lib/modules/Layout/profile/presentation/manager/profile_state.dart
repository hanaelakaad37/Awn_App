
part of 'profile_bloc.dart';

sealed class ProfileState extends Equatable {
  const ProfileState();

  @override
  List<Object?> get props => [];
}

final class ProfileInitial extends ProfileState {}

final class ProfileLoading extends ProfileState {}

final class ProfileSuccess extends ProfileState {
  final ProfileEntity profile;

  final DonationSummaryEntity? donationSummary;
  final bool isSummaryLoading;
  final String? summaryError;

  const ProfileSuccess(
      this.profile, {
        this.donationSummary,
        this.isSummaryLoading = false,
        this.summaryError,
      });

  ProfileSuccess copyWith({
    ProfileEntity? profile,
    DonationSummaryEntity? donationSummary,
    bool? isSummaryLoading,
    String? summaryError,
    bool clearSummaryError = false,
  }) {
    return ProfileSuccess(
      profile ?? this.profile,
      donationSummary: donationSummary ?? this.donationSummary,
      isSummaryLoading:
      isSummaryLoading ?? this.isSummaryLoading,
      summaryError: clearSummaryError
          ? null
          : summaryError ?? this.summaryError,
    );
  }

  @override
  List<Object?> get props => [
    profile,
    donationSummary,
    isSummaryLoading,
    summaryError,
  ];
}

final class ProfileError extends ProfileState {
  final String errorMessage;

  const ProfileError(this.errorMessage);

  @override
  List<Object?> get props => [errorMessage];
}

final class LogoutLoading extends ProfileState {}

final class LogoutSuccess extends ProfileState {}

final class LogoutError extends ProfileState {
  final String message;

  const LogoutError(this.message);

  @override
  List<Object?> get props => [message];
}

class UpdateProfileLoading extends ProfileState {
  final ProfileEntity profile;

  const UpdateProfileLoading(this.profile);

  @override
  List<Object?> get props => [profile];
}

class UpdateProfileSuccess extends ProfileState {
  final ProfileEntity profile;

  const UpdateProfileSuccess(this.profile);

  @override
  List<Object?> get props => [profile];
}

class UpdateProfileError extends ProfileState {
  final ProfileEntity profile;
  final String message;

  const UpdateProfileError({
    required this.profile,
    required this.message,
  });

  @override
  List<Object?> get props => [profile, message];
}

class ProfileImageLoading extends ProfileState {
  final ProfileEntity? profile;

  const ProfileImageLoading({this.profile});

  @override
  List<Object?> get props => [profile];
}

class ProfileImageSuccess extends ProfileState {
  final ProfileEntity profile;

  const ProfileImageSuccess(this.profile);

  @override
  List<Object?> get props => [profile];
}

class ProfileImageError extends ProfileState {
  final String message;
  final ProfileEntity? profile;

  const ProfileImageError(
      this.message, {
        this.profile,
      });

  @override
  List<Object?> get props => [message, profile];
}