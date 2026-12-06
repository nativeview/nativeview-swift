/* Compiles the generated SecureStoreHybridAbi C ABI header once inside SwiftPM. */
#include "nv/generated/nv_abi.generated.h"
#include "nv/secure_store/SecureStoreHybridAbi.generated.h"

uint32_t nv_mod_secure_store_swift_abi_service_id(void) { return NV_MOD_SECURE_STORE_SERVICE_ID; }
