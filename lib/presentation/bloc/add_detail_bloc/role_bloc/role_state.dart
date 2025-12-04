part of 'role_bloc.dart';

abstract class RoleState{}

class FetchRoleState extends RoleState{
  RoleModel? roleModel;
  String err;
  FetchRoleState(this.roleModel, this.err);
}