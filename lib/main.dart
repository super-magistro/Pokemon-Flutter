import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/data_cubit.dart';
import 'repository/data_repository.dart';
import 'views/pages/accueil_screen.dart';
import 'views/pages/login_screen.dart';

void main() {
  final repository = DataRepository();
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final DataRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DataCubit(repository),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/login', // route de départ
        routes: {
          '/login': (context) => const LoginScreen(),
          '/accueil': (context) => const AccueilScreen(),
        },
      ),
    );
  }
}
