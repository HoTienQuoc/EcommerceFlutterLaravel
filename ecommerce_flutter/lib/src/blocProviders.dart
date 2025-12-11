import 'package:ecommerce_flutter/src/presentation/pages/auth/login/cubit/login_cubit.dart';
import 'package:ecommerce_flutter/src/presentation/pages/auth/register/cubit/register_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

List<BlocProvider> blocProviders = [
  BlocProvider<LoginCubit>(create: (context) => LoginCubit()),
  BlocProvider<RegisterCubit>(create: (context) => RegisterCubit()),
];
