#ifndef AX7020_SEGA_MEDIA_H
#define AX7020_SEGA_MEDIA_H
#define SEGA_SYSTEM_TITLE "SMS/GG/SG-1000"

/* SET_ROM command bits 25:24. Keep the shared menu freestanding. */
enum { SEGA_INVALID=-1, SEGA_SMS=0, SEGA_GG=1, SEGA_SG1000=2 };

static inline int sega_media_mode(const char *name)
{
    const char *ext = 0;
    if (!name) return SEGA_INVALID;
    for (const char *p = name; *p; p++) {
        if (*p == '/' || *p == '\\') {
            name = p + 1;
            ext = 0;
        } else if (*p == '.' && p != name) {
            ext = p + 1;
        }
    }
    if (!ext) return SEGA_INVALID;
    char s[3] = {0};
    unsigned n = 0;
    while (*ext) {
        if (n == 3) return SEGA_INVALID;
        char c = *ext++;
        s[n++] = (c >= 'A' && c <= 'Z') ? c + ('a'-'A') : c;
    }
    if (n == 2 && s[1] == 'g') {
        if (s[0] == 'g') return SEGA_GG;
        if (s[0] == 's') return SEGA_SG1000;
    }
    if ((s[0] == 's' && s[1] == 'm' && s[2] == 's') ||
        (s[0] == 'b' && s[1] == 'i' && s[2] == 'n')) return SEGA_SMS;
    return SEGA_INVALID;
}
#endif
