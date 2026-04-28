import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:speakup/core/di/di.dart';
import 'package:speakup/core/router/app_routes.dart';
import 'package:speakup/features/upgrade/presentation/bloc/upgrade_bloc.dart';
import 'package:speakup/features/upgrade/presentation/upgrade_content.dart';

class UpgradeScreen extends StatelessWidget {
  final String? from;

  const UpgradeScreen({this.from, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UpgradeBloc>(
      create: (_) => getIt<UpgradeBloc>(),
      child: BlocConsumer<UpgradeBloc, UpgradeState>(
        listenWhen: (UpgradeState prev, UpgradeState curr) => prev.effect != curr.effect,
        listener: (BuildContext context, UpgradeState state) {
          final UpgradeEffect? effect = state.effect;
          if (effect == null) return;

          effect.when(completed: () => context.go(from ?? AppRoutes.home));

          context.read<UpgradeBloc>().add(const UpgradeEvent.effectHandled());
        },
        builder: (BuildContext context, UpgradeState state) {
          return UpgradeContent(isLoading: state.isLoading);
        },
      ),
    );
  }
}
