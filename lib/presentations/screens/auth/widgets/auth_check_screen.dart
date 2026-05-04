import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../providers/auth_provider.dart';

class AuthCheckScreen extends ConsumerStatefulWidget {
  const AuthCheckScreen({super.key});

  @override
  ConsumerState<AuthCheckScreen> createState() => _AuthCheckScreenState();
}

class _AuthCheckScreenState extends ConsumerState<AuthCheckScreen> {
  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider, (previous, next) {
      if (next is AsyncData<AuthState>) {
        if (next.value.status == AuthStatus.authenticated) {
          context.go('/home');
        } else {
          context.go('/login');
        }
      } else if (next is AsyncError) {
        context.go('/login');
      }
    });

    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
