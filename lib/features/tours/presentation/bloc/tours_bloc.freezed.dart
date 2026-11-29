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





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToursEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ToursEvent()';
}


}

/// @nodoc
class $ToursEventCopyWith<$Res>  {
$ToursEventCopyWith(ToursEvent _, $Res Function(ToursEvent) __);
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  getAllTours,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GetAllTours() when getAllTours != null:
return getAllTours();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  getAllTours,}) {final _that = this;
switch (_that) {
case _GetAllTours():
return getAllTours();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  getAllTours,}) {final _that = this;
switch (_that) {
case _GetAllTours() when getAllTours != null:
return getAllTours();case _:
  return null;

}
}

}

/// @nodoc


class _GetAllTours implements ToursEvent {
  const _GetAllTours();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetAllTours);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ToursEvent.getAllTours()';
}


}




/// @nodoc
mixin _$ToursState {

 List<TourEntity> get tours; bool get isLoading; String? get error;
/// Create a copy of ToursState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToursStateCopyWith<ToursState> get copyWith => _$ToursStateCopyWithImpl<ToursState>(this as ToursState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ToursState&&const DeepCollectionEquality().equals(other.tours, tours)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(tours),isLoading,error);

@override
String toString() {
  return 'ToursState(tours: $tours, isLoading: $isLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class $ToursStateCopyWith<$Res>  {
  factory $ToursStateCopyWith(ToursState value, $Res Function(ToursState) _then) = _$ToursStateCopyWithImpl;
@useResult
$Res call({
 List<TourEntity> tours, bool isLoading, String? error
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
@pragma('vm:prefer-inline') @override $Res call({Object? tours = null,Object? isLoading = null,Object? error = freezed,}) {
  return _then(_self.copyWith(
tours: null == tours ? _self.tours : tours // ignore: cast_nullable_to_non_nullable
as List<TourEntity>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<TourEntity> tours,  bool isLoading,  String? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ToursState() when $default != null:
return $default(_that.tours,_that.isLoading,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<TourEntity> tours,  bool isLoading,  String? error)  $default,) {final _that = this;
switch (_that) {
case _ToursState():
return $default(_that.tours,_that.isLoading,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<TourEntity> tours,  bool isLoading,  String? error)?  $default,) {final _that = this;
switch (_that) {
case _ToursState() when $default != null:
return $default(_that.tours,_that.isLoading,_that.error);case _:
  return null;

}
}

}

/// @nodoc


class _ToursState implements ToursState {
  const _ToursState({final  List<TourEntity> tours = const [], this.isLoading = true, this.error = null}): _tours = tours;
  

 final  List<TourEntity> _tours;
@override@JsonKey() List<TourEntity> get tours {
  if (_tours is EqualUnmodifiableListView) return _tours;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tours);
}

@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  String? error;

/// Create a copy of ToursState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToursStateCopyWith<_ToursState> get copyWith => __$ToursStateCopyWithImpl<_ToursState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ToursState&&const DeepCollectionEquality().equals(other._tours, _tours)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_tours),isLoading,error);

@override
String toString() {
  return 'ToursState(tours: $tours, isLoading: $isLoading, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ToursStateCopyWith<$Res> implements $ToursStateCopyWith<$Res> {
  factory _$ToursStateCopyWith(_ToursState value, $Res Function(_ToursState) _then) = __$ToursStateCopyWithImpl;
@override @useResult
$Res call({
 List<TourEntity> tours, bool isLoading, String? error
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
@override @pragma('vm:prefer-inline') $Res call({Object? tours = null,Object? isLoading = null,Object? error = freezed,}) {
  return _then(_ToursState(
tours: null == tours ? _self._tours : tours // ignore: cast_nullable_to_non_nullable
as List<TourEntity>,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
