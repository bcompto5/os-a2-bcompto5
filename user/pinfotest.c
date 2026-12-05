#include "kernel/types.h"
#include "kernel/stat.h"
#include "user/user.h"
#include "kernel/pinfo.h"

int
main(void)
{
  struct pinfo info[10];
  int count;

  volatile int i;

  for (i = 0; i < 100000000; i++) {
  }

  count = getpinfo(info, 10);

  if (count < 0) {
    printf("getpinfo failed\n");
    exit(1);
  }

  printf("PID\tLEVEL\tRUNTIME\tSCHEDULES\tNAME\n");

  for (int i = 0; i < count; i++) {
    printf("%d\t%d\t%d\t%d\t%s\n",
           info[i].pid,
           info[i].level,
           info[i].runticks,
           info[i].nsched,
           info[i].name);
  }

  exit(0);
}
