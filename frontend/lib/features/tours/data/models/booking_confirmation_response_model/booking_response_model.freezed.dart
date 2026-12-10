// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingResponseModel {

 String get userId; String get tourId; DateTime get createdAt;
/// Create a copy of BookingResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingResponseModelCopyWith<BookingResponseModel> get copyWith => _$BookingResponseModelCopyWithImpl<BookingResponseModel>(this as BookingResponseModel, _$identity);

  /// Serializes this BookingResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingResponseModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.tourId, tourId) || other.tourId == tourId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,tourId,createdAt);

@override
String toString() {
  return 'BookingResponseModel(userId: $userId, tourId: $tourId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $BookingResponseModelCopyWith<$Res>  {
  factory $BookingResponseModelCopyWith(BookingResponseModel value, $Res Function(BookingResponseModel) _then) = _$BookingResponseModelCopyWithImpl;
@useResult
$Res call({
 String userId, String tourId, DateTime createdAt
});




}
/// @nodoc
class _$BookingResponseModelCopyWithImpl<$Res>
    implements $BookingResponseModelCopyWith<$Res> {
  _$BookingResponseModelCopyWithImpl(this._self, this._then);

  final BookingResponseModel _self;
  final $Res Function(BookingResponseModel) _then;

/// Create a copy of BookingResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? tourId = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,tourId: null == tourId ? _self.tourId : tourId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingResponseModel].
extension BookingResponseModelPatterns on BookingResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingResponseModel():
return $default(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  String tourId,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingResponseModel() when $default != null:
return $default(_that.userId,_that.tourId,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  String tourId,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _BookingResponseModel():
return $default(_that.userId,_that.tourId,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  String tourId,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingResponseModel() when $default != null:
return $default(_that.userId,_that.tourId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingResponseModel implements BookingResponseModel {
  const _BookingResponseModel({required this.userId, required this.tourId, required this.createdAt});
  factory _BookingResponseModel.fromJson(Map<String, dynamic> json) => _$BookingResponseModelFromJson(json);

@override final  String userId;
@override final  String tourId;
@override final  DateTime createdAt;

/// Create a copy of BookingResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingResponseModelCopyWith<_BookingResponseModel> get copyWith => __$BookingResponseModelCopyWithImpl<_BookingResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingResponseModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.tourId, tourId) || other.tourId == tourId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,tourId,createdAt);

@override
String toString() {
  return 'BookingResponseModel(userId: $userId, tourId: $tourId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BookingResponseModelCopyWith<$Res> implements $BookingResponseModelCopyWith<$Res> {
  factory _$BookingResponseModelCopyWith(_BookingResponseModel value, $Res Function(_BookingResponseModel) _then) = __$BookingResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String userId, String tourId, DateTime createdAt
});




}
/// @nodoc
class __$BookingResponseModelCopyWithImpl<$Res>
    implements _$BookingResponseModelCopyWith<$Res> {
  __$BookingResponseModelCopyWithImpl(this._self, this._then);

  final _BookingResponseModel _self;
  final $Res Function(_BookingResponseModel) _then;

/// Create a copy of BookingResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? tourId = null,Object? createdAt = null,}) {
  return _then(_BookingResponseModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,tourId: null == tourId ? _self.tourId : tourId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
