
part of 'each_user_bloc.dart';

abstract class EachUserState {}

class FetchUserDetailInitial extends EachUserState {}

class FetchUserDetailState extends EachUserState {
  final EachUserModel? eachUserModel;
  FetchUserDetailState(this.eachUserModel);
}

class FetchUserLoadingState extends EachUserState {}

class FetchUserErrorState extends EachUserState {
  final String message;
  FetchUserErrorState(this.message);
}