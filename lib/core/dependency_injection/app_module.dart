import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/service/api_client.dart';
import 'package:taskora/core/service/dio_factory.dart';
import 'package:taskora/core/service/location_service.dart';
import 'package:taskora/core/shared/cubits/app_cubit/app_cubit.dart';
import 'package:taskora/core/shared/cubits/language_cubit/language_cubit.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/features/ads/data/repositories/advertisements_repository.dart';
import 'package:taskora/features/ads/presentation/cubits/ad_details_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisement_form_data_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/create_advertisement_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/product_categories_cubit.dart';
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_details_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_form_data_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auctions_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_details_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_bids_cubit.dart';
import 'package:taskora/features/auctions/presentation/cubits/create_auction_cubit.dart';
import 'package:taskora/features/auth/login/presentation/cubits/login_cubit.dart';
import 'package:taskora/features/auth/profile/data/repositories/profile_repository.dart';
import 'package:taskora/features/auth/profile/presentation/cubits/update_profile_cubit.dart';
import 'package:taskora/features/auth/register/presentation/cubits/register_cubit.dart';
import 'package:taskora/features/auth/verify_account/presentation/cubits/resend_otp_cubit.dart';
import 'package:taskora/features/auth/verify_account/presentation/cubits/verify_account_cubit.dart';
import 'package:taskora/features/booking/presentation/cubits/branches_cubit.dart';
import 'package:taskora/features/booking/presentation/cubits/review_order_cubit.dart';
import 'package:taskora/features/cart/presentation/cubits/cart_cubit.dart';
import 'package:taskora/features/comments/data/repositories/comments_repository.dart';
import 'package:taskora/features/comments/presentation/cubits/comments_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_comment_cubit.dart';
import 'package:taskora/features/comments/presentation/cubits/post_review_cubit.dart';
import 'package:taskora/features/gifts/data/repositories/send_gift_repository.dart';
import 'package:taskora/features/gifts/presentation/cubits/send_gift_cubit.dart';
import 'package:taskora/features/location/data/repositories/location_update_repository.dart';
import 'package:taskora/features/location/domain/services/location_update_service.dart';
import 'package:taskora/features/location/presentation/cubits/add_location/add_location_cubit.dart';
import 'package:taskora/features/location/presentation/cubits/location_list/location_list_cubit.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart';
import 'package:taskora/features/main/offers/data/repositories/offers_repository.dart';
import 'package:taskora/features/main/offers/domain/services/offers_service.dart';
import 'package:taskora/features/main/offers/presentation/cubits/offers_cubit.dart';
import 'package:taskora/features/main/orders/data/repositories/orders_repository.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_cubit.dart';
import 'package:taskora/features/main/orders/presentation/cubits/order_details_cubit.dart';
import 'package:taskora/features/main/orders/presentation/cubits/orders_cubit.dart';
import 'package:taskora/features/packages/data/repositories/packages_repository.dart';
import 'package:taskora/features/packages/domain/services/packages_service.dart';
import 'package:taskora/features/packages/presentation/cubits/packages_cubit.dart';
import 'package:taskora/features/packages/presentation/cubits/subscription_cubit.dart';
import 'package:taskora/features/pages/data/repositories/pages_repository_impl.dart';
import 'package:taskora/features/pages/domain/repositories/pages_repository.dart';
import 'package:taskora/features/pages/presentation/cubits/about_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/contact_us_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/faq_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/privacy_policy_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/send_message_cubit.dart';
import 'package:taskora/features/search/presentation/cubits/search_cubit.dart';
import 'package:taskora/features/service_details/data/repositories/service_details_repository.dart';
import 'package:taskora/features/service_details/domain/services/service_details_service.dart';
import 'package:taskora/features/service_details/presentation/cubits/service_details_cubit.dart';
import 'package:taskora/features/services/data/repositories/services_repository.dart';
import 'package:taskora/features/sliders/presentation/cubits/sliders_cubit.dart';
import 'package:taskora/features/wallet/data/repositories/wallet_repository.dart';
import 'package:taskora/features/wallet/presentation/cubits/balance_cubit.dart';
import 'package:taskora/features/wallet/presentation/cubits/charge_wallet_cubit.dart';

@module
abstract class AppModule {
  /// Cubits -> useCases -> Repos -> Services

  /// <!------ Location Service ------->
  @lazySingleton
  LocationService getLocationService() => LocationService();

  @injectable
  LocationListCubit get locationListCubit => LocationListCubit();

  @injectable
  AddLocationCubit get addLocationCubit => AddLocationCubit();

  @lazySingleton
  LocationUpdateRepository get locationUpdateRepository =>
      LocationUpdateRepository();

  @lazySingleton
  LocationUpdateService get locationUpdateService => LocationUpdateService();

  @lazySingleton
  PackagesRepository get packagesRepository => PackagesRepository();

  @lazySingleton
  PackagesService get packagesService => PackagesService();

  @injectable
  PackagesCubit get packagesCubit => PackagesCubit();

  @lazySingleton
  OffersRepository get offersRepository => OffersRepository();

  @lazySingleton
  OffersService get offersService => OffersService();

  @injectable
  OffersCubit get offersCubit => OffersCubit();

  @injectable
  SubscriptionCubit get subscriptionCubit => SubscriptionCubit();

  @lazySingleton
  ServiceDetailsRepository get serviceDetailsRepository =>
      ServiceDetailsRepository();

  @lazySingleton
  ServiceDetailsService get serviceDetailsService => ServiceDetailsService();

  @injectable
  ServiceDetailsCubit get serviceDetailsCubit => ServiceDetailsCubit();

  /// <!------ Pages ------->
  @lazySingleton
  PagesRepository get pagesRepository => PagesRepositoryImpl();

  @injectable
  AboutCubit get aboutCubit => AboutCubit(pagesRepository);

  @injectable
  PrivacyPolicyCubit get privacyPolicyCubit =>
      PrivacyPolicyCubit(pagesRepository);

  @injectable
  FaqCubit get faqCubit => FaqCubit(pagesRepository);

  @injectable
  ContactUsCubit get contactUsCubit => ContactUsCubit(pagesRepository);

  @injectable
  SendMessageCubit get sendMessageCubit => SendMessageCubit();

  /// <!------ User Cubit ------->
  @injectable
  UserCubit get userCubit => UserCubit();

  /// <!------ Profile ------->
  @factoryMethod
  ProfileRepository getProfileRepository(ApiClient apiClient, Dio dio) =>
      ProfileRepository(apiClient, dio);

  @injectable
  UpdateProfileCubit get updateProfileCubit => UpdateProfileCubit(
    di<ProfileRepository>(),
    di<UserCubit>(),
  );

  /// <!------ Language Cubit ------->
  @injectable
  LanguageCubit get languageCubit => LanguageCubit();

  /// <!------ Login Cubit ------->
  @injectable
  LoginCubit get loginCubit => LoginCubit();

  /// <!------ Register Cubit ------->
  @injectable
  RegisterCubit get registerCubit => RegisterCubit();

  /// <!------ Resend OTP Cubit ------->
  @injectable
  ResendOtpCubit get resendOtpCubit => ResendOtpCubit();

  /// <!------ Verify Account Cubit ------->
  @injectable
  VerifyAccountCubit get verifyAccountCubit => VerifyAccountCubit();

  /// <!------ Sliders Cubit ------->
  @injectable
  SlidersCubit get slidersCubit => SlidersCubit();

  /// <!------ Categories Cubit ------->
  @injectable
  CategoriesCubit get categoriesCubit => CategoriesCubit();

  /// <!------ Orders ------->
  @lazySingleton
  OrdersRepository get ordersRepository => OrdersRepository();

  @injectable
  OrdersCubit get ordersCubit => OrdersCubit();

  @injectable
  CreateOrderCubit get createOrderCubit => CreateOrderCubit();

  @injectable
  ReviewOrderCubit get reviewOrderCubit => ReviewOrderCubit();

  @injectable
  OrderDetailsCubit get orderDetailsCubit => OrderDetailsCubit();

  @injectable
  BranchesCubit get branchesCubit => BranchesCubit();

  /// <!------ Gift Cards ------->

  /// <!------ Send Gift ------->
  @lazySingleton
  SendGiftRepository get sendGiftRepository => SendGiftRepository();

  @injectable
  SendGiftCubit get sendGiftCubit => SendGiftCubit();

  /// <!------ Advertisements ------->
  @factoryMethod
  AdvertisementsRepository getAdvertisementsRepository(
    ApiClient apiClient,
  ) => AdvertisementsRepository(apiClient);

  @injectable
  CreateAdvertisementCubit get createAdvertisementCubit =>
      CreateAdvertisementCubit();

  @lazySingleton
  AdvertisementFormDataCubit get advertisementFormDataCubit =>
      AdvertisementFormDataCubit();

  @injectable
  AdvertisementsCubit get advertisementsCubit => AdvertisementsCubit();

  @injectable
  AdDetailsCubit get adDetailsCubit => AdDetailsCubit();

  @injectable
  ProductCategoriesCubit get productCategoriesCubit => ProductCategoriesCubit();

  /// <!------ Auctions ------->
  @factoryMethod
  AuctionsRepository getAuctionsRepository(
    ApiClient apiClient,
  ) => AuctionsRepository(apiClient);

  @injectable
  AuctionsCubit get auctionsCubit => AuctionsCubit();

  @injectable
  CreateAuctionCubit get createAuctionCubit => CreateAuctionCubit();

  @lazySingleton
  AuctionFormDataCubit get auctionFormDataCubit => AuctionFormDataCubit();

  @injectable
  AuctionDetailsCubit get auctionDetailsCubit => AuctionDetailsCubit();

  @injectable
  AuctionBidsCubit get auctionBidsCubit => AuctionBidsCubit();

  /// <!------ Comments ------->
  @factoryMethod
  CommentsRepository getCommentsRepository(ApiClient apiClient) =>
      CommentsRepository(apiClient);

  @injectable
  CommentsCubit get commentsCubit => CommentsCubit();

  @injectable
  PostCommentCubit get postCommentCubit => PostCommentCubit();

  @injectable
  PostReviewCubit get postReviewCubit => PostReviewCubit();

  /// <!------ Services ------->
  @factoryMethod
  ServicesRepository getServicesRepository(
    ApiClient apiClient,
  ) => ServicesRepository(apiClient);

  /// <!------ Search ------->
  @injectable
  SearchCubit get searchCubit => SearchCubit();

  /// <!------ Wallet ------->
  @lazySingleton
  WalletRepository get walletRepository => WalletRepository();

  @lazySingleton
  BalanceCubit get balanceCubit => BalanceCubit();

  @injectable
  ChargeWalletCubit get chargeWalletCubit => ChargeWalletCubit();

  @lazySingleton
  CartCubit get cartCubit => CartCubit();

  // FCM Token Cubit provided via @injectable on the cubit class

  /// <!------ APP MODULE ------->
  @factoryMethod
  AppCubit getAppCubit() => AppCubit();

  /// <!------ API CLIENT ------->
  @preResolve
  Future<Dio> get dio async => DioFactory.initializeDio();

  @lazySingleton
  ApiClient getApiClient(Dio dio) => ApiClient(dio);

  /// <!------ EXTERNAL ------->
  @preResolve
  Future<SharedPreferences> get prefs async => SharedPreferences.getInstance();
}
