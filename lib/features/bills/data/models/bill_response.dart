import 'package:freezed_annotation/freezed_annotation.dart';

part 'bill_response.freezed.dart';
part 'bill_response.g.dart';

@freezed
abstract class BillResponse with _$BillResponse {
  const factory BillResponse({
    @JsonKey(name: 'entity_type') required String entityType,
    @JsonKey(name: 'external_id') required String externalId,
    @JsonKey(name: 'template_name') required String templateName,
    @JsonKey(name: 'template_properties')
    required TemplateProperties templateProperties,
  }) = _BillResponse;

  factory BillResponse.fromJson(Map<String, dynamic> json) =>
      _$BillResponseFromJson(json);
}

@freezed
abstract class TemplateProperties with _$TemplateProperties {
  const factory TemplateProperties({
    required Body body,
    @JsonKey(name: 'child_list') required List<ChildCard> childList,
    Ctas? ctas,
  }) = _TemplateProperties;

  factory TemplateProperties.fromJson(Map<String, dynamic> json) =>
      _$TemplatePropertiesFromJson(json);
}

@freezed
abstract class Body with _$Body {
  const factory Body({
    @JsonKey(name: 'auto_scroll_enabled') required bool autoScrollEnabled,
    @JsonKey(name: 'bills_count') required String billsCount,
    @JsonKey(name: 'cards_animation_config')
    AnimationConfig? cardsAnimationConfig,
    required String orientation,
    @JsonKey(name: 'template_type') required String templateType,
    required String title,
  }) = _Body;

  factory Body.fromJson(Map<String, dynamic> json) => _$BodyFromJson(json);
}

@freezed
abstract class AnimationConfig with _$AnimationConfig {
  const factory AnimationConfig({
    required int count,
    required int delay,
    required String duration,
  }) = _AnimationConfig;

  factory AnimationConfig.fromJson(Map<String, dynamic> json) =>
      _$AnimationConfigFromJson(json);
}

@freezed
abstract class ChildCard with _$ChildCard {
  const factory ChildCard({
    @JsonKey(name: 'entity_type') required String entityType,
    @JsonKey(name: 'external_id') required String externalId,
    @JsonKey(name: 'template_name') required String templateName,
    @JsonKey(name: 'template_properties')
    required CardTemplateProperties templateProperties,
  }) = _ChildCard;

  factory ChildCard.fromJson(Map<String, dynamic> json) =>
      _$ChildCardFromJson(json);
}

@freezed
abstract class CardTemplateProperties with _$CardTemplateProperties {
  const factory CardTemplateProperties({required CardBody body, Ctas? ctas}) =
      _CardTemplateProperties;

  factory CardTemplateProperties.fromJson(Map<String, dynamic> json) =>
      _$CardTemplatePropertiesFromJson(json);
}

@freezed
abstract class CardBody with _$CardBody {
  const factory CardBody({
    @JsonKey(name: 'footer_text') String? footerText,
    Logo? logo,
    @JsonKey(name: 'payment_amount') required String paymentAmount,
    @JsonKey(name: 'payment_tag') String? paymentTag,
    @JsonKey(name: 'sub_title') required String subTitle,
    @JsonKey(name: 'template_type') required String templateType,
    required String title,
    @JsonKey(name: 'flipper_config') FlipperConfigData? flipperConfig,
  }) = _CardBody;

  factory CardBody.fromJson(Map<String, dynamic> json) =>
      _$CardBodyFromJson(json);
}

@freezed
abstract class Logo with _$Logo {
  const factory Logo({
    @JsonKey(name: 'bg_color') required String bgColor,
    required String shape,
    required String url,
  }) = _Logo;

  factory Logo.fromJson(Map<String, dynamic> json) => _$LogoFromJson(json);
}

@freezed
abstract class FlipperConfigData with _$FlipperConfigData {
  const factory FlipperConfigData({
    @JsonKey(name: 'final_stage') FinalStage? finalStage,
    @JsonKey(name: 'flip_count') required int flipCount,
    @JsonKey(name: 'flip_delay') required int flipDelay,
    required List<FlipperItem> items,
  }) = _FlipperConfigData;

  factory FlipperConfigData.fromJson(Map<String, dynamic> json) =>
      _$FlipperConfigDataFromJson(json);
}

@freezed
abstract class FinalStage with _$FinalStage {
  const factory FinalStage({required String text}) = _FinalStage;

  factory FinalStage.fromJson(Map<String, dynamic> json) =>
      _$FinalStageFromJson(json);
}

@freezed
abstract class FlipperItem with _$FlipperItem {
  const factory FlipperItem({required String text}) = _FlipperItem;

  factory FlipperItem.fromJson(Map<String, dynamic> json) =>
      _$FlipperItemFromJson(json);
}

@freezed
abstract class Ctas with _$Ctas {
  const factory Ctas({Cta? primary}) = _Ctas;

  factory Ctas.fromJson(Map<String, dynamic> json) => _$CtasFromJson(json);
}

@freezed
abstract class Cta with _$Cta {
  const factory Cta({required String title, required String type}) = _Cta;

  factory Cta.fromJson(Map<String, dynamic> json) => _$CtaFromJson(json);
}
