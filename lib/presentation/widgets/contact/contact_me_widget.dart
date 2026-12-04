import 'package:auto_size_text/auto_size_text.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:proyect_porfolio/data/models/message.dart';
import 'package:proyect_porfolio/domain/blocs/appSendMessage/app_send_message_bloc.dart';
import 'package:proyect_porfolio/presentation/utils/calculate_size.dart';
import '../../../domain/cubits/appTheme/app_theme_cubit.dart';
import '../../../l10n/app_localizations.dart';
import '../customWidget/custom_button_widget.dart';

class ContactToMeWidget extends StatefulWidget {
  const ContactToMeWidget({super.key});

  @override
  State<ContactToMeWidget> createState() => _ContactToMeWidgetState();
}

class _ContactToMeWidgetState extends State<ContactToMeWidget> {
  final TextEditingController _controllerName = TextEditingController();
  final TextEditingController _controllerEmail = TextEditingController();
  final TextEditingController _controllerMessage = TextEditingController();
  final TextEditingController _controllerSubject = TextEditingController();
  final ValueNotifier<bool> _isDesactivateButton = ValueNotifier<bool>(true);

  @override
  void dispose() {
    _controllerName.dispose();
    _controllerEmail.dispose();
    _controllerMessage.dispose();
    _controllerSubject.dispose();
    _isDesactivateButton.dispose();
    super.dispose();
  }

  void checkIsDesactivateButton() {
    final isCurrentDesactivateButton = _controllerName.text.isEmpty ||
        _controllerEmail.text.isEmpty ||
        _controllerMessage.text.isEmpty ||
        _controllerSubject.text.isEmpty ||
        !EmailValidator.validate(_controllerEmail.text);
    if (isCurrentDesactivateButton != _isDesactivateButton.value) {
      _isDesactivateButton.value = isCurrentDesactivateButton;
    }
  }

  void _clearForm() {
    _controllerName.clear();
    _controllerEmail.clear();
    _controllerMessage.clear();
    _controllerSubject.clear();
    _isDesactivateButton.value = true;
  }

  void _sendEmail(BuildContext context) {
    if (_isDesactivateButton.value) return;
    final name = _controllerName.text;
    final email = _controllerEmail.text;
    final message = _controllerMessage.text;
    final subject = _controllerSubject.text;
    context.read<AppSendMessageBloc>().add(AppSendMessageEvent(
        message: Message(
            name: name, subject: subject, message: message, email: email)));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations locale = AppLocalizations.of(context)!;
    final Size size = MediaQuery.sizeOf(context);
    final bool isMobile = CalculateSize.isMobile(size);
    return BlocListener<AppSendMessageBloc, AppSendMessageState>(
      listenWhen: (previous, current) =>
          current.sentFinished && !previous.sentFinished,
      listener: (context, state) {
        if (state.sentSuccessfully) {
          _clearForm();
        }
      },
      child: BlocBuilder<AppSendMessageBloc, AppSendMessageState>(
          builder: (context, state) {
        return SliverToBoxAdapter(
            child: BlocSelector<AppThemeCubit, AppThemeState, bool>(
          selector: (state) => state.appTheme.isDarkMode(),
          builder: (context, isDarkMode) {
            return Container(
                margin: EdgeInsets.symmetric(
                    horizontal:
                        isMobile ? size.width * 0.1 : size.width * 0.15),
                padding: EdgeInsets.symmetric(
                    vertical: size.width * 0.02, horizontal: size.width * 0.08),
                width: isMobile ? size.width * .8 : size.width * .6,
                height: 520,
                decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                          color: isDarkMode
                              ? Colors.white30
                              : Colors.blueAccent.withValues(alpha: 0.4),
                          blurRadius: 4,
                          spreadRadius: 3)
                    ],
                    color: isDarkMode
                        ? Colors.black
                        : Colors.white.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(20)),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ContactToMeFormField(
                          myController: _controllerName,
                          icon: const Icon(Icons.person),
                          title: locale.formName,
                          isBigMessage: false,
                          checkIsDesactivateButton: checkIsDesactivateButton),
                      ContactToMeFormField(
                          myController: _controllerEmail,
                          icon: const Icon(Icons.email),
                          title: locale.formEmail,
                          isBigMessage: false,
                          keyboardType: TextInputType.emailAddress,
                          autofillHints: const [AutofillHints.email],
                          checkIsDesactivateButton: checkIsDesactivateButton),
                      ContactToMeFormField(
                          myController: _controllerSubject,
                          title: locale.formSubject,
                          isBigMessage: false,
                          checkIsDesactivateButton: checkIsDesactivateButton,
                          icon: const Icon(Icons.subject)),
                      ContactToMeFormField(
                          myController: _controllerMessage,
                          icon: const Icon(Icons.edit),
                          title: locale.formMessage,
                          isBigMessage: true,
                          checkIsDesactivateButton: checkIsDesactivateButton),
                      ValueListenableBuilder<bool>(
                          valueListenable: _isDesactivateButton,
                          builder: (context, isDesactivate, child) {
                            return Row(
                                textDirection: TextDirection.rtl,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Align(
                                      alignment: Alignment.centerRight,
                                      child: ButtonSentEmail(
                                          isDesactivate: isDesactivate,
                                          sendEmail: () =>
                                              _sendEmail(context))),
                                  if (state.sentFinished)
                                    Expanded(
                                        child: Padding(
                                            padding: const EdgeInsets.only(
                                                right: 15),
                                            child: AutoSizeText(
                                              state.sentSuccessfully
                                                  ? locale.formRequestCorrect
                                                  : locale.formRequestInCorrect,
                                              maxLines: 3,
                                              style:
                                                  const TextStyle(fontSize: 18),
                                            ))),
                                  if (state.sendMessage)
                                    const CircularProgressIndicator()
                                ]);
                          })
                    ]));
          },
        ));
      }),
    );
  }
}

class ContactToMeFormField extends StatelessWidget {
  final Function checkIsDesactivateButton;
  final TextEditingController myController;
  final Icon icon;
  final String title;
  final bool isBigMessage;
  final TextInputType? keyboardType;
  final Iterable<String>? autofillHints;

  const ContactToMeFormField(
      {super.key,
      required this.myController,
      required this.icon,
      required this.title,
      required this.isBigMessage,
      this.keyboardType,
      this.autofillHints,
      required this.checkIsDesactivateButton});

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return TextFormField(
        onChanged: (value) => checkIsDesactivateButton(),
        controller: myController,
        keyboardType: keyboardType,
        autofillHints: autofillHints,
        maxLines: isBigMessage ? 5 : 1,
        decoration: InputDecoration(
            labelText: title,
            focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                    color: isDarkMode ? Colors.white : Colors.blue,
                    width: 2.5)),
            floatingLabelStyle:
                TextStyle(color: isDarkMode ? Colors.white : null, height: 20),
            disabledBorder: InputBorder.none,
            prefixIcon: icon,
            filled: true,
            fillColor: isDarkMode ? Colors.grey.shade700 : Colors.white,
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(10))));
  }
}
