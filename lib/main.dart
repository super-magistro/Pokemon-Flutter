import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/data_cubit.dart';
import 'bloc/combat_cubit.dart';
import 'repository/data_repository.dart';
import 'views/pages/login_screen.dart';
import 'views/pages/home_screen.dart';

void main() {
  final repository = DataRepository();
  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final DataRepository repository;
  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => DataCubit(repository)),
        BlocProvider(create: (_) => CombatCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/homescreen': (context) => const HomeScreen(),
        },
      ),
    );
  }
}
