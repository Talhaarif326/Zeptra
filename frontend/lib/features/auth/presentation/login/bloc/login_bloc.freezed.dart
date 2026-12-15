// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$LoginEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginEvent()';
}


}

/// @nodoc
class $LoginEventCopyWith<$Res>  {
$LoginEventCopyWith(LoginEvent _, $Res Function(LoginEvent) __);
}


/// Adds pattern-matching-related methods to [LoginEvent].
extension LoginEventPatterns on LoginEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _onPasswordChanged value)?  onPasswordChanged,TResult Function( _onEmailChanged value)?  onEmailChanged,TResult Function( _onLoginPressed value)?  onLoginPressed,TResult Function( _onPasswordToggle value)?  onPasswordToggle,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _onPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that);case _onEmailChanged() when onEmailChanged != null:
return onEmailChanged(_that);case _onLoginPressed() when onLoginPressed != null:
return onLoginPressed(_that);case _onPasswordToggle() when onPasswordToggle != null:
return onPasswordToggle(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _onPasswordChanged value)  onPasswordChanged,required TResult Function( _onEmailChanged value)  onEmailChanged,required TResult Function( _onLoginPressed value)  onLoginPressed,required TResult Function( _onPasswordToggle value)  onPasswordToggle,}){
final _that = this;
switch (_that) {
case _onPasswordChanged():
return onPasswordChanged(_that);case _onEmailChanged():
return onEmailChanged(_that);case _onLoginPressed():
return onLoginPressed(_that);case _onPasswordToggle():
return onPasswordToggle(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _onPasswordChanged value)?  onPasswordChanged,TResult? Function( _onEmailChanged value)?  onEmailChanged,TResult? Function( _onLoginPressed value)?  onLoginPressed,TResult? Function( _onPasswordToggle value)?  onPasswordToggle,}){
final _that = this;
switch (_that) {
case _onPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that);case _onEmailChanged() when onEmailChanged != null:
return onEmailChanged(_that);case _onLoginPressed() when onLoginPressed != null:
return onLoginPressed(_that);case _onPasswordToggle() when onPasswordToggle != null:
return onPasswordToggle(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String password)?  onPasswordChanged,TResult Function( String email)?  onEmailChanged,TResult Function()?  onLoginPressed,TResult Function()?  onPasswordToggle,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _onPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that.password);case _onEmailChanged() when onEmailChanged != null:
return onEmailChanged(_that.email);case _onLoginPressed() when onLoginPressed != null:
return onLoginPressed();case _onPasswordToggle() when onPasswordToggle != null:
return onPasswordToggle();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String password)  onPasswordChanged,required TResult Function( String email)  onEmailChanged,required TResult Function()  onLoginPressed,required TResult Function()  onPasswordToggle,}) {final _that = this;
switch (_that) {
case _onPasswordChanged():
return onPasswordChanged(_that.password);case _onEmailChanged():
return onEmailChanged(_that.email);case _onLoginPressed():
return onLoginPressed();case _onPasswordToggle():
return onPasswordToggle();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String password)?  onPasswordChanged,TResult? Function( String email)?  onEmailChanged,TResult? Function()?  onLoginPressed,TResult? Function()?  onPasswordToggle,}) {final _that = this;
switch (_that) {
case _onPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that.password);case _onEmailChanged() when onEmailChanged != null:
return onEmailChanged(_that.email);case _onLoginPressed() when onLoginPressed != null:
return onLoginPressed();case _onPasswordToggle() when onPasswordToggle != null:
return onPasswordToggle();case _:
  return null;

}
}

}

/// @nodoc


class _onPasswordChanged implements LoginEvent {
  const _onPasswordChanged({this.password = ''});
  

@JsonKey() final  String password;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$onPasswordChangedCopyWith<_onPasswordChanged> get copyWith => __$onPasswordChangedCopyWithImpl<_onPasswordChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onPasswordChanged&&(identical(other.password, password) || other.password == password));
}


@override
int get hashCode => Object.hash(runtimeType,password);

@override
String toString() {
  return 'LoginEvent.onPasswordChanged(password: $password)';
}


}

/// @nodoc
abstract mixin class _$onPasswordChangedCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory _$onPasswordChangedCopyWith(_onPasswordChanged value, $Res Function(_onPasswordChanged) _then) = __$onPasswordChangedCopyWithImpl;
@useResult
$Res call({
 String password
});




}
/// @nodoc
class __$onPasswordChangedCopyWithImpl<$Res>
    implements _$onPasswordChangedCopyWith<$Res> {
  __$onPasswordChangedCopyWithImpl(this._self, this._then);

  final _onPasswordChanged _self;
  final $Res Function(_onPasswordChanged) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(_onPasswordChanged(
password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _onEmailChanged implements LoginEvent {
  const _onEmailChanged({this.email = ''});
  

@JsonKey() final  String email;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$onEmailChangedCopyWith<_onEmailChanged> get copyWith => __$onEmailChangedCopyWithImpl<_onEmailChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onEmailChanged&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'LoginEvent.onEmailChanged(email: $email)';
}


}

/// @nodoc
abstract mixin class _$onEmailChangedCopyWith<$Res> implements $LoginEventCopyWith<$Res> {
  factory _$onEmailChangedCopyWith(_onEmailChanged value, $Res Function(_onEmailChanged) _then) = __$onEmailChangedCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class __$onEmailChangedCopyWithImpl<$Res>
    implements _$onEmailChangedCopyWith<$Res> {
  __$onEmailChangedCopyWithImpl(this._self, this._then);

  final _onEmailChanged _self;
  final $Res Function(_onEmailChanged) _then;

/// Create a copy of LoginEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_onEmailChanged(
email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _onLoginPressed implements LoginEvent {
  const _onLoginPressed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onLoginPressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginEvent.onLoginPressed()';
}


}




/// @nodoc


class _onPasswordToggle implements LoginEvent {
  const _onPasswordToggle();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onPasswordToggle);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginEvent.onPasswordToggle()';
}


}




/// @nodoc
mixin _$LoginState {

 String get password; String get email; bool get isPasswordVisible; ApiStatus get status; bool get isSuccessful; String get username; String get useremail;// The login screen selects the message that matches the submission status.
 String? get successMessage; String? get errorMessage;
/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LoginStateCopyWith<LoginState> get copyWith => _$LoginStateCopyWithImpl<LoginState>(this as LoginState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState&&(identical(other.password, password) || other.password == password)&&(identical(other.email, email) || other.email == email)&&(identical(other.isPasswordVisible, isPasswordVisible) || other.isPasswordVisible == isPasswordVisible)&&(identical(other.status, status) || other.status == status)&&(identical(other.isSuccessful, isSuccessful) || other.isSuccessful == isSuccessful)&&(identical(other.username, username) || other.username == username)&&(identical(other.useremail, useremail) || other.useremail == useremail)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,password,email,isPasswordVisible,status,isSuccessful,username,useremail,successMessage,errorMessage);

@override
String toString() {
  return 'LoginState(password: $password, email: $email, isPasswordVisible: $isPasswordVisible, status: $status, isSuccessful: $isSuccessful, username: $username, useremail: $useremail, successMessage: $successMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $LoginStateCopyWith<$Res>  {
  factory $LoginStateCopyWith(LoginState value, $Res Function(LoginState) _then) = _$LoginStateCopyWithImpl;
@useResult
$Res call({
 String password, String email, bool isPasswordVisible, ApiStatus status, bool isSuccessful, String username, String useremail, String? successMessage, String? errorMessage
});




}
/// @nodoc
class _$LoginStateCopyWithImpl<$Res>
    implements $LoginStateCopyWith<$Res> {
  _$LoginStateCopyWithImpl(this._self, this._then);

  final LoginState _self;
  final $Res Function(LoginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? password = null,Object? email = null,Object? isPasswordVisible = null,Object? status = null,Object? isSuccessful = null,Object? username = null,Object? useremail = null,Object? successMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isPasswordVisible: null == isPasswordVisible ? _self.isPasswordVisible : isPasswordVisible // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,isSuccessful: null == isSuccessful ? _self.isSuccessful : isSuccessful // ignore: cast_nullable_to_non_nullable
as bool,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,useremail: null == useremail ? _self.useremail : useremail // ignore: cast_nullable_to_non_nullable
as String,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LoginState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LoginState value)  $default,){
final _that = this;
switch (_that) {
case _LoginState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LoginState value)?  $default,){
final _that = this;
switch (_that) {
case _LoginState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String password,  String email,  bool isPasswordVisible,  ApiStatus status,  bool isSuccessful,  String username,  String useremail,  String? successMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LoginState() when $default != null:
return $default(_that.password,_that.email,_that.isPasswordVisible,_that.status,_that.isSuccessful,_that.username,_that.useremail,_that.successMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String password,  String email,  bool isPasswordVisible,  ApiStatus status,  bool isSuccessful,  String username,  String useremail,  String? successMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _LoginState():
return $default(_that.password,_that.email,_that.isPasswordVisible,_that.status,_that.isSuccessful,_that.username,_that.useremail,_that.successMessage,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String password,  String email,  bool isPasswordVisible,  ApiStatus status,  bool isSuccessful,  String username,  String useremail,  String? successMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _LoginState() when $default != null:
return $default(_that.password,_that.email,_that.isPasswordVisible,_that.status,_that.isSuccessful,_that.username,_that.useremail,_that.successMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _LoginState implements LoginState {
  const _LoginState({this.password = '', this.email = '', this.isPasswordVisible = false, this.status = ApiStatus.initial, this.isSuccessful = false, this.username = '', this.useremail = '', this.successMessage = null, this.errorMessage = null});
  

@override@JsonKey() final  String password;
@override@JsonKey() final  String email;
@override@JsonKey() final  bool isPasswordVisible;
@override@JsonKey() final  ApiStatus status;
@override@JsonKey() final  bool isSuccessful;
@override@JsonKey() final  String username;
@override@JsonKey() final  String useremail;
// The login screen selects the message that matches the submission status.
@override@JsonKey() final  String? successMessage;
@override@JsonKey() final  String? errorMessage;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginStateCopyWith<_LoginState> get copyWith => __$LoginStateCopyWithImpl<_LoginState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginState&&(identical(other.password, password) || other.password == password)&&(identical(other.email, email) || other.email == email)&&(identical(other.isPasswordVisible, isPasswordVisible) || other.isPasswordVisible == isPasswordVisible)&&(identical(other.status, status) || other.status == status)&&(identical(other.isSuccessful, isSuccessful) || other.isSuccessful == isSuccessful)&&(identical(other.username, username) || other.username == username)&&(identical(other.useremail, useremail) || other.useremail == useremail)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,password,email,isPasswordVisible,status,isSuccessful,username,useremail,successMessage,errorMessage);

@override
String toString() {
  return 'LoginState(password: $password, email: $email, isPasswordVisible: $isPasswordVisible, status: $status, isSuccessful: $isSuccessful, username: $username, useremail: $useremail, successMessage: $successMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$LoginStateCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory _$LoginStateCopyWith(_LoginState value, $Res Function(_LoginState) _then) = __$LoginStateCopyWithImpl;
@override @useResult
$Res call({
 String password, String email, bool isPasswordVisible, ApiStatus status, bool isSuccessful, String username, String useremail, String? successMessage, String? errorMessage
});




}
/// @nodoc
class __$LoginStateCopyWithImpl<$Res>
    implements _$LoginStateCopyWith<$Res> {
  __$LoginStateCopyWithImpl(this._self, this._then);

  final _LoginState _self;
  final $Res Function(_LoginState) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? password = null,Object? email = null,Object? isPasswordVisible = null,Object? status = null,Object? isSuccessful = null,Object? username = null,Object? useremail = null,Object? successMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_LoginState(
password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,isPasswordVisible: null == isPasswordVisible ? _self.isPasswordVisible : isPasswordVisible // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,isSuccessful: null == isSuccessful ? _self.isSuccessful : isSuccessful // ignore: cast_nullable_to_non_nullable
as bool,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,useremail: null == useremail ? _self.useremail : useremail // ignore: cast_nullable_to_non_nullable
as String,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
