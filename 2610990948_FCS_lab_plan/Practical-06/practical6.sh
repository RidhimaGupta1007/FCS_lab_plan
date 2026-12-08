#!/bin/bash
# Practical 6: Memory management
free -h
vmstat 1 3

cat > sbrk_demo.c <<'EOF'
#include <stdio.h>
#include <unistd.h>
#include <stdint.h>

int main() {
    // Retrieve current program break
    void *current_brk = sbrk(0);
    printf("[START] Current Program Break: %p\n", current_brk);
    // Expand heap by 128 KB (131072 bytes)
    intptr_t increment = 131072;
    void *previous_brk = sbrk(increment);
    void *new_brk = sbrk(0);
    printf("[AFTER sbrk(+128KB)]\n");
    printf("  Previous Break : %p\n", previous_brk);
    printf("  New Break      : %p\n", new_brk);
    printf("  Address Offset : %ld bytes\n", (char *)new_brk - (char *)previous_brk);
    // Contract heap back to original break position
    sbrk(-increment);
    printf("[RESTORED] Program Break: %p\n", sbrk(0));
    return 0;
}
EOF
gcc -Wall sbrk_demo.c -o sbrk_demo
./sbrk_demo

cat > malloc_threshold.c <<'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <malloc.h>

int main() {
    // Set the mmap threshold to 128 KB for deterministic behavior
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
    printf("PID: %d\n\n", getpid());

    // 1. Small allocation (< 128 KB)
    size_t small_size = 10 * 1024;
    printf("1. Requesting Small Allocation (%zu bytes)...\n", small_size);
    void *small_ptr = malloc(small_size);
    if (small_ptr == NULL) {
        perror("Small allocation failed");
        return 1;
    }
    printf("   Address: %p (Allocated via Heap/brk)\n\n", small_ptr);

    // 2. Large allocation (>= 128 KB)
    size_t large_size = 500 * 1024;
    printf("2. Requesting Large Allocation (%zu bytes)...\n", large_size);
    void *large_ptr = malloc(large_size);
    if (large_ptr == NULL) {
        perror("Large allocation failed");
        free(small_ptr);
        return 1;
    }
    printf("   Address: %p (Allocated via mmap)\n\n", large_ptr);

    // 3. Freeing memory
    printf("3. Freeing Small Allocation...\n");
    free(small_ptr);   // Returned to malloc pool
    printf("4. Freeing Large Allocation...\n");
    free(large_ptr);   // Returned to OS via munmap()
    return 0;
}
EOF
gcc -Wall malloc_threshold.c -o malloc_threshold
./malloc_threshold

cat > demand_paging.c <<'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>

int main() {
    printf("Process PID: %d\n", getpid());
    printf("Press ENTER to allocate virtual memory...");
    getchar();
    size_t size = 100 * 1024 * 1024;   // 100 MB
    char *buffer = (char *)malloc(size);
    if (buffer == NULL) {
        perror("Memory allocation failed");
        return 1;
    }
    printf("[MALLOC COMPLETE] Allocated 100MB Virtual Memory.\n");
    printf("Press ENTER to touch physical memory (trigger page faults)...");
    getchar();
    // Write data to trigger physical page allocation (Demand Paging)
    memset(buffer, 'A', size);
    printf("[TOUCH COMPLETE] Written to 100MB Physical Memory.\n");
    printf("Press ENTER to exit...");
    getchar();
    free(buffer);
    return 0;
}
EOF
gcc -Wall demand_paging.c -o demand_paging
./demand_paging
