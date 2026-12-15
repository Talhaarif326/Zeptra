// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signup_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignupEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SignupEvent()';
}


}

/// @nodoc
class $SignupEventCopyWith<$Res>  {
$SignupEventCopyWith(SignupEvent _, $Res Function(SignupEvent) __);
}


/// Adds pattern-matching-related methods to [SignupEvent].
extension SignupEventPatterns on SignupEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _onNameChange value)?  onNameChange,TResult Function( _onEmailChange value)?  onEmailChange,TResult Function( _onPasswordChanged value)?  onPasswordChanged,TResult Function( _onConfirmPasswordChanged value)?  onConfirmPasswordChanged,TResult Function( _onSignupPressed value)?  onSignupPressed,TResult Function( _isPasswordvisible value)?  onPasswordToggle,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _onNameChange() when onNameChange != null:
return onNameChange(_that);case _onEmailChange() when onEmailChange != null:
return onEmailChange(_that);case _onPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that);case _onConfirmPasswordChanged() when onConfirmPasswordChanged != null:
return onConfirmPasswordChanged(_that);case _onSignupPressed() when onSignupPressed != null:
return onSignupPressed(_that);case _isPasswordvisible() when onPasswordToggle != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _onNameChange value)  onNameChange,required TResult Function( _onEmailChange value)  onEmailChange,required TResult Function( _onPasswordChanged value)  onPasswordChanged,required TResult Function( _onConfirmPasswordChanged value)  onConfirmPasswordChanged,required TResult Function( _onSignupPressed value)  onSignupPressed,required TResult Function( _isPasswordvisible value)  onPasswordToggle,}){
final _that = this;
switch (_that) {
case _onNameChange():
return onNameChange(_that);case _onEmailChange():
return onEmailChange(_that);case _onPasswordChanged():
return onPasswordChanged(_that);case _onConfirmPasswordChanged():
return onConfirmPasswordChanged(_that);case _onSignupPressed():
return onSignupPressed(_that);case _isPasswordvisible():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _onNameChange value)?  onNameChange,TResult? Function( _onEmailChange value)?  onEmailChange,TResult? Function( _onPasswordChanged value)?  onPasswordChanged,TResult? Function( _onConfirmPasswordChanged value)?  onConfirmPasswordChanged,TResult? Function( _onSignupPressed value)?  onSignupPressed,TResult? Function( _isPasswordvisible value)?  onPasswordToggle,}){
final _that = this;
switch (_that) {
case _onNameChange() when onNameChange != null:
return onNameChange(_that);case _onEmailChange() when onEmailChange != null:
return onEmailChange(_that);case _onPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that);case _onConfirmPasswordChanged() when onConfirmPasswordChanged != null:
return onConfirmPasswordChanged(_that);case _onSignupPressed() when onSignupPressed != null:
return onSignupPressed(_that);case _isPasswordvisible() when onPasswordToggle != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String name)?  onNameChange,TResult Function( String email)?  onEmailChange,TResult Function( String password)?  onPasswordChanged,TResult Function( String confirmPassword)?  onConfirmPasswordChanged,TResult Function()?  onSignupPressed,TResult Function()?  onPasswordToggle,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _onNameChange() when onNameChange != null:
return onNameChange(_that.name);case _onEmailChange() when onEmailChange != null:
return onEmailChange(_that.email);case _onPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that.password);case _onConfirmPasswordChanged() when onConfirmPasswordChanged != null:
return onConfirmPasswordChanged(_that.confirmPassword);case _onSignupPressed() when onSignupPressed != null:
return onSignupPressed();case _isPasswordvisible() when onPasswordToggle != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String name)  onNameChange,required TResult Function( String email)  onEmailChange,required TResult Function( String password)  onPasswordChanged,required TResult Function( String confirmPassword)  onConfirmPasswordChanged,required TResult Function()  onSignupPressed,required TResult Function()  onPasswordToggle,}) {final _that = this;
switch (_that) {
case _onNameChange():
return onNameChange(_that.name);case _onEmailChange():
return onEmailChange(_that.email);case _onPasswordChanged():
return onPasswordChanged(_that.password);case _onConfirmPasswordChanged():
return onConfirmPasswordChanged(_that.confirmPassword);case _onSignupPressed():
return onSignupPressed();case _isPasswordvisible():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String name)?  onNameChange,TResult? Function( String email)?  onEmailChange,TResult? Function( String password)?  onPasswordChanged,TResult? Function( String confirmPassword)?  onConfirmPasswordChanged,TResult? Function()?  onSignupPressed,TResult? Function()?  onPasswordToggle,}) {final _that = this;
switch (_that) {
case _onNameChange() when onNameChange != null:
return onNameChange(_that.name);case _onEmailChange() when onEmailChange != null:
return onEmailChange(_that.email);case _onPasswordChanged() when onPasswordChanged != null:
return onPasswordChanged(_that.password);case _onConfirmPasswordChanged() when onConfirmPasswordChanged != null:
return onConfirmPasswordChanged(_that.confirmPassword);case _onSignupPressed() when onSignupPressed != null:
return onSignupPressed();case _isPasswordvisible() when onPasswordToggle != null:
return onPasswordToggle();case _:
  return null;

}
}

}

/// @nodoc


class _onNameChange implements SignupEvent {
  const _onNameChange(this.name);
  

 final  String name;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$onNameChangeCopyWith<_onNameChange> get copyWith => __$onNameChangeCopyWithImpl<_onNameChange>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onNameChange&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'SignupEvent.onNameChange(name: $name)';
}


}

/// @nodoc
abstract mixin class _$onNameChangeCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
  factory _$onNameChangeCopyWith(_onNameChange value, $Res Function(_onNameChange) _then) = __$onNameChangeCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$onNameChangeCopyWithImpl<$Res>
    implements _$onNameChangeCopyWith<$Res> {
  __$onNameChangeCopyWithImpl(this._self, this._then);

  final _onNameChange _self;
  final $Res Function(_onNameChange) _then;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_onNameChange(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _onEmailChange implements SignupEvent {
  const _onEmailChange(this.email);
  

 final  String email;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$onEmailChangeCopyWith<_onEmailChange> get copyWith => __$onEmailChangeCopyWithImpl<_onEmailChange>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onEmailChange&&(identical(other.email, email) || other.email == email));
}


@override
int get hashCode => Object.hash(runtimeType,email);

@override
String toString() {
  return 'SignupEvent.onEmailChange(email: $email)';
}


}

/// @nodoc
abstract mixin class _$onEmailChangeCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
  factory _$onEmailChangeCopyWith(_onEmailChange value, $Res Function(_onEmailChange) _then) = __$onEmailChangeCopyWithImpl;
@useResult
$Res call({
 String email
});




}
/// @nodoc
class __$onEmailChangeCopyWithImpl<$Res>
    implements _$onEmailChangeCopyWith<$Res> {
  __$onEmailChangeCopyWithImpl(this._self, this._then);

  final _onEmailChange _self;
  final $Res Function(_onEmailChange) _then;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? email = null,}) {
  return _then(_onEmailChange(
null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _onPasswordChanged implements SignupEvent {
  const _onPasswordChanged(this.password);
  

 final  String password;

/// Create a copy of SignupEvent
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
  return 'SignupEvent.onPasswordChanged(password: $password)';
}


}

/// @nodoc
abstract mixin class _$onPasswordChangedCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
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

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? password = null,}) {
  return _then(_onPasswordChanged(
null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _onConfirmPasswordChanged implements SignupEvent {
  const _onConfirmPasswordChanged(this.confirmPassword);
  

 final  String confirmPassword;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$onConfirmPasswordChangedCopyWith<_onConfirmPasswordChanged> get copyWith => __$onConfirmPasswordChangedCopyWithImpl<_onConfirmPasswordChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onConfirmPasswordChanged&&(identical(other.confirmPassword, confirmPassword) || other.confirmPassword == confirmPassword));
}


@override
int get hashCode => Object.hash(runtimeType,confirmPassword);

@override
String toString() {
  return 'SignupEvent.onConfirmPasswordChanged(confirmPassword: $confirmPassword)';
}


}

/// @nodoc
abstract mixin class _$onConfirmPasswordChangedCopyWith<$Res> implements $SignupEventCopyWith<$Res> {
  factory _$onConfirmPasswordChangedCopyWith(_onConfirmPasswordChanged value, $Res Function(_onConfirmPasswordChanged) _then) = __$onConfirmPasswordChangedCopyWithImpl;
@useResult
$Res call({
 String confirmPassword
});




}
/// @nodoc
class __$onConfirmPasswordChangedCopyWithImpl<$Res>
    implements _$onConfirmPasswordChangedCopyWith<$Res> {
  __$onConfirmPasswordChangedCopyWithImpl(this._self, this._then);

  final _onConfirmPasswordChanged _self;
  final $Res Function(_onConfirmPasswordChanged) _then;

/// Create a copy of SignupEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? confirmPassword = null,}) {
  return _then(_onConfirmPasswordChanged(
null == confirmPassword ? _self.confirmPassword : confirmPassword // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _onSignupPressed implements SignupEvent {
  const _onSignupPressed();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onSignupPressed);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SignupEvent.onSignupPressed()';
}


}




/// @nodoc


class _isPasswordvisible implements SignupEvent {
  const _isPasswordvisible();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _isPasswordvisible);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'SignupEvent.onPasswordToggle()';
}


}




/// @nodoc
mixin _$SignupState {

 String get name; String get email; String get password; String get confirmPassword; bool get isPasswordVisible; ApiStatus get status;// Demo submission status only; this does not establish a login session.
 bool get isSuccessful; String? get successMessage; String? get errorMessage;
/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupStateCopyWith<SignupState> get copyWith => _$SignupStateCopyWithImpl<SignupState>(this as SignupState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupState&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.confirmPassword, confirmPassword) || other.confirmPassword == confirmPassword)&&(identical(other.isPasswordVisible, isPasswordVisible) || other.isPasswordVisible == isPasswordVisible)&&(identical(other.status, status) || other.status == status)&&(identical(other.isSuccessful, isSuccessful) || other.isSuccessful == isSuccessful)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,name,email,password,confirmPassword,isPasswordVisible,status,isSuccessful,successMessage,errorMessage);

@override
String toString() {
  return 'SignupState(name: $name, email: $email, password: $password, confirmPassword: $confirmPassword, isPasswordVisible: $isPasswordVisible, status: $status, isSuccessful: $isSuccessful, successMessage: $successMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $SignupStateCopyWith<$Res>  {
  factory $SignupStateCopyWith(SignupState value, $Res Function(SignupState) _then) = _$SignupStateCopyWithImpl;
@useResult
$Res call({
 String name, String email, String password, String confirmPassword, bool isPasswordVisible, ApiStatus status, bool isSuccessful, String? successMessage, String? errorMessage
});




}
/// @nodoc
class _$SignupStateCopyWithImpl<$Res>
    implements $SignupStateCopyWith<$Res> {
  _$SignupStateCopyWithImpl(this._self, this._then);

  final SignupState _self;
  final $Res Function(SignupState) _then;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,Object? password = null,Object? confirmPassword = null,Object? isPasswordVisible = null,Object? status = null,Object? isSuccessful = null,Object? successMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,confirmPassword: null == confirmPassword ? _self.confirmPassword : confirmPassword // ignore: cast_nullable_to_non_nullable
as String,isPasswordVisible: null == isPasswordVisible ? _self.isPasswordVisible : isPasswordVisible // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,isSuccessful: null == isSuccessful ? _self.isSuccessful : isSuccessful // ignore: cast_nullable_to_non_nullable
as bool,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SignupState].
extension SignupStatePatterns on SignupState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignupState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignupState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignupState value)  $default,){
final _that = this;
switch (_that) {
case _SignupState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignupState value)?  $default,){
final _that = this;
switch (_that) {
case _SignupState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email,  String password,  String confirmPassword,  bool isPasswordVisible,  ApiStatus status,  bool isSuccessful,  String? successMessage,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignupState() when $default != null:
return $default(_that.name,_that.email,_that.password,_that.confirmPassword,_that.isPasswordVisible,_that.status,_that.isSuccessful,_that.successMessage,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email,  String password,  String confirmPassword,  bool isPasswordVisible,  ApiStatus status,  bool isSuccessful,  String? successMessage,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _SignupState():
return $default(_that.name,_that.email,_that.password,_that.confirmPassword,_that.isPasswordVisible,_that.status,_that.isSuccessful,_that.successMessage,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email,  String password,  String confirmPassword,  bool isPasswordVisible,  ApiStatus status,  bool isSuccessful,  String? successMessage,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _SignupState() when $default != null:
return $default(_that.name,_that.email,_that.password,_that.confirmPassword,_that.isPasswordVisible,_that.status,_that.isSuccessful,_that.successMessage,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _SignupState implements SignupState {
  const _SignupState({this.name = '', this.email = '', this.password = '', this.confirmPassword = '', this.isPasswordVisible = false, this.status = ApiStatus.loading, this.isSuccessful = false, this.successMessage = null, this.errorMessage});
  

@override@JsonKey() final  String name;
@override@JsonKey() final  String email;
@override@JsonKey() final  String password;
@override@JsonKey() final  String confirmPassword;
@override@JsonKey() final  bool isPasswordVisible;
@override@JsonKey() final  ApiStatus status;
// Demo submission status only; this does not establish a login session.
@override@JsonKey() final  bool isSuccessful;
@override@JsonKey() final  String? successMessage;
@override final  String? errorMessage;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignupStateCopyWith<_SignupState> get copyWith => __$SignupStateCopyWithImpl<_SignupState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignupState&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.confirmPassword, confirmPassword) || other.confirmPassword == confirmPassword)&&(identical(other.isPasswordVisible, isPasswordVisible) || other.isPasswordVisible == isPasswordVisible)&&(identical(other.status, status) || other.status == status)&&(identical(other.isSuccessful, isSuccessful) || other.isSuccessful == isSuccessful)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,name,email,password,confirmPassword,isPasswordVisible,status,isSuccessful,successMessage,errorMessage);

@override
String toString() {
  return 'SignupState(name: $name, email: $email, password: $password, confirmPassword: $confirmPassword, isPasswordVisible: $isPasswordVisible, status: $status, isSuccessful: $isSuccessful, successMessage: $successMessage, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$SignupStateCopyWith<$Res> implements $SignupStateCopyWith<$Res> {
  factory _$SignupStateCopyWith(_SignupState value, $Res Function(_SignupState) _then) = __$SignupStateCopyWithImpl;
@override @useResult
$Res call({
 String name, String email, String password, String confirmPassword, bool isPasswordVisible, ApiStatus status, bool isSuccessful, String? successMessage, String? errorMessage
});




}
/// @nodoc
class __$SignupStateCopyWithImpl<$Res>
    implements _$SignupStateCopyWith<$Res> {
  __$SignupStateCopyWithImpl(this._self, this._then);

  final _SignupState _self;
  final $Res Function(_SignupState) _then;

/// Create a copy of SignupState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,Object? password = null,Object? confirmPassword = null,Object? isPasswordVisible = null,Object? status = null,Object? isSuccessful = null,Object? successMessage = freezed,Object? errorMessage = freezed,}) {
  return _then(_SignupState(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,confirmPassword: null == confirmPassword ? _self.confirmPassword : confirmPassword // ignore: cast_nullable_to_non_nullable
as String,isPasswordVisible: null == isPasswordVisible ? _self.isPasswordVisible : isPasswordVisible // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,isSuccessful: null == isSuccessful ? _self.isSuccessful : isSuccessful // ignore: cast_nullable_to_non_nullable
as bool,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
