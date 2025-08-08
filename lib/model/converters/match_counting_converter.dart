import 'package:json_annotation/json_annotation.dart';

import '../counting/interface_match_counting.dart';
import '../counting/point_counting.dart';
import '../counting/set_counting.dart';

class IMatchCountingConverter
    implements JsonConverter<IMatchCounting, Map<String, dynamic>> {
  const IMatchCountingConverter();

  @override
  IMatchCounting fromJson(Map<String, dynamic> json) {
    final type = json['type'] as String;
    switch (type) {
      case IMatchCounting.setsType:
        return SetMatchCounting.fromJson(json);
      case IMatchCounting.pointsType:
        return PointMatchCounting.fromJson(json);
      default:
        throw Exception('Unknown match counting type: $type');
    }
  }

  @override
  Map<String, dynamic> toJson(IMatchCounting counting) => counting.toJson();
}
