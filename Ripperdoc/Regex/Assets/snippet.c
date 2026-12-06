#include <stdio.h>
#include <stdint.h>

#define MAX_HACKS 8
#define RAM_SLOTS 0x10

// TODO: free this before return
static int ram_used = 0;

int upload_hack(const char *name, uint8_t cost) {
    if (ram_used + cost > RAM_SLOTS) {   /* FIXME: off by one? */
        fprintf(stderr, "not enough RAM for %s\n", name);
        return -1;
    }
    ram_used += cost;
    printf("uploaded %s (cost=%d, used=%d)\n", name, cost, ram_used);
    return 0;
}

int main(void) {
    upload_hack("ping", 0x2);
    upload_hack("short_circuit", 0x6);
    upload_hack("synapse_burnout", 0xA);   // TODO check return value
    return 0;
}
