// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../feature/auth/data/implementation_repo/auth_impl_repo.dart'
    as _i173;
import '../../feature/auth/domain/repository/auth_repo.dart' as _i534;
import '../../feature/auth/presentation/auth_cubit/sign_up_cubit.dart' as _i949;
import '../../feature/auth/presentation/auth_cubit/login_cubit.dart' as _i491;
import 'dep_inj.dart' as _i229;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.factory<_i534.AuthRepository>(
      () => _i173.AuthImplRepostory(gh<_i361.Dio>()),
    );
    gh.factory<_i949.SignUpCubit>(
      () => _i949.SignUpCubit(gh<_i534.AuthRepository>()),
    );
    gh.factory<_i491.LoginCubit>(
      () => _i491.LoginCubit(gh<_i534.AuthRepository>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i229.RegisterModule {}
