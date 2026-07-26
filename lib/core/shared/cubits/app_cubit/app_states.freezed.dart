// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_states.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AppStates {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppStates);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppStates()';
}


}

/// @nodoc
class $AppStatesCopyWith<$Res>  {
$AppStatesCopyWith(AppStates _, $Res Function(AppStates) __);
}


/// Adds pattern-matching-related methods to [AppStates].
extension AppStatesPatterns on AppStates {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Initial value)?  initial,TResult Function( Loading value)?  loading,TResult Function( NoInternet value)?  noInternet,TResult Function( NoCredentials value)?  noCredentials,TResult Function( Onboarding value)?  onboarding,TResult Function( LoggedIn value)?  loggedIn,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case NoInternet() when noInternet != null:
return noInternet(_that);case NoCredentials() when noCredentials != null:
return noCredentials(_that);case Onboarding() when onboarding != null:
return onboarding(_that);case LoggedIn() when loggedIn != null:
return loggedIn(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Initial value)  initial,required TResult Function( Loading value)  loading,required TResult Function( NoInternet value)  noInternet,required TResult Function( NoCredentials value)  noCredentials,required TResult Function( Onboarding value)  onboarding,required TResult Function( LoggedIn value)  loggedIn,}){
final _that = this;
switch (_that) {
case _Initial():
return initial(_that);case Loading():
return loading(_that);case NoInternet():
return noInternet(_that);case NoCredentials():
return noCredentials(_that);case Onboarding():
return onboarding(_that);case LoggedIn():
return loggedIn(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Initial value)?  initial,TResult? Function( Loading value)?  loading,TResult? Function( NoInternet value)?  noInternet,TResult? Function( NoCredentials value)?  noCredentials,TResult? Function( Onboarding value)?  onboarding,TResult? Function( LoggedIn value)?  loggedIn,}){
final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial(_that);case Loading() when loading != null:
return loading(_that);case NoInternet() when noInternet != null:
return noInternet(_that);case NoCredentials() when noCredentials != null:
return noCredentials(_that);case Onboarding() when onboarding != null:
return onboarding(_that);case LoggedIn() when loggedIn != null:
return loggedIn(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  noInternet,TResult Function()?  noCredentials,TResult Function()?  onboarding,TResult Function()?  loggedIn,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case NoInternet() when noInternet != null:
return noInternet();case NoCredentials() when noCredentials != null:
return noCredentials();case Onboarding() when onboarding != null:
return onboarding();case LoggedIn() when loggedIn != null:
return loggedIn();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  noInternet,required TResult Function()  noCredentials,required TResult Function()  onboarding,required TResult Function()  loggedIn,}) {final _that = this;
switch (_that) {
case _Initial():
return initial();case Loading():
return loading();case NoInternet():
return noInternet();case NoCredentials():
return noCredentials();case Onboarding():
return onboarding();case LoggedIn():
return loggedIn();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  noInternet,TResult? Function()?  noCredentials,TResult? Function()?  onboarding,TResult? Function()?  loggedIn,}) {final _that = this;
switch (_that) {
case _Initial() when initial != null:
return initial();case Loading() when loading != null:
return loading();case NoInternet() when noInternet != null:
return noInternet();case NoCredentials() when noCredentials != null:
return noCredentials();case Onboarding() when onboarding != null:
return onboarding();case LoggedIn() when loggedIn != null:
return loggedIn();case _:
  return null;

}
}

}

/// @nodoc


class _Initial implements AppStates {
  const _Initial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppStates.initial()';
}


}




/// @nodoc


class Loading implements AppStates {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppStates.loading()';
}


}




/// @nodoc


class NoInternet implements AppStates {
  const NoInternet();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoInternet);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppStates.noInternet()';
}


}




/// @nodoc


class NoCredentials implements AppStates {
  const NoCredentials();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoCredentials);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppStates.noCredentials()';
}


}




/// @nodoc


class Onboarding implements AppStates {
  const Onboarding();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Onboarding);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppStates.onboarding()';
}


}




/// @nodoc


class LoggedIn implements AppStates {
  const LoggedIn();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoggedIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AppStates.loggedIn()';
}


}




// dart format on
