# Flutter's own embedding classes are kept automatically via the consumer
# rules bundled in the engine artifact, so nothing is needed for them here.

# Firebase (Crashlytics / Messaging / Analytics) resolve some components via
# reflection at runtime; most of this is already covered by each AAR's own
# consumer rules, but keeping the packages whole avoids surprises.
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Google Play services / Maps.
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**

# Play Core (used by the Flutter engine for deferred components / Play Store
# split installs).
-keep class com.google.android.play.core.** { *; }
-dontwarn com.google.android.play.core.**

# flutter_local_notifications schedules alarms/receivers that Android
# recreates by class name after a reboot; obfuscating or stripping them
# breaks that lookup.
-keep class com.dexterous.** { *; }

# Keep JNI-called native methods.
-keepclasseswithmembernames class * {
    native <methods>;
}

# Keep Parcelable CREATOR fields (Android recreates these by reflection).
-keepclassmembers class * implements android.os.Parcelable {
    public static final ** CREATOR;
}

# Keep enum values()/valueOf(), used internally by several libraries.
-keepclassmembers enum * {
    public static **[] values();
    public static ** valueOf(java.lang.String);
}
