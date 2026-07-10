import 'package:shelf/shelf.dart';
import 'package:shelf_router/shelf_router.dart';

class AppRoutes {
  Router get router {
    final router = Router();

    router.get('/hello', (Request request) {
      return Response.ok('Expense Tracker API Running');
    });

    return router;
  }
}
