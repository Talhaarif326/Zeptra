// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reset_password_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ResetPasswordResponseModel {

 String get token; ResetPasswordUserModel get user;
/// Create a copy of ResetPasswordResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetPasswordResponseModelCopyWith<ResetPasswordResponseModel> get copyWith => _$ResetPasswordResponseModelCopyWithImpl<ResetPasswordResponseModel>(this as ResetPasswordResponseModel, _$identity);

  /// Serializes this ResetPasswordResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetPasswordResponseModel&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,user);

@override
String toString() {
  return 'ResetPasswordResponseModel(token: $token, user: $user)';
}


}

/// @nodoc
abstract mixin class $ResetPasswordResponseModelCopyWith<$Res>  {
  factory $ResetPasswordResponseModelCopyWith(ResetPasswordResponseModel value, $Res Function(ResetPasswordResponseModel) _then) = _$ResetPasswordResponseModelCopyWithImpl;
@useResult
$Res call({
 String token, ResetPasswordUserModel user
});


$ResetPasswordUserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$ResetPasswordResponseModelCopyWithImpl<$Res>
    implements $ResetPasswordResponseModelCopyWith<$Res> {
  _$ResetPasswordResponseModelCopyWithImpl(this._self, this._then);

  final ResetPasswordResponseModel _self;
  final $Res Function(ResetPasswordResponseModel) _then;

/// Create a copy of ResetPasswordResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? user = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as ResetPasswordUserModel,
  ));
}
/// Create a copy of ResetPasswordResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResetPasswordUserModelCopyWith<$Res> get user {
  
  return $ResetPasswordUserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [ResetPasswordResponseModel].
extension ResetPasswordResponseModelPatterns on ResetPasswordResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetPasswordResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetPasswordResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetPasswordResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetPasswordResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  ResetPasswordUserModel user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ResetPasswordResponseModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  ResetPasswordUserModel user)  $default,) {final _that = this;
switch (_that) {
case _ResetPasswordResponseModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  ResetPasswordUserModel user)?  $default,) {final _that = this;
switch (_that) {
case _ResetPasswordResponseModel() when $default != null:
return $default(_that.token,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResetPasswordResponseModel implements ResetPasswordResponseModel {
  const _ResetPasswordResponseModel({required this.token, required this.user});
  factory _ResetPasswordResponseModel.fromJson(Map<String, dynamic> json) => _$ResetPasswordResponseModelFromJson(json);

@override final  String token;
@override final  ResetPasswordUserModel user;

/// Create a copy of ResetPasswordResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetPasswordResponseModelCopyWith<_ResetPasswordResponseModel> get copyWith => __$ResetPasswordResponseModelCopyWithImpl<_ResetPasswordResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResetPasswordResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetPasswordResponseModel&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,user);

@override
String toString() {
  return 'ResetPasswordResponseModel(token: $token, user: $user)';
}


}

/// @nodoc
abstract mixin class _$ResetPasswordResponseModelCopyWith<$Res> implements $ResetPasswordResponseModelCopyWith<$Res> {
  factory _$ResetPasswordResponseModelCopyWith(_ResetPasswordResponseModel value, $Res Function(_ResetPasswordResponseModel) _then) = __$ResetPasswordResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String token, ResetPasswordUserModel user
});


@override $ResetPasswordUserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$ResetPasswordResponseModelCopyWithImpl<$Res>
    implements _$ResetPasswordResponseModelCopyWith<$Res> {
  __$ResetPasswordResponseModelCopyWithImpl(this._self, this._then);

  final _ResetPasswordResponseModel _self;
  final $Res Function(_ResetPasswordResponseModel) _then;

/// Create a copy of ResetPasswordResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? user = null,}) {
  return _then(_ResetPasswordResponseModel(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as ResetPasswordUserModel,
  ));
}

/// Create a copy of ResetPasswordResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ResetPasswordUserModelCopyWith<$Res> get user {
  
  return $ResetPasswordUserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$ResetPasswordUserModel {

 String get name; String get email;
/// Create a copy of ResetPasswordUserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ResetPasswordUserModelCopyWith<ResetPasswordUserModel> get copyWith => _$ResetPasswordUserModelCopyWithImpl<ResetPasswordUserModel>(this as ResetPasswordUserModel, _$identity);

  /// Serializes this ResetPasswordUserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ResetPasswordUserModel&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email);

@override
String toString() {
  return 'ResetPasswordUserModel(name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class $ResetPasswordUserModelCopyWith<$Res>  {
  factory $ResetPasswordUserModelCopyWith(ResetPasswordUserModel value, $Res Function(ResetPasswordUserModel) _then) = _$ResetPasswordUserModelCopyWithImpl;
@useResult
$Res call({
 String name, String email
});




}
/// @nodoc
class _$ResetPasswordUserModelCopyWithImpl<$Res>
    implements $ResetPasswordUserModelCopyWith<$Res> {
  _$ResetPasswordUserModelCopyWithImpl(this._self, this._then);

  final ResetPasswordUserModel _self;
  final $Res Function(ResetPasswordUserModel) _then;

/// Create a copy of ResetPasswordUserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ResetPasswordUserModel].
extension ResetPasswordUserModelPatterns on ResetPasswordUserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ResetPasswordUserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ResetPasswordUserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ResetPasswordUserModel value)  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordUserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ResetPasswordUserModel value)?  $default,){
final _that = this;
switch (_that) {
case _ResetPasswordUserModel() when $default != null:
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
case _ResetPasswordUserModel() when $default != null:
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
case _ResetPasswordUserModel():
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
case _ResetPasswordUserModel() when $default != null:
return $default(_that.name,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ResetPasswordUserModel implements ResetPasswordUserModel {
   _ResetPasswordUserModel({required this.name, required this.email});
  factory _ResetPasswordUserModel.fromJson(Map<String, dynamic> json) => _$ResetPasswordUserModelFromJson(json);

@override final  String name;
@override final  String email;

/// Create a copy of ResetPasswordUserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ResetPasswordUserModelCopyWith<_ResetPasswordUserModel> get copyWith => __$ResetPasswordUserModelCopyWithImpl<_ResetPasswordUserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ResetPasswordUserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ResetPasswordUserModel&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email);

@override
String toString() {
  return 'ResetPasswordUserModel(name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class _$ResetPasswordUserModelCopyWith<$Res> implements $ResetPasswordUserModelCopyWith<$Res> {
  factory _$ResetPasswordUserModelCopyWith(_ResetPasswordUserModel value, $Res Function(_ResetPasswordUserModel) _then) = __$ResetPasswordUserModelCopyWithImpl;
@override @useResult
$Res call({
 String name, String email
});




}
/// @nodoc
class __$ResetPasswordUserModelCopyWithImpl<$Res>
    implements _$ResetPasswordUserModelCopyWith<$Res> {
  __$ResetPasswordUserModelCopyWithImpl(this._self, this._then);

  final _ResetPasswordUserModel _self;
  final $Res Function(_ResetPasswordUserModel) _then;

/// Create a copy of ResetPasswordUserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,}) {
  return _then(_ResetPasswordUserModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
