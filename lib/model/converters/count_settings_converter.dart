import 'package:json_annotation/json_annotation.dart';

import '../setting/count_settings.dart';

class SetCountConverter
    implements JsonConverter<SetCountSettings, Map<String, dynamic>> {
  const SetCountConverter();

  @override
  SetCountSettings fromJson(Map<String, dynamic> json) =>
      SetCountSettings.fromJson(json);

  @override
  Map<String, dynamic> toJson(SetCountSettings settings) => settings.toJson();
}

class PointCountConverter
    implements JsonConverter<PointCountSettings, Map<String, dynamic>> {
  const PointCountConverter();

  @override
  PointCountSettings fromJson(Map<String, dynamic> json) =>
      PointCountSettings.fromJson(json);

  @override
  Map<String, dynamic> toJson(PointCountSettings settings) => settings.toJson();
}
