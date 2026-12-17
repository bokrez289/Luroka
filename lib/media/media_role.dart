import 'package:json_annotation/json_annotation.dart';

import '../utils/json_utils.dart';

part 'media_role.g.dart';

/// A cast or crew member attached to a media item.
@JsonSerializable(includeIfNull: false)
class MediaRole {
  final String? id;
  @JsonKey(fromJson: stringOrEmpty)
  final String tag;
  final String? role;
  final String? thumbPath;

  final int? startMs;
  final int? endMs;

  const MediaRole({this.id, required this.tag, this.role, this.thumbPath, this.startMs, this.endMs});

  bool appearsAt(Duration position) {
    final start = startMs;
    final end = endMs;
    return start != null &&
        end != null &&
        start >= 0 &&
        start <= position.inMilliseconds &&
        position.inMilliseconds < end;
  }

  factory MediaRole.fromJson(Map<String, dynamic> json) => _$MediaRoleFromJson(json);

  Map<String, dynamic> toJson() => _$MediaRoleToJson(this);
}
