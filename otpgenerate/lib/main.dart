import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:otpgenerate/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:otpgenerate/injection_container.dart' as di;
import 'package:otpgenerate/router.dart';

void main() async {
  print('STEP 1');
  WidgetsFlutterBinding.ensureInitialized();
  print('STEP 2 BEFORE INIT');
  await di.init();
  print('STEP 3 AFTER INIT');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di.sl<AuthBloc>(),
      child: Builder(
        builder: (context) {
          final authBloc = context.read<AuthBloc>();
          final appRouter = AppRouter(authBloc: authBloc);

          return MaterialApp.router(
            title: 'Auth Clean App',
            routerConfig: appRouter.router,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
