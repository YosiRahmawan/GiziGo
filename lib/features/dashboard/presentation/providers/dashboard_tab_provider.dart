import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardTabNotifier extends Notifier<int> {
  @override
  int build() => 0;

  @override
  set state(int value) => super.state = value;
}

/// Provider for managing the current selected bottom navigation tab index (0 to 4).
final dashboardTabProvider = NotifierProvider<DashboardTabNotifier, int>(DashboardTabNotifier.new);
