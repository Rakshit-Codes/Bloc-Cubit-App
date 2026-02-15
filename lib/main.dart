// import 'package:bloc_cubit_app/bloc/home_page.dart';
// import 'package:bloc_cubit_app/cubit/home_cubit.dart';
// import 'package:bloc_cubit_app/cubit/internet_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => InternetCubit(),
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: const BlocHomePage(),
//       ),
//     );
//   }
// }



import 'package:bloc_cubit_app/bloc/home_page.dart';
import 'package:bloc_cubit_app/bloc/internet_bloc/internet_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => InternetBloc(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: BlocHomePage(),
      ),
    );
  }
}