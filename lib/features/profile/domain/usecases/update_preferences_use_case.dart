import 'package:common_package/common_package.dart';
import 'package:injectable/injectable.dart';

import '../../data/models/preferences_model.dart';
import '../repository/profile_repo.dart';

@lazySingleton
class UpdatePreferencesUseCase
    implements UseCase<PreferencesModel, UpdatePreferencesParams> {
  UpdatePreferencesUseCase({required this.profile});

  final ProfileRepo profile;

  @override
  DataResponse<PreferencesModel> call(UpdatePreferencesParams params) =>
      profile.updatePreferences(params);
}

class UpdatePreferencesParams with Params {
  UpdatePreferencesParams({
    this.locale,
    this.smartNotifications,
    this.downloadQuality,
  });

  final String? locale;
  final bool? smartNotifications;
  final String? downloadQuality;

  @override
  BodyMap getBody() => {
    if (locale != null) 'locale': locale,
    if (smartNotifications != null) 'smart_notifications': smartNotifications,
    if (downloadQuality != null) 'download_quality': downloadQuality,
  };
}
