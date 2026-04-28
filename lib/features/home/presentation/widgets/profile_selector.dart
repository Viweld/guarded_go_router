import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:speakup/domain/models/user_profile.dart';
import 'package:speakup/features/home/presentation/bloc/home_bloc.dart';

class ProfileSelector extends StatelessWidget {
  const ProfileSelector({
    required this.currentProfile,
    required this.availableProfiles,
    super.key,
  });

  final UserProfile currentProfile;
  final List<UserProfile> availableProfiles;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Active Profile',
          style: Theme.of(context).textTheme.labelLarge?.copyWith(color: Colors.grey),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: availableProfiles.map((UserProfile profile) {
            final bool isSelected = profile.id == currentProfile.id;
            return ChoiceChip(
              label: Text(profile.name),
              selected: isSelected,
              onSelected: (_) => context.read<HomeBloc>().add(HomeEvent.selectProfile(profile.id)),
            );
          }).toList(),
        ),
      ],
    );
  }
}
