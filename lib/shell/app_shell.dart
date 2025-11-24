import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/sidebar.dart';
import '../widgets/topbar.dart';

class AppShell extends StatelessWidget {
  final Widget child;
  const AppShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();

    return Row(
      children: [
        Sidebar(currentPath: location),
        Expanded(
          child: Scaffold(
            appBar: const Topbar(),
            body: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: child,
            ),
          ),
        ),
      ],
    );
  }
}
