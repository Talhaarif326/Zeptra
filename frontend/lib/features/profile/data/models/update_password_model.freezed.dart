// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_password_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdatePasswordModel {

 String get token; UpdatePasswordUserModel get user;
/// Create a copy of UpdatePasswordModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePasswordModelCopyWith<UpdatePasswordModel> get copyWith => _$UpdatePasswordModelCopyWithImpl<UpdatePasswordModel>(this as UpdatePasswordModel, _$identity);

  /// Serializes this UpdatePasswordModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePasswordModel&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,user);

@override
String toString() {
  return 'UpdatePasswordModel(token: $token, user: $user)';
}


}

/// @nodoc
abstract mixin class $UpdatePasswordModelCopyWith<$Res>  {
  factory $UpdatePasswordModelCopyWith(UpdatePasswordModel value, $Res Function(UpdatePasswordModel) _then) = _$UpdatePasswordModelCopyWithImpl;
@useResult
$Res call({
 String token, UpdatePasswordUserModel user
});


$UpdatePasswordUserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$UpdatePasswordModelCopyWithImpl<$Res>
    implements $UpdatePasswordModelCopyWith<$Res> {
  _$UpdatePasswordModelCopyWithImpl(this._self, this._then);

  final UpdatePasswordModel _self;
  final $Res Function(UpdatePasswordModel) _then;

/// Create a copy of UpdatePasswordModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? user = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UpdatePasswordUserModel,
  ));
}
/// Create a copy of UpdatePasswordModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdatePasswordUserModelCopyWith<$Res> get user {
  
  return $UpdatePasswordUserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [UpdatePasswordModel].
extension UpdatePasswordModelPatterns on UpdatePasswordModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdatePasswordModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdatePasswordModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdatePasswordModel value)  $default,){
final _that = this;
switch (_that) {
case _UpdatePasswordModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdatePasswordModel value)?  $default,){
final _that = this;
switch (_that) {
case _UpdatePasswordModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  UpdatePasswordUserModel user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdatePasswordModel() when $default != null:
return $default(_that.token,_that.user);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  UpdatePasswordUserModel user)  $default,) {final _that = this;
switch (_that) {
case _UpdatePasswordModel():
return $default(_that.token,_that.user);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  UpdatePasswordUserModel user)?  $default,) {final _that = this;
switch (_that) {
case _UpdatePasswordModel() when $default != null:
return $default(_that.token,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdatePasswordModel implements UpdatePasswordModel {
  const _UpdatePasswordModel({required this.token, required this.user});
  factory _UpdatePasswordModel.fromJson(Map<String, dynamic> json) => _$UpdatePasswordModelFromJson(json);

@override final  String token;
@override final  UpdatePasswordUserModel user;

/// Create a copy of UpdatePasswordModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePasswordModelCopyWith<_UpdatePasswordModel> get copyWith => __$UpdatePasswordModelCopyWithImpl<_UpdatePasswordModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdatePasswordModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePasswordModel&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,user);

@override
String toString() {
  return 'UpdatePasswordModel(token: $token, user: $user)';
}


}

/// @nodoc
abstract mixin class _$UpdatePasswordModelCopyWith<$Res> implements $UpdatePasswordModelCopyWith<$Res> {
  factory _$UpdatePasswordModelCopyWith(_UpdatePasswordModel value, $Res Function(_UpdatePasswordModel) _then) = __$UpdatePasswordModelCopyWithImpl;
@override @useResult
$Res call({
 String token, UpdatePasswordUserModel user
});


@override $UpdatePasswordUserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$UpdatePasswordModelCopyWithImpl<$Res>
    implements _$UpdatePasswordModelCopyWith<$Res> {
  __$UpdatePasswordModelCopyWithImpl(this._self, this._then);

  final _UpdatePasswordModel _self;
  final $Res Function(_UpdatePasswordModel) _then;

/// Create a copy of UpdatePasswordModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? user = null,}) {
  return _then(_UpdatePasswordModel(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UpdatePasswordUserModel,
  ));
}

/// Create a copy of UpdatePasswordModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdatePasswordUserModelCopyWith<$Res> get user {
  
  return $UpdatePasswordUserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$UpdatePasswordUserModel {

 String get name; String get email;
/// Create a copy of UpdatePasswordUserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdatePasswordUserModelCopyWith<UpdatePasswordUserModel> get copyWith => _$UpdatePasswordUserModelCopyWithImpl<UpdatePasswordUserModel>(this as UpdatePasswordUserModel, _$identity);

  /// Serializes this UpdatePasswordUserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdatePasswordUserModel&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email);

@override
String toString() {
  return 'UpdatePasswordUserModel(name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class $UpdatePasswordUserModelCopyWith<$Res>  {
  factory $UpdatePasswordUserModelCopyWith(UpdatePasswordUserModel value, $Res Function(UpdatePasswordUserModel) _then) = _$UpdatePasswordUserModelCopyWithImpl;
@useResult
$Res call({
 String name, String email
});




}
/// @nodoc
class _$UpdatePasswordUserModelCopyWithImpl<$Res>
    implements $UpdatePasswordUserModelCopyWith<$Res> {
  _$UpdatePasswordUserModelCopyWithImpl(this._self, this._then);

  final UpdatePasswordUserModel _self;
  final $Res Function(UpdatePasswordUserModel) _then;

/// Create a copy of UpdatePasswordUserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UpdatePasswordUserModel].
extension UpdatePasswordUserModelPatterns on UpdatePasswordUserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UpdatePasswordUserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdatePasswordUserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UpdatePasswordUserModel value)  $default,){
final _that = this;
switch (_that) {
case _UpdatePasswordUserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UpdatePasswordUserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UpdatePasswordUserModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String email)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UpdatePasswordUserModel() when $default != null:
return $default(_that.name,_that.email);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String email)  $default,) {final _that = this;
switch (_that) {
case _UpdatePasswordUserModel():
return $default(_that.name,_that.email);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String email)?  $default,) {final _that = this;
switch (_that) {
case _UpdatePasswordUserModel() when $default != null:
return $default(_that.name,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UpdatePasswordUserModel implements UpdatePasswordUserModel {
  const _UpdatePasswordUserModel({required this.name, required this.email});
  factory _UpdatePasswordUserModel.fromJson(Map<String, dynamic> json) => _$UpdatePasswordUserModelFromJson(json);

@override final  String name;
@override final  String email;

/// Create a copy of UpdatePasswordUserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdatePasswordUserModelCopyWith<_UpdatePasswordUserModel> get copyWith => __$UpdatePasswordUserModelCopyWithImpl<_UpdatePasswordUserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UpdatePasswordUserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdatePasswordUserModel&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email);

@override
String toString() {
  return 'UpdatePasswordUserModel(name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class _$UpdatePasswordUserModelCopyWith<$Res> implements $UpdatePasswordUserModelCopyWith<$Res> {
  factory _$UpdatePasswordUserModelCopyWith(_UpdatePasswordUserModel value, $Res Function(_UpdatePasswordUserModel) _then) = __$UpdatePasswordUserModelCopyWithImpl;
@override @useResult
$Res call({
 String name, String email
});




}
/// @nodoc
class __$UpdatePasswordUserModelCopyWithImpl<$Res>
    implements _$UpdatePasswordUserModelCopyWith<$Res> {
  __$UpdatePasswordUserModelCopyWithImpl(this._self, this._then);

  final _UpdatePasswordUserModel _self;
  final $Res Function(_UpdatePasswordUserModel) _then;

/// Create a copy of UpdatePasswordUserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,}) {
  return _then(_UpdatePasswordUserModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
