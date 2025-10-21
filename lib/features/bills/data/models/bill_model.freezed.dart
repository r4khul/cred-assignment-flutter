// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bill_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BillModel {

 String get name; String get account; String get amount; String get status; String? get logoUrl; String? get logoBgColor; String? get logoShape; FlipperConfigModel? get flipperConfig; String? get paymentTag;
/// Create a copy of BillModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BillModelCopyWith<BillModel> get copyWith => _$BillModelCopyWithImpl<BillModel>(this as BillModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BillModel&&(identical(other.name, name) || other.name == name)&&(identical(other.account, account) || other.account == account)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.logoBgColor, logoBgColor) || other.logoBgColor == logoBgColor)&&(identical(other.logoShape, logoShape) || other.logoShape == logoShape)&&(identical(other.flipperConfig, flipperConfig) || other.flipperConfig == flipperConfig)&&(identical(other.paymentTag, paymentTag) || other.paymentTag == paymentTag));
}


@override
int get hashCode => Object.hash(runtimeType,name,account,amount,status,logoUrl,logoBgColor,logoShape,flipperConfig,paymentTag);

@override
String toString() {
  return 'BillModel(name: $name, account: $account, amount: $amount, status: $status, logoUrl: $logoUrl, logoBgColor: $logoBgColor, logoShape: $logoShape, flipperConfig: $flipperConfig, paymentTag: $paymentTag)';
}


}

/// @nodoc
abstract mixin class $BillModelCopyWith<$Res>  {
  factory $BillModelCopyWith(BillModel value, $Res Function(BillModel) _then) = _$BillModelCopyWithImpl;
@useResult
$Res call({
 String name, String account, String amount, String status, String? logoUrl, String? logoBgColor, String? logoShape, FlipperConfigModel? flipperConfig, String? paymentTag
});


$FlipperConfigModelCopyWith<$Res>? get flipperConfig;

}
/// @nodoc
class _$BillModelCopyWithImpl<$Res>
    implements $BillModelCopyWith<$Res> {
  _$BillModelCopyWithImpl(this._self, this._then);

  final BillModel _self;
  final $Res Function(BillModel) _then;

/// Create a copy of BillModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? account = null,Object? amount = null,Object? status = null,Object? logoUrl = freezed,Object? logoBgColor = freezed,Object? logoShape = freezed,Object? flipperConfig = freezed,Object? paymentTag = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,logoBgColor: freezed == logoBgColor ? _self.logoBgColor : logoBgColor // ignore: cast_nullable_to_non_nullable
as String?,logoShape: freezed == logoShape ? _self.logoShape : logoShape // ignore: cast_nullable_to_non_nullable
as String?,flipperConfig: freezed == flipperConfig ? _self.flipperConfig : flipperConfig // ignore: cast_nullable_to_non_nullable
as FlipperConfigModel?,paymentTag: freezed == paymentTag ? _self.paymentTag : paymentTag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of BillModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlipperConfigModelCopyWith<$Res>? get flipperConfig {
    if (_self.flipperConfig == null) {
    return null;
  }

  return $FlipperConfigModelCopyWith<$Res>(_self.flipperConfig!, (value) {
    return _then(_self.copyWith(flipperConfig: value));
  });
}
}


/// Adds pattern-matching-related methods to [BillModel].
extension BillModelPatterns on BillModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BillModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BillModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BillModel value)  $default,){
final _that = this;
switch (_that) {
case _BillModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BillModel value)?  $default,){
final _that = this;
switch (_that) {
case _BillModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String account,  String amount,  String status,  String? logoUrl,  String? logoBgColor,  String? logoShape,  FlipperConfigModel? flipperConfig,  String? paymentTag)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BillModel() when $default != null:
return $default(_that.name,_that.account,_that.amount,_that.status,_that.logoUrl,_that.logoBgColor,_that.logoShape,_that.flipperConfig,_that.paymentTag);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String account,  String amount,  String status,  String? logoUrl,  String? logoBgColor,  String? logoShape,  FlipperConfigModel? flipperConfig,  String? paymentTag)  $default,) {final _that = this;
switch (_that) {
case _BillModel():
return $default(_that.name,_that.account,_that.amount,_that.status,_that.logoUrl,_that.logoBgColor,_that.logoShape,_that.flipperConfig,_that.paymentTag);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String account,  String amount,  String status,  String? logoUrl,  String? logoBgColor,  String? logoShape,  FlipperConfigModel? flipperConfig,  String? paymentTag)?  $default,) {final _that = this;
switch (_that) {
case _BillModel() when $default != null:
return $default(_that.name,_that.account,_that.amount,_that.status,_that.logoUrl,_that.logoBgColor,_that.logoShape,_that.flipperConfig,_that.paymentTag);case _:
  return null;

}
}

}

/// @nodoc


class _BillModel extends BillModel {
  const _BillModel({required this.name, required this.account, required this.amount, required this.status, this.logoUrl, this.logoBgColor, this.logoShape, this.flipperConfig, this.paymentTag}): super._();
  

@override final  String name;
@override final  String account;
@override final  String amount;
@override final  String status;
@override final  String? logoUrl;
@override final  String? logoBgColor;
@override final  String? logoShape;
@override final  FlipperConfigModel? flipperConfig;
@override final  String? paymentTag;

/// Create a copy of BillModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BillModelCopyWith<_BillModel> get copyWith => __$BillModelCopyWithImpl<_BillModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BillModel&&(identical(other.name, name) || other.name == name)&&(identical(other.account, account) || other.account == account)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.status, status) || other.status == status)&&(identical(other.logoUrl, logoUrl) || other.logoUrl == logoUrl)&&(identical(other.logoBgColor, logoBgColor) || other.logoBgColor == logoBgColor)&&(identical(other.logoShape, logoShape) || other.logoShape == logoShape)&&(identical(other.flipperConfig, flipperConfig) || other.flipperConfig == flipperConfig)&&(identical(other.paymentTag, paymentTag) || other.paymentTag == paymentTag));
}


@override
int get hashCode => Object.hash(runtimeType,name,account,amount,status,logoUrl,logoBgColor,logoShape,flipperConfig,paymentTag);

@override
String toString() {
  return 'BillModel(name: $name, account: $account, amount: $amount, status: $status, logoUrl: $logoUrl, logoBgColor: $logoBgColor, logoShape: $logoShape, flipperConfig: $flipperConfig, paymentTag: $paymentTag)';
}


}

/// @nodoc
abstract mixin class _$BillModelCopyWith<$Res> implements $BillModelCopyWith<$Res> {
  factory _$BillModelCopyWith(_BillModel value, $Res Function(_BillModel) _then) = __$BillModelCopyWithImpl;
@override @useResult
$Res call({
 String name, String account, String amount, String status, String? logoUrl, String? logoBgColor, String? logoShape, FlipperConfigModel? flipperConfig, String? paymentTag
});


@override $FlipperConfigModelCopyWith<$Res>? get flipperConfig;

}
/// @nodoc
class __$BillModelCopyWithImpl<$Res>
    implements _$BillModelCopyWith<$Res> {
  __$BillModelCopyWithImpl(this._self, this._then);

  final _BillModel _self;
  final $Res Function(_BillModel) _then;

/// Create a copy of BillModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? account = null,Object? amount = null,Object? status = null,Object? logoUrl = freezed,Object? logoBgColor = freezed,Object? logoShape = freezed,Object? flipperConfig = freezed,Object? paymentTag = freezed,}) {
  return _then(_BillModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,account: null == account ? _self.account : account // ignore: cast_nullable_to_non_nullable
as String,amount: null == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,logoUrl: freezed == logoUrl ? _self.logoUrl : logoUrl // ignore: cast_nullable_to_non_nullable
as String?,logoBgColor: freezed == logoBgColor ? _self.logoBgColor : logoBgColor // ignore: cast_nullable_to_non_nullable
as String?,logoShape: freezed == logoShape ? _self.logoShape : logoShape // ignore: cast_nullable_to_non_nullable
as String?,flipperConfig: freezed == flipperConfig ? _self.flipperConfig : flipperConfig // ignore: cast_nullable_to_non_nullable
as FlipperConfigModel?,paymentTag: freezed == paymentTag ? _self.paymentTag : paymentTag // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of BillModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FlipperConfigModelCopyWith<$Res>? get flipperConfig {
    if (_self.flipperConfig == null) {
    return null;
  }

  return $FlipperConfigModelCopyWith<$Res>(_self.flipperConfig!, (value) {
    return _then(_self.copyWith(flipperConfig: value));
  });
}
}

/// @nodoc
mixin _$FlipperConfigModel {

 List<String> get texts; Duration get displayDuration; int get flipCount;
/// Create a copy of FlipperConfigModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FlipperConfigModelCopyWith<FlipperConfigModel> get copyWith => _$FlipperConfigModelCopyWithImpl<FlipperConfigModel>(this as FlipperConfigModel, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FlipperConfigModel&&const DeepCollectionEquality().equals(other.texts, texts)&&(identical(other.displayDuration, displayDuration) || other.displayDuration == displayDuration)&&(identical(other.flipCount, flipCount) || other.flipCount == flipCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(texts),displayDuration,flipCount);

@override
String toString() {
  return 'FlipperConfigModel(texts: $texts, displayDuration: $displayDuration, flipCount: $flipCount)';
}


}

/// @nodoc
abstract mixin class $FlipperConfigModelCopyWith<$Res>  {
  factory $FlipperConfigModelCopyWith(FlipperConfigModel value, $Res Function(FlipperConfigModel) _then) = _$FlipperConfigModelCopyWithImpl;
@useResult
$Res call({
 List<String> texts, Duration displayDuration, int flipCount
});




}
/// @nodoc
class _$FlipperConfigModelCopyWithImpl<$Res>
    implements $FlipperConfigModelCopyWith<$Res> {
  _$FlipperConfigModelCopyWithImpl(this._self, this._then);

  final FlipperConfigModel _self;
  final $Res Function(FlipperConfigModel) _then;

/// Create a copy of FlipperConfigModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? texts = null,Object? displayDuration = null,Object? flipCount = null,}) {
  return _then(_self.copyWith(
texts: null == texts ? _self.texts : texts // ignore: cast_nullable_to_non_nullable
as List<String>,displayDuration: null == displayDuration ? _self.displayDuration : displayDuration // ignore: cast_nullable_to_non_nullable
as Duration,flipCount: null == flipCount ? _self.flipCount : flipCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [FlipperConfigModel].
extension FlipperConfigModelPatterns on FlipperConfigModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FlipperConfigModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FlipperConfigModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FlipperConfigModel value)  $default,){
final _that = this;
switch (_that) {
case _FlipperConfigModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FlipperConfigModel value)?  $default,){
final _that = this;
switch (_that) {
case _FlipperConfigModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<String> texts,  Duration displayDuration,  int flipCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FlipperConfigModel() when $default != null:
return $default(_that.texts,_that.displayDuration,_that.flipCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<String> texts,  Duration displayDuration,  int flipCount)  $default,) {final _that = this;
switch (_that) {
case _FlipperConfigModel():
return $default(_that.texts,_that.displayDuration,_that.flipCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<String> texts,  Duration displayDuration,  int flipCount)?  $default,) {final _that = this;
switch (_that) {
case _FlipperConfigModel() when $default != null:
return $default(_that.texts,_that.displayDuration,_that.flipCount);case _:
  return null;

}
}

}

/// @nodoc


class _FlipperConfigModel extends FlipperConfigModel {
  const _FlipperConfigModel({required final  List<String> texts, required this.displayDuration, required this.flipCount}): _texts = texts,super._();
  

 final  List<String> _texts;
@override List<String> get texts {
  if (_texts is EqualUnmodifiableListView) return _texts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_texts);
}

@override final  Duration displayDuration;
@override final  int flipCount;

/// Create a copy of FlipperConfigModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FlipperConfigModelCopyWith<_FlipperConfigModel> get copyWith => __$FlipperConfigModelCopyWithImpl<_FlipperConfigModel>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FlipperConfigModel&&const DeepCollectionEquality().equals(other._texts, _texts)&&(identical(other.displayDuration, displayDuration) || other.displayDuration == displayDuration)&&(identical(other.flipCount, flipCount) || other.flipCount == flipCount));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_texts),displayDuration,flipCount);

@override
String toString() {
  return 'FlipperConfigModel(texts: $texts, displayDuration: $displayDuration, flipCount: $flipCount)';
}


}

/// @nodoc
abstract mixin class _$FlipperConfigModelCopyWith<$Res> implements $FlipperConfigModelCopyWith<$Res> {
  factory _$FlipperConfigModelCopyWith(_FlipperConfigModel value, $Res Function(_FlipperConfigModel) _then) = __$FlipperConfigModelCopyWithImpl;
@override @useResult
$Res call({
 List<String> texts, Duration displayDuration, int flipCount
});




}
/// @nodoc
class __$FlipperConfigModelCopyWithImpl<$Res>
    implements _$FlipperConfigModelCopyWith<$Res> {
  __$FlipperConfigModelCopyWithImpl(this._self, this._then);

  final _FlipperConfigModel _self;
  final $Res Function(_FlipperConfigModel) _then;

/// Create a copy of FlipperConfigModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? texts = null,Object? displayDuration = null,Object? flipCount = null,}) {
  return _then(_FlipperConfigModel(
texts: null == texts ? _self._texts : texts // ignore: cast_nullable_to_non_nullable
as List<String>,displayDuration: null == displayDuration ? _self.displayDuration : displayDuration // ignore: cast_nullable_to_non_nullable
as Duration,flipCount: null == flipCount ? _self.flipCount : flipCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
