# Taskora — Client App

The client side of a two-sided home-services marketplace: browse services, book providers, track the job on the map, and pay and review when it is done.

Companion provider app: https://github.com/AbdallahMohsen22/taskora_provider

## Features

- Service catalog browsing and booking
- Real-time provider tracking on Google Maps
- In-app notifications (Firebase Cloud Messaging + local notifications)
- Media attachments with bookings (image picker)
- Video content (video_player)
- Offline-first caching with Hive
- Multi-language support (intl)

## Tech stack

- Flutter / Dart
- State management: BLoC/Cubit (flutter_bloc, hydrated_bloc)
- Networking: Dio + Retrofit, HTTP/2, cache and smart-retry interceptors
- Dependency injection: get_it + injectable
- Immutable models: Freezed
- Firebase: Cloud Messaging, Crashlytics
- Local storage: Hive
