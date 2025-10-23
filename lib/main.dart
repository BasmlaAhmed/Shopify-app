import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:store_app_cubit_api/data/services/store_service.dart';
import 'package:store_app_cubit_api/viewmodel/cubit/store_cubit.dart';
import 'package:store_app_cubit_api/views/screens/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StoreCubit(StoreService())..getData(),
      child: ScreenUtilInit(
        designSize: const Size(360, 690),
        minTextAdapt: true,
        splitScreenMode: true,
        child: MaterialApp(debugShowCheckedModeBanner: false, home: SplashScreen()),
      ),
    );
  }
}
