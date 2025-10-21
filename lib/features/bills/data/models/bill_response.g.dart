// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BillResponse _$BillResponseFromJson(Map<String, dynamic> json) =>
    _BillResponse(
      entityType: json['entity_type'] as String,
      externalId: json['external_id'] as String,
      templateName: json['template_name'] as String,
      templateProperties: TemplateProperties.fromJson(
        json['template_properties'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$BillResponseToJson(_BillResponse instance) =>
    <String, dynamic>{
      'entity_type': instance.entityType,
      'external_id': instance.externalId,
      'template_name': instance.templateName,
      'template_properties': instance.templateProperties,
    };

_TemplateProperties _$TemplatePropertiesFromJson(Map<String, dynamic> json) =>
    _TemplateProperties(
      body: Body.fromJson(json['body'] as Map<String, dynamic>),
      childList: (json['child_list'] as List<dynamic>)
          .map((e) => ChildCard.fromJson(e as Map<String, dynamic>))
          .toList(),
      ctas: json['ctas'] == null
          ? null
          : Ctas.fromJson(json['ctas'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$TemplatePropertiesToJson(_TemplateProperties instance) =>
    <String, dynamic>{
      'body': instance.body,
      'child_list': instance.childList,
      'ctas': instance.ctas,
    };

_Body _$BodyFromJson(Map<String, dynamic> json) => _Body(
  autoScrollEnabled: json['auto_scroll_enabled'] as bool,
  billsCount: json['bills_count'] as String,
  cardsAnimationConfig: json['cards_animation_config'] == null
      ? null
      : AnimationConfig.fromJson(
          json['cards_animation_config'] as Map<String, dynamic>,
        ),
  orientation: json['orientation'] as String,
  templateType: json['template_type'] as String,
  title: json['title'] as String,
);

Map<String, dynamic> _$BodyToJson(_Body instance) => <String, dynamic>{
  'auto_scroll_enabled': instance.autoScrollEnabled,
  'bills_count': instance.billsCount,
  'cards_animation_config': instance.cardsAnimationConfig,
  'orientation': instance.orientation,
  'template_type': instance.templateType,
  'title': instance.title,
};

_AnimationConfig _$AnimationConfigFromJson(Map<String, dynamic> json) =>
    _AnimationConfig(
      count: (json['count'] as num).toInt(),
      delay: (json['delay'] as num).toInt(),
      duration: json['duration'] as String,
    );

Map<String, dynamic> _$AnimationConfigToJson(_AnimationConfig instance) =>
    <String, dynamic>{
      'count': instance.count,
      'delay': instance.delay,
      'duration': instance.duration,
    };

_ChildCard _$ChildCardFromJson(Map<String, dynamic> json) => _ChildCard(
  entityType: json['entity_type'] as String,
  externalId: json['external_id'] as String,
  templateName: json['template_name'] as String,
  templateProperties: CardTemplateProperties.fromJson(
    json['template_properties'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$ChildCardToJson(_ChildCard instance) =>
    <String, dynamic>{
      'entity_type': instance.entityType,
      'external_id': instance.externalId,
      'template_name': instance.templateName,
      'template_properties': instance.templateProperties,
    };

_CardTemplateProperties _$CardTemplatePropertiesFromJson(
  Map<String, dynamic> json,
) => _CardTemplateProperties(
  body: CardBody.fromJson(json['body'] as Map<String, dynamic>),
  ctas: json['ctas'] == null
      ? null
      : Ctas.fromJson(json['ctas'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CardTemplatePropertiesToJson(
  _CardTemplateProperties instance,
) => <String, dynamic>{'body': instance.body, 'ctas': instance.ctas};

_CardBody _$CardBodyFromJson(Map<String, dynamic> json) => _CardBody(
  footerText: json['footer_text'] as String?,
  logo: json['logo'] == null
      ? null
      : Logo.fromJson(json['logo'] as Map<String, dynamic>),
  paymentAmount: json['payment_amount'] as String,
  paymentTag: json['payment_tag'] as String?,
  subTitle: json['sub_title'] as String,
  templateType: json['template_type'] as String,
  title: json['title'] as String,
  flipperConfig: json['flipper_config'] == null
      ? null
      : FlipperConfigData.fromJson(
          json['flipper_config'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$CardBodyToJson(_CardBody instance) => <String, dynamic>{
  'footer_text': instance.footerText,
  'logo': instance.logo,
  'payment_amount': instance.paymentAmount,
  'payment_tag': instance.paymentTag,
  'sub_title': instance.subTitle,
  'template_type': instance.templateType,
  'title': instance.title,
  'flipper_config': instance.flipperConfig,
};

_Logo _$LogoFromJson(Map<String, dynamic> json) => _Logo(
  bgColor: json['bg_color'] as String,
  shape: json['shape'] as String,
  url: json['url'] as String,
);

Map<String, dynamic> _$LogoToJson(_Logo instance) => <String, dynamic>{
  'bg_color': instance.bgColor,
  'shape': instance.shape,
  'url': instance.url,
};

_FlipperConfigData _$FlipperConfigDataFromJson(Map<String, dynamic> json) =>
    _FlipperConfigData(
      finalStage: json['final_stage'] == null
          ? null
          : FinalStage.fromJson(json['final_stage'] as Map<String, dynamic>),
      flipCount: (json['flip_count'] as num).toInt(),
      flipDelay: (json['flip_delay'] as num).toInt(),
      items: (json['items'] as List<dynamic>)
          .map((e) => FlipperItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$FlipperConfigDataToJson(_FlipperConfigData instance) =>
    <String, dynamic>{
      'final_stage': instance.finalStage,
      'flip_count': instance.flipCount,
      'flip_delay': instance.flipDelay,
      'items': instance.items,
    };

_FinalStage _$FinalStageFromJson(Map<String, dynamic> json) =>
    _FinalStage(text: json['text'] as String);

Map<String, dynamic> _$FinalStageToJson(_FinalStage instance) =>
    <String, dynamic>{'text': instance.text};

_FlipperItem _$FlipperItemFromJson(Map<String, dynamic> json) =>
    _FlipperItem(text: json['text'] as String);

Map<String, dynamic> _$FlipperItemToJson(_FlipperItem instance) =>
    <String, dynamic>{'text': instance.text};

_Ctas _$CtasFromJson(Map<String, dynamic> json) => _Ctas(
  primary: json['primary'] == null
      ? null
      : Cta.fromJson(json['primary'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CtasToJson(_Ctas instance) => <String, dynamic>{
  'primary': instance.primary,
};

_Cta _$CtaFromJson(Map<String, dynamic> json) =>
    _Cta(title: json['title'] as String, type: json['type'] as String);

Map<String, dynamic> _$CtaToJson(_Cta instance) => <String, dynamic>{
  'title': instance.title,
  'type': instance.type,
};
