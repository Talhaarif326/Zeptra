// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_confirmation_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingConfirmationModel {

 String get userId; String get tourId; DateTime get createdAt;
/// Create a copy of BookingConfirmationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingConfirmationModelCopyWith<BookingConfirmationModel> get copyWith => _$BookingConfirmationModelCopyWithImpl<BookingConfirmationModel>(this as BookingConfirmationModel, _$identity);

  /// Serializes this BookingConfirmationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingConfirmationModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.tourId, tourId) || other.tourId == tourId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,tourId,createdAt);

@override
String toString() {
  return 'BookingConfirmationModel(userId: $userId, tourId: $tourId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $BookingConfirmationModelCopyWith<$Res>  {
  factory $BookingConfirmationModelCopyWith(BookingConfirmationModel value, $Res Function(BookingConfirmationModel) _then) = _$BookingConfirmationModelCopyWithImpl;
@useResult
$Res call({
 String userId, String tourId, DateTime createdAt
});




}
/// @nodoc
class _$BookingConfirmationModelCopyWithImpl<$Res>
    implements $BookingConfirmationModelCopyWith<$Res> {
  _$BookingConfirmationModelCopyWithImpl(this._self, this._then);

  final BookingConfirmationModel _self;
  final $Res Function(BookingConfirmationModel) _then;

/// Create a copy of BookingConfirmationModel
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


/// Adds pattern-matching-related methods to [BookingConfirmationModel].
extension BookingConfirmationModelPatterns on BookingConfirmationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingConfirmationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingConfirmationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingConfirmationModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingConfirmationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingConfirmationModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingConfirmationModel() when $default != null:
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
case _BookingConfirmationModel() when $default != null:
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
case _BookingConfirmationModel():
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
case _BookingConfirmationModel() when $default != null:
return $default(_that.userId,_that.tourId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingConfirmationModel implements BookingConfirmationModel {
  const _BookingConfirmationModel({required this.userId, required this.tourId, required this.createdAt});
  factory _BookingConfirmationModel.fromJson(Map<String, dynamic> json) => _$BookingConfirmationModelFromJson(json);

@override final  String userId;
@override final  String tourId;
@override final  DateTime createdAt;

/// Create a copy of BookingConfirmationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingConfirmationModelCopyWith<_BookingConfirmationModel> get copyWith => __$BookingConfirmationModelCopyWithImpl<_BookingConfirmationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingConfirmationModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingConfirmationModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.tourId, tourId) || other.tourId == tourId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,userId,tourId,createdAt);

@override
String toString() {
  return 'BookingConfirmationModel(userId: $userId, tourId: $tourId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BookingConfirmationModelCopyWith<$Res> implements $BookingConfirmationModelCopyWith<$Res> {
  factory _$BookingConfirmationModelCopyWith(_BookingConfirmationModel value, $Res Function(_BookingConfirmationModel) _then) = __$BookingConfirmationModelCopyWithImpl;
@override @useResult
$Res call({
 String userId, String tourId, DateTime createdAt
});




}
/// @nodoc
class __$BookingConfirmationModelCopyWithImpl<$Res>
    implements _$BookingConfirmationModelCopyWith<$Res> {
  __$BookingConfirmationModelCopyWithImpl(this._self, this._then);

  final _BookingConfirmationModel _self;
  final $Res Function(_BookingConfirmationModel) _then;

/// Create a copy of BookingConfirmationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? tourId = null,Object? createdAt = null,}) {
  return _then(_BookingConfirmationModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,tourId: null == tourId ? _self.tourId : tourId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
