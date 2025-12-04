import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../model/add_detail/add_user_model.dart';
import '../../../repository/add_details_repo/add_detail_repo.dart';
part 'submit_event.dart';
part 'submit_state.dart';

class SubmitBloc extends Bloc<SubmitEvent, SubmitState> {
  AddDetailRepo addDetailRepo;
  SubmitBloc(this.addDetailRepo) : super(SubmitDataState(null,"")) {
    on<SubmitData>((event, state) async {
      try {
        if(event.first_name.isNotEmpty&&
        event.address.isNotEmpty&&
        event.suburb.isNotEmpty&&

        event.postcode.isNotEmpty&&
        event.contact_number.isNotEmpty&&
        event.role_ids.toString().isNotEmpty&&
        event.status.toString().isNotEmpty){
          var data = await addDetailRepo.addUserDetails(
            event.first_name,
            event.address,
            event.latitude,
            event.longitude,
            event.suburb,
            event.state,
            event.postcode,
            event.country,
            event.contact_number,
            event.role_ids,
            event.status,
          );
          if(data is AddUserDetailSuccess){

                emit(SubmitDataState(data.submitModelResponse.message, ""));
          }else if(data is AddUserDetailFail){
            emit(SubmitDataState(data.submitFailResponse.message, ""));
          }

        }else{
          print(event.first_name);
          print(event.address);
          print(event.suburb);
          print(event.status);
          print(event.postcode);
          print(event.country);
          print(event.contact_number);

          emit(SubmitDataState(null, "Empty Fields not allowed"));
        }

      } catch (e) {
        emit(SubmitDataState(null, "Error Submitting Data"));
      }
    });
  }
}
