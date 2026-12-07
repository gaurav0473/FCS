#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <malloc.h>   // mallopt(), M_MMAP_THRESHOLD

int main() {
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);   // deterministic 128 KB threshold
    printf("PID: %d\n\n", getpid());

    size_t small_size = 10 * 1024;           // 10 KB  -> heap (brk)
    printf("1. Requesting Small Allocation (%zu bytes)...\n", small_size);
    void *small_ptr = malloc(small_size);
    if (small_ptr == NULL) { perror("Small allocation failed"); return 1; }
    printf("   Address: %p (Allocated via Heap/brk)\n\n", small_ptr);

    size_t large_size = 500 * 1024;          // 500 KB -> mmap
    printf("2. Requesting Large Allocation (%zu bytes)...\n", large_size);
    void *large_ptr = malloc(large_size);
    if (large_ptr == NULL) { perror("Large allocation failed"); free(small_ptr); return 1; }
    printf("   Address: %p (Allocated via mmap)\n\n", large_ptr);

    printf("3. Freeing Small Allocation...\n");
    free(small_ptr);                         // returned to malloc pool

    printf("4. Freeing Large Allocation...\n");
    free(large_ptr);                         // returned to OS via munmap()

    return 0;
}