import 'package:go_router/go_router.dart';
import 'package:myapp/src/screens/active_session_page.dart';
import 'package:myapp/src/screens/booking_page.dart';
import 'package:myapp/src/screens/history_page.dart';
import 'package:myapp/src/screens/home_page.dart';
import 'package:myapp/src/screens/login_page.dart';
import 'package:myapp/src/screens/profile_page.dart';
import 'package:myapp/src/screens/qr_scan_page.dart';
import 'package:myapp/src/screens/register_page.dart';
import 'package:myapp/src/screens/splash_page.dart';
import 'package:myapp/src/screens/station_detail_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (ctx, state) => const SplashPage()),
    GoRoute(path: '/login', builder: (ctx, state) => const LoginPage()),
    GoRoute(path: '/register', builder: (ctx, state) => const RegisterPage()),
    GoRoute(path: '/home', builder: (ctx, state) => const HomePage()),
    GoRoute(
      path: '/station/:id',
      builder: (ctx, state) {
        final id = state.pathParameters['id']!;
        return StationDetailPage(stationId: id);
      },
    ),
    GoRoute(
      path: '/booking/:id',
      builder: (ctx, state) {
        final id = state.pathParameters['id']!;
        return BookingPage(stationId: id);
      },
    ),
    GoRoute(path: '/scan', builder: (ctx, state) => const QrScanPage()),
    GoRoute(
      path: '/session/:id',
      builder: (ctx, state) {
        final id = state.pathParameters['id']!;
        return ActiveSessionPage(sessionId: id);
      },
    ),
    GoRoute(path: '/history', builder: (ctx, state) => const HistoryPage()),
    GoRoute(path: '/profile', builder: (ctx, state) => const ProfilePage()),
  ],
);
