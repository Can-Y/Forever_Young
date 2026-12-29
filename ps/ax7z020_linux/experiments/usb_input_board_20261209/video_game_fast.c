#include "video_game.h"
#include <stdint.h>
#include <string.h>

/* Candidate nearest-neighbour scaler: expand each source row once in normal
 * memory, then write it to the framebuffer. Limit matches the 1080p output. */
int video_game_blit(uint8_t *dst, unsigned ds, unsigned dw, unsigned dh,
                    const uint8_t *src, unsigned ss, unsigned sw,
                    unsigned sh, unsigned scale) {
    uint8_t line[1920u * 3u];
    unsigned x, y, rx, ry, ox, oy, width;
    if (!dst || !src || !sw || !sh || !scale || dw > 1920u ||
        ds < dw * 3u || sw > dw / scale || sh > dh / scale ||
        sw > UINT32_MAX / 3u || ss < sw * 3u) return -1;
    width = sw * scale;
    ox = (dw - width) / 2u;
    oy = (dh - sh * scale) / 2u;
    for (y = 0; y < sh; ++y) {
        const uint8_t *s = src + y * ss;
        uint8_t *d = line;
        for (x = 0; x < sw; ++x) {
            for (rx = 0; rx < scale; ++rx) {
                *d++ = s[0]; *d++ = s[1]; *d++ = s[2];
            }
            s += 3;
        }
        for (ry = 0; ry < scale; ++ry)
            memcpy(dst + (oy + y * scale + ry) * ds + ox * 3u,
                   line, width * 3u);
    }
    return 0;
}
