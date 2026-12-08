#scope_module


SteamInternal_CreateInterface :: (version: *u8) -> *ISteamClient #foreign steam;

SteamAPI_SteamClient :: () -> *ISteamClient {
    return SteamInternal_CreateInterface(STEAMCLIENT_INTERFACE_VERSION);
}


#scope_export


SteamClient :: () -> *ISteamClient {
    return SteamInternal_CreateInterface(STEAMCLIENT_INTERFACE_VERSION);
}

// ISteamClient
CreateSteamPipe :: (self: *ISteamClient) -> HSteamPipe #foreign steam "SteamAPI_ISteamClient_CreateSteamPipe";
BReleaseSteamPipe :: (self: *ISteamClient, hSteamPipe: HSteamPipe) -> bool #foreign steam "SteamAPI_ISteamClient_BReleaseSteamPipe";
ConnectToGlobalUser :: (self: *ISteamClient, hSteamPipe: HSteamPipe) -> HSteamUser #foreign steam "SteamAPI_ISteamClient_ConnectToGlobalUser";
CreateLocalUser :: (self: *ISteamClient, phSteamPipe: *HSteamPipe, eAccountType: EAccountType) -> HSteamUser #foreign steam "SteamAPI_ISteamClient_CreateLocalUser";
ReleaseUser :: (self: *ISteamClient, hSteamPipe: HSteamPipe, hUser: HSteamUser) #foreign steam "SteamAPI_ISteamClient_ReleaseUser";
GetISteamUser :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamUser #foreign steam "SteamAPI_ISteamClient_GetISteamUser";
GetISteamGameServer :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamGameServer #foreign steam "SteamAPI_ISteamClient_GetISteamGameServer";
SetLocalIPBinding :: (self: *ISteamClient, unIP: *SteamIPAddress_t, usPort: uint16) #foreign steam "SteamAPI_ISteamClient_SetLocalIPBinding";
GetISteamFriends :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamFriends #foreign steam "SteamAPI_ISteamClient_GetISteamFriends";
GetISteamUtils :: (self: *ISteamClient, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamUtils #foreign steam "SteamAPI_ISteamClient_GetISteamUtils";
GetISteamMatchmaking :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamMatchmaking #foreign steam "SteamAPI_ISteamClient_GetISteamMatchmaking";
GetISteamMatchmakingServers :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamMatchmakingServers #foreign steam "SteamAPI_ISteamClient_GetISteamMatchmakingServers";
GetISteamGenericInterface :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *void #foreign steam "SteamAPI_ISteamClient_GetISteamGenericInterface";
GetISteamUserStats :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamUserStats #foreign steam "SteamAPI_ISteamClient_GetISteamUserStats";
GetISteamGameServerStats :: (self: *ISteamClient, hSteamuser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamGameServerStats #foreign steam "SteamAPI_ISteamClient_GetISteamGameServerStats";
GetISteamApps :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamApps #foreign steam "SteamAPI_ISteamClient_GetISteamApps";
GetISteamNetworking :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamNetworking #foreign steam "SteamAPI_ISteamClient_GetISteamNetworking";
GetISteamRemoteStorage :: (self: *ISteamClient, hSteamuser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamRemoteStorage #foreign steam "SteamAPI_ISteamClient_GetISteamRemoteStorage";
GetISteamScreenshots :: (self: *ISteamClient, hSteamuser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamScreenshots #foreign steam "SteamAPI_ISteamClient_GetISteamScreenshots";
GetIPCCallCount :: (self: *ISteamClient) -> uint32 #foreign steam "SteamAPI_ISteamClient_GetIPCCallCount";
SetWarningMessageHook :: (self: *ISteamClient, pFunction: SteamAPIWarningMessageHook_t) #foreign steam "SteamAPI_ISteamClient_SetWarningMessageHook";
BShutdownIfAllPipesClosed :: (self: *ISteamClient) -> bool #foreign steam "SteamAPI_ISteamClient_BShutdownIfAllPipesClosed";
GetISteamHTTP :: (self: *ISteamClient, hSteamuser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamHTTP #foreign steam "SteamAPI_ISteamClient_GetISteamHTTP";
GetISteamController :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamController #foreign steam "SteamAPI_ISteamClient_GetISteamController";
GetISteamUGC :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamUGC #foreign steam "SteamAPI_ISteamClient_GetISteamUGC";
GetISteamMusic :: (self: *ISteamClient, hSteamuser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamMusic #foreign steam "SteamAPI_ISteamClient_GetISteamMusic";
GetISteamHTMLSurface :: (self: *ISteamClient, hSteamuser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamHTMLSurface #foreign steam "SteamAPI_ISteamClient_GetISteamHTMLSurface";
GetISteamInventory :: (self: *ISteamClient, hSteamuser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamInventory #foreign steam "SteamAPI_ISteamClient_GetISteamInventory";
GetISteamVideo :: (self: *ISteamClient, hSteamuser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamVideo #foreign steam "SteamAPI_ISteamClient_GetISteamVideo";
GetISteamParentalSettings :: (self: *ISteamClient, hSteamuser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamParentalSettings #foreign steam "SteamAPI_ISteamClient_GetISteamParentalSettings";
GetISteamInput :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamInput #foreign steam "SteamAPI_ISteamClient_GetISteamInput";
GetISteamParties :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamParties #foreign steam "SteamAPI_ISteamClient_GetISteamParties";
GetISteamRemotePlay :: (self: *ISteamClient, hSteamUser: HSteamUser, hSteamPipe: HSteamPipe, pchVersion: *char) -> *ISteamRemotePlay #foreign steam "SteamAPI_ISteamClient_GetISteamRemotePlay";

// ISteamUser
SteamUser :: () -> *ISteamUser #foreign steam "SteamAPI_SteamUser_v023";
GetHSteamUser :: (self: *ISteamUser) -> HSteamUser #foreign steam "SteamAPI_ISteamUser_GetHSteamUser";
BLoggedOn :: (self: *ISteamUser) -> bool #foreign steam "SteamAPI_ISteamUser_BLoggedOn";
GetSteamID :: (self: *ISteamUser) -> uint64_steamid #foreign steam "SteamAPI_ISteamUser_GetSteamID";
InitiateGameConnection_DEPRECATED :: (self: *ISteamUser, pAuthBlob: *void, cbMaxAuthBlob: s32, steamIDGameServer: uint64_steamid, unIPServer: uint32, usPortServer: uint16, bSecure: bool) -> s32 #foreign steam "SteamAPI_ISteamUser_InitiateGameConnection_DEPRECATED";
TerminateGameConnection_DEPRECATED :: (self: *ISteamUser, unIPServer: uint32, usPortServer: uint16) #foreign steam "SteamAPI_ISteamUser_TerminateGameConnection_DEPRECATED";
TrackAppUsageEvent :: (self: *ISteamUser, gameID: uint64_gameid, eAppUsageEvent: s32, pchExtraInfo: *char) #foreign steam "SteamAPI_ISteamUser_TrackAppUsageEvent";
GetUserDataFolder :: (self: *ISteamUser, pchBuffer: *char, cubBuffer: s32) -> bool #foreign steam "SteamAPI_ISteamUser_GetUserDataFolder";
StartVoiceRecording :: (self: *ISteamUser) #foreign steam "SteamAPI_ISteamUser_StartVoiceRecording";
StopVoiceRecording :: (self: *ISteamUser) #foreign steam "SteamAPI_ISteamUser_StopVoiceRecording";
GetAvailableVoice :: (self: *ISteamUser, pcbCompressed: *uint32, pcbUncompressed_Deprecated: *uint32, nUncompressedVoiceDesiredSampleRate_Deprecated: uint32) -> EVoiceResult #foreign steam "SteamAPI_ISteamUser_GetAvailableVoice";
GetVoice :: (self: *ISteamUser, bWantCompressed: bool, pDestBuffer: *void, cbDestBufferSize: uint32, nBytesWritten: *uint32, bWantUncompressed_Deprecated: bool, pUncompressedDestBuffer_Deprecated: *void, cbUncompressedDestBufferSize_Deprecated: uint32, nUncompressBytesWritten_Deprecated: *uint32, nUncompressedVoiceDesiredSampleRate_Deprecated: uint32) -> EVoiceResult #foreign steam "SteamAPI_ISteamUser_GetVoice";
DecompressVoice :: (self: *ISteamUser, pCompressed: *void, cbCompressed: uint32, pDestBuffer: *void, cbDestBufferSize: uint32, nBytesWritten: *uint32, nDesiredSampleRate: uint32) -> EVoiceResult #foreign steam "SteamAPI_ISteamUser_DecompressVoice";
GetVoiceOptimalSampleRate :: (self: *ISteamUser) -> uint32 #foreign steam "SteamAPI_ISteamUser_GetVoiceOptimalSampleRate";
GetAuthSessionTicket :: (self: *ISteamUser, pTicket: *void, cbMaxTicket: s32, pcbTicket: *uint32, pSteamNetworkingIdentity: *SteamNetworkingIdentity) -> HAuthTicket #foreign steam "SteamAPI_ISteamUser_GetAuthSessionTicket";
GetAuthTicketForWebApi :: (self: *ISteamUser, pchIdentity: *char) -> HAuthTicket #foreign steam "SteamAPI_ISteamUser_GetAuthTicketForWebApi";
BeginAuthSession :: (self: *ISteamUser, pAuthTicket: *void, cbAuthTicket: s32, steamID: uint64_steamid) -> EBeginAuthSessionResult #foreign steam "SteamAPI_ISteamUser_BeginAuthSession";
EndAuthSession :: (self: *ISteamUser, steamID: uint64_steamid) #foreign steam "SteamAPI_ISteamUser_EndAuthSession";
CancelAuthTicket :: (self: *ISteamUser, hAuthTicket: HAuthTicket) #foreign steam "SteamAPI_ISteamUser_CancelAuthTicket";
UserHasLicenseForApp :: (self: *ISteamUser, steamID: uint64_steamid, appID: AppId_t) -> EUserHasLicenseForAppResult #foreign steam "SteamAPI_ISteamUser_UserHasLicenseForApp";
BIsBehindNAT :: (self: *ISteamUser) -> bool #foreign steam "SteamAPI_ISteamUser_BIsBehindNAT";
AdvertiseGame :: (self: *ISteamUser, steamIDGameServer: uint64_steamid, unIPServer: uint32, usPortServer: uint16) #foreign steam "SteamAPI_ISteamUser_AdvertiseGame";
RequestEncryptedAppTicket :: (self: *ISteamUser, pDataToInclude: *void, cbDataToInclude: s32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUser_RequestEncryptedAppTicket";
GetEncryptedAppTicket :: (self: *ISteamUser, pTicket: *void, cbMaxTicket: s32, pcbTicket: *uint32) -> bool #foreign steam "SteamAPI_ISteamUser_GetEncryptedAppTicket";
GetGameBadgeLevel :: (self: *ISteamUser, nSeries: s32, bFoil: bool) -> s32 #foreign steam "SteamAPI_ISteamUser_GetGameBadgeLevel";
GetPlayerSteamLevel :: (self: *ISteamUser) -> s32 #foreign steam "SteamAPI_ISteamUser_GetPlayerSteamLevel";
RequestStoreAuthURL :: (self: *ISteamUser, pchRedirectURL: *char) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUser_RequestStoreAuthURL";
BIsPhoneVerified :: (self: *ISteamUser) -> bool #foreign steam "SteamAPI_ISteamUser_BIsPhoneVerified";
BIsTwoFactorEnabled :: (self: *ISteamUser) -> bool #foreign steam "SteamAPI_ISteamUser_BIsTwoFactorEnabled";
BIsPhoneIdentifying :: (self: *ISteamUser) -> bool #foreign steam "SteamAPI_ISteamUser_BIsPhoneIdentifying";
BIsPhoneRequiringVerification :: (self: *ISteamUser) -> bool #foreign steam "SteamAPI_ISteamUser_BIsPhoneRequiringVerification";
GetMarketEligibility :: (self: *ISteamUser) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUser_GetMarketEligibility";
GetDurationControl :: (self: *ISteamUser) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUser_GetDurationControl";
BSetDurationControlOnlineState :: (self: *ISteamUser, eNewState: EDurationControlOnlineState) -> bool #foreign steam "SteamAPI_ISteamUser_BSetDurationControlOnlineState";

// ISteamFriends
SteamFriends :: () -> *ISteamFriends #foreign steam "SteamAPI_SteamFriends_v018";
GetPersonaName :: (self: *ISteamFriends) -> *char #foreign steam "SteamAPI_ISteamFriends_GetPersonaName";
GetPersonaState :: (self: *ISteamFriends) -> EPersonaState #foreign steam "SteamAPI_ISteamFriends_GetPersonaState";
GetFriendCount :: (self: *ISteamFriends, iFriendFlags: EFriendFlags) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetFriendCount";
GetFriendByIndex :: (self: *ISteamFriends, iFriend: s32, iFriendFlags: EFriendFlags) -> uint64_steamid #foreign steam "SteamAPI_ISteamFriends_GetFriendByIndex";
GetFriendRelationship :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> EFriendRelationship #foreign steam "SteamAPI_ISteamFriends_GetFriendRelationship";
GetFriendPersonaState :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> EPersonaState #foreign steam "SteamAPI_ISteamFriends_GetFriendPersonaState";
GetFriendPersonaName :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> *char #foreign steam "SteamAPI_ISteamFriends_GetFriendPersonaName";
GetFriendGamePlayed :: (self: *ISteamFriends, steamIDFriend: uint64_steamid, pFriendGameInfo: *FriendGameInfo_t) -> bool #foreign steam "SteamAPI_ISteamFriends_GetFriendGamePlayed";
GetFriendPersonaNameHistory :: (self: *ISteamFriends, steamIDFriend: uint64_steamid, iPersonaName: s32) -> *char #foreign steam "SteamAPI_ISteamFriends_GetFriendPersonaNameHistory";
GetFriendSteamLevel :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetFriendSteamLevel";
GetPlayerNickname :: (self: *ISteamFriends, steamIDPlayer: uint64_steamid) -> *char #foreign steam "SteamAPI_ISteamFriends_GetPlayerNickname";
GetFriendsGroupCount :: (self: *ISteamFriends) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetFriendsGroupCount";
GetFriendsGroupIDByIndex :: (self: *ISteamFriends, iFG: s32) -> FriendsGroupID_t #foreign steam "SteamAPI_ISteamFriends_GetFriendsGroupIDByIndex";
GetFriendsGroupName :: (self: *ISteamFriends, friendsGroupID: FriendsGroupID_t) -> *char #foreign steam "SteamAPI_ISteamFriends_GetFriendsGroupName";
GetFriendsGroupMembersCount :: (self: *ISteamFriends, friendsGroupID: FriendsGroupID_t) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetFriendsGroupMembersCount";
GetFriendsGroupMembersList :: (self: *ISteamFriends, friendsGroupID: FriendsGroupID_t, pOutSteamIDMembers: *CSteamID, nMembersCount: s32) #foreign steam "SteamAPI_ISteamFriends_GetFriendsGroupMembersList";
HasFriend :: (self: *ISteamFriends, steamIDFriend: uint64_steamid, iFriendFlags: EFriendFlags) -> bool #foreign steam "SteamAPI_ISteamFriends_HasFriend";
GetClanCount :: (self: *ISteamFriends) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetClanCount";
GetClanByIndex :: (self: *ISteamFriends, iClan: s32) -> uint64_steamid #foreign steam "SteamAPI_ISteamFriends_GetClanByIndex";
GetClanName :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> *char #foreign steam "SteamAPI_ISteamFriends_GetClanName";
GetClanTag :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> *char #foreign steam "SteamAPI_ISteamFriends_GetClanTag";
GetClanActivityCounts :: (self: *ISteamFriends, steamIDClan: uint64_steamid, pnOnline: *s32, pnInGame: *s32, pnChatting: *s32) -> bool #foreign steam "SteamAPI_ISteamFriends_GetClanActivityCounts";
DownloadClanActivityCounts :: (self: *ISteamFriends, psteamIDClans: *CSteamID, cClansToRequest: s32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamFriends_DownloadClanActivityCounts";
GetFriendCountFromSource :: (self: *ISteamFriends, steamIDSource: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetFriendCountFromSource";
GetFriendFromSourceByIndex :: (self: *ISteamFriends, steamIDSource: uint64_steamid, iFriend: s32) -> uint64_steamid #foreign steam "SteamAPI_ISteamFriends_GetFriendFromSourceByIndex";
IsUserInSource :: (self: *ISteamFriends, steamIDUser: uint64_steamid, steamIDSource: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamFriends_IsUserInSource";
SetInGameVoiceSpeaking :: (self: *ISteamFriends, steamIDUser: uint64_steamid, bSpeaking: bool) #foreign steam "SteamAPI_ISteamFriends_SetInGameVoiceSpeaking";
ActivateGameOverlay :: (self: *ISteamFriends, pchDialog: *char) #foreign steam "SteamAPI_ISteamFriends_ActivateGameOverlay";
ActivateGameOverlayToUser :: (self: *ISteamFriends, pchDialog: *char, steamID: uint64_steamid) #foreign steam "SteamAPI_ISteamFriends_ActivateGameOverlayToUser";
ActivateGameOverlayToWebPage :: (self: *ISteamFriends, pchURL: *char, eMode: EActivateGameOverlayToWebPageMode) #foreign steam "SteamAPI_ISteamFriends_ActivateGameOverlayToWebPage";
ActivateGameOverlayToStore :: (self: *ISteamFriends, nAppID: AppId_t, eFlag: EOverlayToStoreFlag) #foreign steam "SteamAPI_ISteamFriends_ActivateGameOverlayToStore";
SetPlayedWith :: (self: *ISteamFriends, steamIDUserPlayedWith: uint64_steamid) #foreign steam "SteamAPI_ISteamFriends_SetPlayedWith";
ActivateGameOverlayInviteDialog :: (self: *ISteamFriends, steamIDLobby: uint64_steamid) #foreign steam "SteamAPI_ISteamFriends_ActivateGameOverlayInviteDialog";
GetSmallFriendAvatar :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetSmallFriendAvatar";
GetMediumFriendAvatar :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetMediumFriendAvatar";
GetLargeFriendAvatar :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetLargeFriendAvatar";
RequestUserInformation :: (self: *ISteamFriends, steamIDUser: uint64_steamid, bRequireNameOnly: bool) -> bool #foreign steam "SteamAPI_ISteamFriends_RequestUserInformation";
RequestClanOfficerList :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamFriends_RequestClanOfficerList";
GetClanOwner :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> uint64_steamid #foreign steam "SteamAPI_ISteamFriends_GetClanOwner";
GetClanOfficerCount :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetClanOfficerCount";
GetClanOfficerByIndex :: (self: *ISteamFriends, steamIDClan: uint64_steamid, iOfficer: s32) -> uint64_steamid #foreign steam "SteamAPI_ISteamFriends_GetClanOfficerByIndex";
SetRichPresence :: (self: *ISteamFriends, pchKey: *char, pchValue: *char) -> bool #foreign steam "SteamAPI_ISteamFriends_SetRichPresence";
ClearRichPresence :: (self: *ISteamFriends) #foreign steam "SteamAPI_ISteamFriends_ClearRichPresence";
GetFriendRichPresence :: (self: *ISteamFriends, steamIDFriend: uint64_steamid, pchKey: *char) -> *char #foreign steam "SteamAPI_ISteamFriends_GetFriendRichPresence";
GetFriendRichPresenceKeyCount :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetFriendRichPresenceKeyCount";
GetFriendRichPresenceKeyByIndex :: (self: *ISteamFriends, steamIDFriend: uint64_steamid, iKey: s32) -> *char #foreign steam "SteamAPI_ISteamFriends_GetFriendRichPresenceKeyByIndex";
RequestFriendRichPresence :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) #foreign steam "SteamAPI_ISteamFriends_RequestFriendRichPresence";
InviteUserToGame :: (self: *ISteamFriends, steamIDFriend: uint64_steamid, pchConnectString: *char) -> bool #foreign steam "SteamAPI_ISteamFriends_InviteUserToGame";
GetCoplayFriendCount :: (self: *ISteamFriends) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetCoplayFriendCount";
GetCoplayFriend :: (self: *ISteamFriends, iCoplayFriend: s32) -> uint64_steamid #foreign steam "SteamAPI_ISteamFriends_GetCoplayFriend";
GetFriendCoplayTime :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetFriendCoplayTime";
GetFriendCoplayGame :: (self: *ISteamFriends, steamIDFriend: uint64_steamid) -> AppId_t #foreign steam "SteamAPI_ISteamFriends_GetFriendCoplayGame";
JoinClanChatRoom :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamFriends_JoinClanChatRoom";
LeaveClanChatRoom :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamFriends_LeaveClanChatRoom";
GetClanChatMemberCount :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetClanChatMemberCount";
GetChatMemberByIndex :: (self: *ISteamFriends, steamIDClan: uint64_steamid, iUser: s32) -> uint64_steamid #foreign steam "SteamAPI_ISteamFriends_GetChatMemberByIndex";
SendClanChatMessage :: (self: *ISteamFriends, steamIDClanChat: uint64_steamid, pchText: *char) -> bool #foreign steam "SteamAPI_ISteamFriends_SendClanChatMessage";
GetClanChatMessage :: (self: *ISteamFriends, steamIDClanChat: uint64_steamid, iMessage: s32, prgchText: *void, cchTextMax: s32, peChatEntryType: *EChatEntryType, psteamidChatter: *CSteamID) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetClanChatMessage";
IsClanChatAdmin :: (self: *ISteamFriends, steamIDClanChat: uint64_steamid, steamIDUser: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamFriends_IsClanChatAdmin";
IsClanChatWindowOpenInSteam :: (self: *ISteamFriends, steamIDClanChat: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamFriends_IsClanChatWindowOpenInSteam";
OpenClanChatWindowInSteam :: (self: *ISteamFriends, steamIDClanChat: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamFriends_OpenClanChatWindowInSteam";
CloseClanChatWindowInSteam :: (self: *ISteamFriends, steamIDClanChat: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamFriends_CloseClanChatWindowInSteam";
SetListenForFriendsMessages :: (self: *ISteamFriends, bInterceptEnabled: bool) -> bool #foreign steam "SteamAPI_ISteamFriends_SetListenForFriendsMessages";
ReplyToFriendMessage :: (self: *ISteamFriends, steamIDFriend: uint64_steamid, pchMsgToSend: *char) -> bool #foreign steam "SteamAPI_ISteamFriends_ReplyToFriendMessage";
GetFriendMessage :: (self: *ISteamFriends, steamIDFriend: uint64_steamid, iMessageID: s32, pvData: *void, cubData: s32, peChatEntryType: *EChatEntryType) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetFriendMessage";
GetFollowerCount :: (self: *ISteamFriends, steamID: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamFriends_GetFollowerCount";
IsFollowing :: (self: *ISteamFriends, steamID: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamFriends_IsFollowing";
EnumerateFollowingList :: (self: *ISteamFriends, unStartIndex: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamFriends_EnumerateFollowingList";
IsClanPublic :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamFriends_IsClanPublic";
IsClanOfficialGameGroup :: (self: *ISteamFriends, steamIDClan: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamFriends_IsClanOfficialGameGroup";
GetNumChatsWithUnreadPriorityMessages :: (self: *ISteamFriends) -> s32 #foreign steam "SteamAPI_ISteamFriends_GetNumChatsWithUnreadPriorityMessages";
ActivateGameOverlayRemotePlayTogetherInviteDialog :: (self: *ISteamFriends, steamIDLobby: uint64_steamid) #foreign steam "SteamAPI_ISteamFriends_ActivateGameOverlayRemotePlayTogetherInviteDialog";
RegisterProtocolInOverlayBrowser :: (self: *ISteamFriends, pchProtocol: *char) -> bool #foreign steam "SteamAPI_ISteamFriends_RegisterProtocolInOverlayBrowser";
ActivateGameOverlayInviteDialogConnectString :: (self: *ISteamFriends, pchConnectString: *char) #foreign steam "SteamAPI_ISteamFriends_ActivateGameOverlayInviteDialogConnectString";
RequestEquippedProfileItems :: (self: *ISteamFriends, steamID: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamFriends_RequestEquippedProfileItems";
BHasEquippedProfileItem :: (self: *ISteamFriends, steamID: uint64_steamid, itemType: ECommunityProfileItemType) -> bool #foreign steam "SteamAPI_ISteamFriends_BHasEquippedProfileItem";
GetProfileItemPropertyString :: (self: *ISteamFriends, steamID: uint64_steamid, itemType: ECommunityProfileItemType, prop: ECommunityProfileItemProperty) -> *char #foreign steam "SteamAPI_ISteamFriends_GetProfileItemPropertyString";
GetProfileItemPropertyUint :: (self: *ISteamFriends, steamID: uint64_steamid, itemType: ECommunityProfileItemType, prop: ECommunityProfileItemProperty) -> uint32 #foreign steam "SteamAPI_ISteamFriends_GetProfileItemPropertyUint";

// ISteamUtils
SteamUtils :: () -> *ISteamUtils #foreign steam "SteamAPI_SteamUtils_v011";
SteamGameServerUtils :: () -> *ISteamUtils #foreign steam "SteamAPI_SteamGameServerUtils_v011";
GetSecondsSinceAppActive :: (self: *ISteamUtils) -> uint32 #foreign steam "SteamAPI_ISteamUtils_GetSecondsSinceAppActive";
GetSecondsSinceComputerActive :: (self: *ISteamUtils) -> uint32 #foreign steam "SteamAPI_ISteamUtils_GetSecondsSinceComputerActive";
GetConnectedUniverse :: (self: *ISteamUtils) -> EUniverse #foreign steam "SteamAPI_ISteamUtils_GetConnectedUniverse";
GetServerRealTime :: (self: *ISteamUtils) -> uint32 #foreign steam "SteamAPI_ISteamUtils_GetServerRealTime";
GetIPCountry :: (self: *ISteamUtils) -> *char #foreign steam "SteamAPI_ISteamUtils_GetIPCountry";
GetImageSize :: (self: *ISteamUtils, iImage: s32, pnWidth: *uint32, pnHeight: *uint32) -> bool #foreign steam "SteamAPI_ISteamUtils_GetImageSize";
GetImageRGBA :: (self: *ISteamUtils, iImage: s32, pubDest: *uint8, nDestBufferSize: s32) -> bool #foreign steam "SteamAPI_ISteamUtils_GetImageRGBA";
GetCurrentBatteryPower :: (self: *ISteamUtils) -> uint8 #foreign steam "SteamAPI_ISteamUtils_GetCurrentBatteryPower";
GetAppID :: (self: *ISteamUtils) -> uint32 #foreign steam "SteamAPI_ISteamUtils_GetAppID";
SetOverlayNotificationPosition :: (self: *ISteamUtils, eNotificationPosition: ENotificationPosition) #foreign steam "SteamAPI_ISteamUtils_SetOverlayNotificationPosition";
IsAPICallCompleted :: (self: *ISteamUtils, hSteamAPICall: SteamAPICall_t, pbFailed: *bool) -> bool #foreign steam "SteamAPI_ISteamUtils_IsAPICallCompleted";
GetAPICallFailureReason :: (self: *ISteamUtils, hSteamAPICall: SteamAPICall_t) -> ESteamAPICallFailure #foreign steam "SteamAPI_ISteamUtils_GetAPICallFailureReason";
GetAPICallResult :: (self: *ISteamUtils, hSteamAPICall: SteamAPICall_t, pCallback: *void, cubCallback: s32, iCallbackExpected: s32, pbFailed: *bool) -> bool #foreign steam "SteamAPI_ISteamUtils_GetAPICallResult";
GetIPCCallCount :: (self: *ISteamUtils) -> uint32 #foreign steam "SteamAPI_ISteamUtils_GetIPCCallCount";
SetWarningMessageHook :: (self: *ISteamUtils, pFunction: SteamAPIWarningMessageHook_t) #foreign steam "SteamAPI_ISteamUtils_SetWarningMessageHook";
IsOverlayEnabled :: (self: *ISteamUtils) -> bool #foreign steam "SteamAPI_ISteamUtils_IsOverlayEnabled";
BOverlayNeedsPresent :: (self: *ISteamUtils) -> bool #foreign steam "SteamAPI_ISteamUtils_BOverlayNeedsPresent";
CheckFileSignature :: (self: *ISteamUtils, szFileName: *char) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUtils_CheckFileSignature";
ShowGamepadTextInput :: (self: *ISteamUtils, eInputMode: EGamepadTextInputMode, eLineInputMode: EGamepadTextInputLineMode, pchDescription: *char, unCharMax: uint32, pchExistingText: *char) -> bool #foreign steam "SteamAPI_ISteamUtils_ShowGamepadTextInput";
GetEnteredGamepadTextLength :: (self: *ISteamUtils) -> uint32 #foreign steam "SteamAPI_ISteamUtils_GetEnteredGamepadTextLength";
GetEnteredGamepadTextInput :: (self: *ISteamUtils, pchText: *char, cchText: uint32) -> bool #foreign steam "SteamAPI_ISteamUtils_GetEnteredGamepadTextInput";
GetSteamUILanguage :: (self: *ISteamUtils) -> *char #foreign steam "SteamAPI_ISteamUtils_GetSteamUILanguage";
IsSteamRunningInVR :: (self: *ISteamUtils) -> bool #foreign steam "SteamAPI_ISteamUtils_IsSteamRunningInVR";
SetOverlayNotificationInset :: (self: *ISteamUtils, nHorizontalInset: s32, nVerticalInset: s32) #foreign steam "SteamAPI_ISteamUtils_SetOverlayNotificationInset";
IsSteamInBigPictureMode :: (self: *ISteamUtils) -> bool #foreign steam "SteamAPI_ISteamUtils_IsSteamInBigPictureMode";
StartVRDashboard :: (self: *ISteamUtils) #foreign steam "SteamAPI_ISteamUtils_StartVRDashboard";
IsVRHeadsetStreamingEnabled :: (self: *ISteamUtils) -> bool #foreign steam "SteamAPI_ISteamUtils_IsVRHeadsetStreamingEnabled";
SetVRHeadsetStreamingEnabled :: (self: *ISteamUtils, bEnabled: bool) #foreign steam "SteamAPI_ISteamUtils_SetVRHeadsetStreamingEnabled";
IsSteamChinaLauncher :: (self: *ISteamUtils) -> bool #foreign steam "SteamAPI_ISteamUtils_IsSteamChinaLauncher";
InitFilterText :: (self: *ISteamUtils, unFilterOptions: uint32) -> bool #foreign steam "SteamAPI_ISteamUtils_InitFilterText";
FilterText :: (self: *ISteamUtils, eContext: ETextFilteringContext, sourceSteamID: uint64_steamid, pchInputMessage: *char, pchOutFilteredText: *char, nByteSizeOutFilteredText: uint32) -> s32 #foreign steam "SteamAPI_ISteamUtils_FilterText";
GetIPv6ConnectivityState :: (self: *ISteamUtils, eProtocol: ESteamIPv6ConnectivityProtocol) -> ESteamIPv6ConnectivityState #foreign steam "SteamAPI_ISteamUtils_GetIPv6ConnectivityState";
ShowFloatingGamepadTextInput :: (self: *ISteamUtils, eKeyboardMode: EFloatingGamepadTextInputMode, nTextFieldXPosition: s32, nTextFieldYPosition: s32, nTextFieldWidth: s32, nTextFieldHeight: s32) -> bool #foreign steam "SteamAPI_ISteamUtils_ShowFloatingGamepadTextInput";
SetGameLauncherMode :: (self: *ISteamUtils, bLauncherMode: bool) #foreign steam "SteamAPI_ISteamUtils_SetGameLauncherMode";
DismissFloatingGamepadTextInput :: (self: *ISteamUtils) -> bool #foreign steam "SteamAPI_ISteamUtils_DismissFloatingGamepadTextInput";
DismissGamepadTextInput :: (self: *ISteamUtils) -> bool #foreign steam "SteamAPI_ISteamUtils_DismissGamepadTextInput";
IsRunningOnSteamHardware :: (self: *ISteamUtils) -> ESteamHardwareType #foreign steam "SteamAPI_ISteamUtils_IsRunningOnSteamHardware";
GetSteamHardwareDefaultConfig :: (self: *ISteamUtils) -> ESteamHardwareDefaultConfig #foreign steam "SteamAPI_ISteamUtils_GetSteamHardwareDefaultConfig";
IsRunningUnderProton :: (self: *ISteamUtils) -> bool #foreign steam "SteamAPI_ISteamUtils_IsRunningUnderProton";

// ISteamMatchmaking
SteamMatchmaking :: () -> *ISteamMatchmaking #foreign steam "SteamAPI_SteamMatchmaking_v009";
GetFavoriteGameCount :: (self: *ISteamMatchmaking) -> s32 #foreign steam "SteamAPI_ISteamMatchmaking_GetFavoriteGameCount";
GetFavoriteGame :: (self: *ISteamMatchmaking, iGame: s32, pnAppID: *AppId_t, pnIP: *uint32, pnConnPort: *uint16, pnQueryPort: *uint16, punFlags: *uint32, pRTime32LastPlayedOnServer: *uint32) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_GetFavoriteGame";
AddFavoriteGame :: (self: *ISteamMatchmaking, nAppID: AppId_t, nIP: uint32, nConnPort: uint16, nQueryPort: uint16, unFlags: uint32, rTime32LastPlayedOnServer: uint32) -> s32 #foreign steam "SteamAPI_ISteamMatchmaking_AddFavoriteGame";
RemoveFavoriteGame :: (self: *ISteamMatchmaking, nAppID: AppId_t, nIP: uint32, nConnPort: uint16, nQueryPort: uint16, unFlags: uint32) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_RemoveFavoriteGame";
RequestLobbyList :: (self: *ISteamMatchmaking) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamMatchmaking_RequestLobbyList";
AddRequestLobbyListStringFilter :: (self: *ISteamMatchmaking, pchKeyToMatch: *char, pchValueToMatch: *char, eComparisonType: ELobbyComparison) #foreign steam "SteamAPI_ISteamMatchmaking_AddRequestLobbyListStringFilter";
AddRequestLobbyListNumericalFilter :: (self: *ISteamMatchmaking, pchKeyToMatch: *char, nValueToMatch: s32, eComparisonType: ELobbyComparison) #foreign steam "SteamAPI_ISteamMatchmaking_AddRequestLobbyListNumericalFilter";
AddRequestLobbyListNearValueFilter :: (self: *ISteamMatchmaking, pchKeyToMatch: *char, nValueToBeCloseTo: s32) #foreign steam "SteamAPI_ISteamMatchmaking_AddRequestLobbyListNearValueFilter";
AddRequestLobbyListFilterSlotsAvailable :: (self: *ISteamMatchmaking, nSlotsAvailable: s32) #foreign steam "SteamAPI_ISteamMatchmaking_AddRequestLobbyListFilterSlotsAvailable";
AddRequestLobbyListDistanceFilter :: (self: *ISteamMatchmaking, eLobbyDistanceFilter: ELobbyDistanceFilter) #foreign steam "SteamAPI_ISteamMatchmaking_AddRequestLobbyListDistanceFilter";
AddRequestLobbyListResultCountFilter :: (self: *ISteamMatchmaking, cMaxResults: s32) #foreign steam "SteamAPI_ISteamMatchmaking_AddRequestLobbyListResultCountFilter";
AddRequestLobbyListCompatibleMembersFilter :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid) #foreign steam "SteamAPI_ISteamMatchmaking_AddRequestLobbyListCompatibleMembersFilter";
GetLobbyByIndex :: (self: *ISteamMatchmaking, iLobby: s32) -> uint64_steamid #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyByIndex";
CreateLobby :: (self: *ISteamMatchmaking, eLobbyType: ELobbyType, cMaxMembers: s32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamMatchmaking_CreateLobby";
JoinLobby :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamMatchmaking_JoinLobby";
LeaveLobby :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid) #foreign steam "SteamAPI_ISteamMatchmaking_LeaveLobby";
InviteUserToLobby :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, steamIDInvitee: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_InviteUserToLobby";
GetNumLobbyMembers :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamMatchmaking_GetNumLobbyMembers";
GetLobbyMemberByIndex :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, iMember: s32) -> uint64_steamid #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyMemberByIndex";
GetLobbyData :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, pchKey: *char) -> *char #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyData";
SetLobbyData :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, pchKey: *char, pchValue: *char) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_SetLobbyData";
GetLobbyDataCount :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyDataCount";
GetLobbyDataByIndex :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, iLobbyData: s32, pchKey: *char, cchKeyBufferSize: s32, pchValue: *char, cchValueBufferSize: s32) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyDataByIndex";
DeleteLobbyData :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, pchKey: *char) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_DeleteLobbyData";
GetLobbyMemberData :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, steamIDUser: uint64_steamid, pchKey: *char) -> *char #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyMemberData";
SetLobbyMemberData :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, pchKey: *char, pchValue: *char) #foreign steam "SteamAPI_ISteamMatchmaking_SetLobbyMemberData";
SendLobbyChatMsg :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, pvMsgBody: *void, cubMsgBody: s32) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_SendLobbyChatMsg";
GetLobbyChatEntry :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, iChatID: s32, pSteamIDUser: *CSteamID, pvData: *void, cubData: s32, peChatEntryType: *EChatEntryType) -> s32 #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyChatEntry";
RequestLobbyData :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_RequestLobbyData";
SetLobbyGameServer :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, unGameServerIP: uint32, unGameServerPort: uint16, steamIDGameServer: uint64_steamid) #foreign steam "SteamAPI_ISteamMatchmaking_SetLobbyGameServer";
GetLobbyGameServer :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, punGameServerIP: *uint32, punGameServerPort: *uint16, psteamIDGameServer: *CSteamID) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyGameServer";
SetLobbyMemberLimit :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, cMaxMembers: s32) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_SetLobbyMemberLimit";
GetLobbyMemberLimit :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid) -> s32 #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyMemberLimit";
SetLobbyType :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, eLobbyType: ELobbyType) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_SetLobbyType";
SetLobbyJoinable :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, bLobbyJoinable: bool) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_SetLobbyJoinable";
GetLobbyOwner :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid) -> uint64_steamid #foreign steam "SteamAPI_ISteamMatchmaking_GetLobbyOwner";
SetLobbyOwner :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, steamIDNewOwner: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_SetLobbyOwner";
SetLinkedLobby :: (self: *ISteamMatchmaking, steamIDLobby: uint64_steamid, steamIDLobbyDependent: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamMatchmaking_SetLinkedLobby";

// ISteamMatchmakingServerListResponse
ServerResponded :: (self: *ISteamMatchmakingServerListResponse, hRequest: HServerListRequest, iServer: s32) #foreign steam "SteamAPI_ISteamMatchmakingServerListResponse_ServerResponded";
ServerFailedToRespond :: (self: *ISteamMatchmakingServerListResponse, hRequest: HServerListRequest, iServer: s32) #foreign steam "SteamAPI_ISteamMatchmakingServerListResponse_ServerFailedToRespond";
RefreshComplete :: (self: *ISteamMatchmakingServerListResponse, hRequest: HServerListRequest, response: EMatchMakingServerResponse) #foreign steam "SteamAPI_ISteamMatchmakingServerListResponse_RefreshComplete";

// ISteamMatchmakingPingResponse
ServerResponded :: (self: *ISteamMatchmakingPingResponse, server: *gameserveritem_t) #foreign steam "SteamAPI_ISteamMatchmakingPingResponse_ServerResponded";
ServerFailedToRespond :: (self: *ISteamMatchmakingPingResponse) #foreign steam "SteamAPI_ISteamMatchmakingPingResponse_ServerFailedToRespond";

// ISteamMatchmakingPlayersResponse
AddPlayerToList :: (self: *ISteamMatchmakingPlayersResponse, pchName: *char, nScore: s32, flTimePlayed: float) #foreign steam "SteamAPI_ISteamMatchmakingPlayersResponse_AddPlayerToList";
PlayersFailedToRespond :: (self: *ISteamMatchmakingPlayersResponse) #foreign steam "SteamAPI_ISteamMatchmakingPlayersResponse_PlayersFailedToRespond";
PlayersRefreshComplete :: (self: *ISteamMatchmakingPlayersResponse) #foreign steam "SteamAPI_ISteamMatchmakingPlayersResponse_PlayersRefreshComplete";

// ISteamMatchmakingRulesResponse
RulesResponded :: (self: *ISteamMatchmakingRulesResponse, pchRule: *char, pchValue: *char) #foreign steam "SteamAPI_ISteamMatchmakingRulesResponse_RulesResponded";
RulesFailedToRespond :: (self: *ISteamMatchmakingRulesResponse) #foreign steam "SteamAPI_ISteamMatchmakingRulesResponse_RulesFailedToRespond";
RulesRefreshComplete :: (self: *ISteamMatchmakingRulesResponse) #foreign steam "SteamAPI_ISteamMatchmakingRulesResponse_RulesRefreshComplete";

// ISteamMatchmakingServerFriendsResponse
AddFriendToList :: (self: *ISteamMatchmakingServerFriendsResponse, steamID: uint64_steamid, pchName: *char, bCurrentlyConnected: bool) #foreign steam "SteamAPI_ISteamMatchmakingServerFriendsResponse_AddFriendToList";
FriendsFailedToRespond :: (self: *ISteamMatchmakingServerFriendsResponse) #foreign steam "SteamAPI_ISteamMatchmakingServerFriendsResponse_FriendsFailedToRespond";
FriendsRefreshComplete :: (self: *ISteamMatchmakingServerFriendsResponse) #foreign steam "SteamAPI_ISteamMatchmakingServerFriendsResponse_FriendsRefreshComplete";

// ISteamMatchmakingServers
SteamMatchmakingServers :: () -> *ISteamMatchmakingServers #foreign steam "SteamAPI_SteamMatchmakingServers_v003";
RequestInternetServerList :: (self: *ISteamMatchmakingServers, iApp: AppId_t, ppchFilters: **MatchMakingKeyValuePair_t, nFilters: uint32, pRequestServersResponse: *ISteamMatchmakingServerListResponse) -> HServerListRequest #foreign steam "SteamAPI_ISteamMatchmakingServers_RequestInternetServerList";
RequestLANServerList :: (self: *ISteamMatchmakingServers, iApp: AppId_t, pRequestServersResponse: *ISteamMatchmakingServerListResponse) -> HServerListRequest #foreign steam "SteamAPI_ISteamMatchmakingServers_RequestLANServerList";
RequestFriendsServerList :: (self: *ISteamMatchmakingServers, iApp: AppId_t, ppchFilters: **MatchMakingKeyValuePair_t, nFilters: uint32, pRequestServersResponse: *ISteamMatchmakingServerListResponse) -> HServerListRequest #foreign steam "SteamAPI_ISteamMatchmakingServers_RequestFriendsServerList";
RequestFavoritesServerList :: (self: *ISteamMatchmakingServers, iApp: AppId_t, ppchFilters: **MatchMakingKeyValuePair_t, nFilters: uint32, pRequestServersResponse: *ISteamMatchmakingServerListResponse) -> HServerListRequest #foreign steam "SteamAPI_ISteamMatchmakingServers_RequestFavoritesServerList";
RequestHistoryServerList :: (self: *ISteamMatchmakingServers, iApp: AppId_t, ppchFilters: **MatchMakingKeyValuePair_t, nFilters: uint32, pRequestServersResponse: *ISteamMatchmakingServerListResponse) -> HServerListRequest #foreign steam "SteamAPI_ISteamMatchmakingServers_RequestHistoryServerList";
RequestSpectatorServerList :: (self: *ISteamMatchmakingServers, iApp: AppId_t, ppchFilters: **MatchMakingKeyValuePair_t, nFilters: uint32, pRequestServersResponse: *ISteamMatchmakingServerListResponse) -> HServerListRequest #foreign steam "SteamAPI_ISteamMatchmakingServers_RequestSpectatorServerList";
ReleaseRequest :: (self: *ISteamMatchmakingServers, hServerListRequest: HServerListRequest) #foreign steam "SteamAPI_ISteamMatchmakingServers_ReleaseRequest";
GetServerDetails :: (self: *ISteamMatchmakingServers, hRequest: HServerListRequest, iServer: s32) -> *gameserveritem_t #foreign steam "SteamAPI_ISteamMatchmakingServers_GetServerDetails";
CancelQuery :: (self: *ISteamMatchmakingServers, hRequest: HServerListRequest) #foreign steam "SteamAPI_ISteamMatchmakingServers_CancelQuery";
RefreshQuery :: (self: *ISteamMatchmakingServers, hRequest: HServerListRequest) #foreign steam "SteamAPI_ISteamMatchmakingServers_RefreshQuery";
IsRefreshing :: (self: *ISteamMatchmakingServers, hRequest: HServerListRequest) -> bool #foreign steam "SteamAPI_ISteamMatchmakingServers_IsRefreshing";
GetServerCount :: (self: *ISteamMatchmakingServers, hRequest: HServerListRequest) -> s32 #foreign steam "SteamAPI_ISteamMatchmakingServers_GetServerCount";
RefreshServer :: (self: *ISteamMatchmakingServers, hRequest: HServerListRequest, iServer: s32) #foreign steam "SteamAPI_ISteamMatchmakingServers_RefreshServer";
PingServer :: (self: *ISteamMatchmakingServers, unIP: uint32, usPort: uint16, pRequestServersResponse: *ISteamMatchmakingPingResponse) -> HServerQuery #foreign steam "SteamAPI_ISteamMatchmakingServers_PingServer";
PlayerDetails :: (self: *ISteamMatchmakingServers, unIP: uint32, usPort: uint16, pRequestServersResponse: *ISteamMatchmakingPlayersResponse) -> HServerQuery #foreign steam "SteamAPI_ISteamMatchmakingServers_PlayerDetails";
ServerRules :: (self: *ISteamMatchmakingServers, unIP: uint32, usPort: uint16, pRequestServersResponse: *ISteamMatchmakingRulesResponse) -> HServerQuery #foreign steam "SteamAPI_ISteamMatchmakingServers_ServerRules";
ServerFriends :: (self: *ISteamMatchmakingServers, unIP: uint32, usPort: uint16, pRequestServersResponse: *ISteamMatchmakingServerFriendsResponse) -> HServerQuery #foreign steam "SteamAPI_ISteamMatchmakingServers_ServerFriends";
CancelServerQuery :: (self: *ISteamMatchmakingServers, hServerQuery: HServerQuery) #foreign steam "SteamAPI_ISteamMatchmakingServers_CancelServerQuery";

// ISteamParties
SteamParties :: () -> *ISteamParties #foreign steam "SteamAPI_SteamParties_v002";
GetNumActiveBeacons :: (self: *ISteamParties) -> uint32 #foreign steam "SteamAPI_ISteamParties_GetNumActiveBeacons";
GetBeaconByIndex :: (self: *ISteamParties, unIndex: uint32) -> PartyBeaconID_t #foreign steam "SteamAPI_ISteamParties_GetBeaconByIndex";
GetBeaconDetails :: (self: *ISteamParties, ulBeaconID: PartyBeaconID_t, pSteamIDBeaconOwner: *CSteamID, pLocation: *SteamPartyBeaconLocation_t, pchMetadata: *char, cchMetadata: s32) -> bool #foreign steam "SteamAPI_ISteamParties_GetBeaconDetails";
JoinParty :: (self: *ISteamParties, ulBeaconID: PartyBeaconID_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamParties_JoinParty";
GetNumAvailableBeaconLocations :: (self: *ISteamParties, puNumLocations: *uint32) -> bool #foreign steam "SteamAPI_ISteamParties_GetNumAvailableBeaconLocations";
GetAvailableBeaconLocations :: (self: *ISteamParties, pLocationList: *SteamPartyBeaconLocation_t, uMaxNumLocations: uint32) -> bool #foreign steam "SteamAPI_ISteamParties_GetAvailableBeaconLocations";
CreateBeacon :: (self: *ISteamParties, unOpenSlots: uint32, pBeaconLocation: *SteamPartyBeaconLocation_t, pchConnectString: *char, pchMetadata: *char) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamParties_CreateBeacon";
OnReservationCompleted :: (self: *ISteamParties, ulBeacon: PartyBeaconID_t, steamIDUser: uint64_steamid) #foreign steam "SteamAPI_ISteamParties_OnReservationCompleted";
CancelReservation :: (self: *ISteamParties, ulBeacon: PartyBeaconID_t, steamIDUser: uint64_steamid) #foreign steam "SteamAPI_ISteamParties_CancelReservation";
ChangeNumOpenSlots :: (self: *ISteamParties, ulBeacon: PartyBeaconID_t, unOpenSlots: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamParties_ChangeNumOpenSlots";
DestroyBeacon :: (self: *ISteamParties, ulBeacon: PartyBeaconID_t) -> bool #foreign steam "SteamAPI_ISteamParties_DestroyBeacon";
GetBeaconLocationData :: (self: *ISteamParties, BeaconLocation: SteamPartyBeaconLocation_t, eData: ESteamPartyBeaconLocationData, pchDataStringOut: *char, cchDataStringOut: s32) -> bool #foreign steam "SteamAPI_ISteamParties_GetBeaconLocationData";

// ISteamRemoteStorage
SteamRemoteStorage :: () -> *ISteamRemoteStorage #foreign steam "SteamAPI_SteamRemoteStorage_v016";
FileWrite :: (self: *ISteamRemoteStorage, pchFile: *char, pvData: *void, cubData: int32) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_FileWrite";
FileRead :: (self: *ISteamRemoteStorage, pchFile: *char, pvData: *void, cubDataToRead: int32) -> int32 #foreign steam "SteamAPI_ISteamRemoteStorage_FileRead";
FileWriteAsync :: (self: *ISteamRemoteStorage, pchFile: *char, pvData: *void, cubData: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_FileWriteAsync";
FileReadAsync :: (self: *ISteamRemoteStorage, pchFile: *char, nOffset: uint32, cubToRead: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_FileReadAsync";
FileReadAsyncComplete :: (self: *ISteamRemoteStorage, hReadCall: SteamAPICall_t, pvBuffer: *void, cubToRead: uint32) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_FileReadAsyncComplete";
FileForget :: (self: *ISteamRemoteStorage, pchFile: *char) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_FileForget";
FileDelete :: (self: *ISteamRemoteStorage, pchFile: *char) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_FileDelete";
FileShare :: (self: *ISteamRemoteStorage, pchFile: *char) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_FileShare";
SetSyncPlatforms :: (self: *ISteamRemoteStorage, pchFile: *char, eRemoteStoragePlatform: ERemoteStoragePlatform) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_SetSyncPlatforms";
FileWriteStreamOpen :: (self: *ISteamRemoteStorage, pchFile: *char) -> UGCFileWriteStreamHandle_t #foreign steam "SteamAPI_ISteamRemoteStorage_FileWriteStreamOpen";
FileWriteStreamWriteChunk :: (self: *ISteamRemoteStorage, writeHandle: UGCFileWriteStreamHandle_t, pvData: *void, cubData: int32) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_FileWriteStreamWriteChunk";
FileWriteStreamClose :: (self: *ISteamRemoteStorage, writeHandle: UGCFileWriteStreamHandle_t) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_FileWriteStreamClose";
FileWriteStreamCancel :: (self: *ISteamRemoteStorage, writeHandle: UGCFileWriteStreamHandle_t) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_FileWriteStreamCancel";
FileExists :: (self: *ISteamRemoteStorage, pchFile: *char) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_FileExists";
FilePersisted :: (self: *ISteamRemoteStorage, pchFile: *char) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_FilePersisted";
GetFileSize :: (self: *ISteamRemoteStorage, pchFile: *char) -> int32 #foreign steam "SteamAPI_ISteamRemoteStorage_GetFileSize";
GetFileTimestamp :: (self: *ISteamRemoteStorage, pchFile: *char) -> int64 #foreign steam "SteamAPI_ISteamRemoteStorage_GetFileTimestamp";
GetSyncPlatforms :: (self: *ISteamRemoteStorage, pchFile: *char) -> ERemoteStoragePlatform #foreign steam "SteamAPI_ISteamRemoteStorage_GetSyncPlatforms";
GetFileCount :: (self: *ISteamRemoteStorage) -> int32 #foreign steam "SteamAPI_ISteamRemoteStorage_GetFileCount";
GetFileNameAndSize :: (self: *ISteamRemoteStorage, iFile: s32, pnFileSizeInBytes: *int32) -> *char #foreign steam "SteamAPI_ISteamRemoteStorage_GetFileNameAndSize";
GetQuota :: (self: *ISteamRemoteStorage, pnTotalBytes: *uint64, puAvailableBytes: *uint64) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_GetQuota";
IsCloudEnabledForAccount :: (self: *ISteamRemoteStorage) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_IsCloudEnabledForAccount";
IsCloudEnabledForApp :: (self: *ISteamRemoteStorage) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_IsCloudEnabledForApp";
SetCloudEnabledForApp :: (self: *ISteamRemoteStorage, bEnabled: bool) #foreign steam "SteamAPI_ISteamRemoteStorage_SetCloudEnabledForApp";
UGCDownload :: (self: *ISteamRemoteStorage, hContent: UGCHandle_t, unPriority: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_UGCDownload";
GetUGCDownloadProgress :: (self: *ISteamRemoteStorage, hContent: UGCHandle_t, pnBytesDownloaded: *int32, pnBytesExpected: *int32) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_GetUGCDownloadProgress";
GetUGCDetails :: (self: *ISteamRemoteStorage, hContent: UGCHandle_t, pnAppID: *AppId_t, ppchName: **char, pnFileSizeInBytes: *int32, pSteamIDOwner: *CSteamID) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_GetUGCDetails";
UGCRead :: (self: *ISteamRemoteStorage, hContent: UGCHandle_t, pvData: *void, cubDataToRead: int32, cOffset: uint32, eAction: EUGCReadAction) -> int32 #foreign steam "SteamAPI_ISteamRemoteStorage_UGCRead";
GetCachedUGCCount :: (self: *ISteamRemoteStorage) -> int32 #foreign steam "SteamAPI_ISteamRemoteStorage_GetCachedUGCCount";
GetCachedUGCHandle :: (self: *ISteamRemoteStorage, iCachedContent: int32) -> UGCHandle_t #foreign steam "SteamAPI_ISteamRemoteStorage_GetCachedUGCHandle";
PublishWorkshopFile :: (self: *ISteamRemoteStorage, pchFile: *char, pchPreviewFile: *char, nConsumerAppId: AppId_t, pchTitle: *char, pchDescription: *char, eVisibility: ERemoteStoragePublishedFileVisibility, pTags: *SteamParamStringArray_t, eWorkshopFileType: EWorkshopFileType) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_PublishWorkshopFile";
CreatePublishedFileUpdateRequest :: (self: *ISteamRemoteStorage, unPublishedFileId: PublishedFileId_t) -> PublishedFileUpdateHandle_t #foreign steam "SteamAPI_ISteamRemoteStorage_CreatePublishedFileUpdateRequest";
UpdatePublishedFileFile :: (self: *ISteamRemoteStorage, updateHandle: PublishedFileUpdateHandle_t, pchFile: *char) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_UpdatePublishedFileFile";
UpdatePublishedFilePreviewFile :: (self: *ISteamRemoteStorage, updateHandle: PublishedFileUpdateHandle_t, pchPreviewFile: *char) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_UpdatePublishedFilePreviewFile";
UpdatePublishedFileTitle :: (self: *ISteamRemoteStorage, updateHandle: PublishedFileUpdateHandle_t, pchTitle: *char) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_UpdatePublishedFileTitle";
UpdatePublishedFileDescription :: (self: *ISteamRemoteStorage, updateHandle: PublishedFileUpdateHandle_t, pchDescription: *char) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_UpdatePublishedFileDescription";
UpdatePublishedFileVisibility :: (self: *ISteamRemoteStorage, updateHandle: PublishedFileUpdateHandle_t, eVisibility: ERemoteStoragePublishedFileVisibility) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_UpdatePublishedFileVisibility";
UpdatePublishedFileTags :: (self: *ISteamRemoteStorage, updateHandle: PublishedFileUpdateHandle_t, pTags: *SteamParamStringArray_t) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_UpdatePublishedFileTags";
CommitPublishedFileUpdate :: (self: *ISteamRemoteStorage, updateHandle: PublishedFileUpdateHandle_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_CommitPublishedFileUpdate";
GetPublishedFileDetails :: (self: *ISteamRemoteStorage, unPublishedFileId: PublishedFileId_t, unMaxSecondsOld: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_GetPublishedFileDetails";
DeletePublishedFile :: (self: *ISteamRemoteStorage, unPublishedFileId: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_DeletePublishedFile";
EnumerateUserPublishedFiles :: (self: *ISteamRemoteStorage, unStartIndex: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_EnumerateUserPublishedFiles";
SubscribePublishedFile :: (self: *ISteamRemoteStorage, unPublishedFileId: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_SubscribePublishedFile";
EnumerateUserSubscribedFiles :: (self: *ISteamRemoteStorage, unStartIndex: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_EnumerateUserSubscribedFiles";
UnsubscribePublishedFile :: (self: *ISteamRemoteStorage, unPublishedFileId: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_UnsubscribePublishedFile";
UpdatePublishedFileSetChangeDescription :: (self: *ISteamRemoteStorage, updateHandle: PublishedFileUpdateHandle_t, pchChangeDescription: *char) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_UpdatePublishedFileSetChangeDescription";
GetPublishedItemVoteDetails :: (self: *ISteamRemoteStorage, unPublishedFileId: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_GetPublishedItemVoteDetails";
UpdateUserPublishedItemVote :: (self: *ISteamRemoteStorage, unPublishedFileId: PublishedFileId_t, bVoteUp: bool) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_UpdateUserPublishedItemVote";
GetUserPublishedItemVoteDetails :: (self: *ISteamRemoteStorage, unPublishedFileId: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_GetUserPublishedItemVoteDetails";
EnumerateUserSharedWorkshopFiles :: (self: *ISteamRemoteStorage, steamId: uint64_steamid, unStartIndex: uint32, pRequiredTags: *SteamParamStringArray_t, pExcludedTags: *SteamParamStringArray_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_EnumerateUserSharedWorkshopFiles";
PublishVideo :: (self: *ISteamRemoteStorage, eVideoProvider: EWorkshopVideoProvider, pchVideoAccount: *char, pchVideoIdentifier: *char, pchPreviewFile: *char, nConsumerAppId: AppId_t, pchTitle: *char, pchDescription: *char, eVisibility: ERemoteStoragePublishedFileVisibility, pTags: *SteamParamStringArray_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_PublishVideo";
SetUserPublishedFileAction :: (self: *ISteamRemoteStorage, unPublishedFileId: PublishedFileId_t, eAction: EWorkshopFileAction) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_SetUserPublishedFileAction";
EnumeratePublishedFilesByUserAction :: (self: *ISteamRemoteStorage, eAction: EWorkshopFileAction, unStartIndex: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_EnumeratePublishedFilesByUserAction";
EnumeratePublishedWorkshopFiles :: (self: *ISteamRemoteStorage, eEnumerationType: EWorkshopEnumerationType, unStartIndex: uint32, unCount: uint32, unDays: uint32, pTags: *SteamParamStringArray_t, pUserTags: *SteamParamStringArray_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_EnumeratePublishedWorkshopFiles";
UGCDownloadToLocation :: (self: *ISteamRemoteStorage, hContent: UGCHandle_t, pchLocation: *char, unPriority: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamRemoteStorage_UGCDownloadToLocation";
GetLocalFileChangeCount :: (self: *ISteamRemoteStorage) -> int32 #foreign steam "SteamAPI_ISteamRemoteStorage_GetLocalFileChangeCount";
GetLocalFileChange :: (self: *ISteamRemoteStorage, iFile: s32, pEChangeType: *ERemoteStorageLocalFileChange, pEFilePathType: *ERemoteStorageFilePathType) -> *char #foreign steam "SteamAPI_ISteamRemoteStorage_GetLocalFileChange";
BeginFileWriteBatch :: (self: *ISteamRemoteStorage) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_BeginFileWriteBatch";
EndFileWriteBatch :: (self: *ISteamRemoteStorage) -> bool #foreign steam "SteamAPI_ISteamRemoteStorage_EndFileWriteBatch";

// ISteamUserStats
SteamUserStats :: () -> *ISteamUserStats #foreign steam "SteamAPI_SteamUserStats_v013";
GetStatInt32 :: (self: *ISteamUserStats, pchName: *char, pData: *int32) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetStatInt32";
GetStatFloat :: (self: *ISteamUserStats, pchName: *char, pData: *float) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetStatFloat";
SetStatInt32 :: (self: *ISteamUserStats, pchName: *char, nData: int32) -> bool #foreign steam "SteamAPI_ISteamUserStats_SetStatInt32";
SetStatFloat :: (self: *ISteamUserStats, pchName: *char, fData: float) -> bool #foreign steam "SteamAPI_ISteamUserStats_SetStatFloat";
UpdateAvgRateStat :: (self: *ISteamUserStats, pchName: *char, flCountThisSession: float, dSessionLength: double) -> bool #foreign steam "SteamAPI_ISteamUserStats_UpdateAvgRateStat";
GetAchievement :: (self: *ISteamUserStats, pchName: *char, pbAchieved: *bool) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetAchievement";
SetAchievement :: (self: *ISteamUserStats, pchName: *char) -> bool #foreign steam "SteamAPI_ISteamUserStats_SetAchievement";
ClearAchievement :: (self: *ISteamUserStats, pchName: *char) -> bool #foreign steam "SteamAPI_ISteamUserStats_ClearAchievement";
GetAchievementAndUnlockTime :: (self: *ISteamUserStats, pchName: *char, pbAchieved: *bool, punUnlockTime: *uint32) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetAchievementAndUnlockTime";
StoreStats :: (self: *ISteamUserStats) -> bool #foreign steam "SteamAPI_ISteamUserStats_StoreStats";
GetAchievementIcon :: (self: *ISteamUserStats, pchName: *char) -> s32 #foreign steam "SteamAPI_ISteamUserStats_GetAchievementIcon";
GetAchievementDisplayAttribute :: (self: *ISteamUserStats, pchName: *char, pchKey: *char) -> *char #foreign steam "SteamAPI_ISteamUserStats_GetAchievementDisplayAttribute";
IndicateAchievementProgress :: (self: *ISteamUserStats, pchName: *char, nCurProgress: uint32, nMaxProgress: uint32) -> bool #foreign steam "SteamAPI_ISteamUserStats_IndicateAchievementProgress";
GetNumAchievements :: (self: *ISteamUserStats) -> uint32 #foreign steam "SteamAPI_ISteamUserStats_GetNumAchievements";
GetAchievementName :: (self: *ISteamUserStats, iAchievement: uint32) -> *char #foreign steam "SteamAPI_ISteamUserStats_GetAchievementName";
RequestUserStats :: (self: *ISteamUserStats, steamIDUser: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_RequestUserStats";
GetUserStatInt32 :: (self: *ISteamUserStats, steamIDUser: uint64_steamid, pchName: *char, pData: *int32) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetUserStatInt32";
GetUserStatFloat :: (self: *ISteamUserStats, steamIDUser: uint64_steamid, pchName: *char, pData: *float) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetUserStatFloat";
GetUserAchievement :: (self: *ISteamUserStats, steamIDUser: uint64_steamid, pchName: *char, pbAchieved: *bool) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetUserAchievement";
GetUserAchievementAndUnlockTime :: (self: *ISteamUserStats, steamIDUser: uint64_steamid, pchName: *char, pbAchieved: *bool, punUnlockTime: *uint32) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetUserAchievementAndUnlockTime";
ResetAllStats :: (self: *ISteamUserStats, bAchievementsToo: bool) -> bool #foreign steam "SteamAPI_ISteamUserStats_ResetAllStats";
FindOrCreateLeaderboard :: (self: *ISteamUserStats, pchLeaderboardName: *char, eLeaderboardSortMethod: ELeaderboardSortMethod, eLeaderboardDisplayType: ELeaderboardDisplayType) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_FindOrCreateLeaderboard";
FindLeaderboard :: (self: *ISteamUserStats, pchLeaderboardName: *char) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_FindLeaderboard";
GetLeaderboardName :: (self: *ISteamUserStats, hSteamLeaderboard: SteamLeaderboard_t) -> *char #foreign steam "SteamAPI_ISteamUserStats_GetLeaderboardName";
GetLeaderboardEntryCount :: (self: *ISteamUserStats, hSteamLeaderboard: SteamLeaderboard_t) -> s32 #foreign steam "SteamAPI_ISteamUserStats_GetLeaderboardEntryCount";
GetLeaderboardSortMethod :: (self: *ISteamUserStats, hSteamLeaderboard: SteamLeaderboard_t) -> ELeaderboardSortMethod #foreign steam "SteamAPI_ISteamUserStats_GetLeaderboardSortMethod";
GetLeaderboardDisplayType :: (self: *ISteamUserStats, hSteamLeaderboard: SteamLeaderboard_t) -> ELeaderboardDisplayType #foreign steam "SteamAPI_ISteamUserStats_GetLeaderboardDisplayType";
DownloadLeaderboardEntries :: (self: *ISteamUserStats, hSteamLeaderboard: SteamLeaderboard_t, eLeaderboardDataRequest: ELeaderboardDataRequest, nRangeStart: s32, nRangeEnd: s32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_DownloadLeaderboardEntries";
DownloadLeaderboardEntriesForUsers :: (self: *ISteamUserStats, hSteamLeaderboard: SteamLeaderboard_t, prgUsers: *CSteamID, cUsers: s32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_DownloadLeaderboardEntriesForUsers";
GetDownloadedLeaderboardEntry :: (self: *ISteamUserStats, hSteamLeaderboardEntries: SteamLeaderboardEntries_t, index: s32, pLeaderboardEntry: *LeaderboardEntry_t, pDetails: *int32, cDetailsMax: s32) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetDownloadedLeaderboardEntry";
UploadLeaderboardScore :: (self: *ISteamUserStats, hSteamLeaderboard: SteamLeaderboard_t, eLeaderboardUploadScoreMethod: ELeaderboardUploadScoreMethod, nScore: int32, pScoreDetails: *int32, cScoreDetailsCount: s32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_UploadLeaderboardScore";
AttachLeaderboardUGC :: (self: *ISteamUserStats, hSteamLeaderboard: SteamLeaderboard_t, hUGC: UGCHandle_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_AttachLeaderboardUGC";
GetNumberOfCurrentPlayers :: (self: *ISteamUserStats) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_GetNumberOfCurrentPlayers";
RequestGlobalAchievementPercentages :: (self: *ISteamUserStats) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_RequestGlobalAchievementPercentages";
GetMostAchievedAchievementInfo :: (self: *ISteamUserStats, pchName: *char, unNameBufLen: uint32, pflPercent: *float, pbAchieved: *bool) -> s32 #foreign steam "SteamAPI_ISteamUserStats_GetMostAchievedAchievementInfo";
GetNextMostAchievedAchievementInfo :: (self: *ISteamUserStats, iIteratorPrevious: s32, pchName: *char, unNameBufLen: uint32, pflPercent: *float, pbAchieved: *bool) -> s32 #foreign steam "SteamAPI_ISteamUserStats_GetNextMostAchievedAchievementInfo";
GetAchievementAchievedPercent :: (self: *ISteamUserStats, pchName: *char, pflPercent: *float) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetAchievementAchievedPercent";
RequestGlobalStats :: (self: *ISteamUserStats, nHistoryDays: s32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUserStats_RequestGlobalStats";
GetGlobalStatInt64 :: (self: *ISteamUserStats, pchStatName: *char, pData: *int64) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetGlobalStatInt64";
GetGlobalStatDouble :: (self: *ISteamUserStats, pchStatName: *char, pData: *double) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetGlobalStatDouble";
GetGlobalStatHistoryInt64 :: (self: *ISteamUserStats, pchStatName: *char, pData: *int64, cubData: uint32) -> int32 #foreign steam "SteamAPI_ISteamUserStats_GetGlobalStatHistoryInt64";
GetGlobalStatHistoryDouble :: (self: *ISteamUserStats, pchStatName: *char, pData: *double, cubData: uint32) -> int32 #foreign steam "SteamAPI_ISteamUserStats_GetGlobalStatHistoryDouble";
GetAchievementProgressLimitsInt32 :: (self: *ISteamUserStats, pchName: *char, pnMinProgress: *int32, pnMaxProgress: *int32) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetAchievementProgressLimitsInt32";
GetAchievementProgressLimitsFloat :: (self: *ISteamUserStats, pchName: *char, pfMinProgress: *float, pfMaxProgress: *float) -> bool #foreign steam "SteamAPI_ISteamUserStats_GetAchievementProgressLimitsFloat";

// ISteamApps
SteamApps :: () -> *ISteamApps #foreign steam "SteamAPI_SteamApps_v009";
BIsSubscribed :: (self: *ISteamApps) -> bool #foreign steam "SteamAPI_ISteamApps_BIsSubscribed";
BIsLowViolence :: (self: *ISteamApps) -> bool #foreign steam "SteamAPI_ISteamApps_BIsLowViolence";
BIsCybercafe :: (self: *ISteamApps) -> bool #foreign steam "SteamAPI_ISteamApps_BIsCybercafe";
BIsVACBanned :: (self: *ISteamApps) -> bool #foreign steam "SteamAPI_ISteamApps_BIsVACBanned";
GetCurrentGameLanguage :: (self: *ISteamApps) -> *char #foreign steam "SteamAPI_ISteamApps_GetCurrentGameLanguage";
GetAvailableGameLanguages :: (self: *ISteamApps) -> *char #foreign steam "SteamAPI_ISteamApps_GetAvailableGameLanguages";
BIsSubscribedApp :: (self: *ISteamApps, appID: AppId_t) -> bool #foreign steam "SteamAPI_ISteamApps_BIsSubscribedApp";
BIsDlcInstalled :: (self: *ISteamApps, appID: AppId_t) -> bool #foreign steam "SteamAPI_ISteamApps_BIsDlcInstalled";
GetEarliestPurchaseUnixTime :: (self: *ISteamApps, nAppID: AppId_t) -> uint32 #foreign steam "SteamAPI_ISteamApps_GetEarliestPurchaseUnixTime";
BIsSubscribedFromFreeWeekend :: (self: *ISteamApps) -> bool #foreign steam "SteamAPI_ISteamApps_BIsSubscribedFromFreeWeekend";
GetDLCCount :: (self: *ISteamApps) -> s32 #foreign steam "SteamAPI_ISteamApps_GetDLCCount";
BGetDLCDataByIndex :: (self: *ISteamApps, iDLC: s32, pAppID: *AppId_t, pbAvailable: *bool, pchName: *char, cchNameBufferSize: s32) -> bool #foreign steam "SteamAPI_ISteamApps_BGetDLCDataByIndex";
InstallDLC :: (self: *ISteamApps, nAppID: AppId_t) #foreign steam "SteamAPI_ISteamApps_InstallDLC";
UninstallDLC :: (self: *ISteamApps, nAppID: AppId_t) #foreign steam "SteamAPI_ISteamApps_UninstallDLC";
RequestAppProofOfPurchaseKey :: (self: *ISteamApps, nAppID: AppId_t) #foreign steam "SteamAPI_ISteamApps_RequestAppProofOfPurchaseKey";
GetCurrentBetaName :: (self: *ISteamApps, pchName: *char, cchNameBufferSize: s32) -> bool #foreign steam "SteamAPI_ISteamApps_GetCurrentBetaName";
MarkContentCorrupt :: (self: *ISteamApps, bMissingFilesOnly: bool) -> bool #foreign steam "SteamAPI_ISteamApps_MarkContentCorrupt";
GetInstalledDepots :: (self: *ISteamApps, appID: AppId_t, pvecDepots: *DepotId_t, cMaxDepots: uint32) -> uint32 #foreign steam "SteamAPI_ISteamApps_GetInstalledDepots";
GetAppInstallDir :: (self: *ISteamApps, appID: AppId_t, pchFolder: *char, cchFolderBufferSize: uint32) -> uint32 #foreign steam "SteamAPI_ISteamApps_GetAppInstallDir";
BIsAppInstalled :: (self: *ISteamApps, appID: AppId_t) -> bool #foreign steam "SteamAPI_ISteamApps_BIsAppInstalled";
GetAppOwner :: (self: *ISteamApps) -> uint64_steamid #foreign steam "SteamAPI_ISteamApps_GetAppOwner";
GetLaunchQueryParam :: (self: *ISteamApps, pchKey: *char) -> *char #foreign steam "SteamAPI_ISteamApps_GetLaunchQueryParam";
GetDlcDownloadProgress :: (self: *ISteamApps, nAppID: AppId_t, punBytesDownloaded: *uint64, punBytesTotal: *uint64) -> bool #foreign steam "SteamAPI_ISteamApps_GetDlcDownloadProgress";
GetAppBuildId :: (self: *ISteamApps) -> s32 #foreign steam "SteamAPI_ISteamApps_GetAppBuildId";
RequestAllProofOfPurchaseKeys :: (self: *ISteamApps) #foreign steam "SteamAPI_ISteamApps_RequestAllProofOfPurchaseKeys";
GetFileDetails :: (self: *ISteamApps, pszFileName: *char) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamApps_GetFileDetails";
GetLaunchCommandLine :: (self: *ISteamApps, pszCommandLine: *char, cubCommandLine: s32) -> s32 #foreign steam "SteamAPI_ISteamApps_GetLaunchCommandLine";
BIsSubscribedFromFamilySharing :: (self: *ISteamApps) -> bool #foreign steam "SteamAPI_ISteamApps_BIsSubscribedFromFamilySharing";
BIsTimedTrial :: (self: *ISteamApps, punSecondsAllowed: *uint32, punSecondsPlayed: *uint32) -> bool #foreign steam "SteamAPI_ISteamApps_BIsTimedTrial";
SetDlcContext :: (self: *ISteamApps, nAppID: AppId_t) -> bool #foreign steam "SteamAPI_ISteamApps_SetDlcContext";
GetNumBetas :: (self: *ISteamApps, pnAvailable: *s32, pnPrivate: *s32) -> s32 #foreign steam "SteamAPI_ISteamApps_GetNumBetas";
GetBetaInfo :: (self: *ISteamApps, iBetaIndex: s32, punFlags: *uint32, punBuildID: *uint32, pchBetaName: *char, cchBetaName: s32, pchDescription: *char, cchDescription: s32, punLastUpdated: *uint32) -> bool #foreign steam "SteamAPI_ISteamApps_GetBetaInfo";
SetActiveBeta :: (self: *ISteamApps, pchBetaName: *char) -> bool #foreign steam "SteamAPI_ISteamApps_SetActiveBeta";
SetGamePerformanceSetting :: (self: *ISteamApps, setting: EGamePerformanceSetting) #foreign steam "SteamAPI_ISteamApps_SetGamePerformanceSetting";
SetGameRenderResolution :: (self: *ISteamApps, unWidth: uint32, unHeight: uint32) #foreign steam "SteamAPI_ISteamApps_SetGameRenderResolution";

// ISteamNetworking
SteamNetworking :: () -> *ISteamNetworking #foreign steam "SteamAPI_SteamNetworking_v006";
SteamGameServerNetworking :: () -> *ISteamNetworking #foreign steam "SteamAPI_SteamGameServerNetworking_v006";
SendP2PPacket :: (self: *ISteamNetworking, steamIDRemote: uint64_steamid, pubData: *void, cubData: uint32, eP2PSendType: EP2PSend, nChannel: s32) -> bool #foreign steam "SteamAPI_ISteamNetworking_SendP2PPacket";
IsP2PPacketAvailable :: (self: *ISteamNetworking, pcubMsgSize: *uint32, nChannel: s32) -> bool #foreign steam "SteamAPI_ISteamNetworking_IsP2PPacketAvailable";
ReadP2PPacket :: (self: *ISteamNetworking, pubDest: *void, cubDest: uint32, pcubMsgSize: *uint32, psteamIDRemote: *CSteamID, nChannel: s32) -> bool #foreign steam "SteamAPI_ISteamNetworking_ReadP2PPacket";
AcceptP2PSessionWithUser :: (self: *ISteamNetworking, steamIDRemote: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamNetworking_AcceptP2PSessionWithUser";
CloseP2PSessionWithUser :: (self: *ISteamNetworking, steamIDRemote: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamNetworking_CloseP2PSessionWithUser";
CloseP2PChannelWithUser :: (self: *ISteamNetworking, steamIDRemote: uint64_steamid, nChannel: s32) -> bool #foreign steam "SteamAPI_ISteamNetworking_CloseP2PChannelWithUser";
GetP2PSessionState :: (self: *ISteamNetworking, steamIDRemote: uint64_steamid, pConnectionState: *P2PSessionState_t) -> bool #foreign steam "SteamAPI_ISteamNetworking_GetP2PSessionState";
AllowP2PPacketRelay :: (self: *ISteamNetworking, bAllow: bool) -> bool #foreign steam "SteamAPI_ISteamNetworking_AllowP2PPacketRelay";
CreateListenSocket :: (self: *ISteamNetworking, nVirtualP2PPort: s32, nIP: SteamIPAddress_t, nPort: uint16, bAllowUseOfPacketRelay: bool) -> SNetListenSocket_t #foreign steam "SteamAPI_ISteamNetworking_CreateListenSocket";
CreateP2PConnectionSocket :: (self: *ISteamNetworking, steamIDTarget: uint64_steamid, nVirtualPort: s32, nTimeoutSec: s32, bAllowUseOfPacketRelay: bool) -> SNetSocket_t #foreign steam "SteamAPI_ISteamNetworking_CreateP2PConnectionSocket";
CreateConnectionSocket :: (self: *ISteamNetworking, nIP: SteamIPAddress_t, nPort: uint16, nTimeoutSec: s32) -> SNetSocket_t #foreign steam "SteamAPI_ISteamNetworking_CreateConnectionSocket";
DestroySocket :: (self: *ISteamNetworking, hSocket: SNetSocket_t, bNotifyRemoteEnd: bool) -> bool #foreign steam "SteamAPI_ISteamNetworking_DestroySocket";
DestroyListenSocket :: (self: *ISteamNetworking, hSocket: SNetListenSocket_t, bNotifyRemoteEnd: bool) -> bool #foreign steam "SteamAPI_ISteamNetworking_DestroyListenSocket";
SendDataOnSocket :: (self: *ISteamNetworking, hSocket: SNetSocket_t, pubData: *void, cubData: uint32, bReliable: bool) -> bool #foreign steam "SteamAPI_ISteamNetworking_SendDataOnSocket";
IsDataAvailableOnSocket :: (self: *ISteamNetworking, hSocket: SNetSocket_t, pcubMsgSize: *uint32) -> bool #foreign steam "SteamAPI_ISteamNetworking_IsDataAvailableOnSocket";
RetrieveDataFromSocket :: (self: *ISteamNetworking, hSocket: SNetSocket_t, pubDest: *void, cubDest: uint32, pcubMsgSize: *uint32) -> bool #foreign steam "SteamAPI_ISteamNetworking_RetrieveDataFromSocket";
IsDataAvailable :: (self: *ISteamNetworking, hListenSocket: SNetListenSocket_t, pcubMsgSize: *uint32, phSocket: *SNetSocket_t) -> bool #foreign steam "SteamAPI_ISteamNetworking_IsDataAvailable";
RetrieveData :: (self: *ISteamNetworking, hListenSocket: SNetListenSocket_t, pubDest: *void, cubDest: uint32, pcubMsgSize: *uint32, phSocket: *SNetSocket_t) -> bool #foreign steam "SteamAPI_ISteamNetworking_RetrieveData";
GetSocketInfo :: (self: *ISteamNetworking, hSocket: SNetSocket_t, pSteamIDRemote: *CSteamID, peSocketStatus: *s32, punIPRemote: *SteamIPAddress_t, punPortRemote: *uint16) -> bool #foreign steam "SteamAPI_ISteamNetworking_GetSocketInfo";
GetListenSocketInfo :: (self: *ISteamNetworking, hListenSocket: SNetListenSocket_t, pnIP: *SteamIPAddress_t, pnPort: *uint16) -> bool #foreign steam "SteamAPI_ISteamNetworking_GetListenSocketInfo";
GetSocketConnectionType :: (self: *ISteamNetworking, hSocket: SNetSocket_t) -> ESNetSocketConnectionType #foreign steam "SteamAPI_ISteamNetworking_GetSocketConnectionType";
GetMaxPacketSize :: (self: *ISteamNetworking, hSocket: SNetSocket_t) -> s32 #foreign steam "SteamAPI_ISteamNetworking_GetMaxPacketSize";

// ISteamScreenshots
SteamScreenshots :: () -> *ISteamScreenshots #foreign steam "SteamAPI_SteamScreenshots_v003";
WriteScreenshot :: (self: *ISteamScreenshots, pubRGB: *void, cubRGB: uint32, nWidth: s32, nHeight: s32) -> ScreenshotHandle #foreign steam "SteamAPI_ISteamScreenshots_WriteScreenshot";
AddScreenshotToLibrary :: (self: *ISteamScreenshots, pchFilename: *char, pchThumbnailFilename: *char, nWidth: s32, nHeight: s32) -> ScreenshotHandle #foreign steam "SteamAPI_ISteamScreenshots_AddScreenshotToLibrary";
TriggerScreenshot :: (self: *ISteamScreenshots) #foreign steam "SteamAPI_ISteamScreenshots_TriggerScreenshot";
HookScreenshots :: (self: *ISteamScreenshots, bHook: bool) #foreign steam "SteamAPI_ISteamScreenshots_HookScreenshots";
SetLocation :: (self: *ISteamScreenshots, hScreenshot: ScreenshotHandle, pchLocation: *char) -> bool #foreign steam "SteamAPI_ISteamScreenshots_SetLocation";
TagUser :: (self: *ISteamScreenshots, hScreenshot: ScreenshotHandle, steamID: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamScreenshots_TagUser";
TagPublishedFile :: (self: *ISteamScreenshots, hScreenshot: ScreenshotHandle, unPublishedFileID: PublishedFileId_t) -> bool #foreign steam "SteamAPI_ISteamScreenshots_TagPublishedFile";
IsScreenshotsHooked :: (self: *ISteamScreenshots) -> bool #foreign steam "SteamAPI_ISteamScreenshots_IsScreenshotsHooked";
AddVRScreenshotToLibrary :: (self: *ISteamScreenshots, eType: EVRScreenshotType, pchFilename: *char, pchVRFilename: *char) -> ScreenshotHandle #foreign steam "SteamAPI_ISteamScreenshots_AddVRScreenshotToLibrary";

// ISteamMusic
SteamMusic :: () -> *ISteamMusic #foreign steam "SteamAPI_SteamMusic_v001";
BIsEnabled :: (self: *ISteamMusic) -> bool #foreign steam "SteamAPI_ISteamMusic_BIsEnabled";
BIsPlaying :: (self: *ISteamMusic) -> bool #foreign steam "SteamAPI_ISteamMusic_BIsPlaying";
GetPlaybackStatus :: (self: *ISteamMusic) -> AudioPlayback_Status #foreign steam "SteamAPI_ISteamMusic_GetPlaybackStatus";
Play :: (self: *ISteamMusic) #foreign steam "SteamAPI_ISteamMusic_Play";
Pause :: (self: *ISteamMusic) #foreign steam "SteamAPI_ISteamMusic_Pause";
PlayPrevious :: (self: *ISteamMusic) #foreign steam "SteamAPI_ISteamMusic_PlayPrevious";
PlayNext :: (self: *ISteamMusic) #foreign steam "SteamAPI_ISteamMusic_PlayNext";
SetVolume :: (self: *ISteamMusic, flVolume: float) #foreign steam "SteamAPI_ISteamMusic_SetVolume";
GetVolume :: (self: *ISteamMusic) -> float #foreign steam "SteamAPI_ISteamMusic_GetVolume";

// ISteamHTTP
SteamHTTP :: () -> *ISteamHTTP #foreign steam "SteamAPI_SteamHTTP_v003";
SteamGameServerHTTP :: () -> *ISteamHTTP #foreign steam "SteamAPI_SteamGameServerHTTP_v003";
CreateHTTPRequest :: (self: *ISteamHTTP, eHTTPRequestMethod: EHTTPMethod, pchAbsoluteURL: *char) -> HTTPRequestHandle #foreign steam "SteamAPI_ISteamHTTP_CreateHTTPRequest";
SetHTTPRequestContextValue :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, ulContextValue: uint64) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetHTTPRequestContextValue";
SetHTTPRequestNetworkActivityTimeout :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, unTimeoutSeconds: uint32) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetHTTPRequestNetworkActivityTimeout";
SetHTTPRequestHeaderValue :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pchHeaderName: *char, pchHeaderValue: *char) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetHTTPRequestHeaderValue";
SetHTTPRequestGetOrPostParameter :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pchParamName: *char, pchParamValue: *char) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetHTTPRequestGetOrPostParameter";
SendHTTPRequest :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pCallHandle: *SteamAPICall_t) -> bool #foreign steam "SteamAPI_ISteamHTTP_SendHTTPRequest";
SendHTTPRequestAndStreamResponse :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pCallHandle: *SteamAPICall_t) -> bool #foreign steam "SteamAPI_ISteamHTTP_SendHTTPRequestAndStreamResponse";
DeferHTTPRequest :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle) -> bool #foreign steam "SteamAPI_ISteamHTTP_DeferHTTPRequest";
PrioritizeHTTPRequest :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle) -> bool #foreign steam "SteamAPI_ISteamHTTP_PrioritizeHTTPRequest";
GetHTTPResponseHeaderSize :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pchHeaderName: *char, unResponseHeaderSize: *uint32) -> bool #foreign steam "SteamAPI_ISteamHTTP_GetHTTPResponseHeaderSize";
GetHTTPResponseHeaderValue :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pchHeaderName: *char, pHeaderValueBuffer: *uint8, unBufferSize: uint32) -> bool #foreign steam "SteamAPI_ISteamHTTP_GetHTTPResponseHeaderValue";
GetHTTPResponseBodySize :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, unBodySize: *uint32) -> bool #foreign steam "SteamAPI_ISteamHTTP_GetHTTPResponseBodySize";
GetHTTPResponseBodyData :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pBodyDataBuffer: *uint8, unBufferSize: uint32) -> bool #foreign steam "SteamAPI_ISteamHTTP_GetHTTPResponseBodyData";
GetHTTPStreamingResponseBodyData :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, cOffset: uint32, pBodyDataBuffer: *uint8, unBufferSize: uint32) -> bool #foreign steam "SteamAPI_ISteamHTTP_GetHTTPStreamingResponseBodyData";
ReleaseHTTPRequest :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle) -> bool #foreign steam "SteamAPI_ISteamHTTP_ReleaseHTTPRequest";
GetHTTPDownloadProgressPct :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pflPercentOut: *float) -> bool #foreign steam "SteamAPI_ISteamHTTP_GetHTTPDownloadProgressPct";
SetHTTPRequestRawPostBody :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pchContentType: *char, pubBody: *uint8, unBodyLen: uint32) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetHTTPRequestRawPostBody";
CreateCookieContainer :: (self: *ISteamHTTP, bAllowResponsesToModify: bool) -> HTTPCookieContainerHandle #foreign steam "SteamAPI_ISteamHTTP_CreateCookieContainer";
ReleaseCookieContainer :: (self: *ISteamHTTP, hCookieContainer: HTTPCookieContainerHandle) -> bool #foreign steam "SteamAPI_ISteamHTTP_ReleaseCookieContainer";
SetCookie :: (self: *ISteamHTTP, hCookieContainer: HTTPCookieContainerHandle, pchHost: *char, pchUrl: *char, pchCookie: *char) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetCookie";
SetHTTPRequestCookieContainer :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, hCookieContainer: HTTPCookieContainerHandle) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetHTTPRequestCookieContainer";
SetHTTPRequestUserAgentInfo :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pchUserAgentInfo: *char) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetHTTPRequestUserAgentInfo";
SetHTTPRequestRequiresVerifiedCertificate :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, bRequireVerifiedCertificate: bool) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetHTTPRequestRequiresVerifiedCertificate";
SetHTTPRequestAbsoluteTimeoutMS :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, unMilliseconds: uint32) -> bool #foreign steam "SteamAPI_ISteamHTTP_SetHTTPRequestAbsoluteTimeoutMS";
GetHTTPRequestWasTimedOut :: (self: *ISteamHTTP, hRequest: HTTPRequestHandle, pbWasTimedOut: *bool) -> bool #foreign steam "SteamAPI_ISteamHTTP_GetHTTPRequestWasTimedOut";

// ISteamInput
SteamInput :: () -> *ISteamInput #foreign steam "SteamAPI_SteamInput_v007";
Init :: (self: *ISteamInput, bExplicitlyCallRunFrame: bool) -> bool #foreign steam "SteamAPI_ISteamInput_Init";
Shutdown :: (self: *ISteamInput) -> bool #foreign steam "SteamAPI_ISteamInput_Shutdown";
SetInputActionManifestFilePath :: (self: *ISteamInput, pchInputActionManifestAbsolutePath: *char) -> bool #foreign steam "SteamAPI_ISteamInput_SetInputActionManifestFilePath";
RunFrame :: (self: *ISteamInput, bReservedValue: bool) #foreign steam "SteamAPI_ISteamInput_RunFrame";
BWaitForData :: (self: *ISteamInput, bWaitForever: bool, unTimeout: uint32) -> bool #foreign steam "SteamAPI_ISteamInput_BWaitForData";
BNewDataAvailable :: (self: *ISteamInput) -> bool #foreign steam "SteamAPI_ISteamInput_BNewDataAvailable";
GetConnectedControllers :: (self: *ISteamInput, handlesOut: *InputHandle_t) -> s32 #foreign steam "SteamAPI_ISteamInput_GetConnectedControllers";
EnableDeviceCallbacks :: (self: *ISteamInput) #foreign steam "SteamAPI_ISteamInput_EnableDeviceCallbacks";
EnableActionEventCallbacks :: (self: *ISteamInput, pCallback: SteamInputActionEventCallbackPointer) #foreign steam "SteamAPI_ISteamInput_EnableActionEventCallbacks";
GetActionSetHandle :: (self: *ISteamInput, pszActionSetName: *char) -> InputActionSetHandle_t #foreign steam "SteamAPI_ISteamInput_GetActionSetHandle";
ActivateActionSet :: (self: *ISteamInput, inputHandle: InputHandle_t, actionSetHandle: InputActionSetHandle_t) #foreign steam "SteamAPI_ISteamInput_ActivateActionSet";
GetCurrentActionSet :: (self: *ISteamInput, inputHandle: InputHandle_t) -> InputActionSetHandle_t #foreign steam "SteamAPI_ISteamInput_GetCurrentActionSet";
ActivateActionSetLayer :: (self: *ISteamInput, inputHandle: InputHandle_t, actionSetLayerHandle: InputActionSetHandle_t) #foreign steam "SteamAPI_ISteamInput_ActivateActionSetLayer";
DeactivateActionSetLayer :: (self: *ISteamInput, inputHandle: InputHandle_t, actionSetLayerHandle: InputActionSetHandle_t) #foreign steam "SteamAPI_ISteamInput_DeactivateActionSetLayer";
DeactivateAllActionSetLayers :: (self: *ISteamInput, inputHandle: InputHandle_t) #foreign steam "SteamAPI_ISteamInput_DeactivateAllActionSetLayers";
GetActiveActionSetLayers :: (self: *ISteamInput, inputHandle: InputHandle_t, handlesOut: *InputActionSetHandle_t) -> s32 #foreign steam "SteamAPI_ISteamInput_GetActiveActionSetLayers";
GetDigitalActionHandle :: (self: *ISteamInput, pszActionName: *char) -> InputDigitalActionHandle_t #foreign steam "SteamAPI_ISteamInput_GetDigitalActionHandle";
GetDigitalActionData :: (self: *ISteamInput, inputHandle: InputHandle_t, digitalActionHandle: InputDigitalActionHandle_t) -> InputDigitalActionData_t #foreign steam "SteamAPI_ISteamInput_GetDigitalActionData";
GetDigitalActionOrigins :: (self: *ISteamInput, inputHandle: InputHandle_t, actionSetHandle: InputActionSetHandle_t, digitalActionHandle: InputDigitalActionHandle_t, originsOut: *EInputActionOrigin) -> s32 #foreign steam "SteamAPI_ISteamInput_GetDigitalActionOrigins";
GetStringForDigitalActionName :: (self: *ISteamInput, eActionHandle: InputDigitalActionHandle_t) -> *char #foreign steam "SteamAPI_ISteamInput_GetStringForDigitalActionName";
GetAnalogActionHandle :: (self: *ISteamInput, pszActionName: *char) -> InputAnalogActionHandle_t #foreign steam "SteamAPI_ISteamInput_GetAnalogActionHandle";
GetAnalogActionData :: (self: *ISteamInput, inputHandle: InputHandle_t, analogActionHandle: InputAnalogActionHandle_t) -> InputAnalogActionData_t #foreign steam "SteamAPI_ISteamInput_GetAnalogActionData";
GetAnalogActionOrigins :: (self: *ISteamInput, inputHandle: InputHandle_t, actionSetHandle: InputActionSetHandle_t, analogActionHandle: InputAnalogActionHandle_t, originsOut: *EInputActionOrigin) -> s32 #foreign steam "SteamAPI_ISteamInput_GetAnalogActionOrigins";
GetGlyphPNGForActionOrigin :: (self: *ISteamInput, eOrigin: EInputActionOrigin, eSize: ESteamInputGlyphSize, unFlags: uint32) -> *char #foreign steam "SteamAPI_ISteamInput_GetGlyphPNGForActionOrigin";
GetGlyphSVGForActionOrigin :: (self: *ISteamInput, eOrigin: EInputActionOrigin, unFlags: uint32) -> *char #foreign steam "SteamAPI_ISteamInput_GetGlyphSVGForActionOrigin";
GetGlyphForActionOrigin_Legacy :: (self: *ISteamInput, eOrigin: EInputActionOrigin) -> *char #foreign steam "SteamAPI_ISteamInput_GetGlyphForActionOrigin_Legacy";
GetStringForActionOrigin :: (self: *ISteamInput, eOrigin: EInputActionOrigin) -> *char #foreign steam "SteamAPI_ISteamInput_GetStringForActionOrigin";
GetStringForAnalogActionName :: (self: *ISteamInput, eActionHandle: InputAnalogActionHandle_t) -> *char #foreign steam "SteamAPI_ISteamInput_GetStringForAnalogActionName";
StopAnalogActionMomentum :: (self: *ISteamInput, inputHandle: InputHandle_t, eAction: InputAnalogActionHandle_t) #foreign steam "SteamAPI_ISteamInput_StopAnalogActionMomentum";
GetMotionData :: (self: *ISteamInput, inputHandle: InputHandle_t) -> InputMotionData_t #foreign steam "SteamAPI_ISteamInput_GetMotionData";
TriggerVibration :: (self: *ISteamInput, inputHandle: InputHandle_t, usLeftSpeed: u16, usRightSpeed: u16) #foreign steam "SteamAPI_ISteamInput_TriggerVibration";
TriggerVibrationExtended :: (self: *ISteamInput, inputHandle: InputHandle_t, usLeftSpeed: u16, usRightSpeed: u16, usLeftTriggerSpeed: u16, usRightTriggerSpeed: u16) #foreign steam "SteamAPI_ISteamInput_TriggerVibrationExtended";
TriggerSimpleHapticEvent :: (self: *ISteamInput, inputHandle: InputHandle_t, eHapticLocation: EControllerHapticLocation, nIntensity: uint8, nGainDB: char, nOtherIntensity: uint8, nOtherGainDB: char) #foreign steam "SteamAPI_ISteamInput_TriggerSimpleHapticEvent";
SetLEDColor :: (self: *ISteamInput, inputHandle: InputHandle_t, nColorR: uint8, nColorG: uint8, nColorB: uint8, nFlags: u32) #foreign steam "SteamAPI_ISteamInput_SetLEDColor";
Legacy_TriggerHapticPulse :: (self: *ISteamInput, inputHandle: InputHandle_t, eTargetPad: ESteamControllerPad, usDurationMicroSec: u16) #foreign steam "SteamAPI_ISteamInput_Legacy_TriggerHapticPulse";
Legacy_TriggerRepeatedHapticPulse :: (self: *ISteamInput, inputHandle: InputHandle_t, eTargetPad: ESteamControllerPad, usDurationMicroSec: u16, usOffMicroSec: u16, unRepeat: u16, nFlags: u32) #foreign steam "SteamAPI_ISteamInput_Legacy_TriggerRepeatedHapticPulse";
ShowBindingPanel :: (self: *ISteamInput, inputHandle: InputHandle_t) -> bool #foreign steam "SteamAPI_ISteamInput_ShowBindingPanel";
GetInputTypeForHandle :: (self: *ISteamInput, inputHandle: InputHandle_t) -> ESteamInputType #foreign steam "SteamAPI_ISteamInput_GetInputTypeForHandle";
GetControllerForGamepadIndex :: (self: *ISteamInput, nIndex: s32) -> InputHandle_t #foreign steam "SteamAPI_ISteamInput_GetControllerForGamepadIndex";
GetGamepadIndexForController :: (self: *ISteamInput, ulinputHandle: InputHandle_t) -> s32 #foreign steam "SteamAPI_ISteamInput_GetGamepadIndexForController";
GetStringForXboxOrigin :: (self: *ISteamInput, eOrigin: EXboxOrigin) -> *char #foreign steam "SteamAPI_ISteamInput_GetStringForXboxOrigin";
GetGlyphForXboxOrigin :: (self: *ISteamInput, eOrigin: EXboxOrigin) -> *char #foreign steam "SteamAPI_ISteamInput_GetGlyphForXboxOrigin";
GetActionOriginFromXboxOrigin :: (self: *ISteamInput, inputHandle: InputHandle_t, eOrigin: EXboxOrigin) -> EInputActionOrigin #foreign steam "SteamAPI_ISteamInput_GetActionOriginFromXboxOrigin";
TranslateActionOrigin :: (self: *ISteamInput, eDestinationInputType: ESteamInputType, eSourceOrigin: EInputActionOrigin) -> EInputActionOrigin #foreign steam "SteamAPI_ISteamInput_TranslateActionOrigin";
GetDeviceBindingRevision :: (self: *ISteamInput, inputHandle: InputHandle_t, pMajor: *s32, pMinor: *s32) -> bool #foreign steam "SteamAPI_ISteamInput_GetDeviceBindingRevision";
GetRemotePlaySessionID :: (self: *ISteamInput, inputHandle: InputHandle_t) -> uint32 #foreign steam "SteamAPI_ISteamInput_GetRemotePlaySessionID";
GetSessionInputConfigurationSettings :: (self: *ISteamInput) -> uint16 #foreign steam "SteamAPI_ISteamInput_GetSessionInputConfigurationSettings";
SetDualSenseTriggerEffect :: (self: *ISteamInput, inputHandle: InputHandle_t, pParam: *ScePadTriggerEffectParam) #foreign steam "SteamAPI_ISteamInput_SetDualSenseTriggerEffect";

// ISteamController
SteamController :: () -> *ISteamController #foreign steam "SteamAPI_SteamController_v008";
Init :: (self: *ISteamController) -> bool #foreign steam "SteamAPI_ISteamController_Init";
Shutdown :: (self: *ISteamController) -> bool #foreign steam "SteamAPI_ISteamController_Shutdown";
RunFrame :: (self: *ISteamController) #foreign steam "SteamAPI_ISteamController_RunFrame";
GetConnectedControllers :: (self: *ISteamController, handlesOut: *ControllerHandle_t) -> s32 #foreign steam "SteamAPI_ISteamController_GetConnectedControllers";
GetActionSetHandle :: (self: *ISteamController, pszActionSetName: *char) -> ControllerActionSetHandle_t #foreign steam "SteamAPI_ISteamController_GetActionSetHandle";
ActivateActionSet :: (self: *ISteamController, controllerHandle: ControllerHandle_t, actionSetHandle: ControllerActionSetHandle_t) #foreign steam "SteamAPI_ISteamController_ActivateActionSet";
GetCurrentActionSet :: (self: *ISteamController, controllerHandle: ControllerHandle_t) -> ControllerActionSetHandle_t #foreign steam "SteamAPI_ISteamController_GetCurrentActionSet";
ActivateActionSetLayer :: (self: *ISteamController, controllerHandle: ControllerHandle_t, actionSetLayerHandle: ControllerActionSetHandle_t) #foreign steam "SteamAPI_ISteamController_ActivateActionSetLayer";
DeactivateActionSetLayer :: (self: *ISteamController, controllerHandle: ControllerHandle_t, actionSetLayerHandle: ControllerActionSetHandle_t) #foreign steam "SteamAPI_ISteamController_DeactivateActionSetLayer";
DeactivateAllActionSetLayers :: (self: *ISteamController, controllerHandle: ControllerHandle_t) #foreign steam "SteamAPI_ISteamController_DeactivateAllActionSetLayers";
GetActiveActionSetLayers :: (self: *ISteamController, controllerHandle: ControllerHandle_t, handlesOut: *ControllerActionSetHandle_t) -> s32 #foreign steam "SteamAPI_ISteamController_GetActiveActionSetLayers";
GetDigitalActionHandle :: (self: *ISteamController, pszActionName: *char) -> ControllerDigitalActionHandle_t #foreign steam "SteamAPI_ISteamController_GetDigitalActionHandle";
GetDigitalActionData :: (self: *ISteamController, controllerHandle: ControllerHandle_t, digitalActionHandle: ControllerDigitalActionHandle_t) -> InputDigitalActionData_t #foreign steam "SteamAPI_ISteamController_GetDigitalActionData";
GetDigitalActionOrigins :: (self: *ISteamController, controllerHandle: ControllerHandle_t, actionSetHandle: ControllerActionSetHandle_t, digitalActionHandle: ControllerDigitalActionHandle_t, originsOut: *EControllerActionOrigin) -> s32 #foreign steam "SteamAPI_ISteamController_GetDigitalActionOrigins";
GetAnalogActionHandle :: (self: *ISteamController, pszActionName: *char) -> ControllerAnalogActionHandle_t #foreign steam "SteamAPI_ISteamController_GetAnalogActionHandle";
GetAnalogActionData :: (self: *ISteamController, controllerHandle: ControllerHandle_t, analogActionHandle: ControllerAnalogActionHandle_t) -> InputAnalogActionData_t #foreign steam "SteamAPI_ISteamController_GetAnalogActionData";
GetAnalogActionOrigins :: (self: *ISteamController, controllerHandle: ControllerHandle_t, actionSetHandle: ControllerActionSetHandle_t, analogActionHandle: ControllerAnalogActionHandle_t, originsOut: *EControllerActionOrigin) -> s32 #foreign steam "SteamAPI_ISteamController_GetAnalogActionOrigins";
GetGlyphForActionOrigin :: (self: *ISteamController, eOrigin: EControllerActionOrigin) -> *char #foreign steam "SteamAPI_ISteamController_GetGlyphForActionOrigin";
GetStringForActionOrigin :: (self: *ISteamController, eOrigin: EControllerActionOrigin) -> *char #foreign steam "SteamAPI_ISteamController_GetStringForActionOrigin";
StopAnalogActionMomentum :: (self: *ISteamController, controllerHandle: ControllerHandle_t, eAction: ControllerAnalogActionHandle_t) #foreign steam "SteamAPI_ISteamController_StopAnalogActionMomentum";
GetMotionData :: (self: *ISteamController, controllerHandle: ControllerHandle_t) -> InputMotionData_t #foreign steam "SteamAPI_ISteamController_GetMotionData";
TriggerHapticPulse :: (self: *ISteamController, controllerHandle: ControllerHandle_t, eTargetPad: ESteamControllerPad, usDurationMicroSec: u16) #foreign steam "SteamAPI_ISteamController_TriggerHapticPulse";
TriggerRepeatedHapticPulse :: (self: *ISteamController, controllerHandle: ControllerHandle_t, eTargetPad: ESteamControllerPad, usDurationMicroSec: u16, usOffMicroSec: u16, unRepeat: u16, nFlags: u32) #foreign steam "SteamAPI_ISteamController_TriggerRepeatedHapticPulse";
TriggerVibration :: (self: *ISteamController, controllerHandle: ControllerHandle_t, usLeftSpeed: u16, usRightSpeed: u16) #foreign steam "SteamAPI_ISteamController_TriggerVibration";
SetLEDColor :: (self: *ISteamController, controllerHandle: ControllerHandle_t, nColorR: uint8, nColorG: uint8, nColorB: uint8, nFlags: u32) #foreign steam "SteamAPI_ISteamController_SetLEDColor";
ShowBindingPanel :: (self: *ISteamController, controllerHandle: ControllerHandle_t) -> bool #foreign steam "SteamAPI_ISteamController_ShowBindingPanel";
GetInputTypeForHandle :: (self: *ISteamController, controllerHandle: ControllerHandle_t) -> ESteamInputType #foreign steam "SteamAPI_ISteamController_GetInputTypeForHandle";
GetControllerForGamepadIndex :: (self: *ISteamController, nIndex: s32) -> ControllerHandle_t #foreign steam "SteamAPI_ISteamController_GetControllerForGamepadIndex";
GetGamepadIndexForController :: (self: *ISteamController, ulControllerHandle: ControllerHandle_t) -> s32 #foreign steam "SteamAPI_ISteamController_GetGamepadIndexForController";
GetStringForXboxOrigin :: (self: *ISteamController, eOrigin: EXboxOrigin) -> *char #foreign steam "SteamAPI_ISteamController_GetStringForXboxOrigin";
GetGlyphForXboxOrigin :: (self: *ISteamController, eOrigin: EXboxOrigin) -> *char #foreign steam "SteamAPI_ISteamController_GetGlyphForXboxOrigin";
GetActionOriginFromXboxOrigin :: (self: *ISteamController, controllerHandle: ControllerHandle_t, eOrigin: EXboxOrigin) -> EControllerActionOrigin #foreign steam "SteamAPI_ISteamController_GetActionOriginFromXboxOrigin";
TranslateActionOrigin :: (self: *ISteamController, eDestinationInputType: ESteamInputType, eSourceOrigin: EControllerActionOrigin) -> EControllerActionOrigin #foreign steam "SteamAPI_ISteamController_TranslateActionOrigin";
GetControllerBindingRevision :: (self: *ISteamController, controllerHandle: ControllerHandle_t, pMajor: *s32, pMinor: *s32) -> bool #foreign steam "SteamAPI_ISteamController_GetControllerBindingRevision";

// ISteamUGC
SteamUGC :: () -> *ISteamUGC #foreign steam "SteamAPI_SteamUGC_v021";
SteamGameServerUGC :: () -> *ISteamUGC #foreign steam "SteamAPI_SteamGameServerUGC_v021";
CreateQueryUserUGCRequest :: (self: *ISteamUGC, unAccountID: AccountID_t, eListType: EUserUGCList, eMatchingUGCType: EUGCMatchingUGCType, eSortOrder: EUserUGCListSortOrder, nCreatorAppID: AppId_t, nConsumerAppID: AppId_t, unPage: uint32) -> UGCQueryHandle_t #foreign steam "SteamAPI_ISteamUGC_CreateQueryUserUGCRequest";
CreateQueryAllUGCRequestPage :: (self: *ISteamUGC, eQueryType: EUGCQuery, eMatchingeMatchingUGCTypeFileType: EUGCMatchingUGCType, nCreatorAppID: AppId_t, nConsumerAppID: AppId_t, unPage: uint32) -> UGCQueryHandle_t #foreign steam "SteamAPI_ISteamUGC_CreateQueryAllUGCRequestPage";
CreateQueryAllUGCRequestCursor :: (self: *ISteamUGC, eQueryType: EUGCQuery, eMatchingeMatchingUGCTypeFileType: EUGCMatchingUGCType, nCreatorAppID: AppId_t, nConsumerAppID: AppId_t, pchCursor: *char) -> UGCQueryHandle_t #foreign steam "SteamAPI_ISteamUGC_CreateQueryAllUGCRequestCursor";
CreateQueryUGCDetailsRequest :: (self: *ISteamUGC, pvecPublishedFileID: *PublishedFileId_t, unNumPublishedFileIDs: uint32) -> UGCQueryHandle_t #foreign steam "SteamAPI_ISteamUGC_CreateQueryUGCDetailsRequest";
SendQueryUGCRequest :: (self: *ISteamUGC, handle: UGCQueryHandle_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_SendQueryUGCRequest";
GetQueryUGCResult :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, pDetails: *SteamUGCDetails_t) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCResult";
GetQueryUGCNumTags :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCNumTags";
GetQueryUGCTag :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, indexTag: uint32, pchValue: *char, cchValueSize: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCTag";
GetQueryUGCTagDisplayName :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, indexTag: uint32, pchValue: *char, cchValueSize: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCTagDisplayName";
GetQueryUGCPreviewURL :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, pchURL: *char, cchURLSize: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCPreviewURL";
GetQueryUGCMetadata :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, pchMetadata: *char, cchMetadatasize: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCMetadata";
GetQueryUGCChildren :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, pvecPublishedFileID: *PublishedFileId_t, cMaxEntries: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCChildren";
GetQueryUGCStatistic :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, eStatType: EItemStatistic, pStatValue: *uint64) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCStatistic";
GetQueryUGCNumAdditionalPreviews :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCNumAdditionalPreviews";
GetQueryUGCAdditionalPreview :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, previewIndex: uint32, pchURLOrVideoID: *char, cchURLSize: uint32, pchOriginalFileName: *char, cchOriginalFileNameSize: uint32, pPreviewType: *EItemPreviewType) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCAdditionalPreview";
GetQueryUGCNumKeyValueTags :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCNumKeyValueTags";
GetQueryUGCKeyValueTag :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, keyValueTagIndex: uint32, pchKey: *char, cchKeySize: uint32, pchValue: *char, cchValueSize: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCKeyValueTag";
GetQueryFirstUGCKeyValueTag :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, pchKey: *char, pchValue: *char, cchValueSize: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_GetQueryFirstUGCKeyValueTag";
GetNumSupportedGameVersions :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetNumSupportedGameVersions";
GetSupportedGameVersionData :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, versionIndex: uint32, pchGameBranchMin: *char, pchGameBranchMax: *char, cchGameBranchSize: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_GetSupportedGameVersionData";
GetQueryUGCContentDescriptors :: (self: *ISteamUGC, handle: UGCQueryHandle_t, index: uint32, pvecDescriptors: *EUGCContentDescriptorID, cMaxEntries: uint32) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetQueryUGCContentDescriptors";
ReleaseQueryUGCRequest :: (self: *ISteamUGC, handle: UGCQueryHandle_t) -> bool #foreign steam "SteamAPI_ISteamUGC_ReleaseQueryUGCRequest";
AddRequiredTag :: (self: *ISteamUGC, handle: UGCQueryHandle_t, pTagName: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_AddRequiredTag";
AddRequiredTagGroup :: (self: *ISteamUGC, handle: UGCQueryHandle_t, pTagGroups: *SteamParamStringArray_t) -> bool #foreign steam "SteamAPI_ISteamUGC_AddRequiredTagGroup";
AddExcludedTag :: (self: *ISteamUGC, handle: UGCQueryHandle_t, pTagName: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_AddExcludedTag";
SetReturnOnlyIDs :: (self: *ISteamUGC, handle: UGCQueryHandle_t, bReturnOnlyIDs: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetReturnOnlyIDs";
SetReturnKeyValueTags :: (self: *ISteamUGC, handle: UGCQueryHandle_t, bReturnKeyValueTags: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetReturnKeyValueTags";
SetReturnLongDescription :: (self: *ISteamUGC, handle: UGCQueryHandle_t, bReturnLongDescription: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetReturnLongDescription";
SetReturnMetadata :: (self: *ISteamUGC, handle: UGCQueryHandle_t, bReturnMetadata: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetReturnMetadata";
SetReturnChildren :: (self: *ISteamUGC, handle: UGCQueryHandle_t, bReturnChildren: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetReturnChildren";
SetReturnAdditionalPreviews :: (self: *ISteamUGC, handle: UGCQueryHandle_t, bReturnAdditionalPreviews: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetReturnAdditionalPreviews";
SetReturnTotalOnly :: (self: *ISteamUGC, handle: UGCQueryHandle_t, bReturnTotalOnly: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetReturnTotalOnly";
SetReturnPlaytimeStats :: (self: *ISteamUGC, handle: UGCQueryHandle_t, unDays: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_SetReturnPlaytimeStats";
SetLanguage :: (self: *ISteamUGC, handle: UGCQueryHandle_t, pchLanguage: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetLanguage";
SetAllowCachedResponse :: (self: *ISteamUGC, handle: UGCQueryHandle_t, unMaxAgeSeconds: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_SetAllowCachedResponse";
SetAdminQuery :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, bAdminQuery: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetAdminQuery";
SetCloudFileNameFilter :: (self: *ISteamUGC, handle: UGCQueryHandle_t, pMatchCloudFileName: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetCloudFileNameFilter";
SetMatchAnyTag :: (self: *ISteamUGC, handle: UGCQueryHandle_t, bMatchAnyTag: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetMatchAnyTag";
SetSearchText :: (self: *ISteamUGC, handle: UGCQueryHandle_t, pSearchText: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetSearchText";
SetRankedByTrendDays :: (self: *ISteamUGC, handle: UGCQueryHandle_t, unDays: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_SetRankedByTrendDays";
SetTimeCreatedDateRange :: (self: *ISteamUGC, handle: UGCQueryHandle_t, rtStart: RTime32, rtEnd: RTime32) -> bool #foreign steam "SteamAPI_ISteamUGC_SetTimeCreatedDateRange";
SetTimeUpdatedDateRange :: (self: *ISteamUGC, handle: UGCQueryHandle_t, rtStart: RTime32, rtEnd: RTime32) -> bool #foreign steam "SteamAPI_ISteamUGC_SetTimeUpdatedDateRange";
AddRequiredKeyValueTag :: (self: *ISteamUGC, handle: UGCQueryHandle_t, pKey: *char, pValue: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_AddRequiredKeyValueTag";
RequestUGCDetails :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t, unMaxAgeSeconds: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_RequestUGCDetails";
CreateItem :: (self: *ISteamUGC, nConsumerAppId: AppId_t, eFileType: EWorkshopFileType) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_CreateItem";
StartItemUpdate :: (self: *ISteamUGC, nConsumerAppId: AppId_t, nPublishedFileID: PublishedFileId_t) -> UGCUpdateHandle_t #foreign steam "SteamAPI_ISteamUGC_StartItemUpdate";
SetItemTitle :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pchTitle: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetItemTitle";
SetItemDescription :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pchDescription: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetItemDescription";
SetItemUpdateLanguage :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pchLanguage: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetItemUpdateLanguage";
SetItemMetadata :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pchMetaData: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetItemMetadata";
SetItemVisibility :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, eVisibility: ERemoteStoragePublishedFileVisibility) -> bool #foreign steam "SteamAPI_ISteamUGC_SetItemVisibility";
SetItemTags :: (self: *ISteamUGC, updateHandle: UGCUpdateHandle_t, pTags: *SteamParamStringArray_t, bAllowAdminTags: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetItemTags";
SetItemContent :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pszContentFolder: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetItemContent";
SetItemPreview :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pszPreviewFile: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetItemPreview";
SetAllowLegacyUpload :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, bAllowLegacyUpload: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetAllowLegacyUpload";
RemoveAllItemKeyValueTags :: (self: *ISteamUGC, handle: UGCUpdateHandle_t) -> bool #foreign steam "SteamAPI_ISteamUGC_RemoveAllItemKeyValueTags";
RemoveItemKeyValueTags :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pchKey: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_RemoveItemKeyValueTags";
AddItemKeyValueTag :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pchKey: *char, pchValue: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_AddItemKeyValueTag";
AddItemPreviewFile :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pszPreviewFile: *char, type: EItemPreviewType) -> bool #foreign steam "SteamAPI_ISteamUGC_AddItemPreviewFile";
AddItemPreviewVideo :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pszVideoID: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_AddItemPreviewVideo";
UpdateItemPreviewFile :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, index: uint32, pszPreviewFile: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_UpdateItemPreviewFile";
UpdateItemPreviewVideo :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, index: uint32, pszVideoID: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_UpdateItemPreviewVideo";
RemoveItemPreview :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, index: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_RemoveItemPreview";
AddContentDescriptor :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, descid: EUGCContentDescriptorID) -> bool #foreign steam "SteamAPI_ISteamUGC_AddContentDescriptor";
RemoveContentDescriptor :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, descid: EUGCContentDescriptorID) -> bool #foreign steam "SteamAPI_ISteamUGC_RemoveContentDescriptor";
SetRequiredGameVersions :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pszGameBranchMin: *char, pszGameBranchMax: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_SetRequiredGameVersions";
SubmitItemUpdate :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, pchChangeNote: *char) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_SubmitItemUpdate";
GetItemUpdateProgress :: (self: *ISteamUGC, handle: UGCUpdateHandle_t, punBytesProcessed: *uint64, punBytesTotal: *uint64) -> EItemUpdateStatus #foreign steam "SteamAPI_ISteamUGC_GetItemUpdateProgress";
SetUserItemVote :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t, bVoteUp: bool) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_SetUserItemVote";
GetUserItemVote :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_GetUserItemVote";
AddItemToFavorites :: (self: *ISteamUGC, nAppId: AppId_t, nPublishedFileID: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_AddItemToFavorites";
RemoveItemFromFavorites :: (self: *ISteamUGC, nAppId: AppId_t, nPublishedFileID: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_RemoveItemFromFavorites";
SubscribeItem :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_SubscribeItem";
UnsubscribeItem :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_UnsubscribeItem";
GetNumSubscribedItems :: (self: *ISteamUGC, bIncludeLocallyDisabled: bool) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetNumSubscribedItems";
GetSubscribedItems :: (self: *ISteamUGC, pvecPublishedFileID: *PublishedFileId_t, cMaxEntries: uint32, bIncludeLocallyDisabled: bool) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetSubscribedItems";
GetItemState :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetItemState";
GetItemInstallInfo :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t, punSizeOnDisk: *uint64, pchFolder: *char, cchFolderSize: uint32, punTimeStamp: *uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_GetItemInstallInfo";
GetItemDownloadInfo :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t, punBytesDownloaded: *uint64, punBytesTotal: *uint64) -> bool #foreign steam "SteamAPI_ISteamUGC_GetItemDownloadInfo";
DownloadItem :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t, bHighPriority: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_DownloadItem";
BInitWorkshopForGameServer :: (self: *ISteamUGC, unWorkshopDepotID: DepotId_t, pszFolder: *char) -> bool #foreign steam "SteamAPI_ISteamUGC_BInitWorkshopForGameServer";
SuspendDownloads :: (self: *ISteamUGC, bSuspend: bool) #foreign steam "SteamAPI_ISteamUGC_SuspendDownloads";
StartPlaytimeTracking :: (self: *ISteamUGC, pvecPublishedFileID: *PublishedFileId_t, unNumPublishedFileIDs: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_StartPlaytimeTracking";
StopPlaytimeTracking :: (self: *ISteamUGC, pvecPublishedFileID: *PublishedFileId_t, unNumPublishedFileIDs: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_StopPlaytimeTracking";
StopPlaytimeTrackingForAllItems :: (self: *ISteamUGC) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_StopPlaytimeTrackingForAllItems";
AddDependency :: (self: *ISteamUGC, nParentPublishedFileID: PublishedFileId_t, nChildPublishedFileID: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_AddDependency";
RemoveDependency :: (self: *ISteamUGC, nParentPublishedFileID: PublishedFileId_t, nChildPublishedFileID: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_RemoveDependency";
AddAppDependency :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t, nAppID: AppId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_AddAppDependency";
RemoveAppDependency :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t, nAppID: AppId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_RemoveAppDependency";
GetAppDependencies :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_GetAppDependencies";
DeleteItem :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_DeleteItem";
ShowWorkshopEULA :: (self: *ISteamUGC) -> bool #foreign steam "SteamAPI_ISteamUGC_ShowWorkshopEULA";
GetWorkshopEULAStatus :: (self: *ISteamUGC) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamUGC_GetWorkshopEULAStatus";
GetUserContentDescriptorPreferences :: (self: *ISteamUGC, pvecDescriptors: *EUGCContentDescriptorID, cMaxEntries: uint32) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetUserContentDescriptorPreferences";
SetItemsDisabledLocally :: (self: *ISteamUGC, pvecPublishedFileIDs: *PublishedFileId_t, unNumPublishedFileIDs: uint32, bDisabledLocally: bool) -> bool #foreign steam "SteamAPI_ISteamUGC_SetItemsDisabledLocally";
SetSubscriptionsLoadOrder :: (self: *ISteamUGC, pvecPublishedFileIDs: *PublishedFileId_t, unNumPublishedFileIDs: uint32) -> bool #foreign steam "SteamAPI_ISteamUGC_SetSubscriptionsLoadOrder";
MarkDownloadedItemAsUnused :: (self: *ISteamUGC, nPublishedFileID: PublishedFileId_t) -> bool #foreign steam "SteamAPI_ISteamUGC_MarkDownloadedItemAsUnused";
GetNumDownloadedItems :: (self: *ISteamUGC) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetNumDownloadedItems";
GetDownloadedItems :: (self: *ISteamUGC, pvecPublishedFileIDs: *PublishedFileId_t, cMaxEntries: uint32) -> uint32 #foreign steam "SteamAPI_ISteamUGC_GetDownloadedItems";

// ISteamHTMLSurface
SteamHTMLSurface :: () -> *ISteamHTMLSurface #foreign steam "SteamAPI_SteamHTMLSurface_v005";
Init :: (self: *ISteamHTMLSurface) -> bool #foreign steam "SteamAPI_ISteamHTMLSurface_Init";
Shutdown :: (self: *ISteamHTMLSurface) -> bool #foreign steam "SteamAPI_ISteamHTMLSurface_Shutdown";
CreateBrowser :: (self: *ISteamHTMLSurface, pchUserAgent: *char, pchUserCSS: *char) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamHTMLSurface_CreateBrowser";
RemoveBrowser :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_RemoveBrowser";
LoadURL :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, pchURL: *char, pchPostData: *char) #foreign steam "SteamAPI_ISteamHTMLSurface_LoadURL";
SetSize :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, unWidth: uint32, unHeight: uint32) #foreign steam "SteamAPI_ISteamHTMLSurface_SetSize";
StopLoad :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_StopLoad";
Reload :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_Reload";
GoBack :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_GoBack";
GoForward :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_GoForward";
AddHeader :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, pchKey: *char, pchValue: *char) #foreign steam "SteamAPI_ISteamHTMLSurface_AddHeader";
ExecuteJavascript :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, pchScript: *char) #foreign steam "SteamAPI_ISteamHTMLSurface_ExecuteJavascript";
MouseUp :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, eMouseButton: EHTMLMouseButton) #foreign steam "SteamAPI_ISteamHTMLSurface_MouseUp";
MouseDown :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, eMouseButton: EHTMLMouseButton) #foreign steam "SteamAPI_ISteamHTMLSurface_MouseDown";
MouseDoubleClick :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, eMouseButton: EHTMLMouseButton) #foreign steam "SteamAPI_ISteamHTMLSurface_MouseDoubleClick";
MouseMove :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, x: s32, y: s32) #foreign steam "SteamAPI_ISteamHTMLSurface_MouseMove";
MouseWheel :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, nDelta: int32) #foreign steam "SteamAPI_ISteamHTMLSurface_MouseWheel";
KeyDown :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, nNativeKeyCode: uint32, eHTMLKeyModifiers: EHTMLKeyModifiers, bIsSystemKey: bool) #foreign steam "SteamAPI_ISteamHTMLSurface_KeyDown";
KeyUp :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, nNativeKeyCode: uint32, eHTMLKeyModifiers: EHTMLKeyModifiers) #foreign steam "SteamAPI_ISteamHTMLSurface_KeyUp";
KeyChar :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, cUnicodeChar: uint32, eHTMLKeyModifiers: EHTMLKeyModifiers) #foreign steam "SteamAPI_ISteamHTMLSurface_KeyChar";
SetHorizontalScroll :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, nAbsolutePixelScroll: uint32) #foreign steam "SteamAPI_ISteamHTMLSurface_SetHorizontalScroll";
SetVerticalScroll :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, nAbsolutePixelScroll: uint32) #foreign steam "SteamAPI_ISteamHTMLSurface_SetVerticalScroll";
SetKeyFocus :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, bHasKeyFocus: bool) #foreign steam "SteamAPI_ISteamHTMLSurface_SetKeyFocus";
ViewSource :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_ViewSource";
CopyToClipboard :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_CopyToClipboard";
PasteFromClipboard :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_PasteFromClipboard";
Find :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, pchSearchStr: *char, bCurrentlyInFind: bool, bReverse: bool) #foreign steam "SteamAPI_ISteamHTMLSurface_Find";
StopFind :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_StopFind";
GetLinkAtPosition :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, x: s32, y: s32) #foreign steam "SteamAPI_ISteamHTMLSurface_GetLinkAtPosition";
SetCookie :: (self: *ISteamHTMLSurface, pchHostname: *char, pchKey: *char, pchValue: *char, pchPath: *char, nExpires: RTime32, bSecure: bool, bHTTPOnly: bool) #foreign steam "SteamAPI_ISteamHTMLSurface_SetCookie";
SetPageScaleFactor :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, flZoom: float, nPointX: s32, nPointY: s32) #foreign steam "SteamAPI_ISteamHTMLSurface_SetPageScaleFactor";
SetBackgroundMode :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, bBackgroundMode: bool) #foreign steam "SteamAPI_ISteamHTMLSurface_SetBackgroundMode";
SetDPIScalingFactor :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, flDPIScaling: float) #foreign steam "SteamAPI_ISteamHTMLSurface_SetDPIScalingFactor";
OpenDeveloperTools :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser) #foreign steam "SteamAPI_ISteamHTMLSurface_OpenDeveloperTools";
AllowStartRequest :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, bAllowed: bool) #foreign steam "SteamAPI_ISteamHTMLSurface_AllowStartRequest";
JSDialogResponse :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, bResult: bool) #foreign steam "SteamAPI_ISteamHTMLSurface_JSDialogResponse";
FileLoadDialogResponse :: (self: *ISteamHTMLSurface, unBrowserHandle: HHTMLBrowser, pchSelectedFiles: **char) #foreign steam "SteamAPI_ISteamHTMLSurface_FileLoadDialogResponse";

// ISteamInventory
SteamInventory :: () -> *ISteamInventory #foreign steam "SteamAPI_SteamInventory_v003";
SteamGameServerInventory :: () -> *ISteamInventory #foreign steam "SteamAPI_SteamGameServerInventory_v003";
GetResultStatus :: (self: *ISteamInventory, resultHandle: SteamInventoryResult_t) -> EResult #foreign steam "SteamAPI_ISteamInventory_GetResultStatus";
GetResultItems :: (self: *ISteamInventory, resultHandle: SteamInventoryResult_t, pOutItemsArray: *SteamItemDetails_t, punOutItemsArraySize: *uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_GetResultItems";
GetResultItemProperty :: (self: *ISteamInventory, resultHandle: SteamInventoryResult_t, unItemIndex: uint32, pchPropertyName: *char, pchValueBuffer: *char, punValueBufferSizeOut: *uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_GetResultItemProperty";
GetResultTimestamp :: (self: *ISteamInventory, resultHandle: SteamInventoryResult_t) -> uint32 #foreign steam "SteamAPI_ISteamInventory_GetResultTimestamp";
CheckResultSteamID :: (self: *ISteamInventory, resultHandle: SteamInventoryResult_t, steamIDExpected: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamInventory_CheckResultSteamID";
DestroyResult :: (self: *ISteamInventory, resultHandle: SteamInventoryResult_t) #foreign steam "SteamAPI_ISteamInventory_DestroyResult";
GetAllItems :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t) -> bool #foreign steam "SteamAPI_ISteamInventory_GetAllItems";
GetItemsByID :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, pInstanceIDs: *SteamItemInstanceID_t, unCountInstanceIDs: uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_GetItemsByID";
SerializeResult :: (self: *ISteamInventory, resultHandle: SteamInventoryResult_t, pOutBuffer: *void, punOutBufferSize: *uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_SerializeResult";
DeserializeResult :: (self: *ISteamInventory, pOutResultHandle: *SteamInventoryResult_t, pBuffer: *void, unBufferSize: uint32, bRESERVED_MUST_BE_FALSE: bool) -> bool #foreign steam "SteamAPI_ISteamInventory_DeserializeResult";
GenerateItems :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, pArrayItemDefs: *SteamItemDef_t, punArrayQuantity: *uint32, unArrayLength: uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_GenerateItems";
GrantPromoItems :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t) -> bool #foreign steam "SteamAPI_ISteamInventory_GrantPromoItems";
AddPromoItem :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, itemDef: SteamItemDef_t) -> bool #foreign steam "SteamAPI_ISteamInventory_AddPromoItem";
AddPromoItems :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, pArrayItemDefs: *SteamItemDef_t, unArrayLength: uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_AddPromoItems";
ConsumeItem :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, itemConsume: SteamItemInstanceID_t, unQuantity: uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_ConsumeItem";
ExchangeItems :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, pArrayGenerate: *SteamItemDef_t, punArrayGenerateQuantity: *uint32, unArrayGenerateLength: uint32, pArrayDestroy: *SteamItemInstanceID_t, punArrayDestroyQuantity: *uint32, unArrayDestroyLength: uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_ExchangeItems";
TransferItemQuantity :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, itemIdSource: SteamItemInstanceID_t, unQuantity: uint32, itemIdDest: SteamItemInstanceID_t) -> bool #foreign steam "SteamAPI_ISteamInventory_TransferItemQuantity";
SendItemDropHeartbeat :: (self: *ISteamInventory) #foreign steam "SteamAPI_ISteamInventory_SendItemDropHeartbeat";
TriggerItemDrop :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, dropListDefinition: SteamItemDef_t) -> bool #foreign steam "SteamAPI_ISteamInventory_TriggerItemDrop";
TradeItems :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, steamIDTradePartner: uint64_steamid, pArrayGive: *SteamItemInstanceID_t, pArrayGiveQuantity: *uint32, nArrayGiveLength: uint32, pArrayGet: *SteamItemInstanceID_t, pArrayGetQuantity: *uint32, nArrayGetLength: uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_TradeItems";
LoadItemDefinitions :: (self: *ISteamInventory) -> bool #foreign steam "SteamAPI_ISteamInventory_LoadItemDefinitions";
GetItemDefinitionIDs :: (self: *ISteamInventory, pItemDefIDs: *SteamItemDef_t, punItemDefIDsArraySize: *uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_GetItemDefinitionIDs";
GetItemDefinitionProperty :: (self: *ISteamInventory, iDefinition: SteamItemDef_t, pchPropertyName: *char, pchValueBuffer: *char, punValueBufferSizeOut: *uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_GetItemDefinitionProperty";
RequestEligiblePromoItemDefinitionsIDs :: (self: *ISteamInventory, steamID: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamInventory_RequestEligiblePromoItemDefinitionsIDs";
GetEligiblePromoItemDefinitionIDs :: (self: *ISteamInventory, steamID: uint64_steamid, pItemDefIDs: *SteamItemDef_t, punItemDefIDsArraySize: *uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_GetEligiblePromoItemDefinitionIDs";
StartPurchase :: (self: *ISteamInventory, pArrayItemDefs: *SteamItemDef_t, punArrayQuantity: *uint32, unArrayLength: uint32) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamInventory_StartPurchase";
RequestPrices :: (self: *ISteamInventory) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamInventory_RequestPrices";
GetNumItemsWithPrices :: (self: *ISteamInventory) -> uint32 #foreign steam "SteamAPI_ISteamInventory_GetNumItemsWithPrices";
GetItemsWithPrices :: (self: *ISteamInventory, pArrayItemDefs: *SteamItemDef_t, pCurrentPrices: *uint64, pBasePrices: *uint64, unArrayLength: uint32) -> bool #foreign steam "SteamAPI_ISteamInventory_GetItemsWithPrices";
GetItemPrice :: (self: *ISteamInventory, iDefinition: SteamItemDef_t, pCurrentPrice: *uint64, pBasePrice: *uint64) -> bool #foreign steam "SteamAPI_ISteamInventory_GetItemPrice";
StartUpdateProperties :: (self: *ISteamInventory) -> SteamInventoryUpdateHandle_t #foreign steam "SteamAPI_ISteamInventory_StartUpdateProperties";
RemoveProperty :: (self: *ISteamInventory, handle: SteamInventoryUpdateHandle_t, nItemID: SteamItemInstanceID_t, pchPropertyName: *char) -> bool #foreign steam "SteamAPI_ISteamInventory_RemoveProperty";
SetPropertyString :: (self: *ISteamInventory, handle: SteamInventoryUpdateHandle_t, nItemID: SteamItemInstanceID_t, pchPropertyName: *char, pchPropertyValue: *char) -> bool #foreign steam "SteamAPI_ISteamInventory_SetPropertyString";
SetPropertyBool :: (self: *ISteamInventory, handle: SteamInventoryUpdateHandle_t, nItemID: SteamItemInstanceID_t, pchPropertyName: *char, bValue: bool) -> bool #foreign steam "SteamAPI_ISteamInventory_SetPropertyBool";
SetPropertyInt64 :: (self: *ISteamInventory, handle: SteamInventoryUpdateHandle_t, nItemID: SteamItemInstanceID_t, pchPropertyName: *char, nValue: int64) -> bool #foreign steam "SteamAPI_ISteamInventory_SetPropertyInt64";
SetPropertyFloat :: (self: *ISteamInventory, handle: SteamInventoryUpdateHandle_t, nItemID: SteamItemInstanceID_t, pchPropertyName: *char, flValue: float) -> bool #foreign steam "SteamAPI_ISteamInventory_SetPropertyFloat";
SubmitUpdateProperties :: (self: *ISteamInventory, handle: SteamInventoryUpdateHandle_t, pResultHandle: *SteamInventoryResult_t) -> bool #foreign steam "SteamAPI_ISteamInventory_SubmitUpdateProperties";
InspectItem :: (self: *ISteamInventory, pResultHandle: *SteamInventoryResult_t, pchItemToken: *char) -> bool #foreign steam "SteamAPI_ISteamInventory_InspectItem";

// ISteamTimeline
SteamTimeline :: () -> *ISteamTimeline #foreign steam "SteamAPI_SteamTimeline_v004";
SetTimelineTooltip :: (self: *ISteamTimeline, pchDescription: *char, flTimeDelta: float) #foreign steam "SteamAPI_ISteamTimeline_SetTimelineTooltip";
ClearTimelineTooltip :: (self: *ISteamTimeline, flTimeDelta: float) #foreign steam "SteamAPI_ISteamTimeline_ClearTimelineTooltip";
SetTimelineGameMode :: (self: *ISteamTimeline, eMode: ETimelineGameMode) #foreign steam "SteamAPI_ISteamTimeline_SetTimelineGameMode";
AddInstantaneousTimelineEvent :: (self: *ISteamTimeline, pchTitle: *char, pchDescription: *char, pchIcon: *char, unIconPriority: uint32, flStartOffsetSeconds: float, ePossibleClip: ETimelineEventClipPriority) -> TimelineEventHandle_t #foreign steam "SteamAPI_ISteamTimeline_AddInstantaneousTimelineEvent";
AddRangeTimelineEvent :: (self: *ISteamTimeline, pchTitle: *char, pchDescription: *char, pchIcon: *char, unIconPriority: uint32, flStartOffsetSeconds: float, flDuration: float, ePossibleClip: ETimelineEventClipPriority) -> TimelineEventHandle_t #foreign steam "SteamAPI_ISteamTimeline_AddRangeTimelineEvent";
StartRangeTimelineEvent :: (self: *ISteamTimeline, pchTitle: *char, pchDescription: *char, pchIcon: *char, unPriority: uint32, flStartOffsetSeconds: float, ePossibleClip: ETimelineEventClipPriority) -> TimelineEventHandle_t #foreign steam "SteamAPI_ISteamTimeline_StartRangeTimelineEvent";
UpdateRangeTimelineEvent :: (self: *ISteamTimeline, ulEvent: TimelineEventHandle_t, pchTitle: *char, pchDescription: *char, pchIcon: *char, unPriority: uint32, ePossibleClip: ETimelineEventClipPriority) #foreign steam "SteamAPI_ISteamTimeline_UpdateRangeTimelineEvent";
EndRangeTimelineEvent :: (self: *ISteamTimeline, ulEvent: TimelineEventHandle_t, flEndOffsetSeconds: float) #foreign steam "SteamAPI_ISteamTimeline_EndRangeTimelineEvent";
RemoveTimelineEvent :: (self: *ISteamTimeline, ulEvent: TimelineEventHandle_t) #foreign steam "SteamAPI_ISteamTimeline_RemoveTimelineEvent";
DoesEventRecordingExist :: (self: *ISteamTimeline, ulEvent: TimelineEventHandle_t) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamTimeline_DoesEventRecordingExist";
StartGamePhase :: (self: *ISteamTimeline) #foreign steam "SteamAPI_ISteamTimeline_StartGamePhase";
EndGamePhase :: (self: *ISteamTimeline) #foreign steam "SteamAPI_ISteamTimeline_EndGamePhase";
SetGamePhaseID :: (self: *ISteamTimeline, pchPhaseID: *char) #foreign steam "SteamAPI_ISteamTimeline_SetGamePhaseID";
DoesGamePhaseRecordingExist :: (self: *ISteamTimeline, pchPhaseID: *char) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamTimeline_DoesGamePhaseRecordingExist";
AddGamePhaseTag :: (self: *ISteamTimeline, pchTagName: *char, pchTagIcon: *char, pchTagGroup: *char, unPriority: uint32) #foreign steam "SteamAPI_ISteamTimeline_AddGamePhaseTag";
SetGamePhaseAttribute :: (self: *ISteamTimeline, pchAttributeGroup: *char, pchAttributeValue: *char, unPriority: uint32) #foreign steam "SteamAPI_ISteamTimeline_SetGamePhaseAttribute";
OpenOverlayToGamePhase :: (self: *ISteamTimeline, pchPhaseID: *char) #foreign steam "SteamAPI_ISteamTimeline_OpenOverlayToGamePhase";
OpenOverlayToTimelineEvent :: (self: *ISteamTimeline, ulEvent: TimelineEventHandle_t) #foreign steam "SteamAPI_ISteamTimeline_OpenOverlayToTimelineEvent";

// ISteamVideo
SteamVideo :: () -> *ISteamVideo #foreign steam "SteamAPI_SteamVideo_v007";
GetVideoURL :: (self: *ISteamVideo, unVideoAppID: AppId_t) #foreign steam "SteamAPI_ISteamVideo_GetVideoURL";
IsBroadcasting :: (self: *ISteamVideo, pnNumViewers: *s32) -> bool #foreign steam "SteamAPI_ISteamVideo_IsBroadcasting";
GetOPFSettings :: (self: *ISteamVideo, unVideoAppID: AppId_t) #foreign steam "SteamAPI_ISteamVideo_GetOPFSettings";
GetOPFStringForApp :: (self: *ISteamVideo, unVideoAppID: AppId_t, pchBuffer: *char, pnBufferSize: *int32) -> bool #foreign steam "SteamAPI_ISteamVideo_GetOPFStringForApp";

// ISteamParentalSettings
SteamParentalSettings :: () -> *ISteamParentalSettings #foreign steam "SteamAPI_SteamParentalSettings_v001";
BIsParentalLockEnabled :: (self: *ISteamParentalSettings) -> bool #foreign steam "SteamAPI_ISteamParentalSettings_BIsParentalLockEnabled";
BIsParentalLockLocked :: (self: *ISteamParentalSettings) -> bool #foreign steam "SteamAPI_ISteamParentalSettings_BIsParentalLockLocked";
BIsAppBlocked :: (self: *ISteamParentalSettings, nAppID: AppId_t) -> bool #foreign steam "SteamAPI_ISteamParentalSettings_BIsAppBlocked";
BIsAppInBlockList :: (self: *ISteamParentalSettings, nAppID: AppId_t) -> bool #foreign steam "SteamAPI_ISteamParentalSettings_BIsAppInBlockList";
BIsFeatureBlocked :: (self: *ISteamParentalSettings, eFeature: EParentalFeature) -> bool #foreign steam "SteamAPI_ISteamParentalSettings_BIsFeatureBlocked";
BIsFeatureInBlockList :: (self: *ISteamParentalSettings, eFeature: EParentalFeature) -> bool #foreign steam "SteamAPI_ISteamParentalSettings_BIsFeatureInBlockList";

// ISteamRemotePlay
SteamRemotePlay :: () -> *ISteamRemotePlay #foreign steam "SteamAPI_SteamRemotePlay_v004";
GetSessionCount :: (self: *ISteamRemotePlay) -> uint32 #foreign steam "SteamAPI_ISteamRemotePlay_GetSessionCount";
GetSessionID :: (self: *ISteamRemotePlay, iSessionIndex: s32) -> RemotePlaySessionID_t #foreign steam "SteamAPI_ISteamRemotePlay_GetSessionID";
BSessionRemotePlayTogether :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t) -> bool #foreign steam "SteamAPI_ISteamRemotePlay_BSessionRemotePlayTogether";
GetSessionSteamID :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t) -> uint64_steamid #foreign steam "SteamAPI_ISteamRemotePlay_GetSessionSteamID";
GetSessionGuestID :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t) -> uint32 #foreign steam "SteamAPI_ISteamRemotePlay_GetSessionGuestID";
GetSmallSessionAvatar :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t) -> s32 #foreign steam "SteamAPI_ISteamRemotePlay_GetSmallSessionAvatar";
GetMediumSessionAvatar :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t) -> s32 #foreign steam "SteamAPI_ISteamRemotePlay_GetMediumSessionAvatar";
GetLargeSessionAvatar :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t) -> s32 #foreign steam "SteamAPI_ISteamRemotePlay_GetLargeSessionAvatar";
GetSessionClientName :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t) -> *char #foreign steam "SteamAPI_ISteamRemotePlay_GetSessionClientName";
GetSessionClientFormFactor :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t) -> ESteamDeviceFormFactor #foreign steam "SteamAPI_ISteamRemotePlay_GetSessionClientFormFactor";
BGetSessionClientResolution :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t, pnResolutionX: *s32, pnResolutionY: *s32) -> bool #foreign steam "SteamAPI_ISteamRemotePlay_BGetSessionClientResolution";
ShowRemotePlayTogetherUI :: (self: *ISteamRemotePlay) -> bool #foreign steam "SteamAPI_ISteamRemotePlay_ShowRemotePlayTogetherUI";
BSendRemotePlayTogetherInvite :: (self: *ISteamRemotePlay, steamIDFriend: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamRemotePlay_BSendRemotePlayTogetherInvite";
BEnableRemotePlayTogetherDirectInput :: (self: *ISteamRemotePlay) -> bool #foreign steam "SteamAPI_ISteamRemotePlay_BEnableRemotePlayTogetherDirectInput";
DisableRemotePlayTogetherDirectInput :: (self: *ISteamRemotePlay) #foreign steam "SteamAPI_ISteamRemotePlay_DisableRemotePlayTogetherDirectInput";
GetInput :: (self: *ISteamRemotePlay, pInput: *RemotePlayInput_t, unMaxEvents: uint32) -> uint32 #foreign steam "SteamAPI_ISteamRemotePlay_GetInput";
SetMouseVisibility :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t, bVisible: bool) #foreign steam "SteamAPI_ISteamRemotePlay_SetMouseVisibility";
SetMousePosition :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t, flNormalizedX: float, flNormalizedY: float) #foreign steam "SteamAPI_ISteamRemotePlay_SetMousePosition";
CreateMouseCursor :: (self: *ISteamRemotePlay, nWidth: s32, nHeight: s32, nHotX: s32, nHotY: s32, pBGRA: *void, nPitch: s32) -> RemotePlayCursorID_t #foreign steam "SteamAPI_ISteamRemotePlay_CreateMouseCursor";
SetMouseCursor :: (self: *ISteamRemotePlay, unSessionID: RemotePlaySessionID_t, unCursorID: RemotePlayCursorID_t) #foreign steam "SteamAPI_ISteamRemotePlay_SetMouseCursor";

// ISteamNetworkingMessages
SteamNetworkingMessages :: () -> *ISteamNetworkingMessages #foreign steam "SteamAPI_SteamNetworkingMessages_SteamAPI_v002";
SteamGameServerNetworkingMessages :: () -> *ISteamNetworkingMessages #foreign steam "SteamAPI_SteamGameServerNetworkingMessages_SteamAPI_v002";
SendMessageToUser :: (self: *ISteamNetworkingMessages, identityRemote: *SteamNetworkingIdentity, pubData: *void, cubData: uint32, nSendFlags: s32, nRemoteChannel: s32) -> EResult #foreign steam "SteamAPI_ISteamNetworkingMessages_SendMessageToUser";
ReceiveMessagesOnChannel :: (self: *ISteamNetworkingMessages, nLocalChannel: s32, ppOutMessages: **SteamNetworkingMessage_t, nMaxMessages: s32) -> s32 #foreign steam "SteamAPI_ISteamNetworkingMessages_ReceiveMessagesOnChannel";
AcceptSessionWithUser :: (self: *ISteamNetworkingMessages, identityRemote: *SteamNetworkingIdentity) -> bool #foreign steam "SteamAPI_ISteamNetworkingMessages_AcceptSessionWithUser";
CloseSessionWithUser :: (self: *ISteamNetworkingMessages, identityRemote: *SteamNetworkingIdentity) -> bool #foreign steam "SteamAPI_ISteamNetworkingMessages_CloseSessionWithUser";
CloseChannelWithUser :: (self: *ISteamNetworkingMessages, identityRemote: *SteamNetworkingIdentity, nLocalChannel: s32) -> bool #foreign steam "SteamAPI_ISteamNetworkingMessages_CloseChannelWithUser";
GetSessionConnectionInfo :: (self: *ISteamNetworkingMessages, identityRemote: *SteamNetworkingIdentity, pConnectionInfo: *SteamNetConnectionInfo_t, pQuickStatus: *SteamNetConnectionRealTimeStatus_t) -> ESteamNetworkingConnectionState #foreign steam "SteamAPI_ISteamNetworkingMessages_GetSessionConnectionInfo";

// ISteamNetworkingSockets
SteamNetworkingSockets :: () -> *ISteamNetworkingSockets #foreign steam "SteamAPI_SteamNetworkingSockets_SteamAPI_v013";
SteamGameServerNetworkingSockets :: () -> *ISteamNetworkingSockets #foreign steam "SteamAPI_SteamGameServerNetworkingSockets_SteamAPI_v013";
CreateListenSocketIP :: (self: *ISteamNetworkingSockets, localAddress: *SteamNetworkingIPAddr, nOptions: s32, pOptions: *SteamNetworkingConfigValue_t) -> HSteamListenSocket #foreign steam "SteamAPI_ISteamNetworkingSockets_CreateListenSocketIP";
ConnectByIPAddress :: (self: *ISteamNetworkingSockets, address: *SteamNetworkingIPAddr, nOptions: s32, pOptions: *SteamNetworkingConfigValue_t) -> HSteamNetConnection #foreign steam "SteamAPI_ISteamNetworkingSockets_ConnectByIPAddress";
CreateListenSocketP2P :: (self: *ISteamNetworkingSockets, nLocalVirtualPort: s32, nOptions: s32, pOptions: *SteamNetworkingConfigValue_t) -> HSteamListenSocket #foreign steam "SteamAPI_ISteamNetworkingSockets_CreateListenSocketP2P";
ConnectP2P :: (self: *ISteamNetworkingSockets, identityRemote: *SteamNetworkingIdentity, nRemoteVirtualPort: s32, nOptions: s32, pOptions: *SteamNetworkingConfigValue_t) -> HSteamNetConnection #foreign steam "SteamAPI_ISteamNetworkingSockets_ConnectP2P";
AcceptConnection :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection) -> EResult #foreign steam "SteamAPI_ISteamNetworkingSockets_AcceptConnection";
CloseConnection :: (self: *ISteamNetworkingSockets, hPeer: HSteamNetConnection, nReason: s32, pszDebug: *char, bEnableLinger: bool) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_CloseConnection";
CloseListenSocket :: (self: *ISteamNetworkingSockets, hSocket: HSteamListenSocket) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_CloseListenSocket";
SetConnectionUserData :: (self: *ISteamNetworkingSockets, hPeer: HSteamNetConnection, nUserData: int64) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_SetConnectionUserData";
GetConnectionUserData :: (self: *ISteamNetworkingSockets, hPeer: HSteamNetConnection) -> int64 #foreign steam "SteamAPI_ISteamNetworkingSockets_GetConnectionUserData";
SetConnectionName :: (self: *ISteamNetworkingSockets, hPeer: HSteamNetConnection, pszName: *char) #foreign steam "SteamAPI_ISteamNetworkingSockets_SetConnectionName";
GetConnectionName :: (self: *ISteamNetworkingSockets, hPeer: HSteamNetConnection, pszName: *char, nMaxLen: s32) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_GetConnectionName";
SendMessageToConnection :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection, pData: *void, cbData: uint32, nSendFlags: s32, pOutMessageNumber: *int64) -> EResult #foreign steam "SteamAPI_ISteamNetworkingSockets_SendMessageToConnection";
SendMessages :: (self: *ISteamNetworkingSockets, nMessages: s32, pMessages: **SteamNetworkingMessage_t, pOutMessageNumberOrResult: *int64, bDeleteFailedMessages: bool) #foreign steam "SteamAPI_ISteamNetworkingSockets_SendMessages";
FlushMessagesOnConnection :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection) -> EResult #foreign steam "SteamAPI_ISteamNetworkingSockets_FlushMessagesOnConnection";
ReceiveMessagesOnConnection :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection, ppOutMessages: **SteamNetworkingMessage_t, nMaxMessages: s32) -> s32 #foreign steam "SteamAPI_ISteamNetworkingSockets_ReceiveMessagesOnConnection";
GetConnectionInfo :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection, pInfo: *SteamNetConnectionInfo_t) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_GetConnectionInfo";
GetConnectionRealTimeStatus :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection, pStatus: *SteamNetConnectionRealTimeStatus_t, nLanes: s32, pLanes: *SteamNetConnectionRealTimeLaneStatus_t) -> EResult #foreign steam "SteamAPI_ISteamNetworkingSockets_GetConnectionRealTimeStatus";
GetDetailedConnectionStatus :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection, pszBuf: *char, cbBuf: s32) -> s32 #foreign steam "SteamAPI_ISteamNetworkingSockets_GetDetailedConnectionStatus";
GetListenSocketAddress :: (self: *ISteamNetworkingSockets, hSocket: HSteamListenSocket, address: *SteamNetworkingIPAddr) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_GetListenSocketAddress";
CreateSocketPair :: (self: *ISteamNetworkingSockets, pOutConnection1: *HSteamNetConnection, pOutConnection2: *HSteamNetConnection, bUseNetworkLoopback: bool, pPeerIdentity1: *SteamNetworkingIdentity, pPeerIdentity2: *SteamNetworkingIdentity) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_CreateSocketPair";
ConfigureConnectionLanes :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection, nNumLanes: s32, pLanePriorities: *s32, pLaneWeights: *uint16) -> EResult #foreign steam "SteamAPI_ISteamNetworkingSockets_ConfigureConnectionLanes";
GetIdentity :: (self: *ISteamNetworkingSockets, pIdentity: *SteamNetworkingIdentity) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_GetIdentity";
InitAuthentication :: (self: *ISteamNetworkingSockets) -> ESteamNetworkingAvailability #foreign steam "SteamAPI_ISteamNetworkingSockets_InitAuthentication";
GetAuthenticationStatus :: (self: *ISteamNetworkingSockets, pDetails: *SteamNetAuthenticationStatus_t) -> ESteamNetworkingAvailability #foreign steam "SteamAPI_ISteamNetworkingSockets_GetAuthenticationStatus";
CreatePollGroup :: (self: *ISteamNetworkingSockets) -> HSteamNetPollGroup #foreign steam "SteamAPI_ISteamNetworkingSockets_CreatePollGroup";
DestroyPollGroup :: (self: *ISteamNetworkingSockets, hPollGroup: HSteamNetPollGroup) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_DestroyPollGroup";
SetConnectionPollGroup :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection, hPollGroup: HSteamNetPollGroup) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_SetConnectionPollGroup";
ReceiveMessagesOnPollGroup :: (self: *ISteamNetworkingSockets, hPollGroup: HSteamNetPollGroup, ppOutMessages: **SteamNetworkingMessage_t, nMaxMessages: s32) -> s32 #foreign steam "SteamAPI_ISteamNetworkingSockets_ReceiveMessagesOnPollGroup";
ReceivedRelayAuthTicket :: (self: *ISteamNetworkingSockets, pvTicket: *void, cbTicket: s32, pOutParsedTicket: *SteamDatagramRelayAuthTicket) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_ReceivedRelayAuthTicket";
FindRelayAuthTicketForServer :: (self: *ISteamNetworkingSockets, identityGameServer: *SteamNetworkingIdentity, nRemoteVirtualPort: s32, pOutParsedTicket: *SteamDatagramRelayAuthTicket) -> s32 #foreign steam "SteamAPI_ISteamNetworkingSockets_FindRelayAuthTicketForServer";
ConnectToHostedDedicatedServer :: (self: *ISteamNetworkingSockets, identityTarget: *SteamNetworkingIdentity, nRemoteVirtualPort: s32, nOptions: s32, pOptions: *SteamNetworkingConfigValue_t) -> HSteamNetConnection #foreign steam "SteamAPI_ISteamNetworkingSockets_ConnectToHostedDedicatedServer";
GetHostedDedicatedServerPort :: (self: *ISteamNetworkingSockets) -> uint16 #foreign steam "SteamAPI_ISteamNetworkingSockets_GetHostedDedicatedServerPort";
GetHostedDedicatedServerPOPID :: (self: *ISteamNetworkingSockets) -> SteamNetworkingPOPID #foreign steam "SteamAPI_ISteamNetworkingSockets_GetHostedDedicatedServerPOPID";
GetHostedDedicatedServerAddress :: (self: *ISteamNetworkingSockets, pRouting: *SteamDatagramHostedAddress) -> EResult #foreign steam "SteamAPI_ISteamNetworkingSockets_GetHostedDedicatedServerAddress";
CreateHostedDedicatedServerListenSocket :: (self: *ISteamNetworkingSockets, nLocalVirtualPort: s32, nOptions: s32, pOptions: *SteamNetworkingConfigValue_t) -> HSteamListenSocket #foreign steam "SteamAPI_ISteamNetworkingSockets_CreateHostedDedicatedServerListenSocket";
GetGameCoordinatorServerLogin :: (self: *ISteamNetworkingSockets, pLoginInfo: *SteamDatagramGameCoordinatorServerLogin, pcbSignedBlob: *s32, pBlob: *void) -> EResult #foreign steam "SteamAPI_ISteamNetworkingSockets_GetGameCoordinatorServerLogin";
ConnectP2PCustomSignaling :: (self: *ISteamNetworkingSockets, pSignaling: *ISteamNetworkingConnectionSignaling, pPeerIdentity: *SteamNetworkingIdentity, nRemoteVirtualPort: s32, nOptions: s32, pOptions: *SteamNetworkingConfigValue_t) -> HSteamNetConnection #foreign steam "SteamAPI_ISteamNetworkingSockets_ConnectP2PCustomSignaling";
ReceivedP2PCustomSignal :: (self: *ISteamNetworkingSockets, pMsg: *void, cbMsg: s32, pContext: *ISteamNetworkingSignalingRecvContext) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_ReceivedP2PCustomSignal";
GetCertificateRequest :: (self: *ISteamNetworkingSockets, pcbBlob: *s32, pBlob: *void, errMsg: *SteamNetworkingErrMsg) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_GetCertificateRequest";
SetCertificate :: (self: *ISteamNetworkingSockets, pCertificate: *void, cbCertificate: s32, errMsg: *SteamNetworkingErrMsg) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_SetCertificate";
ResetIdentity :: (self: *ISteamNetworkingSockets, pIdentity: *SteamNetworkingIdentity) #foreign steam "SteamAPI_ISteamNetworkingSockets_ResetIdentity";
RunCallbacks :: (self: *ISteamNetworkingSockets) #foreign steam "SteamAPI_ISteamNetworkingSockets_RunCallbacks";
BeginAsyncRequestFakeIP :: (self: *ISteamNetworkingSockets, nNumPorts: s32) -> bool #foreign steam "SteamAPI_ISteamNetworkingSockets_BeginAsyncRequestFakeIP";
GetFakeIP :: (self: *ISteamNetworkingSockets, idxFirstPort: s32, pInfo: *SteamNetworkingFakeIPResult_t) #foreign steam "SteamAPI_ISteamNetworkingSockets_GetFakeIP";
CreateListenSocketP2PFakeIP :: (self: *ISteamNetworkingSockets, idxFakePort: s32, nOptions: s32, pOptions: *SteamNetworkingConfigValue_t) -> HSteamListenSocket #foreign steam "SteamAPI_ISteamNetworkingSockets_CreateListenSocketP2PFakeIP";
GetRemoteFakeIPForConnection :: (self: *ISteamNetworkingSockets, hConn: HSteamNetConnection, pOutAddr: *SteamNetworkingIPAddr) -> EResult #foreign steam "SteamAPI_ISteamNetworkingSockets_GetRemoteFakeIPForConnection";
CreateFakeUDPPort :: (self: *ISteamNetworkingSockets, idxFakeServerPort: s32) -> *ISteamNetworkingFakeUDPPort #foreign steam "SteamAPI_ISteamNetworkingSockets_CreateFakeUDPPort";

// ISteamNetworkingUtils
SteamNetworkingUtils :: () -> *ISteamNetworkingUtils #foreign steam "SteamAPI_SteamNetworkingUtils_SteamAPI_v004";
AllocateMessage :: (self: *ISteamNetworkingUtils, cbAllocateBuffer: s32) -> *SteamNetworkingMessage_t #foreign steam "SteamAPI_ISteamNetworkingUtils_AllocateMessage";
InitRelayNetworkAccess :: (self: *ISteamNetworkingUtils) #foreign steam "SteamAPI_ISteamNetworkingUtils_InitRelayNetworkAccess";
GetRelayNetworkStatus :: (self: *ISteamNetworkingUtils, pDetails: *SteamRelayNetworkStatus_t) -> ESteamNetworkingAvailability #foreign steam "SteamAPI_ISteamNetworkingUtils_GetRelayNetworkStatus";
GetLocalPingLocation :: (self: *ISteamNetworkingUtils, result: *SteamNetworkPingLocation_t) -> float #foreign steam "SteamAPI_ISteamNetworkingUtils_GetLocalPingLocation";
EstimatePingTimeBetweenTwoLocations :: (self: *ISteamNetworkingUtils, location1: *SteamNetworkPingLocation_t, location2: *SteamNetworkPingLocation_t) -> s32 #foreign steam "SteamAPI_ISteamNetworkingUtils_EstimatePingTimeBetweenTwoLocations";
EstimatePingTimeFromLocalHost :: (self: *ISteamNetworkingUtils, remoteLocation: *SteamNetworkPingLocation_t) -> s32 #foreign steam "SteamAPI_ISteamNetworkingUtils_EstimatePingTimeFromLocalHost";
ConvertPingLocationToString :: (self: *ISteamNetworkingUtils, location: *SteamNetworkPingLocation_t, pszBuf: *char, cchBufSize: s32) #foreign steam "SteamAPI_ISteamNetworkingUtils_ConvertPingLocationToString";
ParsePingLocationString :: (self: *ISteamNetworkingUtils, pszString: *char, result: *SteamNetworkPingLocation_t) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_ParsePingLocationString";
CheckPingDataUpToDate :: (self: *ISteamNetworkingUtils, flMaxAgeSeconds: float) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_CheckPingDataUpToDate";
GetPingToDataCenter :: (self: *ISteamNetworkingUtils, popID: SteamNetworkingPOPID, pViaRelayPoP: *SteamNetworkingPOPID) -> s32 #foreign steam "SteamAPI_ISteamNetworkingUtils_GetPingToDataCenter";
GetDirectPingToPOP :: (self: *ISteamNetworkingUtils, popID: SteamNetworkingPOPID) -> s32 #foreign steam "SteamAPI_ISteamNetworkingUtils_GetDirectPingToPOP";
GetPOPCount :: (self: *ISteamNetworkingUtils) -> s32 #foreign steam "SteamAPI_ISteamNetworkingUtils_GetPOPCount";
GetPOPList :: (self: *ISteamNetworkingUtils, list: *SteamNetworkingPOPID, nListSz: s32) -> s32 #foreign steam "SteamAPI_ISteamNetworkingUtils_GetPOPList";
GetLocalTimestamp :: (self: *ISteamNetworkingUtils) -> SteamNetworkingMicroseconds #foreign steam "SteamAPI_ISteamNetworkingUtils_GetLocalTimestamp";
SetDebugOutputFunction :: (self: *ISteamNetworkingUtils, eDetailLevel: ESteamNetworkingSocketsDebugOutputType, pfnFunc: FSteamNetworkingSocketsDebugOutput) #foreign steam "SteamAPI_ISteamNetworkingUtils_SetDebugOutputFunction";
IsFakeIPv4 :: (self: *ISteamNetworkingUtils, nIPv4: uint32) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_IsFakeIPv4";
GetIPv4FakeIPType :: (self: *ISteamNetworkingUtils, nIPv4: uint32) -> ESteamNetworkingFakeIPType #foreign steam "SteamAPI_ISteamNetworkingUtils_GetIPv4FakeIPType";
GetRealIdentityForFakeIP :: (self: *ISteamNetworkingUtils, fakeIP: *SteamNetworkingIPAddr, pOutRealIdentity: *SteamNetworkingIdentity) -> EResult #foreign steam "SteamAPI_ISteamNetworkingUtils_GetRealIdentityForFakeIP";
SetGlobalConfigValueInt32 :: (self: *ISteamNetworkingUtils, eValue: ESteamNetworkingConfigValue, val: int32) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalConfigValueInt32";
SetGlobalConfigValueFloat :: (self: *ISteamNetworkingUtils, eValue: ESteamNetworkingConfigValue, val: float) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalConfigValueFloat";
SetGlobalConfigValueString :: (self: *ISteamNetworkingUtils, eValue: ESteamNetworkingConfigValue, val: *char) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalConfigValueString";
SetGlobalConfigValuePtr :: (self: *ISteamNetworkingUtils, eValue: ESteamNetworkingConfigValue, val: *void) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalConfigValuePtr";
SetConnectionConfigValueInt32 :: (self: *ISteamNetworkingUtils, hConn: HSteamNetConnection, eValue: ESteamNetworkingConfigValue, val: int32) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetConnectionConfigValueInt32";
SetConnectionConfigValueFloat :: (self: *ISteamNetworkingUtils, hConn: HSteamNetConnection, eValue: ESteamNetworkingConfigValue, val: float) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetConnectionConfigValueFloat";
SetConnectionConfigValueString :: (self: *ISteamNetworkingUtils, hConn: HSteamNetConnection, eValue: ESteamNetworkingConfigValue, val: *char) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetConnectionConfigValueString";
SetGlobalCallback_SteamNetConnectionStatusChanged :: (self: *ISteamNetworkingUtils, fnCallback: FnSteamNetConnectionStatusChanged) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_SteamNetConnectionStatusChanged";
SetGlobalCallback_SteamNetAuthenticationStatusChanged :: (self: *ISteamNetworkingUtils, fnCallback: FnSteamNetAuthenticationStatusChanged) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_SteamNetAuthenticationStatusChanged";
SetGlobalCallback_SteamRelayNetworkStatusChanged :: (self: *ISteamNetworkingUtils, fnCallback: FnSteamRelayNetworkStatusChanged) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_SteamRelayNetworkStatusChanged";
SetGlobalCallback_FakeIPResult :: (self: *ISteamNetworkingUtils, fnCallback: FnSteamNetworkingFakeIPResult) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_FakeIPResult";
SetGlobalCallback_MessagesSessionRequest :: (self: *ISteamNetworkingUtils, fnCallback: FnSteamNetworkingMessagesSessionRequest) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_MessagesSessionRequest";
SetGlobalCallback_MessagesSessionFailed :: (self: *ISteamNetworkingUtils, fnCallback: FnSteamNetworkingMessagesSessionFailed) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetGlobalCallback_MessagesSessionFailed";
SetConfigValue :: (self: *ISteamNetworkingUtils, eValue: ESteamNetworkingConfigValue, eScopeType: ESteamNetworkingConfigScope, scopeObj: intptr_t, eDataType: ESteamNetworkingConfigDataType, pArg: *void) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetConfigValue";
SetConfigValueStruct :: (self: *ISteamNetworkingUtils, opt: *SteamNetworkingConfigValue_t, eScopeType: ESteamNetworkingConfigScope, scopeObj: intptr_t) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SetConfigValueStruct";
GetConfigValue :: (self: *ISteamNetworkingUtils, eValue: ESteamNetworkingConfigValue, eScopeType: ESteamNetworkingConfigScope, scopeObj: intptr_t, pOutDataType: *ESteamNetworkingConfigDataType, pResult: *void, cbResult: *size_t) -> ESteamNetworkingGetConfigValueResult #foreign steam "SteamAPI_ISteamNetworkingUtils_GetConfigValue";
GetConfigValueInfo :: (self: *ISteamNetworkingUtils, eValue: ESteamNetworkingConfigValue, pOutDataType: *ESteamNetworkingConfigDataType, pOutScope: *ESteamNetworkingConfigScope) -> *char #foreign steam "SteamAPI_ISteamNetworkingUtils_GetConfigValueInfo";
IterateGenericEditableConfigValues :: (self: *ISteamNetworkingUtils, eCurrent: ESteamNetworkingConfigValue, bEnumerateDevVars: bool) -> ESteamNetworkingConfigValue #foreign steam "SteamAPI_ISteamNetworkingUtils_IterateGenericEditableConfigValues";
SteamNetworkingIPAddr_ToString :: (self: *ISteamNetworkingUtils, addr: *SteamNetworkingIPAddr, buf: *char, cbBuf: uint32, bWithPort: bool) #foreign steam "SteamAPI_ISteamNetworkingUtils_SteamNetworkingIPAddr_ToString";
SteamNetworkingIPAddr_ParseString :: (self: *ISteamNetworkingUtils, pAddr: *SteamNetworkingIPAddr, pszStr: *char) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SteamNetworkingIPAddr_ParseString";
SteamNetworkingIPAddr_GetFakeIPType :: (self: *ISteamNetworkingUtils, addr: *SteamNetworkingIPAddr) -> ESteamNetworkingFakeIPType #foreign steam "SteamAPI_ISteamNetworkingUtils_SteamNetworkingIPAddr_GetFakeIPType";
SteamNetworkingIdentity_ToString :: (self: *ISteamNetworkingUtils, identity: *SteamNetworkingIdentity, buf: *char, cbBuf: uint32) #foreign steam "SteamAPI_ISteamNetworkingUtils_SteamNetworkingIdentity_ToString";
SteamNetworkingIdentity_ParseString :: (self: *ISteamNetworkingUtils, pIdentity: *SteamNetworkingIdentity, pszStr: *char) -> bool #foreign steam "SteamAPI_ISteamNetworkingUtils_SteamNetworkingIdentity_ParseString";

// ISteamGameServer
SteamGameServer :: () -> *ISteamGameServer #foreign steam "SteamAPI_SteamGameServer_v015";
SetProduct :: (self: *ISteamGameServer, pszProduct: *char) #foreign steam "SteamAPI_ISteamGameServer_SetProduct";
SetGameDescription :: (self: *ISteamGameServer, pszGameDescription: *char) #foreign steam "SteamAPI_ISteamGameServer_SetGameDescription";
SetModDir :: (self: *ISteamGameServer, pszModDir: *char) #foreign steam "SteamAPI_ISteamGameServer_SetModDir";
SetDedicatedServer :: (self: *ISteamGameServer, bDedicated: bool) #foreign steam "SteamAPI_ISteamGameServer_SetDedicatedServer";
LogOn :: (self: *ISteamGameServer, pszToken: *char) #foreign steam "SteamAPI_ISteamGameServer_LogOn";
LogOnAnonymous :: (self: *ISteamGameServer) #foreign steam "SteamAPI_ISteamGameServer_LogOnAnonymous";
LogOff :: (self: *ISteamGameServer) #foreign steam "SteamAPI_ISteamGameServer_LogOff";
BLoggedOn :: (self: *ISteamGameServer) -> bool #foreign steam "SteamAPI_ISteamGameServer_BLoggedOn";
BSecure :: (self: *ISteamGameServer) -> bool #foreign steam "SteamAPI_ISteamGameServer_BSecure";
GetSteamID :: (self: *ISteamGameServer) -> uint64_steamid #foreign steam "SteamAPI_ISteamGameServer_GetSteamID";
WasRestartRequested :: (self: *ISteamGameServer) -> bool #foreign steam "SteamAPI_ISteamGameServer_WasRestartRequested";
SetMaxPlayerCount :: (self: *ISteamGameServer, cPlayersMax: s32) #foreign steam "SteamAPI_ISteamGameServer_SetMaxPlayerCount";
SetBotPlayerCount :: (self: *ISteamGameServer, cBotplayers: s32) #foreign steam "SteamAPI_ISteamGameServer_SetBotPlayerCount";
SetServerName :: (self: *ISteamGameServer, pszServerName: *char) #foreign steam "SteamAPI_ISteamGameServer_SetServerName";
SetMapName :: (self: *ISteamGameServer, pszMapName: *char) #foreign steam "SteamAPI_ISteamGameServer_SetMapName";
SetPasswordProtected :: (self: *ISteamGameServer, bPasswordProtected: bool) #foreign steam "SteamAPI_ISteamGameServer_SetPasswordProtected";
SetSpectatorPort :: (self: *ISteamGameServer, unSpectatorPort: uint16) #foreign steam "SteamAPI_ISteamGameServer_SetSpectatorPort";
SetSpectatorServerName :: (self: *ISteamGameServer, pszSpectatorServerName: *char) #foreign steam "SteamAPI_ISteamGameServer_SetSpectatorServerName";
ClearAllKeyValues :: (self: *ISteamGameServer) #foreign steam "SteamAPI_ISteamGameServer_ClearAllKeyValues";
SetKeyValue :: (self: *ISteamGameServer, pKey: *char, pValue: *char) #foreign steam "SteamAPI_ISteamGameServer_SetKeyValue";
SetGameTags :: (self: *ISteamGameServer, pchGameTags: *char) #foreign steam "SteamAPI_ISteamGameServer_SetGameTags";
SetGameData :: (self: *ISteamGameServer, pchGameData: *char) #foreign steam "SteamAPI_ISteamGameServer_SetGameData";
SetRegion :: (self: *ISteamGameServer, pszRegion: *char) #foreign steam "SteamAPI_ISteamGameServer_SetRegion";
SetAdvertiseServerActive :: (self: *ISteamGameServer, bActive: bool) #foreign steam "SteamAPI_ISteamGameServer_SetAdvertiseServerActive";
GetAuthSessionTicket :: (self: *ISteamGameServer, pTicket: *void, cbMaxTicket: s32, pcbTicket: *uint32, pSnid: *SteamNetworkingIdentity) -> HAuthTicket #foreign steam "SteamAPI_ISteamGameServer_GetAuthSessionTicket";
BeginAuthSession :: (self: *ISteamGameServer, pAuthTicket: *void, cbAuthTicket: s32, steamID: uint64_steamid) -> EBeginAuthSessionResult #foreign steam "SteamAPI_ISteamGameServer_BeginAuthSession";
EndAuthSession :: (self: *ISteamGameServer, steamID: uint64_steamid) #foreign steam "SteamAPI_ISteamGameServer_EndAuthSession";
CancelAuthTicket :: (self: *ISteamGameServer, hAuthTicket: HAuthTicket) #foreign steam "SteamAPI_ISteamGameServer_CancelAuthTicket";
UserHasLicenseForApp :: (self: *ISteamGameServer, steamID: uint64_steamid, appID: AppId_t) -> EUserHasLicenseForAppResult #foreign steam "SteamAPI_ISteamGameServer_UserHasLicenseForApp";
RequestUserGroupStatus :: (self: *ISteamGameServer, steamIDUser: uint64_steamid, steamIDGroup: uint64_steamid) -> bool #foreign steam "SteamAPI_ISteamGameServer_RequestUserGroupStatus";
GetGameplayStats :: (self: *ISteamGameServer) #foreign steam "SteamAPI_ISteamGameServer_GetGameplayStats";
GetServerReputation :: (self: *ISteamGameServer) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamGameServer_GetServerReputation";
GetPublicIP :: (self: *ISteamGameServer) -> SteamIPAddress_t #foreign steam "SteamAPI_ISteamGameServer_GetPublicIP";
HandleIncomingPacket :: (self: *ISteamGameServer, pData: *void, cbData: s32, srcIP: uint32, srcPort: uint16) -> bool #foreign steam "SteamAPI_ISteamGameServer_HandleIncomingPacket";
GetNextOutgoingPacket :: (self: *ISteamGameServer, pOut: *void, cbMaxOut: s32, pNetAdr: *uint32, pPort: *uint16) -> s32 #foreign steam "SteamAPI_ISteamGameServer_GetNextOutgoingPacket";
AssociateWithClan :: (self: *ISteamGameServer, steamIDClan: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamGameServer_AssociateWithClan";
ComputeNewPlayerCompatibility :: (self: *ISteamGameServer, steamIDNewPlayer: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamGameServer_ComputeNewPlayerCompatibility";
SendUserConnectAndAuthenticate_DEPRECATED :: (self: *ISteamGameServer, unIPClient: uint32, pvAuthBlob: *void, cubAuthBlobSize: uint32, pSteamIDUser: *CSteamID) -> bool #foreign steam "SteamAPI_ISteamGameServer_SendUserConnectAndAuthenticate_DEPRECATED";
CreateUnauthenticatedUserConnection :: (self: *ISteamGameServer) -> uint64_steamid #foreign steam "SteamAPI_ISteamGameServer_CreateUnauthenticatedUserConnection";
SendUserDisconnect_DEPRECATED :: (self: *ISteamGameServer, steamIDUser: uint64_steamid) #foreign steam "SteamAPI_ISteamGameServer_SendUserDisconnect_DEPRECATED";
BUpdateUserData :: (self: *ISteamGameServer, steamIDUser: uint64_steamid, pchPlayerName: *char, uScore: uint32) -> bool #foreign steam "SteamAPI_ISteamGameServer_BUpdateUserData";

// ISteamGameServerStats
SteamGameServerStats :: () -> *ISteamGameServerStats #foreign steam "SteamAPI_SteamGameServerStats_v001";
RequestUserStats :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamGameServerStats_RequestUserStats";
GetUserStatInt32 :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid, pchName: *char, pData: *int32) -> bool #foreign steam "SteamAPI_ISteamGameServerStats_GetUserStatInt32";
GetUserStatFloat :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid, pchName: *char, pData: *float) -> bool #foreign steam "SteamAPI_ISteamGameServerStats_GetUserStatFloat";
GetUserAchievement :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid, pchName: *char, pbAchieved: *bool) -> bool #foreign steam "SteamAPI_ISteamGameServerStats_GetUserAchievement";
SetUserStatInt32 :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid, pchName: *char, nData: int32) -> bool #foreign steam "SteamAPI_ISteamGameServerStats_SetUserStatInt32";
SetUserStatFloat :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid, pchName: *char, fData: float) -> bool #foreign steam "SteamAPI_ISteamGameServerStats_SetUserStatFloat";
UpdateUserAvgRateStat :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid, pchName: *char, flCountThisSession: float, dSessionLength: double) -> bool #foreign steam "SteamAPI_ISteamGameServerStats_UpdateUserAvgRateStat";
SetUserAchievement :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid, pchName: *char) -> bool #foreign steam "SteamAPI_ISteamGameServerStats_SetUserAchievement";
ClearUserAchievement :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid, pchName: *char) -> bool #foreign steam "SteamAPI_ISteamGameServerStats_ClearUserAchievement";
StoreUserStats :: (self: *ISteamGameServerStats, steamIDUser: uint64_steamid) -> SteamAPICall_t #foreign steam "SteamAPI_ISteamGameServerStats_StoreUserStats";

// ISteamNetworkingFakeUDPPort
DestroyFakeUDPPort :: (self: *ISteamNetworkingFakeUDPPort) #foreign steam "SteamAPI_ISteamNetworkingFakeUDPPort_DestroyFakeUDPPort";
SendMessageToFakeIP :: (self: *ISteamNetworkingFakeUDPPort, remoteAddress: *SteamNetworkingIPAddr, pData: *void, cbData: uint32, nSendFlags: s32) -> EResult #foreign steam "SteamAPI_ISteamNetworkingFakeUDPPort_SendMessageToFakeIP";
ReceiveMessages :: (self: *ISteamNetworkingFakeUDPPort, ppOutMessages: **SteamNetworkingMessage_t, nMaxMessages: s32) -> s32 #foreign steam "SteamAPI_ISteamNetworkingFakeUDPPort_ReceiveMessages";
ScheduleCleanup :: (self: *ISteamNetworkingFakeUDPPort, remoteAddress: *SteamNetworkingIPAddr) #foreign steam "SteamAPI_ISteamNetworkingFakeUDPPort_ScheduleCleanup";

// SteamIPAddress_t
IsSet :: (self: *SteamIPAddress_t) -> bool #foreign steam "SteamAPI_SteamIPAddress_t_IsSet";

// MatchMakingKeyValuePair_t
Construct :: (self: *MatchMakingKeyValuePair_t) #foreign steam "SteamAPI_MatchMakingKeyValuePair_t_Construct";

// servernetadr_t
Construct :: (self: *servernetadr_t) #foreign steam "SteamAPI_servernetadr_t_Construct";
Init :: (self: *servernetadr_t, ip: u32, usQueryPort: uint16, usConnectionPort: uint16) #foreign steam "SteamAPI_servernetadr_t_Init";
GetQueryPort :: (self: *servernetadr_t) -> uint16 #foreign steam "SteamAPI_servernetadr_t_GetQueryPort";
SetQueryPort :: (self: *servernetadr_t, usPort: uint16) #foreign steam "SteamAPI_servernetadr_t_SetQueryPort";
GetConnectionPort :: (self: *servernetadr_t) -> uint16 #foreign steam "SteamAPI_servernetadr_t_GetConnectionPort";
SetConnectionPort :: (self: *servernetadr_t, usPort: uint16) #foreign steam "SteamAPI_servernetadr_t_SetConnectionPort";
GetIP :: (self: *servernetadr_t) -> uint32 #foreign steam "SteamAPI_servernetadr_t_GetIP";
SetIP :: (self: *servernetadr_t, unIP: uint32) #foreign steam "SteamAPI_servernetadr_t_SetIP";
GetConnectionAddressString :: (self: *servernetadr_t) -> *char #foreign steam "SteamAPI_servernetadr_t_GetConnectionAddressString";
GetQueryAddressString :: (self: *servernetadr_t) -> *char #foreign steam "SteamAPI_servernetadr_t_GetQueryAddressString";
IsLessThan :: (self: *servernetadr_t, netadr: *servernetadr_t) -> bool #foreign steam "SteamAPI_servernetadr_t_IsLessThan";
Assign :: (self: *servernetadr_t, that: *servernetadr_t) #foreign steam "SteamAPI_servernetadr_t_Assign";
IsEqualTo :: (self: *servernetadr_t, rhs: *servernetadr_t) -> bool #foreign steam "SteamAPI_servernetadr_t_IsEqualTo";

// gameserveritem_t
Construct :: (self: *gameserveritem_t) #foreign steam "SteamAPI_gameserveritem_t_Construct";
GetName :: (self: *gameserveritem_t) -> *char #foreign steam "SteamAPI_gameserveritem_t_GetName";
SetName :: (self: *gameserveritem_t, pName: *char) #foreign steam "SteamAPI_gameserveritem_t_SetName";
IsEqualTo :: (self: *gameserveritem_t, rhs: *gameserveritem_t) -> bool #foreign steam "SteamAPI_gameserveritem_t_IsEqualTo";

// SteamNetworkingIPAddr
Clear :: (self: *SteamNetworkingIPAddr) #foreign steam "SteamAPI_SteamNetworkingIPAddr_Clear";
IsIPv6AllZeros :: (self: *SteamNetworkingIPAddr) -> bool #foreign steam "SteamAPI_SteamNetworkingIPAddr_IsIPv6AllZeros";
SetIPv6 :: (self: *SteamNetworkingIPAddr, ipv6: *uint8, nPort: uint16) #foreign steam "SteamAPI_SteamNetworkingIPAddr_SetIPv6";
SetIPv4 :: (self: *SteamNetworkingIPAddr, nIP: uint32, nPort: uint16) #foreign steam "SteamAPI_SteamNetworkingIPAddr_SetIPv4";
IsIPv4 :: (self: *SteamNetworkingIPAddr) -> bool #foreign steam "SteamAPI_SteamNetworkingIPAddr_IsIPv4";
GetIPv4 :: (self: *SteamNetworkingIPAddr) -> uint32 #foreign steam "SteamAPI_SteamNetworkingIPAddr_GetIPv4";
SetIPv6LocalHost :: (self: *SteamNetworkingIPAddr, nPort: uint16) #foreign steam "SteamAPI_SteamNetworkingIPAddr_SetIPv6LocalHost";
IsLocalHost :: (self: *SteamNetworkingIPAddr) -> bool #foreign steam "SteamAPI_SteamNetworkingIPAddr_IsLocalHost";
ToString :: (self: *SteamNetworkingIPAddr, buf: *char, cbBuf: uint32, bWithPort: bool) #foreign steam "SteamAPI_SteamNetworkingIPAddr_ToString";
ParseString :: (self: *SteamNetworkingIPAddr, pszStr: *char) -> bool #foreign steam "SteamAPI_SteamNetworkingIPAddr_ParseString";
IsEqualTo :: (self: *SteamNetworkingIPAddr, x: *SteamNetworkingIPAddr) -> bool #foreign steam "SteamAPI_SteamNetworkingIPAddr_IsEqualTo";
GetFakeIPType :: (self: *SteamNetworkingIPAddr) -> ESteamNetworkingFakeIPType #foreign steam "SteamAPI_SteamNetworkingIPAddr_GetFakeIPType";
IsFakeIP :: (self: *SteamNetworkingIPAddr) -> bool #foreign steam "SteamAPI_SteamNetworkingIPAddr_IsFakeIP";

// SteamNetworkingIdentity
Clear :: (self: *SteamNetworkingIdentity) #foreign steam "SteamAPI_SteamNetworkingIdentity_Clear";
IsInvalid :: (self: *SteamNetworkingIdentity) -> bool #foreign steam "SteamAPI_SteamNetworkingIdentity_IsInvalid";
SetSteamID :: (self: *SteamNetworkingIdentity, steamID: uint64_steamid) #foreign steam "SteamAPI_SteamNetworkingIdentity_SetSteamID";
GetSteamID :: (self: *SteamNetworkingIdentity) -> uint64_steamid #foreign steam "SteamAPI_SteamNetworkingIdentity_GetSteamID";
SetSteamID64 :: (self: *SteamNetworkingIdentity, steamID: uint64) #foreign steam "SteamAPI_SteamNetworkingIdentity_SetSteamID64";
GetSteamID64 :: (self: *SteamNetworkingIdentity) -> uint64 #foreign steam "SteamAPI_SteamNetworkingIdentity_GetSteamID64";
SetXboxPairwiseID :: (self: *SteamNetworkingIdentity, pszString: *char) -> bool #foreign steam "SteamAPI_SteamNetworkingIdentity_SetXboxPairwiseID";
GetXboxPairwiseID :: (self: *SteamNetworkingIdentity) -> *char #foreign steam "SteamAPI_SteamNetworkingIdentity_GetXboxPairwiseID";
SetPSNID :: (self: *SteamNetworkingIdentity, id: uint64) #foreign steam "SteamAPI_SteamNetworkingIdentity_SetPSNID";
GetPSNID :: (self: *SteamNetworkingIdentity) -> uint64 #foreign steam "SteamAPI_SteamNetworkingIdentity_GetPSNID";
SetIPAddr :: (self: *SteamNetworkingIdentity, addr: *SteamNetworkingIPAddr) #foreign steam "SteamAPI_SteamNetworkingIdentity_SetIPAddr";
GetIPAddr :: (self: *SteamNetworkingIdentity) -> *SteamNetworkingIPAddr #foreign steam "SteamAPI_SteamNetworkingIdentity_GetIPAddr";
SetIPv4Addr :: (self: *SteamNetworkingIdentity, nIPv4: uint32, nPort: uint16) #foreign steam "SteamAPI_SteamNetworkingIdentity_SetIPv4Addr";
GetIPv4 :: (self: *SteamNetworkingIdentity) -> uint32 #foreign steam "SteamAPI_SteamNetworkingIdentity_GetIPv4";
GetFakeIPType :: (self: *SteamNetworkingIdentity) -> ESteamNetworkingFakeIPType #foreign steam "SteamAPI_SteamNetworkingIdentity_GetFakeIPType";
IsFakeIP :: (self: *SteamNetworkingIdentity) -> bool #foreign steam "SteamAPI_SteamNetworkingIdentity_IsFakeIP";
SetLocalHost :: (self: *SteamNetworkingIdentity) #foreign steam "SteamAPI_SteamNetworkingIdentity_SetLocalHost";
IsLocalHost :: (self: *SteamNetworkingIdentity) -> bool #foreign steam "SteamAPI_SteamNetworkingIdentity_IsLocalHost";
SetGenericString :: (self: *SteamNetworkingIdentity, pszString: *char) -> bool #foreign steam "SteamAPI_SteamNetworkingIdentity_SetGenericString";
GetGenericString :: (self: *SteamNetworkingIdentity) -> *char #foreign steam "SteamAPI_SteamNetworkingIdentity_GetGenericString";
SetGenericBytes :: (self: *SteamNetworkingIdentity, data: *void, cbLen: uint32) -> bool #foreign steam "SteamAPI_SteamNetworkingIdentity_SetGenericBytes";
GetGenericBytes :: (self: *SteamNetworkingIdentity, cbLen: *s32) -> *uint8 #foreign steam "SteamAPI_SteamNetworkingIdentity_GetGenericBytes";
IsEqualTo :: (self: *SteamNetworkingIdentity, x: *SteamNetworkingIdentity) -> bool #foreign steam "SteamAPI_SteamNetworkingIdentity_IsEqualTo";
ToString :: (self: *SteamNetworkingIdentity, buf: *char, cbBuf: uint32) #foreign steam "SteamAPI_SteamNetworkingIdentity_ToString";
ParseString :: (self: *SteamNetworkingIdentity, pszStr: *char) -> bool #foreign steam "SteamAPI_SteamNetworkingIdentity_ParseString";

// SteamNetworkingMessage_t
Release :: (self: *SteamNetworkingMessage_t) #foreign steam "SteamAPI_SteamNetworkingMessage_t_Release";

// SteamNetworkingConfigValue_t
SetInt32 :: (self: *SteamNetworkingConfigValue_t, eVal: ESteamNetworkingConfigValue, data: int32_t) #foreign steam "SteamAPI_SteamNetworkingConfigValue_t_SetInt32";
SetInt64 :: (self: *SteamNetworkingConfigValue_t, eVal: ESteamNetworkingConfigValue, data: int64_t) #foreign steam "SteamAPI_SteamNetworkingConfigValue_t_SetInt64";
SetFloat :: (self: *SteamNetworkingConfigValue_t, eVal: ESteamNetworkingConfigValue, data: float) #foreign steam "SteamAPI_SteamNetworkingConfigValue_t_SetFloat";
SetPtr :: (self: *SteamNetworkingConfigValue_t, eVal: ESteamNetworkingConfigValue, data: *void) #foreign steam "SteamAPI_SteamNetworkingConfigValue_t_SetPtr";
SetString :: (self: *SteamNetworkingConfigValue_t, eVal: ESteamNetworkingConfigValue, data: *char) #foreign steam "SteamAPI_SteamNetworkingConfigValue_t_SetString";

// SteamDatagramHostedAddress
Clear :: (self: *SteamDatagramHostedAddress) #foreign steam "SteamAPI_SteamDatagramHostedAddress_Clear";
GetPopID :: (self: *SteamDatagramHostedAddress) -> SteamNetworkingPOPID #foreign steam "SteamAPI_SteamDatagramHostedAddress_GetPopID";
SetDevAddress :: (self: *SteamDatagramHostedAddress, nIP: uint32, nPort: uint16, popid: SteamNetworkingPOPID) #foreign steam "SteamAPI_SteamDatagramHostedAddress_SetDevAddress";


uint64_steamid :: uint64; // Used when passing or returning CSteamID
uint64_gameid :: uint64; // Used when passing or return CGameID

EFailureType :: enum s32 {
    k_EFailureFlushedCallbackQueue :: 0;
    k_EFailurePipeFail :: 1;
}

SteamServersConnected_t :: struct {
    k_iCallback : s32 : 101;
    _padding : u8;
}

SteamServerConnectFailure_t :: struct {
    k_iCallback : s32 : 102;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_bStillRetrying : bool;
        StillRetrying : bool;
    }
}

SteamServersDisconnected_t :: struct {
    k_iCallback : s32 : 103;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

ClientGameServerDeny_t :: struct {
    k_iCallback : s32 : 113;
    union {
        m_uAppID : uint32;
        AppID : uint32;
    }
    union {
        m_unGameServerIP : uint32;
        GameServerIP : uint32;
    }
    union {
        m_usGameServerPort : uint16;
        GameServerPort : uint16;
    }
    union {
        m_bSecure : uint16;
        Secure : uint16;
    }
    union {
        m_uReason : uint32;
        Reason : uint32;
    }
}

IPCFailure_t :: struct {
    k_iCallback : s32 : 117;
    union {
        m_eFailureType : uint8;
        FailureType : uint8;
    }
}

LicensesUpdated_t :: struct {
    k_iCallback : s32 : 125;
    _padding : u8;
}

ValidateAuthTicketResponse_t :: struct {
    k_iCallback : s32 : 143;
    union {
        m_SteamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_eAuthSessionResponse : EAuthSessionResponse;
        AuthSessionResponse : EAuthSessionResponse;
    }
    union {
        m_OwnerSteamID : CSteamID #align 1;
        OwnerSteamID : CSteamID #align 1;
    }
}

MicroTxnAuthorizationResponse_t :: struct {
    k_iCallback : s32 : 152;
    union {
        m_unAppID : uint32;
        AppID : uint32;
    }
    union {
        m_ulOrderID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        OrderID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bAuthorized : uint8;
        Authorized : uint8;
    }
}

EncryptedAppTicketResponse_t :: struct {
    k_iCallback : s32 : 154;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

GetAuthSessionTicketResponse_t :: struct {
    k_iCallback : s32 : 163;
    union {
        m_hAuthTicket : HAuthTicket;
        AuthTicket : HAuthTicket;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

GameWebCallback_t :: struct {
    k_iCallback : s32 : 164;
    union {
        m_szURL : [256]char;
        URL : [256]char;
    }
}

StoreAuthURLResponse_t :: struct {
    k_iCallback : s32 : 165;
    union {
        m_szURL : [512]char;
        URL : [512]char;
    }
}

MarketEligibilityResponse_t :: struct {
    k_iCallback : s32 : 166;
    union {
        m_bAllowed : bool;
        Allowed : bool;
    }
    union {
        m_eNotAllowedReason : EMarketNotAllowedReasonFlags;
        NotAllowedReason : EMarketNotAllowedReasonFlags;
    }
    union {
        m_rtAllowedAtTime : RTime32;
        AllowedAtTime : RTime32;
    }
    union {
        m_cdaySteamGuardRequiredDays : s32;
        CdaySteamGuardRequiredDays : s32;
    }
    union {
        m_cdayNewDeviceCooldown : s32;
        CdayNewDeviceCooldown : s32;
    }
}

DurationControl_t :: struct {
    k_iCallback : s32 : 167;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    m_appid : AppId_t;
    union {
        m_bApplicable : bool;
        Applicable : bool;
    }
    union {
        m_csecsLast5h : int32;
        CsecsLast5h : int32;
    }
    m_progress : EDurationControlProgress;
    m_notification : EDurationControlNotification;
    union {
        m_csecsToday : int32;
        CsecsToday : int32;
    }
    union {
        m_csecsRemaining : int32;
        CsecsRemaining : int32;
    }
}

GetTicketForWebApiResponse_t :: struct {
    k_iCallback : s32 : 168;
    union {
        m_hAuthTicket : HAuthTicket;
        AuthTicket : HAuthTicket;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_cubTicket : s32;
        Ticket : s32;
    }
    union {
        m_rgubTicket : [2560]uint8;
        RgubTicket : [2560]uint8;
    }
}

PersonaStateChange_t :: struct {
    k_iCallback : s32 : 304;
    union {
        m_ulSteamID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nChangeFlags : s32;
        ChangeFlags : s32;
    }
}

GameOverlayActivated_t :: struct {
    k_iCallback : s32 : 331;
    union {
        m_bActive : uint8;
        Active : uint8;
    }
    union {
        m_bUserInitiated : bool;
        UserInitiated : bool;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
    union {
        m_dwOverlayPID : uint32;
        OverlayPID : uint32;
    }
}

GameServerChangeRequested_t :: struct {
    k_iCallback : s32 : 332;
    union {
        m_rgchServer : [64]char;
        RgchServer : [64]char;
    }
    union {
        m_rgchPassword : [64]char;
        RgchPassword : [64]char;
    }
}

GameLobbyJoinRequested_t :: struct {
    k_iCallback : s32 : 333;
    union {
        m_steamIDLobby : CSteamID #align 1;
        SteamIDLobby : CSteamID #align 1;
    }
    union {
        m_steamIDFriend : CSteamID #align 1;
        SteamIDFriend : CSteamID #align 1;
    }
}

AvatarImageLoaded_t :: struct {
    k_iCallback : s32 : 334;
    union {
        m_steamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_iImage : s32;
        Image : s32;
    }
    union {
        m_iWide : s32;
        Wide : s32;
    }
    union {
        m_iTall : s32;
        Tall : s32;
    }
}

ClanOfficerListResponse_t :: struct {
    k_iCallback : s32 : 335;
    union {
        m_steamIDClan : CSteamID #align 1;
        SteamIDClan : CSteamID #align 1;
    }
    union {
        m_cOfficers : s32;
        Officers : s32;
    }
    union {
        m_bSuccess : uint8;
        Success : uint8;
    }
}

FriendRichPresenceUpdate_t :: struct {
    k_iCallback : s32 : 336;
    union {
        m_steamIDFriend : CSteamID #align 1;
        SteamIDFriend : CSteamID #align 1;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
}

GameRichPresenceJoinRequested_t :: struct {
    k_iCallback : s32 : 337;
    union {
        m_steamIDFriend : CSteamID #align 1;
        SteamIDFriend : CSteamID #align 1;
    }
    union {
        m_rgchConnect : [256]char;
        RgchConnect : [256]char;
    }
}

GameConnectedClanChatMsg_t :: struct {
    k_iCallback : s32 : 338;
    union {
        m_steamIDClanChat : CSteamID #align 1;
        SteamIDClanChat : CSteamID #align 1;
    }
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
    union {
        m_iMessageID : s32;
        MessageID : s32;
    }
}

GameConnectedChatJoin_t :: struct {
    k_iCallback : s32 : 339;
    union {
        m_steamIDClanChat : CSteamID #align 1;
        SteamIDClanChat : CSteamID #align 1;
    }
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
}

GameConnectedChatLeave_t :: struct {
    k_iCallback : s32 : 340;
    union {
        m_steamIDClanChat : CSteamID #align 1;
        SteamIDClanChat : CSteamID #align 1;
    }
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
    union {
        m_bKicked : bool;
        Kicked : bool;
    }
    union {
        m_bDropped : bool;
        Dropped : bool;
    }
}

DownloadClanActivityCountsResult_t :: struct {
    k_iCallback : s32 : 341;
    union {
        m_bSuccess : bool;
        Success : bool;
    }
}

JoinClanChatRoomCompletionResult_t :: struct {
    k_iCallback : s32 : 342;
    union {
        m_steamIDClanChat : CSteamID #align 1;
        SteamIDClanChat : CSteamID #align 1;
    }
    union {
        m_eChatRoomEnterResponse : EChatRoomEnterResponse;
        ChatRoomEnterResponse : EChatRoomEnterResponse;
    }
}

GameConnectedFriendChatMsg_t :: struct {
    k_iCallback : s32 : 343;
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
    union {
        m_iMessageID : s32;
        MessageID : s32;
    }
}

FriendsGetFollowerCount_t :: struct {
    k_iCallback : s32 : 344;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_steamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_nCount : s32;
        Count : s32;
    }
}

FriendsIsFollowing_t :: struct {
    k_iCallback : s32 : 345;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_steamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_bIsFollowing : bool;
        IsFollowing : bool;
    }
}

FriendsEnumerateFollowingList_t :: struct {
    k_iCallback : s32 : 346;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_rgSteamID : [50]CSteamID #align 1;
        SteamID : [50]CSteamID #align 1;
    }
    union {
        m_nResultsReturned : int32;
        ResultsReturned : int32;
    }
    union {
        m_nTotalResultCount : int32;
        TotalResultCount : int32;
    }
}

UnreadChatMessagesChanged_t :: struct {
    k_iCallback : s32 : 348;
    _padding : u8;
}

OverlayBrowserProtocolNavigation_t :: struct {
    k_iCallback : s32 : 349;
    rgchURI : [1024]char;
}

EquippedProfileItemsChanged_t :: struct {
    k_iCallback : s32 : 350;
    union {
        m_steamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
}

EquippedProfileItems_t :: struct {
    k_iCallback : s32 : 351;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_steamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_bHasAnimatedAvatar : bool;
        HasAnimatedAvatar : bool;
    }
    union {
        m_bHasAvatarFrame : bool;
        HasAvatarFrame : bool;
    }
    union {
        m_bHasProfileModifier : bool;
        HasProfileModifier : bool;
    }
    union {
        m_bHasProfileBackground : bool;
        HasProfileBackground : bool;
    }
    union {
        m_bHasMiniProfileBackground : bool;
        HasMiniProfileBackground : bool;
    }
    union {
        m_bFromCache : bool;
        FromCache : bool;
    }
}

IPCountry_t :: struct {
    k_iCallback : s32 : 701;
    _padding : u8;
}

LowBatteryPower_t :: struct {
    k_iCallback : s32 : 702;
    union {
        m_nMinutesBatteryLeft : uint8;
        MinutesBatteryLeft : uint8;
    }
}

SteamAPICallCompleted_t :: struct {
    k_iCallback : s32 : 703;
    union {
        m_hAsyncCall : SteamAPICall_t #align STEAM_CALLBACK_ALIGNMENT;
        AsyncCall : SteamAPICall_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_iCallback : s32;
        Callback : s32;
    }
    union {
        m_cubParam : uint32;
        Param : uint32;
    }
}

SteamShutdown_t :: struct {
    k_iCallback : s32 : 704;
    _padding : u8;
}

CheckFileSignature_t :: struct {
    k_iCallback : s32 : 705;
    union {
        m_eCheckFileSignature : ECheckFileSignature;
        CheckFileSignature : ECheckFileSignature;
    }
}

GamepadTextInputDismissed_t :: struct {
    k_iCallback : s32 : 714;
    union {
        m_bSubmitted : bool;
        Submitted : bool;
    }
    union {
        m_unSubmittedText : uint32;
        SubmittedText : uint32;
    }
    union {
        m_unAppID : AppId_t;
        AppID : AppId_t;
    }
}

AppResumingFromSuspend_t :: struct {
    k_iCallback : s32 : 736;
    _padding : u8;
}

FloatingGamepadTextInputDismissed_t :: struct {
    k_iCallback : s32 : 738;
    _padding : u8;
}

FilterTextDictionaryChanged_t :: struct {
    k_iCallback : s32 : 739;
    union {
        m_eLanguage : s32;
        Language : s32;
    }
}

FavoritesListChanged_t :: struct {
    k_iCallback : s32 : 502;
    union {
        m_nIP : uint32;
        IP : uint32;
    }
    union {
        m_nQueryPort : uint32;
        QueryPort : uint32;
    }
    union {
        m_nConnPort : uint32;
        ConnPort : uint32;
    }
    union {
        m_nAppID : uint32;
        AppID : uint32;
    }
    union {
        m_nFlags : uint32;
        Flags : uint32;
    }
    union {
        m_bAdd : bool;
        Add : bool;
    }
    union {
        m_unAccountId : AccountID_t;
        AccountId : AccountID_t;
    }
}

LobbyInvite_t :: struct {
    k_iCallback : s32 : 503;
    union {
        m_ulSteamIDUser : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDUser : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulSteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulGameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        GameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
}

LobbyEnter_t :: struct {
    k_iCallback : s32 : 504;
    union {
        m_ulSteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_rgfChatPermissions : uint32;
        ChatPermissions : uint32;
    }
    union {
        m_bLocked : bool;
        Locked : bool;
    }
    union {
        m_EChatRoomEnterResponse : uint32;
        EChatRoomEnterResponse : uint32;
    }
}

LobbyDataUpdate_t :: struct {
    k_iCallback : s32 : 505;
    union {
        m_ulSteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulSteamIDMember : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDMember : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bSuccess : uint8;
        Success : uint8;
    }
}

LobbyChatUpdate_t :: struct {
    k_iCallback : s32 : 506;
    union {
        m_ulSteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulSteamIDUserChanged : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDUserChanged : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulSteamIDMakingChange : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDMakingChange : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_rgfChatMemberStateChange : uint32;
        ChatMemberStateChange : uint32;
    }
}

LobbyChatMsg_t :: struct {
    k_iCallback : s32 : 507;
    union {
        m_ulSteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulSteamIDUser : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDUser : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eChatEntryType : uint8;
        ChatEntryType : uint8;
    }
    union {
        m_iChatID : uint32;
        ChatID : uint32;
    }
}

LobbyGameCreated_t :: struct {
    k_iCallback : s32 : 509;
    union {
        m_ulSteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulSteamIDGameServer : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDGameServer : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_unIP : uint32;
        IP : uint32;
    }
    union {
        m_usPort : uint16;
        Port : uint16;
    }
}

LobbyMatchList_t :: struct {
    k_iCallback : s32 : 510;
    union {
        m_nLobbiesMatching : uint32;
        LobbiesMatching : uint32;
    }
}

LobbyKicked_t :: struct {
    k_iCallback : s32 : 512;
    union {
        m_ulSteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulSteamIDAdmin : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDAdmin : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bKickedDueToDisconnect : uint8;
        KickedDueToDisconnect : uint8;
    }
}

LobbyCreated_t :: struct {
    k_iCallback : s32 : 513;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_ulSteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDLobby : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
}

FavoritesListAccountsUpdated_t :: struct {
    k_iCallback : s32 : 516;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

JoinPartyCallback_t :: struct {
    k_iCallback : s32 : 5301;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_ulBeaconID : PartyBeaconID_t #align STEAM_CALLBACK_ALIGNMENT;
        BeaconID : PartyBeaconID_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_SteamIDBeaconOwner : CSteamID #align 1;
        SteamIDBeaconOwner : CSteamID #align 1;
    }
    union {
        m_rgchConnectString : [256]char;
        RgchConnectString : [256]char;
    }
}

CreateBeaconCallback_t :: struct {
    k_iCallback : s32 : 5302;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_ulBeaconID : PartyBeaconID_t #align STEAM_CALLBACK_ALIGNMENT;
        BeaconID : PartyBeaconID_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

ReservationNotificationCallback_t :: struct {
    k_iCallback : s32 : 5303;
    union {
        m_ulBeaconID : PartyBeaconID_t #align STEAM_CALLBACK_ALIGNMENT;
        BeaconID : PartyBeaconID_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_steamIDJoiner : CSteamID #align 1;
        SteamIDJoiner : CSteamID #align 1;
    }
}

ChangeNumOpenSlotsCallback_t :: struct {
    k_iCallback : s32 : 5304;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

AvailableBeaconLocationsUpdated_t :: struct {
    k_iCallback : s32 : 5305;
    _padding : u8;
}

ActiveBeaconsUpdated_t :: struct {
    k_iCallback : s32 : 5306;
    _padding : u8;
}

RemoteStorageFileShareResult_t :: struct {
    k_iCallback : s32 : 1307;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_hFile : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        File : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_rgchFilename : [260]char;
        RgchFilename : [260]char;
    }
}

RemoteStoragePublishFileResult_t :: struct {
    k_iCallback : s32 : 1309;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bUserNeedsToAcceptWorkshopLegalAgreement : bool;
        UserNeedsToAcceptWorkshopLegalAgreement : bool;
    }
}

RemoteStorageDeletePublishedFileResult_t :: struct {
    k_iCallback : s32 : 1311;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

RemoteStorageEnumerateUserPublishedFilesResult_t :: struct {
    k_iCallback : s32 : 1312;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nResultsReturned : int32;
        ResultsReturned : int32;
    }
    union {
        m_nTotalResultCount : int32;
        TotalResultCount : int32;
    }
    union {
        m_rgPublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

RemoteStorageSubscribePublishedFileResult_t :: struct {
    k_iCallback : s32 : 1313;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

RemoteStorageEnumerateUserSubscribedFilesResult_t :: struct {
    k_iCallback : s32 : 1314;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nResultsReturned : int32;
        ResultsReturned : int32;
    }
    union {
        m_nTotalResultCount : int32;
        TotalResultCount : int32;
    }
    union {
        m_rgPublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_rgRTimeSubscribed : [50]uint32;
        RTimeSubscribed : [50]uint32;
    }
}

RemoteStorageUnsubscribePublishedFileResult_t :: struct {
    k_iCallback : s32 : 1315;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

RemoteStorageUpdatePublishedFileResult_t :: struct {
    k_iCallback : s32 : 1316;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bUserNeedsToAcceptWorkshopLegalAgreement : bool;
        UserNeedsToAcceptWorkshopLegalAgreement : bool;
    }
}

RemoteStorageDownloadUGCResult_t :: struct {
    k_iCallback : s32 : 1317;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_hFile : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        File : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
    union {
        m_nSizeInBytes : int32;
        SizeInBytes : int32;
    }
    union {
        m_pchFileName : [260]char;
        FileName : [260]char;
    }
    union {
        m_ulSteamIDOwner : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDOwner : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
}

RemoteStorageGetPublishedFileDetailsResult_t :: struct {
    k_iCallback : s32 : 1318;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nCreatorAppID : AppId_t;
        CreatorAppID : AppId_t;
    }
    union {
        m_nConsumerAppID : AppId_t;
        ConsumerAppID : AppId_t;
    }
    union {
        m_rgchTitle : [129]char;
        RgchTitle : [129]char;
    }
    union {
        m_rgchDescription : [8000]char;
        RgchDescription : [8000]char;
    }
    union {
        m_hFile : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        File : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_hPreviewFile : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        PreviewFile : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulSteamIDOwner : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDOwner : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_rtimeCreated : uint32;
        RtimeCreated : uint32;
    }
    union {
        m_rtimeUpdated : uint32;
        RtimeUpdated : uint32;
    }
    union {
        m_eVisibility : ERemoteStoragePublishedFileVisibility;
        Visibility : ERemoteStoragePublishedFileVisibility;
    }
    union {
        m_bBanned : bool;
        Banned : bool;
    }
    union {
        m_rgchTags : [1025]char;
        RgchTags : [1025]char;
    }
    union {
        m_bTagsTruncated : bool;
        TagsTruncated : bool;
    }
    union {
        m_pchFileName : [260]char;
        FileName : [260]char;
    }
    union {
        m_nFileSize : int32;
        FileSize : int32;
    }
    union {
        m_nPreviewFileSize : int32;
        PreviewFileSize : int32;
    }
    union {
        m_rgchURL : [256]char;
        RgchURL : [256]char;
    }
    union {
        m_eFileType : EWorkshopFileType;
        FileType : EWorkshopFileType;
    }
    union {
        m_bAcceptedForUse : bool;
        AcceptedForUse : bool;
    }
}

RemoteStorageEnumerateWorkshopFilesResult_t :: struct {
    k_iCallback : s32 : 1319;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nResultsReturned : int32;
        ResultsReturned : int32;
    }
    union {
        m_nTotalResultCount : int32;
        TotalResultCount : int32;
    }
    union {
        m_rgPublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_rgScore : [50]float;
        Score : [50]float;
    }
    union {
        m_nAppId : AppId_t;
        AppId : AppId_t;
    }
    union {
        m_unStartIndex : uint32;
        StartIndex : uint32;
    }
}

RemoteStorageGetPublishedItemVoteDetailsResult_t :: struct {
    k_iCallback : s32 : 1320;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_unPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nVotesFor : int32;
        VotesFor : int32;
    }
    union {
        m_nVotesAgainst : int32;
        VotesAgainst : int32;
    }
    union {
        m_nReports : int32;
        Reports : int32;
    }
    union {
        m_fScore : float;
        Score : float;
    }
}

RemoteStoragePublishedFileSubscribed_t :: struct {
    k_iCallback : s32 : 1321;
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
}

RemoteStoragePublishedFileUnsubscribed_t :: struct {
    k_iCallback : s32 : 1322;
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
}

RemoteStoragePublishedFileDeleted_t :: struct {
    k_iCallback : s32 : 1323;
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
}

RemoteStorageUpdateUserPublishedItemVoteResult_t :: struct {
    k_iCallback : s32 : 1324;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

RemoteStorageUserVoteDetails_t :: struct {
    k_iCallback : s32 : 1325;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eVote : EWorkshopVote;
        Vote : EWorkshopVote;
    }
}

RemoteStorageEnumerateUserSharedWorkshopFilesResult_t :: struct {
    k_iCallback : s32 : 1326;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nResultsReturned : int32;
        ResultsReturned : int32;
    }
    union {
        m_nTotalResultCount : int32;
        TotalResultCount : int32;
    }
    union {
        m_rgPublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

RemoteStorageSetUserPublishedFileActionResult_t :: struct {
    k_iCallback : s32 : 1327;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eAction : EWorkshopFileAction;
        Action : EWorkshopFileAction;
    }
}

RemoteStorageEnumeratePublishedFilesByUserActionResult_t :: struct {
    k_iCallback : s32 : 1328;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_eAction : EWorkshopFileAction;
        Action : EWorkshopFileAction;
    }
    union {
        m_nResultsReturned : int32;
        ResultsReturned : int32;
    }
    union {
        m_nTotalResultCount : int32;
        TotalResultCount : int32;
    }
    union {
        m_rgPublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : [50]PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_rgRTimeUpdated : [50]uint32;
        RTimeUpdated : [50]uint32;
    }
}

RemoteStoragePublishFileProgress_t :: struct {
    k_iCallback : s32 : 1329;
    union {
        m_dPercentFile : double #align STEAM_CALLBACK_ALIGNMENT;
        PercentFile : double #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bPreview : bool;
        Preview : bool;
    }
}

RemoteStoragePublishedFileUpdated_t :: struct {
    k_iCallback : s32 : 1330;
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
    union {
        m_ulUnused : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        Unused : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
}

RemoteStorageFileWriteAsyncComplete_t :: struct {
    k_iCallback : s32 : 1331;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

RemoteStorageFileReadAsyncComplete_t :: struct {
    k_iCallback : s32 : 1332;
    union {
        m_hFileReadAsync : SteamAPICall_t #align STEAM_CALLBACK_ALIGNMENT;
        FileReadAsync : SteamAPICall_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nOffset : uint32;
        Offset : uint32;
    }
    union {
        m_cubRead : uint32;
        Read : uint32;
    }
}

RemoteStorageLocalFileChange_t :: struct {
    k_iCallback : s32 : 1333;
    _padding : u8;
}

UserStatsReceived_t :: struct {
    k_iCallback : s32 : 1101;
    union {
        m_nGameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        GameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
}

UserStatsStored_t :: struct {
    k_iCallback : s32 : 1102;
    union {
        m_nGameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        GameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

UserAchievementStored_t :: struct {
    k_iCallback : s32 : 1103;
    union {
        m_nGameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        GameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bGroupAchievement : bool;
        GroupAchievement : bool;
    }
    union {
        m_rgchAchievementName : [128]char;
        RgchAchievementName : [128]char;
    }
    union {
        m_nCurProgress : uint32;
        CurProgress : uint32;
    }
    union {
        m_nMaxProgress : uint32;
        MaxProgress : uint32;
    }
}

LeaderboardFindResult_t :: struct {
    k_iCallback : s32 : 1104;
    union {
        m_hSteamLeaderboard : SteamLeaderboard_t #align STEAM_CALLBACK_ALIGNMENT;
        SteamLeaderboard : SteamLeaderboard_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bLeaderboardFound : uint8;
        LeaderboardFound : uint8;
    }
}

LeaderboardScoresDownloaded_t :: struct {
    k_iCallback : s32 : 1105;
    union {
        m_hSteamLeaderboard : SteamLeaderboard_t #align STEAM_CALLBACK_ALIGNMENT;
        SteamLeaderboard : SteamLeaderboard_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_hSteamLeaderboardEntries : SteamLeaderboardEntries_t #align STEAM_CALLBACK_ALIGNMENT;
        SteamLeaderboardEntries : SteamLeaderboardEntries_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_cEntryCount : s32;
        EntryCount : s32;
    }
}

LeaderboardScoreUploaded_t :: struct {
    k_iCallback : s32 : 1106;
    union {
        m_bSuccess : uint8;
        Success : uint8;
    }
    union {
        m_hSteamLeaderboard : SteamLeaderboard_t #align STEAM_CALLBACK_ALIGNMENT;
        SteamLeaderboard : SteamLeaderboard_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nScore : int32;
        Score : int32;
    }
    union {
        m_bScoreChanged : uint8;
        ScoreChanged : uint8;
    }
    union {
        m_nGlobalRankNew : s32;
        GlobalRankNew : s32;
    }
    union {
        m_nGlobalRankPrevious : s32;
        GlobalRankPrevious : s32;
    }
}

NumberOfCurrentPlayers_t :: struct {
    k_iCallback : s32 : 1107;
    union {
        m_bSuccess : uint8;
        Success : uint8;
    }
    union {
        m_cPlayers : int32;
        Players : int32;
    }
}

UserStatsUnloaded_t :: struct {
    k_iCallback : s32 : 1108;
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
}

UserAchievementIconFetched_t :: struct {
    k_iCallback : s32 : 1109;
    union {
        m_nGameID : CGameID #align 1;
        GameID : CGameID #align 1;
    }
    union {
        m_rgchAchievementName : [128]char;
        RgchAchievementName : [128]char;
    }
    union {
        m_bAchieved : bool;
        Achieved : bool;
    }
    union {
        m_nIconHandle : s32;
        IconHandle : s32;
    }
}

GlobalAchievementPercentagesReady_t :: struct {
    k_iCallback : s32 : 1110;
    union {
        m_nGameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        GameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

LeaderboardUGCSet_t :: struct {
    k_iCallback : s32 : 1111;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_hSteamLeaderboard : SteamLeaderboard_t #align STEAM_CALLBACK_ALIGNMENT;
        SteamLeaderboard : SteamLeaderboard_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

GlobalStatsReceived_t :: struct {
    k_iCallback : s32 : 1112;
    union {
        m_nGameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        GameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

DlcInstalled_t :: struct {
    k_iCallback : s32 : 1005;
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
}

NewUrlLaunchParameters_t :: struct {
    k_iCallback : s32 : 1014;
    _padding : u8;
}

AppProofOfPurchaseKeyResponse_t :: struct {
    k_iCallback : s32 : 1021;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nAppID : uint32;
        AppID : uint32;
    }
    union {
        m_cchKeyLength : uint32;
        KeyLength : uint32;
    }
    union {
        m_rgchKey : [240]char;
        RgchKey : [240]char;
    }
}

FileDetailsResult_t :: struct {
    k_iCallback : s32 : 1023;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_ulFileSize : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        FileSize : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_FileSHA : [20]uint8;
        FileSHA : [20]uint8;
    }
    union {
        m_unFlags : uint32;
        Flags : uint32;
    }
}

TimedTrialStatus_t :: struct {
    k_iCallback : s32 : 1030;
    union {
        m_unAppID : AppId_t;
        AppID : AppId_t;
    }
    union {
        m_bIsOffline : bool;
        IsOffline : bool;
    }
    union {
        m_unSecondsAllowed : uint32;
        SecondsAllowed : uint32;
    }
    union {
        m_unSecondsPlayed : uint32;
        SecondsPlayed : uint32;
    }
}

P2PSessionRequest_t :: struct {
    k_iCallback : s32 : 1202;
    union {
        m_steamIDRemote : CSteamID #align 1;
        SteamIDRemote : CSteamID #align 1;
    }
}

P2PSessionConnectFail_t :: struct {
    k_iCallback : s32 : 1203;
    union {
        m_steamIDRemote : CSteamID #align 1;
        SteamIDRemote : CSteamID #align 1;
    }
    union {
        m_eP2PSessionError : uint8;
        P2PSessionError : uint8;
    }
}

SocketStatusCallback_t :: struct {
    k_iCallback : s32 : 1201;
    union {
        m_hSocket : SNetSocket_t;
        Socket : SNetSocket_t;
    }
    union {
        m_hListenSocket : SNetListenSocket_t;
        ListenSocket : SNetListenSocket_t;
    }
    union {
        m_steamIDRemote : CSteamID #align 1;
        SteamIDRemote : CSteamID #align 1;
    }
    union {
        m_eSNetSocketState : s32;
        SNetSocketState : s32;
    }
}

ScreenshotReady_t :: struct {
    k_iCallback : s32 : 2301;
    union {
        m_hLocal : ScreenshotHandle;
        Local : ScreenshotHandle;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

ScreenshotRequested_t :: struct {
    k_iCallback : s32 : 2302;
    _padding : u8;
}

PlaybackStatusHasChanged_t :: struct {
    k_iCallback : s32 : 4001;
    _padding : u8;
}

VolumeHasChanged_t :: struct {
    k_iCallback : s32 : 4002;
    union {
        m_flNewVolume : float;
        NewVolume : float;
    }
}

HTTPRequestCompleted_t :: struct {
    k_iCallback : s32 : 2101;
    union {
        m_hRequest : HTTPRequestHandle;
        Request : HTTPRequestHandle;
    }
    union {
        m_ulContextValue : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        ContextValue : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bRequestSuccessful : bool;
        RequestSuccessful : bool;
    }
    union {
        m_eStatusCode : EHTTPStatusCode;
        StatusCode : EHTTPStatusCode;
    }
    union {
        m_unBodySize : uint32;
        BodySize : uint32;
    }
}

HTTPRequestHeadersReceived_t :: struct {
    k_iCallback : s32 : 2102;
    union {
        m_hRequest : HTTPRequestHandle;
        Request : HTTPRequestHandle;
    }
    union {
        m_ulContextValue : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        ContextValue : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
}

HTTPRequestDataReceived_t :: struct {
    k_iCallback : s32 : 2103;
    union {
        m_hRequest : HTTPRequestHandle;
        Request : HTTPRequestHandle;
    }
    union {
        m_ulContextValue : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        ContextValue : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_cOffset : uint32;
        Offset : uint32;
    }
    union {
        m_cBytesReceived : uint32;
        BytesReceived : uint32;
    }
}

SteamInputDeviceConnected_t :: struct {
    k_iCallback : s32 : 2801;
    union {
        m_ulConnectedDeviceHandle : InputHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        ConnectedDeviceHandle : InputHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

SteamInputDeviceDisconnected_t :: struct {
    k_iCallback : s32 : 2802;
    union {
        m_ulDisconnectedDeviceHandle : InputHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        DisconnectedDeviceHandle : InputHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

SteamInputConfigurationLoaded_t :: struct {
    k_iCallback : s32 : 2803;
    union {
        m_unAppID : AppId_t;
        AppID : AppId_t;
    }
    union {
        m_ulDeviceHandle : InputHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        DeviceHandle : InputHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulMappingCreator : CSteamID #align 1;
        MappingCreator : CSteamID #align 1;
    }
    union {
        m_unMajorRevision : uint32;
        MajorRevision : uint32;
    }
    union {
        m_unMinorRevision : uint32;
        MinorRevision : uint32;
    }
    union {
        m_bUsesSteamInputAPI : bool;
        UsesSteamInputAPI : bool;
    }
    union {
        m_bUsesGamepadAPI : bool;
        UsesGamepadAPI : bool;
    }
}

SteamInputGamepadSlotChange_t :: struct {
    k_iCallback : s32 : 2804;
    union {
        m_unAppID : AppId_t;
        AppID : AppId_t;
    }
    union {
        m_ulDeviceHandle : InputHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        DeviceHandle : InputHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eDeviceType : ESteamInputType;
        DeviceType : ESteamInputType;
    }
    union {
        m_nOldGamepadSlot : s32;
        OldGamepadSlot : s32;
    }
    union {
        m_nNewGamepadSlot : s32;
        NewGamepadSlot : s32;
    }
}

SteamUGCQueryCompleted_t :: struct {
    k_iCallback : s32 : 3401;
    m_handle : UGCQueryHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_unNumResultsReturned : uint32;
        NumResultsReturned : uint32;
    }
    union {
        m_unTotalMatchingResults : uint32;
        TotalMatchingResults : uint32;
    }
    union {
        m_bCachedData : bool;
        CachedData : bool;
    }
    union {
        m_rgchNextCursor : [256]char;
        RgchNextCursor : [256]char;
    }
}

SteamUGCRequestUGCDetailsResult_t :: struct {
    k_iCallback : s32 : 3402;
    m_details : SteamUGCDetails_t #align STEAM_CALLBACK_ALIGNMENT;
    union {
        m_bCachedData : bool;
        CachedData : bool;
    }
}

CreateItemResult_t :: struct {
    k_iCallback : s32 : 3403;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bUserNeedsToAcceptWorkshopLegalAgreement : bool;
        UserNeedsToAcceptWorkshopLegalAgreement : bool;
    }
}

SubmitItemUpdateResult_t :: struct {
    k_iCallback : s32 : 3404;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_bUserNeedsToAcceptWorkshopLegalAgreement : bool;
        UserNeedsToAcceptWorkshopLegalAgreement : bool;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

ItemInstalled_t :: struct {
    k_iCallback : s32 : 3405;
    union {
        m_unAppID : AppId_t;
        AppID : AppId_t;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_hLegacyContent : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        LegacyContent : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_unManifestID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        ManifestID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
}

DownloadItemResult_t :: struct {
    k_iCallback : s32 : 3406;
    union {
        m_unAppID : AppId_t;
        AppID : AppId_t;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

UserFavoriteItemsListChanged_t :: struct {
    k_iCallback : s32 : 3407;
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_bWasAddRequest : bool;
        WasAddRequest : bool;
    }
}

SetUserItemVoteResult_t :: struct {
    k_iCallback : s32 : 3408;
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_bVoteUp : bool;
        VoteUp : bool;
    }
}

GetUserItemVoteResult_t :: struct {
    k_iCallback : s32 : 3409;
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_bVotedUp : bool;
        VotedUp : bool;
    }
    union {
        m_bVotedDown : bool;
        VotedDown : bool;
    }
    union {
        m_bVoteSkipped : bool;
        VoteSkipped : bool;
    }
}

StartPlaytimeTrackingResult_t :: struct {
    k_iCallback : s32 : 3410;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

StopPlaytimeTrackingResult_t :: struct {
    k_iCallback : s32 : 3411;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

AddUGCDependencyResult_t :: struct {
    k_iCallback : s32 : 3412;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nChildPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        ChildPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

RemoveUGCDependencyResult_t :: struct {
    k_iCallback : s32 : 3413;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nChildPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        ChildPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

AddAppDependencyResult_t :: struct {
    k_iCallback : s32 : 3414;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
}

RemoveAppDependencyResult_t :: struct {
    k_iCallback : s32 : 3415;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
}

GetAppDependenciesResult_t :: struct {
    k_iCallback : s32 : 3416;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_rgAppIDs : [32]AppId_t;
        AppIDs : [32]AppId_t;
    }
    union {
        m_nNumAppDependencies : uint32;
        NumAppDependencies : uint32;
    }
    union {
        m_nTotalNumAppDependencies : uint32;
        TotalNumAppDependencies : uint32;
    }
}

DeleteItemResult_t :: struct {
    k_iCallback : s32 : 3417;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

UserSubscribedItemsListChanged_t :: struct {
    k_iCallback : s32 : 3418;
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
}

WorkshopEULAStatus_t :: struct {
    k_iCallback : s32 : 3420;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
    union {
        m_unVersion : uint32;
        Version : uint32;
    }
    union {
        m_rtAction : RTime32;
        Action : RTime32;
    }
    union {
        m_bAccepted : bool;
        Accepted : bool;
    }
    union {
        m_bNeedsAction : bool;
        NeedsAction : bool;
    }
}

HTML_BrowserReady_t :: struct {
    k_iCallback : s32 : 4501;
    unBrowserHandle : HHTMLBrowser;
}

HTML_NeedsPaint_t :: struct {
    k_iCallback : s32 : 4502;
    unBrowserHandle : HHTMLBrowser;
    pBGRA : *char #align STEAM_CALLBACK_ALIGNMENT;
    unWide : uint32;
    unTall : uint32;
    unUpdateX : uint32;
    unUpdateY : uint32;
    unUpdateWide : uint32;
    unUpdateTall : uint32;
    unScrollX : uint32;
    unScrollY : uint32;
    flPageScale : float;
    unPageSerial : uint32;
}

HTML_StartRequest_t :: struct {
    k_iCallback : s32 : 4503;
    unBrowserHandle : HHTMLBrowser;
    pchURL : *char #align STEAM_CALLBACK_ALIGNMENT;
    pchTarget : *char #align STEAM_CALLBACK_ALIGNMENT;
    pchPostData : *char #align STEAM_CALLBACK_ALIGNMENT;
    bIsRedirect : bool;
}

HTML_CloseBrowser_t :: struct {
    k_iCallback : s32 : 4504;
    unBrowserHandle : HHTMLBrowser;
}

HTML_URLChanged_t :: struct {
    k_iCallback : s32 : 4505;
    unBrowserHandle : HHTMLBrowser;
    pchURL : *char #align STEAM_CALLBACK_ALIGNMENT;
    pchPostData : *char #align STEAM_CALLBACK_ALIGNMENT;
    bIsRedirect : bool;
    pchPageTitle : *char #align STEAM_CALLBACK_ALIGNMENT;
    bNewNavigation : bool;
}

HTML_FinishedRequest_t :: struct {
    k_iCallback : s32 : 4506;
    unBrowserHandle : HHTMLBrowser;
    pchURL : *char #align STEAM_CALLBACK_ALIGNMENT;
    pchPageTitle : *char #align STEAM_CALLBACK_ALIGNMENT;
}

HTML_OpenLinkInNewTab_t :: struct {
    k_iCallback : s32 : 4507;
    unBrowserHandle : HHTMLBrowser;
    pchURL : *char #align STEAM_CALLBACK_ALIGNMENT;
}

HTML_ChangedTitle_t :: struct {
    k_iCallback : s32 : 4508;
    unBrowserHandle : HHTMLBrowser;
    pchTitle : *char #align STEAM_CALLBACK_ALIGNMENT;
}

HTML_SearchResults_t :: struct {
    k_iCallback : s32 : 4509;
    unBrowserHandle : HHTMLBrowser;
    unResults : uint32;
    unCurrentMatch : uint32;
}

HTML_CanGoBackAndForward_t :: struct {
    k_iCallback : s32 : 4510;
    unBrowserHandle : HHTMLBrowser;
    bCanGoBack : bool;
    bCanGoForward : bool;
}

HTML_HorizontalScroll_t :: struct {
    k_iCallback : s32 : 4511;
    unBrowserHandle : HHTMLBrowser;
    unScrollMax : uint32;
    unScrollCurrent : uint32;
    flPageScale : float;
    bVisible : bool;
    unPageSize : uint32;
}

HTML_VerticalScroll_t :: struct {
    k_iCallback : s32 : 4512;
    unBrowserHandle : HHTMLBrowser;
    unScrollMax : uint32;
    unScrollCurrent : uint32;
    flPageScale : float;
    bVisible : bool;
    unPageSize : uint32;
}

HTML_LinkAtPosition_t :: struct {
    k_iCallback : s32 : 4513;
    unBrowserHandle : HHTMLBrowser;
    x : uint32;
    y : uint32;
    pchURL : *char #align STEAM_CALLBACK_ALIGNMENT;
    bInput : bool;
    bLiveLink : bool;
}

HTML_JSAlert_t :: struct {
    k_iCallback : s32 : 4514;
    unBrowserHandle : HHTMLBrowser;
    pchMessage : *char #align STEAM_CALLBACK_ALIGNMENT;
}

HTML_JSConfirm_t :: struct {
    k_iCallback : s32 : 4515;
    unBrowserHandle : HHTMLBrowser;
    pchMessage : *char #align STEAM_CALLBACK_ALIGNMENT;
}

HTML_FileOpenDialog_t :: struct {
    k_iCallback : s32 : 4516;
    unBrowserHandle : HHTMLBrowser;
    pchTitle : *char #align STEAM_CALLBACK_ALIGNMENT;
    pchInitialFile : *char #align STEAM_CALLBACK_ALIGNMENT;
}

HTML_NewWindow_t :: struct {
    k_iCallback : s32 : 4521;
    unBrowserHandle : HHTMLBrowser;
    pchURL : *char #align STEAM_CALLBACK_ALIGNMENT;
    unX : uint32;
    unY : uint32;
    unWide : uint32;
    unTall : uint32;
    unNewWindow_BrowserHandle_IGNORE : HHTMLBrowser;
}

HTML_SetCursor_t :: struct {
    k_iCallback : s32 : 4522;
    unBrowserHandle : HHTMLBrowser;
    eMouseCursor : uint32;
}

HTML_StatusText_t :: struct {
    k_iCallback : s32 : 4523;
    unBrowserHandle : HHTMLBrowser;
    pchMsg : *char #align STEAM_CALLBACK_ALIGNMENT;
}

HTML_ShowToolTip_t :: struct {
    k_iCallback : s32 : 4524;
    unBrowserHandle : HHTMLBrowser;
    pchMsg : *char #align STEAM_CALLBACK_ALIGNMENT;
}

HTML_UpdateToolTip_t :: struct {
    k_iCallback : s32 : 4525;
    unBrowserHandle : HHTMLBrowser;
    pchMsg : *char #align STEAM_CALLBACK_ALIGNMENT;
}

HTML_HideToolTip_t :: struct {
    k_iCallback : s32 : 4526;
    unBrowserHandle : HHTMLBrowser;
}

HTML_BrowserRestarted_t :: struct {
    k_iCallback : s32 : 4527;
    unBrowserHandle : HHTMLBrowser;
    unOldBrowserHandle : HHTMLBrowser;
}

SteamInventoryResultReady_t :: struct {
    k_iCallback : s32 : 4700;
    m_handle : SteamInventoryResult_t;
    m_result : EResult;
}

SteamInventoryFullUpdate_t :: struct {
    k_iCallback : s32 : 4701;
    m_handle : SteamInventoryResult_t;
}

SteamInventoryDefinitionUpdate_t :: struct {
    k_iCallback : s32 : 4702;
    _padding : u8;
}

SteamInventoryEligiblePromoItemDefIDs_t :: struct {
    k_iCallback : s32 : 4703;
    m_result : EResult;
    union {
        m_steamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_numEligiblePromoItemDefs : s32;
        EligiblePromoItemDefs : s32;
    }
    union {
        m_bCachedData : bool;
        CachedData : bool;
    }
}

SteamInventoryStartPurchaseResult_t :: struct {
    k_iCallback : s32 : 4704;
    m_result : EResult;
    union {
        m_ulOrderID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        OrderID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulTransID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        TransID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
}

SteamInventoryRequestPricesResult_t :: struct {
    k_iCallback : s32 : 4705;
    m_result : EResult;
    union {
        m_rgchCurrency : [4]char;
        RgchCurrency : [4]char;
    }
}

SteamTimelineGamePhaseRecordingExists_t :: struct {
    k_iCallback : s32 : 6001;
    union {
        m_rgchPhaseID : [64]char;
        RgchPhaseID : [64]char;
    }
    union {
        m_ulRecordingMS : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        RecordingMS : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_ulLongestClipMS : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        LongestClipMS : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_unClipCount : uint32;
        ClipCount : uint32;
    }
    union {
        m_unScreenshotCount : uint32;
        ScreenshotCount : uint32;
    }
}

SteamTimelineEventRecordingExists_t :: struct {
    k_iCallback : s32 : 6002;
    union {
        m_ulEventID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        EventID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_bRecordingExists : bool;
        RecordingExists : bool;
    }
}

GetVideoURLResult_t :: struct {
    k_iCallback : s32 : 4611;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_unVideoAppID : AppId_t;
        VideoAppID : AppId_t;
    }
    union {
        m_rgchURL : [256]char;
        RgchURL : [256]char;
    }
}

GetOPFSettingsResult_t :: struct {
    k_iCallback : s32 : 4624;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_unVideoAppID : AppId_t;
        VideoAppID : AppId_t;
    }
}

BroadcastUploadStart_t :: struct {
    k_iCallback : s32 : 4604;
    union {
        m_bIsRTMP : bool;
        IsRTMP : bool;
    }
}

BroadcastUploadStop_t :: struct {
    k_iCallback : s32 : 4605;
    union {
        m_eResult : EBroadcastUploadResult;
        Result : EBroadcastUploadResult;
    }
}

SteamParentalSettingsChanged_t :: struct {
    k_iCallback : s32 : 5001;
    _padding : u8;
}

SteamRemotePlaySessionConnected_t :: struct {
    k_iCallback : s32 : 5701;
    union {
        m_unSessionID : RemotePlaySessionID_t;
        SessionID : RemotePlaySessionID_t;
    }
}

SteamRemotePlaySessionDisconnected_t :: struct {
    k_iCallback : s32 : 5702;
    union {
        m_unSessionID : RemotePlaySessionID_t;
        SessionID : RemotePlaySessionID_t;
    }
}

SteamRemotePlayTogetherGuestInvite_t :: struct {
    k_iCallback : s32 : 5703;
    union {
        m_szConnectURL : [1024]char;
        ConnectURL : [1024]char;
    }
}

SteamRemotePlaySessionAvatarLoaded_t :: struct {
    k_iCallback : s32 : 5704;
    union {
        m_unSessionID : RemotePlaySessionID_t;
        SessionID : RemotePlaySessionID_t;
    }
    union {
        m_iImage : s32;
        Image : s32;
    }
    union {
        m_iWide : s32;
        Wide : s32;
    }
    union {
        m_iTall : s32;
        Tall : s32;
    }
}

SteamNetworkingMessagesSessionRequest_t :: struct {
    k_iCallback : s32 : 1251;
    union {
        m_identityRemote : SteamNetworkingIdentity;
        IdentityRemote : SteamNetworkingIdentity;
    }
}

SteamNetworkingMessagesSessionFailed_t :: struct {
    k_iCallback : s32 : 1252;
    m_info : SteamNetConnectionInfo_t #align STEAM_CALLBACK_ALIGNMENT;
}

SteamNetConnectionStatusChangedCallback_t :: struct {
    k_iCallback : s32 : 1221;
    union {
        m_hConn : HSteamNetConnection;
        Conn : HSteamNetConnection;
    }
    m_info : SteamNetConnectionInfo_t #align STEAM_CALLBACK_ALIGNMENT;
    union {
        m_eOldState : ESteamNetworkingConnectionState;
        OldState : ESteamNetworkingConnectionState;
    }
}

SteamNetAuthenticationStatus_t :: struct {
    k_iCallback : s32 : 1222;
    union {
        m_eAvail : ESteamNetworkingAvailability;
        Avail : ESteamNetworkingAvailability;
    }
    union {
        m_debugMsg : [256]char;
        DebugMsg : [256]char;
    }
}

SteamRelayNetworkStatus_t :: struct {
    k_iCallback : s32 : 1281;
    union {
        m_eAvail : ESteamNetworkingAvailability;
        Avail : ESteamNetworkingAvailability;
    }
    union {
        m_bPingMeasurementInProgress : s32;
        PingMeasurementInProgress : s32;
    }
    union {
        m_eAvailNetworkConfig : ESteamNetworkingAvailability;
        AvailNetworkConfig : ESteamNetworkingAvailability;
    }
    union {
        m_eAvailAnyRelay : ESteamNetworkingAvailability;
        AvailAnyRelay : ESteamNetworkingAvailability;
    }
    union {
        m_debugMsg : [256]char;
        DebugMsg : [256]char;
    }
}

GSClientApprove_t :: struct {
    k_iCallback : s32 : 201;
    union {
        m_SteamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_OwnerSteamID : CSteamID #align 1;
        OwnerSteamID : CSteamID #align 1;
    }
}

GSClientDeny_t :: struct {
    k_iCallback : s32 : 202;
    union {
        m_SteamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_eDenyReason : EDenyReason;
        DenyReason : EDenyReason;
    }
    union {
        m_rgchOptionalText : [128]char;
        RgchOptionalText : [128]char;
    }
}

GSClientKick_t :: struct {
    k_iCallback : s32 : 203;
    union {
        m_SteamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_eDenyReason : EDenyReason;
        DenyReason : EDenyReason;
    }
}

GSClientAchievementStatus_t :: struct {
    k_iCallback : s32 : 206;
    union {
        m_SteamID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_pchAchievement : [128]char;
        Achievement : [128]char;
    }
    union {
        m_bUnlocked : bool;
        Unlocked : bool;
    }
}

GSPolicyResponse_t :: struct {
    k_iCallback : s32 : 115;
    union {
        m_bSecure : uint8;
        Secure : uint8;
    }
}

GSGameplayStats_t :: struct {
    k_iCallback : s32 : 207;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_nRank : int32;
        Rank : int32;
    }
    union {
        m_unTotalConnects : uint32;
        TotalConnects : uint32;
    }
    union {
        m_unTotalMinutesPlayed : uint32;
        TotalMinutesPlayed : uint32;
    }
}

GSClientGroupStatus_t :: struct {
    k_iCallback : s32 : 208;
    union {
        m_SteamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
    union {
        m_SteamIDGroup : CSteamID #align 1;
        SteamIDGroup : CSteamID #align 1;
    }
    union {
        m_bMember : bool;
        Member : bool;
    }
    union {
        m_bOfficer : bool;
        Officer : bool;
    }
}

GSReputation_t :: struct {
    k_iCallback : s32 : 209;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_unReputationScore : uint32;
        ReputationScore : uint32;
    }
    union {
        m_bBanned : bool;
        Banned : bool;
    }
    union {
        m_unBannedIP : uint32;
        BannedIP : uint32;
    }
    union {
        m_usBannedPort : uint16;
        BannedPort : uint16;
    }
    union {
        m_ulBannedGameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        BannedGameID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_unBanExpires : uint32;
        BanExpires : uint32;
    }
}

AssociateWithClanResult_t :: struct {
    k_iCallback : s32 : 210;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
}

ComputeNewPlayerCompatibilityResult_t :: struct {
    k_iCallback : s32 : 211;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_cPlayersThatDontLikeCandidate : s32;
        PlayersThatDontLikeCandidate : s32;
    }
    union {
        m_cPlayersThatCandidateDoesntLike : s32;
        PlayersThatCandidateDoesntLike : s32;
    }
    union {
        m_cClanPlayersThatDontLikeCandidate : s32;
        ClanPlayersThatDontLikeCandidate : s32;
    }
    union {
        m_SteamIDCandidate : CSteamID #align 1;
        SteamIDCandidate : CSteamID #align 1;
    }
}

GSStatsReceived_t :: struct {
    k_iCallback : s32 : 1800;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
}

GSStatsStored_t :: struct {
    k_iCallback : s32 : 1801;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
}

GSStatsUnloaded_t :: struct {
    k_iCallback : s32 : 1108;
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
}

SteamNetworkingFakeIPResult_t :: struct {
    k_iCallback : s32 : 1223;
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    m_identity : SteamNetworkingIdentity;
    union {
        m_unIP : uint32;
        IP : uint32;
    }
    union {
        m_unPorts : [8]uint16;
        Ports : [8]uint16;
    }
}

k_uAppIdInvalid : AppId_t : 0x0;
k_uDepotIdInvalid : DepotId_t : 0x0;
k_uAPICallInvalid : SteamAPICall_t : 0x0;
k_uAccountIdInvalid : AccountID_t : 0;
k_ulPartyBeaconIdInvalid : PartyBeaconID_t : 0;
k_HAuthTicketInvalid : HAuthTicket : 0;
k_unSteamAccountIDMask : uint : 0xFFFFFFFF;
k_unSteamAccountInstanceMask : uint : 0x000FFFFF;
k_unSteamUserDefaultInstance : uint : 1;
k_cchGameExtraInfoMax : int : 64;
k_cchMaxSteamErrMsg : int : 1024;
k_cchMaxFriendsGroupName : int : 64;
k_cFriendsGroupLimit : int : 100;
k_FriendsGroupID_Invalid : FriendsGroupID_t : - 1;
k_cEnumerateFollowersMax : int : 50;
k_usFriendGameInfoQueryPort_NotInitialized : uint16 : 0xFFFF;
k_usFriendGameInfoQueryPort_Error : uint16 : 0xFFFE;
k_cubChatMetadataMax : uint32 : 8192;
k_cbMaxGameServerGameDir : int : 32;
k_cbMaxGameServerMapName : int : 32;
k_cbMaxGameServerGameDescription : int : 64;
k_cbMaxGameServerName : int : 64;
k_cbMaxGameServerTags : int : 128;
k_cbMaxGameServerGameData : int : 2048;
HSERVERQUERY_INVALID : int : 0xffffffff;
k_unFavoriteFlagNone : uint32 : 0x00;
k_unFavoriteFlagFavorite : uint32 : 0x01;
k_unFavoriteFlagHistory : uint32 : 0x02;
k_unMaxCloudFileChunkSize : uint32 : 100 * 1024 * 1024;
k_PublishedFileIdInvalid : PublishedFileId_t : 0;
k_UGCHandleInvalid : UGCHandle_t : 0xffffffffffffffff;
k_PublishedFileUpdateHandleInvalid : PublishedFileUpdateHandle_t : 0xffffffffffffffff;
k_UGCFileStreamHandleInvalid : UGCFileWriteStreamHandle_t : 0xffffffffffffffff;
k_cchPublishedDocumentTitleMax : uint32 : 128 + 1;
k_cchPublishedDocumentDescriptionMax : uint32 : 8000;
k_cchPublishedDocumentChangeDescriptionMax : uint32 : 8000;
k_unEnumeratePublishedFilesMaxResults : uint32 : 50;
k_cchTagListMax : uint32 : 1024 + 1;
k_cchFilenameMax : uint32 : 260;
k_cchPublishedFileURLMax : uint32 : 256;
k_cubAppProofOfPurchaseKeyMax : int : 240;
k_nScreenshotMaxTaggedUsers : uint32 : 32;
k_nScreenshotMaxTaggedPublishedFiles : uint32 : 32;
k_cubUFSTagTypeMax : int : 255;
k_cubUFSTagValueMax : int : 255;
k_ScreenshotThumbWidth : int : 200;
k_UGCQueryHandleInvalid : UGCQueryHandle_t : 0xffffffffffffffff;
k_UGCUpdateHandleInvalid : UGCUpdateHandle_t : 0xffffffffffffffff;
kNumUGCResultsPerPage : uint32 : 50;
k_cchDeveloperMetadataMax : uint32 : 10000;
INVALID_HTMLBROWSER : uint32 : 0;
k_SteamItemInstanceIDInvalid : SteamItemInstanceID_t : cast(SteamItemInstanceID_t) ~ 0;
k_SteamInventoryResultInvalid : SteamInventoryResult_t : - 1;
k_SteamInventoryUpdateHandleInvalid : SteamInventoryUpdateHandle_t : 0xffffffffffffffff;
k_unMaxTimelinePriority : uint32 : 1000;
k_unTimelinePriority_KeepCurrentValue : uint32 : 1000000;
k_flMaxTimelineEventDuration : float : 600.;
k_cchMaxPhaseIDLength : uint32 : 64;
k_HSteamNetConnection_Invalid : HSteamNetConnection : 0;
k_HSteamListenSocket_Invalid : HSteamListenSocket : 0;
k_HSteamNetPollGroup_Invalid : HSteamNetPollGroup : 0;
k_cchMaxSteamNetworkingErrMsg : int : 1024;
k_cchSteamNetworkingMaxConnectionCloseReason : int : 128;
k_cchSteamNetworkingMaxConnectionDescription : int : 128;
k_cchSteamNetworkingMaxConnectionAppName : int : 32;
k_nSteamNetworkConnectionInfoFlags_Unauthenticated : int : 1;
k_nSteamNetworkConnectionInfoFlags_Unencrypted : int : 2;
k_nSteamNetworkConnectionInfoFlags_LoopbackBuffers : int : 4;
k_nSteamNetworkConnectionInfoFlags_Fast : int : 8;
k_nSteamNetworkConnectionInfoFlags_Relayed : int : 16;
k_nSteamNetworkConnectionInfoFlags_DualWifi : int : 32;
k_cbMaxSteamNetworkingSocketsMessageSizeSend : int : 512 * 1024;
k_nSteamNetworkingSend_Unreliable : int : 0;
k_nSteamNetworkingSend_NoNagle : int : 1;
k_nSteamNetworkingSend_UnreliableNoNagle : int : k_nSteamNetworkingSend_Unreliable | k_nSteamNetworkingSend_NoNagle;
k_nSteamNetworkingSend_NoDelay : int : 4;
k_nSteamNetworkingSend_UnreliableNoDelay : int : k_nSteamNetworkingSend_Unreliable | k_nSteamNetworkingSend_NoDelay | k_nSteamNetworkingSend_NoNagle;
k_nSteamNetworkingSend_Reliable : int : 8;
k_nSteamNetworkingSend_ReliableNoNagle : int : k_nSteamNetworkingSend_Reliable | k_nSteamNetworkingSend_NoNagle;
k_nSteamNetworkingSend_UseCurrentThread : int : 16;
k_nSteamNetworkingSend_AutoRestartBrokenSession : int : 32;
k_cchMaxSteamNetworkingPingLocationString : int : 1024;
k_nSteamNetworkingPing_Failed : int : - 1;
k_nSteamNetworkingPing_Unknown : int : - 2;
k_nSteamNetworkingConfig_P2P_Transport_ICE_Enable_Default : int : - 1;
k_nSteamNetworkingConfig_P2P_Transport_ICE_Enable_Disable : int : 0;
k_nSteamNetworkingConfig_P2P_Transport_ICE_Enable_Relay : int : 1;
k_nSteamNetworkingConfig_P2P_Transport_ICE_Enable_Private : int : 2;
k_nSteamNetworkingConfig_P2P_Transport_ICE_Enable_Public : int : 4;
k_nSteamNetworkingConfig_P2P_Transport_ICE_Enable_All : int : 0x7fffffff;
k_SteamDatagramPOPID_dev : SteamNetworkingPOPID : ( cast(uint32) #char "d" << 16 ) | ( cast(uint32) #char "e" << 8 ) | cast(uint32) #char "v";
STEAMGAMESERVER_QUERY_PORT_SHARED : uint16 : 0xffff;
MASTERSERVERUPDATERPORT_USEGAMESOCKETSHARE : uint16 : STEAMGAMESERVER_QUERY_PORT_SHARED;
k_cbSteamDatagramMaxSerializedTicket : uint32 : 512;
k_cbMaxSteamDatagramGameCoordinatorServerLoginAppData : uint32 : 2048;
k_cbMaxSteamDatagramGameCoordinatorServerLoginSerialized : uint32 : 4096;
k_cbSteamNetworkingSocketsFakeUDPPortRecommendedMTU : int : 1200;
k_cbSteamNetworkingSocketsFakeUDPPortMaxMessageSize : int : 4096;

ESteamIPType :: enum s32 {
    k_ESteamIPTypeIPv4 :: 0;
    k_ESteamIPTypeIPv6 :: 1;
}

EUniverse :: enum s32 {
    k_EUniverseInvalid :: 0;
    k_EUniversePublic :: 1;
    k_EUniverseBeta :: 2;
    k_EUniverseInternal :: 3;
    k_EUniverseDev :: 4;
    k_EUniverseMax :: 5;
}

EResult :: enum s32 {
    k_EResultNone :: 0;
    k_EResultOK :: 1;
    k_EResultFail :: 2;
    k_EResultNoConnection :: 3;
    k_EResultInvalidPassword :: 5;
    k_EResultLoggedInElsewhere :: 6;
    k_EResultInvalidProtocolVer :: 7;
    k_EResultInvalidParam :: 8;
    k_EResultFileNotFound :: 9;
    k_EResultBusy :: 10;
    k_EResultInvalidState :: 11;
    k_EResultInvalidName :: 12;
    k_EResultInvalidEmail :: 13;
    k_EResultDuplicateName :: 14;
    k_EResultAccessDenied :: 15;
    k_EResultTimeout :: 16;
    k_EResultBanned :: 17;
    k_EResultAccountNotFound :: 18;
    k_EResultInvalidSteamID :: 19;
    k_EResultServiceUnavailable :: 20;
    k_EResultNotLoggedOn :: 21;
    k_EResultPending :: 22;
    k_EResultEncryptionFailure :: 23;
    k_EResultInsufficientPrivilege :: 24;
    k_EResultLimitExceeded :: 25;
    k_EResultRevoked :: 26;
    k_EResultExpired :: 27;
    k_EResultAlreadyRedeemed :: 28;
    k_EResultDuplicateRequest :: 29;
    k_EResultAlreadyOwned :: 30;
    k_EResultIPNotFound :: 31;
    k_EResultPersistFailed :: 32;
    k_EResultLockingFailed :: 33;
    k_EResultLogonSessionReplaced :: 34;
    k_EResultConnectFailed :: 35;
    k_EResultHandshakeFailed :: 36;
    k_EResultIOFailure :: 37;
    k_EResultRemoteDisconnect :: 38;
    k_EResultShoppingCartNotFound :: 39;
    k_EResultBlocked :: 40;
    k_EResultIgnored :: 41;
    k_EResultNoMatch :: 42;
    k_EResultAccountDisabled :: 43;
    k_EResultServiceReadOnly :: 44;
    k_EResultAccountNotFeatured :: 45;
    k_EResultAdministratorOK :: 46;
    k_EResultContentVersion :: 47;
    k_EResultTryAnotherCM :: 48;
    k_EResultPasswordRequiredToKickSession :: 49;
    k_EResultAlreadyLoggedInElsewhere :: 50;
    k_EResultSuspended :: 51;
    k_EResultCancelled :: 52;
    k_EResultDataCorruption :: 53;
    k_EResultDiskFull :: 54;
    k_EResultRemoteCallFailed :: 55;
    k_EResultPasswordUnset :: 56;
    k_EResultExternalAccountUnlinked :: 57;
    k_EResultPSNTicketInvalid :: 58;
    k_EResultExternalAccountAlreadyLinked :: 59;
    k_EResultRemoteFileConflict :: 60;
    k_EResultIllegalPassword :: 61;
    k_EResultSameAsPreviousValue :: 62;
    k_EResultAccountLogonDenied :: 63;
    k_EResultCannotUseOldPassword :: 64;
    k_EResultInvalidLoginAuthCode :: 65;
    k_EResultAccountLogonDeniedNoMail :: 66;
    k_EResultHardwareNotCapableOfIPT :: 67;
    k_EResultIPTInitError :: 68;
    k_EResultParentalControlRestricted :: 69;
    k_EResultFacebookQueryError :: 70;
    k_EResultExpiredLoginAuthCode :: 71;
    k_EResultIPLoginRestrictionFailed :: 72;
    k_EResultAccountLockedDown :: 73;
    k_EResultAccountLogonDeniedVerifiedEmailRequired :: 74;
    k_EResultNoMatchingURL :: 75;
    k_EResultBadResponse :: 76;
    k_EResultRequirePasswordReEntry :: 77;
    k_EResultValueOutOfRange :: 78;
    k_EResultUnexpectedError :: 79;
    k_EResultDisabled :: 80;
    k_EResultInvalidCEGSubmission :: 81;
    k_EResultRestrictedDevice :: 82;
    k_EResultRegionLocked :: 83;
    k_EResultRateLimitExceeded :: 84;
    k_EResultAccountLoginDeniedNeedTwoFactor :: 85;
    k_EResultItemDeleted :: 86;
    k_EResultAccountLoginDeniedThrottle :: 87;
    k_EResultTwoFactorCodeMismatch :: 88;
    k_EResultTwoFactorActivationCodeMismatch :: 89;
    k_EResultAccountAssociatedToMultiplePartners :: 90;
    k_EResultNotModified :: 91;
    k_EResultNoMobileDevice :: 92;
    k_EResultTimeNotSynced :: 93;
    k_EResultSmsCodeFailed :: 94;
    k_EResultAccountLimitExceeded :: 95;
    k_EResultAccountActivityLimitExceeded :: 96;
    k_EResultPhoneActivityLimitExceeded :: 97;
    k_EResultRefundToWallet :: 98;
    k_EResultEmailSendFailure :: 99;
    k_EResultNotSettled :: 100;
    k_EResultNeedCaptcha :: 101;
    k_EResultGSLTDenied :: 102;
    k_EResultGSOwnerDenied :: 103;
    k_EResultInvalidItemType :: 104;
    k_EResultIPBanned :: 105;
    k_EResultGSLTExpired :: 106;
    k_EResultInsufficientFunds :: 107;
    k_EResultTooManyPending :: 108;
    k_EResultNoSiteLicensesFound :: 109;
    k_EResultWGNetworkSendExceeded :: 110;
    k_EResultAccountNotFriends :: 111;
    k_EResultLimitedUserAccount :: 112;
    k_EResultCantRemoveItem :: 113;
    k_EResultAccountDeleted :: 114;
    k_EResultExistingUserCancelledLicense :: 115;
    k_EResultCommunityCooldown :: 116;
    k_EResultNoLauncherSpecified :: 117;
    k_EResultMustAgreeToSSA :: 118;
    k_EResultLauncherMigrated :: 119;
    k_EResultSteamRealmMismatch :: 120;
    k_EResultInvalidSignature :: 121;
    k_EResultParseFailure :: 122;
    k_EResultNoVerifiedPhone :: 123;
    k_EResultInsufficientBattery :: 124;
    k_EResultChargerRequired :: 125;
    k_EResultCachedCredentialInvalid :: 126;
    K_EResultPhoneNumberIsVOIP :: 127;
    k_EResultNotSupported :: 128;
    k_EResultFamilySizeLimitExceeded :: 129;
    k_EResultOfflineAppCacheInvalid :: 130;
    k_EResultTryLater :: 131;
}

EVoiceResult :: enum s32 {
    k_EVoiceResultOK :: 0;
    k_EVoiceResultNotInitialized :: 1;
    k_EVoiceResultNotRecording :: 2;
    k_EVoiceResultNoData :: 3;
    k_EVoiceResultBufferTooSmall :: 4;
    k_EVoiceResultDataCorrupted :: 5;
    k_EVoiceResultRestricted :: 6;
    k_EVoiceResultUnsupportedCodec :: 7;
    k_EVoiceResultReceiverOutOfDate :: 8;
    k_EVoiceResultReceiverDidNotAnswer :: 9;
}

EDenyReason :: enum s32 {
    k_EDenyInvalid :: 0;
    k_EDenyInvalidVersion :: 1;
    k_EDenyGeneric :: 2;
    k_EDenyNotLoggedOn :: 3;
    k_EDenyNoLicense :: 4;
    k_EDenyCheater :: 5;
    k_EDenyLoggedInElseWhere :: 6;
    k_EDenyUnknownText :: 7;
    k_EDenyIncompatibleAnticheat :: 8;
    k_EDenyMemoryCorruption :: 9;
    k_EDenyIncompatibleSoftware :: 10;
    k_EDenySteamConnectionLost :: 11;
    k_EDenySteamConnectionError :: 12;
    k_EDenySteamResponseTimedOut :: 13;
    k_EDenySteamValidationStalled :: 14;
    k_EDenySteamOwnerLeftGuestUser :: 15;
}

EBeginAuthSessionResult :: enum s32 {
    k_EBeginAuthSessionResultOK :: 0;
    k_EBeginAuthSessionResultInvalidTicket :: 1;
    k_EBeginAuthSessionResultDuplicateRequest :: 2;
    k_EBeginAuthSessionResultInvalidVersion :: 3;
    k_EBeginAuthSessionResultGameMismatch :: 4;
    k_EBeginAuthSessionResultExpiredTicket :: 5;
}

EAuthSessionResponse :: enum s32 {
    k_EAuthSessionResponseOK :: 0;
    k_EAuthSessionResponseUserNotConnectedToSteam :: 1;
    k_EAuthSessionResponseNoLicenseOrExpired :: 2;
    k_EAuthSessionResponseVACBanned :: 3;
    k_EAuthSessionResponseLoggedInElseWhere :: 4;
    k_EAuthSessionResponseVACCheckTimedOut :: 5;
    k_EAuthSessionResponseAuthTicketCanceled :: 6;
    k_EAuthSessionResponseAuthTicketInvalidAlreadyUsed :: 7;
    k_EAuthSessionResponseAuthTicketInvalid :: 8;
    k_EAuthSessionResponsePublisherIssuedBan :: 9;
    k_EAuthSessionResponseAuthTicketNetworkIdentityFailure :: 10;
}

EUserHasLicenseForAppResult :: enum s32 {
    k_EUserHasLicenseResultHasLicense :: 0;
    k_EUserHasLicenseResultDoesNotHaveLicense :: 1;
    k_EUserHasLicenseResultNoAuth :: 2;
}

EAccountType :: enum s32 {
    k_EAccountTypeInvalid :: 0;
    k_EAccountTypeIndividual :: 1;
    k_EAccountTypeMultiseat :: 2;
    k_EAccountTypeGameServer :: 3;
    k_EAccountTypeAnonGameServer :: 4;
    k_EAccountTypePending :: 5;
    k_EAccountTypeContentServer :: 6;
    k_EAccountTypeClan :: 7;
    k_EAccountTypeChat :: 8;
    k_EAccountTypeConsoleUser :: 9;
    k_EAccountTypeAnonUser :: 10;
    k_EAccountTypeMax :: 11;
}

EChatEntryType :: enum s32 {
    k_EChatEntryTypeInvalid :: 0;
    k_EChatEntryTypeChatMsg :: 1;
    k_EChatEntryTypeTyping :: 2;
    k_EChatEntryTypeInviteGame :: 3;
    k_EChatEntryTypeEmote :: 4;
    k_EChatEntryTypeLeftConversation :: 6;
    k_EChatEntryTypeEntered :: 7;
    k_EChatEntryTypeWasKicked :: 8;
    k_EChatEntryTypeWasBanned :: 9;
    k_EChatEntryTypeDisconnected :: 10;
    k_EChatEntryTypeHistoricalChat :: 11;
    k_EChatEntryTypeLinkBlocked :: 14;
}

EChatRoomEnterResponse :: enum s32 {
    k_EChatRoomEnterResponseSuccess :: 1;
    k_EChatRoomEnterResponseDoesntExist :: 2;
    k_EChatRoomEnterResponseNotAllowed :: 3;
    k_EChatRoomEnterResponseFull :: 4;
    k_EChatRoomEnterResponseError :: 5;
    k_EChatRoomEnterResponseBanned :: 6;
    k_EChatRoomEnterResponseLimited :: 7;
    k_EChatRoomEnterResponseClanDisabled :: 8;
    k_EChatRoomEnterResponseCommunityBan :: 9;
    k_EChatRoomEnterResponseMemberBlockedYou :: 10;
    k_EChatRoomEnterResponseYouBlockedMember :: 11;
    k_EChatRoomEnterResponseRatelimitExceeded :: 15;
}

EChatSteamIDInstanceFlags :: enum_flags u32 {
    k_EChatAccountInstanceMask :: 4095;
    k_EChatInstanceFlagClan :: 524288;
    k_EChatInstanceFlagLobby :: 262144;
    k_EChatInstanceFlagMMSLobby :: 131072;
}

ENotificationPosition :: enum s32 {
    k_EPositionInvalid :: -1;
    k_EPositionTopLeft :: 0;
    k_EPositionTopRight :: 1;
    k_EPositionBottomLeft :: 2;
    k_EPositionBottomRight :: 3;
}

EBroadcastUploadResult :: enum s32 {
    k_EBroadcastUploadResultNone :: 0;
    k_EBroadcastUploadResultOK :: 1;
    k_EBroadcastUploadResultInitFailed :: 2;
    k_EBroadcastUploadResultFrameFailed :: 3;
    k_EBroadcastUploadResultTimeout :: 4;
    k_EBroadcastUploadResultBandwidthExceeded :: 5;
    k_EBroadcastUploadResultLowFPS :: 6;
    k_EBroadcastUploadResultMissingKeyFrames :: 7;
    k_EBroadcastUploadResultNoConnection :: 8;
    k_EBroadcastUploadResultRelayFailed :: 9;
    k_EBroadcastUploadResultSettingsChanged :: 10;
    k_EBroadcastUploadResultMissingAudio :: 11;
    k_EBroadcastUploadResultTooFarBehind :: 12;
    k_EBroadcastUploadResultTranscodeBehind :: 13;
    k_EBroadcastUploadResultNotAllowedToPlay :: 14;
    k_EBroadcastUploadResultBusy :: 15;
    k_EBroadcastUploadResultBanned :: 16;
    k_EBroadcastUploadResultAlreadyActive :: 17;
    k_EBroadcastUploadResultForcedOff :: 18;
    k_EBroadcastUploadResultAudioBehind :: 19;
    k_EBroadcastUploadResultShutdown :: 20;
    k_EBroadcastUploadResultDisconnect :: 21;
    k_EBroadcastUploadResultVideoInitFailed :: 22;
    k_EBroadcastUploadResultAudioInitFailed :: 23;
}

EMarketNotAllowedReasonFlags :: enum_flags u32 {
    k_EMarketNotAllowedReason_None :: 0;
    k_EMarketNotAllowedReason_TemporaryFailure :: 1;
    k_EMarketNotAllowedReason_AccountDisabled :: 2;
    k_EMarketNotAllowedReason_AccountLockedDown :: 4;
    k_EMarketNotAllowedReason_AccountLimited :: 8;
    k_EMarketNotAllowedReason_TradeBanned :: 16;
    k_EMarketNotAllowedReason_AccountNotTrusted :: 32;
    k_EMarketNotAllowedReason_SteamGuardNotEnabled :: 64;
    k_EMarketNotAllowedReason_SteamGuardOnlyRecentlyEnabled :: 128;
    k_EMarketNotAllowedReason_RecentPasswordReset :: 256;
    k_EMarketNotAllowedReason_NewPaymentMethod :: 512;
    k_EMarketNotAllowedReason_InvalidCookie :: 1024;
    k_EMarketNotAllowedReason_UsingNewDevice :: 2048;
    k_EMarketNotAllowedReason_RecentSelfRefund :: 4096;
    k_EMarketNotAllowedReason_NewPaymentMethodCannotBeVerified :: 8192;
    k_EMarketNotAllowedReason_NoRecentPurchases :: 16384;
    k_EMarketNotAllowedReason_AcceptedWalletGift :: 32768;
    k_EMarketNotAllowedReason_TradeCooldown :: 65536;
}

EDurationControlProgress :: enum s32 {
    k_EDurationControlProgress_Full :: 0;
    k_EDurationControlProgress_Half :: 1;
    k_EDurationControlProgress_None :: 2;
    k_EDurationControl_ExitSoon_3h :: 3;
    k_EDurationControl_ExitSoon_5h :: 4;
    k_EDurationControl_ExitSoon_Night :: 5;
}

EDurationControlNotification :: enum s32 {
    k_EDurationControlNotification_None :: 0;
    k_EDurationControlNotification_1Hour :: 1;
    k_EDurationControlNotification_3Hours :: 2;
    k_EDurationControlNotification_HalfProgress :: 3;
    k_EDurationControlNotification_NoProgress :: 4;
    k_EDurationControlNotification_ExitSoon_3h :: 5;
    k_EDurationControlNotification_ExitSoon_5h :: 6;
    k_EDurationControlNotification_ExitSoon_Night :: 7;
}

EDurationControlOnlineState :: enum s32 {
    k_EDurationControlOnlineState_Invalid :: 0;
    k_EDurationControlOnlineState_Offline :: 1;
    k_EDurationControlOnlineState_Online :: 2;
    k_EDurationControlOnlineState_OnlineHighPri :: 3;
}

EBetaBranchFlags :: enum s32 {
    k_EBetaBranch_None :: 0;
    k_EBetaBranch_Default :: 1;
    k_EBetaBranch_Available :: 2;
    k_EBetaBranch_Private :: 4;
    k_EBetaBranch_Selected :: 8;
    k_EBetaBranch_Installed :: 16;
}

ESteamIPv6ConnectivityProtocol :: enum s32 {
    k_ESteamIPv6ConnectivityProtocol_Invalid :: 0;
    k_ESteamIPv6ConnectivityProtocol_HTTP :: 1;
    k_ESteamIPv6ConnectivityProtocol_UDP :: 2;
}

ESteamIPv6ConnectivityState :: enum s32 {
    k_ESteamIPv6ConnectivityState_Unknown :: 0;
    k_ESteamIPv6ConnectivityState_Good :: 1;
    k_ESteamIPv6ConnectivityState_Bad :: 2;
}

EFriendRelationship :: enum s32 {
    k_EFriendRelationshipNone :: 0;
    k_EFriendRelationshipBlocked :: 1;
    k_EFriendRelationshipRequestRecipient :: 2;
    k_EFriendRelationshipFriend :: 3;
    k_EFriendRelationshipRequestInitiator :: 4;
    k_EFriendRelationshipIgnored :: 5;
    k_EFriendRelationshipIgnoredFriend :: 6;
    k_EFriendRelationshipSuggested_DEPRECATED :: 7;
    k_EFriendRelationshipMax :: 8;
}

EPersonaState :: enum s32 {
    k_EPersonaStateOffline :: 0;
    k_EPersonaStateOnline :: 1;
    k_EPersonaStateBusy :: 2;
    k_EPersonaStateAway :: 3;
    k_EPersonaStateSnooze :: 4;
    k_EPersonaStateLookingToTrade :: 5;
    k_EPersonaStateLookingToPlay :: 6;
    k_EPersonaStateInvisible :: 7;
    k_EPersonaStateMax :: 8;
}

EFriendFlags :: enum_flags u32 {
    k_EFriendFlagNone :: 0;
    k_EFriendFlagBlocked :: 1;
    k_EFriendFlagFriendshipRequested :: 2;
    k_EFriendFlagImmediate :: 4;
    k_EFriendFlagClanMember :: 8;
    k_EFriendFlagOnGameServer :: 16;
    k_EFriendFlagRequestingFriendship :: 128;
    k_EFriendFlagRequestingInfo :: 256;
    k_EFriendFlagIgnored :: 512;
    k_EFriendFlagIgnoredFriend :: 1024;
    k_EFriendFlagChatMember :: 4096;
    k_EFriendFlagAll :: 65535;
}

EOverlayToStoreFlag :: enum s32 {
    k_EOverlayToStoreFlag_None :: 0;
    k_EOverlayToStoreFlag_AddToCart :: 1;
    k_EOverlayToStoreFlag_AddToCartAndShow :: 2;
}

EActivateGameOverlayToWebPageMode :: enum s32 {
    k_EActivateGameOverlayToWebPageMode_Default :: 0;
    k_EActivateGameOverlayToWebPageMode_Modal :: 1;
}

ECommunityProfileItemType :: enum s32 {
    k_ECommunityProfileItemType_AnimatedAvatar :: 0;
    k_ECommunityProfileItemType_AvatarFrame :: 1;
    k_ECommunityProfileItemType_ProfileModifier :: 2;
    k_ECommunityProfileItemType_ProfileBackground :: 3;
    k_ECommunityProfileItemType_MiniProfileBackground :: 4;
}

ECommunityProfileItemProperty :: enum s32 {
    k_ECommunityProfileItemProperty_ImageSmall :: 0;
    k_ECommunityProfileItemProperty_ImageLarge :: 1;
    k_ECommunityProfileItemProperty_InternalName :: 2;
    k_ECommunityProfileItemProperty_Title :: 3;
    k_ECommunityProfileItemProperty_Description :: 4;
    k_ECommunityProfileItemProperty_AppID :: 5;
    k_ECommunityProfileItemProperty_TypeID :: 6;
    k_ECommunityProfileItemProperty_Class :: 7;
    k_ECommunityProfileItemProperty_MovieWebM :: 8;
    k_ECommunityProfileItemProperty_MovieMP4 :: 9;
    k_ECommunityProfileItemProperty_MovieWebMSmall :: 10;
    k_ECommunityProfileItemProperty_MovieMP4Small :: 11;
}

EPersonaChange :: enum_flags u32 {
    k_EPersonaChangeName :: 1;
    k_EPersonaChangeStatus :: 2;
    k_EPersonaChangeComeOnline :: 4;
    k_EPersonaChangeGoneOffline :: 8;
    k_EPersonaChangeGamePlayed :: 16;
    k_EPersonaChangeGameServer :: 32;
    k_EPersonaChangeAvatar :: 64;
    k_EPersonaChangeJoinedSource :: 128;
    k_EPersonaChangeLeftSource :: 256;
    k_EPersonaChangeRelationshipChanged :: 512;
    k_EPersonaChangeNameFirstSet :: 1024;
    k_EPersonaChangeBroadcast :: 2048;
    k_EPersonaChangeNickname :: 4096;
    k_EPersonaChangeSteamLevel :: 8192;
    k_EPersonaChangeRichPresence :: 16384;
}

ESteamAPICallFailure :: enum s32 {
    k_ESteamAPICallFailureNone :: -1;
    k_ESteamAPICallFailureSteamGone :: 0;
    k_ESteamAPICallFailureNetworkFailure :: 1;
    k_ESteamAPICallFailureInvalidHandle :: 2;
    k_ESteamAPICallFailureMismatchedCallback :: 3;
}

EGamepadTextInputMode :: enum s32 {
    k_EGamepadTextInputModeNormal :: 0;
    k_EGamepadTextInputModePassword :: 1;
}

EGamepadTextInputLineMode :: enum s32 {
    k_EGamepadTextInputLineModeSingleLine :: 0;
    k_EGamepadTextInputLineModeMultipleLines :: 1;
}

EFloatingGamepadTextInputMode :: enum s32 {
    k_EFloatingGamepadTextInputModeModeSingleLine :: 0;
    k_EFloatingGamepadTextInputModeModeMultipleLines :: 1;
    k_EFloatingGamepadTextInputModeModeEmail :: 2;
    k_EFloatingGamepadTextInputModeModeNumeric :: 3;
}

ETextFilteringContext :: enum s32 {
    k_ETextFilteringContextUnknown :: 0;
    k_ETextFilteringContextGameContent :: 1;
    k_ETextFilteringContextChat :: 2;
    k_ETextFilteringContextName :: 3;
}

ESteamHardwareType :: enum s32 {
    k_ESteamHardwareTypeNone :: 0;
    k_ESteamHardwareTypeSteamDeck :: 1;
    k_ESteamHardwareTypeSteamMachine :: 2;
    k_ESteamHardwareTypeSteamFrame :: 3;
}

ESteamHardwareDefaultConfig :: enum s32 {
    k_ESteamHardwareDefaultConfigNone :: 0;
    k_ESteamHardwareDefaultConfigLow :: 1;
    k_ESteamHardwareDefaultConfigMedium :: 2;
    k_ESteamHardwareDefaultConfigHigh :: 3;
    k_ESteamHardwareDefaultConfigMax :: 4;
    k_ESteamHardwareDefaultConfigSteamDeck :: 5;
    k_ESteamHardwareDefaultConfigSteamMachine :: 6;
    k_ESteamHardwareDefaultConfigSteamFrame :: 7;
}

ECheckFileSignature :: enum s32 {
    k_ECheckFileSignatureInvalidSignature :: 0;
    k_ECheckFileSignatureValidSignature :: 1;
    k_ECheckFileSignatureFileNotFound :: 2;
    k_ECheckFileSignatureNoSignaturesFoundForThisApp :: 3;
    k_ECheckFileSignatureNoSignaturesFoundForThisFile :: 4;
}

EMatchMakingServerResponse :: enum s32 {
    eServerResponded :: 0;
    eServerFailedToRespond :: 1;
    eNoServersListedOnMasterServer :: 2;
}

ELobbyType :: enum s32 {
    k_ELobbyTypePrivate :: 0;
    k_ELobbyTypeFriendsOnly :: 1;
    k_ELobbyTypePublic :: 2;
    k_ELobbyTypeInvisible :: 3;
    k_ELobbyTypePrivateUnique :: 4;
}

ELobbyComparison :: enum s32 {
    k_ELobbyComparisonEqualToOrLessThan :: -2;
    k_ELobbyComparisonLessThan :: -1;
    k_ELobbyComparisonEqual :: 0;
    k_ELobbyComparisonGreaterThan :: 1;
    k_ELobbyComparisonEqualToOrGreaterThan :: 2;
    k_ELobbyComparisonNotEqual :: 3;
}

ELobbyDistanceFilter :: enum s32 {
    k_ELobbyDistanceFilterClose :: 0;
    k_ELobbyDistanceFilterDefault :: 1;
    k_ELobbyDistanceFilterFar :: 2;
    k_ELobbyDistanceFilterWorldwide :: 3;
}

EChatMemberStateChange :: enum_flags u32 {
    k_EChatMemberStateChangeEntered :: 1;
    k_EChatMemberStateChangeLeft :: 2;
    k_EChatMemberStateChangeDisconnected :: 4;
    k_EChatMemberStateChangeKicked :: 8;
    k_EChatMemberStateChangeBanned :: 16;
}

ESteamPartyBeaconLocationType :: enum s32 {
    k_ESteamPartyBeaconLocationType_Invalid :: 0;
    k_ESteamPartyBeaconLocationType_ChatGroup :: 1;
    k_ESteamPartyBeaconLocationType_Max :: 2;
}

ESteamPartyBeaconLocationData :: enum s32 {
    k_ESteamPartyBeaconLocationDataInvalid :: 0;
    k_ESteamPartyBeaconLocationDataName :: 1;
    k_ESteamPartyBeaconLocationDataIconURLSmall :: 2;
    k_ESteamPartyBeaconLocationDataIconURLMedium :: 3;
    k_ESteamPartyBeaconLocationDataIconURLLarge :: 4;
}

ERemoteStoragePlatform :: enum_flags u32 {
    k_ERemoteStoragePlatformNone :: 0;
    k_ERemoteStoragePlatformWindows :: 1;
    k_ERemoteStoragePlatformOSX :: 2;
    k_ERemoteStoragePlatformPS3 :: 4;
    k_ERemoteStoragePlatformLinux :: 8;
    k_ERemoteStoragePlatformSwitch :: 16;
    k_ERemoteStoragePlatformAndroid :: 32;
    k_ERemoteStoragePlatformIOS :: 64;
    k_ERemoteStoragePlatformAll :: 4294967295;
}

ERemoteStoragePublishedFileVisibility :: enum s32 {
    k_ERemoteStoragePublishedFileVisibilityPublic :: 0;
    k_ERemoteStoragePublishedFileVisibilityFriendsOnly :: 1;
    k_ERemoteStoragePublishedFileVisibilityPrivate :: 2;
    k_ERemoteStoragePublishedFileVisibilityUnlisted :: 3;
}

EWorkshopFileType :: enum s32 {
    k_EWorkshopFileTypeFirst :: 0;
    k_EWorkshopFileTypeCommunity :: 0;
    k_EWorkshopFileTypeMicrotransaction :: 1;
    k_EWorkshopFileTypeCollection :: 2;
    k_EWorkshopFileTypeArt :: 3;
    k_EWorkshopFileTypeVideo :: 4;
    k_EWorkshopFileTypeScreenshot :: 5;
    k_EWorkshopFileTypeGame :: 6;
    k_EWorkshopFileTypeSoftware :: 7;
    k_EWorkshopFileTypeConcept :: 8;
    k_EWorkshopFileTypeWebGuide :: 9;
    k_EWorkshopFileTypeIntegratedGuide :: 10;
    k_EWorkshopFileTypeMerch :: 11;
    k_EWorkshopFileTypeControllerBinding :: 12;
    k_EWorkshopFileTypeSteamworksAccessInvite :: 13;
    k_EWorkshopFileTypeSteamVideo :: 14;
    k_EWorkshopFileTypeGameManagedItem :: 15;
    k_EWorkshopFileTypeClip :: 16;
    k_EWorkshopFileTypeMax :: 17;
}

EWorkshopVote :: enum s32 {
    k_EWorkshopVoteUnvoted :: 0;
    k_EWorkshopVoteFor :: 1;
    k_EWorkshopVoteAgainst :: 2;
    k_EWorkshopVoteLater :: 3;
}

EWorkshopFileAction :: enum s32 {
    k_EWorkshopFileActionPlayed :: 0;
    k_EWorkshopFileActionCompleted :: 1;
}

EWorkshopEnumerationType :: enum s32 {
    k_EWorkshopEnumerationTypeRankedByVote :: 0;
    k_EWorkshopEnumerationTypeRecent :: 1;
    k_EWorkshopEnumerationTypeTrending :: 2;
    k_EWorkshopEnumerationTypeFavoritesOfFriends :: 3;
    k_EWorkshopEnumerationTypeVotedByFriends :: 4;
    k_EWorkshopEnumerationTypeContentByFriends :: 5;
    k_EWorkshopEnumerationTypeRecentFromFollowedUsers :: 6;
}

EWorkshopVideoProvider :: enum s32 {
    k_EWorkshopVideoProviderNone :: 0;
    k_EWorkshopVideoProviderYoutube :: 1;
}

EUGCReadAction :: enum s32 {
    k_EUGCRead_ContinueReadingUntilFinished :: 0;
    k_EUGCRead_ContinueReading :: 1;
    k_EUGCRead_Close :: 2;
}

ERemoteStorageLocalFileChange :: enum s32 {
    k_ERemoteStorageLocalFileChange_Invalid :: 0;
    k_ERemoteStorageLocalFileChange_FileUpdated :: 1;
    k_ERemoteStorageLocalFileChange_FileDeleted :: 2;
}

ERemoteStorageFilePathType :: enum s32 {
    k_ERemoteStorageFilePathType_Invalid :: 0;
    k_ERemoteStorageFilePathType_Absolute :: 1;
    k_ERemoteStorageFilePathType_APIFilename :: 2;
}

ELeaderboardDataRequest :: enum s32 {
    k_ELeaderboardDataRequestGlobal :: 0;
    k_ELeaderboardDataRequestGlobalAroundUser :: 1;
    k_ELeaderboardDataRequestFriends :: 2;
    k_ELeaderboardDataRequestUsers :: 3;
}

ELeaderboardSortMethod :: enum s32 {
    k_ELeaderboardSortMethodNone :: 0;
    k_ELeaderboardSortMethodAscending :: 1;
    k_ELeaderboardSortMethodDescending :: 2;
}

ELeaderboardDisplayType :: enum s32 {
    k_ELeaderboardDisplayTypeNone :: 0;
    k_ELeaderboardDisplayTypeNumeric :: 1;
    k_ELeaderboardDisplayTypeTimeSeconds :: 2;
    k_ELeaderboardDisplayTypeTimeMilliSeconds :: 3;
}

ELeaderboardUploadScoreMethod :: enum s32 {
    k_ELeaderboardUploadScoreMethodNone :: 0;
    k_ELeaderboardUploadScoreMethodKeepBest :: 1;
    k_ELeaderboardUploadScoreMethodForceUpdate :: 2;
}

EGamePerformanceSetting :: enum s32 {
    k_EGamePerformanceSetting_NotSet :: 0;
    k_EGamePerformanceSetting_Low :: 1;
    k_EGamePerformanceSetting_Medium :: 2;
    k_EGamePerformanceSetting_High :: 3;
    k_EGamePerformanceSetting_Ultra :: 4;
    k_EGamePerformanceSetting_Custom :: 5;
}

EP2PSessionError :: enum s32 {
    k_EP2PSessionErrorNone :: 0;
    k_EP2PSessionErrorNoRightsToApp :: 2;
    k_EP2PSessionErrorTimeout :: 4;
    k_EP2PSessionErrorNotRunningApp_DELETED :: 1;
    k_EP2PSessionErrorDestinationNotLoggedIn_DELETED :: 3;
    k_EP2PSessionErrorMax :: 5;
}

EP2PSend :: enum s32 {
    k_EP2PSendUnreliable :: 0;
    k_EP2PSendUnreliableNoDelay :: 1;
    k_EP2PSendReliable :: 2;
    k_EP2PSendReliableWithBuffering :: 3;
}

ESNetSocketState :: enum s32 {
    k_ESNetSocketStateInvalid :: 0;
    k_ESNetSocketStateConnected :: 1;
    k_ESNetSocketStateInitiated :: 10;
    k_ESNetSocketStateLocalCandidatesFound :: 11;
    k_ESNetSocketStateReceivedRemoteCandidates :: 12;
    k_ESNetSocketStateChallengeHandshake :: 15;
    k_ESNetSocketStateDisconnecting :: 21;
    k_ESNetSocketStateLocalDisconnect :: 22;
    k_ESNetSocketStateTimeoutDuringConnect :: 23;
    k_ESNetSocketStateRemoteEndDisconnected :: 24;
    k_ESNetSocketStateConnectionBroken :: 25;
}

ESNetSocketConnectionType :: enum s32 {
    k_ESNetSocketConnectionTypeNotConnected :: 0;
    k_ESNetSocketConnectionTypeUDP :: 1;
    k_ESNetSocketConnectionTypeUDPRelay :: 2;
}

EVRScreenshotType :: enum s32 {
    k_EVRScreenshotType_None :: 0;
    k_EVRScreenshotType_Mono :: 1;
    k_EVRScreenshotType_Stereo :: 2;
    k_EVRScreenshotType_MonoCubemap :: 3;
    k_EVRScreenshotType_MonoPanorama :: 4;
    k_EVRScreenshotType_StereoPanorama :: 5;
}

AudioPlayback_Status :: enum s32 {
    AudioPlayback_Undefined :: 0;
    AudioPlayback_Playing :: 1;
    AudioPlayback_Paused :: 2;
    AudioPlayback_Idle :: 3;
}

EHTTPMethod :: enum s32 {
    k_EHTTPMethodInvalid :: 0;
    k_EHTTPMethodGET :: 1;
    k_EHTTPMethodHEAD :: 2;
    k_EHTTPMethodPOST :: 3;
    k_EHTTPMethodPUT :: 4;
    k_EHTTPMethodDELETE :: 5;
    k_EHTTPMethodOPTIONS :: 6;
    k_EHTTPMethodPATCH :: 7;
}

EHTTPStatusCode :: enum s32 {
    k_EHTTPStatusCodeInvalid :: 0;
    k_EHTTPStatusCode100Continue :: 100;
    k_EHTTPStatusCode101SwitchingProtocols :: 101;
    k_EHTTPStatusCode200OK :: 200;
    k_EHTTPStatusCode201Created :: 201;
    k_EHTTPStatusCode202Accepted :: 202;
    k_EHTTPStatusCode203NonAuthoritative :: 203;
    k_EHTTPStatusCode204NoContent :: 204;
    k_EHTTPStatusCode205ResetContent :: 205;
    k_EHTTPStatusCode206PartialContent :: 206;
    k_EHTTPStatusCode300MultipleChoices :: 300;
    k_EHTTPStatusCode301MovedPermanently :: 301;
    k_EHTTPStatusCode302Found :: 302;
    k_EHTTPStatusCode303SeeOther :: 303;
    k_EHTTPStatusCode304NotModified :: 304;
    k_EHTTPStatusCode305UseProxy :: 305;
    k_EHTTPStatusCode307TemporaryRedirect :: 307;
    k_EHTTPStatusCode308PermanentRedirect :: 308;
    k_EHTTPStatusCode400BadRequest :: 400;
    k_EHTTPStatusCode401Unauthorized :: 401;
    k_EHTTPStatusCode402PaymentRequired :: 402;
    k_EHTTPStatusCode403Forbidden :: 403;
    k_EHTTPStatusCode404NotFound :: 404;
    k_EHTTPStatusCode405MethodNotAllowed :: 405;
    k_EHTTPStatusCode406NotAcceptable :: 406;
    k_EHTTPStatusCode407ProxyAuthRequired :: 407;
    k_EHTTPStatusCode408RequestTimeout :: 408;
    k_EHTTPStatusCode409Conflict :: 409;
    k_EHTTPStatusCode410Gone :: 410;
    k_EHTTPStatusCode411LengthRequired :: 411;
    k_EHTTPStatusCode412PreconditionFailed :: 412;
    k_EHTTPStatusCode413RequestEntityTooLarge :: 413;
    k_EHTTPStatusCode414RequestURITooLong :: 414;
    k_EHTTPStatusCode415UnsupportedMediaType :: 415;
    k_EHTTPStatusCode416RequestedRangeNotSatisfiable :: 416;
    k_EHTTPStatusCode417ExpectationFailed :: 417;
    k_EHTTPStatusCode4xxUnknown :: 418;
    k_EHTTPStatusCode421MisdirectedRequest :: 421;
    k_EHTTPStatusCode422UnprocessableContent :: 422;
    k_EHTTPStatusCode423Locked :: 423;
    k_EHTTPStatusCode424FailedDependency :: 424;
    k_EHTTPStatusCode425TooEarly :: 425;
    k_EHTTPStatusCode426UpgradeRequired :: 426;
    k_EHTTPStatusCode428PreconditionRequired :: 428;
    k_EHTTPStatusCode429TooManyRequests :: 429;
    k_EHTTPStatusCode431RequestHeaderFieldsTooLarge :: 431;
    k_EHTTPStatusCode444ConnectionClosed :: 444;
    k_EHTTPStatusCode451UnavailableForLegalReasons :: 451;
    k_EHTTPStatusCode500InternalServerError :: 500;
    k_EHTTPStatusCode501NotImplemented :: 501;
    k_EHTTPStatusCode502BadGateway :: 502;
    k_EHTTPStatusCode503ServiceUnavailable :: 503;
    k_EHTTPStatusCode504GatewayTimeout :: 504;
    k_EHTTPStatusCode505HTTPVersionNotSupported :: 505;
    k_EHTTPStatusCode506VariantAlsoNegotiates :: 506;
    k_EHTTPStatusCode507InsufficientStorage :: 507;
    k_EHTTPStatusCode508LoopDetected :: 508;
    k_EHTTPStatusCode510NotExtended :: 510;
    k_EHTTPStatusCode511NetworkAuthenticationRequired :: 511;
    k_EHTTPStatusCode5xxUnknown :: 599;
}

EInputSourceMode :: enum s32 {
    k_EInputSourceMode_None :: 0;
    k_EInputSourceMode_Dpad :: 1;
    k_EInputSourceMode_Buttons :: 2;
    k_EInputSourceMode_FourButtons :: 3;
    k_EInputSourceMode_AbsoluteMouse :: 4;
    k_EInputSourceMode_RelativeMouse :: 5;
    k_EInputSourceMode_JoystickMove :: 6;
    k_EInputSourceMode_JoystickMouse :: 7;
    k_EInputSourceMode_JoystickCamera :: 8;
    k_EInputSourceMode_ScrollWheel :: 9;
    k_EInputSourceMode_Trigger :: 10;
    k_EInputSourceMode_TouchMenu :: 11;
    k_EInputSourceMode_MouseJoystick :: 12;
    k_EInputSourceMode_MouseRegion :: 13;
    k_EInputSourceMode_RadialMenu :: 14;
    k_EInputSourceMode_SingleButton :: 15;
    k_EInputSourceMode_Switches :: 16;
}

EInputActionOrigin :: enum s32 {
    k_EInputActionOrigin_None :: 0;
    k_EInputActionOrigin_SteamController_A :: 1;
    k_EInputActionOrigin_SteamController_B :: 2;
    k_EInputActionOrigin_SteamController_X :: 3;
    k_EInputActionOrigin_SteamController_Y :: 4;
    k_EInputActionOrigin_SteamController_LeftBumper :: 5;
    k_EInputActionOrigin_SteamController_RightBumper :: 6;
    k_EInputActionOrigin_SteamController_LeftGrip :: 7;
    k_EInputActionOrigin_SteamController_RightGrip :: 8;
    k_EInputActionOrigin_SteamController_Start :: 9;
    k_EInputActionOrigin_SteamController_Back :: 10;
    k_EInputActionOrigin_SteamController_LeftPad_Touch :: 11;
    k_EInputActionOrigin_SteamController_LeftPad_Swipe :: 12;
    k_EInputActionOrigin_SteamController_LeftPad_Click :: 13;
    k_EInputActionOrigin_SteamController_LeftPad_DPadNorth :: 14;
    k_EInputActionOrigin_SteamController_LeftPad_DPadSouth :: 15;
    k_EInputActionOrigin_SteamController_LeftPad_DPadWest :: 16;
    k_EInputActionOrigin_SteamController_LeftPad_DPadEast :: 17;
    k_EInputActionOrigin_SteamController_RightPad_Touch :: 18;
    k_EInputActionOrigin_SteamController_RightPad_Swipe :: 19;
    k_EInputActionOrigin_SteamController_RightPad_Click :: 20;
    k_EInputActionOrigin_SteamController_RightPad_DPadNorth :: 21;
    k_EInputActionOrigin_SteamController_RightPad_DPadSouth :: 22;
    k_EInputActionOrigin_SteamController_RightPad_DPadWest :: 23;
    k_EInputActionOrigin_SteamController_RightPad_DPadEast :: 24;
    k_EInputActionOrigin_SteamController_LeftTrigger_Pull :: 25;
    k_EInputActionOrigin_SteamController_LeftTrigger_Click :: 26;
    k_EInputActionOrigin_SteamController_RightTrigger_Pull :: 27;
    k_EInputActionOrigin_SteamController_RightTrigger_Click :: 28;
    k_EInputActionOrigin_SteamController_LeftStick_Move :: 29;
    k_EInputActionOrigin_SteamController_LeftStick_Click :: 30;
    k_EInputActionOrigin_SteamController_LeftStick_DPadNorth :: 31;
    k_EInputActionOrigin_SteamController_LeftStick_DPadSouth :: 32;
    k_EInputActionOrigin_SteamController_LeftStick_DPadWest :: 33;
    k_EInputActionOrigin_SteamController_LeftStick_DPadEast :: 34;
    k_EInputActionOrigin_SteamController_Gyro_Move :: 35;
    k_EInputActionOrigin_SteamController_Gyro_Pitch :: 36;
    k_EInputActionOrigin_SteamController_Gyro_Yaw :: 37;
    k_EInputActionOrigin_SteamController_Gyro_Roll :: 38;
    k_EInputActionOrigin_SteamController_Reserved0 :: 39;
    k_EInputActionOrigin_SteamController_Reserved1 :: 40;
    k_EInputActionOrigin_SteamController_Reserved2 :: 41;
    k_EInputActionOrigin_SteamController_Reserved3 :: 42;
    k_EInputActionOrigin_SteamController_Reserved4 :: 43;
    k_EInputActionOrigin_SteamController_Reserved5 :: 44;
    k_EInputActionOrigin_SteamController_Reserved6 :: 45;
    k_EInputActionOrigin_SteamController_Reserved7 :: 46;
    k_EInputActionOrigin_SteamController_Reserved8 :: 47;
    k_EInputActionOrigin_SteamController_Reserved9 :: 48;
    k_EInputActionOrigin_SteamController_Reserved10 :: 49;
    k_EInputActionOrigin_PS4_X :: 50;
    k_EInputActionOrigin_PS4_Circle :: 51;
    k_EInputActionOrigin_PS4_Triangle :: 52;
    k_EInputActionOrigin_PS4_Square :: 53;
    k_EInputActionOrigin_PS4_LeftBumper :: 54;
    k_EInputActionOrigin_PS4_RightBumper :: 55;
    k_EInputActionOrigin_PS4_Options :: 56;
    k_EInputActionOrigin_PS4_Share :: 57;
    k_EInputActionOrigin_PS4_LeftPad_Touch :: 58;
    k_EInputActionOrigin_PS4_LeftPad_Swipe :: 59;
    k_EInputActionOrigin_PS4_LeftPad_Click :: 60;
    k_EInputActionOrigin_PS4_LeftPad_DPadNorth :: 61;
    k_EInputActionOrigin_PS4_LeftPad_DPadSouth :: 62;
    k_EInputActionOrigin_PS4_LeftPad_DPadWest :: 63;
    k_EInputActionOrigin_PS4_LeftPad_DPadEast :: 64;
    k_EInputActionOrigin_PS4_RightPad_Touch :: 65;
    k_EInputActionOrigin_PS4_RightPad_Swipe :: 66;
    k_EInputActionOrigin_PS4_RightPad_Click :: 67;
    k_EInputActionOrigin_PS4_RightPad_DPadNorth :: 68;
    k_EInputActionOrigin_PS4_RightPad_DPadSouth :: 69;
    k_EInputActionOrigin_PS4_RightPad_DPadWest :: 70;
    k_EInputActionOrigin_PS4_RightPad_DPadEast :: 71;
    k_EInputActionOrigin_PS4_CenterPad_Touch :: 72;
    k_EInputActionOrigin_PS4_CenterPad_Swipe :: 73;
    k_EInputActionOrigin_PS4_CenterPad_Click :: 74;
    k_EInputActionOrigin_PS4_CenterPad_DPadNorth :: 75;
    k_EInputActionOrigin_PS4_CenterPad_DPadSouth :: 76;
    k_EInputActionOrigin_PS4_CenterPad_DPadWest :: 77;
    k_EInputActionOrigin_PS4_CenterPad_DPadEast :: 78;
    k_EInputActionOrigin_PS4_LeftTrigger_Pull :: 79;
    k_EInputActionOrigin_PS4_LeftTrigger_Click :: 80;
    k_EInputActionOrigin_PS4_RightTrigger_Pull :: 81;
    k_EInputActionOrigin_PS4_RightTrigger_Click :: 82;
    k_EInputActionOrigin_PS4_LeftStick_Move :: 83;
    k_EInputActionOrigin_PS4_LeftStick_Click :: 84;
    k_EInputActionOrigin_PS4_LeftStick_DPadNorth :: 85;
    k_EInputActionOrigin_PS4_LeftStick_DPadSouth :: 86;
    k_EInputActionOrigin_PS4_LeftStick_DPadWest :: 87;
    k_EInputActionOrigin_PS4_LeftStick_DPadEast :: 88;
    k_EInputActionOrigin_PS4_RightStick_Move :: 89;
    k_EInputActionOrigin_PS4_RightStick_Click :: 90;
    k_EInputActionOrigin_PS4_RightStick_DPadNorth :: 91;
    k_EInputActionOrigin_PS4_RightStick_DPadSouth :: 92;
    k_EInputActionOrigin_PS4_RightStick_DPadWest :: 93;
    k_EInputActionOrigin_PS4_RightStick_DPadEast :: 94;
    k_EInputActionOrigin_PS4_DPad_North :: 95;
    k_EInputActionOrigin_PS4_DPad_South :: 96;
    k_EInputActionOrigin_PS4_DPad_West :: 97;
    k_EInputActionOrigin_PS4_DPad_East :: 98;
    k_EInputActionOrigin_PS4_Gyro_Move :: 99;
    k_EInputActionOrigin_PS4_Gyro_Pitch :: 100;
    k_EInputActionOrigin_PS4_Gyro_Yaw :: 101;
    k_EInputActionOrigin_PS4_Gyro_Roll :: 102;
    k_EInputActionOrigin_PS4_DPad_Move :: 103;
    k_EInputActionOrigin_PS4_Reserved1 :: 104;
    k_EInputActionOrigin_PS4_Reserved2 :: 105;
    k_EInputActionOrigin_PS4_Reserved3 :: 106;
    k_EInputActionOrigin_PS4_Reserved4 :: 107;
    k_EInputActionOrigin_PS4_Reserved5 :: 108;
    k_EInputActionOrigin_PS4_Reserved6 :: 109;
    k_EInputActionOrigin_PS4_Reserved7 :: 110;
    k_EInputActionOrigin_PS4_Reserved8 :: 111;
    k_EInputActionOrigin_PS4_Reserved9 :: 112;
    k_EInputActionOrigin_PS4_Reserved10 :: 113;
    k_EInputActionOrigin_XBoxOne_A :: 114;
    k_EInputActionOrigin_XBoxOne_B :: 115;
    k_EInputActionOrigin_XBoxOne_X :: 116;
    k_EInputActionOrigin_XBoxOne_Y :: 117;
    k_EInputActionOrigin_XBoxOne_LeftBumper :: 118;
    k_EInputActionOrigin_XBoxOne_RightBumper :: 119;
    k_EInputActionOrigin_XBoxOne_Menu :: 120;
    k_EInputActionOrigin_XBoxOne_View :: 121;
    k_EInputActionOrigin_XBoxOne_LeftTrigger_Pull :: 122;
    k_EInputActionOrigin_XBoxOne_LeftTrigger_Click :: 123;
    k_EInputActionOrigin_XBoxOne_RightTrigger_Pull :: 124;
    k_EInputActionOrigin_XBoxOne_RightTrigger_Click :: 125;
    k_EInputActionOrigin_XBoxOne_LeftStick_Move :: 126;
    k_EInputActionOrigin_XBoxOne_LeftStick_Click :: 127;
    k_EInputActionOrigin_XBoxOne_LeftStick_DPadNorth :: 128;
    k_EInputActionOrigin_XBoxOne_LeftStick_DPadSouth :: 129;
    k_EInputActionOrigin_XBoxOne_LeftStick_DPadWest :: 130;
    k_EInputActionOrigin_XBoxOne_LeftStick_DPadEast :: 131;
    k_EInputActionOrigin_XBoxOne_RightStick_Move :: 132;
    k_EInputActionOrigin_XBoxOne_RightStick_Click :: 133;
    k_EInputActionOrigin_XBoxOne_RightStick_DPadNorth :: 134;
    k_EInputActionOrigin_XBoxOne_RightStick_DPadSouth :: 135;
    k_EInputActionOrigin_XBoxOne_RightStick_DPadWest :: 136;
    k_EInputActionOrigin_XBoxOne_RightStick_DPadEast :: 137;
    k_EInputActionOrigin_XBoxOne_DPad_North :: 138;
    k_EInputActionOrigin_XBoxOne_DPad_South :: 139;
    k_EInputActionOrigin_XBoxOne_DPad_West :: 140;
    k_EInputActionOrigin_XBoxOne_DPad_East :: 141;
    k_EInputActionOrigin_XBoxOne_DPad_Move :: 142;
    k_EInputActionOrigin_XBoxOne_LeftGrip_Lower :: 143;
    k_EInputActionOrigin_XBoxOne_LeftGrip_Upper :: 144;
    k_EInputActionOrigin_XBoxOne_RightGrip_Lower :: 145;
    k_EInputActionOrigin_XBoxOne_RightGrip_Upper :: 146;
    k_EInputActionOrigin_XBoxOne_Share :: 147;
    k_EInputActionOrigin_XBoxOne_Reserved6 :: 148;
    k_EInputActionOrigin_XBoxOne_Reserved7 :: 149;
    k_EInputActionOrigin_XBoxOne_Reserved8 :: 150;
    k_EInputActionOrigin_XBoxOne_Reserved9 :: 151;
    k_EInputActionOrigin_XBoxOne_Reserved10 :: 152;
    k_EInputActionOrigin_XBox360_A :: 153;
    k_EInputActionOrigin_XBox360_B :: 154;
    k_EInputActionOrigin_XBox360_X :: 155;
    k_EInputActionOrigin_XBox360_Y :: 156;
    k_EInputActionOrigin_XBox360_LeftBumper :: 157;
    k_EInputActionOrigin_XBox360_RightBumper :: 158;
    k_EInputActionOrigin_XBox360_Start :: 159;
    k_EInputActionOrigin_XBox360_Back :: 160;
    k_EInputActionOrigin_XBox360_LeftTrigger_Pull :: 161;
    k_EInputActionOrigin_XBox360_LeftTrigger_Click :: 162;
    k_EInputActionOrigin_XBox360_RightTrigger_Pull :: 163;
    k_EInputActionOrigin_XBox360_RightTrigger_Click :: 164;
    k_EInputActionOrigin_XBox360_LeftStick_Move :: 165;
    k_EInputActionOrigin_XBox360_LeftStick_Click :: 166;
    k_EInputActionOrigin_XBox360_LeftStick_DPadNorth :: 167;
    k_EInputActionOrigin_XBox360_LeftStick_DPadSouth :: 168;
    k_EInputActionOrigin_XBox360_LeftStick_DPadWest :: 169;
    k_EInputActionOrigin_XBox360_LeftStick_DPadEast :: 170;
    k_EInputActionOrigin_XBox360_RightStick_Move :: 171;
    k_EInputActionOrigin_XBox360_RightStick_Click :: 172;
    k_EInputActionOrigin_XBox360_RightStick_DPadNorth :: 173;
    k_EInputActionOrigin_XBox360_RightStick_DPadSouth :: 174;
    k_EInputActionOrigin_XBox360_RightStick_DPadWest :: 175;
    k_EInputActionOrigin_XBox360_RightStick_DPadEast :: 176;
    k_EInputActionOrigin_XBox360_DPad_North :: 177;
    k_EInputActionOrigin_XBox360_DPad_South :: 178;
    k_EInputActionOrigin_XBox360_DPad_West :: 179;
    k_EInputActionOrigin_XBox360_DPad_East :: 180;
    k_EInputActionOrigin_XBox360_DPad_Move :: 181;
    k_EInputActionOrigin_XBox360_Reserved1 :: 182;
    k_EInputActionOrigin_XBox360_Reserved2 :: 183;
    k_EInputActionOrigin_XBox360_Reserved3 :: 184;
    k_EInputActionOrigin_XBox360_Reserved4 :: 185;
    k_EInputActionOrigin_XBox360_Reserved5 :: 186;
    k_EInputActionOrigin_XBox360_Reserved6 :: 187;
    k_EInputActionOrigin_XBox360_Reserved7 :: 188;
    k_EInputActionOrigin_XBox360_Reserved8 :: 189;
    k_EInputActionOrigin_XBox360_Reserved9 :: 190;
    k_EInputActionOrigin_XBox360_Reserved10 :: 191;
    k_EInputActionOrigin_Switch_A :: 192;
    k_EInputActionOrigin_Switch_B :: 193;
    k_EInputActionOrigin_Switch_X :: 194;
    k_EInputActionOrigin_Switch_Y :: 195;
    k_EInputActionOrigin_Switch_LeftBumper :: 196;
    k_EInputActionOrigin_Switch_RightBumper :: 197;
    k_EInputActionOrigin_Switch_Plus :: 198;
    k_EInputActionOrigin_Switch_Minus :: 199;
    k_EInputActionOrigin_Switch_Capture :: 200;
    k_EInputActionOrigin_Switch_LeftTrigger_Pull :: 201;
    k_EInputActionOrigin_Switch_LeftTrigger_Click :: 202;
    k_EInputActionOrigin_Switch_RightTrigger_Pull :: 203;
    k_EInputActionOrigin_Switch_RightTrigger_Click :: 204;
    k_EInputActionOrigin_Switch_LeftStick_Move :: 205;
    k_EInputActionOrigin_Switch_LeftStick_Click :: 206;
    k_EInputActionOrigin_Switch_LeftStick_DPadNorth :: 207;
    k_EInputActionOrigin_Switch_LeftStick_DPadSouth :: 208;
    k_EInputActionOrigin_Switch_LeftStick_DPadWest :: 209;
    k_EInputActionOrigin_Switch_LeftStick_DPadEast :: 210;
    k_EInputActionOrigin_Switch_RightStick_Move :: 211;
    k_EInputActionOrigin_Switch_RightStick_Click :: 212;
    k_EInputActionOrigin_Switch_RightStick_DPadNorth :: 213;
    k_EInputActionOrigin_Switch_RightStick_DPadSouth :: 214;
    k_EInputActionOrigin_Switch_RightStick_DPadWest :: 215;
    k_EInputActionOrigin_Switch_RightStick_DPadEast :: 216;
    k_EInputActionOrigin_Switch_DPad_North :: 217;
    k_EInputActionOrigin_Switch_DPad_South :: 218;
    k_EInputActionOrigin_Switch_DPad_West :: 219;
    k_EInputActionOrigin_Switch_DPad_East :: 220;
    k_EInputActionOrigin_Switch_ProGyro_Move :: 221;
    k_EInputActionOrigin_Switch_ProGyro_Pitch :: 222;
    k_EInputActionOrigin_Switch_ProGyro_Yaw :: 223;
    k_EInputActionOrigin_Switch_ProGyro_Roll :: 224;
    k_EInputActionOrigin_Switch_DPad_Move :: 225;
    k_EInputActionOrigin_Switch_Reserved1 :: 226;
    k_EInputActionOrigin_Switch_Reserved2 :: 227;
    k_EInputActionOrigin_Switch_Reserved3 :: 228;
    k_EInputActionOrigin_Switch_Reserved4 :: 229;
    k_EInputActionOrigin_Switch_Reserved5 :: 230;
    k_EInputActionOrigin_Switch_Reserved6 :: 231;
    k_EInputActionOrigin_Switch_Reserved7 :: 232;
    k_EInputActionOrigin_Switch_Reserved8 :: 233;
    k_EInputActionOrigin_Switch_Reserved9 :: 234;
    k_EInputActionOrigin_Switch_Reserved10 :: 235;
    k_EInputActionOrigin_Switch_RightGyro_Move :: 236;
    k_EInputActionOrigin_Switch_RightGyro_Pitch :: 237;
    k_EInputActionOrigin_Switch_RightGyro_Yaw :: 238;
    k_EInputActionOrigin_Switch_RightGyro_Roll :: 239;
    k_EInputActionOrigin_Switch_LeftGyro_Move :: 240;
    k_EInputActionOrigin_Switch_LeftGyro_Pitch :: 241;
    k_EInputActionOrigin_Switch_LeftGyro_Yaw :: 242;
    k_EInputActionOrigin_Switch_LeftGyro_Roll :: 243;
    k_EInputActionOrigin_Switch_LeftGrip_Lower :: 244;
    k_EInputActionOrigin_Switch_LeftGrip_Upper :: 245;
    k_EInputActionOrigin_Switch_RightGrip_Lower :: 246;
    k_EInputActionOrigin_Switch_RightGrip_Upper :: 247;
    k_EInputActionOrigin_Switch_JoyConButton_N :: 248;
    k_EInputActionOrigin_Switch_JoyConButton_E :: 249;
    k_EInputActionOrigin_Switch_JoyConButton_S :: 250;
    k_EInputActionOrigin_Switch_JoyConButton_W :: 251;
    k_EInputActionOrigin_Switch_Reserved15 :: 252;
    k_EInputActionOrigin_Switch_Reserved16 :: 253;
    k_EInputActionOrigin_Switch_Reserved17 :: 254;
    k_EInputActionOrigin_Switch_Reserved18 :: 255;
    k_EInputActionOrigin_Switch_Reserved19 :: 256;
    k_EInputActionOrigin_Switch_Reserved20 :: 257;
    k_EInputActionOrigin_PS5_X :: 258;
    k_EInputActionOrigin_PS5_Circle :: 259;
    k_EInputActionOrigin_PS5_Triangle :: 260;
    k_EInputActionOrigin_PS5_Square :: 261;
    k_EInputActionOrigin_PS5_LeftBumper :: 262;
    k_EInputActionOrigin_PS5_RightBumper :: 263;
    k_EInputActionOrigin_PS5_Option :: 264;
    k_EInputActionOrigin_PS5_Create :: 265;
    k_EInputActionOrigin_PS5_Mute :: 266;
    k_EInputActionOrigin_PS5_LeftPad_Touch :: 267;
    k_EInputActionOrigin_PS5_LeftPad_Swipe :: 268;
    k_EInputActionOrigin_PS5_LeftPad_Click :: 269;
    k_EInputActionOrigin_PS5_LeftPad_DPadNorth :: 270;
    k_EInputActionOrigin_PS5_LeftPad_DPadSouth :: 271;
    k_EInputActionOrigin_PS5_LeftPad_DPadWest :: 272;
    k_EInputActionOrigin_PS5_LeftPad_DPadEast :: 273;
    k_EInputActionOrigin_PS5_RightPad_Touch :: 274;
    k_EInputActionOrigin_PS5_RightPad_Swipe :: 275;
    k_EInputActionOrigin_PS5_RightPad_Click :: 276;
    k_EInputActionOrigin_PS5_RightPad_DPadNorth :: 277;
    k_EInputActionOrigin_PS5_RightPad_DPadSouth :: 278;
    k_EInputActionOrigin_PS5_RightPad_DPadWest :: 279;
    k_EInputActionOrigin_PS5_RightPad_DPadEast :: 280;
    k_EInputActionOrigin_PS5_CenterPad_Touch :: 281;
    k_EInputActionOrigin_PS5_CenterPad_Swipe :: 282;
    k_EInputActionOrigin_PS5_CenterPad_Click :: 283;
    k_EInputActionOrigin_PS5_CenterPad_DPadNorth :: 284;
    k_EInputActionOrigin_PS5_CenterPad_DPadSouth :: 285;
    k_EInputActionOrigin_PS5_CenterPad_DPadWest :: 286;
    k_EInputActionOrigin_PS5_CenterPad_DPadEast :: 287;
    k_EInputActionOrigin_PS5_LeftTrigger_Pull :: 288;
    k_EInputActionOrigin_PS5_LeftTrigger_Click :: 289;
    k_EInputActionOrigin_PS5_RightTrigger_Pull :: 290;
    k_EInputActionOrigin_PS5_RightTrigger_Click :: 291;
    k_EInputActionOrigin_PS5_LeftStick_Move :: 292;
    k_EInputActionOrigin_PS5_LeftStick_Click :: 293;
    k_EInputActionOrigin_PS5_LeftStick_DPadNorth :: 294;
    k_EInputActionOrigin_PS5_LeftStick_DPadSouth :: 295;
    k_EInputActionOrigin_PS5_LeftStick_DPadWest :: 296;
    k_EInputActionOrigin_PS5_LeftStick_DPadEast :: 297;
    k_EInputActionOrigin_PS5_RightStick_Move :: 298;
    k_EInputActionOrigin_PS5_RightStick_Click :: 299;
    k_EInputActionOrigin_PS5_RightStick_DPadNorth :: 300;
    k_EInputActionOrigin_PS5_RightStick_DPadSouth :: 301;
    k_EInputActionOrigin_PS5_RightStick_DPadWest :: 302;
    k_EInputActionOrigin_PS5_RightStick_DPadEast :: 303;
    k_EInputActionOrigin_PS5_DPad_North :: 304;
    k_EInputActionOrigin_PS5_DPad_South :: 305;
    k_EInputActionOrigin_PS5_DPad_West :: 306;
    k_EInputActionOrigin_PS5_DPad_East :: 307;
    k_EInputActionOrigin_PS5_Gyro_Move :: 308;
    k_EInputActionOrigin_PS5_Gyro_Pitch :: 309;
    k_EInputActionOrigin_PS5_Gyro_Yaw :: 310;
    k_EInputActionOrigin_PS5_Gyro_Roll :: 311;
    k_EInputActionOrigin_PS5_DPad_Move :: 312;
    k_EInputActionOrigin_PS5_LeftGrip :: 313;
    k_EInputActionOrigin_PS5_RightGrip :: 314;
    k_EInputActionOrigin_PS5_LeftFn :: 315;
    k_EInputActionOrigin_PS5_RightFn :: 316;
    k_EInputActionOrigin_PS5_Reserved5 :: 317;
    k_EInputActionOrigin_PS5_Reserved6 :: 318;
    k_EInputActionOrigin_PS5_Reserved7 :: 319;
    k_EInputActionOrigin_PS5_Reserved8 :: 320;
    k_EInputActionOrigin_PS5_Reserved9 :: 321;
    k_EInputActionOrigin_PS5_Reserved10 :: 322;
    k_EInputActionOrigin_PS5_Reserved11 :: 323;
    k_EInputActionOrigin_PS5_Reserved12 :: 324;
    k_EInputActionOrigin_PS5_Reserved13 :: 325;
    k_EInputActionOrigin_PS5_Reserved14 :: 326;
    k_EInputActionOrigin_PS5_Reserved15 :: 327;
    k_EInputActionOrigin_PS5_Reserved16 :: 328;
    k_EInputActionOrigin_PS5_Reserved17 :: 329;
    k_EInputActionOrigin_PS5_Reserved18 :: 330;
    k_EInputActionOrigin_PS5_Reserved19 :: 331;
    k_EInputActionOrigin_PS5_Reserved20 :: 332;
    k_EInputActionOrigin_SteamDeck_A :: 333;
    k_EInputActionOrigin_SteamDeck_B :: 334;
    k_EInputActionOrigin_SteamDeck_X :: 335;
    k_EInputActionOrigin_SteamDeck_Y :: 336;
    k_EInputActionOrigin_SteamDeck_L1 :: 337;
    k_EInputActionOrigin_SteamDeck_R1 :: 338;
    k_EInputActionOrigin_SteamDeck_Menu :: 339;
    k_EInputActionOrigin_SteamDeck_View :: 340;
    k_EInputActionOrigin_SteamDeck_LeftPad_Touch :: 341;
    k_EInputActionOrigin_SteamDeck_LeftPad_Swipe :: 342;
    k_EInputActionOrigin_SteamDeck_LeftPad_Click :: 343;
    k_EInputActionOrigin_SteamDeck_LeftPad_DPadNorth :: 344;
    k_EInputActionOrigin_SteamDeck_LeftPad_DPadSouth :: 345;
    k_EInputActionOrigin_SteamDeck_LeftPad_DPadWest :: 346;
    k_EInputActionOrigin_SteamDeck_LeftPad_DPadEast :: 347;
    k_EInputActionOrigin_SteamDeck_RightPad_Touch :: 348;
    k_EInputActionOrigin_SteamDeck_RightPad_Swipe :: 349;
    k_EInputActionOrigin_SteamDeck_RightPad_Click :: 350;
    k_EInputActionOrigin_SteamDeck_RightPad_DPadNorth :: 351;
    k_EInputActionOrigin_SteamDeck_RightPad_DPadSouth :: 352;
    k_EInputActionOrigin_SteamDeck_RightPad_DPadWest :: 353;
    k_EInputActionOrigin_SteamDeck_RightPad_DPadEast :: 354;
    k_EInputActionOrigin_SteamDeck_L2_SoftPull :: 355;
    k_EInputActionOrigin_SteamDeck_L2 :: 356;
    k_EInputActionOrigin_SteamDeck_R2_SoftPull :: 357;
    k_EInputActionOrigin_SteamDeck_R2 :: 358;
    k_EInputActionOrigin_SteamDeck_LeftStick_Move :: 359;
    k_EInputActionOrigin_SteamDeck_L3 :: 360;
    k_EInputActionOrigin_SteamDeck_LeftStick_DPadNorth :: 361;
    k_EInputActionOrigin_SteamDeck_LeftStick_DPadSouth :: 362;
    k_EInputActionOrigin_SteamDeck_LeftStick_DPadWest :: 363;
    k_EInputActionOrigin_SteamDeck_LeftStick_DPadEast :: 364;
    k_EInputActionOrigin_SteamDeck_LeftStick_Touch :: 365;
    k_EInputActionOrigin_SteamDeck_RightStick_Move :: 366;
    k_EInputActionOrigin_SteamDeck_R3 :: 367;
    k_EInputActionOrigin_SteamDeck_RightStick_DPadNorth :: 368;
    k_EInputActionOrigin_SteamDeck_RightStick_DPadSouth :: 369;
    k_EInputActionOrigin_SteamDeck_RightStick_DPadWest :: 370;
    k_EInputActionOrigin_SteamDeck_RightStick_DPadEast :: 371;
    k_EInputActionOrigin_SteamDeck_RightStick_Touch :: 372;
    k_EInputActionOrigin_SteamDeck_L4 :: 373;
    k_EInputActionOrigin_SteamDeck_R4 :: 374;
    k_EInputActionOrigin_SteamDeck_L5 :: 375;
    k_EInputActionOrigin_SteamDeck_R5 :: 376;
    k_EInputActionOrigin_SteamDeck_DPad_Move :: 377;
    k_EInputActionOrigin_SteamDeck_DPad_North :: 378;
    k_EInputActionOrigin_SteamDeck_DPad_South :: 379;
    k_EInputActionOrigin_SteamDeck_DPad_West :: 380;
    k_EInputActionOrigin_SteamDeck_DPad_East :: 381;
    k_EInputActionOrigin_SteamDeck_Gyro_Move :: 382;
    k_EInputActionOrigin_SteamDeck_Gyro_Pitch :: 383;
    k_EInputActionOrigin_SteamDeck_Gyro_Yaw :: 384;
    k_EInputActionOrigin_SteamDeck_Gyro_Roll :: 385;
    k_EInputActionOrigin_SteamDeck_Reserved1 :: 386;
    k_EInputActionOrigin_SteamDeck_Reserved2 :: 387;
    k_EInputActionOrigin_SteamDeck_Reserved3 :: 388;
    k_EInputActionOrigin_SteamDeck_Reserved4 :: 389;
    k_EInputActionOrigin_SteamDeck_Reserved5 :: 390;
    k_EInputActionOrigin_SteamDeck_Reserved6 :: 391;
    k_EInputActionOrigin_SteamDeck_Reserved7 :: 392;
    k_EInputActionOrigin_SteamDeck_Reserved8 :: 393;
    k_EInputActionOrigin_SteamDeck_Reserved9 :: 394;
    k_EInputActionOrigin_SteamDeck_Reserved10 :: 395;
    k_EInputActionOrigin_SteamDeck_Reserved11 :: 396;
    k_EInputActionOrigin_SteamDeck_Reserved12 :: 397;
    k_EInputActionOrigin_SteamDeck_Reserved13 :: 398;
    k_EInputActionOrigin_SteamDeck_Reserved14 :: 399;
    k_EInputActionOrigin_SteamDeck_Reserved15 :: 400;
    k_EInputActionOrigin_SteamDeck_Reserved16 :: 401;
    k_EInputActionOrigin_SteamDeck_Reserved17 :: 402;
    k_EInputActionOrigin_SteamDeck_Reserved18 :: 403;
    k_EInputActionOrigin_SteamDeck_Reserved19 :: 404;
    k_EInputActionOrigin_SteamDeck_Reserved20 :: 405;
    k_EInputActionOrigin_Horipad_M1 :: 406;
    k_EInputActionOrigin_Horipad_M2 :: 407;
    k_EInputActionOrigin_Horipad_L4 :: 408;
    k_EInputActionOrigin_Horipad_R4 :: 409;
    k_EInputActionOrigin_LenovoLegionGo_A :: 410;
    k_EInputActionOrigin_LenovoLegionGo_B :: 411;
    k_EInputActionOrigin_LenovoLegionGo_X :: 412;
    k_EInputActionOrigin_LenovoLegionGo_Y :: 413;
    k_EInputActionOrigin_LenovoLegionGo_LB :: 414;
    k_EInputActionOrigin_LenovoLegionGo_RB :: 415;
    k_EInputActionOrigin_LenovoLegionGo_Menu :: 416;
    k_EInputActionOrigin_LenovoLegionGo_View :: 417;
    k_EInputActionOrigin_LenovoLegionGo_LeftPad_Touch :: 418;
    k_EInputActionOrigin_LenovoLegionGo_LeftPad_Swipe :: 419;
    k_EInputActionOrigin_LenovoLegionGo_LeftPad_Click :: 420;
    k_EInputActionOrigin_LenovoLegionGo_LeftPad_DPadNorth :: 421;
    k_EInputActionOrigin_LenovoLegionGo_LeftPad_DPadSouth :: 422;
    k_EInputActionOrigin_LenovoLegionGo_LeftPad_DPadWest :: 423;
    k_EInputActionOrigin_LenovoLegionGo_LeftPad_DPadEast :: 424;
    k_EInputActionOrigin_LenovoLegionGo_RightPad_Touch :: 425;
    k_EInputActionOrigin_LenovoLegionGo_RightPad_Swipe :: 426;
    k_EInputActionOrigin_LenovoLegionGo_RightPad_Click :: 427;
    k_EInputActionOrigin_LenovoLegionGo_RightPad_DPadNorth :: 428;
    k_EInputActionOrigin_LenovoLegionGo_RightPad_DPadSouth :: 429;
    k_EInputActionOrigin_LenovoLegionGo_RightPad_DPadWest :: 430;
    k_EInputActionOrigin_LenovoLegionGo_RightPad_DPadEast :: 431;
    k_EInputActionOrigin_LenovoLegionGo_LT_SoftPull :: 432;
    k_EInputActionOrigin_LenovoLegionGo_LT :: 433;
    k_EInputActionOrigin_LenovoLegionGo_RT_SoftPull :: 434;
    k_EInputActionOrigin_LenovoLegionGo_RT :: 435;
    k_EInputActionOrigin_LenovoLegionGo_LeftStick_Move :: 436;
    k_EInputActionOrigin_LenovoLegionGo_LS :: 437;
    k_EInputActionOrigin_LenovoLegionGo_LeftStick_DPadNorth :: 438;
    k_EInputActionOrigin_LenovoLegionGo_LeftStick_DPadSouth :: 439;
    k_EInputActionOrigin_LenovoLegionGo_LeftStick_DPadWest :: 440;
    k_EInputActionOrigin_LenovoLegionGo_LeftStick_DPadEast :: 441;
    k_EInputActionOrigin_LenovoLegionGo_RightStick_Move :: 442;
    k_EInputActionOrigin_LenovoLegionGo_RS :: 443;
    k_EInputActionOrigin_LenovoLegionGo_RightStick_DPadNorth :: 444;
    k_EInputActionOrigin_LenovoLegionGo_RightStick_DPadSouth :: 445;
    k_EInputActionOrigin_LenovoLegionGo_RightStick_DPadWest :: 446;
    k_EInputActionOrigin_LenovoLegionGo_RightStick_DPadEast :: 447;
    k_EInputActionOrigin_LenovoLegionGo_Y1 :: 448;
    k_EInputActionOrigin_LenovoLegionGo_Y2 :: 449;
    k_EInputActionOrigin_LenovoLegionGo_DPad_Move :: 450;
    k_EInputActionOrigin_LenovoLegionGo_DPad_North :: 451;
    k_EInputActionOrigin_LenovoLegionGo_DPad_South :: 452;
    k_EInputActionOrigin_LenovoLegionGo_DPad_West :: 453;
    k_EInputActionOrigin_LenovoLegionGo_DPad_East :: 454;
    k_EInputActionOrigin_LenovoLegionGo_Gyro_Move :: 455;
    k_EInputActionOrigin_LenovoLegionGo_Gyro_Pitch :: 456;
    k_EInputActionOrigin_LenovoLegionGo_Gyro_Yaw :: 457;
    k_EInputActionOrigin_LenovoLegionGo_Gyro_Roll :: 458;
    k_EInputActionOrigin_LenovoLegionGo_Reserved1 :: 459;
    k_EInputActionOrigin_LenovoLegionGo_Reserved2 :: 460;
    k_EInputActionOrigin_LenovoLegionGo_Reserved3 :: 461;
    k_EInputActionOrigin_LenovoLegionGo_Reserved4 :: 462;
    k_EInputActionOrigin_LenovoLegionGo_Reserved5 :: 463;
    k_EInputActionOrigin_LenovoLegionGo_Reserved6 :: 464;
    k_EInputActionOrigin_LenovoLegionGo_Reserved7 :: 465;
    k_EInputActionOrigin_LenovoLegionGo_Reserved8 :: 466;
    k_EInputActionOrigin_LenovoLegionGo_Reserved9 :: 467;
    k_EInputActionOrigin_LenovoLegionGo_Reserved10 :: 468;
    k_EInputActionOrigin_LenovoLegionGo_Reserved11 :: 469;
    k_EInputActionOrigin_LenovoLegionGo_Reserved12 :: 470;
    k_EInputActionOrigin_LenovoLegionGo_Reserved13 :: 471;
    k_EInputActionOrigin_LenovoLegionGo_Reserved14 :: 472;
    k_EInputActionOrigin_LenovoLegionGo_Reserved15 :: 473;
    k_EInputActionOrigin_LenovoLegionGo_Reserved16 :: 474;
    k_EInputActionOrigin_LenovoLegionGo_Reserved17 :: 475;
    k_EInputActionOrigin_LenovoLegionGo_Reserved18 :: 476;
    k_EInputActionOrigin_LenovoLegionGo_Reserved19 :: 477;
    k_EInputActionOrigin_LenovoLegionGo_Reserved20 :: 478;
    k_EInputActionOrigin_Generic_L4 :: 479;
    k_EInputActionOrigin_Generic_R4 :: 480;
    k_EInputActionOrigin_Generic_L5 :: 481;
    k_EInputActionOrigin_Generic_R5 :: 482;
    k_EInputActionOrigin_Generic_PL :: 483;
    k_EInputActionOrigin_Generic_PR :: 484;
    k_EInputActionOrigin_Generic_C :: 485;
    k_EInputActionOrigin_Generic_Z :: 486;
    k_EInputActionOrigin_Generic_MISC1 :: 487;
    k_EInputActionOrigin_Generic_MISC2 :: 488;
    k_EInputActionOrigin_Generic_MISC3 :: 489;
    k_EInputActionOrigin_Generic_MISC4 :: 490;
    k_EInputActionOrigin_Generic_MISC5 :: 491;
    k_EInputActionOrigin_Generic_MISC6 :: 492;
    k_EInputActionOrigin_Generic_MISC7 :: 493;
    k_EInputActionOrigin_Generic_MISC8 :: 494;
    k_EInputActionOrigin_Switch2_A :: 495;
    k_EInputActionOrigin_Switch2_B :: 496;
    k_EInputActionOrigin_Switch2_X :: 497;
    k_EInputActionOrigin_Switch2_Y :: 498;
    k_EInputActionOrigin_Switch2_LeftBumper :: 499;
    k_EInputActionOrigin_Switch2_RightBumper :: 500;
    k_EInputActionOrigin_Switch2_Plus :: 501;
    k_EInputActionOrigin_Switch2_Minus :: 502;
    k_EInputActionOrigin_Switch2_Capture :: 503;
    k_EInputActionOrigin_Switch2_LeftTrigger_Pull :: 504;
    k_EInputActionOrigin_Switch2_LeftTrigger_Click :: 505;
    k_EInputActionOrigin_Switch2_RightTrigger_Pull :: 506;
    k_EInputActionOrigin_Switch2_RightTrigger_Click :: 507;
    k_EInputActionOrigin_Switch2_LeftStick_Move :: 508;
    k_EInputActionOrigin_Switch2_LeftStick_Click :: 509;
    k_EInputActionOrigin_Switch2_LeftStick_DPadNorth :: 510;
    k_EInputActionOrigin_Switch2_LeftStick_DPadSouth :: 511;
    k_EInputActionOrigin_Switch2_LeftStick_DPadWest :: 512;
    k_EInputActionOrigin_Switch2_LeftStick_DPadEast :: 513;
    k_EInputActionOrigin_Switch2_RightStick_Move :: 514;
    k_EInputActionOrigin_Switch2_RightStick_Click :: 515;
    k_EInputActionOrigin_Switch2_RightStick_DPadNorth :: 516;
    k_EInputActionOrigin_Switch2_RightStick_DPadSouth :: 517;
    k_EInputActionOrigin_Switch2_RightStick_DPadWest :: 518;
    k_EInputActionOrigin_Switch2_RightStick_DPadEast :: 519;
    k_EInputActionOrigin_Switch2_DPad_Move :: 520;
    k_EInputActionOrigin_Switch2_DPad_North :: 521;
    k_EInputActionOrigin_Switch2_DPad_South :: 522;
    k_EInputActionOrigin_Switch2_DPad_West :: 523;
    k_EInputActionOrigin_Switch2_DPad_East :: 524;
    k_EInputActionOrigin_Switch2_ProGyro_Move :: 525;
    k_EInputActionOrigin_Switch2_ProGyro_Pitch :: 526;
    k_EInputActionOrigin_Switch2_ProGyro_Yaw :: 527;
    k_EInputActionOrigin_Switch2_ProGyro_Roll :: 528;
    k_EInputActionOrigin_Switch2_GL :: 529;
    k_EInputActionOrigin_Switch2_GR :: 530;
    k_EInputActionOrigin_Switch2_C :: 531;
    k_EInputActionOrigin_Switch2_Reserved1 :: 532;
    k_EInputActionOrigin_Switch2_Reserved2 :: 533;
    k_EInputActionOrigin_Switch2_Reserved3 :: 534;
    k_EInputActionOrigin_Switch2_Reserved4 :: 535;
    k_EInputActionOrigin_Switch2_Reserved5 :: 536;
    k_EInputActionOrigin_Switch2_Reserved6 :: 537;
    k_EInputActionOrigin_Switch2_Reserved7 :: 538;
    k_EInputActionOrigin_Switch2_Reserved8 :: 539;
    k_EInputActionOrigin_Switch2_Reserved9 :: 540;
    k_EInputActionOrigin_Switch2_Reserved10 :: 541;
    k_EInputActionOrigin_SteamController2026_A :: 542;
    k_EInputActionOrigin_SteamController2026_B :: 543;
    k_EInputActionOrigin_SteamController2026_X :: 544;
    k_EInputActionOrigin_SteamController2026_Y :: 545;
    k_EInputActionOrigin_SteamController2026_L1 :: 546;
    k_EInputActionOrigin_SteamController2026_R1 :: 547;
    k_EInputActionOrigin_SteamController2026_Menu :: 548;
    k_EInputActionOrigin_SteamController2026_View :: 549;
    k_EInputActionOrigin_SteamController2026_LeftPad_Touch :: 550;
    k_EInputActionOrigin_SteamController2026_LeftPad_Swipe :: 551;
    k_EInputActionOrigin_SteamController2026_LeftPad_Click :: 552;
    k_EInputActionOrigin_SteamController2026_LeftPad_DPadNorth :: 553;
    k_EInputActionOrigin_SteamController2026_LeftPad_DPadSouth :: 554;
    k_EInputActionOrigin_SteamController2026_LeftPad_DPadWest :: 555;
    k_EInputActionOrigin_SteamController2026_LeftPad_DPadEast :: 556;
    k_EInputActionOrigin_SteamController2026_RightPad_Touch :: 557;
    k_EInputActionOrigin_SteamController2026_RightPad_Swipe :: 558;
    k_EInputActionOrigin_SteamController2026_RightPad_Click :: 559;
    k_EInputActionOrigin_SteamController2026_RightPad_DPadNorth :: 560;
    k_EInputActionOrigin_SteamController2026_RightPad_DPadSouth :: 561;
    k_EInputActionOrigin_SteamController2026_RightPad_DPadWest :: 562;
    k_EInputActionOrigin_SteamController2026_RightPad_DPadEast :: 563;
    k_EInputActionOrigin_SteamController2026_L2_SoftPull :: 564;
    k_EInputActionOrigin_SteamController2026_L2 :: 565;
    k_EInputActionOrigin_SteamController2026_R2_SoftPull :: 566;
    k_EInputActionOrigin_SteamController2026_R2 :: 567;
    k_EInputActionOrigin_SteamController2026_LeftStick_Move :: 568;
    k_EInputActionOrigin_SteamController2026_L3 :: 569;
    k_EInputActionOrigin_SteamController2026_LeftStick_DPadNorth :: 570;
    k_EInputActionOrigin_SteamController2026_LeftStick_DPadSouth :: 571;
    k_EInputActionOrigin_SteamController2026_LeftStick_DPadWest :: 572;
    k_EInputActionOrigin_SteamController2026_LeftStick_DPadEast :: 573;
    k_EInputActionOrigin_SteamController2026_LeftStick_Touch :: 574;
    k_EInputActionOrigin_SteamController2026_RightStick_Move :: 575;
    k_EInputActionOrigin_SteamController2026_R3 :: 576;
    k_EInputActionOrigin_SteamController2026_RightStick_DPadNorth :: 577;
    k_EInputActionOrigin_SteamController2026_RightStick_DPadSouth :: 578;
    k_EInputActionOrigin_SteamController2026_RightStick_DPadWest :: 579;
    k_EInputActionOrigin_SteamController2026_RightStick_DPadEast :: 580;
    k_EInputActionOrigin_SteamController2026_RightStick_Touch :: 581;
    k_EInputActionOrigin_SteamController2026_L4 :: 582;
    k_EInputActionOrigin_SteamController2026_R4 :: 583;
    k_EInputActionOrigin_SteamController2026_L5 :: 584;
    k_EInputActionOrigin_SteamController2026_R5 :: 585;
    k_EInputActionOrigin_SteamController2026_DPad_Move :: 586;
    k_EInputActionOrigin_SteamController2026_DPad_North :: 587;
    k_EInputActionOrigin_SteamController2026_DPad_South :: 588;
    k_EInputActionOrigin_SteamController2026_DPad_West :: 589;
    k_EInputActionOrigin_SteamController2026_DPad_East :: 590;
    k_EInputActionOrigin_SteamController2026_Gyro_Move :: 591;
    k_EInputActionOrigin_SteamController2026_Gyro_Pitch :: 592;
    k_EInputActionOrigin_SteamController2026_Gyro_Yaw :: 593;
    k_EInputActionOrigin_SteamController2026_Gyro_Roll :: 594;
    k_EInputActionOrigin_SteamController2026_LGrip :: 595;
    k_EInputActionOrigin_SteamController2026_RGrip :: 596;
    k_EInputActionOrigin_SteamController2026_Reserved1 :: 597;
    k_EInputActionOrigin_SteamController2026_Reserved2 :: 598;
    k_EInputActionOrigin_SteamController2026_Reserved3 :: 599;
    k_EInputActionOrigin_SteamController2026_Reserved4 :: 600;
    k_EInputActionOrigin_SteamController2026_Reserved5 :: 601;
    k_EInputActionOrigin_SteamController2026_Reserved6 :: 602;
    k_EInputActionOrigin_SteamController2026_Reserved7 :: 603;
    k_EInputActionOrigin_SteamController2026_Reserved8 :: 604;
    k_EInputActionOrigin_SteamController2026_Reserved9 :: 605;
    k_EInputActionOrigin_SteamController2026_Reserved10 :: 606;
    k_EInputActionOrigin_SteamController2026_Reserved11 :: 607;
    k_EInputActionOrigin_SteamController2026_Reserved12 :: 608;
    k_EInputActionOrigin_SteamController2026_Reserved13 :: 609;
    k_EInputActionOrigin_SteamController2026_Reserved14 :: 610;
    k_EInputActionOrigin_SteamController2026_Reserved15 :: 611;
    k_EInputActionOrigin_SteamController2026_Reserved16 :: 612;
    k_EInputActionOrigin_SteamController2026_Reserved17 :: 613;
    k_EInputActionOrigin_SteamController2026_Reserved18 :: 614;
    k_EInputActionOrigin_SteamController2026_Reserved19 :: 615;
    k_EInputActionOrigin_SteamController2026_Reserved20 :: 616;
    k_EInputActionOrigin_SteamFrameController_A_Click :: 617;
    k_EInputActionOrigin_SteamFrameController_A_Touch :: 618;
    k_EInputActionOrigin_SteamFrameController_B_Click :: 619;
    k_EInputActionOrigin_SteamFrameController_B_Touch :: 620;
    k_EInputActionOrigin_SteamFrameController_X_Click :: 621;
    k_EInputActionOrigin_SteamFrameController_X_Touch :: 622;
    k_EInputActionOrigin_SteamFrameController_Y_Click :: 623;
    k_EInputActionOrigin_SteamFrameController_Y_Touch :: 624;
    k_EInputActionOrigin_SteamFrameController_LeftTrigger_Pull :: 625;
    k_EInputActionOrigin_SteamFrameController_LeftTrigger_Click :: 626;
    k_EInputActionOrigin_SteamFrameController_LeftTrigger_Touch :: 627;
    k_EInputActionOrigin_SteamFrameController_RightTrigger_Pull :: 628;
    k_EInputActionOrigin_SteamFrameController_RightTrigger_Click :: 629;
    k_EInputActionOrigin_SteamFrameController_RightTrigger_Touch :: 630;
    k_EInputActionOrigin_SteamFrameController_Menu_Click :: 631;
    k_EInputActionOrigin_SteamFrameController_Menu_Touch :: 632;
    k_EInputActionOrigin_SteamFrameController_View_Click :: 633;
    k_EInputActionOrigin_SteamFrameController_View_Touch :: 634;
    k_EInputActionOrigin_SteamFrameController_LeftBumper_Click :: 635;
    k_EInputActionOrigin_SteamFrameController_LeftBumper_Touch :: 636;
    k_EInputActionOrigin_SteamFrameController_RightBumper_Click :: 637;
    k_EInputActionOrigin_SteamFrameController_RightBumper_Touch :: 638;
    k_EInputActionOrigin_SteamFrameController_LeftStick_Move :: 639;
    k_EInputActionOrigin_SteamFrameController_LeftStick_Click :: 640;
    k_EInputActionOrigin_SteamFrameController_LeftStick_DPadNorth :: 641;
    k_EInputActionOrigin_SteamFrameController_LeftStick_DPadSouth :: 642;
    k_EInputActionOrigin_SteamFrameController_LeftStick_DPadWest :: 643;
    k_EInputActionOrigin_SteamFrameController_LeftStick_DPadEast :: 644;
    k_EInputActionOrigin_SteamFrameController_LeftStick_Touch :: 645;
    k_EInputActionOrigin_SteamFrameController_RightStick_Move :: 646;
    k_EInputActionOrigin_SteamFrameController_RightStick_Click :: 647;
    k_EInputActionOrigin_SteamFrameController_RightStick_DPadNorth :: 648;
    k_EInputActionOrigin_SteamFrameController_RightStick_DPadSouth :: 649;
    k_EInputActionOrigin_SteamFrameController_RightStick_DPadWest :: 650;
    k_EInputActionOrigin_SteamFrameController_RightStick_DPadEast :: 651;
    k_EInputActionOrigin_SteamFrameController_RightStick_Touch :: 652;
    k_EInputActionOrigin_SteamFrameController_DPad_Move :: 653;
    k_EInputActionOrigin_SteamFrameController_DPad_North :: 654;
    k_EInputActionOrigin_SteamFrameController_DPad_South :: 655;
    k_EInputActionOrigin_SteamFrameController_DPad_West :: 656;
    k_EInputActionOrigin_SteamFrameController_DPad_East :: 657;
    k_EInputActionOrigin_SteamFrameController_DPad_Touch :: 658;
    k_EInputActionOrigin_SteamFrameController_LeftGyro_Move :: 659;
    k_EInputActionOrigin_SteamFrameController_LeftGyro_Pitch :: 660;
    k_EInputActionOrigin_SteamFrameController_LeftGyro_Yaw :: 661;
    k_EInputActionOrigin_SteamFrameController_LeftGyro_Roll :: 662;
    k_EInputActionOrigin_SteamFrameController_RightGyro_Move :: 663;
    k_EInputActionOrigin_SteamFrameController_RightGyro_Pitch :: 664;
    k_EInputActionOrigin_SteamFrameController_RightGyro_Yaw :: 665;
    k_EInputActionOrigin_SteamFrameController_RightGyro_Roll :: 666;
    k_EInputActionOrigin_SteamFrameController_LeftGrip_Pull :: 667;
    k_EInputActionOrigin_SteamFrameController_LeftGrip_Click :: 668;
    k_EInputActionOrigin_SteamFrameController_LeftGrip_Touch :: 669;
    k_EInputActionOrigin_SteamFrameController_RightGrip_Pull :: 670;
    k_EInputActionOrigin_SteamFrameController_RightGrip_Click :: 671;
    k_EInputActionOrigin_SteamFrameController_RightGrip_Touch :: 672;
    k_EInputActionOrigin_SteamFrameController_LeftThumbrest_Touch :: 673;
    k_EInputActionOrigin_SteamFrameController_RightThumbrest_Touch :: 674;
    k_EInputActionOrigin_SteamFrameController_Reserved1 :: 675;
    k_EInputActionOrigin_SteamFrameController_Reserved2 :: 676;
    k_EInputActionOrigin_SteamFrameController_Reserved3 :: 677;
    k_EInputActionOrigin_SteamFrameController_Reserved4 :: 678;
    k_EInputActionOrigin_SteamFrameController_Reserved5 :: 679;
    k_EInputActionOrigin_SteamFrameController_Reserved6 :: 680;
    k_EInputActionOrigin_SteamFrameController_Reserved7 :: 681;
    k_EInputActionOrigin_SteamFrameController_Reserved8 :: 682;
    k_EInputActionOrigin_SteamFrameController_Reserved9 :: 683;
    k_EInputActionOrigin_SteamFrameController_Reserved10 :: 684;
    k_EInputActionOrigin_SteamFrameController_Reserved11 :: 685;
    k_EInputActionOrigin_SteamFrameController_Reserved12 :: 686;
    k_EInputActionOrigin_SteamFrameController_Reserved13 :: 687;
    k_EInputActionOrigin_SteamFrameController_Reserved14 :: 688;
    k_EInputActionOrigin_SteamFrameController_Reserved15 :: 689;
    k_EInputActionOrigin_SteamFrameController_Reserved16 :: 690;
    k_EInputActionOrigin_SteamFrameController_Reserved17 :: 691;
    k_EInputActionOrigin_SteamFrameController_Reserved18 :: 692;
    k_EInputActionOrigin_SteamFrameController_Reserved19 :: 693;
    k_EInputActionOrigin_SteamFrameController_Reserved20 :: 694;
    k_EInputActionOrigin_Count :: 695;
    k_EInputActionOrigin_MaximumPossibleValue :: 32767;
}

EXboxOrigin :: enum s32 {
    k_EXboxOrigin_A :: 0;
    k_EXboxOrigin_B :: 1;
    k_EXboxOrigin_X :: 2;
    k_EXboxOrigin_Y :: 3;
    k_EXboxOrigin_LeftBumper :: 4;
    k_EXboxOrigin_RightBumper :: 5;
    k_EXboxOrigin_Menu :: 6;
    k_EXboxOrigin_View :: 7;
    k_EXboxOrigin_LeftTrigger_Pull :: 8;
    k_EXboxOrigin_LeftTrigger_Click :: 9;
    k_EXboxOrigin_RightTrigger_Pull :: 10;
    k_EXboxOrigin_RightTrigger_Click :: 11;
    k_EXboxOrigin_LeftStick_Move :: 12;
    k_EXboxOrigin_LeftStick_Click :: 13;
    k_EXboxOrigin_LeftStick_DPadNorth :: 14;
    k_EXboxOrigin_LeftStick_DPadSouth :: 15;
    k_EXboxOrigin_LeftStick_DPadWest :: 16;
    k_EXboxOrigin_LeftStick_DPadEast :: 17;
    k_EXboxOrigin_RightStick_Move :: 18;
    k_EXboxOrigin_RightStick_Click :: 19;
    k_EXboxOrigin_RightStick_DPadNorth :: 20;
    k_EXboxOrigin_RightStick_DPadSouth :: 21;
    k_EXboxOrigin_RightStick_DPadWest :: 22;
    k_EXboxOrigin_RightStick_DPadEast :: 23;
    k_EXboxOrigin_DPad_North :: 24;
    k_EXboxOrigin_DPad_South :: 25;
    k_EXboxOrigin_DPad_West :: 26;
    k_EXboxOrigin_DPad_East :: 27;
    k_EXboxOrigin_Count :: 28;
}

ESteamControllerPad :: enum s32 {
    k_ESteamControllerPad_Left :: 0;
    k_ESteamControllerPad_Right :: 1;
    k_ESteamControllerPad_Both :: 2;
    k_ESteamControllerGrip_Left :: 3;
    k_ESteamControllerGrip_Right :: 4;
    k_ESteamControllerGrip_Both :: 5;
}

EControllerHapticLocation :: enum s32 {
    k_EControllerHapticLocation_Left :: 1;
    k_EControllerHapticLocation_Right :: 2;
    k_EControllerHapticLocation_Both :: 3;
}

EControllerHapticType :: enum s32 {
    k_EControllerHapticType_Off :: 0;
    k_EControllerHapticType_Tick :: 1;
    k_EControllerHapticType_Click :: 2;
}

ESteamInputType :: enum s32 {
    k_ESteamInputType_Unknown :: 0;
    k_ESteamInputType_SteamController :: 1;
    k_ESteamInputType_XBox360Controller :: 2;
    k_ESteamInputType_XBoxOneController :: 3;
    k_ESteamInputType_GenericGamepad :: 4;
    k_ESteamInputType_PS4Controller :: 5;
    k_ESteamInputType_AppleMFiController :: 6;
    k_ESteamInputType_AndroidController :: 7;
    k_ESteamInputType_SwitchJoyConPair :: 8;
    k_ESteamInputType_SwitchJoyConSingle :: 9;
    k_ESteamInputType_SwitchProController :: 10;
    k_ESteamInputType_MobileTouch :: 11;
    k_ESteamInputType_PS3Controller :: 12;
    k_ESteamInputType_PS5Controller :: 13;
    k_ESteamInputType_SteamDeckController :: 14;
    k_ESteamInputType_SteamOSHandheld :: 15;
    k_ESteamInputType_Switch2ProController :: 16;
    k_ESteamInputType_SteamController2026 :: 17;
    k_ESteamInputType_SteamFrameControllerPair :: 18;
    k_ESteamInputType_Count :: 19;
    k_ESteamInputType_MaximumPossibleValue :: 255;
}

ESteamInputConfigurationEnableType :: enum s32 {
    k_ESteamInputConfigurationEnableType_None :: 0;
    k_ESteamInputConfigurationEnableType_Playstation :: 1;
    k_ESteamInputConfigurationEnableType_Xbox :: 2;
    k_ESteamInputConfigurationEnableType_Generic :: 4;
    k_ESteamInputConfigurationEnableType_Switch :: 8;
}

ESteamInputLEDFlag :: enum s32 {
    k_ESteamInputLEDFlag_SetColor :: 0;
    k_ESteamInputLEDFlag_RestoreUserDefault :: 1;
}

ESteamInputGlyphSize :: enum s32 {
    k_ESteamInputGlyphSize_Small :: 0;
    k_ESteamInputGlyphSize_Medium :: 1;
    k_ESteamInputGlyphSize_Large :: 2;
    k_ESteamInputGlyphSize_Count :: 3;
}

ESteamInputGlyphStyle :: enum s32 {
    ESteamInputGlyphStyle_Knockout :: 0;
    ESteamInputGlyphStyle_Light :: 1;
    ESteamInputGlyphStyle_Dark :: 2;
    ESteamInputGlyphStyle_NeutralColorABXY :: 16;
    ESteamInputGlyphStyle_SolidABXY :: 32;
}

ESteamInputActionEventType :: enum s32 {
    ESteamInputActionEventType_DigitalAction :: 0;
    ESteamInputActionEventType_AnalogAction :: 1;
}

EControllerActionOrigin :: enum s32 {
    k_EControllerActionOrigin_None :: 0;
    k_EControllerActionOrigin_A :: 1;
    k_EControllerActionOrigin_B :: 2;
    k_EControllerActionOrigin_X :: 3;
    k_EControllerActionOrigin_Y :: 4;
    k_EControllerActionOrigin_LeftBumper :: 5;
    k_EControllerActionOrigin_RightBumper :: 6;
    k_EControllerActionOrigin_LeftGrip :: 7;
    k_EControllerActionOrigin_RightGrip :: 8;
    k_EControllerActionOrigin_Start :: 9;
    k_EControllerActionOrigin_Back :: 10;
    k_EControllerActionOrigin_LeftPad_Touch :: 11;
    k_EControllerActionOrigin_LeftPad_Swipe :: 12;
    k_EControllerActionOrigin_LeftPad_Click :: 13;
    k_EControllerActionOrigin_LeftPad_DPadNorth :: 14;
    k_EControllerActionOrigin_LeftPad_DPadSouth :: 15;
    k_EControllerActionOrigin_LeftPad_DPadWest :: 16;
    k_EControllerActionOrigin_LeftPad_DPadEast :: 17;
    k_EControllerActionOrigin_RightPad_Touch :: 18;
    k_EControllerActionOrigin_RightPad_Swipe :: 19;
    k_EControllerActionOrigin_RightPad_Click :: 20;
    k_EControllerActionOrigin_RightPad_DPadNorth :: 21;
    k_EControllerActionOrigin_RightPad_DPadSouth :: 22;
    k_EControllerActionOrigin_RightPad_DPadWest :: 23;
    k_EControllerActionOrigin_RightPad_DPadEast :: 24;
    k_EControllerActionOrigin_LeftTrigger_Pull :: 25;
    k_EControllerActionOrigin_LeftTrigger_Click :: 26;
    k_EControllerActionOrigin_RightTrigger_Pull :: 27;
    k_EControllerActionOrigin_RightTrigger_Click :: 28;
    k_EControllerActionOrigin_LeftStick_Move :: 29;
    k_EControllerActionOrigin_LeftStick_Click :: 30;
    k_EControllerActionOrigin_LeftStick_DPadNorth :: 31;
    k_EControllerActionOrigin_LeftStick_DPadSouth :: 32;
    k_EControllerActionOrigin_LeftStick_DPadWest :: 33;
    k_EControllerActionOrigin_LeftStick_DPadEast :: 34;
    k_EControllerActionOrigin_Gyro_Move :: 35;
    k_EControllerActionOrigin_Gyro_Pitch :: 36;
    k_EControllerActionOrigin_Gyro_Yaw :: 37;
    k_EControllerActionOrigin_Gyro_Roll :: 38;
    k_EControllerActionOrigin_PS4_X :: 39;
    k_EControllerActionOrigin_PS4_Circle :: 40;
    k_EControllerActionOrigin_PS4_Triangle :: 41;
    k_EControllerActionOrigin_PS4_Square :: 42;
    k_EControllerActionOrigin_PS4_LeftBumper :: 43;
    k_EControllerActionOrigin_PS4_RightBumper :: 44;
    k_EControllerActionOrigin_PS4_Options :: 45;
    k_EControllerActionOrigin_PS4_Share :: 46;
    k_EControllerActionOrigin_PS4_LeftPad_Touch :: 47;
    k_EControllerActionOrigin_PS4_LeftPad_Swipe :: 48;
    k_EControllerActionOrigin_PS4_LeftPad_Click :: 49;
    k_EControllerActionOrigin_PS4_LeftPad_DPadNorth :: 50;
    k_EControllerActionOrigin_PS4_LeftPad_DPadSouth :: 51;
    k_EControllerActionOrigin_PS4_LeftPad_DPadWest :: 52;
    k_EControllerActionOrigin_PS4_LeftPad_DPadEast :: 53;
    k_EControllerActionOrigin_PS4_RightPad_Touch :: 54;
    k_EControllerActionOrigin_PS4_RightPad_Swipe :: 55;
    k_EControllerActionOrigin_PS4_RightPad_Click :: 56;
    k_EControllerActionOrigin_PS4_RightPad_DPadNorth :: 57;
    k_EControllerActionOrigin_PS4_RightPad_DPadSouth :: 58;
    k_EControllerActionOrigin_PS4_RightPad_DPadWest :: 59;
    k_EControllerActionOrigin_PS4_RightPad_DPadEast :: 60;
    k_EControllerActionOrigin_PS4_CenterPad_Touch :: 61;
    k_EControllerActionOrigin_PS4_CenterPad_Swipe :: 62;
    k_EControllerActionOrigin_PS4_CenterPad_Click :: 63;
    k_EControllerActionOrigin_PS4_CenterPad_DPadNorth :: 64;
    k_EControllerActionOrigin_PS4_CenterPad_DPadSouth :: 65;
    k_EControllerActionOrigin_PS4_CenterPad_DPadWest :: 66;
    k_EControllerActionOrigin_PS4_CenterPad_DPadEast :: 67;
    k_EControllerActionOrigin_PS4_LeftTrigger_Pull :: 68;
    k_EControllerActionOrigin_PS4_LeftTrigger_Click :: 69;
    k_EControllerActionOrigin_PS4_RightTrigger_Pull :: 70;
    k_EControllerActionOrigin_PS4_RightTrigger_Click :: 71;
    k_EControllerActionOrigin_PS4_LeftStick_Move :: 72;
    k_EControllerActionOrigin_PS4_LeftStick_Click :: 73;
    k_EControllerActionOrigin_PS4_LeftStick_DPadNorth :: 74;
    k_EControllerActionOrigin_PS4_LeftStick_DPadSouth :: 75;
    k_EControllerActionOrigin_PS4_LeftStick_DPadWest :: 76;
    k_EControllerActionOrigin_PS4_LeftStick_DPadEast :: 77;
    k_EControllerActionOrigin_PS4_RightStick_Move :: 78;
    k_EControllerActionOrigin_PS4_RightStick_Click :: 79;
    k_EControllerActionOrigin_PS4_RightStick_DPadNorth :: 80;
    k_EControllerActionOrigin_PS4_RightStick_DPadSouth :: 81;
    k_EControllerActionOrigin_PS4_RightStick_DPadWest :: 82;
    k_EControllerActionOrigin_PS4_RightStick_DPadEast :: 83;
    k_EControllerActionOrigin_PS4_DPad_North :: 84;
    k_EControllerActionOrigin_PS4_DPad_South :: 85;
    k_EControllerActionOrigin_PS4_DPad_West :: 86;
    k_EControllerActionOrigin_PS4_DPad_East :: 87;
    k_EControllerActionOrigin_PS4_Gyro_Move :: 88;
    k_EControllerActionOrigin_PS4_Gyro_Pitch :: 89;
    k_EControllerActionOrigin_PS4_Gyro_Yaw :: 90;
    k_EControllerActionOrigin_PS4_Gyro_Roll :: 91;
    k_EControllerActionOrigin_XBoxOne_A :: 92;
    k_EControllerActionOrigin_XBoxOne_B :: 93;
    k_EControllerActionOrigin_XBoxOne_X :: 94;
    k_EControllerActionOrigin_XBoxOne_Y :: 95;
    k_EControllerActionOrigin_XBoxOne_LeftBumper :: 96;
    k_EControllerActionOrigin_XBoxOne_RightBumper :: 97;
    k_EControllerActionOrigin_XBoxOne_Menu :: 98;
    k_EControllerActionOrigin_XBoxOne_View :: 99;
    k_EControllerActionOrigin_XBoxOne_LeftTrigger_Pull :: 100;
    k_EControllerActionOrigin_XBoxOne_LeftTrigger_Click :: 101;
    k_EControllerActionOrigin_XBoxOne_RightTrigger_Pull :: 102;
    k_EControllerActionOrigin_XBoxOne_RightTrigger_Click :: 103;
    k_EControllerActionOrigin_XBoxOne_LeftStick_Move :: 104;
    k_EControllerActionOrigin_XBoxOne_LeftStick_Click :: 105;
    k_EControllerActionOrigin_XBoxOne_LeftStick_DPadNorth :: 106;
    k_EControllerActionOrigin_XBoxOne_LeftStick_DPadSouth :: 107;
    k_EControllerActionOrigin_XBoxOne_LeftStick_DPadWest :: 108;
    k_EControllerActionOrigin_XBoxOne_LeftStick_DPadEast :: 109;
    k_EControllerActionOrigin_XBoxOne_RightStick_Move :: 110;
    k_EControllerActionOrigin_XBoxOne_RightStick_Click :: 111;
    k_EControllerActionOrigin_XBoxOne_RightStick_DPadNorth :: 112;
    k_EControllerActionOrigin_XBoxOne_RightStick_DPadSouth :: 113;
    k_EControllerActionOrigin_XBoxOne_RightStick_DPadWest :: 114;
    k_EControllerActionOrigin_XBoxOne_RightStick_DPadEast :: 115;
    k_EControllerActionOrigin_XBoxOne_DPad_North :: 116;
    k_EControllerActionOrigin_XBoxOne_DPad_South :: 117;
    k_EControllerActionOrigin_XBoxOne_DPad_West :: 118;
    k_EControllerActionOrigin_XBoxOne_DPad_East :: 119;
    k_EControllerActionOrigin_XBox360_A :: 120;
    k_EControllerActionOrigin_XBox360_B :: 121;
    k_EControllerActionOrigin_XBox360_X :: 122;
    k_EControllerActionOrigin_XBox360_Y :: 123;
    k_EControllerActionOrigin_XBox360_LeftBumper :: 124;
    k_EControllerActionOrigin_XBox360_RightBumper :: 125;
    k_EControllerActionOrigin_XBox360_Start :: 126;
    k_EControllerActionOrigin_XBox360_Back :: 127;
    k_EControllerActionOrigin_XBox360_LeftTrigger_Pull :: 128;
    k_EControllerActionOrigin_XBox360_LeftTrigger_Click :: 129;
    k_EControllerActionOrigin_XBox360_RightTrigger_Pull :: 130;
    k_EControllerActionOrigin_XBox360_RightTrigger_Click :: 131;
    k_EControllerActionOrigin_XBox360_LeftStick_Move :: 132;
    k_EControllerActionOrigin_XBox360_LeftStick_Click :: 133;
    k_EControllerActionOrigin_XBox360_LeftStick_DPadNorth :: 134;
    k_EControllerActionOrigin_XBox360_LeftStick_DPadSouth :: 135;
    k_EControllerActionOrigin_XBox360_LeftStick_DPadWest :: 136;
    k_EControllerActionOrigin_XBox360_LeftStick_DPadEast :: 137;
    k_EControllerActionOrigin_XBox360_RightStick_Move :: 138;
    k_EControllerActionOrigin_XBox360_RightStick_Click :: 139;
    k_EControllerActionOrigin_XBox360_RightStick_DPadNorth :: 140;
    k_EControllerActionOrigin_XBox360_RightStick_DPadSouth :: 141;
    k_EControllerActionOrigin_XBox360_RightStick_DPadWest :: 142;
    k_EControllerActionOrigin_XBox360_RightStick_DPadEast :: 143;
    k_EControllerActionOrigin_XBox360_DPad_North :: 144;
    k_EControllerActionOrigin_XBox360_DPad_South :: 145;
    k_EControllerActionOrigin_XBox360_DPad_West :: 146;
    k_EControllerActionOrigin_XBox360_DPad_East :: 147;
    k_EControllerActionOrigin_SteamV2_A :: 148;
    k_EControllerActionOrigin_SteamV2_B :: 149;
    k_EControllerActionOrigin_SteamV2_X :: 150;
    k_EControllerActionOrigin_SteamV2_Y :: 151;
    k_EControllerActionOrigin_SteamV2_LeftBumper :: 152;
    k_EControllerActionOrigin_SteamV2_RightBumper :: 153;
    k_EControllerActionOrigin_SteamV2_LeftGrip_Lower :: 154;
    k_EControllerActionOrigin_SteamV2_LeftGrip_Upper :: 155;
    k_EControllerActionOrigin_SteamV2_RightGrip_Lower :: 156;
    k_EControllerActionOrigin_SteamV2_RightGrip_Upper :: 157;
    k_EControllerActionOrigin_SteamV2_LeftBumper_Pressure :: 158;
    k_EControllerActionOrigin_SteamV2_RightBumper_Pressure :: 159;
    k_EControllerActionOrigin_SteamV2_LeftGrip_Pressure :: 160;
    k_EControllerActionOrigin_SteamV2_RightGrip_Pressure :: 161;
    k_EControllerActionOrigin_SteamV2_LeftGrip_Upper_Pressure :: 162;
    k_EControllerActionOrigin_SteamV2_RightGrip_Upper_Pressure :: 163;
    k_EControllerActionOrigin_SteamV2_Start :: 164;
    k_EControllerActionOrigin_SteamV2_Back :: 165;
    k_EControllerActionOrigin_SteamV2_LeftPad_Touch :: 166;
    k_EControllerActionOrigin_SteamV2_LeftPad_Swipe :: 167;
    k_EControllerActionOrigin_SteamV2_LeftPad_Click :: 168;
    k_EControllerActionOrigin_SteamV2_LeftPad_Pressure :: 169;
    k_EControllerActionOrigin_SteamV2_LeftPad_DPadNorth :: 170;
    k_EControllerActionOrigin_SteamV2_LeftPad_DPadSouth :: 171;
    k_EControllerActionOrigin_SteamV2_LeftPad_DPadWest :: 172;
    k_EControllerActionOrigin_SteamV2_LeftPad_DPadEast :: 173;
    k_EControllerActionOrigin_SteamV2_RightPad_Touch :: 174;
    k_EControllerActionOrigin_SteamV2_RightPad_Swipe :: 175;
    k_EControllerActionOrigin_SteamV2_RightPad_Click :: 176;
    k_EControllerActionOrigin_SteamV2_RightPad_Pressure :: 177;
    k_EControllerActionOrigin_SteamV2_RightPad_DPadNorth :: 178;
    k_EControllerActionOrigin_SteamV2_RightPad_DPadSouth :: 179;
    k_EControllerActionOrigin_SteamV2_RightPad_DPadWest :: 180;
    k_EControllerActionOrigin_SteamV2_RightPad_DPadEast :: 181;
    k_EControllerActionOrigin_SteamV2_LeftTrigger_Pull :: 182;
    k_EControllerActionOrigin_SteamV2_LeftTrigger_Click :: 183;
    k_EControllerActionOrigin_SteamV2_RightTrigger_Pull :: 184;
    k_EControllerActionOrigin_SteamV2_RightTrigger_Click :: 185;
    k_EControllerActionOrigin_SteamV2_LeftStick_Move :: 186;
    k_EControllerActionOrigin_SteamV2_LeftStick_Click :: 187;
    k_EControllerActionOrigin_SteamV2_LeftStick_DPadNorth :: 188;
    k_EControllerActionOrigin_SteamV2_LeftStick_DPadSouth :: 189;
    k_EControllerActionOrigin_SteamV2_LeftStick_DPadWest :: 190;
    k_EControllerActionOrigin_SteamV2_LeftStick_DPadEast :: 191;
    k_EControllerActionOrigin_SteamV2_Gyro_Move :: 192;
    k_EControllerActionOrigin_SteamV2_Gyro_Pitch :: 193;
    k_EControllerActionOrigin_SteamV2_Gyro_Yaw :: 194;
    k_EControllerActionOrigin_SteamV2_Gyro_Roll :: 195;
    k_EControllerActionOrigin_Switch_A :: 196;
    k_EControllerActionOrigin_Switch_B :: 197;
    k_EControllerActionOrigin_Switch_X :: 198;
    k_EControllerActionOrigin_Switch_Y :: 199;
    k_EControllerActionOrigin_Switch_LeftBumper :: 200;
    k_EControllerActionOrigin_Switch_RightBumper :: 201;
    k_EControllerActionOrigin_Switch_Plus :: 202;
    k_EControllerActionOrigin_Switch_Minus :: 203;
    k_EControllerActionOrigin_Switch_Capture :: 204;
    k_EControllerActionOrigin_Switch_LeftTrigger_Pull :: 205;
    k_EControllerActionOrigin_Switch_LeftTrigger_Click :: 206;
    k_EControllerActionOrigin_Switch_RightTrigger_Pull :: 207;
    k_EControllerActionOrigin_Switch_RightTrigger_Click :: 208;
    k_EControllerActionOrigin_Switch_LeftStick_Move :: 209;
    k_EControllerActionOrigin_Switch_LeftStick_Click :: 210;
    k_EControllerActionOrigin_Switch_LeftStick_DPadNorth :: 211;
    k_EControllerActionOrigin_Switch_LeftStick_DPadSouth :: 212;
    k_EControllerActionOrigin_Switch_LeftStick_DPadWest :: 213;
    k_EControllerActionOrigin_Switch_LeftStick_DPadEast :: 214;
    k_EControllerActionOrigin_Switch_RightStick_Move :: 215;
    k_EControllerActionOrigin_Switch_RightStick_Click :: 216;
    k_EControllerActionOrigin_Switch_RightStick_DPadNorth :: 217;
    k_EControllerActionOrigin_Switch_RightStick_DPadSouth :: 218;
    k_EControllerActionOrigin_Switch_RightStick_DPadWest :: 219;
    k_EControllerActionOrigin_Switch_RightStick_DPadEast :: 220;
    k_EControllerActionOrigin_Switch_DPad_North :: 221;
    k_EControllerActionOrigin_Switch_DPad_South :: 222;
    k_EControllerActionOrigin_Switch_DPad_West :: 223;
    k_EControllerActionOrigin_Switch_DPad_East :: 224;
    k_EControllerActionOrigin_Switch_ProGyro_Move :: 225;
    k_EControllerActionOrigin_Switch_ProGyro_Pitch :: 226;
    k_EControllerActionOrigin_Switch_ProGyro_Yaw :: 227;
    k_EControllerActionOrigin_Switch_ProGyro_Roll :: 228;
    k_EControllerActionOrigin_Switch_RightGyro_Move :: 229;
    k_EControllerActionOrigin_Switch_RightGyro_Pitch :: 230;
    k_EControllerActionOrigin_Switch_RightGyro_Yaw :: 231;
    k_EControllerActionOrigin_Switch_RightGyro_Roll :: 232;
    k_EControllerActionOrigin_Switch_LeftGyro_Move :: 233;
    k_EControllerActionOrigin_Switch_LeftGyro_Pitch :: 234;
    k_EControllerActionOrigin_Switch_LeftGyro_Yaw :: 235;
    k_EControllerActionOrigin_Switch_LeftGyro_Roll :: 236;
    k_EControllerActionOrigin_Switch_LeftGrip_Lower :: 237;
    k_EControllerActionOrigin_Switch_LeftGrip_Upper :: 238;
    k_EControllerActionOrigin_Switch_RightGrip_Lower :: 239;
    k_EControllerActionOrigin_Switch_RightGrip_Upper :: 240;
    k_EControllerActionOrigin_PS4_DPad_Move :: 241;
    k_EControllerActionOrigin_XBoxOne_DPad_Move :: 242;
    k_EControllerActionOrigin_XBox360_DPad_Move :: 243;
    k_EControllerActionOrigin_Switch_DPad_Move :: 244;
    k_EControllerActionOrigin_PS5_X :: 245;
    k_EControllerActionOrigin_PS5_Circle :: 246;
    k_EControllerActionOrigin_PS5_Triangle :: 247;
    k_EControllerActionOrigin_PS5_Square :: 248;
    k_EControllerActionOrigin_PS5_LeftBumper :: 249;
    k_EControllerActionOrigin_PS5_RightBumper :: 250;
    k_EControllerActionOrigin_PS5_Option :: 251;
    k_EControllerActionOrigin_PS5_Create :: 252;
    k_EControllerActionOrigin_PS5_Mute :: 253;
    k_EControllerActionOrigin_PS5_LeftPad_Touch :: 254;
    k_EControllerActionOrigin_PS5_LeftPad_Swipe :: 255;
    k_EControllerActionOrigin_PS5_LeftPad_Click :: 256;
    k_EControllerActionOrigin_PS5_LeftPad_DPadNorth :: 257;
    k_EControllerActionOrigin_PS5_LeftPad_DPadSouth :: 258;
    k_EControllerActionOrigin_PS5_LeftPad_DPadWest :: 259;
    k_EControllerActionOrigin_PS5_LeftPad_DPadEast :: 260;
    k_EControllerActionOrigin_PS5_RightPad_Touch :: 261;
    k_EControllerActionOrigin_PS5_RightPad_Swipe :: 262;
    k_EControllerActionOrigin_PS5_RightPad_Click :: 263;
    k_EControllerActionOrigin_PS5_RightPad_DPadNorth :: 264;
    k_EControllerActionOrigin_PS5_RightPad_DPadSouth :: 265;
    k_EControllerActionOrigin_PS5_RightPad_DPadWest :: 266;
    k_EControllerActionOrigin_PS5_RightPad_DPadEast :: 267;
    k_EControllerActionOrigin_PS5_CenterPad_Touch :: 268;
    k_EControllerActionOrigin_PS5_CenterPad_Swipe :: 269;
    k_EControllerActionOrigin_PS5_CenterPad_Click :: 270;
    k_EControllerActionOrigin_PS5_CenterPad_DPadNorth :: 271;
    k_EControllerActionOrigin_PS5_CenterPad_DPadSouth :: 272;
    k_EControllerActionOrigin_PS5_CenterPad_DPadWest :: 273;
    k_EControllerActionOrigin_PS5_CenterPad_DPadEast :: 274;
    k_EControllerActionOrigin_PS5_LeftTrigger_Pull :: 275;
    k_EControllerActionOrigin_PS5_LeftTrigger_Click :: 276;
    k_EControllerActionOrigin_PS5_RightTrigger_Pull :: 277;
    k_EControllerActionOrigin_PS5_RightTrigger_Click :: 278;
    k_EControllerActionOrigin_PS5_LeftStick_Move :: 279;
    k_EControllerActionOrigin_PS5_LeftStick_Click :: 280;
    k_EControllerActionOrigin_PS5_LeftStick_DPadNorth :: 281;
    k_EControllerActionOrigin_PS5_LeftStick_DPadSouth :: 282;
    k_EControllerActionOrigin_PS5_LeftStick_DPadWest :: 283;
    k_EControllerActionOrigin_PS5_LeftStick_DPadEast :: 284;
    k_EControllerActionOrigin_PS5_RightStick_Move :: 285;
    k_EControllerActionOrigin_PS5_RightStick_Click :: 286;
    k_EControllerActionOrigin_PS5_RightStick_DPadNorth :: 287;
    k_EControllerActionOrigin_PS5_RightStick_DPadSouth :: 288;
    k_EControllerActionOrigin_PS5_RightStick_DPadWest :: 289;
    k_EControllerActionOrigin_PS5_RightStick_DPadEast :: 290;
    k_EControllerActionOrigin_PS5_DPad_Move :: 291;
    k_EControllerActionOrigin_PS5_DPad_North :: 292;
    k_EControllerActionOrigin_PS5_DPad_South :: 293;
    k_EControllerActionOrigin_PS5_DPad_West :: 294;
    k_EControllerActionOrigin_PS5_DPad_East :: 295;
    k_EControllerActionOrigin_PS5_Gyro_Move :: 296;
    k_EControllerActionOrigin_PS5_Gyro_Pitch :: 297;
    k_EControllerActionOrigin_PS5_Gyro_Yaw :: 298;
    k_EControllerActionOrigin_PS5_Gyro_Roll :: 299;
    k_EControllerActionOrigin_XBoxOne_LeftGrip_Lower :: 300;
    k_EControllerActionOrigin_XBoxOne_LeftGrip_Upper :: 301;
    k_EControllerActionOrigin_XBoxOne_RightGrip_Lower :: 302;
    k_EControllerActionOrigin_XBoxOne_RightGrip_Upper :: 303;
    k_EControllerActionOrigin_XBoxOne_Share :: 304;
    k_EControllerActionOrigin_SteamDeck_A :: 305;
    k_EControllerActionOrigin_SteamDeck_B :: 306;
    k_EControllerActionOrigin_SteamDeck_X :: 307;
    k_EControllerActionOrigin_SteamDeck_Y :: 308;
    k_EControllerActionOrigin_SteamDeck_L1 :: 309;
    k_EControllerActionOrigin_SteamDeck_R1 :: 310;
    k_EControllerActionOrigin_SteamDeck_Menu :: 311;
    k_EControllerActionOrigin_SteamDeck_View :: 312;
    k_EControllerActionOrigin_SteamDeck_LeftPad_Touch :: 313;
    k_EControllerActionOrigin_SteamDeck_LeftPad_Swipe :: 314;
    k_EControllerActionOrigin_SteamDeck_LeftPad_Click :: 315;
    k_EControllerActionOrigin_SteamDeck_LeftPad_DPadNorth :: 316;
    k_EControllerActionOrigin_SteamDeck_LeftPad_DPadSouth :: 317;
    k_EControllerActionOrigin_SteamDeck_LeftPad_DPadWest :: 318;
    k_EControllerActionOrigin_SteamDeck_LeftPad_DPadEast :: 319;
    k_EControllerActionOrigin_SteamDeck_RightPad_Touch :: 320;
    k_EControllerActionOrigin_SteamDeck_RightPad_Swipe :: 321;
    k_EControllerActionOrigin_SteamDeck_RightPad_Click :: 322;
    k_EControllerActionOrigin_SteamDeck_RightPad_DPadNorth :: 323;
    k_EControllerActionOrigin_SteamDeck_RightPad_DPadSouth :: 324;
    k_EControllerActionOrigin_SteamDeck_RightPad_DPadWest :: 325;
    k_EControllerActionOrigin_SteamDeck_RightPad_DPadEast :: 326;
    k_EControllerActionOrigin_SteamDeck_L2_SoftPull :: 327;
    k_EControllerActionOrigin_SteamDeck_L2 :: 328;
    k_EControllerActionOrigin_SteamDeck_R2_SoftPull :: 329;
    k_EControllerActionOrigin_SteamDeck_R2 :: 330;
    k_EControllerActionOrigin_SteamDeck_LeftStick_Move :: 331;
    k_EControllerActionOrigin_SteamDeck_L3 :: 332;
    k_EControllerActionOrigin_SteamDeck_LeftStick_DPadNorth :: 333;
    k_EControllerActionOrigin_SteamDeck_LeftStick_DPadSouth :: 334;
    k_EControllerActionOrigin_SteamDeck_LeftStick_DPadWest :: 335;
    k_EControllerActionOrigin_SteamDeck_LeftStick_DPadEast :: 336;
    k_EControllerActionOrigin_SteamDeck_LeftStick_Touch :: 337;
    k_EControllerActionOrigin_SteamDeck_RightStick_Move :: 338;
    k_EControllerActionOrigin_SteamDeck_R3 :: 339;
    k_EControllerActionOrigin_SteamDeck_RightStick_DPadNorth :: 340;
    k_EControllerActionOrigin_SteamDeck_RightStick_DPadSouth :: 341;
    k_EControllerActionOrigin_SteamDeck_RightStick_DPadWest :: 342;
    k_EControllerActionOrigin_SteamDeck_RightStick_DPadEast :: 343;
    k_EControllerActionOrigin_SteamDeck_RightStick_Touch :: 344;
    k_EControllerActionOrigin_SteamDeck_L4 :: 345;
    k_EControllerActionOrigin_SteamDeck_R4 :: 346;
    k_EControllerActionOrigin_SteamDeck_L5 :: 347;
    k_EControllerActionOrigin_SteamDeck_R5 :: 348;
    k_EControllerActionOrigin_SteamDeck_DPad_Move :: 349;
    k_EControllerActionOrigin_SteamDeck_DPad_North :: 350;
    k_EControllerActionOrigin_SteamDeck_DPad_South :: 351;
    k_EControllerActionOrigin_SteamDeck_DPad_West :: 352;
    k_EControllerActionOrigin_SteamDeck_DPad_East :: 353;
    k_EControllerActionOrigin_SteamDeck_Gyro_Move :: 354;
    k_EControllerActionOrigin_SteamDeck_Gyro_Pitch :: 355;
    k_EControllerActionOrigin_SteamDeck_Gyro_Yaw :: 356;
    k_EControllerActionOrigin_SteamDeck_Gyro_Roll :: 357;
    k_EControllerActionOrigin_SteamDeck_Reserved1 :: 358;
    k_EControllerActionOrigin_SteamDeck_Reserved2 :: 359;
    k_EControllerActionOrigin_SteamDeck_Reserved3 :: 360;
    k_EControllerActionOrigin_SteamDeck_Reserved4 :: 361;
    k_EControllerActionOrigin_SteamDeck_Reserved5 :: 362;
    k_EControllerActionOrigin_SteamDeck_Reserved6 :: 363;
    k_EControllerActionOrigin_SteamDeck_Reserved7 :: 364;
    k_EControllerActionOrigin_SteamDeck_Reserved8 :: 365;
    k_EControllerActionOrigin_SteamDeck_Reserved9 :: 366;
    k_EControllerActionOrigin_SteamDeck_Reserved10 :: 367;
    k_EControllerActionOrigin_SteamDeck_Reserved11 :: 368;
    k_EControllerActionOrigin_SteamDeck_Reserved12 :: 369;
    k_EControllerActionOrigin_SteamDeck_Reserved13 :: 370;
    k_EControllerActionOrigin_SteamDeck_Reserved14 :: 371;
    k_EControllerActionOrigin_SteamDeck_Reserved15 :: 372;
    k_EControllerActionOrigin_SteamDeck_Reserved16 :: 373;
    k_EControllerActionOrigin_SteamDeck_Reserved17 :: 374;
    k_EControllerActionOrigin_SteamDeck_Reserved18 :: 375;
    k_EControllerActionOrigin_SteamDeck_Reserved19 :: 376;
    k_EControllerActionOrigin_SteamDeck_Reserved20 :: 377;
    k_EControllerActionOrigin_Switch_JoyConButton_N :: 378;
    k_EControllerActionOrigin_Switch_JoyConButton_E :: 379;
    k_EControllerActionOrigin_Switch_JoyConButton_S :: 380;
    k_EControllerActionOrigin_Switch_JoyConButton_W :: 381;
    k_EControllerActionOrigin_PS5_LeftGrip :: 382;
    k_EControllerActionOrigin_PS5_RightGrip :: 383;
    k_EControllerActionOrigin_PS5_LeftFn :: 384;
    k_EControllerActionOrigin_PS5_RightFn :: 385;
    k_EControllerActionOrigin_Horipad_M1 :: 386;
    k_EControllerActionOrigin_Horipad_M2 :: 387;
    k_EControllerActionOrigin_Horipad_L4 :: 388;
    k_EControllerActionOrigin_Horipad_R4 :: 389;
    k_EControllerActionOrigin_LenovoLegionGo_A :: 390;
    k_EControllerActionOrigin_LenovoLegionGo_B :: 391;
    k_EControllerActionOrigin_LenovoLegionGo_X :: 392;
    k_EControllerActionOrigin_LenovoLegionGo_Y :: 393;
    k_EControllerActionOrigin_LenovoLegionGo_LB :: 394;
    k_EControllerActionOrigin_LenovoLegionGo_RB :: 395;
    k_EControllerActionOrigin_LenovoLegionGo_Menu :: 396;
    k_EControllerActionOrigin_LenovoLegionGo_View :: 397;
    k_EControllerActionOrigin_LenovoLegionGo_LeftPad_Touch :: 398;
    k_EControllerActionOrigin_LenovoLegionGo_LeftPad_Swipe :: 399;
    k_EControllerActionOrigin_LenovoLegionGo_LeftPad_Click :: 400;
    k_EControllerActionOrigin_LenovoLegionGo_LeftPad_DPadNorth :: 401;
    k_EControllerActionOrigin_LenovoLegionGo_LeftPad_DPadSouth :: 402;
    k_EControllerActionOrigin_LenovoLegionGo_LeftPad_DPadWest :: 403;
    k_EControllerActionOrigin_LenovoLegionGo_LeftPad_DPadEast :: 404;
    k_EControllerActionOrigin_LenovoLegionGo_RightPad_Touch :: 405;
    k_EControllerActionOrigin_LenovoLegionGo_RightPad_Swipe :: 406;
    k_EControllerActionOrigin_LenovoLegionGo_RightPad_Click :: 407;
    k_EControllerActionOrigin_LenovoLegionGo_RightPad_DPadNorth :: 408;
    k_EControllerActionOrigin_LenovoLegionGo_RightPad_DPadSouth :: 409;
    k_EControllerActionOrigin_LenovoLegionGo_RightPad_DPadWest :: 410;
    k_EControllerActionOrigin_LenovoLegionGo_RightPad_DPadEast :: 411;
    k_EControllerActionOrigin_LenovoLegionGo_LT_SoftPull :: 412;
    k_EControllerActionOrigin_LenovoLegionGo_LT :: 413;
    k_EControllerActionOrigin_LenovoLegionGo_RT_SoftPull :: 414;
    k_EControllerActionOrigin_LenovoLegionGo_RT :: 415;
    k_EControllerActionOrigin_LenovoLegionGo_LeftStick_Move :: 416;
    k_EControllerActionOrigin_LenovoLegionGo_LS :: 417;
    k_EControllerActionOrigin_LenovoLegionGo_LeftStick_DPadNorth :: 418;
    k_EControllerActionOrigin_LenovoLegionGo_LeftStick_DPadSouth :: 419;
    k_EControllerActionOrigin_LenovoLegionGo_LeftStick_DPadWest :: 420;
    k_EControllerActionOrigin_LenovoLegionGo_LeftStick_DPadEast :: 421;
    k_EControllerActionOrigin_LenovoLegionGo_RightStick_Move :: 422;
    k_EControllerActionOrigin_LenovoLegionGo_RS :: 423;
    k_EControllerActionOrigin_LenovoLegionGo_RightStick_DPadNorth :: 424;
    k_EControllerActionOrigin_LenovoLegionGo_RightStick_DPadSouth :: 425;
    k_EControllerActionOrigin_LenovoLegionGo_RightStick_DPadWest :: 426;
    k_EControllerActionOrigin_LenovoLegionGo_RightStick_DPadEast :: 427;
    k_EControllerActionOrigin_LenovoLegionGo_Y1 :: 428;
    k_EControllerActionOrigin_LenovoLegionGo_Y2 :: 429;
    k_EControllerActionOrigin_LenovoLegionGo_DPad_Move :: 430;
    k_EControllerActionOrigin_LenovoLegionGo_DPad_North :: 431;
    k_EControllerActionOrigin_LenovoLegionGo_DPad_South :: 432;
    k_EControllerActionOrigin_LenovoLegionGo_DPad_West :: 433;
    k_EControllerActionOrigin_LenovoLegionGo_DPad_East :: 434;
    k_EControllerActionOrigin_LenovoLegionGo_Gyro_Move :: 435;
    k_EControllerActionOrigin_LenovoLegionGo_Gyro_Pitch :: 436;
    k_EControllerActionOrigin_LenovoLegionGo_Gyro_Yaw :: 437;
    k_EControllerActionOrigin_LenovoLegionGo_Gyro_Roll :: 438;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved1 :: 439;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved2 :: 440;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved3 :: 441;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved4 :: 442;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved5 :: 443;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved6 :: 444;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved7 :: 445;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved8 :: 446;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved9 :: 447;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved10 :: 448;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved11 :: 449;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved12 :: 450;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved13 :: 451;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved14 :: 452;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved15 :: 453;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved16 :: 454;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved17 :: 455;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved18 :: 456;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved19 :: 457;
    k_EControllerActionOrigin_LenovoLegionGo_Reserved20 :: 458;
    k_EControllerActionOrigin_Generic_L4 :: 459;
    k_EControllerActionOrigin_Generic_R4 :: 460;
    k_EControllerActionOrigin_Generic_L5 :: 461;
    k_EControllerActionOrigin_Generic_R5 :: 462;
    k_EControllerActionOrigin_Generic_PL :: 463;
    k_EControllerActionOrigin_Generic_PR :: 464;
    k_EControllerActionOrigin_Generic_C :: 465;
    k_EControllerActionOrigin_Generic_Z :: 466;
    k_EControllerActionOrigin_Generic_MISC1 :: 467;
    k_EControllerActionOrigin_Generic_MISC2 :: 468;
    k_EControllerActionOrigin_Generic_MISC3 :: 469;
    k_EControllerActionOrigin_Generic_MISC4 :: 470;
    k_EControllerActionOrigin_Generic_MISC5 :: 471;
    k_EControllerActionOrigin_Generic_MISC6 :: 472;
    k_EControllerActionOrigin_Generic_MISC7 :: 473;
    k_EControllerActionOrigin_Generic_MISC8 :: 474;
    k_EControllerActionOrigin_Switch2_A :: 475;
    k_EControllerActionOrigin_Switch2_B :: 476;
    k_EControllerActionOrigin_Switch2_X :: 477;
    k_EControllerActionOrigin_Switch2_Y :: 478;
    k_EControllerActionOrigin_Switch2_LeftBumper :: 479;
    k_EControllerActionOrigin_Switch2_RightBumper :: 480;
    k_EControllerActionOrigin_Switch2_Plus :: 481;
    k_EControllerActionOrigin_Switch2_Minus :: 482;
    k_EControllerActionOrigin_Switch2_Capture :: 483;
    k_EControllerActionOrigin_Switch2_LeftTrigger_Pull :: 484;
    k_EControllerActionOrigin_Switch2_LeftTrigger_Click :: 485;
    k_EControllerActionOrigin_Switch2_RightTrigger_Pull :: 486;
    k_EControllerActionOrigin_Switch2_RightTrigger_Click :: 487;
    k_EControllerActionOrigin_Switch2_LeftStick_Move :: 488;
    k_EControllerActionOrigin_Switch2_LeftStick_Click :: 489;
    k_EControllerActionOrigin_Switch2_LeftStick_DPadNorth :: 490;
    k_EControllerActionOrigin_Switch2_LeftStick_DPadSouth :: 491;
    k_EControllerActionOrigin_Switch2_LeftStick_DPadWest :: 492;
    k_EControllerActionOrigin_Switch2_LeftStick_DPadEast :: 493;
    k_EControllerActionOrigin_Switch2_RightStick_Move :: 494;
    k_EControllerActionOrigin_Switch2_RightStick_Click :: 495;
    k_EControllerActionOrigin_Switch2_RightStick_DPadNorth :: 496;
    k_EControllerActionOrigin_Switch2_RightStick_DPadSouth :: 497;
    k_EControllerActionOrigin_Switch2_RightStick_DPadWest :: 498;
    k_EControllerActionOrigin_Switch2_RightStick_DPadEast :: 499;
    k_EControllerActionOrigin_Switch2_DPad_Move :: 500;
    k_EControllerActionOrigin_Switch2_DPad_North :: 501;
    k_EControllerActionOrigin_Switch2_DPad_South :: 502;
    k_EControllerActionOrigin_Switch2_DPad_West :: 503;
    k_EControllerActionOrigin_Switch2_DPad_East :: 504;
    k_EControllerActionOrigin_Switch2_ProGyro_Move :: 505;
    k_EControllerActionOrigin_Switch2_ProGyro_Pitch :: 506;
    k_EControllerActionOrigin_Switch2_ProGyro_Yaw :: 507;
    k_EControllerActionOrigin_Switch2_ProGyro_Roll :: 508;
    k_EControllerActionOrigin_Switch2_GL :: 509;
    k_EControllerActionOrigin_Switch2_GR :: 510;
    k_EControllerActionOrigin_Switch2_C :: 511;
    k_EControllerActionOrigin_Switch2_Reserved1 :: 512;
    k_EControllerActionOrigin_Switch2_Reserved2 :: 513;
    k_EControllerActionOrigin_Switch2_Reserved3 :: 514;
    k_EControllerActionOrigin_Switch2_Reserved4 :: 515;
    k_EControllerActionOrigin_Switch2_Reserved5 :: 516;
    k_EControllerActionOrigin_Switch2_Reserved6 :: 517;
    k_EControllerActionOrigin_Switch2_Reserved7 :: 518;
    k_EControllerActionOrigin_Switch2_Reserved8 :: 519;
    k_EControllerActionOrigin_Switch2_Reserved9 :: 520;
    k_EControllerActionOrigin_Switch2_Reserved10 :: 521;
    k_EControllerActionOrigin_SteamController2026_A :: 522;
    k_EControllerActionOrigin_SteamController2026_B :: 523;
    k_EControllerActionOrigin_SteamController2026_X :: 524;
    k_EControllerActionOrigin_SteamController2026_Y :: 525;
    k_EControllerActionOrigin_SteamController2026_L1 :: 526;
    k_EControllerActionOrigin_SteamController2026_R1 :: 527;
    k_EControllerActionOrigin_SteamController2026_Menu :: 528;
    k_EControllerActionOrigin_SteamController2026_View :: 529;
    k_EControllerActionOrigin_SteamController2026_LeftPad_Touch :: 530;
    k_EControllerActionOrigin_SteamController2026_LeftPad_Swipe :: 531;
    k_EControllerActionOrigin_SteamController2026_LeftPad_Click :: 532;
    k_EControllerActionOrigin_SteamController2026_LeftPad_DPadNorth :: 533;
    k_EControllerActionOrigin_SteamController2026_LeftPad_DPadSouth :: 534;
    k_EControllerActionOrigin_SteamController2026_LeftPad_DPadWest :: 535;
    k_EControllerActionOrigin_SteamController2026_LeftPad_DPadEast :: 536;
    k_EControllerActionOrigin_SteamController2026_RightPad_Touch :: 537;
    k_EControllerActionOrigin_SteamController2026_RightPad_Swipe :: 538;
    k_EControllerActionOrigin_SteamController2026_RightPad_Click :: 539;
    k_EControllerActionOrigin_SteamController2026_RightPad_DPadNorth :: 540;
    k_EControllerActionOrigin_SteamController2026_RightPad_DPadSouth :: 541;
    k_EControllerActionOrigin_SteamController2026_RightPad_DPadWest :: 542;
    k_EControllerActionOrigin_SteamController2026_RightPad_DPadEast :: 543;
    k_EControllerActionOrigin_SteamController2026_L2_SoftPull :: 544;
    k_EControllerActionOrigin_SteamController2026_L2 :: 545;
    k_EControllerActionOrigin_SteamController2026_R2_SoftPull :: 546;
    k_EControllerActionOrigin_SteamController2026_R2 :: 547;
    k_EControllerActionOrigin_SteamController2026_LeftStick_Move :: 548;
    k_EControllerActionOrigin_SteamController2026_L3 :: 549;
    k_EControllerActionOrigin_SteamController2026_LeftStick_DPadNorth :: 550;
    k_EControllerActionOrigin_SteamController2026_LeftStick_DPadSouth :: 551;
    k_EControllerActionOrigin_SteamController2026_LeftStick_DPadWest :: 552;
    k_EControllerActionOrigin_SteamController2026_LeftStick_DPadEast :: 553;
    k_EControllerActionOrigin_SteamController2026_LeftStick_Touch :: 554;
    k_EControllerActionOrigin_SteamController2026_RightStick_Move :: 555;
    k_EControllerActionOrigin_SteamController2026_R3 :: 556;
    k_EControllerActionOrigin_SteamController2026_RightStick_DPadNorth :: 557;
    k_EControllerActionOrigin_SteamController2026_RightStick_DPadSouth :: 558;
    k_EControllerActionOrigin_SteamController2026_RightStick_DPadWest :: 559;
    k_EControllerActionOrigin_SteamController2026_RightStick_DPadEast :: 560;
    k_EControllerActionOrigin_SteamController2026_RightStick_Touch :: 561;
    k_EControllerActionOrigin_SteamController2026_L4 :: 562;
    k_EControllerActionOrigin_SteamController2026_R4 :: 563;
    k_EControllerActionOrigin_SteamController2026_L5 :: 564;
    k_EControllerActionOrigin_SteamController2026_R5 :: 565;
    k_EControllerActionOrigin_SteamController2026_DPad_Move :: 566;
    k_EControllerActionOrigin_SteamController2026_DPad_North :: 567;
    k_EControllerActionOrigin_SteamController2026_DPad_South :: 568;
    k_EControllerActionOrigin_SteamController2026_DPad_West :: 569;
    k_EControllerActionOrigin_SteamController2026_DPad_East :: 570;
    k_EControllerActionOrigin_SteamController2026_Gyro_Move :: 571;
    k_EControllerActionOrigin_SteamController2026_Gyro_Pitch :: 572;
    k_EControllerActionOrigin_SteamController2026_Gyro_Yaw :: 573;
    k_EControllerActionOrigin_SteamController2026_Gyro_Roll :: 574;
    k_EControllerActionOrigin_SteamController2026_LGrip :: 575;
    k_EControllerActionOrigin_SteamController2026_RGrip :: 576;
    k_EControllerActionOrigin_SteamController2026_Reserved1 :: 577;
    k_EControllerActionOrigin_SteamController2026_Reserved2 :: 578;
    k_EControllerActionOrigin_SteamController2026_Reserved3 :: 579;
    k_EControllerActionOrigin_SteamController2026_Reserved4 :: 580;
    k_EControllerActionOrigin_SteamController2026_Reserved5 :: 581;
    k_EControllerActionOrigin_SteamController2026_Reserved6 :: 582;
    k_EControllerActionOrigin_SteamController2026_Reserved7 :: 583;
    k_EControllerActionOrigin_SteamController2026_Reserved8 :: 584;
    k_EControllerActionOrigin_SteamController2026_Reserved9 :: 585;
    k_EControllerActionOrigin_SteamController2026_Reserved10 :: 586;
    k_EControllerActionOrigin_SteamController2026_Reserved11 :: 587;
    k_EControllerActionOrigin_SteamController2026_Reserved12 :: 588;
    k_EControllerActionOrigin_SteamController2026_Reserved13 :: 589;
    k_EControllerActionOrigin_SteamController2026_Reserved14 :: 590;
    k_EControllerActionOrigin_SteamController2026_Reserved15 :: 591;
    k_EControllerActionOrigin_SteamController2026_Reserved16 :: 592;
    k_EControllerActionOrigin_SteamController2026_Reserved17 :: 593;
    k_EControllerActionOrigin_SteamController2026_Reserved18 :: 594;
    k_EControllerActionOrigin_SteamController2026_Reserved19 :: 595;
    k_EControllerActionOrigin_SteamController2026_Reserved20 :: 596;
    k_EControllerActionOrigin_SteamFrameController_A_Click :: 597;
    k_EControllerActionOrigin_SteamFrameController_A_Touch :: 598;
    k_EControllerActionOrigin_SteamFrameController_B_Click :: 599;
    k_EControllerActionOrigin_SteamFrameController_B_Touch :: 600;
    k_EControllerActionOrigin_SteamFrameController_X_Click :: 601;
    k_EControllerActionOrigin_SteamFrameController_X_Touch :: 602;
    k_EControllerActionOrigin_SteamFrameController_Y_Click :: 603;
    k_EControllerActionOrigin_SteamFrameController_Y_Touch :: 604;
    k_EControllerActionOrigin_SteamFrameController_LeftTrigger_Pull :: 605;
    k_EControllerActionOrigin_SteamFrameController_LeftTrigger_Click :: 606;
    k_EControllerActionOrigin_SteamFrameController_LeftTrigger_Touch :: 607;
    k_EControllerActionOrigin_SteamFrameController_RightTrigger_Pull :: 608;
    k_EControllerActionOrigin_SteamFrameController_RightTrigger_Click :: 609;
    k_EControllerActionOrigin_SteamFrameController_RightTrigger_Touch :: 610;
    k_EControllerActionOrigin_SteamFrameController_Menu_Click :: 611;
    k_EControllerActionOrigin_SteamFrameController_Menu_Touch :: 612;
    k_EControllerActionOrigin_SteamFrameController_View_Click :: 613;
    k_EControllerActionOrigin_SteamFrameController_View_Touch :: 614;
    k_EControllerActionOrigin_SteamFrameController_LeftBumper_Click :: 615;
    k_EControllerActionOrigin_SteamFrameController_LeftBumper_Touch :: 616;
    k_EControllerActionOrigin_SteamFrameController_RightBumper_Click :: 617;
    k_EControllerActionOrigin_SteamFrameController_RightBumper_Touch :: 618;
    k_EControllerActionOrigin_SteamFrameController_LeftStick_Move :: 619;
    k_EControllerActionOrigin_SteamFrameController_LeftStick_Click :: 620;
    k_EControllerActionOrigin_SteamFrameController_LeftStick_DPadNorth :: 621;
    k_EControllerActionOrigin_SteamFrameController_LeftStick_DPadSouth :: 622;
    k_EControllerActionOrigin_SteamFrameController_LeftStick_DPadWest :: 623;
    k_EControllerActionOrigin_SteamFrameController_LeftStick_DPadEast :: 624;
    k_EControllerActionOrigin_SteamFrameController_LeftStick_Touch :: 625;
    k_EControllerActionOrigin_SteamFrameController_RightStick_Move :: 626;
    k_EControllerActionOrigin_SteamFrameController_RightStick_Click :: 627;
    k_EControllerActionOrigin_SteamFrameController_RightStick_DPadNorth :: 628;
    k_EControllerActionOrigin_SteamFrameController_RightStick_DPadSouth :: 629;
    k_EControllerActionOrigin_SteamFrameController_RightStick_DPadWest :: 630;
    k_EControllerActionOrigin_SteamFrameController_RightStick_DPadEast :: 631;
    k_EControllerActionOrigin_SteamFrameController_RightStick_Touch :: 632;
    k_EControllerActionOrigin_SteamFrameController_DPad_Move :: 633;
    k_EControllerActionOrigin_SteamFrameController_DPad_North :: 634;
    k_EControllerActionOrigin_SteamFrameController_DPad_South :: 635;
    k_EControllerActionOrigin_SteamFrameController_DPad_West :: 636;
    k_EControllerActionOrigin_SteamFrameController_DPad_East :: 637;
    k_EControllerActionOrigin_SteamFrameController_DPad_Touch :: 638;
    k_EControllerActionOrigin_SteamFrameController_LeftGyro_Move :: 639;
    k_EControllerActionOrigin_SteamFrameController_LeftGyro_Pitch :: 640;
    k_EControllerActionOrigin_SteamFrameController_LeftGyro_Yaw :: 641;
    k_EControllerActionOrigin_SteamFrameController_LeftGyro_Roll :: 642;
    k_EControllerActionOrigin_SteamFrameController_RightGyro_Move :: 643;
    k_EControllerActionOrigin_SteamFrameController_RightGyro_Pitch :: 644;
    k_EControllerActionOrigin_SteamFrameController_RightGyro_Yaw :: 645;
    k_EControllerActionOrigin_SteamFrameController_RightGyro_Roll :: 646;
    k_EControllerActionOrigin_SteamFrameController_LeftGrip_Pull :: 647;
    k_EControllerActionOrigin_SteamFrameController_LeftGrip_Click :: 648;
    k_EControllerActionOrigin_SteamFrameController_LeftGrip_Touch :: 649;
    k_EControllerActionOrigin_SteamFrameController_RightGrip_Pull :: 650;
    k_EControllerActionOrigin_SteamFrameController_RightGrip_Click :: 651;
    k_EControllerActionOrigin_SteamFrameController_RightGrip_Touch :: 652;
    k_EControllerActionOrigin_SteamFrameController_LeftThumbrest_Touch :: 653;
    k_EControllerActionOrigin_SteamFrameController_RightThumbrest_Touch :: 654;
    k_EControllerActionOrigin_SteamFrameController_Reserved1 :: 655;
    k_EControllerActionOrigin_SteamFrameController_Reserved2 :: 656;
    k_EControllerActionOrigin_SteamFrameController_Reserved3 :: 657;
    k_EControllerActionOrigin_SteamFrameController_Reserved4 :: 658;
    k_EControllerActionOrigin_SteamFrameController_Reserved5 :: 659;
    k_EControllerActionOrigin_SteamFrameController_Reserved6 :: 660;
    k_EControllerActionOrigin_SteamFrameController_Reserved7 :: 661;
    k_EControllerActionOrigin_SteamFrameController_Reserved8 :: 662;
    k_EControllerActionOrigin_SteamFrameController_Reserved9 :: 663;
    k_EControllerActionOrigin_SteamFrameController_Reserved10 :: 664;
    k_EControllerActionOrigin_SteamFrameController_Reserved11 :: 665;
    k_EControllerActionOrigin_SteamFrameController_Reserved12 :: 666;
    k_EControllerActionOrigin_SteamFrameController_Reserved13 :: 667;
    k_EControllerActionOrigin_SteamFrameController_Reserved14 :: 668;
    k_EControllerActionOrigin_SteamFrameController_Reserved15 :: 669;
    k_EControllerActionOrigin_SteamFrameController_Reserved16 :: 670;
    k_EControllerActionOrigin_SteamFrameController_Reserved17 :: 671;
    k_EControllerActionOrigin_SteamFrameController_Reserved18 :: 672;
    k_EControllerActionOrigin_SteamFrameController_Reserved19 :: 673;
    k_EControllerActionOrigin_SteamFrameController_Reserved20 :: 674;
    k_EControllerActionOrigin_Count :: 675;
    k_EControllerActionOrigin_MaximumPossibleValue :: 32767;
}

ESteamControllerLEDFlag :: enum s32 {
    k_ESteamControllerLEDFlag_SetColor :: 0;
    k_ESteamControllerLEDFlag_RestoreUserDefault :: 1;
}

EUGCMatchingUGCType :: enum s32 {
    k_EUGCMatchingUGCType_Items :: 0;
    k_EUGCMatchingUGCType_Items_Mtx :: 1;
    k_EUGCMatchingUGCType_Items_ReadyToUse :: 2;
    k_EUGCMatchingUGCType_Collections :: 3;
    k_EUGCMatchingUGCType_Artwork :: 4;
    k_EUGCMatchingUGCType_Videos :: 5;
    k_EUGCMatchingUGCType_Screenshots :: 6;
    k_EUGCMatchingUGCType_AllGuides :: 7;
    k_EUGCMatchingUGCType_WebGuides :: 8;
    k_EUGCMatchingUGCType_IntegratedGuides :: 9;
    k_EUGCMatchingUGCType_UsableInGame :: 10;
    k_EUGCMatchingUGCType_ControllerBindings :: 11;
    k_EUGCMatchingUGCType_GameManagedItems :: 12;
    k_EUGCMatchingUGCType_All :: -1;
}

EUserUGCList :: enum s32 {
    k_EUserUGCList_Published :: 0;
    k_EUserUGCList_VotedOn :: 1;
    k_EUserUGCList_VotedUp :: 2;
    k_EUserUGCList_VotedDown :: 3;
    k_EUserUGCList_WillVoteLater :: 4;
    k_EUserUGCList_Favorited :: 5;
    k_EUserUGCList_Subscribed :: 6;
    k_EUserUGCList_UsedOrPlayed :: 7;
    k_EUserUGCList_Followed :: 8;
}

EUserUGCListSortOrder :: enum s32 {
    k_EUserUGCListSortOrder_CreationOrderDesc :: 0;
    k_EUserUGCListSortOrder_CreationOrderAsc :: 1;
    k_EUserUGCListSortOrder_TitleAsc :: 2;
    k_EUserUGCListSortOrder_LastUpdatedDesc :: 3;
    k_EUserUGCListSortOrder_SubscriptionDateDesc :: 4;
    k_EUserUGCListSortOrder_VoteScoreDesc :: 5;
    k_EUserUGCListSortOrder_ForModeration :: 6;
}

EUGCQuery :: enum s32 {
    k_EUGCQuery_RankedByVote :: 0;
    k_EUGCQuery_RankedByPublicationDate :: 1;
    k_EUGCQuery_AcceptedForGameRankedByAcceptanceDate :: 2;
    k_EUGCQuery_RankedByTrend :: 3;
    k_EUGCQuery_FavoritedByFriendsRankedByPublicationDate :: 4;
    k_EUGCQuery_CreatedByFriendsRankedByPublicationDate :: 5;
    k_EUGCQuery_RankedByNumTimesReported :: 6;
    k_EUGCQuery_CreatedByFollowedUsersRankedByPublicationDate :: 7;
    k_EUGCQuery_NotYetRated :: 8;
    k_EUGCQuery_RankedByTotalVotesAsc :: 9;
    k_EUGCQuery_RankedByVotesUp :: 10;
    k_EUGCQuery_RankedByTextSearch :: 11;
    k_EUGCQuery_RankedByTotalUniqueSubscriptions :: 12;
    k_EUGCQuery_RankedByPlaytimeTrend :: 13;
    k_EUGCQuery_RankedByTotalPlaytime :: 14;
    k_EUGCQuery_RankedByAveragePlaytimeTrend :: 15;
    k_EUGCQuery_RankedByLifetimeAveragePlaytime :: 16;
    k_EUGCQuery_RankedByPlaytimeSessionsTrend :: 17;
    k_EUGCQuery_RankedByLifetimePlaytimeSessions :: 18;
    k_EUGCQuery_RankedByLastUpdatedDate :: 19;
    k_EUGCQuery_RankedByNumParentItems :: 20;
    k_EUGCQuery_RankedByNumParentCollections :: 21;
}

EItemUpdateStatus :: enum s32 {
    k_EItemUpdateStatusInvalid :: 0;
    k_EItemUpdateStatusPreparingConfig :: 1;
    k_EItemUpdateStatusPreparingContent :: 2;
    k_EItemUpdateStatusUploadingContent :: 3;
    k_EItemUpdateStatusUploadingPreviewFile :: 4;
    k_EItemUpdateStatusCommittingChanges :: 5;
}

EItemState :: enum_flags u32 {
    k_EItemStateNone :: 0;
    k_EItemStateSubscribed :: 1;
    k_EItemStateLegacyItem :: 2;
    k_EItemStateInstalled :: 4;
    k_EItemStateNeedsUpdate :: 8;
    k_EItemStateDownloading :: 16;
    k_EItemStateDownloadPending :: 32;
    k_EItemStateDisabledLocally :: 64;
}

EItemStatistic :: enum s32 {
    k_EItemStatistic_NumSubscriptions :: 0;
    k_EItemStatistic_NumFavorites :: 1;
    k_EItemStatistic_NumFollowers :: 2;
    k_EItemStatistic_NumUniqueSubscriptions :: 3;
    k_EItemStatistic_NumUniqueFavorites :: 4;
    k_EItemStatistic_NumUniqueFollowers :: 5;
    k_EItemStatistic_NumUniqueWebsiteViews :: 6;
    k_EItemStatistic_ReportScore :: 7;
    k_EItemStatistic_NumSecondsPlayed :: 8;
    k_EItemStatistic_NumPlaytimeSessions :: 9;
    k_EItemStatistic_NumComments :: 10;
    k_EItemStatistic_NumSecondsPlayedDuringTimePeriod :: 11;
    k_EItemStatistic_NumPlaytimeSessionsDuringTimePeriod :: 12;
}

EItemPreviewType :: enum s32 {
    k_EItemPreviewType_Image :: 0;
    k_EItemPreviewType_YouTubeVideo :: 1;
    k_EItemPreviewType_Sketchfab :: 2;
    k_EItemPreviewType_EnvironmentMap_HorizontalCross :: 3;
    k_EItemPreviewType_EnvironmentMap_LatLong :: 4;
    k_EItemPreviewType_Clip :: 5;
    k_EItemPreviewType_ReservedMax :: 255;
}

EUGCContentDescriptorID :: enum s32 {
    k_EUGCContentDescriptor_NudityOrSexualContent :: 1;
    k_EUGCContentDescriptor_FrequentViolenceOrGore :: 2;
    k_EUGCContentDescriptor_AdultOnlySexualContent :: 3;
    k_EUGCContentDescriptor_GratuitousSexualContent :: 4;
    k_EUGCContentDescriptor_AnyMatureContent :: 5;
}

ESteamItemFlags :: enum s32 {
    k_ESteamItemNoTrade :: 1;
    k_ESteamItemRemoved :: 256;
    k_ESteamItemConsumed :: 512;
}

ETimelineGameMode :: enum s32 {
    k_ETimelineGameMode_Invalid :: 0;
    k_ETimelineGameMode_Playing :: 1;
    k_ETimelineGameMode_Staging :: 2;
    k_ETimelineGameMode_Menus :: 3;
    k_ETimelineGameMode_LoadingScreen :: 4;
    k_ETimelineGameMode_Max :: 5;
}

ETimelineEventClipPriority :: enum s32 {
    k_ETimelineEventClipPriority_Invalid :: 0;
    k_ETimelineEventClipPriority_None :: 1;
    k_ETimelineEventClipPriority_Standard :: 2;
    k_ETimelineEventClipPriority_Featured :: 3;
}

EParentalFeature :: enum s32 {
    k_EFeatureInvalid :: 0;
    k_EFeatureStore :: 1;
    k_EFeatureCommunity :: 2;
    k_EFeatureProfile :: 3;
    k_EFeatureFriends :: 4;
    k_EFeatureNews :: 5;
    k_EFeatureTrading :: 6;
    k_EFeatureSettings :: 7;
    k_EFeatureConsole :: 8;
    k_EFeatureBrowser :: 9;
    k_EFeatureParentalSetup :: 10;
    k_EFeatureLibrary :: 11;
    k_EFeatureTest :: 12;
    k_EFeatureSiteLicense :: 13;
    k_EFeatureKioskMode_Deprecated :: 14;
    k_EFeatureBlockAlways :: 15;
    k_EFeatureDesktop :: 16;
    k_EFeatureMax :: 17;
}

ESteamDeviceFormFactor :: enum s32 {
    k_ESteamDeviceFormFactorUnknown :: 0;
    k_ESteamDeviceFormFactorPhone :: 1;
    k_ESteamDeviceFormFactorTablet :: 2;
    k_ESteamDeviceFormFactorComputer :: 3;
    k_ESteamDeviceFormFactorTV :: 4;
    k_ESteamDeviceFormFactorVRHeadset :: 5;
}

ERemotePlayInputType :: enum s32 {
    k_ERemotePlayInputUnknown :: 0;
    k_ERemotePlayInputMouseMotion :: 1;
    k_ERemotePlayInputMouseButtonDown :: 2;
    k_ERemotePlayInputMouseButtonUp :: 3;
    k_ERemotePlayInputMouseWheel :: 4;
    k_ERemotePlayInputKeyDown :: 5;
    k_ERemotePlayInputKeyUp :: 6;
}

ERemotePlayMouseButton :: enum s32 {
    k_ERemotePlayMouseButtonLeft :: 1;
    k_ERemotePlayMouseButtonRight :: 2;
    k_ERemotePlayMouseButtonMiddle :: 16;
    k_ERemotePlayMouseButtonX1 :: 32;
    k_ERemotePlayMouseButtonX2 :: 64;
}

ERemotePlayMouseWheelDirection :: enum s32 {
    k_ERemotePlayMouseWheelUp :: 1;
    k_ERemotePlayMouseWheelDown :: 2;
    k_ERemotePlayMouseWheelLeft :: 3;
    k_ERemotePlayMouseWheelRight :: 4;
}

ERemotePlayScancode :: enum s32 {
    k_ERemotePlayScancodeUnknown :: 0;
    k_ERemotePlayScancodeA :: 4;
    k_ERemotePlayScancodeB :: 5;
    k_ERemotePlayScancodeC :: 6;
    k_ERemotePlayScancodeD :: 7;
    k_ERemotePlayScancodeE :: 8;
    k_ERemotePlayScancodeF :: 9;
    k_ERemotePlayScancodeG :: 10;
    k_ERemotePlayScancodeH :: 11;
    k_ERemotePlayScancodeI :: 12;
    k_ERemotePlayScancodeJ :: 13;
    k_ERemotePlayScancodeK :: 14;
    k_ERemotePlayScancodeL :: 15;
    k_ERemotePlayScancodeM :: 16;
    k_ERemotePlayScancodeN :: 17;
    k_ERemotePlayScancodeO :: 18;
    k_ERemotePlayScancodeP :: 19;
    k_ERemotePlayScancodeQ :: 20;
    k_ERemotePlayScancodeR :: 21;
    k_ERemotePlayScancodeS :: 22;
    k_ERemotePlayScancodeT :: 23;
    k_ERemotePlayScancodeU :: 24;
    k_ERemotePlayScancodeV :: 25;
    k_ERemotePlayScancodeW :: 26;
    k_ERemotePlayScancodeX :: 27;
    k_ERemotePlayScancodeY :: 28;
    k_ERemotePlayScancodeZ :: 29;
    k_ERemotePlayScancode1 :: 30;
    k_ERemotePlayScancode2 :: 31;
    k_ERemotePlayScancode3 :: 32;
    k_ERemotePlayScancode4 :: 33;
    k_ERemotePlayScancode5 :: 34;
    k_ERemotePlayScancode6 :: 35;
    k_ERemotePlayScancode7 :: 36;
    k_ERemotePlayScancode8 :: 37;
    k_ERemotePlayScancode9 :: 38;
    k_ERemotePlayScancode0 :: 39;
    k_ERemotePlayScancodeReturn :: 40;
    k_ERemotePlayScancodeEscape :: 41;
    k_ERemotePlayScancodeBackspace :: 42;
    k_ERemotePlayScancodeTab :: 43;
    k_ERemotePlayScancodeSpace :: 44;
    k_ERemotePlayScancodeMinus :: 45;
    k_ERemotePlayScancodeEquals :: 46;
    k_ERemotePlayScancodeLeftBracket :: 47;
    k_ERemotePlayScancodeRightBracket :: 48;
    k_ERemotePlayScancodeBackslash :: 49;
    k_ERemotePlayScancodeSemicolon :: 51;
    k_ERemotePlayScancodeApostrophe :: 52;
    k_ERemotePlayScancodeGrave :: 53;
    k_ERemotePlayScancodeComma :: 54;
    k_ERemotePlayScancodePeriod :: 55;
    k_ERemotePlayScancodeSlash :: 56;
    k_ERemotePlayScancodeCapsLock :: 57;
    k_ERemotePlayScancodeF1 :: 58;
    k_ERemotePlayScancodeF2 :: 59;
    k_ERemotePlayScancodeF3 :: 60;
    k_ERemotePlayScancodeF4 :: 61;
    k_ERemotePlayScancodeF5 :: 62;
    k_ERemotePlayScancodeF6 :: 63;
    k_ERemotePlayScancodeF7 :: 64;
    k_ERemotePlayScancodeF8 :: 65;
    k_ERemotePlayScancodeF9 :: 66;
    k_ERemotePlayScancodeF10 :: 67;
    k_ERemotePlayScancodeF11 :: 68;
    k_ERemotePlayScancodeF12 :: 69;
    k_ERemotePlayScancodeInsert :: 73;
    k_ERemotePlayScancodeHome :: 74;
    k_ERemotePlayScancodePageUp :: 75;
    k_ERemotePlayScancodeDelete :: 76;
    k_ERemotePlayScancodeEnd :: 77;
    k_ERemotePlayScancodePageDown :: 78;
    k_ERemotePlayScancodeRight :: 79;
    k_ERemotePlayScancodeLeft :: 80;
    k_ERemotePlayScancodeDown :: 81;
    k_ERemotePlayScancodeUp :: 82;
    k_ERemotePlayScancodeKeypadDivide :: 84;
    k_ERemotePlayScancodeKeypadMultiply :: 85;
    k_ERemotePlayScancodeKeypadMinus :: 86;
    k_ERemotePlayScancodeKeypadPlus :: 87;
    k_ERemotePlayScancodeKeypadEnter :: 88;
    k_ERemotePlayScancodeKeypad1 :: 89;
    k_ERemotePlayScancodeKeypad2 :: 90;
    k_ERemotePlayScancodeKeypad3 :: 91;
    k_ERemotePlayScancodeKeypad4 :: 92;
    k_ERemotePlayScancodeKeypad5 :: 93;
    k_ERemotePlayScancodeKeypad6 :: 94;
    k_ERemotePlayScancodeKeypad7 :: 95;
    k_ERemotePlayScancodeKeypad8 :: 96;
    k_ERemotePlayScancodeKeypad9 :: 97;
    k_ERemotePlayScancodeKeypad0 :: 98;
    k_ERemotePlayScancodeKeypadPeriod :: 99;
    k_ERemotePlayScancodeLeftControl :: 224;
    k_ERemotePlayScancodeLeftShift :: 225;
    k_ERemotePlayScancodeLeftAlt :: 226;
    k_ERemotePlayScancodeLeftGUI :: 227;
    k_ERemotePlayScancodeRightControl :: 228;
    k_ERemotePlayScancodeRightShift :: 229;
    k_ERemotePlayScancodeRightALT :: 230;
    k_ERemotePlayScancodeRightGUI :: 231;
}

ERemotePlayKeyModifier :: enum s32 {
    k_ERemotePlayKeyModifierNone :: 0;
    k_ERemotePlayKeyModifierLeftShift :: 1;
    k_ERemotePlayKeyModifierRightShift :: 2;
    k_ERemotePlayKeyModifierLeftControl :: 64;
    k_ERemotePlayKeyModifierRightControl :: 128;
    k_ERemotePlayKeyModifierLeftAlt :: 256;
    k_ERemotePlayKeyModifierRightAlt :: 512;
    k_ERemotePlayKeyModifierLeftGUI :: 1024;
    k_ERemotePlayKeyModifierRightGUI :: 2048;
    k_ERemotePlayKeyModifierNumLock :: 4096;
    k_ERemotePlayKeyModifierCapsLock :: 8192;
    k_ERemotePlayKeyModifierMask :: 65535;
}

ESteamNetworkingAvailability :: enum s32 {
    k_ESteamNetworkingAvailability_CannotTry :: -102;
    k_ESteamNetworkingAvailability_Failed :: -101;
    k_ESteamNetworkingAvailability_Previously :: -100;
    k_ESteamNetworkingAvailability_Retrying :: -10;
    k_ESteamNetworkingAvailability_NeverTried :: 1;
    k_ESteamNetworkingAvailability_Waiting :: 2;
    k_ESteamNetworkingAvailability_Attempting :: 3;
    k_ESteamNetworkingAvailability_Current :: 100;
    k_ESteamNetworkingAvailability_Unknown :: 0;
    k_ESteamNetworkingAvailability__Force32bit :: 2147483647;
}

ESteamNetworkingIdentityType :: enum s32 {
    k_ESteamNetworkingIdentityType_Invalid :: 0;
    k_ESteamNetworkingIdentityType_SteamID :: 16;
    k_ESteamNetworkingIdentityType_XboxPairwiseID :: 17;
    k_ESteamNetworkingIdentityType_SonyPSN :: 18;
    k_ESteamNetworkingIdentityType_IPAddress :: 1;
    k_ESteamNetworkingIdentityType_GenericString :: 2;
    k_ESteamNetworkingIdentityType_GenericBytes :: 3;
    k_ESteamNetworkingIdentityType_UnknownType :: 4;
    k_ESteamNetworkingIdentityType__Force32bit :: 2147483647;
}

ESteamNetworkingFakeIPType :: enum s32 {
    k_ESteamNetworkingFakeIPType_Invalid :: 0;
    k_ESteamNetworkingFakeIPType_NotFake :: 1;
    k_ESteamNetworkingFakeIPType_GlobalIPv4 :: 2;
    k_ESteamNetworkingFakeIPType_LocalIPv4 :: 3;
    k_ESteamNetworkingFakeIPType__Force32Bit :: 2147483647;
}

ESteamNetworkingConnectionState :: enum s32 {
    k_ESteamNetworkingConnectionState_None :: 0;
    k_ESteamNetworkingConnectionState_Connecting :: 1;
    k_ESteamNetworkingConnectionState_FindingRoute :: 2;
    k_ESteamNetworkingConnectionState_Connected :: 3;
    k_ESteamNetworkingConnectionState_ClosedByPeer :: 4;
    k_ESteamNetworkingConnectionState_ProblemDetectedLocally :: 5;
    k_ESteamNetworkingConnectionState_FinWait :: -1;
    k_ESteamNetworkingConnectionState_Linger :: -2;
    k_ESteamNetworkingConnectionState_Dead :: -3;
    k_ESteamNetworkingConnectionState__Force32Bit :: 2147483647;
}

ESteamNetConnectionEnd :: enum s32 {
    k_ESteamNetConnectionEnd_Invalid :: 0;
    k_ESteamNetConnectionEnd_App_Min :: 1000;
    k_ESteamNetConnectionEnd_App_Generic :: 1000;
    k_ESteamNetConnectionEnd_App_Max :: 1999;
    k_ESteamNetConnectionEnd_AppException_Min :: 2000;
    k_ESteamNetConnectionEnd_AppException_Generic :: 2000;
    k_ESteamNetConnectionEnd_AppException_Max :: 2999;
    k_ESteamNetConnectionEnd_Local_Min :: 3000;
    k_ESteamNetConnectionEnd_Local_OfflineMode :: 3001;
    k_ESteamNetConnectionEnd_Local_ManyRelayConnectivity :: 3002;
    k_ESteamNetConnectionEnd_Local_HostedServerPrimaryRelay :: 3003;
    k_ESteamNetConnectionEnd_Local_NetworkConfig :: 3004;
    k_ESteamNetConnectionEnd_Local_Rights :: 3005;
    k_ESteamNetConnectionEnd_Local_P2P_ICE_NoPublicAddresses :: 3006;
    k_ESteamNetConnectionEnd_Local_Max :: 3999;
    k_ESteamNetConnectionEnd_Remote_Min :: 4000;
    k_ESteamNetConnectionEnd_Remote_Timeout :: 4001;
    k_ESteamNetConnectionEnd_Remote_BadCrypt :: 4002;
    k_ESteamNetConnectionEnd_Remote_BadCert :: 4003;
    k_ESteamNetConnectionEnd_Remote_BadProtocolVersion :: 4006;
    k_ESteamNetConnectionEnd_Remote_P2P_ICE_NoPublicAddresses :: 4007;
    k_ESteamNetConnectionEnd_Remote_Max :: 4999;
    k_ESteamNetConnectionEnd_Misc_Min :: 5000;
    k_ESteamNetConnectionEnd_Misc_Generic :: 5001;
    k_ESteamNetConnectionEnd_Misc_InternalError :: 5002;
    k_ESteamNetConnectionEnd_Misc_Timeout :: 5003;
    k_ESteamNetConnectionEnd_Misc_SteamConnectivity :: 5005;
    k_ESteamNetConnectionEnd_Misc_NoRelaySessionsToClient :: 5006;
    k_ESteamNetConnectionEnd_Misc_P2P_Rendezvous :: 5008;
    k_ESteamNetConnectionEnd_Misc_P2P_NAT_Firewall :: 5009;
    k_ESteamNetConnectionEnd_Misc_PeerSentNoConnection :: 5010;
    k_ESteamNetConnectionEnd_Misc_Max :: 5999;
    k_ESteamNetConnectionEnd__Force32Bit :: 2147483647;
}

ESteamNetworkingConfigScope :: enum s32 {
    k_ESteamNetworkingConfig_Global :: 1;
    k_ESteamNetworkingConfig_SocketsInterface :: 2;
    k_ESteamNetworkingConfig_ListenSocket :: 3;
    k_ESteamNetworkingConfig_Connection :: 4;
    k_ESteamNetworkingConfigScope__Force32Bit :: 2147483647;
}

ESteamNetworkingConfigDataType :: enum s32 {
    k_ESteamNetworkingConfig_Int32 :: 1;
    k_ESteamNetworkingConfig_Int64 :: 2;
    k_ESteamNetworkingConfig_Float :: 3;
    k_ESteamNetworkingConfig_String :: 4;
    k_ESteamNetworkingConfig_Ptr :: 5;
    k_ESteamNetworkingConfigDataType__Force32Bit :: 2147483647;
}

ESteamNetworkingConfigValue :: enum s32 {
    k_ESteamNetworkingConfig_Invalid :: 0;
    k_ESteamNetworkingConfig_TimeoutInitial :: 24;
    k_ESteamNetworkingConfig_TimeoutConnected :: 25;
    k_ESteamNetworkingConfig_SendBufferSize :: 9;
    k_ESteamNetworkingConfig_RecvBufferSize :: 47;
    k_ESteamNetworkingConfig_RecvBufferMessages :: 48;
    k_ESteamNetworkingConfig_RecvMaxMessageSize :: 49;
    k_ESteamNetworkingConfig_RecvMaxSegmentsPerPacket :: 50;
    k_ESteamNetworkingConfig_ConnectionUserData :: 40;
    k_ESteamNetworkingConfig_SendRateMin :: 10;
    k_ESteamNetworkingConfig_SendRateMax :: 11;
    k_ESteamNetworkingConfig_NagleTime :: 12;
    k_ESteamNetworkingConfig_IP_AllowWithoutAuth :: 23;
    k_ESteamNetworkingConfig_IPLocalHost_AllowWithoutAuth :: 52;
    k_ESteamNetworkingConfig_MTU_PacketSize :: 32;
    k_ESteamNetworkingConfig_MTU_DataSize :: 33;
    k_ESteamNetworkingConfig_Unencrypted :: 34;
    k_ESteamNetworkingConfig_SymmetricConnect :: 37;
    k_ESteamNetworkingConfig_LocalVirtualPort :: 38;
    k_ESteamNetworkingConfig_DualWifi_Enable :: 39;
    k_ESteamNetworkingConfig_EnableDiagnosticsUI :: 46;
    k_ESteamNetworkingConfig_SendTimeSincePreviousPacket :: 59;
    k_ESteamNetworkingConfig_FakePacketLoss_Send :: 2;
    k_ESteamNetworkingConfig_FakePacketLoss_Recv :: 3;
    k_ESteamNetworkingConfig_FakePacketLag_Send :: 4;
    k_ESteamNetworkingConfig_FakePacketLag_Recv :: 5;
    k_ESteamNetworkingConfig_FakePacketJitter_Send_Avg :: 53;
    k_ESteamNetworkingConfig_FakePacketJitter_Send_Max :: 54;
    k_ESteamNetworkingConfig_FakePacketJitter_Send_Pct :: 55;
    k_ESteamNetworkingConfig_FakePacketJitter_Recv_Avg :: 56;
    k_ESteamNetworkingConfig_FakePacketJitter_Recv_Max :: 57;
    k_ESteamNetworkingConfig_FakePacketJitter_Recv_Pct :: 58;
    k_ESteamNetworkingConfig_FakePacketReorder_Send :: 6;
    k_ESteamNetworkingConfig_FakePacketReorder_Recv :: 7;
    k_ESteamNetworkingConfig_FakePacketReorder_Time :: 8;
    k_ESteamNetworkingConfig_FakePacketDup_Send :: 26;
    k_ESteamNetworkingConfig_FakePacketDup_Recv :: 27;
    k_ESteamNetworkingConfig_FakePacketDup_TimeMax :: 28;
    k_ESteamNetworkingConfig_PacketTraceMaxBytes :: 41;
    k_ESteamNetworkingConfig_FakeRateLimit_Send_Rate :: 42;
    k_ESteamNetworkingConfig_FakeRateLimit_Send_Burst :: 43;
    k_ESteamNetworkingConfig_FakeRateLimit_Recv_Rate :: 44;
    k_ESteamNetworkingConfig_FakeRateLimit_Recv_Burst :: 45;
    k_ESteamNetworkingConfig_OutOfOrderCorrectionWindowMicroseconds :: 51;
    k_ESteamNetworkingConfig_Callback_ConnectionStatusChanged :: 201;
    k_ESteamNetworkingConfig_Callback_AuthStatusChanged :: 202;
    k_ESteamNetworkingConfig_Callback_RelayNetworkStatusChanged :: 203;
    k_ESteamNetworkingConfig_Callback_MessagesSessionRequest :: 204;
    k_ESteamNetworkingConfig_Callback_MessagesSessionFailed :: 205;
    k_ESteamNetworkingConfig_Callback_CreateConnectionSignaling :: 206;
    k_ESteamNetworkingConfig_Callback_FakeIPResult :: 207;
    k_ESteamNetworkingConfig_P2P_STUN_ServerList :: 103;
    k_ESteamNetworkingConfig_P2P_Transport_ICE_Enable :: 104;
    k_ESteamNetworkingConfig_P2P_Transport_ICE_Penalty :: 105;
    k_ESteamNetworkingConfig_P2P_Transport_SDR_Penalty :: 106;
    k_ESteamNetworkingConfig_P2P_TURN_ServerList :: 107;
    k_ESteamNetworkingConfig_P2P_TURN_UserList :: 108;
    k_ESteamNetworkingConfig_P2P_TURN_PassList :: 109;
    k_ESteamNetworkingConfig_P2P_Transport_ICE_Implementation :: 110;
    k_ESteamNetworkingConfig_SDRClient_ConsecutitivePingTimeoutsFailInitial :: 19;
    k_ESteamNetworkingConfig_SDRClient_ConsecutitivePingTimeoutsFail :: 20;
    k_ESteamNetworkingConfig_SDRClient_MinPingsBeforePingAccurate :: 21;
    k_ESteamNetworkingConfig_SDRClient_SingleSocket :: 22;
    k_ESteamNetworkingConfig_SDRClient_ForceRelayCluster :: 29;
    k_ESteamNetworkingConfig_SDRClient_DevTicket :: 30;
    k_ESteamNetworkingConfig_SDRClient_ForceProxyAddr :: 31;
    k_ESteamNetworkingConfig_SDRClient_FakeClusterPing :: 36;
    k_ESteamNetworkingConfig_SDRClient_LimitPingProbesToNearestN :: 60;
    k_ESteamNetworkingConfig_LogLevel_AckRTT :: 13;
    k_ESteamNetworkingConfig_LogLevel_PacketDecode :: 14;
    k_ESteamNetworkingConfig_LogLevel_Message :: 15;
    k_ESteamNetworkingConfig_LogLevel_PacketGaps :: 16;
    k_ESteamNetworkingConfig_LogLevel_P2PRendezvous :: 17;
    k_ESteamNetworkingConfig_LogLevel_SDRRelayPings :: 18;
    k_ESteamNetworkingConfig_ECN :: 999;
    k_ESteamNetworkingConfig_SDRClient_EnableTOSProbes :: 998;
    k_ESteamNetworkingConfig_DELETED_EnumerateDevVars :: 35;
    k_ESteamNetworkingConfigValue__Force32Bit :: 2147483647;
}

ESteamNetworkingGetConfigValueResult :: enum s32 {
    k_ESteamNetworkingGetConfigValue_BadValue :: -1;
    k_ESteamNetworkingGetConfigValue_BadScopeObj :: -2;
    k_ESteamNetworkingGetConfigValue_BufferTooSmall :: -3;
    k_ESteamNetworkingGetConfigValue_OK :: 1;
    k_ESteamNetworkingGetConfigValue_OKInherited :: 2;
    k_ESteamNetworkingGetConfigValueResult__Force32Bit :: 2147483647;
}

ESteamNetworkingSocketsDebugOutputType :: enum s32 {
    k_ESteamNetworkingSocketsDebugOutputType_None :: 0;
    k_ESteamNetworkingSocketsDebugOutputType_Bug :: 1;
    k_ESteamNetworkingSocketsDebugOutputType_Error :: 2;
    k_ESteamNetworkingSocketsDebugOutputType_Important :: 3;
    k_ESteamNetworkingSocketsDebugOutputType_Warning :: 4;
    k_ESteamNetworkingSocketsDebugOutputType_Msg :: 5;
    k_ESteamNetworkingSocketsDebugOutputType_Verbose :: 6;
    k_ESteamNetworkingSocketsDebugOutputType_Debug :: 7;
    k_ESteamNetworkingSocketsDebugOutputType_Everything :: 8;
    k_ESteamNetworkingSocketsDebugOutputType__Force32Bit :: 2147483647;
}

ESteamAPIInitResult :: enum s32 {
    k_ESteamAPIInitResult_OK :: 0;
    k_ESteamAPIInitResult_FailedGeneric :: 1;
    k_ESteamAPIInitResult_NoSteamClient :: 2;
    k_ESteamAPIInitResult_VersionMismatch :: 3;
}

EServerMode :: enum s32 {
    eServerModeInvalid :: 0;
    eServerModeNoAuthentication :: 1;
    eServerModeAuthentication :: 2;
    eServerModeAuthenticationAndSecure :: 3;
}

SteamIPAddress_t :: struct {
    union {
        m_rgubIPv6 : [16]uint8 #align 1;
        RgubIPv6 : [16]uint8 #align 1;
    }
    union {
        m_eType : ESteamIPType #align 1;
        Type : ESteamIPType #align 1;
    }
}

FriendGameInfo_t :: struct {
    union {
        m_gameID : CGameID #align 1;
        GameID : CGameID #align 1;
    }
    union {
        m_unGameIP : uint32;
        GameIP : uint32;
    }
    union {
        m_usGamePort : uint16;
        GamePort : uint16;
    }
    union {
        m_usQueryPort : uint16;
        QueryPort : uint16;
    }
    union {
        m_steamIDLobby : CSteamID #align 1;
        SteamIDLobby : CSteamID #align 1;
    }
}

MatchMakingKeyValuePair_t :: struct {
    union {
        m_szKey : [256]char;
        Key : [256]char;
    }
    union {
        m_szValue : [256]char;
        Value : [256]char;
    }
}

servernetadr_t :: struct {
    union {
        m_usConnectionPort : uint16;
        ConnectionPort : uint16;
    }
    union {
        m_usQueryPort : uint16;
        QueryPort : uint16;
    }
    union {
        m_unIP : uint32;
        IP : uint32;
    }
}

gameserveritem_t :: struct {
    union {
        m_NetAdr : servernetadr_t;
        NetAdr : servernetadr_t;
    }
    union {
        m_nPing : s32;
        Ping : s32;
    }
    union {
        m_bHadSuccessfulResponse : bool;
        HadSuccessfulResponse : bool;
    }
    union {
        m_bDoNotRefresh : bool;
        DoNotRefresh : bool;
    }
    union {
        m_szGameDir : [32]char;
        GameDir : [32]char;
    }
    union {
        m_szMap : [32]char;
        Map : [32]char;
    }
    union {
        m_szGameDescription : [64]char;
        GameDescription : [64]char;
    }
    union {
        m_nAppID : uint32;
        AppID : uint32;
    }
    union {
        m_nPlayers : s32;
        Players : s32;
    }
    union {
        m_nMaxPlayers : s32;
        MaxPlayers : s32;
    }
    union {
        m_nBotPlayers : s32;
        BotPlayers : s32;
    }
    union {
        m_bPassword : bool;
        Password : bool;
    }
    union {
        m_bSecure : bool;
        Secure : bool;
    }
    union {
        m_ulTimeLastPlayed : uint32;
        TimeLastPlayed : uint32;
    }
    union {
        m_nServerVersion : s32;
        ServerVersion : s32;
    }
    union {
        m_szServerName : [64]char;
        ServerName : [64]char;
    }
    union {
        m_szGameTags : [128]char;
        GameTags : [128]char;
    }
    union {
        m_steamID : CSteamID #align 1;
        SteamID : CSteamID #align 1;
    }
    union {
        m_nCurrentFriendCount : s32;
        CurrentFriendCount : s32;
    }
    union {
        m_nTotalFriendCount : s32;
        TotalFriendCount : s32;
    }
}

SteamPartyBeaconLocation_t :: struct {
    union {
        m_eType : ESteamPartyBeaconLocationType;
        Type : ESteamPartyBeaconLocationType;
    }
    union {
        m_ulLocationID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        LocationID : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
}

SteamParamStringArray_t :: struct {
    union {
        m_ppStrings : **char #align STEAM_CALLBACK_ALIGNMENT;
        Strings : **char #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_nNumStrings : int32;
        NumStrings : int32;
    }
}

LeaderboardEntry_t :: struct {
    union {
        m_steamIDUser : CSteamID #align 1;
        SteamIDUser : CSteamID #align 1;
    }
    union {
        m_nGlobalRank : int32;
        GlobalRank : int32;
    }
    union {
        m_nScore : int32;
        Score : int32;
    }
    union {
        m_cDetails : int32;
        Details : int32;
    }
    union {
        m_hUGC : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        UGC : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
}

P2PSessionState_t :: struct {
    union {
        m_bConnectionActive : uint8;
        ConnectionActive : uint8;
    }
    union {
        m_bConnecting : uint8;
        Connecting : uint8;
    }
    union {
        m_eP2PSessionError : uint8;
        P2PSessionError : uint8;
    }
    union {
        m_bUsingRelay : uint8;
        UsingRelay : uint8;
    }
    union {
        m_nBytesQueuedForSend : int32;
        BytesQueuedForSend : int32;
    }
    union {
        m_nPacketsQueuedForSend : int32;
        PacketsQueuedForSend : int32;
    }
    union {
        m_nRemoteIP : uint32;
        RemoteIP : uint32;
    }
    union {
        m_nRemotePort : uint16;
        RemotePort : uint16;
    }
}

InputAnalogActionData_t :: struct {
    eMode : EInputSourceMode #align 1;
    x : float #align 1;
    y : float #align 1;
    bActive : bool #align 1;
}

InputDigitalActionData_t :: struct {
    bState : bool #align 1;
    bActive : bool #align 1;
}

InputMotionData_t :: struct {
    rotQuatX : float #align 1;
    rotQuatY : float #align 1;
    rotQuatZ : float #align 1;
    rotQuatW : float #align 1;
    posAccelX : float #align 1;
    posAccelY : float #align 1;
    posAccelZ : float #align 1;
    rotVelX : float #align 1;
    rotVelY : float #align 1;
    rotVelZ : float #align 1;
}

SteamUGCDetails_t :: struct {
    union {
        m_nPublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
        PublishedFileId : PublishedFileId_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_eResult : EResult;
        Result : EResult;
    }
    union {
        m_eFileType : EWorkshopFileType;
        FileType : EWorkshopFileType;
    }
    union {
        m_nCreatorAppID : AppId_t;
        CreatorAppID : AppId_t;
    }
    union {
        m_nConsumerAppID : AppId_t;
        ConsumerAppID : AppId_t;
    }
    union {
        m_rgchTitle : [129]char;
        RgchTitle : [129]char;
    }
    union {
        m_rgchDescription : [8000]char;
        RgchDescription : [8000]char;
    }
    union {
        m_ulSteamIDOwner : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        SteamIDOwner : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_rtimeCreated : uint32;
        RtimeCreated : uint32;
    }
    union {
        m_rtimeUpdated : uint32;
        RtimeUpdated : uint32;
    }
    union {
        m_rtimeAddedToUserList : uint32;
        RtimeAddedToUserList : uint32;
    }
    union {
        m_eVisibility : ERemoteStoragePublishedFileVisibility;
        Visibility : ERemoteStoragePublishedFileVisibility;
    }
    union {
        m_bBanned : bool;
        Banned : bool;
    }
    union {
        m_bAcceptedForUse : bool;
        AcceptedForUse : bool;
    }
    union {
        m_bTagsTruncated : bool;
        TagsTruncated : bool;
    }
    union {
        m_rgchTags : [1025]char;
        RgchTags : [1025]char;
    }
    union {
        m_hFile : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        File : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_hPreviewFile : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
        PreviewFile : UGCHandle_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_pchFileName : [260]char;
        FileName : [260]char;
    }
    union {
        m_nFileSize : int32;
        FileSize : int32;
    }
    union {
        m_nPreviewFileSize : int32;
        PreviewFileSize : int32;
    }
    union {
        m_rgchURL : [256]char;
        RgchURL : [256]char;
    }
    union {
        m_unVotesUp : uint32;
        VotesUp : uint32;
    }
    union {
        m_unVotesDown : uint32;
        VotesDown : uint32;
    }
    union {
        m_flScore : float;
        Score : float;
    }
    union {
        m_unNumChildren : uint32;
        NumChildren : uint32;
    }
    union {
        m_ulTotalFilesSize : uint64 #align STEAM_CALLBACK_ALIGNMENT;
        TotalFilesSize : uint64 #align STEAM_CALLBACK_ALIGNMENT;
    }
}

SteamItemDetails_t :: struct {
    union {
        m_itemId : SteamItemInstanceID_t #align STEAM_CALLBACK_ALIGNMENT;
        ItemId : SteamItemInstanceID_t #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_iDefinition : SteamItemDef_t;
        Definition : SteamItemDef_t;
    }
    union {
        m_unQuantity : uint16;
        Quantity : uint16;
    }
    union {
        m_unFlags : uint16;
        Flags : uint16;
    }
}

RemotePlayInputMouseMotion_t :: struct {
    union {
        m_bAbsolute : bool;
        Absolute : bool;
    }
    union {
        m_flNormalizedX : float;
        NormalizedX : float;
    }
    union {
        m_flNormalizedY : float;
        NormalizedY : float;
    }
    union {
        m_nDeltaX : s32;
        DeltaX : s32;
    }
    union {
        m_nDeltaY : s32;
        DeltaY : s32;
    }
}

RemotePlayInputMouseWheel_t :: struct {
    union {
        m_eDirection : ERemotePlayMouseWheelDirection;
        Direction : ERemotePlayMouseWheelDirection;
    }
    union {
        m_flAmount : float;
        Amount : float;
    }
}

RemotePlayInputKey_t :: struct {
    union {
        m_eScancode : s32;
        Scancode : s32;
    }
    union {
        m_unModifiers : uint32;
        Modifiers : uint32;
    }
    union {
        m_unKeycode : uint32;
        Keycode : uint32;
    }
}

SteamNetworkingIPAddr :: struct {
    m_ipv6 : [16]uint8 #align 1;
    m_port : uint16 #align 1;
}

SteamNetworkingIdentity :: struct {
    union {
        m_eType : ESteamNetworkingIdentityType #align 1;
        Type : ESteamNetworkingIdentityType #align 1;
    }
    union {
        m_cbSize : s32 #align 1;
        Size : s32 #align 1;
    }
    union {
        m_szUnknownRawString : [128]char #align 1;
        UnknownRawString : [128]char #align 1;
    }
}

SteamNetConnectionInfo_t :: struct {
    union {
        m_identityRemote : SteamNetworkingIdentity;
        IdentityRemote : SteamNetworkingIdentity;
    }
    union {
        m_nUserData : int64 #align STEAM_CALLBACK_ALIGNMENT;
        UserData : int64 #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_hListenSocket : HSteamListenSocket;
        ListenSocket : HSteamListenSocket;
    }
    union {
        m_addrRemote : SteamNetworkingIPAddr;
        AddrRemote : SteamNetworkingIPAddr;
    }
    m__pad1 : uint16;
    union {
        m_idPOPRemote : SteamNetworkingPOPID;
        POPRemote : SteamNetworkingPOPID;
    }
    union {
        m_idPOPRelay : SteamNetworkingPOPID;
        POPRelay : SteamNetworkingPOPID;
    }
    union {
        m_eState : ESteamNetworkingConnectionState;
        State : ESteamNetworkingConnectionState;
    }
    union {
        m_eEndReason : s32;
        EndReason : s32;
    }
    union {
        m_szEndDebug : [128]char;
        EndDebug : [128]char;
    }
    union {
        m_szConnectionDescription : [128]char;
        ConnectionDescription : [128]char;
    }
    union {
        m_nFlags : s32;
        Flags : s32;
    }
    reserved : [63]uint32;
}

SteamNetConnectionRealTimeStatus_t :: struct {
    union {
        m_eState : ESteamNetworkingConnectionState;
        State : ESteamNetworkingConnectionState;
    }
    union {
        m_nPing : s32;
        Ping : s32;
    }
    union {
        m_flConnectionQualityLocal : float;
        ConnectionQualityLocal : float;
    }
    union {
        m_flConnectionQualityRemote : float;
        ConnectionQualityRemote : float;
    }
    union {
        m_flOutPacketsPerSec : float;
        OutPacketsPerSec : float;
    }
    union {
        m_flOutBytesPerSec : float;
        OutBytesPerSec : float;
    }
    union {
        m_flInPacketsPerSec : float;
        InPacketsPerSec : float;
    }
    union {
        m_flInBytesPerSec : float;
        InBytesPerSec : float;
    }
    union {
        m_nSendRateBytesPerSecond : s32;
        SendRateBytesPerSecond : s32;
    }
    union {
        m_cbPendingUnreliable : s32;
        PendingUnreliable : s32;
    }
    union {
        m_cbPendingReliable : s32;
        PendingReliable : s32;
    }
    union {
        m_cbSentUnackedReliable : s32;
        SentUnackedReliable : s32;
    }
    union {
        m_usecQueueTime : SteamNetworkingMicroseconds #align STEAM_CALLBACK_ALIGNMENT;
        UsecQueueTime : SteamNetworkingMicroseconds #align STEAM_CALLBACK_ALIGNMENT;
    }
    union {
        m_usecMaxJitter : int32;
        UsecMaxJitter : int32;
    }
    reserved : [15]uint32;
}

SteamNetConnectionRealTimeLaneStatus_t :: struct {
    union {
        m_cbPendingUnreliable : s32;
        PendingUnreliable : s32;
    }
    union {
        m_cbPendingReliable : s32;
        PendingReliable : s32;
    }
    union {
        m_cbSentUnackedReliable : s32;
        SentUnackedReliable : s32;
    }
    _reservePad1 : s32;
    union {
        m_usecQueueTime : SteamNetworkingMicroseconds #align STEAM_CALLBACK_ALIGNMENT;
        UsecQueueTime : SteamNetworkingMicroseconds #align STEAM_CALLBACK_ALIGNMENT;
    }
    reserved : [10]uint32;
}

SteamNetworkingMessage_t :: struct {
    union {
        m_pData : *void;
        Data : *void;
    }
    union {
        m_cbSize : s32;
        Size : s32;
    }
    m_conn : HSteamNetConnection;
    union {
        m_identityPeer : SteamNetworkingIdentity;
        IdentityPeer : SteamNetworkingIdentity;
    }
    union {
        m_nConnUserData : int64;
        ConnUserData : int64;
    }
    union {
        m_usecTimeReceived : SteamNetworkingMicroseconds;
        UsecTimeReceived : SteamNetworkingMicroseconds;
    }
    union {
        m_nMessageNumber : int64;
        MessageNumber : int64;
    }
    union {
        m_pfnFreeData : *void;
        FreeData : *void;
    }
    union {
        m_pfnRelease : *void;
        Release : *void;
    }
    union {
        m_nChannel : s32;
        Channel : s32;
    }
    union {
        m_nFlags : s32;
        Flags : s32;
    }
    union {
        m_nUserData : int64;
        UserData : int64;
    }
    union {
        m_idxLane : uint16;
        Lane : uint16;
    }
    _pad1__ : uint16;
}

SteamNetworkPingLocation_t :: struct {
    m_data : [512]uint8;
}

SteamNetworkingConfigValue_t :: struct {
    union {
        m_eValue : ESteamNetworkingConfigValue;
        Value : ESteamNetworkingConfigValue;
    }
    union {
        m_eDataType : ESteamNetworkingConfigDataType;
        DataType : ESteamNetworkingConfigDataType;
    }
    m_int64 : int64_t;
}

SteamDatagramHostedAddress :: struct {
    union {
        m_cbSize : s32;
        Size : s32;
    }
    m_data : [128]char;
}

SteamDatagramGameCoordinatorServerLogin :: struct {
    m_identity : SteamNetworkingIdentity;
    m_routing : SteamDatagramHostedAddress;
    union {
        m_nAppID : AppId_t;
        AppID : AppId_t;
    }
    m_rtime : RTime32;
    union {
        m_cbAppData : s32;
        AppData : s32;
    }
    union {
        m_appData : [2048]char;
        Data : [2048]char;
    }
}

uint8 :: u8;
int8 :: s8;
int16 :: s16;
uint16 :: u16;
int32 :: s32;
uint32 :: uint;
int64 :: s64;
uint64 :: u64;
lint64 :: s64;
ulint64 :: u64;
intp :: s64;
uintp :: u64;
AppId_t :: uint;
DepotId_t :: uint;
RTime32 :: uint;
SteamAPICall_t :: u64;
AccountID_t :: uint;
PartyBeaconID_t :: u64;
HAuthTicket :: uint;
PFNPreMinidumpCallback :: *void;
HSteamPipe :: s32;
HSteamUser :: s32;
SteamErrMsg :: [1024] char;
FriendsGroupID_t :: s16;
HServerListRequest :: *void;
HServerQuery :: s32;
UGCHandle_t :: u64;
PublishedFileUpdateHandle_t :: u64;
PublishedFileId_t :: u64;
UGCFileWriteStreamHandle_t :: u64;
SteamLeaderboard_t :: u64;
SteamLeaderboardEntries_t :: u64;
SNetSocket_t :: uint;
SNetListenSocket_t :: uint;
ScreenshotHandle :: uint;
HTTPRequestHandle :: uint;
HTTPCookieContainerHandle :: uint;
InputHandle_t :: u64;
InputActionSetHandle_t :: u64;
InputDigitalActionHandle_t :: u64;
InputAnalogActionHandle_t :: u64;
SteamInputActionEventCallbackPointer :: #type (event: *SteamInputActionEvent_t) #c_call;
ControllerHandle_t :: u64;
ControllerActionSetHandle_t :: u64;
ControllerDigitalActionHandle_t :: u64;
ControllerAnalogActionHandle_t :: u64;
UGCQueryHandle_t :: u64;
UGCUpdateHandle_t :: u64;
HHTMLBrowser :: uint;
SteamItemInstanceID_t :: u64;
SteamItemDef_t :: s32;
SteamInventoryResult_t :: s32;
SteamInventoryUpdateHandle_t :: u64;
TimelineEventHandle_t :: u64;
RemotePlaySessionID_t :: uint;
RemotePlayCursorID_t :: uint;
FnSteamNetConnectionStatusChanged :: *void;
FnSteamNetAuthenticationStatusChanged :: *void;
FnSteamRelayNetworkStatusChanged :: *void;
FnSteamNetworkingMessagesSessionRequest :: *void;
FnSteamNetworkingMessagesSessionFailed :: *void;
FnSteamNetworkingFakeIPResult :: *void;
HSteamNetConnection :: uint;
HSteamListenSocket :: uint;
HSteamNetPollGroup :: uint;
SteamNetworkingErrMsg :: [1024] char;
SteamNetworkingPOPID :: uint;
SteamNetworkingMicroseconds :: s64;
FSteamNetworkingSocketsDebugOutput :: *void;
ISteamClient :: struct {};
ISteamUser :: struct {};
ISteamFriends :: struct {};
ISteamUtils :: struct {};
ISteamMatchmaking :: struct {};
ISteamMatchmakingServerListResponse :: struct {};
ISteamMatchmakingPingResponse :: struct {};
ISteamMatchmakingPlayersResponse :: struct {};
ISteamMatchmakingRulesResponse :: struct {};
ISteamMatchmakingServerFriendsResponse :: struct {};
ISteamMatchmakingServers :: struct {};
ISteamParties :: struct {};
ISteamRemoteStorage :: struct {};
ISteamUserStats :: struct {};
ISteamApps :: struct {};
ISteamNetworking :: struct {};
ISteamScreenshots :: struct {};
ISteamMusic :: struct {};
ISteamHTTP :: struct {};
ISteamInput :: struct {};
ISteamController :: struct {};
ISteamUGC :: struct {};

EHTMLMouseButton :: enum s32 {
    eHTMLMouseButton_Left :: 0;
    eHTMLMouseButton_Right :: 1;
    eHTMLMouseButton_Middle :: 2;
}

EHTMLMouseCursor :: enum s32 {
    k_EHTMLMouseCursor_User :: 0;
    k_EHTMLMouseCursor_None :: 1;
    k_EHTMLMouseCursor_Arrow :: 2;
    k_EHTMLMouseCursor_IBeam :: 3;
    k_EHTMLMouseCursor_Hourglass :: 4;
    k_EHTMLMouseCursor_WaitArrow :: 5;
    k_EHTMLMouseCursor_Crosshair :: 6;
    k_EHTMLMouseCursor_Up :: 7;
    k_EHTMLMouseCursor_SizeNW :: 8;
    k_EHTMLMouseCursor_SizeSE :: 9;
    k_EHTMLMouseCursor_SizeNE :: 10;
    k_EHTMLMouseCursor_SizeSW :: 11;
    k_EHTMLMouseCursor_SizeW :: 12;
    k_EHTMLMouseCursor_SizeE :: 13;
    k_EHTMLMouseCursor_SizeN :: 14;
    k_EHTMLMouseCursor_SizeS :: 15;
    k_EHTMLMouseCursor_SizeWE :: 16;
    k_EHTMLMouseCursor_SizeNS :: 17;
    k_EHTMLMouseCursor_SizeAll :: 18;
    k_EHTMLMouseCursor_No :: 19;
    k_EHTMLMouseCursor_Hand :: 20;
    k_EHTMLMouseCursor_Blank :: 21;
    k_EHTMLMouseCursor_MiddlePan :: 22;
    k_EHTMLMouseCursor_NorthPan :: 23;
    k_EHTMLMouseCursor_NorthEastPan :: 24;
    k_EHTMLMouseCursor_EastPan :: 25;
    k_EHTMLMouseCursor_SouthEastPan :: 26;
    k_EHTMLMouseCursor_SouthPan :: 27;
    k_EHTMLMouseCursor_SouthWestPan :: 28;
    k_EHTMLMouseCursor_WestPan :: 29;
    k_EHTMLMouseCursor_NorthWestPan :: 30;
    k_EHTMLMouseCursor_Alias :: 31;
    k_EHTMLMouseCursor_Cell :: 32;
    k_EHTMLMouseCursor_ColResize :: 33;
    k_EHTMLMouseCursor_CopyCur :: 34;
    k_EHTMLMouseCursor_VerticalText :: 35;
    k_EHTMLMouseCursor_RowResize :: 36;
    k_EHTMLMouseCursor_ZoomIn :: 37;
    k_EHTMLMouseCursor_ZoomOut :: 38;
    k_EHTMLMouseCursor_Help :: 39;
    k_EHTMLMouseCursor_Custom :: 40;
    k_EHTMLMouseCursor_SizeNWSE :: 41;
    k_EHTMLMouseCursor_SizeNESW :: 42;
    k_EHTMLMouseCursor_last :: 43;
}

EHTMLKeyModifiers :: enum_flags u32 {
    k_eHTMLKeyModifier_None :: 0;
    k_eHTMLKeyModifier_AltDown :: 1;
    k_eHTMLKeyModifier_CtrlDown :: 2;
    k_eHTMLKeyModifier_ShiftDown :: 4;
}
ISteamHTMLSurface :: struct {};
ISteamInventory :: struct {};
ISteamTimeline :: struct {};
ISteamVideo :: struct {};
ISteamParentalSettings :: struct {};
ISteamRemotePlay :: struct {};
ISteamNetworkingMessages :: struct {};
ISteamNetworkingSockets :: struct {};
ISteamNetworkingUtils :: struct {};
ISteamGameServer :: struct {};
ISteamGameServerStats :: struct {};
ISteamNetworkingFakeUDPPort :: struct {};
ScePadTriggerEffectParam :: struct {}
ISteamNetworkingConnectionSignaling :: struct {}
ISteamNetworkingSignalingRecvContext :: struct {}

CallbackID :: enum s32 {
    RemoteStoragePublishedFileSubscribed_t :: 1321;
    UserSubscribedItemsListChanged_t :: 3418;
    DeleteItemResult_t :: 3417;
    SteamInventoryEligiblePromoItemDefIDs_t :: 4703;
    UserStatsStored_t :: 1102;
    SteamServersConnected_t :: 101;
    LobbyChatMsg_t :: 507;
    IPCFailure_t :: 117;
    ScreenshotReady_t :: 2301;
    RemoteStorageUpdateUserPublishedItemVoteResult_t :: 1324;
    GSGameplayStats_t :: 207;
    LeaderboardScoreUploaded_t :: 1106;
    GSClientApprove_t :: 201;
    RemoteStorageEnumerateWorkshopFilesResult_t :: 1319;
    SteamNetworkingMessagesSessionFailed_t :: 1252;
    SteamInputConfigurationLoaded_t :: 2803;
    SteamNetworkingFakeIPResult_t :: 1223;
    AddAppDependencyResult_t :: 3414;
    HTML_StatusText_t :: 4523;
    SteamUGCQueryCompleted_t :: 3401;
    LobbyMatchList_t :: 510;
    RemoteStorageEnumeratePublishedFilesByUserActionResult_t :: 1328;
    HTML_BrowserReady_t :: 4501;
    RemoteStoragePublishFileResult_t :: 1309;
    GetAuthSessionTicketResponse_t :: 163;
    DownloadItemResult_t :: 3406;
    SteamRelayNetworkStatus_t :: 1281;
    EncryptedAppTicketResponse_t :: 154;
    SteamRemotePlaySessionConnected_t :: 5701;
    SteamInputDeviceConnected_t :: 2801;
    GSStatsStored_t :: 1801;
    VolumeHasChanged_t :: 4002;
    RemoteStoragePublishedFileUpdated_t :: 1330;
    LicensesUpdated_t :: 125;
    HTML_HorizontalScroll_t :: 4511;
    ClanOfficerListResponse_t :: 335;
    SteamRemotePlayTogetherGuestInvite_t :: 5703;
    StartPlaytimeTrackingResult_t :: 3410;
    LeaderboardScoresDownloaded_t :: 1105;
    RemoteStorageEnumerateUserSharedWorkshopFilesResult_t :: 1326;
    NewUrlLaunchParameters_t :: 1014;
    CreateItemResult_t :: 3403;
    HTML_StartRequest_t :: 4503;
    SteamTimelineEventRecordingExists_t :: 6002;
    DurationControl_t :: 167;
    FriendsEnumerateFollowingList_t :: 346;
    FileDetailsResult_t :: 1023;
    GSClientKick_t :: 203;
    UnreadChatMessagesChanged_t :: 348;
    NumberOfCurrentPlayers_t :: 1107;
    JoinClanChatRoomCompletionResult_t :: 342;
    EquippedProfileItems_t :: 351;
    RemoteStoragePublishFileProgress_t :: 1329;
    JoinPartyCallback_t :: 5301;
    HTML_FileOpenDialog_t :: 4516;
    GamepadTextInputDismissed_t :: 714;
    GSClientGroupStatus_t :: 208;
    RemoteStorageSubscribePublishedFileResult_t :: 1313;
    SteamUGCRequestUGCDetailsResult_t :: 3402;
    AssociateWithClanResult_t :: 210;
    HTML_ShowToolTip_t :: 4524;
    RemoteStorageDeletePublishedFileResult_t :: 1311;
    ItemInstalled_t :: 3405;
    HTML_NewWindow_t :: 4521;
    SteamTimelineGamePhaseRecordingExists_t :: 6001;
    HTML_OpenLinkInNewTab_t :: 4507;
    MarketEligibilityResponse_t :: 166;
    CheckFileSignature_t :: 705;
    SteamInventoryStartPurchaseResult_t :: 4704;
    GameLobbyJoinRequested_t :: 333;
    RemoteStorageEnumerateUserPublishedFilesResult_t :: 1312;
    GameConnectedChatJoin_t :: 339;
    SteamNetConnectionStatusChangedCallback_t :: 1221;
    GameConnectedChatLeave_t :: 340;
    WorkshopEULAStatus_t :: 3420;
    AvailableBeaconLocationsUpdated_t :: 5305;
    SubmitItemUpdateResult_t :: 3404;
    ReservationNotificationCallback_t :: 5303;
    HTTPRequestHeadersReceived_t :: 2102;
    RemoteStorageFileReadAsyncComplete_t :: 1332;
    GSReputation_t :: 209;
    DownloadClanActivityCountsResult_t :: 341;
    SteamRemotePlaySessionAvatarLoaded_t :: 5704;
    SocketStatusCallback_t :: 1201;
    SteamInputDeviceDisconnected_t :: 2802;
    SteamInventoryFullUpdate_t :: 4701;
    HTML_FinishedRequest_t :: 4506;
    RemoteStoragePublishedFileDeleted_t :: 1323;
    ActiveBeaconsUpdated_t :: 5306;
    StopPlaytimeTrackingResult_t :: 3411;
    HTML_JSAlert_t :: 4514;
    ChangeNumOpenSlotsCallback_t :: 5304;
    GSPolicyResponse_t :: 115;
    FavoritesListAccountsUpdated_t :: 516;
    GSStatsReceived_t :: 1800;
    UserStatsUnloaded_t :: 1108;
    HTML_NeedsPaint_t :: 4502;
    LowBatteryPower_t :: 702;
    LeaderboardUGCSet_t :: 1111;
    FriendsIsFollowing_t :: 345;
    HTML_SearchResults_t :: 4509;
    SteamInventoryDefinitionUpdate_t :: 4702;
    UserAchievementIconFetched_t :: 1109;
    RemoteStorageUserVoteDetails_t :: 1325;
    GlobalStatsReceived_t :: 1112;
    HTML_HideToolTip_t :: 4526;
    GetOPFSettingsResult_t :: 4624;
    ComputeNewPlayerCompatibilityResult_t :: 211;
    P2PSessionConnectFail_t :: 1203;
    SteamServersDisconnected_t :: 103;
    RemoteStorageUnsubscribePublishedFileResult_t :: 1315;
    ScreenshotRequested_t :: 2302;
    UserFavoriteItemsListChanged_t :: 3407;
    HTTPRequestCompleted_t :: 2101;
    FilterTextDictionaryChanged_t :: 739;
    DlcInstalled_t :: 1005;
    GetAppDependenciesResult_t :: 3416;
    HTML_URLChanged_t :: 4505;
    LobbyKicked_t :: 512;
    RemoteStorageGetPublishedFileDetailsResult_t :: 1318;
    RemoteStorageLocalFileChange_t :: 1333;
    HTML_CanGoBackAndForward_t :: 4510;
    FloatingGamepadTextInputDismissed_t :: 738;
    FriendsGetFollowerCount_t :: 344;
    RemoteStoragePublishedFileUnsubscribed_t :: 1322;
    LobbyCreated_t :: 513;
    LobbyEnter_t :: 504;
    SteamInventoryResultReady_t :: 4700;
    RemoteStorageUpdatePublishedFileResult_t :: 1316;
    PlaybackStatusHasChanged_t :: 4001;
    SteamInventoryRequestPricesResult_t :: 4705;
    PersonaStateChange_t :: 304;
    SteamShutdown_t :: 704;
    GameRichPresenceJoinRequested_t :: 337;
    RemoteStorageFileWriteAsyncComplete_t :: 1331;
    HTML_UpdateToolTip_t :: 4525;
    EquippedProfileItemsChanged_t :: 350;
    SteamNetworkingMessagesSessionRequest_t :: 1251;
    AppResumingFromSuspend_t :: 736;
    ValidateAuthTicketResponse_t :: 143;
    LobbyInvite_t :: 503;
    RemoveAppDependencyResult_t :: 3415;
    SteamRemotePlaySessionDisconnected_t :: 5702;
    UserAchievementStored_t :: 1103;
    MicroTxnAuthorizationResponse_t :: 152;
    LobbyGameCreated_t :: 509;
    TimedTrialStatus_t :: 1030;
    RemoveUGCDependencyResult_t :: 3413;
    GameOverlayActivated_t :: 331;
    HTML_ChangedTitle_t :: 4508;
    GameConnectedFriendChatMsg_t :: 343;
    FriendRichPresenceUpdate_t :: 336;
    BroadcastUploadStart_t :: 4604;
    LobbyChatUpdate_t :: 506;
    CreateBeaconCallback_t :: 5302;
    HTML_CloseBrowser_t :: 4504;
    UserStatsReceived_t :: 1101;
    BroadcastUploadStop_t :: 4605;
    HTML_VerticalScroll_t :: 4512;
    GSClientAchievementStatus_t :: 206;
    OverlayBrowserProtocolNavigation_t :: 349;
    LobbyDataUpdate_t :: 505;
    SteamAPICallCompleted_t :: 703;
    LeaderboardFindResult_t :: 1104;
    AvatarImageLoaded_t :: 334;
    HTTPRequestDataReceived_t :: 2103;
    P2PSessionRequest_t :: 1202;
    SetUserItemVoteResult_t :: 3408;
    SteamServerConnectFailure_t :: 102;
    SteamParentalSettingsChanged_t :: 5001;
    RemoteStorageEnumerateUserSubscribedFilesResult_t :: 1314;
    GameWebCallback_t :: 164;
    GlobalAchievementPercentagesReady_t :: 1110;
    AppProofOfPurchaseKeyResponse_t :: 1021;
    SteamInputGamepadSlotChange_t :: 2804;
    IPCountry_t :: 701;
    GameServerChangeRequested_t :: 332;
    RemoteStorageGetPublishedItemVoteDetailsResult_t :: 1320;
    FavoritesListChanged_t :: 502;
    GSClientDeny_t :: 202;
    RemoteStorageDownloadUGCResult_t :: 1317;
    GetUserItemVoteResult_t :: 3409;
    GameConnectedClanChatMsg_t :: 338;
    RemoteStorageSetUserPublishedFileActionResult_t :: 1327;
    RemoteStorageFileShareResult_t :: 1307;
    HTML_BrowserRestarted_t :: 4527;
    StoreAuthURLResponse_t :: 165;
    ClientGameServerDeny_t :: 113;
    HTML_JSConfirm_t :: 4515;
    HTML_SetCursor_t :: 4522;
    GetVideoURLResult_t :: 4611;
    GetTicketForWebApiResponse_t :: 168;
    HTML_LinkAtPosition_t :: 4513;
    AddUGCDependencyResult_t :: 3412;
    SteamNetAuthenticationStatus_t :: 1222;
}

CallResultID :: enum s32 {
    ChangeNumOpenSlotsCallback_t :: 5304;
    LeaderboardScoresDownloaded_t :: 1105;
    GSStatsReceived_t :: 1800;
    CreateItemResult_t :: 3403;
    SteamTimelineEventRecordingExists_t :: 6002;
    DeleteItemResult_t :: 3417;
    DurationControl_t :: 167;
    RemoveUGCDependencyResult_t :: 3413;
    FriendsEnumerateFollowingList_t :: 346;
    FileDetailsResult_t :: 1023;
    LeaderboardUGCSet_t :: 1111;
    FriendsIsFollowing_t :: 345;
    NumberOfCurrentPlayers_t :: 1107;
    CreateBeaconCallback_t :: 5302;
    SteamInventoryEligiblePromoItemDefIDs_t :: 4703;
    JoinClanChatRoomCompletionResult_t :: 342;
    EquippedProfileItems_t :: 351;
    RemoteStoragePublishFileProgress_t :: 1329;
    JoinPartyCallback_t :: 5301;
    UserStatsReceived_t :: 1101;
    RemoteStorageUpdateUserPublishedItemVoteResult_t :: 1324;
    LeaderboardScoreUploaded_t :: 1106;
    RemoteStorageSubscribePublishedFileResult_t :: 1313;
    GlobalStatsReceived_t :: 1112;
    SteamUGCRequestUGCDetailsResult_t :: 3402;
    AssociateWithClanResult_t :: 210;
    ComputeNewPlayerCompatibilityResult_t :: 211;
    RemoteStorageDeletePublishedFileResult_t :: 1311;
    RemoteStorageEnumerateWorkshopFilesResult_t :: 1319;
    SteamTimelineGamePhaseRecordingExists_t :: 6001;
    RemoteStorageUnsubscribePublishedFileResult_t :: 1315;
    MarketEligibilityResponse_t :: 166;
    AddAppDependencyResult_t :: 3414;
    UserFavoriteItemsListChanged_t :: 3407;
    CheckFileSignature_t :: 705;
    SteamInventoryStartPurchaseResult_t :: 4704;
    LeaderboardFindResult_t :: 1104;
    RemoteStorageEnumerateUserPublishedFilesResult_t :: 1312;
    GetAppDependenciesResult_t :: 3416;
    SteamUGCQueryCompleted_t :: 3401;
    RemoteStorageGetPublishedFileDetailsResult_t :: 1318;
    SetUserItemVoteResult_t :: 3408;
    LobbyMatchList_t :: 510;
    WorkshopEULAStatus_t :: 3420;
    RemoteStorageEnumerateUserSubscribedFilesResult_t :: 1314;
    FriendsGetFollowerCount_t :: 344;
    RemoteStorageEnumeratePublishedFilesByUserActionResult_t :: 1328;
    LobbyCreated_t :: 513;
    SubmitItemUpdateResult_t :: 3404;
    RemoteStorageFileReadAsyncComplete_t :: 1332;
    GlobalAchievementPercentagesReady_t :: 1110;
    LobbyEnter_t :: 504;
    DownloadClanActivityCountsResult_t :: 341;
    RemoteStorageGetPublishedItemVoteDetailsResult_t :: 1320;
    RemoteStorageUpdatePublishedFileResult_t :: 1316;
    SteamInventoryRequestPricesResult_t :: 4705;
    RemoteStorageDownloadUGCResult_t :: 1317;
    HTML_BrowserReady_t :: 4501;
    GSReputation_t :: 209;
    EncryptedAppTicketResponse_t :: 154;
    GetUserItemVoteResult_t :: 3409;
    RemoteStorageFileWriteAsyncComplete_t :: 1331;
    RemoteStorageSetUserPublishedFileActionResult_t :: 1327;
    RemoteStorageFileShareResult_t :: 1307;
    StoreAuthURLResponse_t :: 165;
    GSStatsStored_t :: 1801;
    StopPlaytimeTrackingResult_t :: 3411;
    RemoveAppDependencyResult_t :: 3415;
    ClanOfficerListResponse_t :: 335;
    AddUGCDependencyResult_t :: 3412;
    StartPlaytimeTrackingResult_t :: 3410;
}

VALVE_BIG_ENDIAN :: false;
UINT64_MAX :: -1;

SteamAPIWarningMessageHook_t :: *void;
CGameID :: u64;

//
// clientpublic
//

CSteamID :: u64;

EGameIDType :: enum {
    k_EGameIDTypeApp        :: 0;
    k_EGameIDTypeGameMod    :: 1;
    k_EGameIDTypeShortcut   :: 2;
    k_EGameIDTypeP2P        :: 3;
}

GameID_t :: u64;

QUERY_PORT_NOT_INITIALIZED ::  0xFFFF;    // We haven't asked the GS for this query port's actual value yet.
QUERY_PORT_ERROR           ::  0xFFFE;    // We were unable to get the query port for this server.

ValvePackingSentinel_t :: struct {
    m_u32 : uint32;
    m_u64 : uint64;
    m_u16 : uint16;
    m_d : double;
}

IsValid :: (steam_id: CSteamID) -> bool {
	return steam_id != 0; // @TODO @Urgent this is not right
}


//
// input
//

STEAM_INPUT_MAX_COUNT           :: 16;
STEAM_INPUT_MAX_ANALOG_ACTIONS  :: 16;
STEAM_INPUT_MAX_DIGITAL_ACTIONS :: 128;
STEAM_INPUT_MAX_ORIGINS         :: 8;
STEAM_INPUT_MAX_ACTIVE_LAYERS   :: 16;

// When sending an option to a specific controller handle, you can send to all devices via this command
STEAM_INPUT_HANDLE_ALL_CONTROLLERS :: UINT64_MAX;
STEAM_INPUT_MIN_ANALOG_ACTION_DATA :: -1.0;
STEAM_INPUT_MAX_ANALOG_ACTION_DATA ::  1.0;


// VALVE_CALLBACK_PACK_LARGE on Windows, VALVE_CALLBACK_PACK_SMALL on Linux and macOS.
#if OS == .WINDOWS {
    STEAM_CALLBACK_ALIGNMENT :: 8;
} else {
    STEAM_CALLBACK_ALIGNMENT :: 4;
}

RemotePlayInput_t :: struct {
    union {
        m_unSessionID: RemotePlaySessionID_t;
        SessionID: RemotePlaySessionID_t;
    }
    union {
        m_eType: ERemotePlayInputType;
        Type: ERemotePlayInputType;
    }
    union {
        m_MouseMotion: RemotePlayInputMouseMotion_t;
        m_eMouseButton: ERemotePlayMouseButton;
        m_MouseWheel: RemotePlayInputMouseWheel_t;
        m_Key: RemotePlayInputKey_t;
        padding: [56] char;
    }
}

// SteamInputActionEvent_t contains a packed union omitted by steam_api.json.
SteamInputActionEvent_t :: struct {
    controllerHandle: InputHandle_t #align 1;
    eEventType: ESteamInputActionEventType #align 1;
    AnalogAction_t :: struct {
        actionHandle: InputAnalogActionHandle_t #align 1;
        analogActionData: InputAnalogActionData_t #align 1;
    }
    DigitalAction_t :: struct {
        actionHandle: InputDigitalActionHandle_t #align 1;
        digitalActionData: InputDigitalActionData_t #align 1;
    }
    union {
        analogAction: AnalogAction_t;
        digitalAction: DigitalAction_t;
    }
}

//
// controller
//

STEAM_CONTROLLER_MAX_COUNT ::  16;
STEAM_CONTROLLER_MAX_ANALOG_ACTIONS ::  16;
STEAM_CONTROLLER_MAX_DIGITAL_ACTIONS ::  128;
STEAM_CONTROLLER_MAX_ORIGINS ::  8;
STEAM_CONTROLLER_MAX_ACTIVE_LAYERS ::  16;

STEAM_CONTROLLER_HANDLE_ALL_CONTROLLERS ::  UINT64_MAX;

STEAM_CONTROLLER_MIN_ANALOG_ACTION_DATA ::  -1.0;
STEAM_CONTROLLER_MAX_ANALOG_ACTION_DATA ::   1.0;


//
// networkingsockets
//


EType :: enum {
    k_EType_String;
    k_EType_Int; // For most small integral values.  Uses google protobuf sint64, so it's small on the wire.  WARNING: In some places this value may be transmitted in JSON, in which case precision may be lost in backend analytics.  Don't use this for an "identifier", use it for a scalar quantity.
    k_EType_Fixed64; // 64 arbitrary bits.  This value is treated as an "identifier".  In places where JSON format is used, it will be serialized as a string.  No aggregation / analytics can be performed on this value.
}

ExtraField :: struct {
    m_eType : s32; /* EType */ ;
    m_szName : [28] char;

    union {
        m_szStringValue : [128] char ;
        m_nIntValue : int64;
        m_nFixed64Value : uint64;
    }
}

SteamDatagramRelayAuthTicket :: struct {
	/// Identity of the gameserver we want to talk to.  This is required.
	m_identityGameserver : SteamNetworkingIdentity;

	/// Identity of the person who was authorized.  This is required.
	m_identityAuthorizedClient : SteamNetworkingIdentity;

	/// SteamID is authorized to send from a particular public IP.  If this
	/// is 0, then the sender is not restricted to a particular IP.
	///
	/// Recommend to leave this set to zero.
	m_unPublicIP : uint32;

	/// Time when the ticket expires.  Recommended: take the current
	/// time and add 6 hours, or maybe a bit longer if your gameplay
	/// sessions are longer.
	///
	/// NOTE: relays may reject tickets with expiry times excessively
	/// far in the future, so contact us if you wish to use an expiry
	/// longer than, say, 24 hours.
	m_rtimeTicketExpiry : RTime32;

	/// Routing information where the gameserver is listening for
	/// relayed traffic.  You should fill this in when generating
	/// a ticket.
	///
	/// When generating tickets on your backend:
	/// - In production: The gameserver knows the proper routing
	///   information, so you need to call
	///   ISteamNetworkingSockets::GetHostedDedicatedServerAddress
	///   and send the info to your backend.
	/// - In development, you will need to provide public IP
	///   of the server using SteamDatagramServiceNetID::SetDevAddress.
	///   Relays need to be able to send UDP
	///   packets to this server.  Since it's very likely that
	///   your server is behind a firewall/NAT, make sure that
	///   the address is the one that the outside world can use.
	///   The traffic from the relays will be "unsolicited", so
	///   stateful firewalls won't work -- you will probably have
	///   to set up an explicit port forward.
	/// On the client:
	/// - this field will always be blank.
	m_routing : SteamDatagramHostedAddress;

	/// App ID this is for.  This is required, and should be the
	/// App ID the client is running.  (Even if your gameserver
	/// uses a different App ID.)
	m_nAppID : uint32;

	/// Restrict this ticket to be used for a particular virtual port?
	/// Set to -1 to allow any virtual port.
	///
	/// This is useful as a security measure, and also so the client will
	/// use the right ticket (which might have extra fields that are useful
	/// for proper analytics), if the client happens to have more than one
	/// appropriate ticket.
	///
	/// Note: if a client has more that one acceptable ticket, they will
	/// always use the one expiring the latest.
	m_nRestrictToVirtualPort : s32;

	//
	// Extra fields.
	//
	// These are collected for backend analytics.  For example, you might
	// send a MatchID so that all of the records for a particular match can
	// be located.  Or send a game mode field so that you can compare
	// the network characteristics of different game modes.
	//
	// (At the time of this writing we don't have a way to expose the data
	// we collect to partners, but we hope to in the future so that you can
	// get visibility into network conditions.)
	//


	m_nExtraFields : s32;
	m_vecExtraFields : [16] ExtraField;
}


// steam_api_internal

CallbackMsg_t :: struct {
	m_hSteamUser : HSteamUser;  // Specific user to whom this callback applies.
	m_iCallback  : s32;         // Callback identifier.  (Corresponds to the k_iCallback enum in the callback structure.)
	m_pubParam   : *uint8 #align STEAM_CALLBACK_ALIGNMENT;      // Points to the callback structure
	m_cubParam   : s32;         // Size of the data pointed to by m_pubParam
};


#scope_module


char :: u8;
int32_t :: s32;
int64_t :: s64;
intptr_t :: u64;
double :: float64;
uint :: u32;
size_t :: u64;
