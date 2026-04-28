import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:speakup/core/di/di.dart';
import 'package:speakup/features/home/presentation/bloc/home_bloc.dart';
import 'package:speakup/features/home/presentation/home_content.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeBloc>(
      create: (_) => getIt<HomeBloc>(),
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (BuildContext context, HomeState state) {
          return HomeContent(
            currentProfile: state.currentProfile,
            availableProfiles: state.availableProfiles,
            capabilityAccess: state.capabilityAccess,
          );
        },
      ),
    );
  }
}
