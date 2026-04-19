import 'package:freezed_annotation/freezed_annotation.dart';

part 'ambience.freezed.dart';
part 'ambience.g.dart';

@freezed
class Ambience with _$Ambience {
  const factory Ambience({
    required String id,
    required String title,
    required String tag,
    required int durationMinutes,
    required String description,
    required String imagePlaceholder,
    required List<String> sensoryChips,
    required String audioAsset,
  }) = _Ambience;

  factory Ambience.fromJson(Map<String, dynamic> json) => _$AmbienceFromJson(json);
}
