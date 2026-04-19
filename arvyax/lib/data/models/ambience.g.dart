// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ambience.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AmbienceImpl _$$AmbienceImplFromJson(Map<String, dynamic> json) =>
    _$AmbienceImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      tag: json['tag'] as String,
      durationMinutes: (json['durationMinutes'] as num).toInt(),
      description: json['description'] as String,
      imagePlaceholder: json['imagePlaceholder'] as String,
      sensoryChips: (json['sensoryChips'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      audioAsset: json['audioAsset'] as String,
    );

Map<String, dynamic> _$$AmbienceImplToJson(_$AmbienceImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'tag': instance.tag,
      'durationMinutes': instance.durationMinutes,
      'description': instance.description,
      'imagePlaceholder': instance.imagePlaceholder,
      'sensoryChips': instance.sensoryChips,
      'audioAsset': instance.audioAsset,
    };
