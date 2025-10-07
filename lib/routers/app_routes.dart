import 'package:go_router/go_router.dart';
import 'package:star_bucks/views/on_boarding_screen.dart';

var appRouters = GoRouter(routes: [
  GoRoute(
      path: "/",
      builder: (context, state) {
        return const OnBoardingScreen();
      })
]);
