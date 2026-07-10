import 'dart:io';

import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:shelf_static/shelf_static.dart';

import 'package:expense_tracker/routes.dart';

Future<void> main() async {
  final staticHandler = createStaticHandler(
    'web',
    defaultDocument: 'index.html',
  );

  final handler = Cascade().add(AppRoutes().router).add(staticHandler).handler;

  final server = await io.serve(
    logRequests().addHandler(handler),
    InternetAddress.anyIPv4,
    8080,
  );

  print('================================');
  print('Expense Tracker Started');
  print('http://localhost:${server.port}');
  print('================================');
}
