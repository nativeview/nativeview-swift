/* Compiles the generated AppSceneHybridAbi C ABI header once inside SwiftPM. */
#include "nv/generated/nv_abi.generated.h"
#include "nv/app_scene/AppSceneHybridAbi.generated.h"

uint32_t nv_app_scene_service_id(void) { return NV_MOD_APP_SCENE_SERVICE_ID; }
