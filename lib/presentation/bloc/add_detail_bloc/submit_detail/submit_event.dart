part of 'submit_bloc.dart';

abstract class SubmitEvent{}
class SubmitData extends SubmitEvent{
String first_name;
String address;
String latitude;
String longitude;
String suburb;
String state;
String postcode;
String country;
String contact_number;
int role_ids;
int status;
SubmitData(this.first_name, this.address, this.latitude, this.longitude, this.suburb,
    this.state, this.postcode, this.country, this.contact_number, this.role_ids, this.status);



}
