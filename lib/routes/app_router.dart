import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';
import '../models/task_item.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/task_detail_screen.dart';
import '../screens/task_form_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  redirect: (context, state) {
    final loggedIn = FirebaseAuth.instance.currentUser != null;
    final goingAuth = state.matchedLocation == '/login' ||
        state.matchedLocation == '/signup';

    if (!loggedIn && !goingAuth) return '/login';
    if (loggedIn && goingAuth) return '/home';
    return null;
  },
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/task-form',
      builder: (context, state) {
        final task = state.extra as TaskItem?;
        return TaskFormScreen(existingTask: task);
      },
    ),
    GoRoute(
      path: '/task-detail',
      builder: (context, state) {
        final task = state.extra as TaskItem;
        return TaskDetailScreen(task: task);
      },
    ),
  ],
);
