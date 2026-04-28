import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:speakup/core/widgets/subpage_app_bar.dart';
import 'package:speakup/features/upgrade/presentation/bloc/upgrade_bloc.dart';
import 'package:speakup/features/upgrade/presentation/widgets/upgrade_plan_feature_row.dart';

class UpgradeContent extends StatelessWidget {
  final bool isLoading;

  const UpgradeContent({super.key, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SubpageAppBar(title: 'Upgrade to Pro'),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Icon(
              Icons.workspace_premium,
              size: 80,
              color: Colors.amber,
            ),
            const SizedBox(height: 24),
            Text(
              'Go Pro',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Unlock Advanced Search, Organizer Team\nand more premium features.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),
            const SizedBox(height: 32),
            const UpgradePlanFeatureRow(
              icon: Icons.manage_search_outlined,
              label: 'Advanced Search',
            ),
            const UpgradePlanFeatureRow(
              icon: Icons.groups_outlined,
              label: 'Organizer Team',
            ),
            const UpgradePlanFeatureRow(
              icon: Icons.analytics_outlined,
              label: 'Analytics & Reports',
            ),
            const SizedBox(height: 32),
            if (isLoading)
              const CircularProgressIndicator()
            else
              FilledButton.icon(
                onPressed: () =>
                    context.read<UpgradeBloc>().add(const UpgradeEvent.upgradeTapped()),
                icon: const Icon(Icons.rocket_launch_outlined),
                label: const Text('Upgrade Now (Demo)'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 52),
                  backgroundColor: Colors.amber.shade700,
                ),
              ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => context.pop(),
              child: const Text('Maybe later'),
            ),
          ],
        ),
      ),
    );
  }
}
