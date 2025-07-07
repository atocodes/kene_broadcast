import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/core/common/models/server_response_model.dart';

abstract class AtoDesignsChannelState {}

class AtoDesignsInitalState extends AtoDesignsChannelState {}

class AtoDesignsLoadingState extends AtoDesignsChannelState {
  String? content;
  AtoDesignsLoadingState({this.content});
}

class AtoDesignsUpdatingChannelInfo extends AtoDesignsChannelState {
  String? content;
  AtoDesignsUpdatingChannelInfo({this.content});
}

class AtoDesignsPostingDesignState extends AtoDesignsChannelState {
  String? message = "posting design";
  AtoDesignsPostingDesignState({this.message});
}

class AtoDesignsPostingAnouncementState extends AtoDesignsChannelState {
  String? message = "posting anouncement";
  AtoDesignsPostingAnouncementState({this.message});
}

class AtoDesignsPostingSuccessState extends AtoDesignsChannelState {
  ServerResponseModel? resoponse;
  AtoDesignsPostingSuccessState({this.resoponse});
}

class AtoDesignsChannelErrorState extends AtoDesignsChannelState {
  Object? error;
  AtoDesignsChannelErrorState({this.error});
}

class AtoDesignsChannelInfoFetchedSuccessfulyState
    extends AtoDesignsChannelState {
  TelegramChannel telegramChannel;
  AtoDesignsChannelInfoFetchedSuccessfulyState({required this.telegramChannel});
}

class AtoDesignsChannelInfoUpdated extends AtoDesignsChannelState {
  ServerResponseModel? response;
  AtoDesignsChannelInfoUpdated({this.response});
}
