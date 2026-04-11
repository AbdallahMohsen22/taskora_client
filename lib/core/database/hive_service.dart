import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskora/core/constants/cache_constants.dart';
import 'package:taskora/core/shared/models/user_model.dart';

/// HiveService is an abstract class that defines the blueprint for
/// Hive operations such as initialization.
abstract class HiveService {
  /// Initializes Hive and performs any necessary setup.
  Future<void> init();
}

/// NativeHiveService is a concrete implementation of the HiveService abstract class.
/// It manages Hive initialization and registering Hive adapters.
class NativeHiveService extends HiveService {
  /// Initializes Hive for Flutter and registers custom adapters for your data types.
  @override
  Future<void> init() async {
    // Initialize Hive for Flutter
    await Hive.initFlutter();

    // Register all necessary adapters
    await _registerAdapters();

    // Open the box for storing UserModel objects
    // This ensures the box is ready for use throughout the app
    await Hive.openBox<UserModel>(CacheConstants.userBoxName);
  }

  /// Registers custom adapters for Hive.
  /// Adapters allow Hive to handle custom objects.
  static Future<void> _registerAdapters() async {
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(UserModelAdapter());
    }
    // Add other adapters here
  }
}

/// HiveFactory is a factory class that creates and initializes the HiveService
/// It ensures that Hive is only initialized once throughout the app's lifecycle.
class HiveFactory {
  static bool _initComplete = false;
  static HiveService? _instance;

  /// Creates an instance of HiveService (NativeHiveService in this case).
  /// This ensures that Hive is initialized before returning the service.
  static Future<HiveService> create() async {
    if (_instance != null && _initComplete) {
      return _instance!;
    }

    final HiveService service = NativeHiveService();

    // Ensure Hive initialization happens only once
    if (!_initComplete) {
      await service.init(); // Calls the init method to set up Hive
      _initComplete = true;
      _instance = service;
    }

    return _instance!; // Return the initialized service
  }
}
