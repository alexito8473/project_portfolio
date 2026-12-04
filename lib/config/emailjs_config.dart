/// Configuración pública de EmailJS.
///
/// Estos identificadores se envían al navegador por diseño. Se pueden
/// sobreescribir en tiempo de compilación con:
/// `flutter build web --dart-define=EMAIL_SERVICE_ID=...`
abstract final class EmailJsConfig {
  static const String serviceId = String.fromEnvironment(
    'EMAIL_SERVICE_ID',
    defaultValue: 'service_zi5ckk6',
  );

  static const String templateId = String.fromEnvironment(
    'EMAIL_TEMPLATE_ID',
    defaultValue: 'template_1wx4u8i',
  );

  static const String secondTemplateId = String.fromEnvironment(
    'EMAIL_SECOND_TEMPLATE_ID',
    defaultValue: 'template_pvnw2ir',
  );

  static const String userId = String.fromEnvironment(
    'EMAIL_USER_ID',
    defaultValue: 'IKRuVPPbx_KnUrlrW',
  );
}
