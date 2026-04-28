import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:speakup/core/router/app_routes.dart';
import 'package:speakup/domain/models/denial_reason.dart';
import 'package:speakup/features/access_denied/presentation/bloc/access_denied_bloc.dart';

class AccessDeniedActions extends StatelessWidget {
  const AccessDeniedActions({super.key, this.reason});

  final DenialReason? reason;

  @override
  Widget build(BuildContext context) {
    return switch (reason) {
      UpgradeRequired() => Column(
          children: <Widget>[
            FilledButton.icon(
              onPressed: () =>
                  context.read<AccessDeniedBloc>().add(const AccessDeniedEvent.upgradeTapped()),
              icon: const Icon(Icons.workspace_premium_outlined),
              label: const Text('Upgrade to Pro'),
              style: FilledButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => context.go(AppRoutes.home),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('Back to Home'),
            ),
          ],
        ),
      RoleMismatch() || null => FilledButton(
          onPressed: () => context.go(AppRoutes.home),
          style: FilledButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
          ),
          child: const Text('Back to Home'),
        ),
    };
  }
}
