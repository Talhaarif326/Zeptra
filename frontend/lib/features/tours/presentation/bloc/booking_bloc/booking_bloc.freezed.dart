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
mixin _$BookingEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BookingEvent()';
}


}

/// @nodoc
class $BookingEventCopyWith<$Res>  {
$BookingEventCopyWith(BookingEvent _, $Res Function(BookingEvent) __);
}


/// Adds pattern-matching-related methods to [BookingEvent].
extension BookingEventPatterns on BookingEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CreatePaymentIntent value)?  createPaymentIntent,TResult Function( _ConfirmBooking value)?  confirmBooking,TResult Function( _GetMyBookings value)?  getMyBookings,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatePaymentIntent() when createPaymentIntent != null:
return createPaymentIntent(_that);case _ConfirmBooking() when confirmBooking != null:
return confirmBooking(_that);case _GetMyBookings() when getMyBookings != null:
return getMyBookings(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CreatePaymentIntent value)  createPaymentIntent,required TResult Function( _ConfirmBooking value)  confirmBooking,required TResult Function( _GetMyBookings value)  getMyBookings,}){
final _that = this;
switch (_that) {
case _CreatePaymentIntent():
return createPaymentIntent(_that);case _ConfirmBooking():
return confirmBooking(_that);case _GetMyBookings():
return getMyBookings(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CreatePaymentIntent value)?  createPaymentIntent,TResult? Function( _ConfirmBooking value)?  confirmBooking,TResult? Function( _GetMyBookings value)?  getMyBookings,}){
final _that = this;
switch (_that) {
case _CreatePaymentIntent() when createPaymentIntent != null:
return createPaymentIntent(_that);case _ConfirmBooking() when confirmBooking != null:
return confirmBooking(_that);case _GetMyBookings() when getMyBookings != null:
return getMyBookings(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String tourId)?  createPaymentIntent,TResult Function( String paymentIntentId)?  confirmBooking,TResult Function()?  getMyBookings,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatePaymentIntent() when createPaymentIntent != null:
return createPaymentIntent(_that.tourId);case _ConfirmBooking() when confirmBooking != null:
return confirmBooking(_that.paymentIntentId);case _GetMyBookings() when getMyBookings != null:
return getMyBookings();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String tourId)  createPaymentIntent,required TResult Function( String paymentIntentId)  confirmBooking,required TResult Function()  getMyBookings,}) {final _that = this;
switch (_that) {
case _CreatePaymentIntent():
return createPaymentIntent(_that.tourId);case _ConfirmBooking():
return confirmBooking(_that.paymentIntentId);case _GetMyBookings():
return getMyBookings();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String tourId)?  createPaymentIntent,TResult? Function( String paymentIntentId)?  confirmBooking,TResult? Function()?  getMyBookings,}) {final _that = this;
switch (_that) {
case _CreatePaymentIntent() when createPaymentIntent != null:
return createPaymentIntent(_that.tourId);case _ConfirmBooking() when confirmBooking != null:
return confirmBooking(_that.paymentIntentId);case _GetMyBookings() when getMyBookings != null:
return getMyBookings();case _:
  return null;

}
}

}

/// @nodoc


class _CreatePaymentIntent implements BookingEvent {
  const _CreatePaymentIntent({required this.tourId});
  

 final  String tourId;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePaymentIntentCopyWith<_CreatePaymentIntent> get copyWith => __$CreatePaymentIntentCopyWithImpl<_CreatePaymentIntent>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePaymentIntent&&(identical(other.tourId, tourId) || other.tourId == tourId));
}


@override
int get hashCode => Object.hash(runtimeType,tourId);

@override
String toString() {
  return 'BookingEvent.createPaymentIntent(tourId: $tourId)';
}


}

/// @nodoc
abstract mixin class _$CreatePaymentIntentCopyWith<$Res> implements $BookingEventCopyWith<$Res> {
  factory _$CreatePaymentIntentCopyWith(_CreatePaymentIntent value, $Res Function(_CreatePaymentIntent) _then) = __$CreatePaymentIntentCopyWithImpl;
@useResult
$Res call({
 String tourId
});




}
/// @nodoc
class __$CreatePaymentIntentCopyWithImpl<$Res>
    implements _$CreatePaymentIntentCopyWith<$Res> {
  __$CreatePaymentIntentCopyWithImpl(this._self, this._then);

  final _CreatePaymentIntent _self;
  final $Res Function(_CreatePaymentIntent) _then;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? tourId = null,}) {
  return _then(_CreatePaymentIntent(
tourId: null == tourId ? _self.tourId : tourId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _ConfirmBooking implements BookingEvent {
  const _ConfirmBooking({required this.paymentIntentId});
  

 final  String paymentIntentId;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConfirmBookingCopyWith<_ConfirmBooking> get copyWith => __$ConfirmBookingCopyWithImpl<_ConfirmBooking>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConfirmBooking&&(identical(other.paymentIntentId, paymentIntentId) || other.paymentIntentId == paymentIntentId));
}


@override
int get hashCode => Object.hash(runtimeType,paymentIntentId);

@override
String toString() {
  return 'BookingEvent.confirmBooking(paymentIntentId: $paymentIntentId)';
}


}

/// @nodoc
abstract mixin class _$ConfirmBookingCopyWith<$Res> implements $BookingEventCopyWith<$Res> {
  factory _$ConfirmBookingCopyWith(_ConfirmBooking value, $Res Function(_ConfirmBooking) _then) = __$ConfirmBookingCopyWithImpl;
@useResult
$Res call({
 String paymentIntentId
});




}
/// @nodoc
class __$ConfirmBookingCopyWithImpl<$Res>
    implements _$ConfirmBookingCopyWith<$Res> {
  __$ConfirmBookingCopyWithImpl(this._self, this._then);

  final _ConfirmBooking _self;
  final $Res Function(_ConfirmBooking) _then;

/// Create a copy of BookingEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? paymentIntentId = null,}) {
  return _then(_ConfirmBooking(
paymentIntentId: null == paymentIntentId ? _self.paymentIntentId : paymentIntentId // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _GetMyBookings implements BookingEvent {
  const _GetMyBookings();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetMyBookings);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'BookingEvent.getMyBookings()';
}


}




/// @nodoc
mixin _$BookingState {

 ApiStatus get status; String get tourId; String get message; String get paymentIntentId; String get clientSecret; List<BookingEntity> get bookings;
/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingStateCopyWith<BookingState> get copyWith => _$BookingStateCopyWithImpl<BookingState>(this as BookingState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingState&&(identical(other.status, status) || other.status == status)&&(identical(other.tourId, tourId) || other.tourId == tourId)&&(identical(other.message, message) || other.message == message)&&(identical(other.paymentIntentId, paymentIntentId) || other.paymentIntentId == paymentIntentId)&&(identical(other.clientSecret, clientSecret) || other.clientSecret == clientSecret)&&const DeepCollectionEquality().equals(other.bookings, bookings));
}


@override
int get hashCode => Object.hash(runtimeType,status,tourId,message,paymentIntentId,clientSecret,const DeepCollectionEquality().hash(bookings));

@override
String toString() {
  return 'BookingState(status: $status, tourId: $tourId, message: $message, paymentIntentId: $paymentIntentId, clientSecret: $clientSecret, bookings: $bookings)';
}


}

/// @nodoc
abstract mixin class $BookingStateCopyWith<$Res>  {
  factory $BookingStateCopyWith(BookingState value, $Res Function(BookingState) _then) = _$BookingStateCopyWithImpl;
@useResult
$Res call({
 ApiStatus status, String tourId, String message, String paymentIntentId, String clientSecret, List<BookingEntity> bookings
});




}
/// @nodoc
class _$BookingStateCopyWithImpl<$Res>
    implements $BookingStateCopyWith<$Res> {
  _$BookingStateCopyWithImpl(this._self, this._then);

  final BookingState _self;
  final $Res Function(BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? tourId = null,Object? message = null,Object? paymentIntentId = null,Object? clientSecret = null,Object? bookings = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,tourId: null == tourId ? _self.tourId : tourId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,paymentIntentId: null == paymentIntentId ? _self.paymentIntentId : paymentIntentId // ignore: cast_nullable_to_non_nullable
as String,clientSecret: null == clientSecret ? _self.clientSecret : clientSecret // ignore: cast_nullable_to_non_nullable
as String,bookings: null == bookings ? _self.bookings : bookings // ignore: cast_nullable_to_non_nullable
as List<BookingEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [BookingState].
extension BookingStatePatterns on BookingState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingState value)  $default,){
final _that = this;
switch (_that) {
case _BookingState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingState value)?  $default,){
final _that = this;
switch (_that) {
case _BookingState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiStatus status,  String tourId,  String message,  String paymentIntentId,  String clientSecret,  List<BookingEntity> bookings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.status,_that.tourId,_that.message,_that.paymentIntentId,_that.clientSecret,_that.bookings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiStatus status,  String tourId,  String message,  String paymentIntentId,  String clientSecret,  List<BookingEntity> bookings)  $default,) {final _that = this;
switch (_that) {
case _BookingState():
return $default(_that.status,_that.tourId,_that.message,_that.paymentIntentId,_that.clientSecret,_that.bookings);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiStatus status,  String tourId,  String message,  String paymentIntentId,  String clientSecret,  List<BookingEntity> bookings)?  $default,) {final _that = this;
switch (_that) {
case _BookingState() when $default != null:
return $default(_that.status,_that.tourId,_that.message,_that.paymentIntentId,_that.clientSecret,_that.bookings);case _:
  return null;

}
}

}

/// @nodoc


class _BookingState implements BookingState {
  const _BookingState({this.status = ApiStatus.initial, this.tourId = '', this.message = '', this.paymentIntentId = '', this.clientSecret = '', final  List<BookingEntity> bookings = const []}): _bookings = bookings;
  

@override@JsonKey() final  ApiStatus status;
@override@JsonKey() final  String tourId;
@override@JsonKey() final  String message;
@override@JsonKey() final  String paymentIntentId;
@override@JsonKey() final  String clientSecret;
 final  List<BookingEntity> _bookings;
@override@JsonKey() List<BookingEntity> get bookings {
  if (_bookings is EqualUnmodifiableListView) return _bookings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_bookings);
}


/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingStateCopyWith<_BookingState> get copyWith => __$BookingStateCopyWithImpl<_BookingState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingState&&(identical(other.status, status) || other.status == status)&&(identical(other.tourId, tourId) || other.tourId == tourId)&&(identical(other.message, message) || other.message == message)&&(identical(other.paymentIntentId, paymentIntentId) || other.paymentIntentId == paymentIntentId)&&(identical(other.clientSecret, clientSecret) || other.clientSecret == clientSecret)&&const DeepCollectionEquality().equals(other._bookings, _bookings));
}


@override
int get hashCode => Object.hash(runtimeType,status,tourId,message,paymentIntentId,clientSecret,const DeepCollectionEquality().hash(_bookings));

@override
String toString() {
  return 'BookingState(status: $status, tourId: $tourId, message: $message, paymentIntentId: $paymentIntentId, clientSecret: $clientSecret, bookings: $bookings)';
}


}

/// @nodoc
abstract mixin class _$BookingStateCopyWith<$Res> implements $BookingStateCopyWith<$Res> {
  factory _$BookingStateCopyWith(_BookingState value, $Res Function(_BookingState) _then) = __$BookingStateCopyWithImpl;
@override @useResult
$Res call({
 ApiStatus status, String tourId, String message, String paymentIntentId, String clientSecret, List<BookingEntity> bookings
});




}
/// @nodoc
class __$BookingStateCopyWithImpl<$Res>
    implements _$BookingStateCopyWith<$Res> {
  __$BookingStateCopyWithImpl(this._self, this._then);

  final _BookingState _self;
  final $Res Function(_BookingState) _then;

/// Create a copy of BookingState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? tourId = null,Object? message = null,Object? paymentIntentId = null,Object? clientSecret = null,Object? bookings = null,}) {
  return _then(_BookingState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,tourId: null == tourId ? _self.tourId : tourId // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,paymentIntentId: null == paymentIntentId ? _self.paymentIntentId : paymentIntentId // ignore: cast_nullable_to_non_nullable
as String,clientSecret: null == clientSecret ? _self.clientSecret : clientSecret // ignore: cast_nullable_to_non_nullable
as String,bookings: null == bookings ? _self._bookings : bookings // ignore: cast_nullable_to_non_nullable
as List<BookingEntity>,
  ));
}


}

// dart format on
