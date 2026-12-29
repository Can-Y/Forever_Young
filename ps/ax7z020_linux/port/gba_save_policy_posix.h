#ifndef AX7020_GBA_SAVE_POLICY_POSIX_H
#define AX7020_GBA_SAVE_POLICY_POSIX_H

struct gba_save_policy {
    unsigned kind;
    unsigned bytes;
};

/* Resolve the ABI save kind/size from a ROM's save tag or known game code. This mirrors the
 * existing isolated Flash/EEPROM candidate: EEPROM_V uses the full 8 KiB
 * backing, which supports both serial address modes. Unknown or conflicting
 * evidence is refused rather than guessed. */
int gba_save_policy_posix(const char *directory, const char *name,
                          struct gba_save_policy *out);
int gba_save_policy_path(const char *path, struct gba_save_policy *out);

#endif
