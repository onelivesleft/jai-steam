steam_timeline : *ISteamTimeline;


SetTimelineTooltip :: inline (pchDescription: *char, flTimeDelta: float) {
    SteamAPI_ISteamTimeline_SetTimelineTooltip(steam_timeline, pchDescription, flTimeDelta);
}


ClearTimelineTooltip :: inline (flTimeDelta: float) {
    SteamAPI_ISteamTimeline_ClearTimelineTooltip(steam_timeline, flTimeDelta);
}


SetTimelineGameMode :: inline (eMode: ETimelineGameMode) {
    SteamAPI_ISteamTimeline_SetTimelineGameMode(steam_timeline, eMode);
}


AddInstantaneousTimelineEvent :: inline (pchTitle: *char, pchDescription: *char, pchIcon: *char, unIconPriority: uint32, flStartOffsetSeconds: float, ePossibleClip: ETimelineEventClipPriority) -> TimelineEventHandle_t {
    return SteamAPI_ISteamTimeline_AddInstantaneousTimelineEvent(steam_timeline, pchTitle, pchDescription, pchIcon, unIconPriority, flStartOffsetSeconds, ePossibleClip);
}


AddRangeTimelineEvent :: inline (pchTitle: *char, pchDescription: *char, pchIcon: *char, unIconPriority: uint32, flStartOffsetSeconds: float, flDuration: float, ePossibleClip: ETimelineEventClipPriority) -> TimelineEventHandle_t {
    return SteamAPI_ISteamTimeline_AddRangeTimelineEvent(steam_timeline, pchTitle, pchDescription, pchIcon, unIconPriority, flStartOffsetSeconds, flDuration, ePossibleClip);
}


StartRangeTimelineEvent :: inline (pchTitle: *char, pchDescription: *char, pchIcon: *char, unPriority: uint32, flStartOffsetSeconds: float, ePossibleClip: ETimelineEventClipPriority) -> TimelineEventHandle_t {
    return SteamAPI_ISteamTimeline_StartRangeTimelineEvent(steam_timeline, pchTitle, pchDescription, pchIcon, unPriority, flStartOffsetSeconds, ePossibleClip);
}


UpdateRangeTimelineEvent :: inline (ulEvent: TimelineEventHandle_t, pchTitle: *char, pchDescription: *char, pchIcon: *char, unPriority: uint32, ePossibleClip: ETimelineEventClipPriority) {
    SteamAPI_ISteamTimeline_UpdateRangeTimelineEvent(steam_timeline, ulEvent, pchTitle, pchDescription, pchIcon, unPriority, ePossibleClip);
}


EndRangeTimelineEvent :: inline (ulEvent: TimelineEventHandle_t, flEndOffsetSeconds: float) {
    SteamAPI_ISteamTimeline_EndRangeTimelineEvent(steam_timeline, ulEvent, flEndOffsetSeconds);
}


RemoveTimelineEvent :: inline (ulEvent: TimelineEventHandle_t) {
    SteamAPI_ISteamTimeline_RemoveTimelineEvent(steam_timeline, ulEvent);
}


DoesEventRecordingExist :: inline (ulEvent: TimelineEventHandle_t) -> SteamAPICall_t {
    return SteamAPI_ISteamTimeline_DoesEventRecordingExist(steam_timeline, ulEvent);
}

DoesEventRecordingExist :: inline (ulEvent: TimelineEventHandle_t, callback: (SteamTimelineEventRecordingExists_t, bool) -> ()) -> SteamAPICall_t {
    call_result_id := DoesEventRecordingExist(ulEvent);
    if call_result_id {
        RegisterCallResult(
            call_result_id,
            callback
        );
    }
    return call_result_id;
}

DoesEventRecordingExist :: (ulEvent: TimelineEventHandle_t, code: Code) -> SteamAPICall_t #expand {
    call_result_id := DoesEventRecordingExist(ulEvent);
    if call_result_id {
        RegisterCallResult(
            call_result_id,
            (result: SteamTimelineEventRecordingExists_t, io_failure: bool) -> () {
                result_scope :: #scope_make(#scope_parent(code));
                #scope_bind(result_scope)(result, io_failure);
                body_scope :: #scope_make(result_scope);
                #insert,scope(body_scope) code;
            }
        );
    }
    return call_result_id;
}


StartGamePhase :: inline () {
    SteamAPI_ISteamTimeline_StartGamePhase(steam_timeline);
}


EndGamePhase :: inline () {
    SteamAPI_ISteamTimeline_EndGamePhase(steam_timeline);
}


SetGamePhaseID :: inline (pchPhaseID: *char) {
    SteamAPI_ISteamTimeline_SetGamePhaseID(steam_timeline, pchPhaseID);
}


DoesGamePhaseRecordingExist :: inline (pchPhaseID: *char) -> SteamAPICall_t {
    return SteamAPI_ISteamTimeline_DoesGamePhaseRecordingExist(steam_timeline, pchPhaseID);
}

DoesGamePhaseRecordingExist :: inline (pchPhaseID: *char, callback: (SteamTimelineGamePhaseRecordingExists_t, bool) -> ()) -> SteamAPICall_t {
    call_result_id := DoesGamePhaseRecordingExist(pchPhaseID);
    if call_result_id {
        RegisterCallResult(
            call_result_id,
            callback
        );
    }
    return call_result_id;
}

DoesGamePhaseRecordingExist :: (pchPhaseID: *char, code: Code) -> SteamAPICall_t #expand {
    call_result_id := DoesGamePhaseRecordingExist(pchPhaseID);
    if call_result_id {
        RegisterCallResult(
            call_result_id,
            (result: SteamTimelineGamePhaseRecordingExists_t, io_failure: bool) -> () {
                result_scope :: #scope_make(#scope_parent(code));
                #scope_bind(result_scope)(result, io_failure);
                body_scope :: #scope_make(result_scope);
                #insert,scope(body_scope) code;
            }
        );
    }
    return call_result_id;
}


AddGamePhaseTag :: inline (pchTagName: *char, pchTagIcon: *char, pchTagGroup: *char, unPriority: uint32) {
    SteamAPI_ISteamTimeline_AddGamePhaseTag(steam_timeline, pchTagName, pchTagIcon, pchTagGroup, unPriority);
}


SetGamePhaseAttribute :: inline (pchAttributeGroup: *char, pchAttributeValue: *char, unPriority: uint32) {
    SteamAPI_ISteamTimeline_SetGamePhaseAttribute(steam_timeline, pchAttributeGroup, pchAttributeValue, unPriority);
}


OpenOverlayToGamePhase :: inline (pchPhaseID: *char) {
    SteamAPI_ISteamTimeline_OpenOverlayToGamePhase(steam_timeline, pchPhaseID);
}


OpenOverlayToTimelineEvent :: inline (ulEvent: TimelineEventHandle_t) {
    SteamAPI_ISteamTimeline_OpenOverlayToTimelineEvent(steam_timeline, ulEvent);
}
