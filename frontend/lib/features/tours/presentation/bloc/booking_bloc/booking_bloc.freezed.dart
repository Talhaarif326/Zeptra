// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BookingBlocEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingBlocEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BookingBlocEvent()';
}


}

/// @nodoc
class $BookingBlocEventCopyWith<$Res>  {
$BookingBlocEventCopyWith(BookingBlocEvent _, $Res Function(BookingBlocEvent) __);
}


/// Adds pattern-matching-related methods to [BookingBlocEvent].
extension BookingBlocEventPatterns on BookingBlocEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnSubmitBooking value)?  onSubmitBooking,TResult Function( _OnConfirmBooking value)?  onConfirmBooking,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnSubmitBooking() when onSubmitBooking != null:
return onSubmitBooking(_that);case _OnConfirmBooking() when onConfirmBooking != null:
return onConfirmBooking(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnSubmitBooking value)  onSubmitBooking,required TResult Function( _OnConfirmBooking value)  onConfirmBooking,}){
final _that = this;
switch (_that) {
case _OnSubmitBooking():
return onSubmitBooking(_that);case _OnConfirmBooking():
return onConfirmBooking(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnSubmitBooking value)?  onSubmitBooking,TResult? Function( _OnConfirmBooking value)?  onConfirmBooking,}){
final _that = this;
switch (_that) {
case _OnSubmitBooking() when onSubmitBooking != null:
return onSubmitBooking(_that);case _OnConfirmBooking() when onConfirmBooking != null:
return onConfirmBooking(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String tourId)?  onSubmitBooking,TResult Function( String paymentIntentId)?  onConfirmBooking,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnSubmitBooking() when onSubmitBooking != null:
return onSubmitBooking(_that.tourId);case _OnConfirmBooking() when onConfirmBooking != null:
return onConfirmBooking(_that.paymentIntentId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String tourId)  onSubmitBooking,required TResult Function( String paymentIntentId)  onConfirmBooking,}) {final _that = this;
switch (_that) {
case _OnSubmitBooking():
return onSubmitBooking(_that.tourId);case _OnConfirmBooking():
return onConfirmBooking(_that.paymentIntentId);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String tourId)?  onSubmitBooking,TResult? Function( String paymentIntentId)?  onConfirmBooking,}) {final _that = this;
switch (_that) {
case _OnSubmitBooking() when onSubmitBooking != null:
return onSubmitBooking(_that.tourId);case _OnConfirmBooking() when onConfirmBooking != null:
return onConfirmBooking(_that.paymentIntentId);case _:
  return null;

}
}

}

/// @nodoc


class _OnSubmitBooking implements BookingBlocEvent {
  const _OnSubmitBooking({required this.tourId});
  

 final  String tourId;

/// Create a copy of BookingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnSubmitBookingCopyWith<_OnSubmitBooking> get copyWith => __$OnSubmitBookingCopyWithImpl<_OnSubmitBooking>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnSubmitBooking&&(identical(other.tourId, tourId) || other.tourId == tourId));
}


@override
int get hashCode => Object.hash(runtimeType,tourId);

@override
String toString() {
  return 'BookingBlocEvent.onSubmitBooking(tourId: $tourId)';
}


}

/// @nodoc
abstract mixin class _$OnSubmitBookingCopyWith<$Res> implements $BookingBlocEventCopyWith<$Res> {
  factory _$OnSubmitBookingCopyWith(_OnSubmitBooking value, $Res Function(_OnSubmitBooking) _then) = __$OnSubmitBookingCopyWithImpl;
@useResult
$Res call({
 String tourId
});




}
/// @nodoc
class __$OnSubmitBookingCopyWithImpl<$Res>
    implements _$OnSubmitBookingCopyWith<$Res> {
  __$OnSubmitBookingCopyWithImpl(this._self, this._then);

  final _OnSubmitBooking _self;
  final $Res Function(_OnSubmitBooking) _then;

/// Create a copy of BookingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tourId = null,}) {
  return _then(_OnSubmitBooking(
tourId: null == tourId ? _self.tourId : tourId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnConfirmBooking implements BookingBlocEvent {
  const _OnConfirmBooking({required this.paymentIntentId});
  

 final  String paymentIntentId;

/// Create a copy of BookingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnConfirmBookingCopyWith<_OnConfirmBooking> get copyWith => __$OnConfirmBookingCopyWithImpl<_OnConfirmBooking>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnConfirmBooking&&(identical(other.paymentIntentId, paymentIntentId) || other.paymentIntentId == paymentIntentId));
}


@override
int get hashCode => Object.hash(runtimeType,paymentIntentId);

@override
String toString() {
  return 'BookingBlocEvent.onConfirmBooking(paymentIntentId: $paymentIntentId)';
}


}

/// @nodoc
abstract mixin class _$OnConfirmBookingCopyWith<$Res> implements $BookingBlocEventCopyWith<$Res> {
  factory _$OnConfirmBookingCopyWith(_OnConfirmBooking value, $Res Function(_OnConfirmBooking) _then) = __$OnConfirmBookingCopyWithImpl;
@useResult
$Res call({
 String paymentIntentId
});




}
/// @nodoc
class __$OnConfirmBookingCopyWithImpl<$Res>
    implements _$OnConfirmBookingCopyWith<$Res> {
  __$OnConfirmBookingCopyWithImpl(this._self, this._then);

  final _OnConfirmBooking _self;
  final $Res Function(_OnConfirmBooking) _then;

/// Create a copy of BookingBlocEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? paymentIntentId = null,}) {
  return _then(_OnConfirmBooking(
paymentIntentId: null == paymentIntentId ? _self.paymentIntentId : paymentIntentId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc
mixin _$BookingBlocState {

 ApiStatus get status; String get tourId; String get message; String get paymentIntentId; String get clientSecret;
/// Create a copy of BookingBlocState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingBlocStateCopyWith<BookingBlocState> get copyWith => _$BookingBlocStateCopyWithImpl<BookingBlocState>(this as BookingBlocState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.tourId, tourId) || other.tourId == tourId)&&(identical(other.message, message) || other.message == message)&&(identical(other.paymentIntentId, paymentIntentId) || other.paymentIntentId == paymentIntentId)&&(identical(other.clientSecret, clientSecret) || other.clientSecret == clientSecret));
}


@override
int get hashCode => Object.hash(runtimeType,status,tourId,message,paymentIntentId,clientSecret);

@override
String toString() {
  return 'BookingBlocState(status: $status, tourId: $tourId, message: $message, paymentIntentId: $paymentIntentId, clientSecret: $clientSecret)';
}


}

/// @nodoc
abstract mixin class $BookingBlocStateCopyWith<$Res>  {
  factory $BookingBlocStateCopyWith(BookingBlocState value, $Res Function(BookingBlocState) _then) = _$BookingBlocStateCopyWithImpl;
@useResult
$Res call({
 ApiStatus status, String tourId, String message, String paymentIntentId, String clientSecret
});




}
/// @nodoc
class _$BookingBlocStateCopyWithImpl<$Res>
    implements $BookingBlocStateCopyWith<$Res> {
  _$BookingBlocStateCopyWithImpl(this._self, this._then);

  final BookingBlocState _self;
  final $Res Function(BookingBlocState) _then;

/// Create a copy of BookingBlocState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? tourId = null,Object? message = null,Object? paymentIntentId = null,Object? clientSecret = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,tourId: null == tourId ? _self.tourId : tourId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,paymentIntentId: null == paymentIntentId ? _self.paymentIntentId : paymentIntentId // ignore: cast_nullable_to_non_nullable
as String,clientSecret: null == clientSecret ? _self.clientSecret : clientSecret // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingBlocState].
extension BookingBlocStatePatterns on BookingBlocState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingBlocState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingBlocState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingBlocState value)  $default,){
final _that = this;
switch (_that) {
case _BookingBlocState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingBlocState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingBlocState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiStatus status,  String tourId,  String message,  String paymentIntentId,  String clientSecret)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingBlocState() when $default != null:
return $default(_that.status,_that.tourId,_that.message,_that.paymentIntentId,_that.clientSecret);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiStatus status,  String tourId,  String message,  String paymentIntentId,  String clientSecret)  $default,) {final _that = this;
switch (_that) {
case _BookingBlocState():
return $default(_that.status,_that.tourId,_that.message,_that.paymentIntentId,_that.clientSecret);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiStatus status,  String tourId,  String message,  String paymentIntentId,  String clientSecret)?  $default,) {final _that = this;
switch (_that) {
case _BookingBlocState() when $default != null:
return $default(_that.status,_that.tourId,_that.message,_that.paymentIntentId,_that.clientSecret);case _:
  return null;

}
}

}

/// @nodoc


class _BookingBlocState implements BookingBlocState {
  const _BookingBlocState({this.status = ApiStatus.initial, this.tourId = '', this.message = '', this.paymentIntentId = '', this.clientSecret = ''});
  

@override@JsonKey() final  ApiStatus status;
@override@JsonKey() final  String tourId;
@override@JsonKey() final  String message;
@override@JsonKey() final  String paymentIntentId;
@override@JsonKey() final  String clientSecret;

/// Create a copy of BookingBlocState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingBlocStateCopyWith<_BookingBlocState> get copyWith => __$BookingBlocStateCopyWithImpl<_BookingBlocState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingBlocState&&(identical(other.status, status) || other.status == status)&&(identical(other.tourId, tourId) || other.tourId == tourId)&&(identical(other.message, message) || other.message == message)&&(identical(other.paymentIntentId, paymentIntentId) || other.paymentIntentId == paymentIntentId)&&(identical(other.clientSecret, clientSecret) || other.clientSecret == clientSecret));
}


@override
int get hashCode => Object.hash(runtimeType,status,tourId,message,paymentIntentId,clientSecret);

@override
String toString() {
  return 'BookingBlocState(status: $status, tourId: $tourId, message: $message, paymentIntentId: $paymentIntentId, clientSecret: $clientSecret)';
}


}

/// @nodoc
abstract mixin class _$BookingBlocStateCopyWith<$Res> implements $BookingBlocStateCopyWith<$Res> {
  factory _$BookingBlocStateCopyWith(_BookingBlocState value, $Res Function(_BookingBlocState) _then) = __$BookingBlocStateCopyWithImpl;
@override @useResult
$Res call({
 ApiStatus status, String tourId, String message, String paymentIntentId, String clientSecret
});




}
/// @nodoc
class __$BookingBlocStateCopyWithImpl<$Res>
    implements _$BookingBlocStateCopyWith<$Res> {
  __$BookingBlocStateCopyWithImpl(this._self, this._then);

  final _BookingBlocState _self;
  final $Res Function(_BookingBlocState) _then;

/// Create a copy of BookingBlocState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? tourId = null,Object? message = null,Object? paymentIntentId = null,Object? clientSecret = null,}) {
  return _then(_BookingBlocState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,tourId: null == tourId ? _self.tourId : tourId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,paymentIntentId: null == paymentIntentId ? _self.paymentIntentId : paymentIntentId // ignore: cast_nullable_to_non_nullable
as String,clientSecret: null == clientSecret ? _self.clientSecret : clientSecret // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
