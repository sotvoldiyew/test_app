import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:test_app/core/datasource/event_db.dart';
import 'package:test_app/core/repository/event_repository.dart';
import 'package:test_app/feature/add_event/bloc/add_event_bloc.dart';

import 'app.dart';
import 'feature/home/bloc/calendar_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.windows ||
          defaultTargetPlatform == TargetPlatform.linux ||
          defaultTargetPlatform == TargetPlatform.macOS)) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }



  final eventRepository = EventRepository(EventDB.instance);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => CalendarBloc(eventRepository)..add(LoadEvents()),
        ),
        BlocProvider(
          create: (_) => AddEventBloc(EventDB.instance),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
