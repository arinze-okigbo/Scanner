/*
 * msg.h -- List of messages for P- compiler
 *
 * Arinze Okigbo
 *
 * Date: February 21, 2026
 * Modification History:
 *
 */

/* Some error definitions for the scanner */
#define mnKeywordFound                     0
#define mnUnknownChar                      1
#define mnIllegalString                    2
#define mnIdentFound                       3
#define mnIntFound                         4
#define mnFloatFound                       5
#define mnStringFound                      6
#define mnOpFound                          7

/* Actual messages */
static char *message[] = {
    "%s: %d: keyword '%s' found\n",
    "%s: %d: unknown character %#x\n",
    "%s: %d: illegal string\n",
    "%s: %d: identifier '%s' found\n",
    "%s: %d: integer '%s' found\n",
    "%s: %d: float '%s' found\n",
    "%s: %d: string %s found\n",
    "%s: %d: operator '%s' found\n",
};