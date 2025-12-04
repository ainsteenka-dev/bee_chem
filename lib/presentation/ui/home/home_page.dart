import 'package:bee_chem/presentation/model/personal_detial_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/personal_detail_bloc/personal_detail_bloc.dart';
import '../add_detail_page/add_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<PersonalDetailBloc>().add(FetchPersonalDetail());
  }

  UserDataResponse? _apiResponse;
  List<UserData> _allUsers = [];
  List<UserData> _filteredUsers = [];
  String _currentQuery = "";
  void filterItems(String word) {
    if (word.isEmpty) {
      setState(() => _filteredUsers = List.from(_allUsers));
      return;
    }else{

        _currentQuery = word;


    }

    setState(() {
      _filteredUsers = _allUsers
          .where(
            (user) => (user.firstName ?? "").toLowerCase().contains(
              word.toLowerCase(),
            ),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<PersonalDetailBloc, PersonalDetailState>(
        builder: (BuildContext context, PersonalDetailState state) {
          if (state is PersonalDetailsLoaded) {
            final newUsers = state.data.data ?? [];

            // Only update _allUsers if the list has actually changed
            if (_allUsers != newUsers) {
              _allUsers = newUsers;

              // Apply search filter
              if (_currentQuery.isEmpty) {
                _filteredUsers = List.from(_allUsers);
              } else {
                _filteredUsers = _allUsers
                    .where((user) => (user.firstName ?? "")
                    .toLowerCase()
                    .contains(_currentQuery.toLowerCase()))
                    .toList();
              }
            }
          }

          return Column(
            children: [
              Stack(
                clipBehavior: Clip.hardEdge,
                children: [
                  Image.asset(
                    "assets/home_top.png",
                    height: 210,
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
                        "Personal Details List",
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
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              offset: Offset(1, 0),
                              spreadRadius: 2,
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: TextField(

                          onChanged: filterItems,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            hint: Text(
                              "search...",
                              style: TextStyle(color: Colors.grey),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    CircleAvatar(
                      backgroundColor: Color(0xFFF3BF11),
                      child: Text(
                        "GO",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10),
              Expanded(
                child: ListView.builder(
                  itemCount: _filteredUsers.length,
                  itemBuilder: (BuildContext context, int index) {
                    final user = _filteredUsers[index];

                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 10,
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  AddDetailPage(userID: user.id.toString()),
                            ),
                          ).then((success){
                            if(success == true){
                              context.read<PersonalDetailBloc>().add(FetchPersonalDetail());

                            }
                          });
                        },
                        child: Container(
                          width: double.infinity,
                          height: 150,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                offset: Offset(1, 0),
                                blurRadius: 9,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Color(0xFFF3BF11),
                                      child: Icon(Icons.people_outline),
                                    ),

                                    SizedBox(width: 12),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            user.firstName ?? "",
                                            style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          SizedBox(height: 3),
                                          Row(
                                            children: [
                                              Icon(Icons.call, size: 18),
                                              SizedBox(width: 5),
                                              Text(user.contactNumber ?? ""),
                                              SizedBox(width: 10),
                                              Icon(Icons.person, size: 18),
                                              SizedBox(width: 3),
                                              Flexible(
                                                child: Text(
                                                  (user.roleDetails != null && user.roleDetails!.isNotEmpty)
                                                      ? user.roleDetails!.map((e) => e.role ?? "").join(", ")
                                                      : ""
                                                  ,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),

                                    Container(
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.green),
                                        color: Colors.green.shade50,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 5,
                                        ),
                                        child: Text(
                                          "* Active",
                                          style: TextStyle(
                                            color: Colors.green,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                child: Divider(),
                              ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.location_on),
                                  SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      user.address ?? "",
                                      style: TextStyle(color: Colors.grey),
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFFF3BF11),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(300)),
        child: Icon(Icons.add, color: Colors.black),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddDetailPage(userID: '')),
          ).then((success){
            if(success == true){
              context.read<PersonalDetailBloc>().add(FetchPersonalDetail());

            }
          });
        },
      ),
    );
  }
}
