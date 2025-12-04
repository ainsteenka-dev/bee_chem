part of 'personal_detail_bloc.dart';

abstract class PersonalDetailState{}



class PersonalDetailsLoading extends PersonalDetailState {}

class PersonalDetailsLoaded extends PersonalDetailState {
  final UserDataResponse data;
  PersonalDetailsLoaded(this.data);
}

class PersonalDetailsError extends PersonalDetailState {
  final String message;
  PersonalDetailsError(this.message);
}