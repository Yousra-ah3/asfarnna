import 'package:asfarnna/Features/navigation/presentation/manager/cubit/nav_cubit.dart';
import 'package:asfarnna/constant.dart';
import 'package:asfarnna/core/utils/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const AsfarnnaApp());
  
}

class AsfarnnaApp extends StatelessWidget {
  const AsfarnnaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NavCubit(),
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        routerConfig: AppRouter.router,
        theme: ThemeData.light().copyWith(
          
          scaffoldBackgroundColor: kPrimaryColor,
        ),
      ),
    );
  }
}
