
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/each_person_detail.dart';
import '../../repository/each_user_repo/each_user_rep.dart';

part 'each_user_event.dart';
part 'each_user_state.dart';

class EachUserBloc extends Bloc<EachUserEvent, EachUserState>{
  EachUserRepo eachUserRepo;
  EachUserBloc(this.eachUserRepo) : super(FetchUserDetailState(null)) {
    on<FetchEachUserDetail>((event, emit) async {
      emit(FetchUserLoadingState());

      try {
        var data = await eachUserRepo.fetchEachUserData(event.userID);
        print("emitting ${data.firstName}");
        emit(FetchUserDetailState(data));
      } catch (e) {
        print("cating erroe");
        emit(FetchUserErrorState(e.toString()));
      }
    });
  }
}