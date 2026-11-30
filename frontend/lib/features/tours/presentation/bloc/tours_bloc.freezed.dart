// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tours_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ToursEvent {

 String? get sort; String? get price; String? get difficulty; String? get name;
/// Create a copy of ToursEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToursEventCopyWith<ToursEvent> get copyWith => _$ToursEventCopyWithImpl<ToursEvent>(this as ToursEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToursEvent&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.price, price) || other.price == price)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,sort,price,difficulty,name);

@override
String toString() {
  return 'ToursEvent(sort: $sort, price: $price, difficulty: $difficulty, name: $name)';
}


}

/// @nodoc
abstract mixin class $ToursEventCopyWith<$Res>  {
  factory $ToursEventCopyWith(ToursEvent value, $Res Function(ToursEvent) _then) = _$ToursEventCopyWithImpl;
@useResult
$Res call({
 String? sort, String? price, String? difficulty, String? name
});




}
/// @nodoc
class _$ToursEventCopyWithImpl<$Res>
    implements $ToursEventCopyWith<$Res> {
  _$ToursEventCopyWithImpl(this._self, this._then);

  final ToursEvent _self;
  final $Res Function(ToursEvent) _then;

/// Create a copy of ToursEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sort = freezed,Object? price = freezed,Object? difficulty = freezed,Object? name = freezed,}) {
  return _then(_self.copyWith(
sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ToursEvent].
extension ToursEventPatterns on ToursEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _GetAllTours value)?  getAllTours,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GetAllTours() when getAllTours != null:
return getAllTours(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _GetAllTours value)  getAllTours,}){
final _that = this;
switch (_that) {
case _GetAllTours():
return getAllTours(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _GetAllTours value)?  getAllTours,}){
final _that = this;
switch (_that) {
case _GetAllTours() when getAllTours != null:
return getAllTours(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String? sort,  String? price,  String? difficulty,  String? name)?  getAllTours,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetAllTours() when getAllTours != null:
return getAllTours(_that.sort,_that.price,_that.difficulty,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String? sort,  String? price,  String? difficulty,  String? name)  getAllTours,}) {final _that = this;
switch (_that) {
case _GetAllTours():
return getAllTours(_that.sort,_that.price,_that.difficulty,_that.name);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String? sort,  String? price,  String? difficulty,  String? name)?  getAllTours,}) {final _that = this;
switch (_that) {
case _GetAllTours() when getAllTours != null:
return getAllTours(_that.sort,_that.price,_that.difficulty,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _GetAllTours implements ToursEvent {
  const _GetAllTours({this.sort, this.price, this.difficulty, this.name});
  

@override final  String? sort;
@override final  String? price;
@override final  String? difficulty;
@override final  String? name;

/// Create a copy of ToursEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetAllToursCopyWith<_GetAllTours> get copyWith => __$GetAllToursCopyWithImpl<_GetAllTours>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetAllTours&&(identical(other.sort, sort) || other.sort == sort)&&(identical(other.price, price) || other.price == price)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,sort,price,difficulty,name);

@override
String toString() {
  return 'ToursEvent.getAllTours(sort: $sort, price: $price, difficulty: $difficulty, name: $name)';
}


}

/// @nodoc
abstract mixin class _$GetAllToursCopyWith<$Res> implements $ToursEventCopyWith<$Res> {
  factory _$GetAllToursCopyWith(_GetAllTours value, $Res Function(_GetAllTours) _then) = __$GetAllToursCopyWithImpl;
@override @useResult
$Res call({
 String? sort, String? price, String? difficulty, String? name
});




}
/// @nodoc
class __$GetAllToursCopyWithImpl<$Res>
    implements _$GetAllToursCopyWith<$Res> {
  __$GetAllToursCopyWithImpl(this._self, this._then);

  final _GetAllTours _self;
  final $Res Function(_GetAllTours) _then;

/// Create a copy of ToursEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sort = freezed,Object? price = freezed,Object? difficulty = freezed,Object? name = freezed,}) {
  return _then(_GetAllTours(
sort: freezed == sort ? _self.sort : sort // ignore: cast_nullable_to_non_nullable
as String?,price: freezed == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as String?,difficulty: freezed == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
mixin _$ToursState {

 List<TourEntity> get tours; ApiStatus get status; String? get error;
/// Create a copy of ToursState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToursStateCopyWith<ToursState> get copyWith => _$ToursStateCopyWithImpl<ToursState>(this as ToursState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToursState&&const DeepCollectionEquality().equals(other.tours, tours)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(tours),status,error);

@override
String toString() {
  return 'ToursState(tours: $tours, status: $status, error: $error)';
}


}

/// @nodoc
abstract mixin class $ToursStateCopyWith<$Res>  {
  factory $ToursStateCopyWith(ToursState value, $Res Function(ToursState) _then) = _$ToursStateCopyWithImpl;
@useResult
$Res call({
 List<TourEntity> tours, ApiStatus status, String? error
});




}
/// @nodoc
class _$ToursStateCopyWithImpl<$Res>
    implements $ToursStateCopyWith<$Res> {
  _$ToursStateCopyWithImpl(this._self, this._then);

  final ToursState _self;
  final $Res Function(ToursState) _then;

/// Create a copy of ToursState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tours = null,Object? status = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
tours: null == tours ? _self.tours : tours // ignore: cast_nullable_to_non_nullable
as List<TourEntity>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ToursState].
extension ToursStatePatterns on ToursState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ToursState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ToursState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ToursState value)  $default,){
final _that = this;
switch (_that) {
case _ToursState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ToursState value)?  $default,){
final _that = this;
switch (_that) {
case _ToursState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TourEntity> tours,  ApiStatus status,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ToursState() when $default != null:
return $default(_that.tours,_that.status,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TourEntity> tours,  ApiStatus status,  String? error)  $default,) {final _that = this;
switch (_that) {
case _ToursState():
return $default(_that.tours,_that.status,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TourEntity> tours,  ApiStatus status,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ToursState() when $default != null:
return $default(_that.tours,_that.status,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ToursState implements ToursState {
  const _ToursState({final  List<TourEntity> tours = const [], this.status = ApiStatus.loading, this.error = null}): _tours = tours;
  

 final  List<TourEntity> _tours;
@override@JsonKey() List<TourEntity> get tours {
  if (_tours is EqualUnmodifiableListView) return _tours;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tours);
}

@override@JsonKey() final  ApiStatus status;
@override@JsonKey() final  String? error;

/// Create a copy of ToursState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToursStateCopyWith<_ToursState> get copyWith => __$ToursStateCopyWithImpl<_ToursState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToursState&&const DeepCollectionEquality().equals(other._tours, _tours)&&(identical(other.status, status) || other.status == status)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tours),status,error);

@override
String toString() {
  return 'ToursState(tours: $tours, status: $status, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ToursStateCopyWith<$Res> implements $ToursStateCopyWith<$Res> {
  factory _$ToursStateCopyWith(_ToursState value, $Res Function(_ToursState) _then) = __$ToursStateCopyWithImpl;
@override @useResult
$Res call({
 List<TourEntity> tours, ApiStatus status, String? error
});




}
/// @nodoc
class __$ToursStateCopyWithImpl<$Res>
    implements _$ToursStateCopyWith<$Res> {
  __$ToursStateCopyWithImpl(this._self, this._then);

  final _ToursState _self;
  final $Res Function(_ToursState) _then;

/// Create a copy of ToursState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tours = null,Object? status = null,Object? error = freezed,}) {
  return _then(_ToursState(
tours: null == tours ? _self._tours : tours // ignore: cast_nullable_to_non_nullable
as List<TourEntity>,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
