import 'package:go_router/go_router.dart';
import 'pages/pages.dart';

final router = GoRouter(
  initialLocation: '/signup',

  routes: [
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpPage(),
    ),

    GoRoute(
      path: '/',
      builder: (context, state) => const HomeTabs(),

      routes: [
        GoRoute(
          path: 'courses/:id',
          builder: (context, state) {
            return CourseDetailPage(
              id: state.pathParameters['id']!,
            );
          },
        ),
      ],
    ),
  ],
);
