// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'api_client.dart';

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers

class _ApiClient implements ApiClient {
  _ApiClient(
    this._dio, {
    this.baseUrl,
  }) {
    baseUrl ??= 'https://taskora-sa.com/api/';
  }

  final Dio _dio;

  String? baseUrl;

  @override
  Future<RegisterResponseModel> register(
    RegisterRequestModel registerRequestModel,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(registerRequestModel.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<RegisterResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v2/auth/register',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = RegisterResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<LoginResponseModel> login(LoginRequestModel loginRequestModel) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(loginRequestModel.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<LoginResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v2/auth/login',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = LoginResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ResendOtpResponseModel> resendOtp(
    ResendOtpRequestModel resendOtpRequestModel,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(resendOtpRequestModel.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ResendOtpResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v2/auth/resend-code',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ResendOtpResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<VerifyAccountResponseModel> verifyAccount(
    VerifyAccountRequestModel verifyAccountRequestModel,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(verifyAccountRequestModel.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<VerifyAccountResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v2/auth/check-otp',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = VerifyAccountResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<UpdateProfileResponseModel> updateProfile(
    UpdateProfileRequestModel updateProfileRequestModel,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = updateProfileRequestModel;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<UpdateProfileResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/profile/update',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = UpdateProfileResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<UpdateFcmTokenResponseModel> updateFcmToken(
    UpdateFcmTokenRequestModel body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<UpdateFcmTokenResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v2/auth/update-fcm-token',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = UpdateFcmTokenResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SlidersResponseModel> getSliders() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<SlidersResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/sliders',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = SlidersResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CategoriesResponseModel> getCategories({
    String? categoryType,
    int? page,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'category_type': categoryType,
      r'page': page,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<CategoriesResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/categories',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = CategoriesResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CategoriesResponseModel> searchCategories(String categoryName) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<CategoriesResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/categories?query=${categoryName}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = CategoriesResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ServicesByCategoryResponseModel> getServicesByCategoryId(
    int categoryId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ServicesByCategoryResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/categories/${categoryId}/services',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ServicesByCategoryResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ServicesDetailsResponseModel> getServicesDetails(int serviceId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ServicesDetailsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/services/${serviceId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ServicesDetailsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetAllServicesResponseModel> getAllServices() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetAllServicesResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/services',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetAllServicesResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetServiceTypesResponseModel> getServiceTypes(int categoryId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetServiceTypesResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/service-types?category_id=${categoryId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetServiceTypesResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AdditionalServicesResponseModel> getAdditionalServices(
    int serviceId,
    int nearestBranchId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'nearest_branch_id': nearestBranchId,
    };
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<AdditionalServicesResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/services/${serviceId}/additional-services?nearest_branch_id={nearest_branch_id}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = AdditionalServicesResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<LocationUpdatedResponseModel> updateLocation(
    LocationUpdatedRequestBody locationUpdatedRequestBody,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(locationUpdatedRequestBody.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<LocationUpdatedResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/profile/update-location',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = LocationUpdatedResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetAllPackagesResponseModel> getPackages() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetAllPackagesResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/packages',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetAllPackagesResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SubscripePackagesResponseModel> subscribePackages(
    SubscripePackagesRequestBody subscripePackagesRequestBody,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(subscripePackagesRequestBody.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<SubscripePackagesResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/packages/subscriptions/subscripe',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = SubscripePackagesResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<AboutResponseModel> getAboutApp() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<AboutResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/pages/about',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = AboutResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<PrivacyPolicyResponseModel> getPrivacyPolicy() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<PrivacyPolicyResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/pages/privacy-policy',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = PrivacyPolicyResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<FaqResponseModel> getFaqsQuestionAndAnswers() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<FaqResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/pages/faqs',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = FaqResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ContactUsResponseModel> getContactUs() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ContactUsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/pages/app-setting',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ContactUsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SendMessageResponseModel> sendMessage(
    SendMessageRequestBody sendMessageRequestBody,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(sendMessageRequestBody.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<SendMessageResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/contact',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = SendMessageResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetAllGiftCardsResponseModel> getGiftCards() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetAllGiftCardsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/gifts/cards',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetAllGiftCardsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SendGiftsResponseModel> sendGift(
    SendGiftsRequestModel sendGiftsRequestModel,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(sendGiftsRequestModel.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<SendGiftsResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/gifts',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = SendGiftsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetSentGiftsResponseModel> getSentGifts() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetSentGiftsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/gifts/sended',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetSentGiftsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetReceivedGiftsResponseModel> getReceivedGift() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetReceivedGiftsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/gifts/received',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetReceivedGiftsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetAllOrdersResponseModel> getAllOrders({int? page}) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'page': page};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetAllOrdersResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/orders',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetAllOrdersResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CreateOrderResponseModel> createOrder(
    CreateOrderRequestModel createOrderRequestModel,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(createOrderRequestModel.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<CreateOrderResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/orders/create',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = CreateOrderResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ReviewOrderResponseModel> reviewOrder(
    ReviewOrderRequestModel reviewOrderRequestModel,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(reviewOrderRequestModel.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ReviewOrderResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/orders/review',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ReviewOrderResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<OrderDetailsResponseModel> orderDetails(int orderId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<OrderDetailsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/orders/${orderId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = OrderDetailsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CreateAdvertisementResponseModel> createAdvertisements(
    int categoryId,
    String title,
    String price,
    String shortDescription,
    String description,
    String locationLat,
    String locationLong,
    int isDistinct,
    List<File> images,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(
      MapEntry(
        'category_id',
        categoryId.toString(),
      ),
    );
    _data.fields.add(
      MapEntry(
        'title',
        title,
      ),
    );
    _data.fields.add(
      MapEntry(
        'price',
        price,
      ),
    );
    _data.fields.add(
      MapEntry(
        'short_description',
        shortDescription,
      ),
    );
    _data.fields.add(
      MapEntry(
        'description',
        description,
      ),
    );
    _data.fields.add(
      MapEntry(
        'location[lat]',
        locationLat,
      ),
    );
    _data.fields.add(
      MapEntry(
        'location[long]',
        locationLong,
      ),
    );
    _data.fields.add(
      MapEntry(
        'is_distinct',
        isDistinct.toString(),
      ),
    );
    _data.files.addAll(
      images.map(
        (i) => MapEntry(
          'images[]',
          MultipartFile.fromFileSync(
            i.path,
            filename: i.path.split(Platform.pathSeparator).last,
          ),
        ),
      ),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<CreateAdvertisementResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'multipart/form-data',
            )
            .compose(
              _dio.options,
              'v1/advertisements',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = CreateAdvertisementResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetAllAdvertisementResponseModel> getAllAdvertisements({
    int? minPrice,
    int? maxPrice,
    int? categoryId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'min_price': minPrice,
      r'max_price': maxPrice,
      r'category_id': categoryId,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetAllAdvertisementResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/advertisementes/all',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetAllAdvertisementResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<OneAdvertisementDetailsResponseModel> getOneAdvertisement(
    int advertisementId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<OneAdvertisementDetailsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/advertisements/${advertisementId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = OneAdvertisementDetailsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<CreateAuctionResponseModel> createAuction(
    int categoryId,
    String title,
    String price,
    String shortDescription,
    String description,
    String locationLat,
    String locationLong,
    String date,
    String startTime,
    String endDate,
    String endTime,
    String minimumIncrease,
    List<File> images,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = FormData();
    _data.fields.add(
      MapEntry(
        'category_id',
        categoryId.toString(),
      ),
    );
    _data.fields.add(
      MapEntry(
        'title',
        title,
      ),
    );
    _data.fields.add(
      MapEntry(
        'price',
        price,
      ),
    );
    _data.fields.add(
      MapEntry(
        'short_description',
        shortDescription,
      ),
    );
    _data.fields.add(
      MapEntry(
        'description',
        description,
      ),
    );
    _data.fields.add(
      MapEntry(
        'location[lat]',
        locationLat,
      ),
    );
    _data.fields.add(
      MapEntry(
        'location[long]',
        locationLong,
      ),
    );
    _data.fields.add(
      MapEntry(
        'date',
        date,
      ),
    );
    _data.fields.add(
      MapEntry(
        'start_time',
        startTime,
      ),
    );
    _data.fields.add(
      MapEntry(
        'end_date',
        endDate,
      ),
    );
    _data.fields.add(
      MapEntry(
        'end_time',
        endTime,
      ),
    );
    _data.fields.add(
      MapEntry(
        'minimum_increase',
        minimumIncrease,
      ),
    );
    _data.files.addAll(
      images.map(
        (i) => MapEntry(
          'images[]',
          MultipartFile.fromFileSync(
            i.path,
            filename: i.path.split(Platform.pathSeparator).last,
          ),
        ),
      ),
    );
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<CreateAuctionResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
              contentType: 'multipart/form-data',
            )
            .compose(
              _dio.options,
              'v1/auctions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = CreateAuctionResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetAllAuctionsResponseModel> getAllAuctions({
    int? minPrice,
    int? maxPrice,
    int? categoryId,
  }) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{
      r'min_price': minPrice,
      r'max_price': maxPrice,
      r'category_id': categoryId,
    };
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetAllAuctionsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/auctions',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetAllAuctionsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<OneAuctionDetailsResponseModel> getOneAuction(int auctionId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<OneAuctionDetailsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/auctions/${auctionId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = OneAuctionDetailsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<PlaceBidResponseModel> placeBid(
    int auctionId,
    PlaceBidRequestBody placeBidRequestBody,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(placeBidRequestBody.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<PlaceBidResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/auctiones/${auctionId}/place-bid',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = PlaceBidResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<PlaceBidResponseModel> buyNow(int auctionId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<PlaceBidResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/auctiones/${auctionId}/buy-now',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = PlaceBidResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetBidsResponseModel> getAuctionBids(int auctionId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetBidsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/auctiones/${auctionId}/bids',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetBidsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<UserReceiveAuctionResponseModel> userReceiveAuction(
    int auctionId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<UserReceiveAuctionResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/auctiones/${auctionId}/received',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = UserReceiveAuctionResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetBalanceResponseModel> getMyBalance() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetBalanceResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/wallets/my-balance',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetBalanceResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetAllOffersResponseModel> getAllOffers() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetAllOffersResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/offers',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetAllOffersResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetAllOffersResponseModel> getOneOffer(String coupon) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'coupon': coupon};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetAllOffersResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/get-coupon',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetAllOffersResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<PostCommentResponseModel> postComment(
    PostCommentRequestBody postCommentRequestBody,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(postCommentRequestBody.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<PostCommentResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/comments',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = PostCommentResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetCommentsResponseModel> allProductComments(int productId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetCommentsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/comments/${productId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetCommentsResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<DeleteCommentResponseModel> deleteProductComment(int commentId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<DeleteCommentResponseModel>(
        Options(
              method: 'DELETE',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/comments/${commentId}',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = DeleteCommentResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ReviewResponseModel> postReview(
    int productId,
    ReviewRequestBody reviewRequestBody,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(reviewRequestBody.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ReviewResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/products/${productId}/review',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ReviewResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<IncrementViewsNumberResponseModel> incrementViewsNumber(
    int productId,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<IncrementViewsNumberResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/products/${productId}/increment-views',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = IncrementViewsNumberResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<ChargeWalletResponseModel> chargeWallet(
    ChargeWalletRequestBody chargeWalletRequestBody,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(chargeWalletRequestBody.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<ChargeWalletResponseModel>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/wallets/charge',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = ChargeWalletResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetBranchesResponseModel> getBranches() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetBranchesResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/branches',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetBranchesResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<StartChatResponseModel> startPrivateChat(
    StartChatRequestBody body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<StartChatResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/chats',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = StartChatResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<GetMessagesResponseModel> getChatMessages(
    int chatId,
    int? page,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'page': page};
    queryParameters.removeWhere((k, v) => v == null);
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetMessagesResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/chats/${chatId}/messages',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetMessagesResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<SendChatMessageResponseModel> sendChatMessage(
    int chatId,
    SendChatMessageRequestBody body,
  ) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final _data = <String, dynamic>{};
    _data.addAll(body.toJson());
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<SendChatMessageResponseModel>(
        Options(
              method: 'POST',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/chats/${chatId}/messages',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = SendChatMessageResponseModel.fromJson(_result.data!);
    return value;
  }

  @override
  Future<dynamic> readMessages(int chatId) async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch(
      _setStreamType<dynamic>(
        Options(
              method: 'PATCH',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/chats/${chatId}/read',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = _result.data;
    return value;
  }

  @override
  Future<GetMyChatsResponseModel> getMyChats() async {
    const _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    final Map<String, dynamic>? _data = null;
    final _result = await _dio.fetch<Map<String, dynamic>>(
      _setStreamType<GetMyChatsResponseModel>(
        Options(
              method: 'GET',
              headers: _headers,
              extra: _extra,
            )
            .compose(
              _dio.options,
              'v1/chats',
              queryParameters: queryParameters,
              data: _data,
            )
            .copyWith(
              baseUrl: _combineBaseUrls(
                _dio.options.baseUrl,
                baseUrl,
              ),
            ),
      ),
    );
    final value = GetMyChatsResponseModel.fromJson(_result.data!);
    return value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(
    String dioBaseUrl,
    String? baseUrl,
  ) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}
