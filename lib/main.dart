import 'package:eshop/app/app.dart';
import 'package:eshop/app/bloc_observer.dart';
import 'package:eshop/app/di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  // Set the BlocObserver to monitor all bloc state changes
  Bloc.observer = SimpleBlocObserver();

  setup();

  runApp(MyApp());
}
