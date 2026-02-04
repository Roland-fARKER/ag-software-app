import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:agsoftwareapp/core/theme/app_theme.dart';
import 'package:agsoftwareapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:agsoftwareapp/features/auth/presentation/pages/login_page.dart';
import 'package:agsoftwareapp/features/employees/presentation/bloc/employee_bloc.dart';
import 'package:agsoftwareapp/features/departments/presentation/bloc/department_bloc.dart';
import 'package:agsoftwareapp/features/home/presentation/pages/main_screen.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => di.sl<AuthBloc>()..add(AuthCheckStatus())),
        BlocProvider(create: (_) => di.sl<EmployeeBloc>()),
        BlocProvider(
          create: (_) => di.sl<DepartmentBloc>()..add(GetDepartments()),
        ),
      ],
      child: MaterialApp(
        title: 'AG Planilla',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthAuthenticated) {
              return const MainScreen();
            } else if (state is AuthUnauthenticated || state is AuthError) {
              return const LoginPage();
            }
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          },
        ),
      ),
    );
  }
}
