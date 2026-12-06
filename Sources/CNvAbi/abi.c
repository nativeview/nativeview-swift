/* Compiles the generated C ABI once inside SwiftPM (a C target needs one translation unit). */
#include "nv/generated/nv_abi.generated.h"
#include "nv/generated/nv_tables.generated.h"

uint32_t nv_abi_version(void) { return NV_ABI_VERSION; }
