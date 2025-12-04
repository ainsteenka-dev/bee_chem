
part of 'submit_bloc.dart';

abstract class SubmitState{}

class SubmitDataState extends SubmitState{
  String? submitModelResponse;
  String error;
  SubmitDataState(this.submitModelResponse, this.error);
}