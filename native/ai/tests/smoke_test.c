#include <stdio.h>
#include <string.h>

#include "jj_ai/jj_ai.h"

int main(void) {
  const char *v = jj_ai_version();
  if (v == NULL || strlen(v) == 0) {
    fprintf(stderr, "jj_ai_version() returned nothing\n");
    return 1;
  }
  printf("jj_ai %s\n", v);
  return 0;
}
