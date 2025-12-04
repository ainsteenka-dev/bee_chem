part of 'each_user_bloc.dart';
abstract class EachUserEvent{}


class FetchEachUserDetail extends EachUserEvent{
  String userID;
  FetchEachUserDetail(this.userID);
}