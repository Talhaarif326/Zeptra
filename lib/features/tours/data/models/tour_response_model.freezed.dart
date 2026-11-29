// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tour_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TourResponseModel {

 List<TourModel> get data; String get status; int get statusCode; String get message;
/// Create a copy of TourResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TourResponseModelCopyWith<TourResponseModel> get copyWith => _$TourResponseModelCopyWithImpl<TourResponseModel>(this as TourResponseModel, _$identity);

  /// Serializes this TourResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TourResponseModel&&const DeepCollectionEquality().equals(other.data, data)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(data),status,statusCode,message);

@override
String toString() {
  return 'TourResponseModel(data: $data, status: $status, statusCode: $statusCode, message: $message)';
}


}

/// @nodoc
abstract mixin class $TourResponseModelCopyWith<$Res>  {
  factory $TourResponseModelCopyWith(TourResponseModel value, $Res Function(TourResponseModel) _then) = _$TourResponseModelCopyWithImpl;
@useResult
$Res call({
 List<TourModel> data, String status, int statusCode, String message
});




}
/// @nodoc
class _$TourResponseModelCopyWithImpl<$Res>
    implements $TourResponseModelCopyWith<$Res> {
  _$TourResponseModelCopyWithImpl(this._self, this._then);

  final TourResponseModel _self;
  final $Res Function(TourResponseModel) _then;

/// Create a copy of TourResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? data = null,Object? status = null,Object? statusCode = null,Object? message = null,}) {
  return _then(_self.copyWith(
data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as List<TourModel>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TourResponseModel].
extension TourResponseModelPatterns on TourResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TourResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TourResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TourResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _TourResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TourResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _TourResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TourModel> data,  String status,  int statusCode,  String message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TourResponseModel() when $default != null:
return $default(_that.data,_that.status,_that.statusCode,_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TourModel> data,  String status,  int statusCode,  String message)  $default,) {final _that = this;
switch (_that) {
case _TourResponseModel():
return $default(_that.data,_that.status,_that.statusCode,_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TourModel> data,  String status,  int statusCode,  String message)?  $default,) {final _that = this;
switch (_that) {
case _TourResponseModel() when $default != null:
return $default(_that.data,_that.status,_that.statusCode,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TourResponseModel implements TourResponseModel {
  const _TourResponseModel({required final  List<TourModel> data, required this.status, required this.statusCode, required this.message}): _data = data;
  factory _TourResponseModel.fromJson(Map<String, dynamic> json) => _$TourResponseModelFromJson(json);

 final  List<TourModel> _data;
@override List<TourModel> get data {
  if (_data is EqualUnmodifiableListView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_data);
}

@override final  String status;
@override final  int statusCode;
@override final  String message;

/// Create a copy of TourResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TourResponseModelCopyWith<_TourResponseModel> get copyWith => __$TourResponseModelCopyWithImpl<_TourResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TourResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TourResponseModel&&const DeepCollectionEquality().equals(other._data, _data)&&(identical(other.status, status) || other.status == status)&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_data),status,statusCode,message);

@override
String toString() {
  return 'TourResponseModel(data: $data, status: $status, statusCode: $statusCode, message: $message)';
}


}

/// @nodoc
abstract mixin class _$TourResponseModelCopyWith<$Res> implements $TourResponseModelCopyWith<$Res> {
  factory _$TourResponseModelCopyWith(_TourResponseModel value, $Res Function(_TourResponseModel) _then) = __$TourResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<TourModel> data, String status, int statusCode, String message
});




}
/// @nodoc
class __$TourResponseModelCopyWithImpl<$Res>
    implements _$TourResponseModelCopyWith<$Res> {
  __$TourResponseModelCopyWithImpl(this._self, this._then);

  final _TourResponseModel _self;
  final $Res Function(_TourResponseModel) _then;

/// Create a copy of TourResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? data = null,Object? status = null,Object? statusCode = null,Object? message = null,}) {
  return _then(_TourResponseModel(
data: null == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as List<TourModel>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
