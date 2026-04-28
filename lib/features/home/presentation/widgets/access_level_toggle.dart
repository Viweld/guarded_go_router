import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:speakup/domain/models/access_level.dart';
import 'package:speakup/domain/models/user_profile.dart';
import 'package:speakup/features/home/presentation/bloc/home_bloc.dart';

class AccessLevelToggle extends StatelessWidget {
  const AccessLevelToggle({required this.currentProfile, super.key});

  final UserProfile currentProfile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Access Level',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.grey),
        ),
        const SizedBox(height: 8),
        SegmentedButton<AccessLevel>(
          segments: const <ButtonSegment<AccessLevel>>[
            ButtonSegment<AccessLevel>(
              value: AccessLevel.free,
              label: Text('Free'),
              icon: Icon(Icons.lock_open_outlined),
            ),
            ButtonSegment<AccessLevel>(
              value: AccessLevel.pro,
              label: Text('Pro'),
              icon: Icon(Icons.workspace_premium_outlined),
            ),
          ],
          selected: <AccessLevel>{currentProfile.accessLevel},
          onSelectionChanged: (Set<AccessLevel> selection) =>
              context.read<HomeBloc>().add(HomeEvent.changeAccessLevel(selection.first)),
        ),
      ],
    );
  }
}
