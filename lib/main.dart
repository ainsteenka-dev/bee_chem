
import 'package:bee_chem/presentation/bloc/add_detail_bloc/role_bloc/role_bloc.dart';
import 'package:bee_chem/presentation/bloc/add_detail_bloc/submit_detail/submit_bloc.dart';
import 'package:bee_chem/presentation/bloc/each_user_bloc/each_user_bloc.dart';
import 'package:bee_chem/presentation/bloc/login_bloc/login_bloc.dart';
import 'package:bee_chem/presentation/bloc/personal_detail_bloc/personal_detail_bloc.dart';
import 'package:bee_chem/presentation/repository/add_details_repo/add_detail_repo.dart';
import 'package:bee_chem/presentation/repository/each_user_repo/each_user_rep.dart';
import 'package:bee_chem/presentation/repository/login_repo/login_repository.dart';
import 'package:bee_chem/presentation/repository/personal_detail_repo/personal_detatil_repo.dart';
import 'package:bee_chem/presentation/repository/role_repo/role_repo.dart';
import 'package:bee_chem/presentation/ui/login/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (_) => LoginRepository(),
        ),
        RepositoryProvider(
          create: (_) => PersonalDetailRepo(),
        ),
        RepositoryProvider(create: (_)=> RoleRepository()),
        RepositoryProvider(create: (_)=>AddDetailRepo()),
        RepositoryProvider(create: (_)=> EachUserRepo())
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => LoginBloc(context.read<LoginRepository>()),
          ),
          BlocProvider(
            create: (context) =>
                PersonalDetailBloc(context.read<PersonalDetailRepo>()),
          ),
          BlocProvider(create: (context)=>RoleBloc(context.read<RoleRepository>()) ),
          BlocProvider(create: (context)=> SubmitBloc(context.read<AddDetailRepo>())),
          BlocProvider(create: (context)=>EachUserBloc(context.read<EachUserRepo>()))
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BEE CHEM',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const LoginPage(),
    );
  }
}
