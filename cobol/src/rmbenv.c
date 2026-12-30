/* COBOL cannot read the list of environment variables: this function gives entry number `index`. */
#include <stddef.h>
#include <string.h>

extern char **environ;

/* Copies the entry "NAME=value" into buf (no end byte). Gives its length, or -1 when there is no such entry. */
int rmcb_env_entry(size_t index, char *buf, size_t cap)
{
    size_t i = 0;
    if (environ == NULL) {
        return -1;
    }
    while (i < index && environ[i] != NULL) {
        i++;
    }
    if (environ[i] == NULL || i != index) {
        return -1;
    }
    size_t n = strlen(environ[i]);
    if (n > cap) {
        n = cap;
    }
    memcpy(buf, environ[i], n);
    return (int)n;
}
