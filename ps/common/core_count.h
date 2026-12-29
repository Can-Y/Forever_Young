#ifndef AX7020_CORE_COUNT_H
#define AX7020_CORE_COUNT_H
#ifdef AX7020_GBC_IMAGE
#define AX7020_CORE_COUNT 7u
#ifndef AX7020_CORE_COLUMNS
#define AX7020_CORE_COLUMNS 4u
#endif
#else
#define AX7020_CORE_COUNT 6u
#define AX7020_CORE_COLUMNS 3u
#endif
#ifndef MENU_HOME_COUNT
#define MENU_HOME_COUNT AX7020_CORE_COUNT
#endif
/* Sega modes are cartridge formats, not additional hardware slots. */
#if defined(AX7020_SMS_GG_SG) && defined(AX7020_CORE_PACKAGES) && !defined(AX7020_SEGA_SLOTS)
#define AX7020_SEGA_SHARED 1
#endif
#endif
