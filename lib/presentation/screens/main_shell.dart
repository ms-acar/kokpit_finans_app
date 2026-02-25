import 'package:flutter/material.dart';
import 'package:kokpit_finans/core/core.dart';
import 'package:kokpit_finans/presentation/screens/archive_screen.dart';
import 'package:kokpit_finans/presentation/screens/dashboard_screen.dart';
import 'package:kokpit_finans/presentation/screens/transactions_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;

  static const List<Widget> _screens = [
    DashboardScreen(),
    TransactionsScreen(),
    ArchiveScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.deepNavy.withValues(alpha: 0.08),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (i) => setState(() => _currentIndex = i),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.radar),
              label: AppStrings.navDashboard,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.receipt_long),
              label: AppStrings.navTransactions,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.folder_open),
              label: AppStrings.navArchive,
            ),
          ],
        ),
      ),
    );
  }
}
