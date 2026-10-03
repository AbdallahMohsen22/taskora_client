class ApiConstants {
  ApiConstants._();

  // Token consts
  static const String accessTokenKey = "accessToken";
  static const String refreshTokenKey = "";

  // API headers
  static const String applicationJson = "application/json";
  static const apiTimeOut = 60000;

  // API endpoints
  static const apiBaseUrl = "https://taskora-sa.com/api/";
  static const imageUrl = "https://taskora-sa.com/";

  /// Auth
  static const registerEndPoint = "v2/auth/register";
  static const loginEndPoint = "v2/auth/login";
  static const resendCodeEndPoint = "v2/auth/resend-code";
  static const verifyAccountEndPoint = "v2/auth/check-otp";
  static const updateFcmTokenEndPoint = "v2/auth/update-fcm-token";
  static const updateProfileEndPoint = "v1/profile/update";

  /// Services
  static const searchCategoriesEndPoint =
      "v1/categories?query={categoryName}"; // categoryName is a query parameter for filtering
  static const getCategoriesEndPoint = "v1/categories"; // Get All Categories
  static const getServicesByCategoryIdEndPoint =
      "v1/categories/{categoryId}/services"; // Get All services by categoryId
  static const getServiceTypesEndPoint =
      "v1/service-types?category_id={categoryId}"; // Get All services types by categoryId
  static const slidersEndPoint = "v1/sliders";
  static const servicesDetailsEndPoint = "v1/services/{serviceId}";
  static const getAllServicesEndPoint = "v1/services";
  static const additionalServicesEndPoint =
      "v1/services/{serviceId}/additional-services?nearest_branch_id={nearest_branch_id}";

  /// Location
  static const updateLocationEndPoint = "v1/profile/update-location";

  /// Packages
  static const getPackagesEndPoint = "v1/packages";
  static const subscribePackagesEndPoint =
      "v1/packages/subscriptions/subscripe";

  /// Pages
  static const aboutEndPoint = "v1/pages/about";
  static const privacyPolicyEndPoint = "v1/pages/privacy-policy";
  static const faqsEndPoint = "v1/pages/faqs";
  static const contactUsEndPoint = "v1/pages/app-setting";
  static const sendMessageEndPoint = "v1/contact";

  /// Orders
  static const getAllOrdersEndPoint = "v1/orders";
  static const createOrdersEndPoint = "v1/orders/create";
  static const acceptPriceEndPoint = "v1/orders/{orderId}/accept-price";
  static const rejectPriceEndPoint = "v1/orders/{orderId}/reject-price";
  static const reviewOrderEndPoint = "v1/orders/review";
  static const orderDetailsEndPoint = "v1/orders/{orderId}";
  static const cancelOrderEndPoint = "v1/orders/cancel/{orderId}";

  /// Gifts
  static const getGiftCardsEndPoint = "v1/gifts/cards";
  static const sendGiftEndPoint = "v1/gifts";
  static const getSentGiftEndPoint = "v1/gifts/sended";
  static const getReceivedGiftEndPoint = "v1/gifts/received";

  /// Advertisements
  static const createAdvertisementsEndPoint = "v1/advertisements";
  static const getAllAdvertisementsEndPoint = "v1/advertisementes/all";
  static const getOneAdvertisementEndPoint =
      "v1/advertisements/{advertisementId}";
  static const updateAdvertisementEndPoint =
      "v1/advertisements/{advertisementId}";

  /// Auction
  static const createAuctionEndPoint = "v1/auctions";
  static const getAllAuctionsEndPoint = "v1/auctions";
  static const getMyAuctionsEndPoint = "v1/auctions/my-auctions";
  static const getOneAuctionEndPoint = "v1/auctions/{auctionId}";
  static const updateAuctionEndPoint = "v1/auctions/{auctionId}";
  static const auctionBuyNowEndPoint =
      "v1/auctiones/{auctionId}/buy-now"; //post
  static const placeBidEndPoint = "v1/auctiones/{auctionId}/place-bid"; //post
  static const auctionAcceptBidEndPoint =
      "v1/auctiones/{auctionId}/bids"; //get all bids for the auction
  static const userReceiveAuctionEndPoint = "v1/auctiones/{auctionId}/received";
  static const sellNowEndPoint = "v1/auctions/{auctionId}/sell-now"; // POST - owner closes auction & sells to highest bidder

  /// Wallet
  static const getMyBalanceEndPoint = "v1/wallets/my-balance";
  static const chargeWalletEndPoint = "v1/wallets/charge";

  /// Offers
  static const getAllOffersEndPoint = "v1/offers";
  static const getOneOfferEndPoint = "v1/get-coupon";

  /// Comments
  static const postCommentEndPoint = "v1/comments";
  static const allProductCommentsEndPoint = "v1/comments/{productId}";
  static const deleteProductCommentEndPoint = "v1/comments/{commentId}";
  static const productAndAuctionReviewEndPoint =
      "v1/products/{productId}/review";

  static const incrementViewsNumberEndPoint =
      "v1/products/{productId}/increment-views";

  /// Branches
  static const getBranchesEndPoint = "v1/branches";

  /// Private Chats
  static const getMyChatsEndPoint = "v1/chats"; // GET - MY CHATS
  static const startPrivateChatEndPoint =
      "v1/chats"; // POST - CREATE CHAT (receiver_id and product_id in body)
  static const getMessagesChatEndPoint =
      "v1/chats/{chat_id}/messages"; // GET - GET MESSAGES by chat_id
  static const sendMessagesChatEndPoint =
      "v1/chats/{chat_id}/messages"; // POST - SEND MESSAGE in body (message)
  static const readMessagesChatEndPoint =
      "v1/chats/{chat_id}/read"; // PATCH - READ MESSAGES by chat_id

  /// Notifications
  static const getAllNotificationsEndPoint = "v1/notifications";
  static const getUnreadNotificationsCountEndPoint =
      "v1/notifications/unread-count";
  static const markAllNotificationsReadEndPoint =
      "v1/notifications/mark-all-read";

  /// Orders - complaints
  static const sendOrderComplaintEndPoint = "v1/orders/{orderId}/complaints";
}
