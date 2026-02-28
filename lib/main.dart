import 'dart:async';

import 'package:flutter/material.dart';

import 'src/app.dart';

void main([List<String>? args]) => runZonedGuarded<void>(
      () async {
        runApp(const App());
      },
      (error, stackTrace) => debugPrint('$error\n$stackTrace'),
    );
