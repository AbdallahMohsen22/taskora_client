import 'package:taskora/features/pages/data/models/send_message_request_body.dart';
import 'package:taskora/features/pages/data/models/send_message_response_model.dart';
import 'package:taskora/features/pages/domain/entities/about_entity.dart';
import 'package:taskora/features/pages/domain/entities/contact_us_entity.dart';
import 'package:taskora/features/pages/domain/entities/faq_entity.dart';
import 'package:taskora/features/pages/domain/entities/privacy_policy_entity.dart';

abstract class PagesRepository {
  Future<AboutEntity> getAboutApp();
  Future<PrivacyPolicyEntity> getPrivacyPolicy();
  Future<List<FaqEntity>> getFaqs();
  Future<ContactUsEntity> getContactUs();
  Future<SendMessageResponseModel> sendMessage(SendMessageRequestBody request);
}
