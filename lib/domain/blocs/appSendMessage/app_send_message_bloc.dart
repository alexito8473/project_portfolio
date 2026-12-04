import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:proyect_porfolio/data/models/message.dart';

import '../../repositories/send_message_repository.dart';

part 'app_send_message_event.dart';
part 'app_send_message_state.dart';

class AppSendMessageBloc
    extends Bloc<AppSendMessageEvent, AppSendMessageState> {
  final SendMessageRepository _sendMessage = SendMessageRepository.init();

  AppSendMessageBloc() : super(AppSendMessageStateInit()) {
    on<AppSendMessageEvent>((event, emit) async {
      if (state.sendMessage) return;

      emit(state.copyWitch(
          sendMessage: true, sentSuccessfully: false, sentFinished: false));

      try {
        final response = await _sendMessage
            .sendEmailToMe(event.message)
            .timeout(const Duration(seconds: 20));

        if (isClosed) return;

        final bool success = response.statusCode == 200;
        emit(state.copyWitch(
            sendMessage: false, sentSuccessfully: success, sentFinished: true));

        if (success) {
          unawaited(_sendMessage
              .sendEmailToPerson(event.message)
              .timeout(const Duration(seconds: 20))
              .then<void>((_) {}, onError: (Object _) {}));
        }
      } catch (_) {
        if (isClosed) return;
        emit(state.copyWitch(
            sendMessage: false, sentSuccessfully: false, sentFinished: true));
      }
    });
  }
}
