part of 'qr_bloc.dart';

abstract class QrEvent {}

class PreviewCodeEvent extends QrEvent {
  PreviewCodeEvent({required this.code});

  final String code;
}

class RedeemCodeEvent extends QrEvent {
  RedeemCodeEvent({required this.code});

  final String code;
}

class ClearQrEvent extends QrEvent {}
