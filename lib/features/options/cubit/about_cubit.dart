import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../core/network/failures.dart';
import '../../../core/state/view_state.dart';

/// Loads the installed app version (e.g. `1.0.0 (1)`) for the About screen.
///
/// The loader is injected so tests never touch the platform channel.
class AboutCubit extends Cubit<ViewState<String>> {
  AboutCubit([this._loadPackageInfo = _fromPlatform])
    : super(const ViewLoading<String>());

  final Future<PackageInfo> Function() _loadPackageInfo;

  static Future<PackageInfo> _fromPlatform() => PackageInfo.fromPlatform();

  Future<void> load() async {
    emit(const ViewLoading<String>());
    try {
      final PackageInfo info = await _loadPackageInfo();
      emit(ViewData<String>('${info.version} (${info.buildNumber})'));
    } on Object catch (error) {
      emit(
        ViewError<String>(
          UnknownFailure('Could not read the app version.', error),
        ),
      );
    }
  }
}
