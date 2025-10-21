// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bill_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BillResponse {

@JsonKey(name: 'entity_type') String get entityType;@JsonKey(name: 'external_id') String get externalId;@JsonKey(name: 'template_name') String get templateName;@JsonKey(name: 'template_properties') TemplateProperties get templateProperties;
/// Create a copy of BillResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillResponseCopyWith<BillResponse> get copyWith => _$BillResponseCopyWithImpl<BillResponse>(this as BillResponse, _$identity);

  /// Serializes this BillResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillResponse&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.templateName, templateName) || other.templateName == templateName)&&(identical(other.templateProperties, templateProperties) || other.templateProperties == templateProperties));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,externalId,templateName,templateProperties);

@override
String toString() {
  return 'BillResponse(entityType: $entityType, externalId: $externalId, templateName: $templateName, templateProperties: $templateProperties)';
}


}

/// @nodoc
abstract mixin class $BillResponseCopyWith<$Res>  {
  factory $BillResponseCopyWith(BillResponse value, $Res Function(BillResponse) _then) = _$BillResponseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'external_id') String externalId,@JsonKey(name: 'template_name') String templateName,@JsonKey(name: 'template_properties') TemplateProperties templateProperties
});


$TemplatePropertiesCopyWith<$Res> get templateProperties;

}
/// @nodoc
class _$BillResponseCopyWithImpl<$Res>
    implements $BillResponseCopyWith<$Res> {
  _$BillResponseCopyWithImpl(this._self, this._then);

  final BillResponse _self;
  final $Res Function(BillResponse) _then;

/// Create a copy of BillResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entityType = null,Object? externalId = null,Object? templateName = null,Object? templateProperties = null,}) {
  return _then(_self.copyWith(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,templateName: null == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String,templateProperties: null == templateProperties ? _self.templateProperties : templateProperties // ignore: cast_nullable_to_non_nullable
as TemplateProperties,
  ));
}
/// Create a copy of BillResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TemplatePropertiesCopyWith<$Res> get templateProperties {
  
  return $TemplatePropertiesCopyWith<$Res>(_self.templateProperties, (value) {
    return _then(_self.copyWith(templateProperties: value));
  });
}
}


/// Adds pattern-matching-related methods to [BillResponse].
extension BillResponsePatterns on BillResponse {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillResponse() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillResponse value)  $default,){
final _that = this;
switch (_that) {
case _BillResponse():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillResponse value)?  $default,){
final _that = this;
switch (_that) {
case _BillResponse() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'external_id')  String externalId, @JsonKey(name: 'template_name')  String templateName, @JsonKey(name: 'template_properties')  TemplateProperties templateProperties)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillResponse() when $default != null:
return $default(_that.entityType,_that.externalId,_that.templateName,_that.templateProperties);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'external_id')  String externalId, @JsonKey(name: 'template_name')  String templateName, @JsonKey(name: 'template_properties')  TemplateProperties templateProperties)  $default,) {final _that = this;
switch (_that) {
case _BillResponse():
return $default(_that.entityType,_that.externalId,_that.templateName,_that.templateProperties);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'external_id')  String externalId, @JsonKey(name: 'template_name')  String templateName, @JsonKey(name: 'template_properties')  TemplateProperties templateProperties)?  $default,) {final _that = this;
switch (_that) {
case _BillResponse() when $default != null:
return $default(_that.entityType,_that.externalId,_that.templateName,_that.templateProperties);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BillResponse implements BillResponse {
  const _BillResponse({@JsonKey(name: 'entity_type') required this.entityType, @JsonKey(name: 'external_id') required this.externalId, @JsonKey(name: 'template_name') required this.templateName, @JsonKey(name: 'template_properties') required this.templateProperties});
  factory _BillResponse.fromJson(Map<String, dynamic> json) => _$BillResponseFromJson(json);

@override@JsonKey(name: 'entity_type') final  String entityType;
@override@JsonKey(name: 'external_id') final  String externalId;
@override@JsonKey(name: 'template_name') final  String templateName;
@override@JsonKey(name: 'template_properties') final  TemplateProperties templateProperties;

/// Create a copy of BillResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillResponseCopyWith<_BillResponse> get copyWith => __$BillResponseCopyWithImpl<_BillResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BillResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillResponse&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.templateName, templateName) || other.templateName == templateName)&&(identical(other.templateProperties, templateProperties) || other.templateProperties == templateProperties));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,externalId,templateName,templateProperties);

@override
String toString() {
  return 'BillResponse(entityType: $entityType, externalId: $externalId, templateName: $templateName, templateProperties: $templateProperties)';
}


}

/// @nodoc
abstract mixin class _$BillResponseCopyWith<$Res> implements $BillResponseCopyWith<$Res> {
  factory _$BillResponseCopyWith(_BillResponse value, $Res Function(_BillResponse) _then) = __$BillResponseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'external_id') String externalId,@JsonKey(name: 'template_name') String templateName,@JsonKey(name: 'template_properties') TemplateProperties templateProperties
});


@override $TemplatePropertiesCopyWith<$Res> get templateProperties;

}
/// @nodoc
class __$BillResponseCopyWithImpl<$Res>
    implements _$BillResponseCopyWith<$Res> {
  __$BillResponseCopyWithImpl(this._self, this._then);

  final _BillResponse _self;
  final $Res Function(_BillResponse) _then;

/// Create a copy of BillResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entityType = null,Object? externalId = null,Object? templateName = null,Object? templateProperties = null,}) {
  return _then(_BillResponse(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,templateName: null == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String,templateProperties: null == templateProperties ? _self.templateProperties : templateProperties // ignore: cast_nullable_to_non_nullable
as TemplateProperties,
  ));
}

/// Create a copy of BillResponse
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TemplatePropertiesCopyWith<$Res> get templateProperties {
  
  return $TemplatePropertiesCopyWith<$Res>(_self.templateProperties, (value) {
    return _then(_self.copyWith(templateProperties: value));
  });
}
}


/// @nodoc
mixin _$TemplateProperties {

 Body get body;@JsonKey(name: 'child_list') List<ChildCard> get childList; Ctas? get ctas;
/// Create a copy of TemplateProperties
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TemplatePropertiesCopyWith<TemplateProperties> get copyWith => _$TemplatePropertiesCopyWithImpl<TemplateProperties>(this as TemplateProperties, _$identity);

  /// Serializes this TemplateProperties to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TemplateProperties&&(identical(other.body, body) || other.body == body)&&const DeepCollectionEquality().equals(other.childList, childList)&&(identical(other.ctas, ctas) || other.ctas == ctas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,body,const DeepCollectionEquality().hash(childList),ctas);

@override
String toString() {
  return 'TemplateProperties(body: $body, childList: $childList, ctas: $ctas)';
}


}

/// @nodoc
abstract mixin class $TemplatePropertiesCopyWith<$Res>  {
  factory $TemplatePropertiesCopyWith(TemplateProperties value, $Res Function(TemplateProperties) _then) = _$TemplatePropertiesCopyWithImpl;
@useResult
$Res call({
 Body body,@JsonKey(name: 'child_list') List<ChildCard> childList, Ctas? ctas
});


$BodyCopyWith<$Res> get body;$CtasCopyWith<$Res>? get ctas;

}
/// @nodoc
class _$TemplatePropertiesCopyWithImpl<$Res>
    implements $TemplatePropertiesCopyWith<$Res> {
  _$TemplatePropertiesCopyWithImpl(this._self, this._then);

  final TemplateProperties _self;
  final $Res Function(TemplateProperties) _then;

/// Create a copy of TemplateProperties
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? body = null,Object? childList = null,Object? ctas = freezed,}) {
  return _then(_self.copyWith(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as Body,childList: null == childList ? _self.childList : childList // ignore: cast_nullable_to_non_nullable
as List<ChildCard>,ctas: freezed == ctas ? _self.ctas : ctas // ignore: cast_nullable_to_non_nullable
as Ctas?,
  ));
}
/// Create a copy of TemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BodyCopyWith<$Res> get body {
  
  return $BodyCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}/// Create a copy of TemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CtasCopyWith<$Res>? get ctas {
    if (_self.ctas == null) {
    return null;
  }

  return $CtasCopyWith<$Res>(_self.ctas!, (value) {
    return _then(_self.copyWith(ctas: value));
  });
}
}


/// Adds pattern-matching-related methods to [TemplateProperties].
extension TemplatePropertiesPatterns on TemplateProperties {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TemplateProperties value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TemplateProperties() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TemplateProperties value)  $default,){
final _that = this;
switch (_that) {
case _TemplateProperties():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TemplateProperties value)?  $default,){
final _that = this;
switch (_that) {
case _TemplateProperties() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Body body, @JsonKey(name: 'child_list')  List<ChildCard> childList,  Ctas? ctas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TemplateProperties() when $default != null:
return $default(_that.body,_that.childList,_that.ctas);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Body body, @JsonKey(name: 'child_list')  List<ChildCard> childList,  Ctas? ctas)  $default,) {final _that = this;
switch (_that) {
case _TemplateProperties():
return $default(_that.body,_that.childList,_that.ctas);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Body body, @JsonKey(name: 'child_list')  List<ChildCard> childList,  Ctas? ctas)?  $default,) {final _that = this;
switch (_that) {
case _TemplateProperties() when $default != null:
return $default(_that.body,_that.childList,_that.ctas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TemplateProperties implements TemplateProperties {
  const _TemplateProperties({required this.body, @JsonKey(name: 'child_list') required final  List<ChildCard> childList, this.ctas}): _childList = childList;
  factory _TemplateProperties.fromJson(Map<String, dynamic> json) => _$TemplatePropertiesFromJson(json);

@override final  Body body;
 final  List<ChildCard> _childList;
@override@JsonKey(name: 'child_list') List<ChildCard> get childList {
  if (_childList is EqualUnmodifiableListView) return _childList;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_childList);
}

@override final  Ctas? ctas;

/// Create a copy of TemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TemplatePropertiesCopyWith<_TemplateProperties> get copyWith => __$TemplatePropertiesCopyWithImpl<_TemplateProperties>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TemplatePropertiesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TemplateProperties&&(identical(other.body, body) || other.body == body)&&const DeepCollectionEquality().equals(other._childList, _childList)&&(identical(other.ctas, ctas) || other.ctas == ctas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,body,const DeepCollectionEquality().hash(_childList),ctas);

@override
String toString() {
  return 'TemplateProperties(body: $body, childList: $childList, ctas: $ctas)';
}


}

/// @nodoc
abstract mixin class _$TemplatePropertiesCopyWith<$Res> implements $TemplatePropertiesCopyWith<$Res> {
  factory _$TemplatePropertiesCopyWith(_TemplateProperties value, $Res Function(_TemplateProperties) _then) = __$TemplatePropertiesCopyWithImpl;
@override @useResult
$Res call({
 Body body,@JsonKey(name: 'child_list') List<ChildCard> childList, Ctas? ctas
});


@override $BodyCopyWith<$Res> get body;@override $CtasCopyWith<$Res>? get ctas;

}
/// @nodoc
class __$TemplatePropertiesCopyWithImpl<$Res>
    implements _$TemplatePropertiesCopyWith<$Res> {
  __$TemplatePropertiesCopyWithImpl(this._self, this._then);

  final _TemplateProperties _self;
  final $Res Function(_TemplateProperties) _then;

/// Create a copy of TemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? body = null,Object? childList = null,Object? ctas = freezed,}) {
  return _then(_TemplateProperties(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as Body,childList: null == childList ? _self._childList : childList // ignore: cast_nullable_to_non_nullable
as List<ChildCard>,ctas: freezed == ctas ? _self.ctas : ctas // ignore: cast_nullable_to_non_nullable
as Ctas?,
  ));
}

/// Create a copy of TemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BodyCopyWith<$Res> get body {
  
  return $BodyCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}/// Create a copy of TemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CtasCopyWith<$Res>? get ctas {
    if (_self.ctas == null) {
    return null;
  }

  return $CtasCopyWith<$Res>(_self.ctas!, (value) {
    return _then(_self.copyWith(ctas: value));
  });
}
}


/// @nodoc
mixin _$Body {

@JsonKey(name: 'auto_scroll_enabled') bool get autoScrollEnabled;@JsonKey(name: 'bills_count') String get billsCount;@JsonKey(name: 'cards_animation_config') AnimationConfig? get cardsAnimationConfig; String get orientation;@JsonKey(name: 'template_type') String get templateType; String get title;
/// Create a copy of Body
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BodyCopyWith<Body> get copyWith => _$BodyCopyWithImpl<Body>(this as Body, _$identity);

  /// Serializes this Body to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Body&&(identical(other.autoScrollEnabled, autoScrollEnabled) || other.autoScrollEnabled == autoScrollEnabled)&&(identical(other.billsCount, billsCount) || other.billsCount == billsCount)&&(identical(other.cardsAnimationConfig, cardsAnimationConfig) || other.cardsAnimationConfig == cardsAnimationConfig)&&(identical(other.orientation, orientation) || other.orientation == orientation)&&(identical(other.templateType, templateType) || other.templateType == templateType)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,autoScrollEnabled,billsCount,cardsAnimationConfig,orientation,templateType,title);

@override
String toString() {
  return 'Body(autoScrollEnabled: $autoScrollEnabled, billsCount: $billsCount, cardsAnimationConfig: $cardsAnimationConfig, orientation: $orientation, templateType: $templateType, title: $title)';
}


}

/// @nodoc
abstract mixin class $BodyCopyWith<$Res>  {
  factory $BodyCopyWith(Body value, $Res Function(Body) _then) = _$BodyCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'auto_scroll_enabled') bool autoScrollEnabled,@JsonKey(name: 'bills_count') String billsCount,@JsonKey(name: 'cards_animation_config') AnimationConfig? cardsAnimationConfig, String orientation,@JsonKey(name: 'template_type') String templateType, String title
});


$AnimationConfigCopyWith<$Res>? get cardsAnimationConfig;

}
/// @nodoc
class _$BodyCopyWithImpl<$Res>
    implements $BodyCopyWith<$Res> {
  _$BodyCopyWithImpl(this._self, this._then);

  final Body _self;
  final $Res Function(Body) _then;

/// Create a copy of Body
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? autoScrollEnabled = null,Object? billsCount = null,Object? cardsAnimationConfig = freezed,Object? orientation = null,Object? templateType = null,Object? title = null,}) {
  return _then(_self.copyWith(
autoScrollEnabled: null == autoScrollEnabled ? _self.autoScrollEnabled : autoScrollEnabled // ignore: cast_nullable_to_non_nullable
as bool,billsCount: null == billsCount ? _self.billsCount : billsCount // ignore: cast_nullable_to_non_nullable
as String,cardsAnimationConfig: freezed == cardsAnimationConfig ? _self.cardsAnimationConfig : cardsAnimationConfig // ignore: cast_nullable_to_non_nullable
as AnimationConfig?,orientation: null == orientation ? _self.orientation : orientation // ignore: cast_nullable_to_non_nullable
as String,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of Body
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnimationConfigCopyWith<$Res>? get cardsAnimationConfig {
    if (_self.cardsAnimationConfig == null) {
    return null;
  }

  return $AnimationConfigCopyWith<$Res>(_self.cardsAnimationConfig!, (value) {
    return _then(_self.copyWith(cardsAnimationConfig: value));
  });
}
}


/// Adds pattern-matching-related methods to [Body].
extension BodyPatterns on Body {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Body value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Body() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Body value)  $default,){
final _that = this;
switch (_that) {
case _Body():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Body value)?  $default,){
final _that = this;
switch (_that) {
case _Body() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'auto_scroll_enabled')  bool autoScrollEnabled, @JsonKey(name: 'bills_count')  String billsCount, @JsonKey(name: 'cards_animation_config')  AnimationConfig? cardsAnimationConfig,  String orientation, @JsonKey(name: 'template_type')  String templateType,  String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Body() when $default != null:
return $default(_that.autoScrollEnabled,_that.billsCount,_that.cardsAnimationConfig,_that.orientation,_that.templateType,_that.title);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'auto_scroll_enabled')  bool autoScrollEnabled, @JsonKey(name: 'bills_count')  String billsCount, @JsonKey(name: 'cards_animation_config')  AnimationConfig? cardsAnimationConfig,  String orientation, @JsonKey(name: 'template_type')  String templateType,  String title)  $default,) {final _that = this;
switch (_that) {
case _Body():
return $default(_that.autoScrollEnabled,_that.billsCount,_that.cardsAnimationConfig,_that.orientation,_that.templateType,_that.title);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'auto_scroll_enabled')  bool autoScrollEnabled, @JsonKey(name: 'bills_count')  String billsCount, @JsonKey(name: 'cards_animation_config')  AnimationConfig? cardsAnimationConfig,  String orientation, @JsonKey(name: 'template_type')  String templateType,  String title)?  $default,) {final _that = this;
switch (_that) {
case _Body() when $default != null:
return $default(_that.autoScrollEnabled,_that.billsCount,_that.cardsAnimationConfig,_that.orientation,_that.templateType,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Body implements Body {
  const _Body({@JsonKey(name: 'auto_scroll_enabled') required this.autoScrollEnabled, @JsonKey(name: 'bills_count') required this.billsCount, @JsonKey(name: 'cards_animation_config') this.cardsAnimationConfig, required this.orientation, @JsonKey(name: 'template_type') required this.templateType, required this.title});
  factory _Body.fromJson(Map<String, dynamic> json) => _$BodyFromJson(json);

@override@JsonKey(name: 'auto_scroll_enabled') final  bool autoScrollEnabled;
@override@JsonKey(name: 'bills_count') final  String billsCount;
@override@JsonKey(name: 'cards_animation_config') final  AnimationConfig? cardsAnimationConfig;
@override final  String orientation;
@override@JsonKey(name: 'template_type') final  String templateType;
@override final  String title;

/// Create a copy of Body
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BodyCopyWith<_Body> get copyWith => __$BodyCopyWithImpl<_Body>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Body&&(identical(other.autoScrollEnabled, autoScrollEnabled) || other.autoScrollEnabled == autoScrollEnabled)&&(identical(other.billsCount, billsCount) || other.billsCount == billsCount)&&(identical(other.cardsAnimationConfig, cardsAnimationConfig) || other.cardsAnimationConfig == cardsAnimationConfig)&&(identical(other.orientation, orientation) || other.orientation == orientation)&&(identical(other.templateType, templateType) || other.templateType == templateType)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,autoScrollEnabled,billsCount,cardsAnimationConfig,orientation,templateType,title);

@override
String toString() {
  return 'Body(autoScrollEnabled: $autoScrollEnabled, billsCount: $billsCount, cardsAnimationConfig: $cardsAnimationConfig, orientation: $orientation, templateType: $templateType, title: $title)';
}


}

/// @nodoc
abstract mixin class _$BodyCopyWith<$Res> implements $BodyCopyWith<$Res> {
  factory _$BodyCopyWith(_Body value, $Res Function(_Body) _then) = __$BodyCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'auto_scroll_enabled') bool autoScrollEnabled,@JsonKey(name: 'bills_count') String billsCount,@JsonKey(name: 'cards_animation_config') AnimationConfig? cardsAnimationConfig, String orientation,@JsonKey(name: 'template_type') String templateType, String title
});


@override $AnimationConfigCopyWith<$Res>? get cardsAnimationConfig;

}
/// @nodoc
class __$BodyCopyWithImpl<$Res>
    implements _$BodyCopyWith<$Res> {
  __$BodyCopyWithImpl(this._self, this._then);

  final _Body _self;
  final $Res Function(_Body) _then;

/// Create a copy of Body
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? autoScrollEnabled = null,Object? billsCount = null,Object? cardsAnimationConfig = freezed,Object? orientation = null,Object? templateType = null,Object? title = null,}) {
  return _then(_Body(
autoScrollEnabled: null == autoScrollEnabled ? _self.autoScrollEnabled : autoScrollEnabled // ignore: cast_nullable_to_non_nullable
as bool,billsCount: null == billsCount ? _self.billsCount : billsCount // ignore: cast_nullable_to_non_nullable
as String,cardsAnimationConfig: freezed == cardsAnimationConfig ? _self.cardsAnimationConfig : cardsAnimationConfig // ignore: cast_nullable_to_non_nullable
as AnimationConfig?,orientation: null == orientation ? _self.orientation : orientation // ignore: cast_nullable_to_non_nullable
as String,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of Body
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AnimationConfigCopyWith<$Res>? get cardsAnimationConfig {
    if (_self.cardsAnimationConfig == null) {
    return null;
  }

  return $AnimationConfigCopyWith<$Res>(_self.cardsAnimationConfig!, (value) {
    return _then(_self.copyWith(cardsAnimationConfig: value));
  });
}
}


/// @nodoc
mixin _$AnimationConfig {

 int get count; int get delay; String get duration;
/// Create a copy of AnimationConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AnimationConfigCopyWith<AnimationConfig> get copyWith => _$AnimationConfigCopyWithImpl<AnimationConfig>(this as AnimationConfig, _$identity);

  /// Serializes this AnimationConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AnimationConfig&&(identical(other.count, count) || other.count == count)&&(identical(other.delay, delay) || other.delay == delay)&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,delay,duration);

@override
String toString() {
  return 'AnimationConfig(count: $count, delay: $delay, duration: $duration)';
}


}

/// @nodoc
abstract mixin class $AnimationConfigCopyWith<$Res>  {
  factory $AnimationConfigCopyWith(AnimationConfig value, $Res Function(AnimationConfig) _then) = _$AnimationConfigCopyWithImpl;
@useResult
$Res call({
 int count, int delay, String duration
});




}
/// @nodoc
class _$AnimationConfigCopyWithImpl<$Res>
    implements $AnimationConfigCopyWith<$Res> {
  _$AnimationConfigCopyWithImpl(this._self, this._then);

  final AnimationConfig _self;
  final $Res Function(AnimationConfig) _then;

/// Create a copy of AnimationConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? delay = null,Object? duration = null,}) {
  return _then(_self.copyWith(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,delay: null == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [AnimationConfig].
extension AnimationConfigPatterns on AnimationConfig {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AnimationConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AnimationConfig() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AnimationConfig value)  $default,){
final _that = this;
switch (_that) {
case _AnimationConfig():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AnimationConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AnimationConfig() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  int delay,  String duration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AnimationConfig() when $default != null:
return $default(_that.count,_that.delay,_that.duration);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  int delay,  String duration)  $default,) {final _that = this;
switch (_that) {
case _AnimationConfig():
return $default(_that.count,_that.delay,_that.duration);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  int delay,  String duration)?  $default,) {final _that = this;
switch (_that) {
case _AnimationConfig() when $default != null:
return $default(_that.count,_that.delay,_that.duration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AnimationConfig implements AnimationConfig {
  const _AnimationConfig({required this.count, required this.delay, required this.duration});
  factory _AnimationConfig.fromJson(Map<String, dynamic> json) => _$AnimationConfigFromJson(json);

@override final  int count;
@override final  int delay;
@override final  String duration;

/// Create a copy of AnimationConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AnimationConfigCopyWith<_AnimationConfig> get copyWith => __$AnimationConfigCopyWithImpl<_AnimationConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AnimationConfigToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AnimationConfig&&(identical(other.count, count) || other.count == count)&&(identical(other.delay, delay) || other.delay == delay)&&(identical(other.duration, duration) || other.duration == duration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,delay,duration);

@override
String toString() {
  return 'AnimationConfig(count: $count, delay: $delay, duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$AnimationConfigCopyWith<$Res> implements $AnimationConfigCopyWith<$Res> {
  factory _$AnimationConfigCopyWith(_AnimationConfig value, $Res Function(_AnimationConfig) _then) = __$AnimationConfigCopyWithImpl;
@override @useResult
$Res call({
 int count, int delay, String duration
});




}
/// @nodoc
class __$AnimationConfigCopyWithImpl<$Res>
    implements _$AnimationConfigCopyWith<$Res> {
  __$AnimationConfigCopyWithImpl(this._self, this._then);

  final _AnimationConfig _self;
  final $Res Function(_AnimationConfig) _then;

/// Create a copy of AnimationConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? delay = null,Object? duration = null,}) {
  return _then(_AnimationConfig(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,delay: null == delay ? _self.delay : delay // ignore: cast_nullable_to_non_nullable
as int,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ChildCard {

@JsonKey(name: 'entity_type') String get entityType;@JsonKey(name: 'external_id') String get externalId;@JsonKey(name: 'template_name') String get templateName;@JsonKey(name: 'template_properties') CardTemplateProperties get templateProperties;
/// Create a copy of ChildCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChildCardCopyWith<ChildCard> get copyWith => _$ChildCardCopyWithImpl<ChildCard>(this as ChildCard, _$identity);

  /// Serializes this ChildCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChildCard&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.templateName, templateName) || other.templateName == templateName)&&(identical(other.templateProperties, templateProperties) || other.templateProperties == templateProperties));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,externalId,templateName,templateProperties);

@override
String toString() {
  return 'ChildCard(entityType: $entityType, externalId: $externalId, templateName: $templateName, templateProperties: $templateProperties)';
}


}

/// @nodoc
abstract mixin class $ChildCardCopyWith<$Res>  {
  factory $ChildCardCopyWith(ChildCard value, $Res Function(ChildCard) _then) = _$ChildCardCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'external_id') String externalId,@JsonKey(name: 'template_name') String templateName,@JsonKey(name: 'template_properties') CardTemplateProperties templateProperties
});


$CardTemplatePropertiesCopyWith<$Res> get templateProperties;

}
/// @nodoc
class _$ChildCardCopyWithImpl<$Res>
    implements $ChildCardCopyWith<$Res> {
  _$ChildCardCopyWithImpl(this._self, this._then);

  final ChildCard _self;
  final $Res Function(ChildCard) _then;

/// Create a copy of ChildCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entityType = null,Object? externalId = null,Object? templateName = null,Object? templateProperties = null,}) {
  return _then(_self.copyWith(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,templateName: null == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String,templateProperties: null == templateProperties ? _self.templateProperties : templateProperties // ignore: cast_nullable_to_non_nullable
as CardTemplateProperties,
  ));
}
/// Create a copy of ChildCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardTemplatePropertiesCopyWith<$Res> get templateProperties {
  
  return $CardTemplatePropertiesCopyWith<$Res>(_self.templateProperties, (value) {
    return _then(_self.copyWith(templateProperties: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChildCard].
extension ChildCardPatterns on ChildCard {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChildCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChildCard() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChildCard value)  $default,){
final _that = this;
switch (_that) {
case _ChildCard():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChildCard value)?  $default,){
final _that = this;
switch (_that) {
case _ChildCard() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'external_id')  String externalId, @JsonKey(name: 'template_name')  String templateName, @JsonKey(name: 'template_properties')  CardTemplateProperties templateProperties)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChildCard() when $default != null:
return $default(_that.entityType,_that.externalId,_that.templateName,_that.templateProperties);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'external_id')  String externalId, @JsonKey(name: 'template_name')  String templateName, @JsonKey(name: 'template_properties')  CardTemplateProperties templateProperties)  $default,) {final _that = this;
switch (_that) {
case _ChildCard():
return $default(_that.entityType,_that.externalId,_that.templateName,_that.templateProperties);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'external_id')  String externalId, @JsonKey(name: 'template_name')  String templateName, @JsonKey(name: 'template_properties')  CardTemplateProperties templateProperties)?  $default,) {final _that = this;
switch (_that) {
case _ChildCard() when $default != null:
return $default(_that.entityType,_that.externalId,_that.templateName,_that.templateProperties);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChildCard implements ChildCard {
  const _ChildCard({@JsonKey(name: 'entity_type') required this.entityType, @JsonKey(name: 'external_id') required this.externalId, @JsonKey(name: 'template_name') required this.templateName, @JsonKey(name: 'template_properties') required this.templateProperties});
  factory _ChildCard.fromJson(Map<String, dynamic> json) => _$ChildCardFromJson(json);

@override@JsonKey(name: 'entity_type') final  String entityType;
@override@JsonKey(name: 'external_id') final  String externalId;
@override@JsonKey(name: 'template_name') final  String templateName;
@override@JsonKey(name: 'template_properties') final  CardTemplateProperties templateProperties;

/// Create a copy of ChildCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChildCardCopyWith<_ChildCard> get copyWith => __$ChildCardCopyWithImpl<_ChildCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChildCardToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChildCard&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.externalId, externalId) || other.externalId == externalId)&&(identical(other.templateName, templateName) || other.templateName == templateName)&&(identical(other.templateProperties, templateProperties) || other.templateProperties == templateProperties));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,externalId,templateName,templateProperties);

@override
String toString() {
  return 'ChildCard(entityType: $entityType, externalId: $externalId, templateName: $templateName, templateProperties: $templateProperties)';
}


}

/// @nodoc
abstract mixin class _$ChildCardCopyWith<$Res> implements $ChildCardCopyWith<$Res> {
  factory _$ChildCardCopyWith(_ChildCard value, $Res Function(_ChildCard) _then) = __$ChildCardCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'external_id') String externalId,@JsonKey(name: 'template_name') String templateName,@JsonKey(name: 'template_properties') CardTemplateProperties templateProperties
});


@override $CardTemplatePropertiesCopyWith<$Res> get templateProperties;

}
/// @nodoc
class __$ChildCardCopyWithImpl<$Res>
    implements _$ChildCardCopyWith<$Res> {
  __$ChildCardCopyWithImpl(this._self, this._then);

  final _ChildCard _self;
  final $Res Function(_ChildCard) _then;

/// Create a copy of ChildCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entityType = null,Object? externalId = null,Object? templateName = null,Object? templateProperties = null,}) {
  return _then(_ChildCard(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,externalId: null == externalId ? _self.externalId : externalId // ignore: cast_nullable_to_non_nullable
as String,templateName: null == templateName ? _self.templateName : templateName // ignore: cast_nullable_to_non_nullable
as String,templateProperties: null == templateProperties ? _self.templateProperties : templateProperties // ignore: cast_nullable_to_non_nullable
as CardTemplateProperties,
  ));
}

/// Create a copy of ChildCard
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardTemplatePropertiesCopyWith<$Res> get templateProperties {
  
  return $CardTemplatePropertiesCopyWith<$Res>(_self.templateProperties, (value) {
    return _then(_self.copyWith(templateProperties: value));
  });
}
}


/// @nodoc
mixin _$CardTemplateProperties {

 CardBody get body; Ctas? get ctas;
/// Create a copy of CardTemplateProperties
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardTemplatePropertiesCopyWith<CardTemplateProperties> get copyWith => _$CardTemplatePropertiesCopyWithImpl<CardTemplateProperties>(this as CardTemplateProperties, _$identity);

  /// Serializes this CardTemplateProperties to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardTemplateProperties&&(identical(other.body, body) || other.body == body)&&(identical(other.ctas, ctas) || other.ctas == ctas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,body,ctas);

@override
String toString() {
  return 'CardTemplateProperties(body: $body, ctas: $ctas)';
}


}

/// @nodoc
abstract mixin class $CardTemplatePropertiesCopyWith<$Res>  {
  factory $CardTemplatePropertiesCopyWith(CardTemplateProperties value, $Res Function(CardTemplateProperties) _then) = _$CardTemplatePropertiesCopyWithImpl;
@useResult
$Res call({
 CardBody body, Ctas? ctas
});


$CardBodyCopyWith<$Res> get body;$CtasCopyWith<$Res>? get ctas;

}
/// @nodoc
class _$CardTemplatePropertiesCopyWithImpl<$Res>
    implements $CardTemplatePropertiesCopyWith<$Res> {
  _$CardTemplatePropertiesCopyWithImpl(this._self, this._then);

  final CardTemplateProperties _self;
  final $Res Function(CardTemplateProperties) _then;

/// Create a copy of CardTemplateProperties
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? body = null,Object? ctas = freezed,}) {
  return _then(_self.copyWith(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as CardBody,ctas: freezed == ctas ? _self.ctas : ctas // ignore: cast_nullable_to_non_nullable
as Ctas?,
  ));
}
/// Create a copy of CardTemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardBodyCopyWith<$Res> get body {
  
  return $CardBodyCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}/// Create a copy of CardTemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CtasCopyWith<$Res>? get ctas {
    if (_self.ctas == null) {
    return null;
  }

  return $CtasCopyWith<$Res>(_self.ctas!, (value) {
    return _then(_self.copyWith(ctas: value));
  });
}
}


/// Adds pattern-matching-related methods to [CardTemplateProperties].
extension CardTemplatePropertiesPatterns on CardTemplateProperties {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardTemplateProperties value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardTemplateProperties() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardTemplateProperties value)  $default,){
final _that = this;
switch (_that) {
case _CardTemplateProperties():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardTemplateProperties value)?  $default,){
final _that = this;
switch (_that) {
case _CardTemplateProperties() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CardBody body,  Ctas? ctas)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardTemplateProperties() when $default != null:
return $default(_that.body,_that.ctas);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CardBody body,  Ctas? ctas)  $default,) {final _that = this;
switch (_that) {
case _CardTemplateProperties():
return $default(_that.body,_that.ctas);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CardBody body,  Ctas? ctas)?  $default,) {final _that = this;
switch (_that) {
case _CardTemplateProperties() when $default != null:
return $default(_that.body,_that.ctas);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardTemplateProperties implements CardTemplateProperties {
  const _CardTemplateProperties({required this.body, this.ctas});
  factory _CardTemplateProperties.fromJson(Map<String, dynamic> json) => _$CardTemplatePropertiesFromJson(json);

@override final  CardBody body;
@override final  Ctas? ctas;

/// Create a copy of CardTemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardTemplatePropertiesCopyWith<_CardTemplateProperties> get copyWith => __$CardTemplatePropertiesCopyWithImpl<_CardTemplateProperties>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardTemplatePropertiesToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardTemplateProperties&&(identical(other.body, body) || other.body == body)&&(identical(other.ctas, ctas) || other.ctas == ctas));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,body,ctas);

@override
String toString() {
  return 'CardTemplateProperties(body: $body, ctas: $ctas)';
}


}

/// @nodoc
abstract mixin class _$CardTemplatePropertiesCopyWith<$Res> implements $CardTemplatePropertiesCopyWith<$Res> {
  factory _$CardTemplatePropertiesCopyWith(_CardTemplateProperties value, $Res Function(_CardTemplateProperties) _then) = __$CardTemplatePropertiesCopyWithImpl;
@override @useResult
$Res call({
 CardBody body, Ctas? ctas
});


@override $CardBodyCopyWith<$Res> get body;@override $CtasCopyWith<$Res>? get ctas;

}
/// @nodoc
class __$CardTemplatePropertiesCopyWithImpl<$Res>
    implements _$CardTemplatePropertiesCopyWith<$Res> {
  __$CardTemplatePropertiesCopyWithImpl(this._self, this._then);

  final _CardTemplateProperties _self;
  final $Res Function(_CardTemplateProperties) _then;

/// Create a copy of CardTemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? body = null,Object? ctas = freezed,}) {
  return _then(_CardTemplateProperties(
body: null == body ? _self.body : body // ignore: cast_nullable_to_non_nullable
as CardBody,ctas: freezed == ctas ? _self.ctas : ctas // ignore: cast_nullable_to_non_nullable
as Ctas?,
  ));
}

/// Create a copy of CardTemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardBodyCopyWith<$Res> get body {
  
  return $CardBodyCopyWith<$Res>(_self.body, (value) {
    return _then(_self.copyWith(body: value));
  });
}/// Create a copy of CardTemplateProperties
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CtasCopyWith<$Res>? get ctas {
    if (_self.ctas == null) {
    return null;
  }

  return $CtasCopyWith<$Res>(_self.ctas!, (value) {
    return _then(_self.copyWith(ctas: value));
  });
}
}


/// @nodoc
mixin _$CardBody {

@JsonKey(name: 'footer_text') String? get footerText; Logo? get logo;@JsonKey(name: 'payment_amount') String get paymentAmount;@JsonKey(name: 'payment_tag') String? get paymentTag;@JsonKey(name: 'sub_title') String get subTitle;@JsonKey(name: 'template_type') String get templateType; String get title;@JsonKey(name: 'flipper_config') FlipperConfigData? get flipperConfig;
/// Create a copy of CardBody
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardBodyCopyWith<CardBody> get copyWith => _$CardBodyCopyWithImpl<CardBody>(this as CardBody, _$identity);

  /// Serializes this CardBody to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardBody&&(identical(other.footerText, footerText) || other.footerText == footerText)&&(identical(other.logo, logo) || other.logo == logo)&&(identical(other.paymentAmount, paymentAmount) || other.paymentAmount == paymentAmount)&&(identical(other.paymentTag, paymentTag) || other.paymentTag == paymentTag)&&(identical(other.subTitle, subTitle) || other.subTitle == subTitle)&&(identical(other.templateType, templateType) || other.templateType == templateType)&&(identical(other.title, title) || other.title == title)&&(identical(other.flipperConfig, flipperConfig) || other.flipperConfig == flipperConfig));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,footerText,logo,paymentAmount,paymentTag,subTitle,templateType,title,flipperConfig);

@override
String toString() {
  return 'CardBody(footerText: $footerText, logo: $logo, paymentAmount: $paymentAmount, paymentTag: $paymentTag, subTitle: $subTitle, templateType: $templateType, title: $title, flipperConfig: $flipperConfig)';
}


}

/// @nodoc
abstract mixin class $CardBodyCopyWith<$Res>  {
  factory $CardBodyCopyWith(CardBody value, $Res Function(CardBody) _then) = _$CardBodyCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'footer_text') String? footerText, Logo? logo,@JsonKey(name: 'payment_amount') String paymentAmount,@JsonKey(name: 'payment_tag') String? paymentTag,@JsonKey(name: 'sub_title') String subTitle,@JsonKey(name: 'template_type') String templateType, String title,@JsonKey(name: 'flipper_config') FlipperConfigData? flipperConfig
});


$LogoCopyWith<$Res>? get logo;$FlipperConfigDataCopyWith<$Res>? get flipperConfig;

}
/// @nodoc
class _$CardBodyCopyWithImpl<$Res>
    implements $CardBodyCopyWith<$Res> {
  _$CardBodyCopyWithImpl(this._self, this._then);

  final CardBody _self;
  final $Res Function(CardBody) _then;

/// Create a copy of CardBody
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? footerText = freezed,Object? logo = freezed,Object? paymentAmount = null,Object? paymentTag = freezed,Object? subTitle = null,Object? templateType = null,Object? title = null,Object? flipperConfig = freezed,}) {
  return _then(_self.copyWith(
footerText: freezed == footerText ? _self.footerText : footerText // ignore: cast_nullable_to_non_nullable
as String?,logo: freezed == logo ? _self.logo : logo // ignore: cast_nullable_to_non_nullable
as Logo?,paymentAmount: null == paymentAmount ? _self.paymentAmount : paymentAmount // ignore: cast_nullable_to_non_nullable
as String,paymentTag: freezed == paymentTag ? _self.paymentTag : paymentTag // ignore: cast_nullable_to_non_nullable
as String?,subTitle: null == subTitle ? _self.subTitle : subTitle // ignore: cast_nullable_to_non_nullable
as String,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,flipperConfig: freezed == flipperConfig ? _self.flipperConfig : flipperConfig // ignore: cast_nullable_to_non_nullable
as FlipperConfigData?,
  ));
}
/// Create a copy of CardBody
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogoCopyWith<$Res>? get logo {
    if (_self.logo == null) {
    return null;
  }

  return $LogoCopyWith<$Res>(_self.logo!, (value) {
    return _then(_self.copyWith(logo: value));
  });
}/// Create a copy of CardBody
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlipperConfigDataCopyWith<$Res>? get flipperConfig {
    if (_self.flipperConfig == null) {
    return null;
  }

  return $FlipperConfigDataCopyWith<$Res>(_self.flipperConfig!, (value) {
    return _then(_self.copyWith(flipperConfig: value));
  });
}
}


/// Adds pattern-matching-related methods to [CardBody].
extension CardBodyPatterns on CardBody {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardBody value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardBody() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardBody value)  $default,){
final _that = this;
switch (_that) {
case _CardBody():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardBody value)?  $default,){
final _that = this;
switch (_that) {
case _CardBody() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'footer_text')  String? footerText,  Logo? logo, @JsonKey(name: 'payment_amount')  String paymentAmount, @JsonKey(name: 'payment_tag')  String? paymentTag, @JsonKey(name: 'sub_title')  String subTitle, @JsonKey(name: 'template_type')  String templateType,  String title, @JsonKey(name: 'flipper_config')  FlipperConfigData? flipperConfig)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardBody() when $default != null:
return $default(_that.footerText,_that.logo,_that.paymentAmount,_that.paymentTag,_that.subTitle,_that.templateType,_that.title,_that.flipperConfig);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'footer_text')  String? footerText,  Logo? logo, @JsonKey(name: 'payment_amount')  String paymentAmount, @JsonKey(name: 'payment_tag')  String? paymentTag, @JsonKey(name: 'sub_title')  String subTitle, @JsonKey(name: 'template_type')  String templateType,  String title, @JsonKey(name: 'flipper_config')  FlipperConfigData? flipperConfig)  $default,) {final _that = this;
switch (_that) {
case _CardBody():
return $default(_that.footerText,_that.logo,_that.paymentAmount,_that.paymentTag,_that.subTitle,_that.templateType,_that.title,_that.flipperConfig);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'footer_text')  String? footerText,  Logo? logo, @JsonKey(name: 'payment_amount')  String paymentAmount, @JsonKey(name: 'payment_tag')  String? paymentTag, @JsonKey(name: 'sub_title')  String subTitle, @JsonKey(name: 'template_type')  String templateType,  String title, @JsonKey(name: 'flipper_config')  FlipperConfigData? flipperConfig)?  $default,) {final _that = this;
switch (_that) {
case _CardBody() when $default != null:
return $default(_that.footerText,_that.logo,_that.paymentAmount,_that.paymentTag,_that.subTitle,_that.templateType,_that.title,_that.flipperConfig);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardBody implements CardBody {
  const _CardBody({@JsonKey(name: 'footer_text') this.footerText, this.logo, @JsonKey(name: 'payment_amount') required this.paymentAmount, @JsonKey(name: 'payment_tag') this.paymentTag, @JsonKey(name: 'sub_title') required this.subTitle, @JsonKey(name: 'template_type') required this.templateType, required this.title, @JsonKey(name: 'flipper_config') this.flipperConfig});
  factory _CardBody.fromJson(Map<String, dynamic> json) => _$CardBodyFromJson(json);

@override@JsonKey(name: 'footer_text') final  String? footerText;
@override final  Logo? logo;
@override@JsonKey(name: 'payment_amount') final  String paymentAmount;
@override@JsonKey(name: 'payment_tag') final  String? paymentTag;
@override@JsonKey(name: 'sub_title') final  String subTitle;
@override@JsonKey(name: 'template_type') final  String templateType;
@override final  String title;
@override@JsonKey(name: 'flipper_config') final  FlipperConfigData? flipperConfig;

/// Create a copy of CardBody
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardBodyCopyWith<_CardBody> get copyWith => __$CardBodyCopyWithImpl<_CardBody>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardBodyToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardBody&&(identical(other.footerText, footerText) || other.footerText == footerText)&&(identical(other.logo, logo) || other.logo == logo)&&(identical(other.paymentAmount, paymentAmount) || other.paymentAmount == paymentAmount)&&(identical(other.paymentTag, paymentTag) || other.paymentTag == paymentTag)&&(identical(other.subTitle, subTitle) || other.subTitle == subTitle)&&(identical(other.templateType, templateType) || other.templateType == templateType)&&(identical(other.title, title) || other.title == title)&&(identical(other.flipperConfig, flipperConfig) || other.flipperConfig == flipperConfig));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,footerText,logo,paymentAmount,paymentTag,subTitle,templateType,title,flipperConfig);

@override
String toString() {
  return 'CardBody(footerText: $footerText, logo: $logo, paymentAmount: $paymentAmount, paymentTag: $paymentTag, subTitle: $subTitle, templateType: $templateType, title: $title, flipperConfig: $flipperConfig)';
}


}

/// @nodoc
abstract mixin class _$CardBodyCopyWith<$Res> implements $CardBodyCopyWith<$Res> {
  factory _$CardBodyCopyWith(_CardBody value, $Res Function(_CardBody) _then) = __$CardBodyCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'footer_text') String? footerText, Logo? logo,@JsonKey(name: 'payment_amount') String paymentAmount,@JsonKey(name: 'payment_tag') String? paymentTag,@JsonKey(name: 'sub_title') String subTitle,@JsonKey(name: 'template_type') String templateType, String title,@JsonKey(name: 'flipper_config') FlipperConfigData? flipperConfig
});


@override $LogoCopyWith<$Res>? get logo;@override $FlipperConfigDataCopyWith<$Res>? get flipperConfig;

}
/// @nodoc
class __$CardBodyCopyWithImpl<$Res>
    implements _$CardBodyCopyWith<$Res> {
  __$CardBodyCopyWithImpl(this._self, this._then);

  final _CardBody _self;
  final $Res Function(_CardBody) _then;

/// Create a copy of CardBody
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? footerText = freezed,Object? logo = freezed,Object? paymentAmount = null,Object? paymentTag = freezed,Object? subTitle = null,Object? templateType = null,Object? title = null,Object? flipperConfig = freezed,}) {
  return _then(_CardBody(
footerText: freezed == footerText ? _self.footerText : footerText // ignore: cast_nullable_to_non_nullable
as String?,logo: freezed == logo ? _self.logo : logo // ignore: cast_nullable_to_non_nullable
as Logo?,paymentAmount: null == paymentAmount ? _self.paymentAmount : paymentAmount // ignore: cast_nullable_to_non_nullable
as String,paymentTag: freezed == paymentTag ? _self.paymentTag : paymentTag // ignore: cast_nullable_to_non_nullable
as String?,subTitle: null == subTitle ? _self.subTitle : subTitle // ignore: cast_nullable_to_non_nullable
as String,templateType: null == templateType ? _self.templateType : templateType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,flipperConfig: freezed == flipperConfig ? _self.flipperConfig : flipperConfig // ignore: cast_nullable_to_non_nullable
as FlipperConfigData?,
  ));
}

/// Create a copy of CardBody
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LogoCopyWith<$Res>? get logo {
    if (_self.logo == null) {
    return null;
  }

  return $LogoCopyWith<$Res>(_self.logo!, (value) {
    return _then(_self.copyWith(logo: value));
  });
}/// Create a copy of CardBody
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlipperConfigDataCopyWith<$Res>? get flipperConfig {
    if (_self.flipperConfig == null) {
    return null;
  }

  return $FlipperConfigDataCopyWith<$Res>(_self.flipperConfig!, (value) {
    return _then(_self.copyWith(flipperConfig: value));
  });
}
}


/// @nodoc
mixin _$Logo {

@JsonKey(name: 'bg_color') String get bgColor; String get shape; String get url;
/// Create a copy of Logo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LogoCopyWith<Logo> get copyWith => _$LogoCopyWithImpl<Logo>(this as Logo, _$identity);

  /// Serializes this Logo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Logo&&(identical(other.bgColor, bgColor) || other.bgColor == bgColor)&&(identical(other.shape, shape) || other.shape == shape)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bgColor,shape,url);

@override
String toString() {
  return 'Logo(bgColor: $bgColor, shape: $shape, url: $url)';
}


}

/// @nodoc
abstract mixin class $LogoCopyWith<$Res>  {
  factory $LogoCopyWith(Logo value, $Res Function(Logo) _then) = _$LogoCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'bg_color') String bgColor, String shape, String url
});




}
/// @nodoc
class _$LogoCopyWithImpl<$Res>
    implements $LogoCopyWith<$Res> {
  _$LogoCopyWithImpl(this._self, this._then);

  final Logo _self;
  final $Res Function(Logo) _then;

/// Create a copy of Logo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? bgColor = null,Object? shape = null,Object? url = null,}) {
  return _then(_self.copyWith(
bgColor: null == bgColor ? _self.bgColor : bgColor // ignore: cast_nullable_to_non_nullable
as String,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Logo].
extension LogoPatterns on Logo {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Logo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Logo() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Logo value)  $default,){
final _that = this;
switch (_that) {
case _Logo():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Logo value)?  $default,){
final _that = this;
switch (_that) {
case _Logo() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'bg_color')  String bgColor,  String shape,  String url)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Logo() when $default != null:
return $default(_that.bgColor,_that.shape,_that.url);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'bg_color')  String bgColor,  String shape,  String url)  $default,) {final _that = this;
switch (_that) {
case _Logo():
return $default(_that.bgColor,_that.shape,_that.url);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'bg_color')  String bgColor,  String shape,  String url)?  $default,) {final _that = this;
switch (_that) {
case _Logo() when $default != null:
return $default(_that.bgColor,_that.shape,_that.url);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Logo implements Logo {
  const _Logo({@JsonKey(name: 'bg_color') required this.bgColor, required this.shape, required this.url});
  factory _Logo.fromJson(Map<String, dynamic> json) => _$LogoFromJson(json);

@override@JsonKey(name: 'bg_color') final  String bgColor;
@override final  String shape;
@override final  String url;

/// Create a copy of Logo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LogoCopyWith<_Logo> get copyWith => __$LogoCopyWithImpl<_Logo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LogoToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Logo&&(identical(other.bgColor, bgColor) || other.bgColor == bgColor)&&(identical(other.shape, shape) || other.shape == shape)&&(identical(other.url, url) || other.url == url));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,bgColor,shape,url);

@override
String toString() {
  return 'Logo(bgColor: $bgColor, shape: $shape, url: $url)';
}


}

/// @nodoc
abstract mixin class _$LogoCopyWith<$Res> implements $LogoCopyWith<$Res> {
  factory _$LogoCopyWith(_Logo value, $Res Function(_Logo) _then) = __$LogoCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'bg_color') String bgColor, String shape, String url
});




}
/// @nodoc
class __$LogoCopyWithImpl<$Res>
    implements _$LogoCopyWith<$Res> {
  __$LogoCopyWithImpl(this._self, this._then);

  final _Logo _self;
  final $Res Function(_Logo) _then;

/// Create a copy of Logo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? bgColor = null,Object? shape = null,Object? url = null,}) {
  return _then(_Logo(
bgColor: null == bgColor ? _self.bgColor : bgColor // ignore: cast_nullable_to_non_nullable
as String,shape: null == shape ? _self.shape : shape // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FlipperConfigData {

@JsonKey(name: 'final_stage') FinalStage? get finalStage;@JsonKey(name: 'flip_count') int get flipCount;@JsonKey(name: 'flip_delay') int get flipDelay; List<FlipperItem> get items;
/// Create a copy of FlipperConfigData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlipperConfigDataCopyWith<FlipperConfigData> get copyWith => _$FlipperConfigDataCopyWithImpl<FlipperConfigData>(this as FlipperConfigData, _$identity);

  /// Serializes this FlipperConfigData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlipperConfigData&&(identical(other.finalStage, finalStage) || other.finalStage == finalStage)&&(identical(other.flipCount, flipCount) || other.flipCount == flipCount)&&(identical(other.flipDelay, flipDelay) || other.flipDelay == flipDelay)&&const DeepCollectionEquality().equals(other.items, items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,finalStage,flipCount,flipDelay,const DeepCollectionEquality().hash(items));

@override
String toString() {
  return 'FlipperConfigData(finalStage: $finalStage, flipCount: $flipCount, flipDelay: $flipDelay, items: $items)';
}


}

/// @nodoc
abstract mixin class $FlipperConfigDataCopyWith<$Res>  {
  factory $FlipperConfigDataCopyWith(FlipperConfigData value, $Res Function(FlipperConfigData) _then) = _$FlipperConfigDataCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'final_stage') FinalStage? finalStage,@JsonKey(name: 'flip_count') int flipCount,@JsonKey(name: 'flip_delay') int flipDelay, List<FlipperItem> items
});


$FinalStageCopyWith<$Res>? get finalStage;

}
/// @nodoc
class _$FlipperConfigDataCopyWithImpl<$Res>
    implements $FlipperConfigDataCopyWith<$Res> {
  _$FlipperConfigDataCopyWithImpl(this._self, this._then);

  final FlipperConfigData _self;
  final $Res Function(FlipperConfigData) _then;

/// Create a copy of FlipperConfigData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? finalStage = freezed,Object? flipCount = null,Object? flipDelay = null,Object? items = null,}) {
  return _then(_self.copyWith(
finalStage: freezed == finalStage ? _self.finalStage : finalStage // ignore: cast_nullable_to_non_nullable
as FinalStage?,flipCount: null == flipCount ? _self.flipCount : flipCount // ignore: cast_nullable_to_non_nullable
as int,flipDelay: null == flipDelay ? _self.flipDelay : flipDelay // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<FlipperItem>,
  ));
}
/// Create a copy of FlipperConfigData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinalStageCopyWith<$Res>? get finalStage {
    if (_self.finalStage == null) {
    return null;
  }

  return $FinalStageCopyWith<$Res>(_self.finalStage!, (value) {
    return _then(_self.copyWith(finalStage: value));
  });
}
}


/// Adds pattern-matching-related methods to [FlipperConfigData].
extension FlipperConfigDataPatterns on FlipperConfigData {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlipperConfigData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlipperConfigData() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlipperConfigData value)  $default,){
final _that = this;
switch (_that) {
case _FlipperConfigData():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlipperConfigData value)?  $default,){
final _that = this;
switch (_that) {
case _FlipperConfigData() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'final_stage')  FinalStage? finalStage, @JsonKey(name: 'flip_count')  int flipCount, @JsonKey(name: 'flip_delay')  int flipDelay,  List<FlipperItem> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlipperConfigData() when $default != null:
return $default(_that.finalStage,_that.flipCount,_that.flipDelay,_that.items);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'final_stage')  FinalStage? finalStage, @JsonKey(name: 'flip_count')  int flipCount, @JsonKey(name: 'flip_delay')  int flipDelay,  List<FlipperItem> items)  $default,) {final _that = this;
switch (_that) {
case _FlipperConfigData():
return $default(_that.finalStage,_that.flipCount,_that.flipDelay,_that.items);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'final_stage')  FinalStage? finalStage, @JsonKey(name: 'flip_count')  int flipCount, @JsonKey(name: 'flip_delay')  int flipDelay,  List<FlipperItem> items)?  $default,) {final _that = this;
switch (_that) {
case _FlipperConfigData() when $default != null:
return $default(_that.finalStage,_that.flipCount,_that.flipDelay,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlipperConfigData implements FlipperConfigData {
  const _FlipperConfigData({@JsonKey(name: 'final_stage') this.finalStage, @JsonKey(name: 'flip_count') required this.flipCount, @JsonKey(name: 'flip_delay') required this.flipDelay, required final  List<FlipperItem> items}): _items = items;
  factory _FlipperConfigData.fromJson(Map<String, dynamic> json) => _$FlipperConfigDataFromJson(json);

@override@JsonKey(name: 'final_stage') final  FinalStage? finalStage;
@override@JsonKey(name: 'flip_count') final  int flipCount;
@override@JsonKey(name: 'flip_delay') final  int flipDelay;
 final  List<FlipperItem> _items;
@override List<FlipperItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of FlipperConfigData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlipperConfigDataCopyWith<_FlipperConfigData> get copyWith => __$FlipperConfigDataCopyWithImpl<_FlipperConfigData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlipperConfigDataToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlipperConfigData&&(identical(other.finalStage, finalStage) || other.finalStage == finalStage)&&(identical(other.flipCount, flipCount) || other.flipCount == flipCount)&&(identical(other.flipDelay, flipDelay) || other.flipDelay == flipDelay)&&const DeepCollectionEquality().equals(other._items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,finalStage,flipCount,flipDelay,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'FlipperConfigData(finalStage: $finalStage, flipCount: $flipCount, flipDelay: $flipDelay, items: $items)';
}


}

/// @nodoc
abstract mixin class _$FlipperConfigDataCopyWith<$Res> implements $FlipperConfigDataCopyWith<$Res> {
  factory _$FlipperConfigDataCopyWith(_FlipperConfigData value, $Res Function(_FlipperConfigData) _then) = __$FlipperConfigDataCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'final_stage') FinalStage? finalStage,@JsonKey(name: 'flip_count') int flipCount,@JsonKey(name: 'flip_delay') int flipDelay, List<FlipperItem> items
});


@override $FinalStageCopyWith<$Res>? get finalStage;

}
/// @nodoc
class __$FlipperConfigDataCopyWithImpl<$Res>
    implements _$FlipperConfigDataCopyWith<$Res> {
  __$FlipperConfigDataCopyWithImpl(this._self, this._then);

  final _FlipperConfigData _self;
  final $Res Function(_FlipperConfigData) _then;

/// Create a copy of FlipperConfigData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? finalStage = freezed,Object? flipCount = null,Object? flipDelay = null,Object? items = null,}) {
  return _then(_FlipperConfigData(
finalStage: freezed == finalStage ? _self.finalStage : finalStage // ignore: cast_nullable_to_non_nullable
as FinalStage?,flipCount: null == flipCount ? _self.flipCount : flipCount // ignore: cast_nullable_to_non_nullable
as int,flipDelay: null == flipDelay ? _self.flipDelay : flipDelay // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<FlipperItem>,
  ));
}

/// Create a copy of FlipperConfigData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FinalStageCopyWith<$Res>? get finalStage {
    if (_self.finalStage == null) {
    return null;
  }

  return $FinalStageCopyWith<$Res>(_self.finalStage!, (value) {
    return _then(_self.copyWith(finalStage: value));
  });
}
}


/// @nodoc
mixin _$FinalStage {

 String get text;
/// Create a copy of FinalStage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FinalStageCopyWith<FinalStage> get copyWith => _$FinalStageCopyWithImpl<FinalStage>(this as FinalStage, _$identity);

  /// Serializes this FinalStage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FinalStage&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FinalStage(text: $text)';
}


}

/// @nodoc
abstract mixin class $FinalStageCopyWith<$Res>  {
  factory $FinalStageCopyWith(FinalStage value, $Res Function(FinalStage) _then) = _$FinalStageCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$FinalStageCopyWithImpl<$Res>
    implements $FinalStageCopyWith<$Res> {
  _$FinalStageCopyWithImpl(this._self, this._then);

  final FinalStage _self;
  final $Res Function(FinalStage) _then;

/// Create a copy of FinalStage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FinalStage].
extension FinalStagePatterns on FinalStage {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FinalStage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FinalStage() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FinalStage value)  $default,){
final _that = this;
switch (_that) {
case _FinalStage():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FinalStage value)?  $default,){
final _that = this;
switch (_that) {
case _FinalStage() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FinalStage() when $default != null:
return $default(_that.text);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text)  $default,) {final _that = this;
switch (_that) {
case _FinalStage():
return $default(_that.text);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text)?  $default,) {final _that = this;
switch (_that) {
case _FinalStage() when $default != null:
return $default(_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FinalStage implements FinalStage {
  const _FinalStage({required this.text});
  factory _FinalStage.fromJson(Map<String, dynamic> json) => _$FinalStageFromJson(json);

@override final  String text;

/// Create a copy of FinalStage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FinalStageCopyWith<_FinalStage> get copyWith => __$FinalStageCopyWithImpl<_FinalStage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FinalStageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FinalStage&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FinalStage(text: $text)';
}


}

/// @nodoc
abstract mixin class _$FinalStageCopyWith<$Res> implements $FinalStageCopyWith<$Res> {
  factory _$FinalStageCopyWith(_FinalStage value, $Res Function(_FinalStage) _then) = __$FinalStageCopyWithImpl;
@override @useResult
$Res call({
 String text
});




}
/// @nodoc
class __$FinalStageCopyWithImpl<$Res>
    implements _$FinalStageCopyWith<$Res> {
  __$FinalStageCopyWithImpl(this._self, this._then);

  final _FinalStage _self;
  final $Res Function(_FinalStage) _then;

/// Create a copy of FinalStage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_FinalStage(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$FlipperItem {

 String get text;
/// Create a copy of FlipperItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlipperItemCopyWith<FlipperItem> get copyWith => _$FlipperItemCopyWithImpl<FlipperItem>(this as FlipperItem, _$identity);

  /// Serializes this FlipperItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlipperItem&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FlipperItem(text: $text)';
}


}

/// @nodoc
abstract mixin class $FlipperItemCopyWith<$Res>  {
  factory $FlipperItemCopyWith(FlipperItem value, $Res Function(FlipperItem) _then) = _$FlipperItemCopyWithImpl;
@useResult
$Res call({
 String text
});




}
/// @nodoc
class _$FlipperItemCopyWithImpl<$Res>
    implements $FlipperItemCopyWith<$Res> {
  _$FlipperItemCopyWithImpl(this._self, this._then);

  final FlipperItem _self;
  final $Res Function(FlipperItem) _then;

/// Create a copy of FlipperItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? text = null,}) {
  return _then(_self.copyWith(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [FlipperItem].
extension FlipperItemPatterns on FlipperItem {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlipperItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlipperItem() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlipperItem value)  $default,){
final _that = this;
switch (_that) {
case _FlipperItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlipperItem value)?  $default,){
final _that = this;
switch (_that) {
case _FlipperItem() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlipperItem() when $default != null:
return $default(_that.text);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String text)  $default,) {final _that = this;
switch (_that) {
case _FlipperItem():
return $default(_that.text);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String text)?  $default,) {final _that = this;
switch (_that) {
case _FlipperItem() when $default != null:
return $default(_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FlipperItem implements FlipperItem {
  const _FlipperItem({required this.text});
  factory _FlipperItem.fromJson(Map<String, dynamic> json) => _$FlipperItemFromJson(json);

@override final  String text;

/// Create a copy of FlipperItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlipperItemCopyWith<_FlipperItem> get copyWith => __$FlipperItemCopyWithImpl<_FlipperItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FlipperItemToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlipperItem&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,text);

@override
String toString() {
  return 'FlipperItem(text: $text)';
}


}

/// @nodoc
abstract mixin class _$FlipperItemCopyWith<$Res> implements $FlipperItemCopyWith<$Res> {
  factory _$FlipperItemCopyWith(_FlipperItem value, $Res Function(_FlipperItem) _then) = __$FlipperItemCopyWithImpl;
@override @useResult
$Res call({
 String text
});




}
/// @nodoc
class __$FlipperItemCopyWithImpl<$Res>
    implements _$FlipperItemCopyWith<$Res> {
  __$FlipperItemCopyWithImpl(this._self, this._then);

  final _FlipperItem _self;
  final $Res Function(_FlipperItem) _then;

/// Create a copy of FlipperItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? text = null,}) {
  return _then(_FlipperItem(
text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$Ctas {

 Cta? get primary;
/// Create a copy of Ctas
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CtasCopyWith<Ctas> get copyWith => _$CtasCopyWithImpl<Ctas>(this as Ctas, _$identity);

  /// Serializes this Ctas to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Ctas&&(identical(other.primary, primary) || other.primary == primary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,primary);

@override
String toString() {
  return 'Ctas(primary: $primary)';
}


}

/// @nodoc
abstract mixin class $CtasCopyWith<$Res>  {
  factory $CtasCopyWith(Ctas value, $Res Function(Ctas) _then) = _$CtasCopyWithImpl;
@useResult
$Res call({
 Cta? primary
});


$CtaCopyWith<$Res>? get primary;

}
/// @nodoc
class _$CtasCopyWithImpl<$Res>
    implements $CtasCopyWith<$Res> {
  _$CtasCopyWithImpl(this._self, this._then);

  final Ctas _self;
  final $Res Function(Ctas) _then;

/// Create a copy of Ctas
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? primary = freezed,}) {
  return _then(_self.copyWith(
primary: freezed == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as Cta?,
  ));
}
/// Create a copy of Ctas
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CtaCopyWith<$Res>? get primary {
    if (_self.primary == null) {
    return null;
  }

  return $CtaCopyWith<$Res>(_self.primary!, (value) {
    return _then(_self.copyWith(primary: value));
  });
}
}


/// Adds pattern-matching-related methods to [Ctas].
extension CtasPatterns on Ctas {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Ctas value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Ctas() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Ctas value)  $default,){
final _that = this;
switch (_that) {
case _Ctas():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Ctas value)?  $default,){
final _that = this;
switch (_that) {
case _Ctas() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Cta? primary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Ctas() when $default != null:
return $default(_that.primary);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Cta? primary)  $default,) {final _that = this;
switch (_that) {
case _Ctas():
return $default(_that.primary);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Cta? primary)?  $default,) {final _that = this;
switch (_that) {
case _Ctas() when $default != null:
return $default(_that.primary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Ctas implements Ctas {
  const _Ctas({this.primary});
  factory _Ctas.fromJson(Map<String, dynamic> json) => _$CtasFromJson(json);

@override final  Cta? primary;

/// Create a copy of Ctas
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CtasCopyWith<_Ctas> get copyWith => __$CtasCopyWithImpl<_Ctas>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CtasToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ctas&&(identical(other.primary, primary) || other.primary == primary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,primary);

@override
String toString() {
  return 'Ctas(primary: $primary)';
}


}

/// @nodoc
abstract mixin class _$CtasCopyWith<$Res> implements $CtasCopyWith<$Res> {
  factory _$CtasCopyWith(_Ctas value, $Res Function(_Ctas) _then) = __$CtasCopyWithImpl;
@override @useResult
$Res call({
 Cta? primary
});


@override $CtaCopyWith<$Res>? get primary;

}
/// @nodoc
class __$CtasCopyWithImpl<$Res>
    implements _$CtasCopyWith<$Res> {
  __$CtasCopyWithImpl(this._self, this._then);

  final _Ctas _self;
  final $Res Function(_Ctas) _then;

/// Create a copy of Ctas
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? primary = freezed,}) {
  return _then(_Ctas(
primary: freezed == primary ? _self.primary : primary // ignore: cast_nullable_to_non_nullable
as Cta?,
  ));
}

/// Create a copy of Ctas
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CtaCopyWith<$Res>? get primary {
    if (_self.primary == null) {
    return null;
  }

  return $CtaCopyWith<$Res>(_self.primary!, (value) {
    return _then(_self.copyWith(primary: value));
  });
}
}


/// @nodoc
mixin _$Cta {

 String get title; String get type;
/// Create a copy of Cta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CtaCopyWith<Cta> get copyWith => _$CtaCopyWithImpl<Cta>(this as Cta, _$identity);

  /// Serializes this Cta to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Cta&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,type);

@override
String toString() {
  return 'Cta(title: $title, type: $type)';
}


}

/// @nodoc
abstract mixin class $CtaCopyWith<$Res>  {
  factory $CtaCopyWith(Cta value, $Res Function(Cta) _then) = _$CtaCopyWithImpl;
@useResult
$Res call({
 String title, String type
});




}
/// @nodoc
class _$CtaCopyWithImpl<$Res>
    implements $CtaCopyWith<$Res> {
  _$CtaCopyWithImpl(this._self, this._then);

  final Cta _self;
  final $Res Function(Cta) _then;

/// Create a copy of Cta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? type = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Cta].
extension CtaPatterns on Cta {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Cta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Cta() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Cta value)  $default,){
final _that = this;
switch (_that) {
case _Cta():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Cta value)?  $default,){
final _that = this;
switch (_that) {
case _Cta() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  String type)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Cta() when $default != null:
return $default(_that.title,_that.type);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  String type)  $default,) {final _that = this;
switch (_that) {
case _Cta():
return $default(_that.title,_that.type);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  String type)?  $default,) {final _that = this;
switch (_that) {
case _Cta() when $default != null:
return $default(_that.title,_that.type);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Cta implements Cta {
  const _Cta({required this.title, required this.type});
  factory _Cta.fromJson(Map<String, dynamic> json) => _$CtaFromJson(json);

@override final  String title;
@override final  String type;

/// Create a copy of Cta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CtaCopyWith<_Cta> get copyWith => __$CtaCopyWithImpl<_Cta>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CtaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Cta&&(identical(other.title, title) || other.title == title)&&(identical(other.type, type) || other.type == type));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title,type);

@override
String toString() {
  return 'Cta(title: $title, type: $type)';
}


}

/// @nodoc
abstract mixin class _$CtaCopyWith<$Res> implements $CtaCopyWith<$Res> {
  factory _$CtaCopyWith(_Cta value, $Res Function(_Cta) _then) = __$CtaCopyWithImpl;
@override @useResult
$Res call({
 String title, String type
});




}
/// @nodoc
class __$CtaCopyWithImpl<$Res>
    implements _$CtaCopyWith<$Res> {
  __$CtaCopyWithImpl(this._self, this._then);

  final _Cta _self;
  final $Res Function(_Cta) _then;

/// Create a copy of Cta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? type = null,}) {
  return _then(_Cta(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
