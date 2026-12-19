// Zero heap allocations on free/realloc inside libkozygisk.so so freed paths
// and internal strings do not linger in the app heap after unloading.

#include <malloc.h>
#include <stdlib.h>
#include <string.h>

extern "C" {

void __real_free(void *ptr);

void __wrap_free(void *ptr) {
    if (!ptr) return;

    const size_t usable = malloc_usable_size(ptr);
    if (usable > 0) {
        memset(ptr, 0, usable);
        __asm__ volatile("" : : "r"(ptr) : "memory");
    }

    __real_free(ptr);
}

void *__wrap_realloc(void *ptr, size_t new_size) {
    if (!ptr) return malloc(new_size);

    if (new_size == 0) {
        __wrap_free(ptr);
        return nullptr;
    }

    const size_t usable = malloc_usable_size(ptr);
    if (new_size <= usable) return ptr;

    void *new_ptr = malloc(new_size);
    if (!new_ptr) return nullptr;

    memcpy(new_ptr, ptr, usable);
    memset(ptr, 0, usable);
    __asm__ volatile("" : : "r"(ptr) : "memory");
    __real_free(ptr);

    return new_ptr;
}

}  // extern "C"
