// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reset_password_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ResetPasswordEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetPasswordEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ResetPasswordEvent()';
}


}

/// @nodoc
class $ResetPasswordEventCopyWith<$Res>  {
$ResetPasswordEventCopyWith(ResetPasswordEvent _, $Res Function(ResetPasswordEvent) __);
}


/// Adds pattern-matching-related methods to [ResetPasswordEvent].
extension ResetPasswordEventPatterns on ResetPasswordEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _OnPasswordChanged value)?  onPasswordChanged,TResult Function( _OnConfirmPasswordChanged value)?  onConfirmPasswordChanged,TResult Function( _OnOtpChanged value)?  onOtpChanged,TResult Function( _OnSubmit value)?  onSubmit,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OnPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that);case _OnConfirmPasswordChanged() when onConfirmPasswordChanged != null:
return onConfirmPasswordChanged(_that);case _OnOtpChanged() when onOtpChanged != null:
return onOtpChanged(_that);case _OnSubmit() when onSubmit != null:
return onSubmit(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _OnPasswordChanged value)  onPasswordChanged,required TResult Function( _OnConfirmPasswordChanged value)  onConfirmPasswordChanged,required TResult Function( _OnOtpChanged value)  onOtpChanged,required TResult Function( _OnSubmit value)  onSubmit,}){
final _that = this;
switch (_that) {
case _OnPasswordChanged():
return onPasswordChanged(_that);case _OnConfirmPasswordChanged():
return onConfirmPasswordChanged(_that);case _OnOtpChanged():
return onOtpChanged(_that);case _OnSubmit():
return onSubmit(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _OnPasswordChanged value)?  onPasswordChanged,TResult? Function( _OnConfirmPasswordChanged value)?  onConfirmPasswordChanged,TResult? Function( _OnOtpChanged value)?  onOtpChanged,TResult? Function( _OnSubmit value)?  onSubmit,}){
final _that = this;
switch (_that) {
case _OnPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that);case _OnConfirmPasswordChanged() when onConfirmPasswordChanged != null:
return onConfirmPasswordChanged(_that);case _OnOtpChanged() when onOtpChanged != null:
return onOtpChanged(_that);case _OnSubmit() when onSubmit != null:
return onSubmit(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String password)?  onPasswordChanged,TResult Function( String confirmPassword)?  onConfirmPasswordChanged,TResult Function( int otp)?  onOtpChanged,TResult Function()?  onSubmit,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OnPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that.password);case _OnConfirmPasswordChanged() when onConfirmPasswordChanged != null:
return onConfirmPasswordChanged(_that.confirmPassword);case _OnOtpChanged() when onOtpChanged != null:
return onOtpChanged(_that.otp);case _OnSubmit() when onSubmit != null:
return onSubmit();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String password)  onPasswordChanged,required TResult Function( String confirmPassword)  onConfirmPasswordChanged,required TResult Function( int otp)  onOtpChanged,required TResult Function()  onSubmit,}) {final _that = this;
switch (_that) {
case _OnPasswordChanged():
return onPasswordChanged(_that.password);case _OnConfirmPasswordChanged():
return onConfirmPasswordChanged(_that.confirmPassword);case _OnOtpChanged():
return onOtpChanged(_that.otp);case _OnSubmit():
return onSubmit();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String password)?  onPasswordChanged,TResult? Function( String confirmPassword)?  onConfirmPasswordChanged,TResult? Function( int otp)?  onOtpChanged,TResult? Function()?  onSubmit,}) {final _that = this;
switch (_that) {
case _OnPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that.password);case _OnConfirmPasswordChanged() when onConfirmPasswordChanged != null:
return onConfirmPasswordChanged(_that.confirmPassword);case _OnOtpChanged() when onOtpChanged != null:
return onOtpChanged(_that.otp);case _OnSubmit() when onSubmit != null:
return onSubmit();case _:
  return null;

}
}

}

/// @nodoc


class _OnPasswordChanged implements ResetPasswordEvent {
  const _OnPasswordChanged(this.password);
  

 final  String password;

/// Create a copy of ResetPasswordEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnPasswordChangedCopyWith<_OnPasswordChanged> get copyWith => __$OnPasswordChangedCopyWithImpl<_OnPasswordChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnPasswordChanged&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,password);

@override
String toString() {
  return 'ResetPasswordEvent.onPasswordChanged(password: $password)';
}


}

/// @nodoc
abstract mixin class _$OnPasswordChangedCopyWith<$Res> implements $ResetPasswordEventCopyWith<$Res> {
  factory _$OnPasswordChangedCopyWith(_OnPasswordChanged value, $Res Function(_OnPasswordChanged) _then) = __$OnPasswordChangedCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class __$OnPasswordChangedCopyWithImpl<$Res>
    implements _$OnPasswordChangedCopyWith<$Res> {
  __$OnPasswordChangedCopyWithImpl(this._self, this._then);

  final _OnPasswordChanged _self;
  final $Res Function(_OnPasswordChanged) _then;

/// Create a copy of ResetPasswordEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(_OnPasswordChanged(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnConfirmPasswordChanged implements ResetPasswordEvent {
  const _OnConfirmPasswordChanged(this.confirmPassword);
  

 final  String confirmPassword;

/// Create a copy of ResetPasswordEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnConfirmPasswordChangedCopyWith<_OnConfirmPasswordChanged> get copyWith => __$OnConfirmPasswordChangedCopyWithImpl<_OnConfirmPasswordChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnConfirmPasswordChanged&&(identical(other.confirmPassword, confirmPassword) || other.confirmPassword == confirmPassword));
}


@override
int get hashCode => Object.hash(runtimeType,confirmPassword);

@override
String toString() {
  return 'ResetPasswordEvent.onConfirmPasswordChanged(confirmPassword: $confirmPassword)';
}


}

/// @nodoc
abstract mixin class _$OnConfirmPasswordChangedCopyWith<$Res> implements $ResetPasswordEventCopyWith<$Res> {
  factory _$OnConfirmPasswordChangedCopyWith(_OnConfirmPasswordChanged value, $Res Function(_OnConfirmPasswordChanged) _then) = __$OnConfirmPasswordChangedCopyWithImpl;
@useResult
$Res call({
 String confirmPassword
});




}
/// @nodoc
class __$OnConfirmPasswordChangedCopyWithImpl<$Res>
    implements _$OnConfirmPasswordChangedCopyWith<$Res> {
  __$OnConfirmPasswordChangedCopyWithImpl(this._self, this._then);

  final _OnConfirmPasswordChanged _self;
  final $Res Function(_OnConfirmPasswordChanged) _then;

/// Create a copy of ResetPasswordEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? confirmPassword = null,}) {
  return _then(_OnConfirmPasswordChanged(
null == confirmPassword ? _self.confirmPassword : confirmPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _OnOtpChanged implements ResetPasswordEvent {
  const _OnOtpChanged(this.otp);
  

 final  int otp;

/// Create a copy of ResetPasswordEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OnOtpChangedCopyWith<_OnOtpChanged> get copyWith => __$OnOtpChangedCopyWithImpl<_OnOtpChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnOtpChanged&&(identical(other.otp, otp) || other.otp == otp));
}


@override
int get hashCode => Object.hash(runtimeType,otp);

@override
String toString() {
  return 'ResetPasswordEvent.onOtpChanged(otp: $otp)';
}


}

/// @nodoc
abstract mixin class _$OnOtpChangedCopyWith<$Res> implements $ResetPasswordEventCopyWith<$Res> {
  factory _$OnOtpChangedCopyWith(_OnOtpChanged value, $Res Function(_OnOtpChanged) _then) = __$OnOtpChangedCopyWithImpl;
@useResult
$Res call({
 int otp
});




}
/// @nodoc
class __$OnOtpChangedCopyWithImpl<$Res>
    implements _$OnOtpChangedCopyWith<$Res> {
  __$OnOtpChangedCopyWithImpl(this._self, this._then);

  final _OnOtpChanged _self;
  final $Res Function(_OnOtpChanged) _then;

/// Create a copy of ResetPasswordEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? otp = null,}) {
  return _then(_OnOtpChanged(
null == otp ? _self.otp : otp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _OnSubmit implements ResetPasswordEvent {
  const _OnSubmit();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnSubmit);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ResetPasswordEvent.onSubmit()';
}


}




/// @nodoc
mixin _$ResetPasswordState {

 ApiStatus get status; String? get message; String get password; String get confirmPassword; int get otp;
/// Create a copy of ResetPasswordState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetPasswordStateCopyWith<ResetPasswordState> get copyWith => _$ResetPasswordStateCopyWithImpl<ResetPasswordState>(this as ResetPasswordState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetPasswordState&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.password, password) || other.password == password)&&(identical(other.confirmPassword, confirmPassword) || other.confirmPassword == confirmPassword)&&(identical(other.otp, otp) || other.otp == otp));
}


@override
int get hashCode => Object.hash(runtimeType,status,message,password,confirmPassword,otp);

@override
String toString() {
  return 'ResetPasswordState(status: $status, message: $message, password: $password, confirmPassword: $confirmPassword, otp: $otp)';
}


}

/// @nodoc
abstract mixin class $ResetPasswordStateCopyWith<$Res>  {
  factory $ResetPasswordStateCopyWith(ResetPasswordState value, $Res Function(ResetPasswordState) _then) = _$ResetPasswordStateCopyWithImpl;
@useResult
$Res call({
 ApiStatus status, String? message, String password, String confirmPassword, int otp
});




}
/// @nodoc
class _$ResetPasswordStateCopyWithImpl<$Res>
    implements $ResetPasswordStateCopyWith<$Res> {
  _$ResetPasswordStateCopyWithImpl(this._self, this._then);

  final ResetPasswordState _self;
  final $Res Function(ResetPasswordState) _then;

/// Create a copy of ResetPasswordState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? message = freezed,Object? password = null,Object? confirmPassword = null,Object? otp = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,confirmPassword: null == confirmPassword ? _self.confirmPassword : confirmPassword // ignore: cast_nullable_to_non_nullable
as String,otp: null == otp ? _self.otp : otp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetPasswordState].
extension ResetPasswordStatePatterns on ResetPasswordState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetPasswordState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetPasswordState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetPasswordState value)  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetPasswordState value)?  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiStatus status,  String? message,  String password,  String confirmPassword,  int otp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetPasswordState() when $default != null:
return $default(_that.status,_that.message,_that.password,_that.confirmPassword,_that.otp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiStatus status,  String? message,  String password,  String confirmPassword,  int otp)  $default,) {final _that = this;
switch (_that) {
case _ResetPasswordState():
return $default(_that.status,_that.message,_that.password,_that.confirmPassword,_that.otp);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiStatus status,  String? message,  String password,  String confirmPassword,  int otp)?  $default,) {final _that = this;
switch (_that) {
case _ResetPasswordState() when $default != null:
return $default(_that.status,_that.message,_that.password,_that.confirmPassword,_that.otp);case _:
  return null;

}
}

}

/// @nodoc


class _ResetPasswordState implements ResetPasswordState {
  const _ResetPasswordState({this.status = ApiStatus.initial, this.message = null, this.password = '', this.confirmPassword = '', this.otp = 0});
  

@override@JsonKey() final  ApiStatus status;
@override@JsonKey() final  String? message;
@override@JsonKey() final  String password;
@override@JsonKey() final  String confirmPassword;
@override@JsonKey() final  int otp;

/// Create a copy of ResetPasswordState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetPasswordStateCopyWith<_ResetPasswordState> get copyWith => __$ResetPasswordStateCopyWithImpl<_ResetPasswordState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetPasswordState&&(identical(other.status, status) || other.status == status)&&(identical(other.message, message) || other.message == message)&&(identical(other.password, password) || other.password == password)&&(identical(other.confirmPassword, confirmPassword) || other.confirmPassword == confirmPassword)&&(identical(other.otp, otp) || other.otp == otp));
}


@override
int get hashCode => Object.hash(runtimeType,status,message,password,confirmPassword,otp);

@override
String toString() {
  return 'ResetPasswordState(status: $status, message: $message, password: $password, confirmPassword: $confirmPassword, otp: $otp)';
}


}

/// @nodoc
abstract mixin class _$ResetPasswordStateCopyWith<$Res> implements $ResetPasswordStateCopyWith<$Res> {
  factory _$ResetPasswordStateCopyWith(_ResetPasswordState value, $Res Function(_ResetPasswordState) _then) = __$ResetPasswordStateCopyWithImpl;
@override @useResult
$Res call({
 ApiStatus status, String? message, String password, String confirmPassword, int otp
});




}
/// @nodoc
class __$ResetPasswordStateCopyWithImpl<$Res>
    implements _$ResetPasswordStateCopyWith<$Res> {
  __$ResetPasswordStateCopyWithImpl(this._self, this._then);

  final _ResetPasswordState _self;
  final $Res Function(_ResetPasswordState) _then;

/// Create a copy of ResetPasswordState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? message = freezed,Object? password = null,Object? confirmPassword = null,Object? otp = null,}) {
  return _then(_ResetPasswordState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,confirmPassword: null == confirmPassword ? _self.confirmPassword : confirmPassword // ignore: cast_nullable_to_non_nullable
as String,otp: null == otp ? _self.otp : otp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
