// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../data/repositories/profile_repository_impl.dart' as _i813;
import '../../data/sources/test_profiles_source.dart' as _i356;
import '../../domain/models/capability.dart' as _i710;
import '../../domain/repositories/profile_repository.dart' as _i47;
import '../../domain/services/capability_service.dart' as _i826;
import '../../features/access_denied/presentation/bloc/access_denied_bloc.dart' as _i414;
import '../../features/home/presentation/bloc/home_bloc.dart' as _i202;
import '../../features/upgrade/presentation/bloc/upgrade_bloc.dart' as _i693;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.lazySingleton<_i356.TestProfilesSource>(() => _i356.TestProfilesSource());
    gh.lazySingleton<_i826.CapabilityService>(() => _i826.CapabilityService());
    gh.lazySingleton<_i47.ProfileRepository>(
      () => _i813.ProfileRepositoryImpl(gh<_i356.TestProfilesSource>()),
      dispose: (i) => i.dispose(),
    );
    gh.factoryParam<_i414.AccessDeniedBloc, _i710.Capability, dynamic>((
      capability,
      _,
    ) =>
        _i414.AccessDeniedBloc(
          gh<_i47.ProfileRepository>(),
          gh<_i826.CapabilityService>(),
          capability: capability,
        ));
    gh.factory<_i693.UpgradeBloc>(() => _i693.UpgradeBloc(gh<_i47.ProfileRepository>()));
    gh.factory<_i202.HomeBloc>(() => _i202.HomeBloc(
          gh<_i47.ProfileRepository>(),
          gh<_i826.CapabilityService>(),
        ));
    return this;
  }
}
