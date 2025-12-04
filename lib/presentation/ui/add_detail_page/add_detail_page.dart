
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/add_detail_bloc/submit_detail/submit_bloc.dart';
import '../../bloc/each_user_bloc/each_user_bloc.dart';



class AddDetailPage extends StatefulWidget {
  final String? userID;
  const AddDetailPage({super.key, required this.userID});

  @override
  State<AddDetailPage> createState() => _AddDetailPageState();
}

class _AddDetailPageState extends State<AddDetailPage> {
  bool _isRoleSelectedOne = false;
  bool _isRoleSelectedTwo = false;
  bool _isRoleSelectedThree = false;
  bool status = false;
  final TextEditingController nameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController suburbController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController pincodeController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController contactNumController = TextEditingController();
  String roleId = "";
  String statusId = "";

  @override
  void dispose() {
    nameController.dispose();
    addressController.dispose();
    suburbController.dispose();
    stateController.dispose();
    pincodeController.dispose();
    countryController.dispose();
    contactNumController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    if(widget.userID?.isNotEmpty== true){
      context.read<EachUserBloc>().add(
        FetchEachUserDetail(widget.userID.toString()),
      );

    }


    // context.read<RoleBloc>().add(FetchAllRoles());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F2F8),
      body: MultiBlocListener(
        listeners: [
          BlocListener<SubmitBloc, SubmitState>(
            listener: (BuildContext context, SubmitState state) {
              if (state is SubmitDataState) {
                if (state.submitModelResponse != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        state.submitModelResponse!..toString(),
                      ),
                    ),
                  );
                  nameController.clear();
                  addressController.clear();
                  suburbController.clear();
                  stateController.clear();
                  pincodeController.clear();
                  countryController.clear();
                  contactNumController.clear();
                  Navigator.pop(context, true);

                }
                else if (state.error != null) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(state.error)));
                }
              }
            },
          ),
          BlocListener<EachUserBloc, EachUserState>(
            listener: (context, state) {
              if (state is FetchUserDetailState) {
                print(state.eachUserModel?.firstName);
if(state.eachUserModel?.roleDetails?[0].id == 1){
  setState(() {
    roleId = "1";
    _isRoleSelectedOne = true;
  });
}
else if(state.eachUserModel?.roleDetails?[0].id == 2){
  setState(() {
    roleId = "2";
    _isRoleSelectedTwo = true;
  });
}
else if(state.eachUserModel?.roleDetails?[0].id == 3){
  setState(() {
    roleId = "3";
    _isRoleSelectedThree = true;
  });
}
                    nameController.text = state.eachUserModel?.firstName ?? '';
                    addressController.text = state.eachUserModel?.address ?? '';
                    suburbController.text = state.eachUserModel?.suburb ?? '';
                    stateController.text = state.eachUserModel?.state ?? '';
                    pincodeController.text = state.eachUserModel?.postcode ?? '';
                    countryController.text = state.eachUserModel?.country ?? '';
                    contactNumController.text =
                        state.eachUserModel?.contactNumber ?? '';
                print("state.eachUserModel!.state =${state.eachUserModel!.status}");
                    if(state.eachUserModel!.status!.contains("1")){
                      setState(() {
                        statusId = "1";
                        status= true;
                      });

                    }else{
                      setState(() {
                        statusId= "0";
                        status =false;
                      });

                    }

              } else if (state is FetchUserLoadingState) {
              } else if (state is FetchUserErrorState) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
          ),
        ],
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  Image.asset(
                    "assets/home_top.png",
                    height: 200,
                    fit: BoxFit.fill,
                    width: double.infinity,
                  ),

                  Positioned(
                    top: 40,
                    left: 20,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.dashboard_outlined),
                    ),
                  ),

                  Positioned(
                    top: 40,
                    right: 20,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person),
                    ),
                  ),

                  Positioned(
                    bottom: 40,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Text(
                        "Personal Details",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 23,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text("Full name", style: TextStyle(color: Colors.black)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: TextField(
                  controller: nameController,
                  decoration: InputDecoration(
                    hint: Text("Please type"),
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text("Address", style: TextStyle(color: Colors.black)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: TextField(
                  controller: addressController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.location_on),
                    hint: Text("Please type"),
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text("Suburb", style: TextStyle(color: Colors.black)),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: TextField(
                  controller: suburbController,
                  decoration: InputDecoration(
                    hint: Text("Please type"),
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            "State",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          child: TextField(
                            controller: stateController,
                            decoration: InputDecoration(
                              hint: Text("Please type"),
                              fillColor: Colors.white,
                              filled: true,
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Text(
                            "Post code",
                            style: TextStyle(color: Colors.black),
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          child: TextField(
                            controller: pincodeController,
                            decoration: InputDecoration(
                              hint: Text("Please type"),
                              fillColor: Colors.white,
                              filled: true,
                              border: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Contact number",
                  style: TextStyle(color: Colors.black),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: TextField(
                  controller: contactNumController,
                  decoration: InputDecoration(
                    hint: Text("Please type"),
                    fillColor: Colors.white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text("Role", style: TextStyle(color: Colors.black)),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                child: Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            checkColor: Colors.white,
                            activeColor: Color(0xFFF3BF11),
                            value: _isRoleSelectedOne,
                            onChanged: (value) {
                              setState(() {
                                roleId = "1";
                                _isRoleSelectedOne = value!;
                                _isRoleSelectedTwo = false;
                                _isRoleSelectedThree = false;
                              });
                            },
                          ),
                          Text("Colony Owner"),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            checkColor: Colors.white,
                            activeColor: Color(0xFFF3BF11),
                            value: _isRoleSelectedTwo,
                            onChanged: (value) {
                              setState(() {
                                roleId = "2";
                                _isRoleSelectedTwo = value!;
                                _isRoleSelectedOne = false;
                                _isRoleSelectedThree = false;
                              });
                            },
                          ),
                          Text("Chem Applicator"),
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Checkbox(
                            checkColor: Colors.white,
                            activeColor: Color(0xFFF3BF11),
                            value: _isRoleSelectedThree,
                            onChanged: (value) {
                              setState(() {
                                roleId = "3";
                                _isRoleSelectedOne = false;
                                _isRoleSelectedTwo = false;
                                _isRoleSelectedThree = value!;
                              });
                            },
                          ),
                          Text("Land Owner"),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  "Additional notes",
                  style: TextStyle(color: Colors.black),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    minLines: 5,
                    maxLines: 10,
                    decoration: InputDecoration(
                      hintText: "please type...",
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Status"),
                        Switch(

                          value: status,
                          onChanged: (value) {
                            if (value == true) {
                              statusId = "1";
                            } else {
                              statusId = "0";
                            }
                            setState(() {
                              status = value;
                            });
                          },
                          activeColor: Colors.white,
                          activeTrackColor:
                              Colors.green,
                          inactiveThumbColor:
                              Colors.white,
                          inactiveTrackColor:
                              Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, true);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        foregroundColor: Colors.black,
                      ),
                      child: Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        context.read<SubmitBloc>().add(
                          SubmitData(
                            nameController.text,
                            addressController.text,
                            "1.01920129",
                            "1.190112",
                            suburbController.text,
                            stateController.text,
                            pincodeController.text,
                            countryController.text,
                            contactNumController.text,
                              roleId.isEmpty?
                              int.parse("0"):
                            int.parse(roleId),
                              statusId.isEmpty?
                            int.parse("0"):
                            int.parse(statusId),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFF3BF11),
                        foregroundColor: Colors.black,
                      ),
                      child: Text("Save"),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
