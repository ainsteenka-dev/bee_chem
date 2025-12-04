import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/personal_detial_model.dart';
import '../../repository/personal_detail_repo/personal_detatil_repo.dart';
part 'personal_detail_event.dart';
part 'personal_detail_state.dart';

class PersonalDetailBloc extends Bloc<PersonalDetailEvent, PersonalDetailState> {
  final PersonalDetailRepo personalDetailRepo;

  PersonalDetailBloc(this.personalDetailRepo)
      : super(PersonalDetailsLoading()) {

    on<FetchPersonalDetail>((event, emit) async {
      emit(PersonalDetailsLoading());
      try {
        var data = await personalDetailRepo.fetchPersonalData();
        emit(PersonalDetailsLoaded(data));
      } catch (e) {
        emit(PersonalDetailsError("Failed to load data"));
      }
    });
  }
}

