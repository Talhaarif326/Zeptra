// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent()';
}


}

/// @nodoc
class $ProfileEventCopyWith<$Res>  {
$ProfileEventCopyWith(ProfileEvent _, $Res Function(ProfileEvent) __);
}


/// Adds pattern-matching-related methods to [ProfileEvent].
extension ProfileEventPatterns on ProfileEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _onUsernameChanged value)?  onUsernameChanged,TResult Function( _onUseremailChanged value)?  onUseremailChanged,TResult Function( _onUpdate value)?  onUpdate,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _onUsernameChanged() when onUsernameChanged != null:
return onUsernameChanged(_that);case _onUseremailChanged() when onUseremailChanged != null:
return onUseremailChanged(_that);case _onUpdate() when onUpdate != null:
return onUpdate(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _onUsernameChanged value)  onUsernameChanged,required TResult Function( _onUseremailChanged value)  onUseremailChanged,required TResult Function( _onUpdate value)  onUpdate,}){
final _that = this;
switch (_that) {
case _onUsernameChanged():
return onUsernameChanged(_that);case _onUseremailChanged():
return onUseremailChanged(_that);case _onUpdate():
return onUpdate(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _onUsernameChanged value)?  onUsernameChanged,TResult? Function( _onUseremailChanged value)?  onUseremailChanged,TResult? Function( _onUpdate value)?  onUpdate,}){
final _that = this;
switch (_that) {
case _onUsernameChanged() when onUsernameChanged != null:
return onUsernameChanged(_that);case _onUseremailChanged() when onUseremailChanged != null:
return onUseremailChanged(_that);case _onUpdate() when onUpdate != null:
return onUpdate(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String username)?  onUsernameChanged,TResult Function( String useremail)?  onUseremailChanged,TResult Function()?  onUpdate,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _onUsernameChanged() when onUsernameChanged != null:
return onUsernameChanged(_that.username);case _onUseremailChanged() when onUseremailChanged != null:
return onUseremailChanged(_that.useremail);case _onUpdate() when onUpdate != null:
return onUpdate();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String username)  onUsernameChanged,required TResult Function( String useremail)  onUseremailChanged,required TResult Function()  onUpdate,}) {final _that = this;
switch (_that) {
case _onUsernameChanged():
return onUsernameChanged(_that.username);case _onUseremailChanged():
return onUseremailChanged(_that.useremail);case _onUpdate():
return onUpdate();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String username)?  onUsernameChanged,TResult? Function( String useremail)?  onUseremailChanged,TResult? Function()?  onUpdate,}) {final _that = this;
switch (_that) {
case _onUsernameChanged() when onUsernameChanged != null:
return onUsernameChanged(_that.username);case _onUseremailChanged() when onUseremailChanged != null:
return onUseremailChanged(_that.useremail);case _onUpdate() when onUpdate != null:
return onUpdate();case _:
  return null;

}
}

}

/// @nodoc


class _onUsernameChanged implements ProfileEvent {
  const _onUsernameChanged({this.username = ''});
  

@JsonKey() final  String username;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$onUsernameChangedCopyWith<_onUsernameChanged> get copyWith => __$onUsernameChangedCopyWithImpl<_onUsernameChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onUsernameChanged&&(identical(other.username, username) || other.username == username));
}


@override
int get hashCode => Object.hash(runtimeType,username);

@override
String toString() {
  return 'ProfileEvent.onUsernameChanged(username: $username)';
}


}

/// @nodoc
abstract mixin class _$onUsernameChangedCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$onUsernameChangedCopyWith(_onUsernameChanged value, $Res Function(_onUsernameChanged) _then) = __$onUsernameChangedCopyWithImpl;
@useResult
$Res call({
 String username
});




}
/// @nodoc
class __$onUsernameChangedCopyWithImpl<$Res>
    implements _$onUsernameChangedCopyWith<$Res> {
  __$onUsernameChangedCopyWithImpl(this._self, this._then);

  final _onUsernameChanged _self;
  final $Res Function(_onUsernameChanged) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? username = null,}) {
  return _then(_onUsernameChanged(
username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _onUseremailChanged implements ProfileEvent {
  const _onUseremailChanged({this.useremail = ''});
  

@JsonKey() final  String useremail;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$onUseremailChangedCopyWith<_onUseremailChanged> get copyWith => __$onUseremailChangedCopyWithImpl<_onUseremailChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onUseremailChanged&&(identical(other.useremail, useremail) || other.useremail == useremail));
}


@override
int get hashCode => Object.hash(runtimeType,useremail);

@override
String toString() {
  return 'ProfileEvent.onUseremailChanged(useremail: $useremail)';
}


}

/// @nodoc
abstract mixin class _$onUseremailChangedCopyWith<$Res> implements $ProfileEventCopyWith<$Res> {
  factory _$onUseremailChangedCopyWith(_onUseremailChanged value, $Res Function(_onUseremailChanged) _then) = __$onUseremailChangedCopyWithImpl;
@useResult
$Res call({
 String useremail
});




}
/// @nodoc
class __$onUseremailChangedCopyWithImpl<$Res>
    implements _$onUseremailChangedCopyWith<$Res> {
  __$onUseremailChangedCopyWithImpl(this._self, this._then);

  final _onUseremailChanged _self;
  final $Res Function(_onUseremailChanged) _then;

/// Create a copy of ProfileEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? useremail = null,}) {
  return _then(_onUseremailChanged(
useremail: null == useremail ? _self.useremail : useremail // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _onUpdate implements ProfileEvent {
  const _onUpdate();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _onUpdate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProfileEvent.onUpdate()';
}


}




/// @nodoc
mixin _$ProfileState {

 ApiStatus get status; String get username; String get useremail; String get message; String get errorMessage;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.status, status) || other.status == status)&&(identical(other.username, username) || other.username == username)&&(identical(other.useremail, useremail) || other.useremail == useremail)&&(identical(other.message, message) || other.message == message)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,username,useremail,message,errorMessage);

@override
String toString() {
  return 'ProfileState(status: $status, username: $username, useremail: $useremail, message: $message, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 ApiStatus status, String username, String useremail, String message, String errorMessage
});




}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? username = null,Object? useremail = null,Object? message = null,Object? errorMessage = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,useremail: null == useremail ? _self.useremail : useremail // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiStatus status,  String username,  String useremail,  String message,  String errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.status,_that.username,_that.useremail,_that.message,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiStatus status,  String username,  String useremail,  String message,  String errorMessage)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.status,_that.username,_that.useremail,_that.message,_that.errorMessage);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiStatus status,  String username,  String useremail,  String message,  String errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.status,_that.username,_that.useremail,_that.message,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
  const _ProfileState({this.status = ApiStatus.initial, this.username = '', this.useremail = '', this.message = '', this.errorMessage = ''});
  

@override@JsonKey() final  ApiStatus status;
@override@JsonKey() final  String username;
@override@JsonKey() final  String useremail;
@override@JsonKey() final  String message;
@override@JsonKey() final  String errorMessage;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.status, status) || other.status == status)&&(identical(other.username, username) || other.username == username)&&(identical(other.useremail, useremail) || other.useremail == useremail)&&(identical(other.message, message) || other.message == message)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,status,username,useremail,message,errorMessage);

@override
String toString() {
  return 'ProfileState(status: $status, username: $username, useremail: $useremail, message: $message, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 ApiStatus status, String username, String useremail, String message, String errorMessage
});




}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? username = null,Object? useremail = null,Object? message = null,Object? errorMessage = null,}) {
  return _then(_ProfileState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,useremail: null == useremail ? _self.useremail : useremail // ignore: cast_nullable_to_non_nullable
as String,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,errorMessage: null == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
