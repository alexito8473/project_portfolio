import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:proyect_porfolio/config/emailjs_config.dart';
import 'package:proyect_porfolio/data/models/message.dart';

class SendMessageRepository {
  final String serviceId;
  final String templateId;
  final String secondTemplateId;
  final String userId;
  final Uri uri;

  SendMessageRepository._({
    required this.serviceId,
    required this.templateId,
    required this.secondTemplateId,
    required this.userId,
    required this.uri,
  });

  factory SendMessageRepository.init() => SendMessageRepository._(
        uri: Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
        serviceId: EmailJsConfig.serviceId,
        templateId: EmailJsConfig.templateId,
        secondTemplateId: EmailJsConfig.secondTemplateId,
        userId: EmailJsConfig.userId,
      );

  Future<http.Response> sendEmailToMe(Message message) {
    return http.post(
      uri,
      headers: const {'Content-Type': 'application/json'},
      body: json.encode({
        'service_id': serviceId,
        'template_id': templateId,
        'user_id': userId,
        'template_params': {
          'user_name': message.name,
          'user_email': message.email,
          'user_subject': message.subject,
          'user_message': message.message,
        },
      }),
    );
  }

  Future<http.Response> sendEmailToPerson(Message message) {
    return http.post(
      uri,
      headers: const {'Content-Type': 'application/json'},
      body: json.encode({
        'service_id': serviceId,
        'template_id': secondTemplateId,
        'user_id': userId,
        'template_params': {
          'user_name': message.name,
          'user_email': message.email,
        },
      }),
    );
  }
}
