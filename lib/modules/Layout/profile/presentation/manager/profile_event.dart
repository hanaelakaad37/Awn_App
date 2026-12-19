
part of 'profile_bloc.dart';

sealed class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

final class GetProfileEvent extends ProfileEvent {}

class GetDonationSummaryEvent extends ProfileEvent {
  final int userId;
  final int year;
  final int month;

  const GetDonationSummaryEvent({
    required this.userId,
    required this.year,
    required this.month,
  });

  @override
  List<Object?> get props => [userId, year, month];
}

class UpdateProfileEvent extends ProfileEvent {
  final ProfileEntity data;

  const UpdateProfileEvent(this.data);

  @override
  List<Object?> get props => [data];
}

final class LogoutEvent extends ProfileEvent {}

class UploadProfileImageEvent extends ProfileEvent {
  final String imgPath;

  const UploadProfileImageEvent({
    required this.imgPath,
  });

  @override
  List<Object?> get props => [imgPath];
}

class DeleteProfileImageEvent extends ProfileEvent {}
