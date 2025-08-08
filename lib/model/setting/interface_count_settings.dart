import '../counting/interface_match_counting.dart';
import '../counting/point_counting.dart';
import '../counting/set_counting.dart';
import 'count_settings.dart';

abstract class ICountSettings {
  /// Whether to use golden point (no advantage)
  final bool goldenPoint;
  final String type;
  const ICountSettings.settings({
    required this.goldenPoint,
    required this.type,
  });

  static const String setsType = 'sets_settings',
      pointsType = 'points_settings';

  IMatchCounting createMatchCounting() {
    return switch (this) {
      SetCountSettings() =>
        SetMatchCounting(settings: this as SetCountSettings),
      PointCountSettings() =>
        PointMatchCounting(settings: this as PointCountSettings),
      // Default case for unimplemented settings
      _ => throw UnimplementedError(),
    };
  }

  Map<String, dynamic> toJson();
}
