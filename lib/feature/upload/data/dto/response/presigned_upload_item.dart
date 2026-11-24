import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:restaurant_app_fe/share/converter/utc_date_time_converter.dart';

part 'presigned_upload_item.freezed.dart';
part 'presigned_upload_item.g.dart';

@freezed
abstract class PresignedUploadItem with _$PresignedUploadItem {
  const factory PresignedUploadItem({
    required String clientId,
    required String uploadId,

    required String uploadUrl,

    required String objectKey,

    required String method,

    @UtcDateTimeConverter() required DateTime expiresAt,
  }) = _PresignedUploadItem;

  factory PresignedUploadItem.fromJson(Map<String, dynamic> json) =>
      _$PresignedUploadItemFromJson(json);
}
