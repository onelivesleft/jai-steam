steam_remote_play : *ISteamRemotePlay;


GetSessionCount :: inline () -> uint32 {
    return SteamAPI_ISteamRemotePlay_GetSessionCount(steam_remote_play);
}


GetSessionID :: inline (iSessionIndex: s32) -> RemotePlaySessionID_t {
    return SteamAPI_ISteamRemotePlay_GetSessionID(steam_remote_play, iSessionIndex);
}


BSessionRemotePlayTogether :: inline (unSessionID: RemotePlaySessionID_t) -> bool {
    return SteamAPI_ISteamRemotePlay_BSessionRemotePlayTogether(steam_remote_play, unSessionID);
}


GetSessionSteamID :: inline (unSessionID: RemotePlaySessionID_t) -> uint64_steamid {
    return SteamAPI_ISteamRemotePlay_GetSessionSteamID(steam_remote_play, unSessionID);
}


GetSessionGuestID :: inline (unSessionID: RemotePlaySessionID_t) -> uint32 {
    return SteamAPI_ISteamRemotePlay_GetSessionGuestID(steam_remote_play, unSessionID);
}


GetSmallSessionAvatar :: inline (unSessionID: RemotePlaySessionID_t) -> s32 {
    return SteamAPI_ISteamRemotePlay_GetSmallSessionAvatar(steam_remote_play, unSessionID);
}


GetMediumSessionAvatar :: inline (unSessionID: RemotePlaySessionID_t) -> s32 {
    return SteamAPI_ISteamRemotePlay_GetMediumSessionAvatar(steam_remote_play, unSessionID);
}


GetLargeSessionAvatar :: inline (unSessionID: RemotePlaySessionID_t) -> s32 {
    return SteamAPI_ISteamRemotePlay_GetLargeSessionAvatar(steam_remote_play, unSessionID);
}


GetSessionClientName :: inline (unSessionID: RemotePlaySessionID_t) -> string {
    return to_string(SteamAPI_ISteamRemotePlay_GetSessionClientName(steam_remote_play, unSessionID));
}


GetSessionClientFormFactor :: inline (unSessionID: RemotePlaySessionID_t) -> ESteamDeviceFormFactor {
    return SteamAPI_ISteamRemotePlay_GetSessionClientFormFactor(steam_remote_play, unSessionID);
}


BGetSessionClientResolution :: inline (unSessionID: RemotePlaySessionID_t, pnResolutionX: *s32, pnResolutionY: *s32) -> bool {
    return SteamAPI_ISteamRemotePlay_BGetSessionClientResolution(steam_remote_play, unSessionID, pnResolutionX, pnResolutionY);
}


ShowRemotePlayTogetherUI :: inline () -> bool {
    return SteamAPI_ISteamRemotePlay_ShowRemotePlayTogetherUI(steam_remote_play);
}


BSendRemotePlayTogetherInvite :: inline (steamIDFriend: uint64_steamid) -> bool {
    return SteamAPI_ISteamRemotePlay_BSendRemotePlayTogetherInvite(steam_remote_play, steamIDFriend);
}


BEnableRemotePlayTogetherDirectInput :: inline () -> bool {
    return SteamAPI_ISteamRemotePlay_BEnableRemotePlayTogetherDirectInput(steam_remote_play);
}


DisableRemotePlayTogetherDirectInput :: inline () {
    SteamAPI_ISteamRemotePlay_DisableRemotePlayTogetherDirectInput(steam_remote_play);
}


GetInput :: inline (pInput: *RemotePlayInput_t, unMaxEvents: uint32) -> uint32 {
    return SteamAPI_ISteamRemotePlay_GetInput(steam_remote_play, pInput, unMaxEvents);
}


SetMouseVisibility :: inline (unSessionID: RemotePlaySessionID_t, bVisible: bool) {
    SteamAPI_ISteamRemotePlay_SetMouseVisibility(steam_remote_play, unSessionID, bVisible);
}


SetMousePosition :: inline (unSessionID: RemotePlaySessionID_t, flNormalizedX: float, flNormalizedY: float) {
    SteamAPI_ISteamRemotePlay_SetMousePosition(steam_remote_play, unSessionID, flNormalizedX, flNormalizedY);
}


CreateMouseCursor :: inline (nWidth: s32, nHeight: s32, nHotX: s32, nHotY: s32, pBGRA: *void, nPitch: s32) -> RemotePlayCursorID_t {
    return SteamAPI_ISteamRemotePlay_CreateMouseCursor(steam_remote_play, nWidth, nHeight, nHotX, nHotY, pBGRA, nPitch);
}


SetMouseCursor :: inline (unSessionID: RemotePlaySessionID_t, unCursorID: RemotePlayCursorID_t) {
    SteamAPI_ISteamRemotePlay_SetMouseCursor(steam_remote_play, unSessionID, unCursorID);
}
