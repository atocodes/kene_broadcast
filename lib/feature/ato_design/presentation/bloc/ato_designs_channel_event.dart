import 'package:ato_designs/core/common/entity/telegram_channel.dart';
import 'package:ato_designs/core/request_models/DynamicPostBodyModel.dart';
import 'package:ato_designs/core/request_models/anouncement_post_model.dart';

abstract class AtoDesignsChannelEvent {}

class GetChannelInfoEvent extends AtoDesignsChannelEvent {}

class CreateDynamicPostEvent extends AtoDesignsChannelEvent {
  DynamicPostBodyModel body;
  CreateDynamicPostEvent({required this.body});
}

class CreateAnouncemtnPostEvent extends AtoDesignsChannelEvent {
  AnouncementPostModel body;
  CreateAnouncemtnPostEvent({required this.body});
}

class UpdateChannelInfoEvent extends AtoDesignsChannelEvent {
  TelegramChannelUpdate update;
  UpdateChannelInfoEvent({required this.update});
}
