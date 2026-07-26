// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'google_maps_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GoogleMapsState {

 LatLng? get selectedLocation; Set<Marker> get markers; bool get isMapReady; bool get isLoadingCurrentLocation; String? get address; String? get errorMessage;
/// Create a copy of GoogleMapsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GoogleMapsStateCopyWith<GoogleMapsState> get copyWith => _$GoogleMapsStateCopyWithImpl<GoogleMapsState>(this as GoogleMapsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GoogleMapsState&&(identical(other.selectedLocation, selectedLocation) || other.selectedLocation == selectedLocation)&&const DeepCollectionEquality().equals(other.markers, markers)&&(identical(other.isMapReady, isMapReady) || other.isMapReady == isMapReady)&&(identical(other.isLoadingCurrentLocation, isLoadingCurrentLocation) || other.isLoadingCurrentLocation == isLoadingCurrentLocation)&&(identical(other.address, address) || other.address == address)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,selectedLocation,const DeepCollectionEquality().hash(markers),isMapReady,isLoadingCurrentLocation,address,errorMessage);

@override
String toString() {
  return 'GoogleMapsState(selectedLocation: $selectedLocation, markers: $markers, isMapReady: $isMapReady, isLoadingCurrentLocation: $isLoadingCurrentLocation, address: $address, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $GoogleMapsStateCopyWith<$Res>  {
  factory $GoogleMapsStateCopyWith(GoogleMapsState value, $Res Function(GoogleMapsState) _then) = _$GoogleMapsStateCopyWithImpl;
@useResult
$Res call({
 LatLng? selectedLocation, Set<Marker> markers, bool isMapReady, bool isLoadingCurrentLocation, String? address, String? errorMessage
});




}
/// @nodoc
class _$GoogleMapsStateCopyWithImpl<$Res>
    implements $GoogleMapsStateCopyWith<$Res> {
  _$GoogleMapsStateCopyWithImpl(this._self, this._then);

  final GoogleMapsState _self;
  final $Res Function(GoogleMapsState) _then;

/// Create a copy of GoogleMapsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedLocation = freezed,Object? markers = null,Object? isMapReady = null,Object? isLoadingCurrentLocation = null,Object? address = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
selectedLocation: freezed == selectedLocation ? _self.selectedLocation : selectedLocation // ignore: cast_nullable_to_non_nullable
as LatLng?,markers: null == markers ? _self.markers : markers // ignore: cast_nullable_to_non_nullable
as Set<Marker>,isMapReady: null == isMapReady ? _self.isMapReady : isMapReady // ignore: cast_nullable_to_non_nullable
as bool,isLoadingCurrentLocation: null == isLoadingCurrentLocation ? _self.isLoadingCurrentLocation : isLoadingCurrentLocation // ignore: cast_nullable_to_non_nullable
as bool,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [GoogleMapsState].
extension GoogleMapsStatePatterns on GoogleMapsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GoogleMapsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GoogleMapsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GoogleMapsState value)  $default,){
final _that = this;
switch (_that) {
case _GoogleMapsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GoogleMapsState value)?  $default,){
final _that = this;
switch (_that) {
case _GoogleMapsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LatLng? selectedLocation,  Set<Marker> markers,  bool isMapReady,  bool isLoadingCurrentLocation,  String? address,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GoogleMapsState() when $default != null:
return $default(_that.selectedLocation,_that.markers,_that.isMapReady,_that.isLoadingCurrentLocation,_that.address,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LatLng? selectedLocation,  Set<Marker> markers,  bool isMapReady,  bool isLoadingCurrentLocation,  String? address,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _GoogleMapsState():
return $default(_that.selectedLocation,_that.markers,_that.isMapReady,_that.isLoadingCurrentLocation,_that.address,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LatLng? selectedLocation,  Set<Marker> markers,  bool isMapReady,  bool isLoadingCurrentLocation,  String? address,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _GoogleMapsState() when $default != null:
return $default(_that.selectedLocation,_that.markers,_that.isMapReady,_that.isLoadingCurrentLocation,_that.address,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _GoogleMapsState implements GoogleMapsState {
  const _GoogleMapsState({this.selectedLocation, final  Set<Marker> markers = const {}, this.isMapReady = false, this.isLoadingCurrentLocation = false, this.address, this.errorMessage}): _markers = markers;
  

@override final  LatLng? selectedLocation;
 final  Set<Marker> _markers;
@override@JsonKey() Set<Marker> get markers {
  if (_markers is EqualUnmodifiableSetView) return _markers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableSetView(_markers);
}

@override@JsonKey() final  bool isMapReady;
@override@JsonKey() final  bool isLoadingCurrentLocation;
@override final  String? address;
@override final  String? errorMessage;

/// Create a copy of GoogleMapsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GoogleMapsStateCopyWith<_GoogleMapsState> get copyWith => __$GoogleMapsStateCopyWithImpl<_GoogleMapsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _GoogleMapsState&&(identical(other.selectedLocation, selectedLocation) || other.selectedLocation == selectedLocation)&&const DeepCollectionEquality().equals(other._markers, _markers)&&(identical(other.isMapReady, isMapReady) || other.isMapReady == isMapReady)&&(identical(other.isLoadingCurrentLocation, isLoadingCurrentLocation) || other.isLoadingCurrentLocation == isLoadingCurrentLocation)&&(identical(other.address, address) || other.address == address)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,selectedLocation,const DeepCollectionEquality().hash(_markers),isMapReady,isLoadingCurrentLocation,address,errorMessage);

@override
String toString() {
  return 'GoogleMapsState(selectedLocation: $selectedLocation, markers: $markers, isMapReady: $isMapReady, isLoadingCurrentLocation: $isLoadingCurrentLocation, address: $address, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$GoogleMapsStateCopyWith<$Res> implements $GoogleMapsStateCopyWith<$Res> {
  factory _$GoogleMapsStateCopyWith(_GoogleMapsState value, $Res Function(_GoogleMapsState) _then) = __$GoogleMapsStateCopyWithImpl;
@override @useResult
$Res call({
 LatLng? selectedLocation, Set<Marker> markers, bool isMapReady, bool isLoadingCurrentLocation, String? address, String? errorMessage
});




}
/// @nodoc
class __$GoogleMapsStateCopyWithImpl<$Res>
    implements _$GoogleMapsStateCopyWith<$Res> {
  __$GoogleMapsStateCopyWithImpl(this._self, this._then);

  final _GoogleMapsState _self;
  final $Res Function(_GoogleMapsState) _then;

/// Create a copy of GoogleMapsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedLocation = freezed,Object? markers = null,Object? isMapReady = null,Object? isLoadingCurrentLocation = null,Object? address = freezed,Object? errorMessage = freezed,}) {
  return _then(_GoogleMapsState(
selectedLocation: freezed == selectedLocation ? _self.selectedLocation : selectedLocation // ignore: cast_nullable_to_non_nullable
as LatLng?,markers: null == markers ? _self._markers : markers // ignore: cast_nullable_to_non_nullable
as Set<Marker>,isMapReady: null == isMapReady ? _self.isMapReady : isMapReady // ignore: cast_nullable_to_non_nullable
as bool,isLoadingCurrentLocation: null == isLoadingCurrentLocation ? _self.isLoadingCurrentLocation : isLoadingCurrentLocation // ignore: cast_nullable_to_non_nullable
as bool,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
