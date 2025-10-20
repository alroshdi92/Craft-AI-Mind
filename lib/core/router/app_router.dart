import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:craft_mind_ai/core/providers/auth_provider.dart';
import 'package:craft_mind_ai/features/auth/presentation/pages/login_page.dart';
import 'package:craft_mind_ai/features/auth/presentation/pages/register_page.dart';
import 'package:craft_mind_ai/features/client/presentation/pages/home_page.dart';
import 'package:craft_mind_ai/features/client/presentation/pages/workshop_detail_page.dart';
import 'package:craft_mind_ai/features/client/presentation/pages/chatbot_page.dart';
import 'package:craft_mind_ai/features/client/presentation/pages/design_input_page.dart';
import 'package:craft_mind_ai/features/client/presentation/pages/results_page.dart';
import 'package:craft_mind_ai/features/client/presentation/pages/confirmation_page.dart';
import 'package:craft_mind_ai/features/client/presentation/pages/chat_page.dart';
import 'package:craft_mind_ai/features/admin/presentation/pages/admin_dashboard_page.dart';
import 'package:craft_mind_ai/features/admin/presentation/pages/workshop_management_page.dart';
import 'package:craft_mind_ai/features/admin/presentation/pages/request_approval_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);

  return GoRouter(
    initialLocation: '/login',
    redirect: (context, state) {
      final isLoggedIn = authState.when(
        data: (user) => user != null,
        loading: () => false,
        error: (_, __) => false,
      );

      final isLoginRoute = state.matchedLocation == '/login' || 
                          state.matchedLocation == '/register';

      if (!isLoggedIn && !isLoginRoute) {
        return '/login';
      }

      if (isLoggedIn && isLoginRoute) {
        return '/home';
      }

      return null;
    },
    routes: [
      // Auth Routes
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),

      // Client Routes
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
      GoRoute(
        path: '/workshop/:id',
        builder: (context, state) {
          final workshopId = state.pathParameters['id']!;
          return WorkshopDetailPage(workshopId: workshopId);
        },
      ),
      GoRoute(
        path: '/chatbot',
        builder: (context, state) => const ChatbotPage(),
      ),
      GoRoute(
        path: '/design-input',
        builder: (context, state) => const DesignInputPage(),
      ),
      GoRoute(
        path: '/results',
        builder: (context, state) {
          final designData = state.extra as Map<String, dynamic>?;
          return ResultsPage(designData: designData);
        },
      ),
      GoRoute(
        path: '/confirmation',
        builder: (context, state) {
          final designData = state.extra as Map<String, dynamic>?;
          return ConfirmationPage(designData: designData);
        },
      ),
      GoRoute(
        path: '/chat/:workshopId',
        builder: (context, state) {
          final workshopId = state.pathParameters['workshopId']!;
          return ChatPage(workshopId: workshopId);
        },
      ),

      // Admin Routes
      GoRoute(
        path: '/admin',
        builder: (context, state) => const AdminDashboardPage(),
      ),
      GoRoute(
        path: '/admin/workshops',
        builder: (context, state) => const WorkshopManagementPage(),
      ),
      GoRoute(
        path: '/admin/requests',
        builder: (context, state) => const RequestApprovalPage(),
      ),
    ],
  );
});







