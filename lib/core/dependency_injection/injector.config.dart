// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:taskora/core/dependency_injection/app_module.dart' as _i924;
import 'package:taskora/core/service/api_client.dart' as _i848;
import 'package:taskora/core/service/location_service.dart' as _i37;
import 'package:taskora/core/shared/cubits/app_cubit/app_cubit.dart' as _i467;
import 'package:taskora/core/shared/cubits/language_cubit/language_cubit.dart'
    as _i103;
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart' as _i917;
import 'package:taskora/features/ads/data/repositories/advertisements_repository.dart'
    as _i591;
import 'package:taskora/features/ads/presentation/cubits/ad_details_cubit.dart'
    as _i447;
import 'package:taskora/features/ads/presentation/cubits/advertisement_form_data_cubit.dart'
    as _i686;
import 'package:taskora/features/ads/presentation/cubits/advertisements_cubit.dart'
    as _i89;
import 'package:taskora/features/ads/presentation/cubits/create_advertisement_cubit.dart'
    as _i522;
import 'package:taskora/features/auctions/data/repositories/auctions_repository.dart'
    as _i838;
import 'package:taskora/features/auctions/presentation/cubits/auction_bids_cubit.dart'
    as _i539;
import 'package:taskora/features/auctions/presentation/cubits/auction_details_cubit.dart'
    as _i47;
import 'package:taskora/features/auctions/presentation/cubits/auction_form_data_cubit.dart'
    as _i225;
import 'package:taskora/features/auctions/presentation/cubits/auctions_cubit.dart'
    as _i604;
import 'package:taskora/features/auctions/presentation/cubits/create_auction_cubit.dart'
    as _i116;
import 'package:taskora/features/auth/login/data/repositories/login_repository.dart'
    as _i41;
import 'package:taskora/features/auth/login/presentation/cubits/login_cubit.dart'
    as _i670;
import 'package:taskora/features/auth/profile/data/repositories/profile_repository.dart'
    as _i438;
import 'package:taskora/features/auth/profile/presentation/cubits/update_profile_cubit.dart'
    as _i906;
import 'package:taskora/features/auth/register/data/repositories/register_repository.dart'
    as _i938;
import 'package:taskora/features/auth/register/presentation/cubits/register_cubit.dart'
    as _i917;
import 'package:taskora/features/auth/verify_account/data/repositories/resend_otp_repository.dart'
    as _i549;
import 'package:taskora/features/auth/verify_account/data/repositories/verify_account_repository.dart'
    as _i224;
import 'package:taskora/features/auth/verify_account/presentation/cubits/resend_otp_cubit.dart'
    as _i329;
import 'package:taskora/features/auth/verify_account/presentation/cubits/verify_account_cubit.dart'
    as _i287;
import 'package:taskora/features/booking/presentation/cubits/branches_cubit.dart'
    as _i356;
import 'package:taskora/features/booking/presentation/cubits/review_order_cubit.dart'
    as _i139;
import 'package:taskora/features/cart/presentation/cubits/cart_cubit.dart'
    as _i732;
import 'package:taskora/features/chat/data/repositories/chat_repository.dart'
    as _i1046;
import 'package:taskora/features/chat/presentation/cubits/chat_cubit.dart'
    as _i728;
import 'package:taskora/features/chat/presentation/cubits/my_chats_list_cubit.dart'
    as _i433;
import 'package:taskora/features/comments/data/repositories/comments_repository.dart'
    as _i44;
import 'package:taskora/features/comments/presentation/cubits/comments_cubit.dart'
    as _i901;
import 'package:taskora/features/comments/presentation/cubits/post_comment_cubit.dart'
    as _i155;
import 'package:taskora/features/comments/presentation/cubits/post_review_cubit.dart'
    as _i300;
import 'package:taskora/features/favorites/presentation/cubits/favorites_cubit.dart'
    as _i428;
import 'package:taskora/features/gifts/data/repositories/gift_cards_repository.dart'
    as _i392;
import 'package:taskora/features/gifts/data/repositories/send_gift_repository.dart'
    as _i616;
import 'package:taskora/features/gifts/domain/services/gift_cards_service.dart'
    as _i188;
import 'package:taskora/features/gifts/domain/services/send_gift_service.dart'
    as _i12;
import 'package:taskora/features/gifts/presentation/cubits/gift_cards_cubit.dart'
    as _i791;
import 'package:taskora/features/gifts/presentation/cubits/send_gift_cubit.dart'
    as _i60;
import 'package:taskora/features/location/data/repositories/location_update_repository.dart'
    as _i136;
import 'package:taskora/features/location/domain/services/location_update_service.dart'
    as _i928;
import 'package:taskora/features/location/presentation/cubits/add_location/add_location_cubit.dart'
    as _i110;
import 'package:taskora/features/location/presentation/cubits/location_list/location_list_cubit.dart'
    as _i532;
import 'package:taskora/features/main/home/data/repositories/categories_repository.dart'
    as _i991;
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart'
    as _i194;
import 'package:taskora/features/main/offers/data/repositories/offers_repository.dart'
    as _i853;
import 'package:taskora/features/main/offers/domain/services/offers_service.dart'
    as _i48;
import 'package:taskora/features/main/offers/presentation/cubits/offers_cubit.dart'
    as _i100;
import 'package:taskora/features/main/orders/data/repositories/orders_repository.dart'
    as _i944;
import 'package:taskora/features/main/orders/presentation/cubits/create_order_cubit.dart'
    as _i332;
import 'package:taskora/features/main/orders/presentation/cubits/order_details_cubit.dart'
    as _i545;
import 'package:taskora/features/main/orders/presentation/cubits/orders_cubit.dart'
    as _i761;
import 'package:taskora/features/notifications/data/repositories/fcm_token_repository.dart'
    as _i613;
import 'package:taskora/features/notifications/data/repositories/notifications_repository.dart'
    as _i413;
import 'package:taskora/features/notifications/presentation/cubits/fcm_token_cubit.dart'
    as _i780;
import 'package:taskora/features/notifications/presentation/cubits/notifications_cubit.dart'
    as _i428;
import 'package:taskora/features/notifications/presentation/cubits/unread_count_cubit.dart'
    as _i612;
import 'package:taskora/features/packages/data/repositories/packages_repository.dart'
    as _i218;
import 'package:taskora/features/packages/domain/services/packages_service.dart'
    as _i105;
import 'package:taskora/features/packages/presentation/cubits/packages_cubit.dart'
    as _i875;
import 'package:taskora/features/packages/presentation/cubits/subscription_cubit.dart'
    as _i477;
import 'package:taskora/features/pages/domain/repositories/pages_repository.dart'
    as _i140;
import 'package:taskora/features/pages/presentation/cubits/about_cubit.dart'
    as _i1058;
import 'package:taskora/features/pages/presentation/cubits/contact_us_cubit.dart'
    as _i521;
import 'package:taskora/features/pages/presentation/cubits/faq_cubit.dart'
    as _i102;
import 'package:taskora/features/pages/presentation/cubits/privacy_policy_cubit.dart'
    as _i572;
import 'package:taskora/features/pages/presentation/cubits/send_message_cubit.dart'
    as _i270;
import 'package:taskora/features/search/presentation/cubits/search_cubit.dart'
    as _i247;
import 'package:taskora/features/service_details/data/repositories/service_details_repository.dart'
    as _i917;
import 'package:taskora/features/service_details/domain/services/service_details_service.dart'
    as _i401;
import 'package:taskora/features/service_details/presentation/cubits/service_details_cubit.dart'
    as _i656;
import 'package:taskora/features/services/data/repositories/services_repository.dart'
    as _i644;
import 'package:taskora/features/sliders/data/repositories/sliders_repository.dart'
    as _i104;
import 'package:taskora/features/sliders/presentation/cubits/sliders_cubit.dart'
    as _i508;
import 'package:taskora/features/wallet/data/repositories/wallet_repository.dart'
    as _i126;
import 'package:taskora/features/wallet/presentation/cubits/balance_cubit.dart'
    as _i767;
import 'package:taskora/features/wallet/presentation/cubits/charge_wallet_cubit.dart'
    as _i507;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.factory<_i532.LocationListCubit>(() => appModule.locationListCubit);
    gh.factory<_i110.AddLocationCubit>(() => appModule.addLocationCubit);
    gh.factory<_i875.PackagesCubit>(() => appModule.packagesCubit);
    gh.factory<_i100.OffersCubit>(() => appModule.offersCubit);
    gh.factory<_i477.SubscriptionCubit>(() => appModule.subscriptionCubit);
    gh.factory<_i656.ServiceDetailsCubit>(() => appModule.serviceDetailsCubit);
    gh.factory<_i1058.AboutCubit>(() => appModule.aboutCubit);
    gh.factory<_i572.PrivacyPolicyCubit>(() => appModule.privacyPolicyCubit);
    gh.factory<_i102.FaqCubit>(() => appModule.faqCubit);
    gh.factory<_i521.ContactUsCubit>(() => appModule.contactUsCubit);
    gh.factory<_i270.SendMessageCubit>(() => appModule.sendMessageCubit);
    gh.factory<_i917.UserCubit>(() => appModule.userCubit);
    gh.factory<_i906.UpdateProfileCubit>(() => appModule.updateProfileCubit);
    gh.factory<_i103.LanguageCubit>(() => appModule.languageCubit);
    gh.factory<_i670.LoginCubit>(() => appModule.loginCubit);
    gh.factory<_i917.RegisterCubit>(() => appModule.registerCubit);
    gh.factory<_i329.ResendOtpCubit>(() => appModule.resendOtpCubit);
    gh.factory<_i287.VerifyAccountCubit>(() => appModule.verifyAccountCubit);
    gh.factory<_i508.SlidersCubit>(() => appModule.slidersCubit);
    gh.factory<_i194.CategoriesCubit>(() => appModule.categoriesCubit);
    gh.factory<_i761.OrdersCubit>(() => appModule.ordersCubit);
    gh.factory<_i332.CreateOrderCubit>(() => appModule.createOrderCubit);
    gh.factory<_i139.ReviewOrderCubit>(() => appModule.reviewOrderCubit);
    gh.factory<_i545.OrderDetailsCubit>(() => appModule.orderDetailsCubit);
    gh.factory<_i356.BranchesCubit>(() => appModule.branchesCubit);
    gh.factory<_i60.SendGiftCubit>(() => appModule.sendGiftCubit);
    gh.factory<_i522.CreateAdvertisementCubit>(
      () => appModule.createAdvertisementCubit,
    );
    gh.factory<_i89.AdvertisementsCubit>(() => appModule.advertisementsCubit);
    gh.factory<_i447.AdDetailsCubit>(() => appModule.adDetailsCubit);
    gh.factory<_i604.AuctionsCubit>(() => appModule.auctionsCubit);
    gh.factory<_i116.CreateAuctionCubit>(() => appModule.createAuctionCubit);
    gh.factory<_i47.AuctionDetailsCubit>(() => appModule.auctionDetailsCubit);
    gh.factory<_i539.AuctionBidsCubit>(() => appModule.auctionBidsCubit);
    gh.factory<_i901.CommentsCubit>(() => appModule.commentsCubit);
    gh.factory<_i155.PostCommentCubit>(() => appModule.postCommentCubit);
    gh.factory<_i300.PostReviewCubit>(() => appModule.postReviewCubit);
    gh.factory<_i247.SearchCubit>(() => appModule.searchCubit);
    gh.factory<_i507.ChargeWalletCubit>(() => appModule.chargeWalletCubit);
    await gh.factoryAsync<_i361.Dio>(() => appModule.dio, preResolve: true);
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.factory<_i467.AppCubit>(() => appModule.getAppCubit());
    gh.factory<_i728.ChatCubit>(() => _i728.ChatCubit());
    gh.factory<_i433.MyChatsListCubit>(() => _i433.MyChatsListCubit());
    gh.factory<_i12.SendGiftService>(() => _i12.SendGiftService());
    gh.factory<_i428.NotificationsCubit>(() => _i428.NotificationsCubit());
    gh.lazySingleton<_i136.LocationUpdateRepository>(
      () => appModule.locationUpdateRepository,
    );
    gh.lazySingleton<_i928.LocationUpdateService>(
      () => appModule.locationUpdateService,
    );
    gh.lazySingleton<_i218.PackagesRepository>(
      () => appModule.packagesRepository,
    );
    gh.lazySingleton<_i105.PackagesService>(() => appModule.packagesService);
    gh.lazySingleton<_i853.OffersRepository>(() => appModule.offersRepository);
    gh.lazySingleton<_i48.OffersService>(() => appModule.offersService);
    gh.lazySingleton<_i917.ServiceDetailsRepository>(
      () => appModule.serviceDetailsRepository,
    );
    gh.lazySingleton<_i401.ServiceDetailsService>(
      () => appModule.serviceDetailsService,
    );
    gh.lazySingleton<_i140.PagesRepository>(() => appModule.pagesRepository);
    gh.lazySingleton<_i944.OrdersRepository>(() => appModule.ordersRepository);
    gh.lazySingleton<_i616.SendGiftRepository>(
      () => appModule.sendGiftRepository,
    );
    gh.lazySingleton<_i686.AdvertisementFormDataCubit>(
      () => appModule.advertisementFormDataCubit,
    );
    gh.lazySingleton<_i225.AuctionFormDataCubit>(
      () => appModule.auctionFormDataCubit,
    );
    gh.lazySingleton<_i126.WalletRepository>(() => appModule.walletRepository);
    gh.lazySingleton<_i767.BalanceCubit>(() => appModule.balanceCubit);
    gh.lazySingleton<_i732.CartCubit>(() => appModule.cartCubit);
    gh.lazySingleton<_i37.LocationService>(
      () => appModule.getLocationService(),
    );
    gh.lazySingleton<_i428.FavoritesCubit>(() => _i428.FavoritesCubit());
    gh.lazySingleton<_i848.ApiClient>(
      () => appModule.getApiClient(gh<_i361.Dio>()),
    );
    gh.factory<_i591.AdvertisementsRepository>(
      () => appModule.getAdvertisementsRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i838.AuctionsRepository>(
      () => appModule.getAuctionsRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i44.CommentsRepository>(
      () => appModule.getCommentsRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i644.ServicesRepository>(
      () => appModule.getServicesRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i41.LoginRepository>(
      () => _i41.LoginRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i938.RegisterRepository>(
      () => _i938.RegisterRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i549.ResendOtpRepository>(
      () => _i549.ResendOtpRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i224.VerifyAccountRepository>(
      () => _i224.VerifyAccountRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i1046.ChatRepository>(
      () => _i1046.ChatRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i392.GiftCardsRepository>(
      () => _i392.GiftCardsRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i991.CategoriesRepository>(
      () => _i991.CategoriesRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i613.FcmTokenRepository>(
      () => _i613.FcmTokenRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i413.NotificationsRepository>(
      () => _i413.NotificationsRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i104.SlidersRepository>(
      () => _i104.SlidersRepository(gh<_i848.ApiClient>()),
    );
    gh.factory<_i188.GiftCardsService>(
      () => _i188.GiftCardsService(gh<_i392.GiftCardsRepository>()),
    );
    gh.lazySingleton<_i612.UnreadCountCubit>(
      () => _i612.UnreadCountCubit(gh<_i413.NotificationsRepository>()),
    );
    gh.factory<_i780.FcmTokenCubit>(
      () => _i780.FcmTokenCubit(gh<_i613.FcmTokenRepository>()),
    );
    gh.factory<_i438.ProfileRepository>(
      () => appModule.getProfileRepository(
        gh<_i848.ApiClient>(),
        gh<_i361.Dio>(),
      ),
    );
    gh.factory<_i791.GiftCardsCubit>(
      () => _i791.GiftCardsCubit(gh<_i188.GiftCardsService>()),
    );
    return this;
  }
}

class _$AppModule extends _i924.AppModule {}
