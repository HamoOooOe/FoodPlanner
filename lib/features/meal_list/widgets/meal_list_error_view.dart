import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/connectivity/connectivity_cubit.dart';
import '../../../core/widgets/error_state.dart';

class MealListErrorView extends StatelessWidget {
  const MealListErrorView({
    super.key,
    required this.failureMessage,
    required this.onRetry,
  });

  final String failureMessage;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConnectivityCubit, ConnectionStatus>(
      builder: (context, status) => ErrorState(
        message: status == ConnectionStatus.offline
            ? 'You are offline. Check your connection and retry.'
            : failureMessage,
        onRetry: onRetry,
      ),
    );
  }
}