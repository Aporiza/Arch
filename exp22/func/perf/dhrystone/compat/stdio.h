#ifndef DHRY_COMPAT_STDIO_H
#define DHRY_COMPAT_STDIO_H

#include <stddef.h>

char *strcpy(char *dst, const char *src);
int strcmp(const char *lhs, const char *rhs);
void *memcpy(void *dst, const void *src, size_t n);

int dhry_printf(const char *format, ...);
int dhry_scanf(const char *format, ...);
char *dhry_malloc(size_t size);
long dhry_time(long *t);

#endif
