import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:speakup/core/di/di.dart';
import 'package:speakup/core/router/app_routes.dart';
import 'package:speakup/domain/models/capability.dart';
import 'package:speakup/features/access_denied/presentation/access_denied_content.dart';
import 'package:speakup/features/access_denied/presentation/bloc/access_denied_bloc.dart';

class AccessDeniedScreen extends StatelessWidget {
  final Capability capability;
  final String? from;

  const AccessDeniedScreen({
    required this.capability,
    this.from,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AccessDeniedBloc>(
      create: (_) => getIt<AccessDeniedBloc>(param1: capability),
      child: BlocConsumer<AccessDeniedBloc, AccessDeniedState>(
        listenWhen: (AccessDeniedState prev, AccessDeniedState curr) => prev.effect != curr.effect,
        listener: (BuildContext context, AccessDeniedState state) {
          final AccessDeniedEffect? effect = state.effect;
          if (effect == null) return;

          effect.when(
            openUpgrade: () {
              final String query = from != null ? '?from=$from' : '';
              context.push('${AppRoutes.upgrade}$query');
            },
            popBack: () => context.pop(),
          );

          context.read<AccessDeniedBloc>().add(const AccessDeniedEvent.effectHandled());
        },
        builder: (BuildContext context, AccessDeniedState state) {
          return AccessDeniedContent(capability: capability, denialReason: state.denialReason);
        },
      ),
    );
  }
}
