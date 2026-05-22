import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/routes.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../meal_logging/presentation/screens/meal_logging_screen.dart';
import '../../../chatbot/presentation/screens/chat_screen.dart';
import '../../../weight_tracking/presentation/screens/weight_progress_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/dashboard_content.dart';
import '../widgets/home_app_bar.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with AutomaticKeepAliveClientMixin {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const DashboardContent(),
      const MealLoggingScreen(),
      const ChatScreen(),
      const WeightProgressScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authNotifierProvider.select((state) => state.user));

    return Scaffold(
      backgroundColor: AppColors.adaptiveBackground(Theme.of(context).brightness),
      appBar: HomeAppBar(
        user: user,
        onNotificationsTap: () => context.push(Routes.reminders),
        onProfileTap: () => setState(() => _selectedIndex = 4),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTabTapped: (index) => setState(() => _selectedIndex = index),
      ),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton.extended(
              onPressed: () => setState(() => _selectedIndex = 1),
              icon: const Icon(Icons.add_rounded),
              label: Text(l10n.logMeal),
            )
          : null,
    );
  }
}
