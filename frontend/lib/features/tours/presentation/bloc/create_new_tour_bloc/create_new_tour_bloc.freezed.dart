// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_new_tour_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreateNewTourEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewTourEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreateNewTourEvent()';
}


}

/// @nodoc
class $CreateNewTourEventCopyWith<$Res>  {
$CreateNewTourEventCopyWith(CreateNewTourEvent _, $Res Function(CreateNewTourEvent) __);
}


/// Adds pattern-matching-related methods to [CreateNewTourEvent].
extension CreateNewTourEventPatterns on CreateNewTourEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _TourNameChanged value)?  tourNameChanged,TResult Function( _PriceChanged value)?  priceChanged,TResult Function( _DifficultyChanged value)?  difficultyChanged,TResult Function( _SummaryChanged value)?  summaryChanged,TResult Function( _CoverImageChanged value)?  coverImageChanged,TResult Function( _DurationChanged value)?  durationChanged,TResult Function( _MaxGroupSizeChanged value)?  maxGroupSizeChanged,TResult Function( _LocationChanged value)?  locationChanged,TResult Function( _OnAddTour value)?  onAddTour,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TourNameChanged() when tourNameChanged != null:
return tourNameChanged(_that);case _PriceChanged() when priceChanged != null:
return priceChanged(_that);case _DifficultyChanged() when difficultyChanged != null:
return difficultyChanged(_that);case _SummaryChanged() when summaryChanged != null:
return summaryChanged(_that);case _CoverImageChanged() when coverImageChanged != null:
return coverImageChanged(_that);case _DurationChanged() when durationChanged != null:
return durationChanged(_that);case _MaxGroupSizeChanged() when maxGroupSizeChanged != null:
return maxGroupSizeChanged(_that);case _LocationChanged() when locationChanged != null:
return locationChanged(_that);case _OnAddTour() when onAddTour != null:
return onAddTour(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _TourNameChanged value)  tourNameChanged,required TResult Function( _PriceChanged value)  priceChanged,required TResult Function( _DifficultyChanged value)  difficultyChanged,required TResult Function( _SummaryChanged value)  summaryChanged,required TResult Function( _CoverImageChanged value)  coverImageChanged,required TResult Function( _DurationChanged value)  durationChanged,required TResult Function( _MaxGroupSizeChanged value)  maxGroupSizeChanged,required TResult Function( _LocationChanged value)  locationChanged,required TResult Function( _OnAddTour value)  onAddTour,}){
final _that = this;
switch (_that) {
case _TourNameChanged():
return tourNameChanged(_that);case _PriceChanged():
return priceChanged(_that);case _DifficultyChanged():
return difficultyChanged(_that);case _SummaryChanged():
return summaryChanged(_that);case _CoverImageChanged():
return coverImageChanged(_that);case _DurationChanged():
return durationChanged(_that);case _MaxGroupSizeChanged():
return maxGroupSizeChanged(_that);case _LocationChanged():
return locationChanged(_that);case _OnAddTour():
return onAddTour(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _TourNameChanged value)?  tourNameChanged,TResult? Function( _PriceChanged value)?  priceChanged,TResult? Function( _DifficultyChanged value)?  difficultyChanged,TResult? Function( _SummaryChanged value)?  summaryChanged,TResult? Function( _CoverImageChanged value)?  coverImageChanged,TResult? Function( _DurationChanged value)?  durationChanged,TResult? Function( _MaxGroupSizeChanged value)?  maxGroupSizeChanged,TResult? Function( _LocationChanged value)?  locationChanged,TResult? Function( _OnAddTour value)?  onAddTour,}){
final _that = this;
switch (_that) {
case _TourNameChanged() when tourNameChanged != null:
return tourNameChanged(_that);case _PriceChanged() when priceChanged != null:
return priceChanged(_that);case _DifficultyChanged() when difficultyChanged != null:
return difficultyChanged(_that);case _SummaryChanged() when summaryChanged != null:
return summaryChanged(_that);case _CoverImageChanged() when coverImageChanged != null:
return coverImageChanged(_that);case _DurationChanged() when durationChanged != null:
return durationChanged(_that);case _MaxGroupSizeChanged() when maxGroupSizeChanged != null:
return maxGroupSizeChanged(_that);case _LocationChanged() when locationChanged != null:
return locationChanged(_that);case _OnAddTour() when onAddTour != null:
return onAddTour(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( String name)?  tourNameChanged,TResult Function( double price)?  priceChanged,TResult Function( String difficulty)?  difficultyChanged,TResult Function( String summary)?  summaryChanged,TResult Function( String coverImage)?  coverImageChanged,TResult Function( int duration)?  durationChanged,TResult Function( int maxGroupSize)?  maxGroupSizeChanged,TResult Function( TourLocationEntity location)?  locationChanged,TResult Function()?  onAddTour,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TourNameChanged() when tourNameChanged != null:
return tourNameChanged(_that.name);case _PriceChanged() when priceChanged != null:
return priceChanged(_that.price);case _DifficultyChanged() when difficultyChanged != null:
return difficultyChanged(_that.difficulty);case _SummaryChanged() when summaryChanged != null:
return summaryChanged(_that.summary);case _CoverImageChanged() when coverImageChanged != null:
return coverImageChanged(_that.coverImage);case _DurationChanged() when durationChanged != null:
return durationChanged(_that.duration);case _MaxGroupSizeChanged() when maxGroupSizeChanged != null:
return maxGroupSizeChanged(_that.maxGroupSize);case _LocationChanged() when locationChanged != null:
return locationChanged(_that.location);case _OnAddTour() when onAddTour != null:
return onAddTour();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( String name)  tourNameChanged,required TResult Function( double price)  priceChanged,required TResult Function( String difficulty)  difficultyChanged,required TResult Function( String summary)  summaryChanged,required TResult Function( String coverImage)  coverImageChanged,required TResult Function( int duration)  durationChanged,required TResult Function( int maxGroupSize)  maxGroupSizeChanged,required TResult Function( TourLocationEntity location)  locationChanged,required TResult Function()  onAddTour,}) {final _that = this;
switch (_that) {
case _TourNameChanged():
return tourNameChanged(_that.name);case _PriceChanged():
return priceChanged(_that.price);case _DifficultyChanged():
return difficultyChanged(_that.difficulty);case _SummaryChanged():
return summaryChanged(_that.summary);case _CoverImageChanged():
return coverImageChanged(_that.coverImage);case _DurationChanged():
return durationChanged(_that.duration);case _MaxGroupSizeChanged():
return maxGroupSizeChanged(_that.maxGroupSize);case _LocationChanged():
return locationChanged(_that.location);case _OnAddTour():
return onAddTour();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( String name)?  tourNameChanged,TResult? Function( double price)?  priceChanged,TResult? Function( String difficulty)?  difficultyChanged,TResult? Function( String summary)?  summaryChanged,TResult? Function( String coverImage)?  coverImageChanged,TResult? Function( int duration)?  durationChanged,TResult? Function( int maxGroupSize)?  maxGroupSizeChanged,TResult? Function( TourLocationEntity location)?  locationChanged,TResult? Function()?  onAddTour,}) {final _that = this;
switch (_that) {
case _TourNameChanged() when tourNameChanged != null:
return tourNameChanged(_that.name);case _PriceChanged() when priceChanged != null:
return priceChanged(_that.price);case _DifficultyChanged() when difficultyChanged != null:
return difficultyChanged(_that.difficulty);case _SummaryChanged() when summaryChanged != null:
return summaryChanged(_that.summary);case _CoverImageChanged() when coverImageChanged != null:
return coverImageChanged(_that.coverImage);case _DurationChanged() when durationChanged != null:
return durationChanged(_that.duration);case _MaxGroupSizeChanged() when maxGroupSizeChanged != null:
return maxGroupSizeChanged(_that.maxGroupSize);case _LocationChanged() when locationChanged != null:
return locationChanged(_that.location);case _OnAddTour() when onAddTour != null:
return onAddTour();case _:
  return null;

}
}

}

/// @nodoc


class _TourNameChanged implements CreateNewTourEvent {
  const _TourNameChanged(this.name);
  

 final  String name;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TourNameChangedCopyWith<_TourNameChanged> get copyWith => __$TourNameChangedCopyWithImpl<_TourNameChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _TourNameChanged&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode => Object.hash(runtimeType,name);

@override
String toString() {
  return 'CreateNewTourEvent.tourNameChanged(name: $name)';
}


}

/// @nodoc
abstract mixin class _$TourNameChangedCopyWith<$Res> implements $CreateNewTourEventCopyWith<$Res> {
  factory _$TourNameChangedCopyWith(_TourNameChanged value, $Res Function(_TourNameChanged) _then) = __$TourNameChangedCopyWithImpl;
@useResult
$Res call({
 String name
});




}
/// @nodoc
class __$TourNameChangedCopyWithImpl<$Res>
    implements _$TourNameChangedCopyWith<$Res> {
  __$TourNameChangedCopyWithImpl(this._self, this._then);

  final _TourNameChanged _self;
  final $Res Function(_TourNameChanged) _then;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? name = null,}) {
  return _then(_TourNameChanged(
null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _PriceChanged implements CreateNewTourEvent {
  const _PriceChanged(this.price);
  

 final  double price;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PriceChangedCopyWith<_PriceChanged> get copyWith => __$PriceChangedCopyWithImpl<_PriceChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PriceChanged&&(identical(other.price, price) || other.price == price));
}


@override
int get hashCode => Object.hash(runtimeType,price);

@override
String toString() {
  return 'CreateNewTourEvent.priceChanged(price: $price)';
}


}

/// @nodoc
abstract mixin class _$PriceChangedCopyWith<$Res> implements $CreateNewTourEventCopyWith<$Res> {
  factory _$PriceChangedCopyWith(_PriceChanged value, $Res Function(_PriceChanged) _then) = __$PriceChangedCopyWithImpl;
@useResult
$Res call({
 double price
});




}
/// @nodoc
class __$PriceChangedCopyWithImpl<$Res>
    implements _$PriceChangedCopyWith<$Res> {
  __$PriceChangedCopyWithImpl(this._self, this._then);

  final _PriceChanged _self;
  final $Res Function(_PriceChanged) _then;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? price = null,}) {
  return _then(_PriceChanged(
null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

/// @nodoc


class _DifficultyChanged implements CreateNewTourEvent {
  const _DifficultyChanged(this.difficulty);
  

 final  String difficulty;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DifficultyChangedCopyWith<_DifficultyChanged> get copyWith => __$DifficultyChangedCopyWithImpl<_DifficultyChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DifficultyChanged&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty));
}


@override
int get hashCode => Object.hash(runtimeType,difficulty);

@override
String toString() {
  return 'CreateNewTourEvent.difficultyChanged(difficulty: $difficulty)';
}


}

/// @nodoc
abstract mixin class _$DifficultyChangedCopyWith<$Res> implements $CreateNewTourEventCopyWith<$Res> {
  factory _$DifficultyChangedCopyWith(_DifficultyChanged value, $Res Function(_DifficultyChanged) _then) = __$DifficultyChangedCopyWithImpl;
@useResult
$Res call({
 String difficulty
});




}
/// @nodoc
class __$DifficultyChangedCopyWithImpl<$Res>
    implements _$DifficultyChangedCopyWith<$Res> {
  __$DifficultyChangedCopyWithImpl(this._self, this._then);

  final _DifficultyChanged _self;
  final $Res Function(_DifficultyChanged) _then;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? difficulty = null,}) {
  return _then(_DifficultyChanged(
null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _SummaryChanged implements CreateNewTourEvent {
  const _SummaryChanged(this.summary);
  

 final  String summary;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SummaryChangedCopyWith<_SummaryChanged> get copyWith => __$SummaryChangedCopyWithImpl<_SummaryChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SummaryChanged&&(identical(other.summary, summary) || other.summary == summary));
}


@override
int get hashCode => Object.hash(runtimeType,summary);

@override
String toString() {
  return 'CreateNewTourEvent.summaryChanged(summary: $summary)';
}


}

/// @nodoc
abstract mixin class _$SummaryChangedCopyWith<$Res> implements $CreateNewTourEventCopyWith<$Res> {
  factory _$SummaryChangedCopyWith(_SummaryChanged value, $Res Function(_SummaryChanged) _then) = __$SummaryChangedCopyWithImpl;
@useResult
$Res call({
 String summary
});




}
/// @nodoc
class __$SummaryChangedCopyWithImpl<$Res>
    implements _$SummaryChangedCopyWith<$Res> {
  __$SummaryChangedCopyWithImpl(this._self, this._then);

  final _SummaryChanged _self;
  final $Res Function(_SummaryChanged) _then;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? summary = null,}) {
  return _then(_SummaryChanged(
null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _CoverImageChanged implements CreateNewTourEvent {
  const _CoverImageChanged(this.coverImage);
  

 final  String coverImage;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoverImageChangedCopyWith<_CoverImageChanged> get copyWith => __$CoverImageChangedCopyWithImpl<_CoverImageChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoverImageChanged&&(identical(other.coverImage, coverImage) || other.coverImage == coverImage));
}


@override
int get hashCode => Object.hash(runtimeType,coverImage);

@override
String toString() {
  return 'CreateNewTourEvent.coverImageChanged(coverImage: $coverImage)';
}


}

/// @nodoc
abstract mixin class _$CoverImageChangedCopyWith<$Res> implements $CreateNewTourEventCopyWith<$Res> {
  factory _$CoverImageChangedCopyWith(_CoverImageChanged value, $Res Function(_CoverImageChanged) _then) = __$CoverImageChangedCopyWithImpl;
@useResult
$Res call({
 String coverImage
});




}
/// @nodoc
class __$CoverImageChangedCopyWithImpl<$Res>
    implements _$CoverImageChangedCopyWith<$Res> {
  __$CoverImageChangedCopyWithImpl(this._self, this._then);

  final _CoverImageChanged _self;
  final $Res Function(_CoverImageChanged) _then;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? coverImage = null,}) {
  return _then(_CoverImageChanged(
null == coverImage ? _self.coverImage : coverImage // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _DurationChanged implements CreateNewTourEvent {
  const _DurationChanged(this.duration);
  

 final  int duration;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DurationChangedCopyWith<_DurationChanged> get copyWith => __$DurationChangedCopyWithImpl<_DurationChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DurationChanged&&(identical(other.duration, duration) || other.duration == duration));
}


@override
int get hashCode => Object.hash(runtimeType,duration);

@override
String toString() {
  return 'CreateNewTourEvent.durationChanged(duration: $duration)';
}


}

/// @nodoc
abstract mixin class _$DurationChangedCopyWith<$Res> implements $CreateNewTourEventCopyWith<$Res> {
  factory _$DurationChangedCopyWith(_DurationChanged value, $Res Function(_DurationChanged) _then) = __$DurationChangedCopyWithImpl;
@useResult
$Res call({
 int duration
});




}
/// @nodoc
class __$DurationChangedCopyWithImpl<$Res>
    implements _$DurationChangedCopyWith<$Res> {
  __$DurationChangedCopyWithImpl(this._self, this._then);

  final _DurationChanged _self;
  final $Res Function(_DurationChanged) _then;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? duration = null,}) {
  return _then(_DurationChanged(
null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _MaxGroupSizeChanged implements CreateNewTourEvent {
  const _MaxGroupSizeChanged(this.maxGroupSize);
  

 final  int maxGroupSize;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaxGroupSizeChangedCopyWith<_MaxGroupSizeChanged> get copyWith => __$MaxGroupSizeChangedCopyWithImpl<_MaxGroupSizeChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaxGroupSizeChanged&&(identical(other.maxGroupSize, maxGroupSize) || other.maxGroupSize == maxGroupSize));
}


@override
int get hashCode => Object.hash(runtimeType,maxGroupSize);

@override
String toString() {
  return 'CreateNewTourEvent.maxGroupSizeChanged(maxGroupSize: $maxGroupSize)';
}


}

/// @nodoc
abstract mixin class _$MaxGroupSizeChangedCopyWith<$Res> implements $CreateNewTourEventCopyWith<$Res> {
  factory _$MaxGroupSizeChangedCopyWith(_MaxGroupSizeChanged value, $Res Function(_MaxGroupSizeChanged) _then) = __$MaxGroupSizeChangedCopyWithImpl;
@useResult
$Res call({
 int maxGroupSize
});




}
/// @nodoc
class __$MaxGroupSizeChangedCopyWithImpl<$Res>
    implements _$MaxGroupSizeChangedCopyWith<$Res> {
  __$MaxGroupSizeChangedCopyWithImpl(this._self, this._then);

  final _MaxGroupSizeChanged _self;
  final $Res Function(_MaxGroupSizeChanged) _then;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? maxGroupSize = null,}) {
  return _then(_MaxGroupSizeChanged(
null == maxGroupSize ? _self.maxGroupSize : maxGroupSize // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _LocationChanged implements CreateNewTourEvent {
  const _LocationChanged(this.location);
  

 final  TourLocationEntity location;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocationChangedCopyWith<_LocationChanged> get copyWith => __$LocationChangedCopyWithImpl<_LocationChanged>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocationChanged&&(identical(other.location, location) || other.location == location));
}


@override
int get hashCode => Object.hash(runtimeType,location);

@override
String toString() {
  return 'CreateNewTourEvent.locationChanged(location: $location)';
}


}

/// @nodoc
abstract mixin class _$LocationChangedCopyWith<$Res> implements $CreateNewTourEventCopyWith<$Res> {
  factory _$LocationChangedCopyWith(_LocationChanged value, $Res Function(_LocationChanged) _then) = __$LocationChangedCopyWithImpl;
@useResult
$Res call({
 TourLocationEntity location
});




}
/// @nodoc
class __$LocationChangedCopyWithImpl<$Res>
    implements _$LocationChangedCopyWith<$Res> {
  __$LocationChangedCopyWithImpl(this._self, this._then);

  final _LocationChanged _self;
  final $Res Function(_LocationChanged) _then;

/// Create a copy of CreateNewTourEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? location = null,}) {
  return _then(_LocationChanged(
null == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as TourLocationEntity,
  ));
}


}

/// @nodoc


class _OnAddTour implements CreateNewTourEvent {
  const _OnAddTour();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _OnAddTour);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CreateNewTourEvent.onAddTour()';
}


}




/// @nodoc
mixin _$CreateNewTourState {

 ApiStatus get status; String? get errorMessage; String? get successMessage; String get name; int get duration; int get maxGroupSize; String get difficulty; double get ratingsAverage; int get ratingsQuantity; double get price; String get summary; String get description; String get imageCover; List<String> get images; List<DateTime> get startDates; List<Map<String, dynamic>> get guides; StartLocationEntity get startLocation; List<TourLocationEntity> get locations;
/// Create a copy of CreateNewTourState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateNewTourStateCopyWith<CreateNewTourState> get copyWith => _$CreateNewTourStateCopyWithImpl<CreateNewTourState>(this as CreateNewTourState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateNewTourState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.name, name) || other.name == name)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.maxGroupSize, maxGroupSize) || other.maxGroupSize == maxGroupSize)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.ratingsAverage, ratingsAverage) || other.ratingsAverage == ratingsAverage)&&(identical(other.ratingsQuantity, ratingsQuantity) || other.ratingsQuantity == ratingsQuantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageCover, imageCover) || other.imageCover == imageCover)&&const DeepCollectionEquality().equals(other.images, images)&&const DeepCollectionEquality().equals(other.startDates, startDates)&&const DeepCollectionEquality().equals(other.guides, guides)&&(identical(other.startLocation, startLocation) || other.startLocation == startLocation)&&const DeepCollectionEquality().equals(other.locations, locations));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,successMessage,name,duration,maxGroupSize,difficulty,ratingsAverage,ratingsQuantity,price,summary,description,imageCover,const DeepCollectionEquality().hash(images),const DeepCollectionEquality().hash(startDates),const DeepCollectionEquality().hash(guides),startLocation,const DeepCollectionEquality().hash(locations));

@override
String toString() {
  return 'CreateNewTourState(status: $status, errorMessage: $errorMessage, successMessage: $successMessage, name: $name, duration: $duration, maxGroupSize: $maxGroupSize, difficulty: $difficulty, ratingsAverage: $ratingsAverage, ratingsQuantity: $ratingsQuantity, price: $price, summary: $summary, description: $description, imageCover: $imageCover, images: $images, startDates: $startDates, guides: $guides, startLocation: $startLocation, locations: $locations)';
}


}

/// @nodoc
abstract mixin class $CreateNewTourStateCopyWith<$Res>  {
  factory $CreateNewTourStateCopyWith(CreateNewTourState value, $Res Function(CreateNewTourState) _then) = _$CreateNewTourStateCopyWithImpl;
@useResult
$Res call({
 ApiStatus status, String? errorMessage, String? successMessage, String name, int duration, int maxGroupSize, String difficulty, double ratingsAverage, int ratingsQuantity, double price, String summary, String description, String imageCover, List<String> images, List<DateTime> startDates, List<Map<String, dynamic>> guides, StartLocationEntity startLocation, List<TourLocationEntity> locations
});




}
/// @nodoc
class _$CreateNewTourStateCopyWithImpl<$Res>
    implements $CreateNewTourStateCopyWith<$Res> {
  _$CreateNewTourStateCopyWithImpl(this._self, this._then);

  final CreateNewTourState _self;
  final $Res Function(CreateNewTourState) _then;

/// Create a copy of CreateNewTourState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? status = null,Object? errorMessage = freezed,Object? successMessage = freezed,Object? name = null,Object? duration = null,Object? maxGroupSize = null,Object? difficulty = null,Object? ratingsAverage = null,Object? ratingsQuantity = null,Object? price = null,Object? summary = null,Object? description = null,Object? imageCover = null,Object? images = null,Object? startDates = null,Object? guides = null,Object? startLocation = null,Object? locations = null,}) {
  return _then(_self.copyWith(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,maxGroupSize: null == maxGroupSize ? _self.maxGroupSize : maxGroupSize // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,ratingsAverage: null == ratingsAverage ? _self.ratingsAverage : ratingsAverage // ignore: cast_nullable_to_non_nullable
as double,ratingsQuantity: null == ratingsQuantity ? _self.ratingsQuantity : ratingsQuantity // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,imageCover: null == imageCover ? _self.imageCover : imageCover // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self.images : images // ignore: cast_nullable_to_non_nullable
as List<String>,startDates: null == startDates ? _self.startDates : startDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>,guides: null == guides ? _self.guides : guides // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,startLocation: null == startLocation ? _self.startLocation : startLocation // ignore: cast_nullable_to_non_nullable
as StartLocationEntity,locations: null == locations ? _self.locations : locations // ignore: cast_nullable_to_non_nullable
as List<TourLocationEntity>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateNewTourState].
extension CreateNewTourStatePatterns on CreateNewTourState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateNewTourState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateNewTourState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateNewTourState value)  $default,){
final _that = this;
switch (_that) {
case _CreateNewTourState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateNewTourState value)?  $default,){
final _that = this;
switch (_that) {
case _CreateNewTourState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ApiStatus status,  String? errorMessage,  String? successMessage,  String name,  int duration,  int maxGroupSize,  String difficulty,  double ratingsAverage,  int ratingsQuantity,  double price,  String summary,  String description,  String imageCover,  List<String> images,  List<DateTime> startDates,  List<Map<String, dynamic>> guides,  StartLocationEntity startLocation,  List<TourLocationEntity> locations)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateNewTourState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.successMessage,_that.name,_that.duration,_that.maxGroupSize,_that.difficulty,_that.ratingsAverage,_that.ratingsQuantity,_that.price,_that.summary,_that.description,_that.imageCover,_that.images,_that.startDates,_that.guides,_that.startLocation,_that.locations);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ApiStatus status,  String? errorMessage,  String? successMessage,  String name,  int duration,  int maxGroupSize,  String difficulty,  double ratingsAverage,  int ratingsQuantity,  double price,  String summary,  String description,  String imageCover,  List<String> images,  List<DateTime> startDates,  List<Map<String, dynamic>> guides,  StartLocationEntity startLocation,  List<TourLocationEntity> locations)  $default,) {final _that = this;
switch (_that) {
case _CreateNewTourState():
return $default(_that.status,_that.errorMessage,_that.successMessage,_that.name,_that.duration,_that.maxGroupSize,_that.difficulty,_that.ratingsAverage,_that.ratingsQuantity,_that.price,_that.summary,_that.description,_that.imageCover,_that.images,_that.startDates,_that.guides,_that.startLocation,_that.locations);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ApiStatus status,  String? errorMessage,  String? successMessage,  String name,  int duration,  int maxGroupSize,  String difficulty,  double ratingsAverage,  int ratingsQuantity,  double price,  String summary,  String description,  String imageCover,  List<String> images,  List<DateTime> startDates,  List<Map<String, dynamic>> guides,  StartLocationEntity startLocation,  List<TourLocationEntity> locations)?  $default,) {final _that = this;
switch (_that) {
case _CreateNewTourState() when $default != null:
return $default(_that.status,_that.errorMessage,_that.successMessage,_that.name,_that.duration,_that.maxGroupSize,_that.difficulty,_that.ratingsAverage,_that.ratingsQuantity,_that.price,_that.summary,_that.description,_that.imageCover,_that.images,_that.startDates,_that.guides,_that.startLocation,_that.locations);case _:
  return null;

}
}

}

/// @nodoc


class _CreateNewTourState implements CreateNewTourState {
  const _CreateNewTourState({this.status = ApiStatus.initial, this.errorMessage = null, this.successMessage = null, this.name = '', this.duration = 0, this.maxGroupSize = 0, this.difficulty = '', this.ratingsAverage = 0.0, this.ratingsQuantity = 0, this.price = 0.0, this.summary = '', this.description = '', this.imageCover = '', final  List<String> images = const <String>[], final  List<DateTime> startDates = const <DateTime>[], final  List<Map<String, dynamic>> guides = const <Map<String, dynamic>>[], this.startLocation = const StartLocationEntity(description: '', type: 'Point', coordinates: <double>[], address: ''), final  List<TourLocationEntity> locations = const <TourLocationEntity>[]}): _images = images,_startDates = startDates,_guides = guides,_locations = locations;
  

@override@JsonKey() final  ApiStatus status;
@override@JsonKey() final  String? errorMessage;
@override@JsonKey() final  String? successMessage;
@override@JsonKey() final  String name;
@override@JsonKey() final  int duration;
@override@JsonKey() final  int maxGroupSize;
@override@JsonKey() final  String difficulty;
@override@JsonKey() final  double ratingsAverage;
@override@JsonKey() final  int ratingsQuantity;
@override@JsonKey() final  double price;
@override@JsonKey() final  String summary;
@override@JsonKey() final  String description;
@override@JsonKey() final  String imageCover;
 final  List<String> _images;
@override@JsonKey() List<String> get images {
  if (_images is EqualUnmodifiableListView) return _images;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_images);
}

 final  List<DateTime> _startDates;
@override@JsonKey() List<DateTime> get startDates {
  if (_startDates is EqualUnmodifiableListView) return _startDates;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_startDates);
}

 final  List<Map<String, dynamic>> _guides;
@override@JsonKey() List<Map<String, dynamic>> get guides {
  if (_guides is EqualUnmodifiableListView) return _guides;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_guides);
}

@override@JsonKey() final  StartLocationEntity startLocation;
 final  List<TourLocationEntity> _locations;
@override@JsonKey() List<TourLocationEntity> get locations {
  if (_locations is EqualUnmodifiableListView) return _locations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_locations);
}


/// Create a copy of CreateNewTourState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateNewTourStateCopyWith<_CreateNewTourState> get copyWith => __$CreateNewTourStateCopyWithImpl<_CreateNewTourState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateNewTourState&&(identical(other.status, status) || other.status == status)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage)&&(identical(other.successMessage, successMessage) || other.successMessage == successMessage)&&(identical(other.name, name) || other.name == name)&&(identical(other.duration, duration) || other.duration == duration)&&(identical(other.maxGroupSize, maxGroupSize) || other.maxGroupSize == maxGroupSize)&&(identical(other.difficulty, difficulty) || other.difficulty == difficulty)&&(identical(other.ratingsAverage, ratingsAverage) || other.ratingsAverage == ratingsAverage)&&(identical(other.ratingsQuantity, ratingsQuantity) || other.ratingsQuantity == ratingsQuantity)&&(identical(other.price, price) || other.price == price)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.description, description) || other.description == description)&&(identical(other.imageCover, imageCover) || other.imageCover == imageCover)&&const DeepCollectionEquality().equals(other._images, _images)&&const DeepCollectionEquality().equals(other._startDates, _startDates)&&const DeepCollectionEquality().equals(other._guides, _guides)&&(identical(other.startLocation, startLocation) || other.startLocation == startLocation)&&const DeepCollectionEquality().equals(other._locations, _locations));
}


@override
int get hashCode => Object.hash(runtimeType,status,errorMessage,successMessage,name,duration,maxGroupSize,difficulty,ratingsAverage,ratingsQuantity,price,summary,description,imageCover,const DeepCollectionEquality().hash(_images),const DeepCollectionEquality().hash(_startDates),const DeepCollectionEquality().hash(_guides),startLocation,const DeepCollectionEquality().hash(_locations));

@override
String toString() {
  return 'CreateNewTourState(status: $status, errorMessage: $errorMessage, successMessage: $successMessage, name: $name, duration: $duration, maxGroupSize: $maxGroupSize, difficulty: $difficulty, ratingsAverage: $ratingsAverage, ratingsQuantity: $ratingsQuantity, price: $price, summary: $summary, description: $description, imageCover: $imageCover, images: $images, startDates: $startDates, guides: $guides, startLocation: $startLocation, locations: $locations)';
}


}

/// @nodoc
abstract mixin class _$CreateNewTourStateCopyWith<$Res> implements $CreateNewTourStateCopyWith<$Res> {
  factory _$CreateNewTourStateCopyWith(_CreateNewTourState value, $Res Function(_CreateNewTourState) _then) = __$CreateNewTourStateCopyWithImpl;
@override @useResult
$Res call({
 ApiStatus status, String? errorMessage, String? successMessage, String name, int duration, int maxGroupSize, String difficulty, double ratingsAverage, int ratingsQuantity, double price, String summary, String description, String imageCover, List<String> images, List<DateTime> startDates, List<Map<String, dynamic>> guides, StartLocationEntity startLocation, List<TourLocationEntity> locations
});




}
/// @nodoc
class __$CreateNewTourStateCopyWithImpl<$Res>
    implements _$CreateNewTourStateCopyWith<$Res> {
  __$CreateNewTourStateCopyWithImpl(this._self, this._then);

  final _CreateNewTourState _self;
  final $Res Function(_CreateNewTourState) _then;

/// Create a copy of CreateNewTourState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? status = null,Object? errorMessage = freezed,Object? successMessage = freezed,Object? name = null,Object? duration = null,Object? maxGroupSize = null,Object? difficulty = null,Object? ratingsAverage = null,Object? ratingsQuantity = null,Object? price = null,Object? summary = null,Object? description = null,Object? imageCover = null,Object? images = null,Object? startDates = null,Object? guides = null,Object? startLocation = null,Object? locations = null,}) {
  return _then(_CreateNewTourState(
status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ApiStatus,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,successMessage: freezed == successMessage ? _self.successMessage : successMessage // ignore: cast_nullable_to_non_nullable
as String?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,duration: null == duration ? _self.duration : duration // ignore: cast_nullable_to_non_nullable
as int,maxGroupSize: null == maxGroupSize ? _self.maxGroupSize : maxGroupSize // ignore: cast_nullable_to_non_nullable
as int,difficulty: null == difficulty ? _self.difficulty : difficulty // ignore: cast_nullable_to_non_nullable
as String,ratingsAverage: null == ratingsAverage ? _self.ratingsAverage : ratingsAverage // ignore: cast_nullable_to_non_nullable
as double,ratingsQuantity: null == ratingsQuantity ? _self.ratingsQuantity : ratingsQuantity // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,imageCover: null == imageCover ? _self.imageCover : imageCover // ignore: cast_nullable_to_non_nullable
as String,images: null == images ? _self._images : images // ignore: cast_nullable_to_non_nullable
as List<String>,startDates: null == startDates ? _self._startDates : startDates // ignore: cast_nullable_to_non_nullable
as List<DateTime>,guides: null == guides ? _self._guides : guides // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,startLocation: null == startLocation ? _self.startLocation : startLocation // ignore: cast_nullable_to_non_nullable
as StartLocationEntity,locations: null == locations ? _self._locations : locations // ignore: cast_nullable_to_non_nullable
as List<TourLocationEntity>,
  ));
}


}

// dart format on
