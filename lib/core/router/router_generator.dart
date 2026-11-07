import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:taskora/core/dependency_injection/injector.dart';
import 'package:taskora/core/router/routes.dart';
import 'package:taskora/core/shared/arguments.dart';
import 'package:taskora/core/shared/cubits/user_cubit/user_cubit.dart';
import 'package:taskora/features/ads/presentation/cubits/advertisements_cubit.dart';
import 'package:taskora/features/ads/presentation/views/ad_details_view.dart';
import 'package:taskora/features/ads/presentation/views/add_ad_details_view.dart';
import 'package:taskora/features/ads/presentation/views/ads_view.dart';
import 'package:taskora/features/auctions/presentation/views/add_auctions_details_view.dart';
import 'package:taskora/features/auctions/presentation/views/auction_details_view.dart';
import 'package:taskora/features/auctions/presentation/views/auction_bids_view.dart';
import 'package:taskora/features/auctions/presentation/cubits/auction_bids_cubit.dart';
import 'package:taskora/features/auctions/presentation/views/auctions_view.dart';
import 'package:taskora/features/auctions/presentation/views/my_auctions_view.dart';
import 'package:taskora/features/auctions/presentation/cubits/my_auctions_cubit.dart';
import 'package:taskora/features/auth/login/presentation/pages/login_view.dart';
import 'package:taskora/features/auth/profile/data/repositories/profile_repository.dart';
import 'package:taskora/features/auth/profile/presentation/cubits/update_profile_cubit.dart';
import 'package:taskora/features/auth/profile/presentation/profile_view.dart';
import 'package:taskora/features/auth/register/presentation/pages/register_view.dart';
import 'package:taskora/features/auth/verify_account/presentation/cubits/resend_otp_cubit.dart';
import 'package:taskora/features/auth/verify_account/presentation/cubits/verify_account_cubit.dart';
import 'package:taskora/features/auth/verify_account/presentation/pages/verify_account_view.dart';
import 'package:taskora/features/booking/presentation/views/first_step_booking_view.dart';
import 'package:taskora/features/booking/presentation/views/second_step_booking_view.dart';
import 'package:taskora/features/booking/presentation/views/third_step_booking_view.dart';
import 'package:taskora/features/cart/presentation/views/cart_view.dart';
import 'package:taskora/features/gifts/presentation/cubits/send_gift_cubit.dart';
import 'package:taskora/features/gifts/presentation/views/gifts_view.dart';
import 'package:taskora/features/gifts/presentation/views/send_gift_view.dart';
import 'package:taskora/features/listings/presentation/views/add_listing_view.dart';
import 'package:taskora/features/location/presentation/cubits/add_location/add_location_cubit.dart';
import 'package:taskora/features/location/presentation/cubits/location_list/location_list_cubit.dart';
import 'package:taskora/features/location/presentation/views/add_new_location_view.dart';
import 'package:taskora/features/location/presentation/views/locations_list_view.dart';
import 'package:taskora/features/location/presentation/views/select_location_view.dart';
import 'package:taskora/features/location/presentation/views/view_location_on_map_view.dart';
import 'package:taskora/features/main/home/presentation/cubits/categories_cubit.dart';
import 'package:taskora/features/main/home/presentation/views/services_by_category_view.dart';
import 'package:taskora/features/main/offers/presentation/cubits/offers_cubit.dart';
import 'package:taskora/features/main/offers/presentation/views/offers_view.dart';
import 'package:taskora/features/main/orders/presentation/cubits/create_order_cubit.dart';
import 'package:taskora/features/main/settings/presentation/views/about_app_view.dart';
import 'package:taskora/features/main/settings/presentation/views/privacy_policy_view.dart';
import 'package:taskora/features/main/settings/presentation/views/technical_support_view.dart';
import 'package:taskora/features/favorites/presentation/views/favorites_view.dart';
import 'package:taskora/features/nav_bar/nav_bar.dart';
import 'package:taskora/features/packages/presentation/cubits/subscription_cubit.dart';
import 'package:taskora/features/packages/presentation/views/package_subscription_arguments.dart';
import 'package:taskora/features/packages/presentation/views/package_subscription_view.dart';
import 'package:taskora/features/packages/presentation/views/packages_view.dart';
import 'package:taskora/features/packages/presentation/views/payment_web_view.dart';
import 'package:taskora/features/pages/presentation/cubits/about_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/contact_us_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/faq_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/privacy_policy_cubit.dart';
import 'package:taskora/features/pages/presentation/cubits/send_message_cubit.dart';
import 'package:taskora/features/search/presentation/cubits/search_cubit.dart';
import 'package:taskora/features/search/presentation/views/search_screen.dart';
import 'package:taskora/features/service_details/presentation/views/service_details_view.dart';
import 'package:taskora/features/services/presentation/views/services_page.dart';
import 'package:taskora/features/wallet/presentation/views/charge_balance_view.dart';
import 'package:taskora/features/chat/presentation/cubits/chat_cubit.dart';
import 'package:taskora/features/chat/presentation/cubits/my_chats_list_cubit.dart';
import 'package:taskora/features/chat/presentation/views/private_chat_view.dart';
import 'package:taskora/features/chat/presentation/views/my_chats_view.dart';
import 'package:taskora/features/notifications/presentation/cubits/notifications_cubit.dart';
import 'package:taskora/features/notifications/presentation/views/notifications_view.dart';
import 'package:taskora/main_view.dart';
import 'package:universal_platform/universal_platform.dart';

class AppRouters {
  static Route? routeGenerator(RouteSettings settings) {
    final isIOS = UniversalPlatform.isIOS;
    switch (settings.name) {
      case Routes.mainView:
        return _buildRoute(const MainView(), isIOS, settings);
      case Routes.login:
        return _buildRoute(const LoginView(), isIOS, settings);
      case Routes.register:
        return _buildRoute(const RegisterView(), isIOS, settings);
      case Routes.verifyAccount:
        final args = settings.arguments;
        final identifier = args is Map<String, dynamic>
            ? args['identifier'] as String? ?? ''
            : args as String? ?? '';
        final identifierType = args is Map<String, dynamic>
            ? args['type'] as String? ?? 'email'
            : 'email';
        return _buildRoute(
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => di<VerifyAccountCubit>(),
              ),
              BlocProvider(
                create: (context) => di<ResendOtpCubit>(),
              ),
            ],
            child: VerifyAccountView(
              identifier: identifier,
              identifierType: identifierType,
            ),
          ),
          isIOS,
          settings,
        );
      case Routes.profilePage:
        return _buildRoute(
          Builder(
            builder: (context) {
              // Get UserCubit from parent context if available
              UserCubit? userCubit;
              try {
                userCubit = UserCubit.get(context);
              } catch (_) {
                // UserCubit not in context, will create new one
              }

              return MultiBlocProvider(
                providers: [
                  if (userCubit != null)
                    BlocProvider.value(value: userCubit)
                  else
                    BlocProvider(create: (context) => di<UserCubit>()),
                  BlocProvider(
                    create: (context) => UpdateProfileCubit(
                      di<ProfileRepository>(),
                      userCubit ?? context.read<UserCubit>(),
                    ),
                  ),
                ],
                child: const ProfileView(),
              );
            },
          ),
          isIOS,
          settings,
        );
      case Routes.navBar:
        return _buildRoute(const NavBar(), isIOS, settings);
      case Routes.services:
        final args = settings.arguments as CategoriesArguments?;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CategoriesCubit>(),
            child: ServicesPage(category: args?.category),
          ),
          isIOS,
          settings,
        );

      case Routes.orderDetails:
        // Was wired to CartView — order-related notifications/pushes that
        // navigate here landed users in their shopping cart instead of the
        // order tracking screen. Point it at the same view as
        // Routes.thirdStepBooking, which is what actually renders order
        // status/details for a given orderId.
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CreateOrderCubit>(),
            child: const ThirdStepBookingView(),
          ),
          isIOS,
          settings,
        );

      case Routes.offersView:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<OffersCubit>()..loadOffers(),
            child: const OffersView(),
          ),
          isIOS,
          settings,
        );

      case Routes.cart:
        return _buildRoute(const CartView(), isIOS, settings);
      case Routes.aboutApp:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AboutCubit>()..getAboutApp(),
            child: const AboutAppView(),
          ),
          isIOS,
          settings,
        );
      case Routes.privacyPolicy:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<PrivacyPolicyCubit>()..getPrivacyPolicy(),
            child: const PrivacyPolicyView(),
          ),
          isIOS,
          settings,
        );
      case Routes.technicalSupport:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<ContactUsCubit>()..getContactUs(),
            child: BlocProvider(
              create: (context) => di<SendMessageCubit>(),
              child: const TechnicalSupportView(),
            ),
          ),
          isIOS,
          settings,
        );
      case Routes.serviceDetails:
        return _buildRoute(const ServiceDetailsView(), isIOS, settings);
      case Routes.gifts:
        return _buildRoute(const GiftsView(), isIOS, settings);
      case Routes.sendGift:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<SendGiftCubit>(),
            child: const SendGiftView(),
          ),
          isIOS,
          settings,
        );

      case Routes.firstStepBooking:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CreateOrderCubit>(),
            child: const FirstStepBookingView(),
          ),
          isIOS,
          settings,
        );

      case Routes.secondStepBooking:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CreateOrderCubit>(),
            child: const SecondStepBookingView(),
          ),
          isIOS,
          settings,
        );

      case Routes.thirdStepBooking:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CreateOrderCubit>(),
            child: const ThirdStepBookingView(),
          ),
          isIOS,
          settings,
        );

      case Routes.packages:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<FaqCubit>()..getFaqs(),
            child: const PackagesView(),
          ),
          isIOS,
          settings,
        );
      case Routes.addListing:
        return _buildRoute(const AddListingView(), isIOS, settings);
      case Routes.addAdDetails:
        return _buildRoute(const AddAdDetailsView(), isIOS, settings);
      case Routes.addAuctionDetails:
        return _buildRoute(const AddAuctionsDetailsView(), isIOS, settings);
      case Routes.adDetails:
        return _buildRoute(
          _wrapWithUserCubit(
            BlocProvider(
              create: (context) => di<AdvertisementsCubit>(),
              child: const AdDetailsView(),
            ),
          ),
          isIOS,
          settings,
        );
      case Routes.ads:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AdvertisementsCubit>(),
            child: const AdsView(),
          ),
          isIOS,
          settings,
        );
      case Routes.auctions:
        return _buildRoute(const AuctionsView(), isIOS, settings);
      case Routes.auctionDetails:
        return _buildRoute(
          _wrapWithUserCubit(const AuctionDetailsView()),
          isIOS,
          settings,
        );
      case Routes.auctionBids:
        final auctionId = settings.arguments as int;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AuctionBidsCubit>()..loadBids(auctionId),
            child: AuctionBidsView(auctionId: auctionId),
          ),
          isIOS,
          settings,
        );
      case Routes.myAuctions:
        return _buildRoute(
          BlocProvider(
            create: (_) => MyAuctionsCubit()..loadMyAuctions(),
            child: const MyAuctionsView(),
          ),
          isIOS,
          settings,
        );
      case Routes.selectLocationView:
        return _buildRoute(const SelectLocationView(), isIOS, settings);
      case Routes.chargeBalanceView:
        return _buildRoute(const ChargeBalanceView(), isIOS, settings);
      case Routes.favorites:
        return _buildRoute(const FavoritesView(), isIOS, settings);
      case Routes.addNewLocation:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<AddLocationCubit>(),
            child: const AddNewLocationView(),
          ),
          isIOS,
          settings,
        );
      case Routes.locationsListView:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<LocationListCubit>()..loadLocations(),
            child: const LocationsListView(),
          ),
          isIOS,
          settings,
        );

      case Routes.packageSubscription:
        final args = settings.arguments as PackageSubscription?;
        return _buildRoute(
          BlocProvider(
            create: (context) => di<SubscriptionCubit>(),
            child: PackageSubscriptionView(packageSubscription: args!),
          ),
          isIOS,
          settings,
        );
      case Routes.viewLocationOnMap:
        return _buildRoute(const ViewLocationOnMapView(), isIOS, settings);
      case Routes.servicesByCategory:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<CategoriesCubit>(),
            child: const ServicesByCategoryView(),
          ),
          isIOS,
          settings,
        );

      case Routes.paymentWebView:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        final paymentUrl = args['paymentUrl'] as String? ?? '';
        final onPaymentSuccess = args['onPaymentSuccess'] as VoidCallback?;
        return _buildRoute(
          PaymentWebView(
            paymentUrl: paymentUrl,
            onPaymentSuccess: onPaymentSuccess,
          ),
          isIOS,
          settings,
        );

      case Routes.search:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<SearchCubit>(),
            child: const SearchScreen(),
          ),
          isIOS,
          settings,
        );

      case Routes.privateChat:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        final receiverId = args['receiverId'] as int;
        final productId = args['productId'] as int? ?? 0;
        final partnerName = args['partnerName'] as String?;
        final partnerAvatar = args['partnerAvatar'] as String?;
        final existingChatId = args['existingChatId'] as int?;
        return _buildRoute(
          _wrapWithUserCubit(
            BlocProvider(
              create: (context) => di<ChatCubit>()
                ..initializeChat(
                  receiverId,
                  productId,
                  existingChatId: existingChatId,
                ),
              child: PrivateChatView(
                receiverId: receiverId,
                productId: productId,
                partnerName: partnerName,
                partnerAvatar: partnerAvatar,
                existingChatId: existingChatId,
              ),
            ),
          ),
          isIOS,
          settings,
        );

      case Routes.myChats:
        return _buildRoute(
          _wrapWithUserCubit(
            BlocProvider(
              create: (context) => di<MyChatsListCubit>(),
              child: const MyChatsView(),
            ),
          ),
          isIOS,
          settings,
        );

      case Routes.notifications:
        return _buildRoute(
          BlocProvider(
            create: (context) => di<NotificationsCubit>(),
            child: const NotificationsView(),
          ),
          isIOS,
          settings,
        );

      default:
        return null;
    }
  }

  static Widget _wrapWithUserCubit(Widget child) {
    return child;
  }

  static Route<dynamic> _buildRoute(
    Widget widget,
    bool isIOS,
    RouteSettings settings,
  ) {
    return isIOS
        ? CupertinoPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          )
        : MaterialPageRoute(
            builder: (BuildContext context) => widget,
            settings: settings,
          );
  }
}
