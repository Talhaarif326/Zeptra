// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'signup_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SignupResponseModel {

 String get status; int get statusCode; String get message; SignupDataModel get data;
/// Create a copy of SignupResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupResponseModelCopyWith<SignupResponseModel> get copyWith => _$SignupResponseModelCopyWithImpl<SignupResponseModel>(this as SignupResponseModel, _$identity);

  /// Serializes this SignupResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupResponseModel&&(identical(other.status, status) || other.status == status)&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,statusCode,message,data);

@override
String toString() {
  return 'SignupResponseModel(status: $status, statusCode: $statusCode, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class $SignupResponseModelCopyWith<$Res>  {
  factory $SignupResponseModelCopyWith(SignupResponseModel value, $Res Function(SignupResponseModel) _then) = _$SignupResponseModelCopyWithImpl;
@useResult
$Res call({
 String status, int statusCode, String message, SignupDataModel data
});


$SignupDataModelCopyWith<$Res> get data;

}
/// @nodoc
class _$SignupResponseModelCopyWithImpl<$Res>
    implements $SignupResponseModelCopyWith<$Res> {
  _$SignupResponseModelCopyWithImpl(this._self, this._then);

  final SignupResponseModel _self;
  final $Res Function(SignupResponseModel) _then;

/// Create a copy of SignupResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? statusCode = null,Object? message = null,Object? data = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SignupDataModel,
  ));
}
/// Create a copy of SignupResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignupDataModelCopyWith<$Res> get data {
  
  return $SignupDataModelCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [SignupResponseModel].
extension SignupResponseModelPatterns on SignupResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignupResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignupResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignupResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _SignupResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignupResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _SignupResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String status,  int statusCode,  String message,  SignupDataModel data)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignupResponseModel() when $default != null:
return $default(_that.status,_that.statusCode,_that.message,_that.data);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String status,  int statusCode,  String message,  SignupDataModel data)  $default,) {final _that = this;
switch (_that) {
case _SignupResponseModel():
return $default(_that.status,_that.statusCode,_that.message,_that.data);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String status,  int statusCode,  String message,  SignupDataModel data)?  $default,) {final _that = this;
switch (_that) {
case _SignupResponseModel() when $default != null:
return $default(_that.status,_that.statusCode,_that.message,_that.data);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignupResponseModel implements SignupResponseModel {
   _SignupResponseModel({required this.status, required this.statusCode, required this.message, required this.data});
  factory _SignupResponseModel.fromJson(Map<String, dynamic> json) => _$SignupResponseModelFromJson(json);

@override final  String status;
@override final  int statusCode;
@override final  String message;
@override final  SignupDataModel data;

/// Create a copy of SignupResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignupResponseModelCopyWith<_SignupResponseModel> get copyWith => __$SignupResponseModelCopyWithImpl<_SignupResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignupResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignupResponseModel&&(identical(other.status, status) || other.status == status)&&(identical(other.statusCode, statusCode) || other.statusCode == statusCode)&&(identical(other.message, message) || other.message == message)&&(identical(other.data, data) || other.data == data));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,status,statusCode,message,data);

@override
String toString() {
  return 'SignupResponseModel(status: $status, statusCode: $statusCode, message: $message, data: $data)';
}


}

/// @nodoc
abstract mixin class _$SignupResponseModelCopyWith<$Res> implements $SignupResponseModelCopyWith<$Res> {
  factory _$SignupResponseModelCopyWith(_SignupResponseModel value, $Res Function(_SignupResponseModel) _then) = __$SignupResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String status, int statusCode, String message, SignupDataModel data
});


@override $SignupDataModelCopyWith<$Res> get data;

}
/// @nodoc
class __$SignupResponseModelCopyWithImpl<$Res>
    implements _$SignupResponseModelCopyWith<$Res> {
  __$SignupResponseModelCopyWithImpl(this._self, this._then);

  final _SignupResponseModel _self;
  final $Res Function(_SignupResponseModel) _then;

/// Create a copy of SignupResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? statusCode = null,Object? message = null,Object? data = null,}) {
  return _then(_SignupResponseModel(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,statusCode: null == statusCode ? _self.statusCode : statusCode // ignore: cast_nullable_to_non_nullable
as int,message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as SignupDataModel,
  ));
}

/// Create a copy of SignupResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignupDataModelCopyWith<$Res> get data {
  
  return $SignupDataModelCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$SignupDataModel {

 String get token; SignupUserModel get user;
/// Create a copy of SignupDataModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupDataModelCopyWith<SignupDataModel> get copyWith => _$SignupDataModelCopyWithImpl<SignupDataModel>(this as SignupDataModel, _$identity);

  /// Serializes this SignupDataModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupDataModel&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,user);

@override
String toString() {
  return 'SignupDataModel(token: $token, user: $user)';
}


}

/// @nodoc
abstract mixin class $SignupDataModelCopyWith<$Res>  {
  factory $SignupDataModelCopyWith(SignupDataModel value, $Res Function(SignupDataModel) _then) = _$SignupDataModelCopyWithImpl;
@useResult
$Res call({
 String token, SignupUserModel user
});


$SignupUserModelCopyWith<$Res> get user;

}
/// @nodoc
class _$SignupDataModelCopyWithImpl<$Res>
    implements $SignupDataModelCopyWith<$Res> {
  _$SignupDataModelCopyWithImpl(this._self, this._then);

  final SignupDataModel _self;
  final $Res Function(SignupDataModel) _then;

/// Create a copy of SignupDataModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? token = null,Object? user = null,}) {
  return _then(_self.copyWith(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as SignupUserModel,
  ));
}
/// Create a copy of SignupDataModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignupUserModelCopyWith<$Res> get user {
  
  return $SignupUserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [SignupDataModel].
extension SignupDataModelPatterns on SignupDataModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignupDataModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignupDataModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignupDataModel value)  $default,){
final _that = this;
switch (_that) {
case _SignupDataModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignupDataModel value)?  $default,){
final _that = this;
switch (_that) {
case _SignupDataModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String token,  SignupUserModel user)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignupDataModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String token,  SignupUserModel user)  $default,) {final _that = this;
switch (_that) {
case _SignupDataModel():
return $default(_that.token,_that.user);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String token,  SignupUserModel user)?  $default,) {final _that = this;
switch (_that) {
case _SignupDataModel() when $default != null:
return $default(_that.token,_that.user);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignupDataModel implements SignupDataModel {
  const _SignupDataModel({required this.token, required this.user});
  factory _SignupDataModel.fromJson(Map<String, dynamic> json) => _$SignupDataModelFromJson(json);

@override final  String token;
@override final  SignupUserModel user;

/// Create a copy of SignupDataModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignupDataModelCopyWith<_SignupDataModel> get copyWith => __$SignupDataModelCopyWithImpl<_SignupDataModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignupDataModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignupDataModel&&(identical(other.token, token) || other.token == token)&&(identical(other.user, user) || other.user == user));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,token,user);

@override
String toString() {
  return 'SignupDataModel(token: $token, user: $user)';
}


}

/// @nodoc
abstract mixin class _$SignupDataModelCopyWith<$Res> implements $SignupDataModelCopyWith<$Res> {
  factory _$SignupDataModelCopyWith(_SignupDataModel value, $Res Function(_SignupDataModel) _then) = __$SignupDataModelCopyWithImpl;
@override @useResult
$Res call({
 String token, SignupUserModel user
});


@override $SignupUserModelCopyWith<$Res> get user;

}
/// @nodoc
class __$SignupDataModelCopyWithImpl<$Res>
    implements _$SignupDataModelCopyWith<$Res> {
  __$SignupDataModelCopyWithImpl(this._self, this._then);

  final _SignupDataModel _self;
  final $Res Function(_SignupDataModel) _then;

/// Create a copy of SignupDataModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? token = null,Object? user = null,}) {
  return _then(_SignupDataModel(
token: null == token ? _self.token : token // ignore: cast_nullable_to_non_nullable
as String,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as SignupUserModel,
  ));
}

/// Create a copy of SignupDataModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$SignupUserModelCopyWith<$Res> get user {
  
  return $SignupUserModelCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$SignupUserModel {

 String get name; String get email;
/// Create a copy of SignupUserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignupUserModelCopyWith<SignupUserModel> get copyWith => _$SignupUserModelCopyWithImpl<SignupUserModel>(this as SignupUserModel, _$identity);

  /// Serializes this SignupUserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignupUserModel&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email);

@override
String toString() {
  return 'SignupUserModel(name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class $SignupUserModelCopyWith<$Res>  {
  factory $SignupUserModelCopyWith(SignupUserModel value, $Res Function(SignupUserModel) _then) = _$SignupUserModelCopyWithImpl;
@useResult
$Res call({
 String name, String email
});




}
/// @nodoc
class _$SignupUserModelCopyWithImpl<$Res>
    implements $SignupUserModelCopyWith<$Res> {
  _$SignupUserModelCopyWithImpl(this._self, this._then);

  final SignupUserModel _self;
  final $Res Function(SignupUserModel) _then;

/// Create a copy of SignupUserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? email = null,}) {
  return _then(_self.copyWith(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SignupUserModel].
extension SignupUserModelPatterns on SignupUserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignupUserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignupUserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignupUserModel value)  $default,){
final _that = this;
switch (_that) {
case _SignupUserModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignupUserModel value)?  $default,){
final _that = this;
switch (_that) {
case _SignupUserModel() when $default != null:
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
case _SignupUserModel() when $default != null:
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
case _SignupUserModel():
return $default(_that.name,_that.email);case _:
  throw StateError('Unexpected subclass');

}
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
case _SignupUserModel() when $default != null:
return $default(_that.name,_that.email);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SignupUserModel implements SignupUserModel {
  const _SignupUserModel({required this.name, required this.email});
  factory _SignupUserModel.fromJson(Map<String, dynamic> json) => _$SignupUserModelFromJson(json);

@override final  String name;
@override final  String email;

/// Create a copy of SignupUserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignupUserModelCopyWith<_SignupUserModel> get copyWith => __$SignupUserModelCopyWithImpl<_SignupUserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SignupUserModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignupUserModel&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,name,email);

@override
String toString() {
  return 'SignupUserModel(name: $name, email: $email)';
}


}

/// @nodoc
abstract mixin class _$SignupUserModelCopyWith<$Res> implements $SignupUserModelCopyWith<$Res> {
  factory _$SignupUserModelCopyWith(_SignupUserModel value, $Res Function(_SignupUserModel) _then) = __$SignupUserModelCopyWithImpl;
@override @useResult
$Res call({
 String name, String email
});




}
/// @nodoc
class __$SignupUserModelCopyWithImpl<$Res>
    implements _$SignupUserModelCopyWith<$Res> {
  __$SignupUserModelCopyWithImpl(this._self, this._then);

  final _SignupUserModel _self;
  final $Res Function(_SignupUserModel) _then;

/// Create a copy of SignupUserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? email = null,}) {
  return _then(_SignupUserModel(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
