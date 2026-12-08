steam_input : *ISteamInput;


InitInput :: inline (bExplicitlyCallRunFrame: bool) -> bool {
    return SteamAPI_ISteamInput_Init(steam_input, bExplicitlyCallRunFrame);
}


ShutdownInput :: inline () -> bool {
    return SteamAPI_ISteamInput_Shutdown(steam_input);
}


SetInputActionManifestFilePath :: inline (pchInputActionManifestAbsolutePath: *char) -> bool {
    return SteamAPI_ISteamInput_SetInputActionManifestFilePath(steam_input, pchInputActionManifestAbsolutePath);
}


RunFrame :: inline (bReservedValue: bool) {
    SteamAPI_ISteamInput_RunFrame(steam_input, bReservedValue);
}


BWaitForData :: inline (bWaitForever: bool, unTimeout: uint32) -> bool {
    return SteamAPI_ISteamInput_BWaitForData(steam_input, bWaitForever, unTimeout);
}


BNewDataAvailable :: inline () -> bool {
    return SteamAPI_ISteamInput_BNewDataAvailable(steam_input);
}


GetConnectedControllers :: inline (handlesOut: *InputHandle_t) -> s32 {
    return SteamAPI_ISteamInput_GetConnectedControllers(steam_input, handlesOut);
}


EnableDeviceCallbacks :: inline () {
    SteamAPI_ISteamInput_EnableDeviceCallbacks(steam_input);
}


EnableActionEventCallbacks :: inline (pCallback: SteamInputActionEventCallbackPointer) {
    SteamAPI_ISteamInput_EnableActionEventCallbacks(steam_input, pCallback);
}


GetActionSetHandle :: inline (pszActionSetName: *char) -> InputActionSetHandle_t {
    return SteamAPI_ISteamInput_GetActionSetHandle(steam_input, pszActionSetName);
}


ActivateActionSet :: inline (inputHandle: InputHandle_t, actionSetHandle: InputActionSetHandle_t) {
    SteamAPI_ISteamInput_ActivateActionSet(steam_input, inputHandle, actionSetHandle);
}


GetCurrentActionSet :: inline (inputHandle: InputHandle_t) -> InputActionSetHandle_t {
    return SteamAPI_ISteamInput_GetCurrentActionSet(steam_input, inputHandle);
}


ActivateActionSetLayer :: inline (inputHandle: InputHandle_t, actionSetLayerHandle: InputActionSetHandle_t) {
    SteamAPI_ISteamInput_ActivateActionSetLayer(steam_input, inputHandle, actionSetLayerHandle);
}


DeactivateActionSetLayer :: inline (inputHandle: InputHandle_t, actionSetLayerHandle: InputActionSetHandle_t) {
    SteamAPI_ISteamInput_DeactivateActionSetLayer(steam_input, inputHandle, actionSetLayerHandle);
}


DeactivateAllActionSetLayers :: inline (inputHandle: InputHandle_t) {
    SteamAPI_ISteamInput_DeactivateAllActionSetLayers(steam_input, inputHandle);
}


GetActiveActionSetLayers :: inline (inputHandle: InputHandle_t, handlesOut: *InputActionSetHandle_t) -> s32 {
    return SteamAPI_ISteamInput_GetActiveActionSetLayers(steam_input, inputHandle, handlesOut);
}


GetDigitalActionHandle :: inline (pszActionName: *char) -> InputDigitalActionHandle_t {
    return SteamAPI_ISteamInput_GetDigitalActionHandle(steam_input, pszActionName);
}


GetDigitalActionData :: inline (inputHandle: InputHandle_t, digitalActionHandle: InputDigitalActionHandle_t) -> InputDigitalActionData_t {
    return SteamAPI_ISteamInput_GetDigitalActionData(steam_input, inputHandle, digitalActionHandle);
}


GetDigitalActionOrigins :: inline (inputHandle: InputHandle_t, actionSetHandle: InputActionSetHandle_t, digitalActionHandle: InputDigitalActionHandle_t, originsOut: *EInputActionOrigin) -> s32 {
    return SteamAPI_ISteamInput_GetDigitalActionOrigins(steam_input, inputHandle, actionSetHandle, digitalActionHandle, originsOut);
}


GetStringForDigitalActionName :: inline (eActionHandle: InputDigitalActionHandle_t) -> string {
    return to_string(SteamAPI_ISteamInput_GetStringForDigitalActionName(steam_input, eActionHandle));
}


GetAnalogActionHandle :: inline (pszActionName: *char) -> InputAnalogActionHandle_t {
    return SteamAPI_ISteamInput_GetAnalogActionHandle(steam_input, pszActionName);
}


GetAnalogActionData :: inline (inputHandle: InputHandle_t, analogActionHandle: InputAnalogActionHandle_t) -> InputAnalogActionData_t {
    return SteamAPI_ISteamInput_GetAnalogActionData(steam_input, inputHandle, analogActionHandle);
}


GetAnalogActionOrigins :: inline (inputHandle: InputHandle_t, actionSetHandle: InputActionSetHandle_t, analogActionHandle: InputAnalogActionHandle_t, originsOut: *EInputActionOrigin) -> s32 {
    return SteamAPI_ISteamInput_GetAnalogActionOrigins(steam_input, inputHandle, actionSetHandle, analogActionHandle, originsOut);
}


GetGlyphPNGForActionOrigin :: inline (eOrigin: EInputActionOrigin, eSize: ESteamInputGlyphSize, unFlags: uint32) -> string {
    return to_string(SteamAPI_ISteamInput_GetGlyphPNGForActionOrigin(steam_input, eOrigin, eSize, unFlags));
}


GetGlyphSVGForActionOrigin :: inline (eOrigin: EInputActionOrigin, unFlags: uint32) -> string {
    return to_string(SteamAPI_ISteamInput_GetGlyphSVGForActionOrigin(steam_input, eOrigin, unFlags));
}


GetGlyphForActionOrigin_Legacy :: inline (eOrigin: EInputActionOrigin) -> string {
    return to_string(SteamAPI_ISteamInput_GetGlyphForActionOrigin_Legacy(steam_input, eOrigin));
}


GetStringForActionOrigin :: inline (eOrigin: EInputActionOrigin) -> string {
    return to_string(SteamAPI_ISteamInput_GetStringForActionOrigin(steam_input, eOrigin));
}


GetStringForAnalogActionName :: inline (eActionHandle: InputAnalogActionHandle_t) -> string {
    return to_string(SteamAPI_ISteamInput_GetStringForAnalogActionName(steam_input, eActionHandle));
}


StopAnalogActionMomentum :: inline (inputHandle: InputHandle_t, eAction: InputAnalogActionHandle_t) {
    SteamAPI_ISteamInput_StopAnalogActionMomentum(steam_input, inputHandle, eAction);
}


GetMotionData :: inline (inputHandle: InputHandle_t) -> InputMotionData_t {
    return SteamAPI_ISteamInput_GetMotionData(steam_input, inputHandle);
}


TriggerVibration :: inline (inputHandle: InputHandle_t, usLeftSpeed: u16, usRightSpeed: u16) {
    SteamAPI_ISteamInput_TriggerVibration(steam_input, inputHandle, usLeftSpeed, usRightSpeed);
}


TriggerVibrationExtended :: inline (inputHandle: InputHandle_t, usLeftSpeed: u16, usRightSpeed: u16, usLeftTriggerSpeed: u16, usRightTriggerSpeed: u16) {
    SteamAPI_ISteamInput_TriggerVibrationExtended(steam_input, inputHandle, usLeftSpeed, usRightSpeed, usLeftTriggerSpeed, usRightTriggerSpeed);
}


TriggerSimpleHapticEvent :: inline (inputHandle: InputHandle_t, eHapticLocation: EControllerHapticLocation, nIntensity: uint8, nGainDB: char, nOtherIntensity: uint8, nOtherGainDB: char) {
    SteamAPI_ISteamInput_TriggerSimpleHapticEvent(steam_input, inputHandle, eHapticLocation, nIntensity, nGainDB, nOtherIntensity, nOtherGainDB);
}


SetLEDColor :: inline (inputHandle: InputHandle_t, nColorR: uint8, nColorG: uint8, nColorB: uint8, nFlags: u32) {
    SteamAPI_ISteamInput_SetLEDColor(steam_input, inputHandle, nColorR, nColorG, nColorB, nFlags);
}


Legacy_TriggerHapticPulse :: inline (inputHandle: InputHandle_t, eTargetPad: ESteamControllerPad, usDurationMicroSec: u16) {
    SteamAPI_ISteamInput_Legacy_TriggerHapticPulse(steam_input, inputHandle, eTargetPad, usDurationMicroSec);
}


Legacy_TriggerRepeatedHapticPulse :: inline (inputHandle: InputHandle_t, eTargetPad: ESteamControllerPad, usDurationMicroSec: u16, usOffMicroSec: u16, unRepeat: u16, nFlags: u32) {
    SteamAPI_ISteamInput_Legacy_TriggerRepeatedHapticPulse(steam_input, inputHandle, eTargetPad, usDurationMicroSec, usOffMicroSec, unRepeat, nFlags);
}


ShowBindingPanel :: inline (inputHandle: InputHandle_t) -> bool {
    return SteamAPI_ISteamInput_ShowBindingPanel(steam_input, inputHandle);
}


GetInputTypeForHandle :: inline (inputHandle: InputHandle_t) -> ESteamInputType {
    return SteamAPI_ISteamInput_GetInputTypeForHandle(steam_input, inputHandle);
}


GetControllerForGamepadIndex :: inline (nIndex: s32) -> InputHandle_t {
    return SteamAPI_ISteamInput_GetControllerForGamepadIndex(steam_input, nIndex);
}


GetGamepadIndexForController :: inline (ulinputHandle: InputHandle_t) -> s32 {
    return SteamAPI_ISteamInput_GetGamepadIndexForController(steam_input, ulinputHandle);
}


GetStringForXboxOrigin :: inline (eOrigin: EXboxOrigin) -> string {
    return to_string(SteamAPI_ISteamInput_GetStringForXboxOrigin(steam_input, eOrigin));
}


GetGlyphForXboxOrigin :: inline (eOrigin: EXboxOrigin) -> string {
    return to_string(SteamAPI_ISteamInput_GetGlyphForXboxOrigin(steam_input, eOrigin));
}


GetActionOriginFromXboxOrigin :: inline (inputHandle: InputHandle_t, eOrigin: EXboxOrigin) -> EInputActionOrigin {
    return SteamAPI_ISteamInput_GetActionOriginFromXboxOrigin(steam_input, inputHandle, eOrigin);
}


TranslateActionOrigin :: inline (eDestinationInputType: ESteamInputType, eSourceOrigin: EInputActionOrigin) -> EInputActionOrigin {
    return SteamAPI_ISteamInput_TranslateActionOrigin(steam_input, eDestinationInputType, eSourceOrigin);
}


GetDeviceBindingRevision :: inline (inputHandle: InputHandle_t, pMajor: *s32, pMinor: *s32) -> bool {
    return SteamAPI_ISteamInput_GetDeviceBindingRevision(steam_input, inputHandle, pMajor, pMinor);
}


GetRemotePlaySessionID :: inline (inputHandle: InputHandle_t) -> uint32 {
    return SteamAPI_ISteamInput_GetRemotePlaySessionID(steam_input, inputHandle);
}


GetSessionInputConfigurationSettings :: inline () -> uint16 {
    return SteamAPI_ISteamInput_GetSessionInputConfigurationSettings(steam_input);
}


SetDualSenseTriggerEffect :: inline (inputHandle: InputHandle_t, pParam: *ScePadTriggerEffectParam) {
    SteamAPI_ISteamInput_SetDualSenseTriggerEffect(steam_input, inputHandle, pParam);
}
