// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'booking_list_item_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BookingListItemModel {

// The list endpoint populates tourId with a tour object. Confirmation returns an ID.
@JsonKey(name: 'tourId') BookedTourModel get tour; String get userId; DateTime get createdAt;
/// Create a copy of BookingListItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookingListItemModelCopyWith<BookingListItemModel> get copyWith => _$BookingListItemModelCopyWithImpl<BookingListItemModel>(this as BookingListItemModel, _$identity);

  /// Serializes this BookingListItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookingListItemModel&&(identical(other.tour, tour) || other.tour == tour)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tour,userId,createdAt);

@override
String toString() {
  return 'BookingListItemModel(tour: $tour, userId: $userId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class $BookingListItemModelCopyWith<$Res>  {
  factory $BookingListItemModelCopyWith(BookingListItemModel value, $Res Function(BookingListItemModel) _then) = _$BookingListItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'tourId') BookedTourModel tour, String userId, DateTime createdAt
});


$BookedTourModelCopyWith<$Res> get tour;

}
/// @nodoc
class _$BookingListItemModelCopyWithImpl<$Res>
    implements $BookingListItemModelCopyWith<$Res> {
  _$BookingListItemModelCopyWithImpl(this._self, this._then);

  final BookingListItemModel _self;
  final $Res Function(BookingListItemModel) _then;

/// Create a copy of BookingListItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? tour = null,Object? userId = null,Object? createdAt = null,}) {
  return _then(_self.copyWith(
tour: null == tour ? _self.tour : tour // ignore: cast_nullable_to_non_nullable
as BookedTourModel,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}
/// Create a copy of BookingListItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookedTourModelCopyWith<$Res> get tour {
  
  return $BookedTourModelCopyWith<$Res>(_self.tour, (value) {
    return _then(_self.copyWith(tour: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookingListItemModel].
extension BookingListItemModelPatterns on BookingListItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookingListItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookingListItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookingListItemModel value)  $default,){
final _that = this;
switch (_that) {
case _BookingListItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookingListItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookingListItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'tourId')  BookedTourModel tour,  String userId,  DateTime createdAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookingListItemModel() when $default != null:
return $default(_that.tour,_that.userId,_that.createdAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'tourId')  BookedTourModel tour,  String userId,  DateTime createdAt)  $default,) {final _that = this;
switch (_that) {
case _BookingListItemModel():
return $default(_that.tour,_that.userId,_that.createdAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'tourId')  BookedTourModel tour,  String userId,  DateTime createdAt)?  $default,) {final _that = this;
switch (_that) {
case _BookingListItemModel() when $default != null:
return $default(_that.tour,_that.userId,_that.createdAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookingListItemModel implements BookingListItemModel {
  const _BookingListItemModel({@JsonKey(name: 'tourId') required this.tour, required this.userId, required this.createdAt});
  factory _BookingListItemModel.fromJson(Map<String, dynamic> json) => _$BookingListItemModelFromJson(json);

// The list endpoint populates tourId with a tour object. Confirmation returns an ID.
@override@JsonKey(name: 'tourId') final  BookedTourModel tour;
@override final  String userId;
@override final  DateTime createdAt;

/// Create a copy of BookingListItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookingListItemModelCopyWith<_BookingListItemModel> get copyWith => __$BookingListItemModelCopyWithImpl<_BookingListItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookingListItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookingListItemModel&&(identical(other.tour, tour) || other.tour == tour)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,tour,userId,createdAt);

@override
String toString() {
  return 'BookingListItemModel(tour: $tour, userId: $userId, createdAt: $createdAt)';
}


}

/// @nodoc
abstract mixin class _$BookingListItemModelCopyWith<$Res> implements $BookingListItemModelCopyWith<$Res> {
  factory _$BookingListItemModelCopyWith(_BookingListItemModel value, $Res Function(_BookingListItemModel) _then) = __$BookingListItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'tourId') BookedTourModel tour, String userId, DateTime createdAt
});


@override $BookedTourModelCopyWith<$Res> get tour;

}
/// @nodoc
class __$BookingListItemModelCopyWithImpl<$Res>
    implements _$BookingListItemModelCopyWith<$Res> {
  __$BookingListItemModelCopyWithImpl(this._self, this._then);

  final _BookingListItemModel _self;
  final $Res Function(_BookingListItemModel) _then;

/// Create a copy of BookingListItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? tour = null,Object? userId = null,Object? createdAt = null,}) {
  return _then(_BookingListItemModel(
tour: null == tour ? _self.tour : tour // ignore: cast_nullable_to_non_nullable
as BookedTourModel,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

/// Create a copy of BookingListItemModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$BookedTourModelCopyWith<$Res> get tour {
  
  return $BookedTourModelCopyWith<$Res>(_self.tour, (value) {
    return _then(_self.copyWith(tour: value));
  });
}
}


/// @nodoc
mixin _$BookedTourModel {

@JsonKey(name: '_id') String get id; String get name; StartLocationModel get startLocation; String get imageCover;
/// Create a copy of BookedTourModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BookedTourModelCopyWith<BookedTourModel> get copyWith => _$BookedTourModelCopyWithImpl<BookedTourModel>(this as BookedTourModel, _$identity);

  /// Serializes this BookedTourModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BookedTourModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.startLocation, startLocation) || other.startLocation == startLocation)&&(identical(other.imageCover, imageCover) || other.imageCover == imageCover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,startLocation,imageCover);

@override
String toString() {
  return 'BookedTourModel(id: $id, name: $name, startLocation: $startLocation, imageCover: $imageCover)';
}


}

/// @nodoc
abstract mixin class $BookedTourModelCopyWith<$Res>  {
  factory $BookedTourModelCopyWith(BookedTourModel value, $Res Function(BookedTourModel) _then) = _$BookedTourModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, String name, StartLocationModel startLocation, String imageCover
});


$StartLocationModelCopyWith<$Res> get startLocation;

}
/// @nodoc
class _$BookedTourModelCopyWithImpl<$Res>
    implements $BookedTourModelCopyWith<$Res> {
  _$BookedTourModelCopyWithImpl(this._self, this._then);

  final BookedTourModel _self;
  final $Res Function(BookedTourModel) _then;

/// Create a copy of BookedTourModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? startLocation = null,Object? imageCover = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startLocation: null == startLocation ? _self.startLocation : startLocation // ignore: cast_nullable_to_non_nullable
as StartLocationModel,imageCover: null == imageCover ? _self.imageCover : imageCover // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of BookedTourModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StartLocationModelCopyWith<$Res> get startLocation {
  
  return $StartLocationModelCopyWith<$Res>(_self.startLocation, (value) {
    return _then(_self.copyWith(startLocation: value));
  });
}
}


/// Adds pattern-matching-related methods to [BookedTourModel].
extension BookedTourModelPatterns on BookedTourModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BookedTourModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BookedTourModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BookedTourModel value)  $default,){
final _that = this;
switch (_that) {
case _BookedTourModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BookedTourModel value)?  $default,){
final _that = this;
switch (_that) {
case _BookedTourModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String name,  StartLocationModel startLocation,  String imageCover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BookedTourModel() when $default != null:
return $default(_that.id,_that.name,_that.startLocation,_that.imageCover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String name,  StartLocationModel startLocation,  String imageCover)  $default,) {final _that = this;
switch (_that) {
case _BookedTourModel():
return $default(_that.id,_that.name,_that.startLocation,_that.imageCover);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  String name,  StartLocationModel startLocation,  String imageCover)?  $default,) {final _that = this;
switch (_that) {
case _BookedTourModel() when $default != null:
return $default(_that.id,_that.name,_that.startLocation,_that.imageCover);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _BookedTourModel implements BookedTourModel {
  const _BookedTourModel({@JsonKey(name: '_id') required this.id, required this.name, required this.startLocation, required this.imageCover});
  factory _BookedTourModel.fromJson(Map<String, dynamic> json) => _$BookedTourModelFromJson(json);

@override@JsonKey(name: '_id') final  String id;
@override final  String name;
@override final  StartLocationModel startLocation;
@override final  String imageCover;

/// Create a copy of BookedTourModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BookedTourModelCopyWith<_BookedTourModel> get copyWith => __$BookedTourModelCopyWithImpl<_BookedTourModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BookedTourModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _BookedTourModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.startLocation, startLocation) || other.startLocation == startLocation)&&(identical(other.imageCover, imageCover) || other.imageCover == imageCover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,startLocation,imageCover);

@override
String toString() {
  return 'BookedTourModel(id: $id, name: $name, startLocation: $startLocation, imageCover: $imageCover)';
}


}

/// @nodoc
abstract mixin class _$BookedTourModelCopyWith<$Res> implements $BookedTourModelCopyWith<$Res> {
  factory _$BookedTourModelCopyWith(_BookedTourModel value, $Res Function(_BookedTourModel) _then) = __$BookedTourModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, String name, StartLocationModel startLocation, String imageCover
});


@override $StartLocationModelCopyWith<$Res> get startLocation;

}
/// @nodoc
class __$BookedTourModelCopyWithImpl<$Res>
    implements _$BookedTourModelCopyWith<$Res> {
  __$BookedTourModelCopyWithImpl(this._self, this._then);

  final _BookedTourModel _self;
  final $Res Function(_BookedTourModel) _then;

/// Create a copy of BookedTourModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? startLocation = null,Object? imageCover = null,}) {
  return _then(_BookedTourModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,startLocation: null == startLocation ? _self.startLocation : startLocation // ignore: cast_nullable_to_non_nullable
as StartLocationModel,imageCover: null == imageCover ? _self.imageCover : imageCover // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of BookedTourModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StartLocationModelCopyWith<$Res> get startLocation {
  
  return $StartLocationModelCopyWith<$Res>(_self.startLocation, (value) {
    return _then(_self.copyWith(startLocation: value));
  });
}
}

// dart format on
