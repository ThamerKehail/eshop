import 'package:eshop/app/app.dart';
import 'package:eshop/app/bloc_observer.dart';
import 'package:eshop/app/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  // Set the BlocObserver to monitor all bloc state changes
  Bloc.observer = SimpleBlocObserver();

  await setup();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: MyApp(),
    ),
  );
}
