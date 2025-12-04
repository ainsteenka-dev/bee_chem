import 'package:bee_chem/presentation/model/add_detail/submit_field_fail.dart';
import 'package:bee_chem/presentation/model/add_detail/submit_model_response.dart';

sealed class AddUserDetail{}

class AddUserDetailSuccess extends AddUserDetail{
  final SubmitModelResponse submitModelResponse;
  AddUserDetailSuccess(this.submitModelResponse);
}

class AddUserDetailFail extends AddUserDetail{
  final SubmitFailResponse submitFailResponse;
  AddUserDetailFail(this.submitFailResponse);
}