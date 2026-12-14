// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tour_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TourModel {

// Map the backend document key to the Dart-facing id property.
@JsonKey(name: '_id') String get id; String get name;// Optional backend fields remain null when absent from a response.
 int? get duration; int? get maxGroupSize; String get difficulty; double? get ratingsAverage; int? get ratingsQuantity; double get price; String get summary; String? get description; String get imageCover; List<String>? get images; List<DateTime>? get startDates;// The backend currently populates each guide as a JSON object.
 List<Map<String, dynamic>>? get guides; StartLocationModel? get startLocation; List<TourLocation>? get locations;
/// Create a copy of TourModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TourModelCopyWith<TourModel> get copyWith => _$TourModelCopyWithImpl<TourModel>(this as TourModel, _$identity);

  /// Serializes this TourModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TourModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.maxGroupSize, maxGroupSize) || other.maxGroupSize == maxGroupSize)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.ratingsAverage, ratingsAverage) || other.ratingsAverage == ratingsAverage)&&(identical(other.ratingsQuantity, ratingsQuantity) || other.ratingsQuantity == ratingsQuantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageCover, imageCover) || other.imageCover == imageCover)&&const DeepCollectionEquality().equals(other.images, images)&&const DeepCollectionEquality().equals(other.startDates, startDates)&&const DeepCollectionEquality().equals(other.guides, guides)&&(identical(other.startLocation, startLocation) || other.startLocation == startLocation)&&const DeepCollectionEquality().equals(other.locations, locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,duration,maxGroupSize,difficulty,ratingsAverage,ratingsQuantity,price,summary,description,imageCover,const DeepCollectionEquality().hash(images),const DeepCollectionEquality().hash(startDates),const DeepCollectionEquality().hash(guides),startLocation,const DeepCollectionEquality().hash(locations));

@override
String toString() {
  return 'TourModel(id: $id, name: $name, duration: $duration, maxGroupSize: $maxGroupSize, difficulty: $difficulty, ratingsAverage: $ratingsAverage, ratingsQuantity: $ratingsQuantity, price: $price, summary: $summary, description: $description, imageCover: $imageCover, images: $images, startDates: $startDates, guides: $guides, startLocation: $startLocation, locations: $locations)';
}


}

/// @nodoc
abstract mixin class $TourModelCopyWith<$Res>  {
  factory $TourModelCopyWith(TourModel value, $Res Function(TourModel) _then) = _$TourModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, String name, int? duration, int? maxGroupSize, String difficulty, double? ratingsAverage, int? ratingsQuantity, double price, String summary, String? description, String imageCover, List<String>? images, List<DateTime>? startDates, List<Map<String, dynamic>>? guides, StartLocationModel? startLocation, List<TourLocation>? locations
});


$StartLocationModelCopyWith<$Res>? get startLocation;

}
/// @nodoc
class _$TourModelCopyWithImpl<$Res>
    implements $TourModelCopyWith<$Res> {
  _$TourModelCopyWithImpl(this._self, this._then);

  final TourModel _self;
  final $Res Function(TourModel) _then;

/// Create a copy of TourModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? duration = freezed,Object? maxGroupSize = freezed,Object? difficulty = null,Object? ratingsAverage = freezed,Object? ratingsQuantity = freezed,Object? price = null,Object? summary = null,Object? description = freezed,Object? imageCover = null,Object? images = freezed,Object? startDates = freezed,Object? guides = freezed,Object? startLocation = freezed,Object? locations = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int?,maxGroupSize: freezed == maxGroupSize ? _self.maxGroupSize : maxGroupSize // ignore: cast_nullable_to_non_nullable
as int?,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,ratingsAverage: freezed == ratingsAverage ? _self.ratingsAverage : ratingsAverage // ignore: cast_nullable_to_non_nullable
as double?,ratingsQuantity: freezed == ratingsQuantity ? _self.ratingsQuantity : ratingsQuantity // ignore: cast_nullable_to_non_nullable
as int?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageCover: null == imageCover ? _self.imageCover : imageCover // ignore: cast_nullable_to_non_nullable
as String,images: freezed == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>?,startDates: freezed == startDates ? _self.startDates : startDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>?,guides: freezed == guides ? _self.guides : guides // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,startLocation: freezed == startLocation ? _self.startLocation : startLocation // ignore: cast_nullable_to_non_nullable
as StartLocationModel?,locations: freezed == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<TourLocation>?,
  ));
}
/// Create a copy of TourModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StartLocationModelCopyWith<$Res>? get startLocation {
    if (_self.startLocation == null) {
    return null;
  }

  return $StartLocationModelCopyWith<$Res>(_self.startLocation!, (value) {
    return _then(_self.copyWith(startLocation: value));
  });
}
}


/// Adds pattern-matching-related methods to [TourModel].
extension TourModelPatterns on TourModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TourModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TourModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TourModel value)  $default,){
final _that = this;
switch (_that) {
case _TourModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TourModel value)?  $default,){
final _that = this;
switch (_that) {
case _TourModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String name,  int? duration,  int? maxGroupSize,  String difficulty,  double? ratingsAverage,  int? ratingsQuantity,  double price,  String summary,  String? description,  String imageCover,  List<String>? images,  List<DateTime>? startDates,  List<Map<String, dynamic>>? guides,  StartLocationModel? startLocation,  List<TourLocation>? locations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TourModel() when $default != null:
return $default(_that.id,_that.name,_that.duration,_that.maxGroupSize,_that.difficulty,_that.ratingsAverage,_that.ratingsQuantity,_that.price,_that.summary,_that.description,_that.imageCover,_that.images,_that.startDates,_that.guides,_that.startLocation,_that.locations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String name,  int? duration,  int? maxGroupSize,  String difficulty,  double? ratingsAverage,  int? ratingsQuantity,  double price,  String summary,  String? description,  String imageCover,  List<String>? images,  List<DateTime>? startDates,  List<Map<String, dynamic>>? guides,  StartLocationModel? startLocation,  List<TourLocation>? locations)  $default,) {final _that = this;
switch (_that) {
case _TourModel():
return $default(_that.id,_that.name,_that.duration,_that.maxGroupSize,_that.difficulty,_that.ratingsAverage,_that.ratingsQuantity,_that.price,_that.summary,_that.description,_that.imageCover,_that.images,_that.startDates,_that.guides,_that.startLocation,_that.locations);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  String name,  int? duration,  int? maxGroupSize,  String difficulty,  double? ratingsAverage,  int? ratingsQuantity,  double price,  String summary,  String? description,  String imageCover,  List<String>? images,  List<DateTime>? startDates,  List<Map<String, dynamic>>? guides,  StartLocationModel? startLocation,  List<TourLocation>? locations)?  $default,) {final _that = this;
switch (_that) {
case _TourModel() when $default != null:
return $default(_that.id,_that.name,_that.duration,_that.maxGroupSize,_that.difficulty,_that.ratingsAverage,_that.ratingsQuantity,_that.price,_that.summary,_that.description,_that.imageCover,_that.images,_that.startDates,_that.guides,_that.startLocation,_that.locations);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TourModel implements TourModel {
  const _TourModel({@JsonKey(name: '_id') required this.id, required this.name, this.duration, this.maxGroupSize, required this.difficulty, this.ratingsAverage, this.ratingsQuantity, required this.price, required this.summary, this.description, required this.imageCover, final  List<String>? images, final  List<DateTime>? startDates, final  List<Map<String, dynamic>>? guides, this.startLocation, final  List<TourLocation>? locations}): _images = images,_startDates = startDates,_guides = guides,_locations = locations;
  factory _TourModel.fromJson(Map<String, dynamic> json) => _$TourModelFromJson(json);

// Map the backend document key to the Dart-facing id property.
@override@JsonKey(name: '_id') final  String id;
@override final  String name;
// Optional backend fields remain null when absent from a response.
@override final  int? duration;
@override final  int? maxGroupSize;
@override final  String difficulty;
@override final  double? ratingsAverage;
@override final  int? ratingsQuantity;
@override final  double price;
@override final  String summary;
@override final  String? description;
@override final  String imageCover;
 final  List<String>? _images;
@override List<String>? get images {
  final value = _images;
  if (value == null) return null;
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<DateTime>? _startDates;
@override List<DateTime>? get startDates {
  final value = _startDates;
  if (value == null) return null;
  if (_startDates is EqualUnmodifiableListView) return _startDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

// The backend currently populates each guide as a JSON object.
 final  List<Map<String, dynamic>>? _guides;
// The backend currently populates each guide as a JSON object.
@override List<Map<String, dynamic>>? get guides {
  final value = _guides;
  if (value == null) return null;
  if (_guides is EqualUnmodifiableListView) return _guides;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  StartLocationModel? startLocation;
 final  List<TourLocation>? _locations;
@override List<TourLocation>? get locations {
  final value = _locations;
  if (value == null) return null;
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of TourModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TourModelCopyWith<_TourModel> get copyWith => __$TourModelCopyWithImpl<_TourModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TourModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TourModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.maxGroupSize, maxGroupSize) || other.maxGroupSize == maxGroupSize)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.ratingsAverage, ratingsAverage) || other.ratingsAverage == ratingsAverage)&&(identical(other.ratingsQuantity, ratingsQuantity) || other.ratingsQuantity == ratingsQuantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageCover, imageCover) || other.imageCover == imageCover)&&const DeepCollectionEquality().equals(other._images, _images)&&const DeepCollectionEquality().equals(other._startDates, _startDates)&&const DeepCollectionEquality().equals(other._guides, _guides)&&(identical(other.startLocation, startLocation) || other.startLocation == startLocation)&&const DeepCollectionEquality().equals(other._locations, _locations));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,duration,maxGroupSize,difficulty,ratingsAverage,ratingsQuantity,price,summary,description,imageCover,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_startDates),const DeepCollectionEquality().hash(_guides),startLocation,const DeepCollectionEquality().hash(_locations));

@override
String toString() {
  return 'TourModel(id: $id, name: $name, duration: $duration, maxGroupSize: $maxGroupSize, difficulty: $difficulty, ratingsAverage: $ratingsAverage, ratingsQuantity: $ratingsQuantity, price: $price, summary: $summary, description: $description, imageCover: $imageCover, images: $images, startDates: $startDates, guides: $guides, startLocation: $startLocation, locations: $locations)';
}


}

/// @nodoc
abstract mixin class _$TourModelCopyWith<$Res> implements $TourModelCopyWith<$Res> {
  factory _$TourModelCopyWith(_TourModel value, $Res Function(_TourModel) _then) = __$TourModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, String name, int? duration, int? maxGroupSize, String difficulty, double? ratingsAverage, int? ratingsQuantity, double price, String summary, String? description, String imageCover, List<String>? images, List<DateTime>? startDates, List<Map<String, dynamic>>? guides, StartLocationModel? startLocation, List<TourLocation>? locations
});


@override $StartLocationModelCopyWith<$Res>? get startLocation;

}
/// @nodoc
class __$TourModelCopyWithImpl<$Res>
    implements _$TourModelCopyWith<$Res> {
  __$TourModelCopyWithImpl(this._self, this._then);

  final _TourModel _self;
  final $Res Function(_TourModel) _then;

/// Create a copy of TourModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? duration = freezed,Object? maxGroupSize = freezed,Object? difficulty = null,Object? ratingsAverage = freezed,Object? ratingsQuantity = freezed,Object? price = null,Object? summary = null,Object? description = freezed,Object? imageCover = null,Object? images = freezed,Object? startDates = freezed,Object? guides = freezed,Object? startLocation = freezed,Object? locations = freezed,}) {
  return _then(_TourModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,duration: freezed == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int?,maxGroupSize: freezed == maxGroupSize ? _self.maxGroupSize : maxGroupSize // ignore: cast_nullable_to_non_nullable
as int?,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,ratingsAverage: freezed == ratingsAverage ? _self.ratingsAverage : ratingsAverage // ignore: cast_nullable_to_non_nullable
as double?,ratingsQuantity: freezed == ratingsQuantity ? _self.ratingsQuantity : ratingsQuantity // ignore: cast_nullable_to_non_nullable
as int?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,imageCover: null == imageCover ? _self.imageCover : imageCover // ignore: cast_nullable_to_non_nullable
as String,images: freezed == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>?,startDates: freezed == startDates ? _self._startDates : startDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>?,guides: freezed == guides ? _self._guides : guides // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,startLocation: freezed == startLocation ? _self.startLocation : startLocation // ignore: cast_nullable_to_non_nullable
as StartLocationModel?,locations: freezed == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<TourLocation>?,
  ));
}

/// Create a copy of TourModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$StartLocationModelCopyWith<$Res>? get startLocation {
    if (_self.startLocation == null) {
    return null;
  }

  return $StartLocationModelCopyWith<$Res>(_self.startLocation!, (value) {
    return _then(_self.copyWith(startLocation: value));
  });
}
}


/// @nodoc
mixin _$StartLocationModel {

 String? get description; String? get type; List<double>? get coordinates; String? get address;
/// Create a copy of StartLocationModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StartLocationModelCopyWith<StartLocationModel> get copyWith => _$StartLocationModelCopyWithImpl<StartLocationModel>(this as StartLocationModel, _$identity);

  /// Serializes this StartLocationModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StartLocationModel&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.coordinates, coordinates)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,description,type,const DeepCollectionEquality().hash(coordinates),address);

@override
String toString() {
  return 'StartLocationModel(description: $description, type: $type, coordinates: $coordinates, address: $address)';
}


}

/// @nodoc
abstract mixin class $StartLocationModelCopyWith<$Res>  {
  factory $StartLocationModelCopyWith(StartLocationModel value, $Res Function(StartLocationModel) _then) = _$StartLocationModelCopyWithImpl;
@useResult
$Res call({
 String? description, String? type, List<double>? coordinates, String? address
});




}
/// @nodoc
class _$StartLocationModelCopyWithImpl<$Res>
    implements $StartLocationModelCopyWith<$Res> {
  _$StartLocationModelCopyWithImpl(this._self, this._then);

  final StartLocationModel _self;
  final $Res Function(StartLocationModel) _then;

/// Create a copy of StartLocationModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? description = freezed,Object? type = freezed,Object? coordinates = freezed,Object? address = freezed,}) {
  return _then(_self.copyWith(
description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,coordinates: freezed == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as List<double>?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [StartLocationModel].
extension StartLocationModelPatterns on StartLocationModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StartLocationModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StartLocationModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StartLocationModel value)  $default,){
final _that = this;
switch (_that) {
case _StartLocationModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StartLocationModel value)?  $default,){
final _that = this;
switch (_that) {
case _StartLocationModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? description,  String? type,  List<double>? coordinates,  String? address)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StartLocationModel() when $default != null:
return $default(_that.description,_that.type,_that.coordinates,_that.address);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? description,  String? type,  List<double>? coordinates,  String? address)  $default,) {final _that = this;
switch (_that) {
case _StartLocationModel():
return $default(_that.description,_that.type,_that.coordinates,_that.address);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? description,  String? type,  List<double>? coordinates,  String? address)?  $default,) {final _that = this;
switch (_that) {
case _StartLocationModel() when $default != null:
return $default(_that.description,_that.type,_that.coordinates,_that.address);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StartLocationModel implements StartLocationModel {
  const _StartLocationModel({this.description, this.type, final  List<double>? coordinates, this.address}): _coordinates = coordinates;
  factory _StartLocationModel.fromJson(Map<String, dynamic> json) => _$StartLocationModelFromJson(json);

@override final  String? description;
@override final  String? type;
 final  List<double>? _coordinates;
@override List<double>? get coordinates {
  final value = _coordinates;
  if (value == null) return null;
  if (_coordinates is EqualUnmodifiableListView) return _coordinates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? address;

/// Create a copy of StartLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StartLocationModelCopyWith<_StartLocationModel> get copyWith => __$StartLocationModelCopyWithImpl<_StartLocationModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StartLocationModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _StartLocationModel&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._coordinates, _coordinates)&&(identical(other.address, address) || other.address == address));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,description,type,const DeepCollectionEquality().hash(_coordinates),address);

@override
String toString() {
  return 'StartLocationModel(description: $description, type: $type, coordinates: $coordinates, address: $address)';
}


}

/// @nodoc
abstract mixin class _$StartLocationModelCopyWith<$Res> implements $StartLocationModelCopyWith<$Res> {
  factory _$StartLocationModelCopyWith(_StartLocationModel value, $Res Function(_StartLocationModel) _then) = __$StartLocationModelCopyWithImpl;
@override @useResult
$Res call({
 String? description, String? type, List<double>? coordinates, String? address
});




}
/// @nodoc
class __$StartLocationModelCopyWithImpl<$Res>
    implements _$StartLocationModelCopyWith<$Res> {
  __$StartLocationModelCopyWithImpl(this._self, this._then);

  final _StartLocationModel _self;
  final $Res Function(_StartLocationModel) _then;

/// Create a copy of StartLocationModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? description = freezed,Object? type = freezed,Object? coordinates = freezed,Object? address = freezed,}) {
  return _then(_StartLocationModel(
description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,coordinates: freezed == coordinates ? _self._coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as List<double>?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$TourLocation {

@JsonKey(name: '_id') String get id; String? get description; String? get type; List<double>? get coordinates; int? get day;
/// Create a copy of TourLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TourLocationCopyWith<TourLocation> get copyWith => _$TourLocationCopyWithImpl<TourLocation>(this as TourLocation, _$identity);

  /// Serializes this TourLocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TourLocation&&(identical(other.id, id) || other.id == id)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.coordinates, coordinates)&&(identical(other.day, day) || other.day == day));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,description,type,const DeepCollectionEquality().hash(coordinates),day);

@override
String toString() {
  return 'TourLocation(id: $id, description: $description, type: $type, coordinates: $coordinates, day: $day)';
}


}

/// @nodoc
abstract mixin class $TourLocationCopyWith<$Res>  {
  factory $TourLocationCopyWith(TourLocation value, $Res Function(TourLocation) _then) = _$TourLocationCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: '_id') String id, String? description, String? type, List<double>? coordinates, int? day
});




}
/// @nodoc
class _$TourLocationCopyWithImpl<$Res>
    implements $TourLocationCopyWith<$Res> {
  _$TourLocationCopyWithImpl(this._self, this._then);

  final TourLocation _self;
  final $Res Function(TourLocation) _then;

/// Create a copy of TourLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? description = freezed,Object? type = freezed,Object? coordinates = freezed,Object? day = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,coordinates: freezed == coordinates ? _self.coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as List<double>?,day: freezed == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [TourLocation].
extension TourLocationPatterns on TourLocation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TourLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TourLocation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TourLocation value)  $default,){
final _that = this;
switch (_that) {
case _TourLocation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TourLocation value)?  $default,){
final _that = this;
switch (_that) {
case _TourLocation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String? description,  String? type,  List<double>? coordinates,  int? day)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TourLocation() when $default != null:
return $default(_that.id,_that.description,_that.type,_that.coordinates,_that.day);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: '_id')  String id,  String? description,  String? type,  List<double>? coordinates,  int? day)  $default,) {final _that = this;
switch (_that) {
case _TourLocation():
return $default(_that.id,_that.description,_that.type,_that.coordinates,_that.day);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: '_id')  String id,  String? description,  String? type,  List<double>? coordinates,  int? day)?  $default,) {final _that = this;
switch (_that) {
case _TourLocation() when $default != null:
return $default(_that.id,_that.description,_that.type,_that.coordinates,_that.day);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TourLocation implements TourLocation {
  const _TourLocation({@JsonKey(name: '_id') required this.id, this.description, this.type, final  List<double>? coordinates, this.day}): _coordinates = coordinates;
  factory _TourLocation.fromJson(Map<String, dynamic> json) => _$TourLocationFromJson(json);

@override@JsonKey(name: '_id') final  String id;
@override final  String? description;
@override final  String? type;
 final  List<double>? _coordinates;
@override List<double>? get coordinates {
  final value = _coordinates;
  if (value == null) return null;
  if (_coordinates is EqualUnmodifiableListView) return _coordinates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? day;

/// Create a copy of TourLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TourLocationCopyWith<_TourLocation> get copyWith => __$TourLocationCopyWithImpl<_TourLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TourLocationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TourLocation&&(identical(other.id, id) || other.id == id)&&(identical(other.description, description) || other.description == description)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other._coordinates, _coordinates)&&(identical(other.day, day) || other.day == day));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,description,type,const DeepCollectionEquality().hash(_coordinates),day);

@override
String toString() {
  return 'TourLocation(id: $id, description: $description, type: $type, coordinates: $coordinates, day: $day)';
}


}

/// @nodoc
abstract mixin class _$TourLocationCopyWith<$Res> implements $TourLocationCopyWith<$Res> {
  factory _$TourLocationCopyWith(_TourLocation value, $Res Function(_TourLocation) _then) = __$TourLocationCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: '_id') String id, String? description, String? type, List<double>? coordinates, int? day
});




}
/// @nodoc
class __$TourLocationCopyWithImpl<$Res>
    implements _$TourLocationCopyWith<$Res> {
  __$TourLocationCopyWithImpl(this._self, this._then);

  final _TourLocation _self;
  final $Res Function(_TourLocation) _then;

/// Create a copy of TourLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? description = freezed,Object? type = freezed,Object? coordinates = freezed,Object? day = freezed,}) {
  return _then(_TourLocation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,coordinates: freezed == coordinates ? _self._coordinates : coordinates // ignore: cast_nullable_to_non_nullable
as List<double>?,day: freezed == day ? _self.day : day // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
