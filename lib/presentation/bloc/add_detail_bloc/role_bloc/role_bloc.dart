import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../model/role_model.dart';
import '../../../repository/role_repo/role_repo.dart';
part 'role_event.dart';
part 'role_state.dart';

class RoleBloc extends Bloc<RoleEvent, RoleState>{
  RoleRepository roleRepository;
  RoleBloc(this.roleRepository):super(FetchRoleState(null, "")){
    on<FetchAllRoles>((event , emit) async {
try{
  var data = await roleRepository.fetchRoles();

  emit(FetchRoleState(data, ""));
}catch(e){
  emit(FetchRoleState(null, "error"));
}});
  }
}