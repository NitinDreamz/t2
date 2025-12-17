abstract class DbHandlerEvent {}

class GetWalletBalanceEvent extends DbHandlerEvent {
  final String memberId;

  GetWalletBalanceEvent({required this.memberId});
}

class GetRechargeHistoryListEvent extends DbHandlerEvent {
  final String memberId;

  GetRechargeHistoryListEvent({required this.memberId});
}

class CallRejectedEvent extends DbHandlerEvent {}

class GetStateListEvent extends DbHandlerEvent {}

class GetAvatarListEvent extends DbHandlerEvent {}

class GetEmojiListEvent extends DbHandlerEvent {}

class GetLanguageListEvent extends DbHandlerEvent {}

class GetRechargePackListEvent extends DbHandlerEvent {}

class GetReportsListEvent extends DbHandlerEvent {
  final String memberId;

  GetReportsListEvent({required this.memberId});
}

class UpdateMemberProfileEvent extends DbHandlerEvent {
  final num memberId;
  final String userName;
  final String address;
  final String location;
  final String language;

  UpdateMemberProfileEvent({
    required this.memberId,
    required this.userName,
    required this.address,
    required this.location,
    required this.language,
  });
}

class UpdateProfilePictureEvent extends DbHandlerEvent {
  final num memberId;
  final String image;
  final String imageType;

  UpdateProfilePictureEvent({
    required this.memberId,
    required this.image,
    required this.imageType,
  });
}

class UpdateMoodEvent extends DbHandlerEvent {
  final num memberId;
  final String image;
  final String imageType;

  UpdateMoodEvent({
    required this.memberId,
    required this.image,
    required this.imageType,
  });
}

class GetTopMemberListEvent extends DbHandlerEvent {
  final String memberId;

  GetTopMemberListEvent({required this.memberId});
}

class GetActiveMemberListEvent extends DbHandlerEvent {
  final String memberId;

  GetActiveMemberListEvent({required this.memberId});
}

class GetRandomTopMemberListEvent extends DbHandlerEvent {
  final String memberId;

  GetRandomTopMemberListEvent({required this.memberId});
}

class GetCallHistoryListEvent extends DbHandlerEvent {
  final String memberId;

  GetCallHistoryListEvent({required this.memberId});
}

class AddReportEvent extends DbHandlerEvent {
  final num reporterId;
  final num targetId;
  final String reason;

  AddReportEvent({
    required this.reporterId,
    required this.reason,
    required this.targetId,
  });
}

class DeleteReportEvent extends DbHandlerEvent {
  final num reportId;

  DeleteReportEvent({required this.reportId});
}
