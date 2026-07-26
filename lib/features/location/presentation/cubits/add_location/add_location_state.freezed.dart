// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'add_location_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AddLocationState {

 LatLng? get selectedLocation; String get address; bool get isLoading; bool get isSaving; String? get errorMessage;
/// Create a copy of AddLocationState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AddLocationStateCopyWith<AddLocationState> get copyWith => _$AddLocationStateCopyWithImpl<AddLocationState>(this as AddLocationState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddLocationState&&(identical(other.selectedLocation, selectedLocation) || other.selectedLocation == selectedLocation)&&(identical(other.address, address) || other.address == address)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,selectedLocation,address,isLoading,isSaving,errorMessage);

@override
String toString() {
  return 'AddLocationState(selectedLocation: $selectedLocation, address: $address, isLoading: $isLoading, isSaving: $isSaving, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $AddLocationStateCopyWith<$Res>  {
  factory $AddLocationStateCopyWith(AddLocationState value, $Res Function(AddLocationState) _then) = _$AddLocationStateCopyWithImpl;
@useResult
$Res call({
 LatLng? selectedLocation, String address, bool isLoading, bool isSaving, String? errorMessage
});




}
/// @nodoc
class _$AddLocationStateCopyWithImpl<$Res>
    implements $AddLocationStateCopyWith<$Res> {
  _$AddLocationStateCopyWithImpl(this._self, this._then);

  final AddLocationState _self;
  final $Res Function(AddLocationState) _then;

/// Create a copy of AddLocationState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? selectedLocation = freezed,Object? address = null,Object? isLoading = null,Object? isSaving = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
selectedLocation: freezed == selectedLocation ? _self.selectedLocation : selectedLocation // ignore: cast_nullable_to_non_nullable
as LatLng?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AddLocationState].
extension AddLocationStatePatterns on AddLocationState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AddLocationState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddLocationState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AddLocationState value)  $default,){
final _that = this;
switch (_that) {
case _AddLocationState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AddLocationState value)?  $default,){
final _that = this;
switch (_that) {
case _AddLocationState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LatLng? selectedLocation,  String address,  bool isLoading,  bool isSaving,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddLocationState() when $default != null:
return $default(_that.selectedLocation,_that.address,_that.isLoading,_that.isSaving,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LatLng? selectedLocation,  String address,  bool isLoading,  bool isSaving,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _AddLocationState():
return $default(_that.selectedLocation,_that.address,_that.isLoading,_that.isSaving,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LatLng? selectedLocation,  String address,  bool isLoading,  bool isSaving,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _AddLocationState() when $default != null:
return $default(_that.selectedLocation,_that.address,_that.isLoading,_that.isSaving,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _AddLocationState implements AddLocationState {
  const _AddLocationState({this.selectedLocation, this.address = '', this.isLoading = false, this.isSaving = false, this.errorMessage});
  

@override final  LatLng? selectedLocation;
@override@JsonKey() final  String address;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isSaving;
@override final  String? errorMessage;

/// Create a copy of AddLocationState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddLocationStateCopyWith<_AddLocationState> get copyWith => __$AddLocationStateCopyWithImpl<_AddLocationState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddLocationState&&(identical(other.selectedLocation, selectedLocation) || other.selectedLocation == selectedLocation)&&(identical(other.address, address) || other.address == address)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isSaving, isSaving) || other.isSaving == isSaving)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,selectedLocation,address,isLoading,isSaving,errorMessage);

@override
String toString() {
  return 'AddLocationState(selectedLocation: $selectedLocation, address: $address, isLoading: $isLoading, isSaving: $isSaving, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$AddLocationStateCopyWith<$Res> implements $AddLocationStateCopyWith<$Res> {
  factory _$AddLocationStateCopyWith(_AddLocationState value, $Res Function(_AddLocationState) _then) = __$AddLocationStateCopyWithImpl;
@override @useResult
$Res call({
 LatLng? selectedLocation, String address, bool isLoading, bool isSaving, String? errorMessage
});




}
/// @nodoc
class __$AddLocationStateCopyWithImpl<$Res>
    implements _$AddLocationStateCopyWith<$Res> {
  __$AddLocationStateCopyWithImpl(this._self, this._then);

  final _AddLocationState _self;
  final $Res Function(_AddLocationState) _then;

/// Create a copy of AddLocationState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? selectedLocation = freezed,Object? address = null,Object? isLoading = null,Object? isSaving = null,Object? errorMessage = freezed,}) {
  return _then(_AddLocationState(
selectedLocation: freezed == selectedLocation ? _self.selectedLocation : selectedLocation // ignore: cast_nullable_to_non_nullable
as LatLng?,address: null == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isSaving: null == isSaving ? _self.isSaving : isSaving // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
