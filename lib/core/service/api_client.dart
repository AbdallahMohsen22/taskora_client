import 'dart:io';

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:taskora/core/constants/api_constants.dart';
import 'package:taskora/features/ads/data/create_advertisement_response_model.dart';
import 'package:taskora/features/ads/data/models/get_all_advertisement_response_model.dart';
import 'package:taskora/features/ads/data/models/increment_views_number_response_model.dart';
import 'package:taskora/features/ads/data/models/one_advertisement_details_response_model.dart';
import 'package:taskora/features/auctions/data/models/create_auction_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_all_auctions_response_model.dart';
import 'package:taskora/features/auctions/data/models/one_auction_details_response_model.dart';
import 'package:taskora/features/auctions/data/models/place_bid_request_body.dart';
import 'package:taskora/features/auctions/data/models/place_bid_response_model.dart';
import 'package:taskora/features/auctions/data/models/user_receive_auction_response_model.dart';
import 'package:taskora/features/auth/login/data/model/login_request_model.dart';
import 'package:taskora/features/auth/login/data/model/login_response_model.dart';
import 'package:taskora/features/auth/profile/data/models/update_profile_request_model.dart';
import 'package:taskora/features/auth/profile/data/models/update_profile_response_model.dart';
import 'package:taskora/features/auth/register/data/models/register_request_model.dart';
import 'package:taskora/features/auth/register/data/models/register_response_model.dart';
import 'package:taskora/features/auth/verify_account/data/models/resend_otp_request_model.dart';
import 'package:taskora/features/auth/verify_account/data/models/resend_otp_response_model.dart';
import 'package:taskora/features/auth/verify_account/data/models/verify_account_request_model.dart';
import 'package:taskora/features/auth/verify_account/data/models/verify_account_response_model.dart';
import 'package:taskora/features/booking/data/models/accept_price_request_model.dart';
import 'package:taskora/features/booking/data/models/accept_price_response_model.dart';
import 'package:taskora/features/booking/data/models/get_branches_response_model.dart';
import 'package:taskora/features/booking/data/models/reject_price_request_model.dart';
import 'package:taskora/features/booking/data/models/reject_price_response_model.dart';
import 'package:taskora/features/booking/data/models/review_order_request_model.dart';
import 'package:taskora/features/booking/data/models/review_order_response_model.dart';
import 'package:taskora/features/booking/data/models/send_complaint_response_model.dart';
import 'package:taskora/features/comments/data/models/delete_comment_response_model.dart';
import 'package:taskora/features/comments/data/models/get_comments_response_model.dart';
import 'package:taskora/features/comments/data/models/post_comment_request_body.dart';
import 'package:taskora/features/comments/data/models/post_comment_response_model.dart';
import 'package:taskora/features/comments/data/models/review_request_body.dart';
import 'package:taskora/features/comments/data/models/review_response_model.dart';
import 'package:taskora/features/gifts/data/models/get_all_gift_cards_response_model.dart';
import 'package:taskora/features/gifts/data/models/get_received_gifts_response_model.dart';
import 'package:taskora/features/gifts/data/models/get_sent_gifts_response_model.dart';
import 'package:taskora/features/gifts/data/models/send_gifts_request_model.dart';
import 'package:taskora/features/gifts/data/models/send_gifts_response_model.dart';
import 'package:taskora/features/location/data/models/location_updated_request_body.dart';
import 'package:taskora/features/location/data/models/location_updated_response_model.dart';
import 'package:taskora/features/main/home/data/models/categories_response_model.dart';
import 'package:taskora/features/main/home/data/models/services_by_category_response_model.dart';
import 'package:taskora/features/main/offers/data/models/get_all_offers_response_model.dart';
import 'package:taskora/features/main/orders/data/models/create_order_request_model.dart';
import 'package:taskora/features/main/orders/data/models/create_order_response_model.dart';
import 'package:taskora/features/main/orders/data/models/get_all_orders_response_model.dart';
import 'package:taskora/features/main/orders/data/order_details_response_model.dart';
import 'package:taskora/features/notifications/data/models/get_notifications_response_model.dart';
import 'package:taskora/features/notifications/data/models/update_fcm_token_request_model.dart';
import 'package:taskora/features/notifications/data/models/update_fcm_token_response_model.dart';
import 'package:taskora/features/packages/data/models/get_all_packages_response_model.dart';
import 'package:taskora/features/packages/data/models/subscripe_packages_request_body.dart';
import 'package:taskora/features/packages/data/models/subscripe_packages_response_model.dart';
import 'package:taskora/features/pages/data/models/about_response_model.dart';
import 'package:taskora/features/pages/data/models/contact_us_response_model.dart';
import 'package:taskora/features/pages/data/models/faq_response_model.dart';
import 'package:taskora/features/pages/data/models/privacy_policy_response_model.dart';
import 'package:taskora/features/pages/data/models/send_message_request_body.dart';
import 'package:taskora/features/pages/data/models/send_message_response_model.dart';
import 'package:taskora/features/service_details/data/models/additional_services_response_model.dart';
import 'package:taskora/features/service_details/data/models/services_details_response_model.dart';
import 'package:taskora/features/services/data/models/get_all_services_response_model.dart';
import 'package:taskora/features/services/data/models/get_service_types_response_model.dart';
import 'package:taskora/features/sliders/data/models/sliders_response_model.dart';
import 'package:taskora/features/wallet/data/models/charge_wallet_request_body.dart';
import 'package:taskora/features/wallet/data/models/charge_wallet_response_model.dart';
import 'package:taskora/features/wallet/data/models/get_balance_response_model.dart';
import 'package:taskora/features/chat/data/models/start_chat_response_model.dart';
import 'package:taskora/features/chat/data/models/start_chat_request_body.dart';
import 'package:taskora/features/chat/data/models/get_messages_response_model.dart';
import 'package:taskora/features/chat/data/models/send_message_response_model.dart';
import 'package:taskora/features/chat/data/models/send_message_request_body.dart';
import 'package:taskora/features/chat/data/models/get_my_chats_response_model.dart';
import 'package:taskora/features/auctions/data/models/get_bids_response_model.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: ApiConstants.apiBaseUrl)
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST(ApiConstants.registerEndPoint)
  Future<RegisterResponseModel> register(
    @Body() RegisterRequestModel registerRequestModel,
  );

  @POST(ApiConstants.loginEndPoint)
  Future<LoginResponseModel> login(
    @Body() LoginRequestModel loginRequestModel,
  );

  @POST(ApiConstants.resendCodeEndPoint)
  Future<ResendOtpResponseModel> resendOtp(
    @Body() ResendOtpRequestModel resendOtpRequestModel,
  );

  @POST(ApiConstants.verifyAccountEndPoint)
  Future<VerifyAccountResponseModel> verifyAccount(
    @Body() VerifyAccountRequestModel verifyAccountRequestModel,
  );

  @POST(ApiConstants.updateProfileEndPoint)
  Future<UpdateProfileResponseModel> updateProfile(
    @Body() UpdateProfileRequestModel updateProfileRequestModel,
  );

  @PATCH(ApiConstants.updateFcmTokenEndPoint)
  Future<UpdateFcmTokenResponseModel> updateFcmToken(
    @Body() UpdateFcmTokenRequestModel body,
  );

  @GET(ApiConstants.slidersEndPoint)
  Future<SlidersResponseModel> getSliders();

  /// Services & Categories
  @GET(ApiConstants.getCategoriesEndPoint)
  Future<CategoriesResponseModel> getCategories({
    @Query('category_type') String? categoryType,
    @Query('page') int? page,
  });

  @GET(ApiConstants.searchCategoriesEndPoint)
  Future<CategoriesResponseModel> searchCategories(
    @Path("categoryName") String categoryName,
  );

  @GET(ApiConstants.getServicesByCategoryIdEndPoint)
  Future<ServicesByCategoryResponseModel> getServicesByCategoryId(
    @Path("categoryId") int categoryId,
  );

  @GET(ApiConstants.servicesDetailsEndPoint)
  Future<ServicesDetailsResponseModel> getServicesDetails(
    @Path("serviceId") int serviceId,
  );

  @GET(ApiConstants.getAllServicesEndPoint)
  Future<GetAllServicesResponseModel> getAllServices();

  @GET(ApiConstants.getServiceTypesEndPoint)
  Future<GetServiceTypesResponseModel> getServiceTypes(
    @Path('categoryId') int categoryId,
  );

  @GET(ApiConstants.additionalServicesEndPoint)
  Future<AdditionalServicesResponseModel> getAdditionalServices(
    @Path("serviceId") int serviceId,
    @Query("nearest_branch_id") int nearestBranchId,
  );

  /// Location
  @PATCH(ApiConstants.updateLocationEndPoint)
  Future<LocationUpdatedResponseModel> updateLocation(
    @Body() LocationUpdatedRequestBody locationUpdatedRequestBody,
  );

  /// Packages
  @GET(ApiConstants.getPackagesEndPoint)
  Future<GetAllPackagesResponseModel> getPackages();

  @POST(ApiConstants.subscribePackagesEndPoint)
  Future<SubscripePackagesResponseModel> subscribePackages(
    @Body() SubscripePackagesRequestBody subscripePackagesRequestBody,
  );

  /// Pages
  @GET(ApiConstants.aboutEndPoint)
  Future<AboutResponseModel> getAboutApp();

  @GET(ApiConstants.privacyPolicyEndPoint)
  Future<PrivacyPolicyResponseModel> getPrivacyPolicy();

  @GET(ApiConstants.faqsEndPoint)
  Future<FaqResponseModel> getFaqsQuestionAndAnswers();

  @GET(ApiConstants.contactUsEndPoint)
  Future<ContactUsResponseModel> getContactUs();

  @POST(ApiConstants.sendMessageEndPoint)
  Future<SendMessageResponseModel> sendMessage(
    @Body() SendMessageRequestBody sendMessageRequestBody,
  );

  /// Gifts
  @GET(ApiConstants.getGiftCardsEndPoint)
  Future<GetAllGiftCardsResponseModel> getGiftCards();

  @POST(ApiConstants.sendGiftEndPoint)
  Future<SendGiftsResponseModel> sendGift(
    @Body() SendGiftsRequestModel sendGiftsRequestModel,
  );

  @GET(ApiConstants.getSentGiftEndPoint)
  Future<GetSentGiftsResponseModel> getSentGifts();

  @GET(ApiConstants.getReceivedGiftEndPoint)
  Future<GetReceivedGiftsResponseModel> getReceivedGift();

  /// Orders
  @GET(ApiConstants.getAllOrdersEndPoint)
  Future<GetAllOrdersResponseModel> getAllOrders({
    @Query("page") int? page,
  });

  @POST(ApiConstants.createOrdersEndPoint)
  Future<CreateOrderResponseModel> createOrder(
    @Body() CreateOrderRequestModel createOrderRequestModel,
  );

  @POST(ApiConstants.reviewOrderEndPoint)
  Future<ReviewOrderResponseModel> reviewOrder(
    @Body() ReviewOrderRequestModel reviewOrderRequestModel,
  );

  @GET(ApiConstants.orderDetailsEndPoint)
  Future<OrderDetailsResponseModel> orderDetails(
    @Path("orderId") int orderId,
  );

  @POST(ApiConstants.acceptPriceEndPoint)
  Future<AcceptPriceResponseModel> acceptPrice(
    @Path('orderId') int orderId,
    @Body() AcceptPriceRequestModel body,
  );

  @POST(ApiConstants.rejectPriceEndPoint)
  Future<RejectPriceResponseModel> rejectPrice(
    @Path('orderId') int orderId,
    @Body() RejectPriceRequestModel body,
  );

  @MultiPart()
  @POST(ApiConstants.sendOrderComplaintEndPoint)
  Future<SendComplaintResponseModel> sendOrderComplaint(
    @Path('orderId') int orderId,
    @Part() String type,
    @Part(name: 'complaint_description') String complaintDescription,
    @Part(name: 'images[]') List<File> images,
  );

  /// Advertisements
  @MultiPart()
  @POST(ApiConstants.createAdvertisementsEndPoint)
  Future<CreateAdvertisementResponseModel> createAdvertisements(
    @Part(name: 'category_id') int categoryId,
    @Part() String title,
    @Part() String price,
    @Part(name: 'short_description') String shortDescription,
    @Part() String description,
    @Part(name: 'location[lat]') String locationLat,
    @Part(name: 'location[long]') String locationLong,
    @Part(name: 'is_distinct') int isDistinct,
    @Part(name: 'images[]') List<File> images,
    //@Part(name: 'video_path') File? videoPath,
  );

  @GET(ApiConstants.getAllAdvertisementsEndPoint)
  Future<GetAllAdvertisementResponseModel> getAllAdvertisements({
    @Query('min_price') int? minPrice,
    @Query('max_price') int? maxPrice,
    @Query('category_id') int? categoryId,
    @Query('page') int? page,
  });

  @GET(ApiConstants.getOneAdvertisementEndPoint)
  Future<OneAdvertisementDetailsResponseModel> getOneAdvertisement(
    @Path("advertisementId") int advertisementId,
  );

  /// Auction
  @MultiPart()
  @POST(ApiConstants.createAuctionEndPoint)
  Future<CreateAuctionResponseModel> createAuction(
    @Part(name: 'category_id') int categoryId,
    @Part() String title,
    @Part() String price,
    @Part(name: 'short_description') String shortDescription,
    @Part() String description,
    @Part(name: 'location[lat]') String locationLat,
    @Part(name: 'location[long]') String locationLong,
    @Part() String date,
    @Part(name: 'start_time') String startTime,
    @Part(name: 'end_date') String endDate,
    @Part(name: 'end_time') String endTime,
    @Part(name: 'minimum_increase') String minimumIncrease,
    @Part(name: 'images[]') List<File> images,
    @Part(name: 'mileage') String? mileage,
    @Part(name: 'fuel_type') String? fuelType,
    @Part(name: 'transmission') String? transmission,
    //@Part(name: 'video_path') File? videoPath,
  );

  @GET(ApiConstants.getAllAuctionsEndPoint)
  Future<GetAllAuctionsResponseModel> getAllAuctions({
    @Query('min_price') int? minPrice,
    @Query('max_price') int? maxPrice,
    @Query('category_id') int? categoryId,
    @Query('page') int? page,
  });

  @GET(ApiConstants.getMyAuctionsEndPoint)
  Future<GetAllAuctionsResponseModel> getMyAuctions({
    @Query('page') int? page,
  });

  @GET(ApiConstants.getOneAuctionEndPoint)
  Future<OneAuctionDetailsResponseModel> getOneAuction(
    @Path("auctionId") int auctionId,
  );

  @POST(ApiConstants.placeBidEndPoint)
  Future<PlaceBidResponseModel> placeBid(
    @Path("auctionId") int auctionId,
    @Body() PlaceBidRequestBody placeBidRequestBody,
  );

  @POST(ApiConstants.auctionBuyNowEndPoint)
  Future<PlaceBidResponseModel> buyNow(
    @Path("auctionId") int auctionId,
  );

  @GET(ApiConstants.auctionAcceptBidEndPoint)
  Future<GetBidsResponseModel> getAuctionBids(
    @Path("auctionId") int auctionId,
  );

  @PATCH(ApiConstants.userReceiveAuctionEndPoint)
  Future<UserReceiveAuctionResponseModel> userReceiveAuction(
    @Path("auctionId") int auctionId,
  );

  @POST(ApiConstants.sellNowEndPoint)
  Future<PlaceBidResponseModel> sellNow(
    @Path("auctionId") int auctionId,
  );

  /// Wallet
  @GET(ApiConstants.getMyBalanceEndPoint)
  Future<GetBalanceResponseModel> getMyBalance();

  /// Offers
  @GET(ApiConstants.getAllOffersEndPoint)
  Future<GetAllOffersResponseModel> getAllOffers();

  @GET(ApiConstants.getOneOfferEndPoint)
  Future<GetAllOffersResponseModel> getOneOffer(
    @Query("coupon") String coupon,
  );

  /// Comments
  @POST(ApiConstants.postCommentEndPoint)
  Future<PostCommentResponseModel> postComment(
    @Body() PostCommentRequestBody postCommentRequestBody,
  );

  @GET(ApiConstants.allProductCommentsEndPoint)
  Future<GetCommentsResponseModel> allProductComments(
    @Path("productId") int productId,
  );

  @DELETE(ApiConstants.deleteProductCommentEndPoint)
  Future<DeleteCommentResponseModel> deleteProductComment(
    @Path("commentId") int commentId,
  );

  /// Reviews
  @POST(ApiConstants.productAndAuctionReviewEndPoint)
  Future<ReviewResponseModel> postReview(
    @Path("productId") int productId,
    @Body() ReviewRequestBody reviewRequestBody,
  );

  @GET(ApiConstants.incrementViewsNumberEndPoint)
  Future<IncrementViewsNumberResponseModel> incrementViewsNumber(
    @Path("productId") int productId,
  );

  @PATCH(ApiConstants.chargeWalletEndPoint)
  Future<ChargeWalletResponseModel> chargeWallet(
    @Body() ChargeWalletRequestBody chargeWalletRequestBody,
  );

  @GET(ApiConstants.getBranchesEndPoint)
  Future<GetBranchesResponseModel> getBranches();

  /// Private Chats
  @POST(ApiConstants.startPrivateChatEndPoint)
  Future<StartChatResponseModel> startPrivateChat(
    @Body() StartChatRequestBody body,
  );

  @GET(ApiConstants.getMessagesChatEndPoint)
  Future<GetMessagesResponseModel> getChatMessages(
    @Path('chat_id') int chatId,
    @Query('page') int? page,
  );

  @POST(ApiConstants.sendMessagesChatEndPoint)
  Future<SendChatMessageResponseModel> sendChatMessage(
    @Path('chat_id') int chatId,
    @Body() SendChatMessageRequestBody body,
  );

  @PATCH(ApiConstants.readMessagesChatEndPoint)
  Future<dynamic> readMessages(
    @Path('chat_id') int chatId,
  );

  @GET(ApiConstants.getMyChatsEndPoint)
  Future<GetMyChatsResponseModel> getMyChats();

  /// Notifications
  @GET(ApiConstants.getAllNotificationsEndPoint)
  Future<GetNotificationsResponseModel> getAllNotifications();

  @GET(ApiConstants.getUnreadNotificationsCountEndPoint)
  Future<dynamic> getUnreadNotificationsCount();

  @POST(ApiConstants.markAllNotificationsReadEndPoint)
  Future<dynamic> markAllNotificationsRead();
}
