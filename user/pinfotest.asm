
user/_pinfotest:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "user/user.h"
#include "kernel/pinfo.h"

int
main(void)
{
   0:	7145                	addi	sp,sp,-464
   2:	e786                	sd	ra,456(sp)
   4:	e3a2                	sd	s0,448(sp)
   6:	fb4a                	sd	s2,432(sp)
   8:	0b80                	addi	s0,sp,464
  struct pinfo info[10];
  int count;

  volatile int i;

  for (i = 0; i < 100000000; i++) {
   a:	e2042e23          	sw	zero,-452(s0)
   e:	e3c42703          	lw	a4,-452(s0)
  12:	05f5e7b7          	lui	a5,0x5f5e
  16:	0ff78793          	addi	a5,a5,255 # 5f5e0ff <base+0x5f5d0ef>
  1a:	00e7cc63          	blt	a5,a4,32 <main+0x32>
  1e:	873e                	mv	a4,a5
  20:	e3c42783          	lw	a5,-452(s0)
  24:	2785                	addiw	a5,a5,1
  26:	e2f42e23          	sw	a5,-452(s0)
  2a:	e3c42783          	lw	a5,-452(s0)
  2e:	fef759e3          	bge	a4,a5,20 <main+0x20>
  }

  count = getpinfo(info, 10);
  32:	45a9                	li	a1,10
  34:	e4040513          	addi	a0,s0,-448
  38:	3e6000ef          	jal	41e <getpinfo>
  3c:	892a                	mv	s2,a0

  if (count < 0) {
  3e:	04054a63          	bltz	a0,92 <main+0x92>
  42:	ff26                	sd	s1,440(sp)
  44:	f74e                	sd	s3,424(sp)
    printf("getpinfo failed\n");
    exit(1);
  }

  printf("PID\tLEVEL\tRUNTIME\tSCHEDULES\tNAME\n");
  46:	00001517          	auipc	a0,0x1
  4a:	96250513          	addi	a0,a0,-1694 # 9a8 <malloc+0x110>
  4e:	78e000ef          	jal	7dc <printf>

  for (int i = 0; i < count; i++) {
  52:	03205d63          	blez	s2,8c <main+0x8c>
  56:	e5840493          	addi	s1,s0,-424
  5a:	02800793          	li	a5,40
  5e:	02f90933          	mul	s2,s2,a5
  62:	9926                	add	s2,s2,s1
    printf("%d\t%d\t%d\t%d\t%s\n",
  64:	00001997          	auipc	s3,0x1
  68:	96c98993          	addi	s3,s3,-1684 # 9d0 <malloc+0x138>
  6c:	87a6                	mv	a5,s1
  6e:	ff84a703          	lw	a4,-8(s1)
  72:	ff44a683          	lw	a3,-12(s1)
  76:	ff04a603          	lw	a2,-16(s1)
  7a:	fe84a583          	lw	a1,-24(s1)
  7e:	854e                	mv	a0,s3
  80:	75c000ef          	jal	7dc <printf>
  for (int i = 0; i < count; i++) {
  84:	02848493          	addi	s1,s1,40
  88:	ff2492e3          	bne	s1,s2,6c <main+0x6c>
           info[i].runticks,
           info[i].nsched,
           info[i].name);
  }

  exit(0);
  8c:	4501                	li	a0,0
  8e:	2d0000ef          	jal	35e <exit>
  92:	ff26                	sd	s1,440(sp)
  94:	f74e                	sd	s3,424(sp)
    printf("getpinfo failed\n");
  96:	00001517          	auipc	a0,0x1
  9a:	8fa50513          	addi	a0,a0,-1798 # 990 <malloc+0xf8>
  9e:	73e000ef          	jal	7dc <printf>
    exit(1);
  a2:	4505                	li	a0,1
  a4:	2ba000ef          	jal	35e <exit>

00000000000000a8 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
  a8:	1141                	addi	sp,sp,-16
  aa:	e406                	sd	ra,8(sp)
  ac:	e022                	sd	s0,0(sp)
  ae:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
  b0:	f51ff0ef          	jal	0 <main>
  exit(r);
  b4:	2aa000ef          	jal	35e <exit>

00000000000000b8 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
  b8:	1141                	addi	sp,sp,-16
  ba:	e406                	sd	ra,8(sp)
  bc:	e022                	sd	s0,0(sp)
  be:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
  c0:	87aa                	mv	a5,a0
  c2:	0585                	addi	a1,a1,1
  c4:	0785                	addi	a5,a5,1
  c6:	fff5c703          	lbu	a4,-1(a1)
  ca:	fee78fa3          	sb	a4,-1(a5)
  ce:	fb75                	bnez	a4,c2 <strcpy+0xa>
    ;
  return os;
}
  d0:	60a2                	ld	ra,8(sp)
  d2:	6402                	ld	s0,0(sp)
  d4:	0141                	addi	sp,sp,16
  d6:	8082                	ret

00000000000000d8 <strcmp>:

int
strcmp(const char *p, const char *q)
{
  d8:	1141                	addi	sp,sp,-16
  da:	e406                	sd	ra,8(sp)
  dc:	e022                	sd	s0,0(sp)
  de:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
  e0:	00054783          	lbu	a5,0(a0)
  e4:	cb91                	beqz	a5,f8 <strcmp+0x20>
  e6:	0005c703          	lbu	a4,0(a1)
  ea:	00f71763          	bne	a4,a5,f8 <strcmp+0x20>
    p++, q++;
  ee:	0505                	addi	a0,a0,1
  f0:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
  f2:	00054783          	lbu	a5,0(a0)
  f6:	fbe5                	bnez	a5,e6 <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
  f8:	0005c503          	lbu	a0,0(a1)
}
  fc:	40a7853b          	subw	a0,a5,a0
 100:	60a2                	ld	ra,8(sp)
 102:	6402                	ld	s0,0(sp)
 104:	0141                	addi	sp,sp,16
 106:	8082                	ret

0000000000000108 <strlen>:

uint
strlen(const char *s)
{
 108:	1141                	addi	sp,sp,-16
 10a:	e406                	sd	ra,8(sp)
 10c:	e022                	sd	s0,0(sp)
 10e:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 110:	00054783          	lbu	a5,0(a0)
 114:	cf91                	beqz	a5,130 <strlen+0x28>
 116:	00150793          	addi	a5,a0,1
 11a:	86be                	mv	a3,a5
 11c:	0785                	addi	a5,a5,1
 11e:	fff7c703          	lbu	a4,-1(a5)
 122:	ff65                	bnez	a4,11a <strlen+0x12>
 124:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
 128:	60a2                	ld	ra,8(sp)
 12a:	6402                	ld	s0,0(sp)
 12c:	0141                	addi	sp,sp,16
 12e:	8082                	ret
  for (n = 0; s[n]; n++)
 130:	4501                	li	a0,0
 132:	bfdd                	j	128 <strlen+0x20>

0000000000000134 <memset>:

void *
memset(void *dst, int c, uint n)
{
 134:	1141                	addi	sp,sp,-16
 136:	e406                	sd	ra,8(sp)
 138:	e022                	sd	s0,0(sp)
 13a:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 13c:	ca19                	beqz	a2,152 <memset+0x1e>
 13e:	87aa                	mv	a5,a0
 140:	1602                	slli	a2,a2,0x20
 142:	9201                	srli	a2,a2,0x20
 144:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 148:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 14c:	0785                	addi	a5,a5,1
 14e:	fee79de3          	bne	a5,a4,148 <memset+0x14>
  }
  return dst;
}
 152:	60a2                	ld	ra,8(sp)
 154:	6402                	ld	s0,0(sp)
 156:	0141                	addi	sp,sp,16
 158:	8082                	ret

000000000000015a <strchr>:

char *
strchr(const char *s, char c)
{
 15a:	1141                	addi	sp,sp,-16
 15c:	e406                	sd	ra,8(sp)
 15e:	e022                	sd	s0,0(sp)
 160:	0800                	addi	s0,sp,16
  for (; *s; s++)
 162:	00054783          	lbu	a5,0(a0)
 166:	c799                	beqz	a5,174 <strchr+0x1a>
    if (*s == c)
 168:	00f58763          	beq	a1,a5,176 <strchr+0x1c>
  for (; *s; s++)
 16c:	0505                	addi	a0,a0,1
 16e:	00054783          	lbu	a5,0(a0)
 172:	fbfd                	bnez	a5,168 <strchr+0xe>
      return (char *)s;
  return 0;
 174:	4501                	li	a0,0
}
 176:	60a2                	ld	ra,8(sp)
 178:	6402                	ld	s0,0(sp)
 17a:	0141                	addi	sp,sp,16
 17c:	8082                	ret

000000000000017e <gets>:

char *
gets(char *buf, int max)
{
 17e:	711d                	addi	sp,sp,-96
 180:	ec86                	sd	ra,88(sp)
 182:	e8a2                	sd	s0,80(sp)
 184:	e4a6                	sd	s1,72(sp)
 186:	e0ca                	sd	s2,64(sp)
 188:	fc4e                	sd	s3,56(sp)
 18a:	f852                	sd	s4,48(sp)
 18c:	f456                	sd	s5,40(sp)
 18e:	f05a                	sd	s6,32(sp)
 190:	ec5e                	sd	s7,24(sp)
 192:	e862                	sd	s8,16(sp)
 194:	1080                	addi	s0,sp,96
 196:	8baa                	mv	s7,a0
 198:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 19a:	892a                	mv	s2,a0
 19c:	4481                	li	s1,0
    cc = read(0, &c, 1);
 19e:	faf40b13          	addi	s6,s0,-81
 1a2:	4a85                	li	s5,1
  for (i = 0; i + 1 < max;) {
 1a4:	8c26                	mv	s8,s1
 1a6:	0014899b          	addiw	s3,s1,1
 1aa:	84ce                	mv	s1,s3
 1ac:	0349d863          	bge	s3,s4,1dc <gets+0x5e>
    cc = read(0, &c, 1);
 1b0:	8656                	mv	a2,s5
 1b2:	85da                	mv	a1,s6
 1b4:	4501                	li	a0,0
 1b6:	1c0000ef          	jal	376 <read>
    if (cc < 1)
 1ba:	02a05163          	blez	a0,1dc <gets+0x5e>
      break;
    buf[i++] = c;
 1be:	faf44783          	lbu	a5,-81(s0)
 1c2:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 1c6:	0905                	addi	s2,s2,1
 1c8:	ff678713          	addi	a4,a5,-10
 1cc:	00173713          	seqz	a4,a4
 1d0:	17cd                	addi	a5,a5,-13
 1d2:	0017b793          	seqz	a5,a5
 1d6:	8fd9                	or	a5,a5,a4
 1d8:	d7f1                	beqz	a5,1a4 <gets+0x26>
    buf[i++] = c;
 1da:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
 1dc:	9c5e                	add	s8,s8,s7
 1de:	000c0023          	sb	zero,0(s8)
  return buf;
}
 1e2:	855e                	mv	a0,s7
 1e4:	60e6                	ld	ra,88(sp)
 1e6:	6446                	ld	s0,80(sp)
 1e8:	64a6                	ld	s1,72(sp)
 1ea:	6906                	ld	s2,64(sp)
 1ec:	79e2                	ld	s3,56(sp)
 1ee:	7a42                	ld	s4,48(sp)
 1f0:	7aa2                	ld	s5,40(sp)
 1f2:	7b02                	ld	s6,32(sp)
 1f4:	6be2                	ld	s7,24(sp)
 1f6:	6c42                	ld	s8,16(sp)
 1f8:	6125                	addi	sp,sp,96
 1fa:	8082                	ret

00000000000001fc <stat>:

int
stat(const char *n, struct stat *st)
{
 1fc:	1101                	addi	sp,sp,-32
 1fe:	ec06                	sd	ra,24(sp)
 200:	e822                	sd	s0,16(sp)
 202:	e04a                	sd	s2,0(sp)
 204:	1000                	addi	s0,sp,32
 206:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 208:	4581                	li	a1,0
 20a:	194000ef          	jal	39e <open>
  if (fd < 0)
 20e:	02054263          	bltz	a0,232 <stat+0x36>
 212:	e426                	sd	s1,8(sp)
 214:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 216:	85ca                	mv	a1,s2
 218:	19e000ef          	jal	3b6 <fstat>
 21c:	892a                	mv	s2,a0
  close(fd);
 21e:	8526                	mv	a0,s1
 220:	166000ef          	jal	386 <close>
  return r;
 224:	64a2                	ld	s1,8(sp)
}
 226:	854a                	mv	a0,s2
 228:	60e2                	ld	ra,24(sp)
 22a:	6442                	ld	s0,16(sp)
 22c:	6902                	ld	s2,0(sp)
 22e:	6105                	addi	sp,sp,32
 230:	8082                	ret
    return -1;
 232:	57fd                	li	a5,-1
 234:	893e                	mv	s2,a5
 236:	bfc5                	j	226 <stat+0x2a>

0000000000000238 <atoi>:

int
atoi(const char *s)
{
 238:	1141                	addi	sp,sp,-16
 23a:	e406                	sd	ra,8(sp)
 23c:	e022                	sd	s0,0(sp)
 23e:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 240:	00054683          	lbu	a3,0(a0)
 244:	fd06879b          	addiw	a5,a3,-48
 248:	0ff7f793          	zext.b	a5,a5
 24c:	4625                	li	a2,9
 24e:	02f66963          	bltu	a2,a5,280 <atoi+0x48>
 252:	872a                	mv	a4,a0
  n = 0;
 254:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 256:	0705                	addi	a4,a4,1
 258:	0025179b          	slliw	a5,a0,0x2
 25c:	9fa9                	addw	a5,a5,a0
 25e:	0017979b          	slliw	a5,a5,0x1
 262:	9fb5                	addw	a5,a5,a3
 264:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 268:	00074683          	lbu	a3,0(a4)
 26c:	fd06879b          	addiw	a5,a3,-48
 270:	0ff7f793          	zext.b	a5,a5
 274:	fef671e3          	bgeu	a2,a5,256 <atoi+0x1e>
  return n;
}
 278:	60a2                	ld	ra,8(sp)
 27a:	6402                	ld	s0,0(sp)
 27c:	0141                	addi	sp,sp,16
 27e:	8082                	ret
  n = 0;
 280:	4501                	li	a0,0
 282:	bfdd                	j	278 <atoi+0x40>

0000000000000284 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 284:	1141                	addi	sp,sp,-16
 286:	e406                	sd	ra,8(sp)
 288:	e022                	sd	s0,0(sp)
 28a:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 28c:	02b57563          	bgeu	a0,a1,2b6 <memmove+0x32>
    while (n-- > 0)
 290:	00c05f63          	blez	a2,2ae <memmove+0x2a>
 294:	1602                	slli	a2,a2,0x20
 296:	9201                	srli	a2,a2,0x20
 298:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 29c:	872a                	mv	a4,a0
      *dst++ = *src++;
 29e:	0585                	addi	a1,a1,1
 2a0:	0705                	addi	a4,a4,1
 2a2:	fff5c683          	lbu	a3,-1(a1)
 2a6:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 2aa:	fee79ae3          	bne	a5,a4,29e <memmove+0x1a>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 2ae:	60a2                	ld	ra,8(sp)
 2b0:	6402                	ld	s0,0(sp)
 2b2:	0141                	addi	sp,sp,16
 2b4:	8082                	ret
    while (n-- > 0)
 2b6:	fec05ce3          	blez	a2,2ae <memmove+0x2a>
    dst += n;
 2ba:	00c50733          	add	a4,a0,a2
    src += n;
 2be:	95b2                	add	a1,a1,a2
 2c0:	fff6079b          	addiw	a5,a2,-1
 2c4:	1782                	slli	a5,a5,0x20
 2c6:	9381                	srli	a5,a5,0x20
 2c8:	fff7c793          	not	a5,a5
 2cc:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 2ce:	15fd                	addi	a1,a1,-1
 2d0:	177d                	addi	a4,a4,-1
 2d2:	0005c683          	lbu	a3,0(a1)
 2d6:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 2da:	fef71ae3          	bne	a4,a5,2ce <memmove+0x4a>
 2de:	bfc1                	j	2ae <memmove+0x2a>

00000000000002e0 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 2e0:	1141                	addi	sp,sp,-16
 2e2:	e406                	sd	ra,8(sp)
 2e4:	e022                	sd	s0,0(sp)
 2e6:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 2e8:	ce19                	beqz	a2,306 <memcmp+0x26>
 2ea:	1602                	slli	a2,a2,0x20
 2ec:	9201                	srli	a2,a2,0x20
 2ee:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
 2f2:	00054783          	lbu	a5,0(a0)
 2f6:	0005c703          	lbu	a4,0(a1)
 2fa:	00e79b63          	bne	a5,a4,310 <memcmp+0x30>
      return *p1 - *p2;
    }
    p1++;
 2fe:	0505                	addi	a0,a0,1
    p2++;
 300:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 302:	fed518e3          	bne	a0,a3,2f2 <memcmp+0x12>
  }
  return 0;
 306:	4501                	li	a0,0
}
 308:	60a2                	ld	ra,8(sp)
 30a:	6402                	ld	s0,0(sp)
 30c:	0141                	addi	sp,sp,16
 30e:	8082                	ret
      return *p1 - *p2;
 310:	40e7853b          	subw	a0,a5,a4
 314:	bfd5                	j	308 <memcmp+0x28>

0000000000000316 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 316:	1141                	addi	sp,sp,-16
 318:	e406                	sd	ra,8(sp)
 31a:	e022                	sd	s0,0(sp)
 31c:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 31e:	f67ff0ef          	jal	284 <memmove>
}
 322:	60a2                	ld	ra,8(sp)
 324:	6402                	ld	s0,0(sp)
 326:	0141                	addi	sp,sp,16
 328:	8082                	ret

000000000000032a <sbrk>:

char *
sbrk(int n)
{
 32a:	1141                	addi	sp,sp,-16
 32c:	e406                	sd	ra,8(sp)
 32e:	e022                	sd	s0,0(sp)
 330:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 332:	4585                	li	a1,1
 334:	0b2000ef          	jal	3e6 <sys_sbrk>
}
 338:	60a2                	ld	ra,8(sp)
 33a:	6402                	ld	s0,0(sp)
 33c:	0141                	addi	sp,sp,16
 33e:	8082                	ret

0000000000000340 <sbrklazy>:

char *
sbrklazy(int n)
{
 340:	1141                	addi	sp,sp,-16
 342:	e406                	sd	ra,8(sp)
 344:	e022                	sd	s0,0(sp)
 346:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 348:	4589                	li	a1,2
 34a:	09c000ef          	jal	3e6 <sys_sbrk>
}
 34e:	60a2                	ld	ra,8(sp)
 350:	6402                	ld	s0,0(sp)
 352:	0141                	addi	sp,sp,16
 354:	8082                	ret

0000000000000356 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 356:	4885                	li	a7,1
 ecall
 358:	00000073          	ecall
 ret
 35c:	8082                	ret

000000000000035e <exit>:
.global exit
exit:
 li a7, SYS_exit
 35e:	4889                	li	a7,2
 ecall
 360:	00000073          	ecall
 ret
 364:	8082                	ret

0000000000000366 <wait>:
.global wait
wait:
 li a7, SYS_wait
 366:	488d                	li	a7,3
 ecall
 368:	00000073          	ecall
 ret
 36c:	8082                	ret

000000000000036e <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 36e:	4891                	li	a7,4
 ecall
 370:	00000073          	ecall
 ret
 374:	8082                	ret

0000000000000376 <read>:
.global read
read:
 li a7, SYS_read
 376:	4895                	li	a7,5
 ecall
 378:	00000073          	ecall
 ret
 37c:	8082                	ret

000000000000037e <write>:
.global write
write:
 li a7, SYS_write
 37e:	48c1                	li	a7,16
 ecall
 380:	00000073          	ecall
 ret
 384:	8082                	ret

0000000000000386 <close>:
.global close
close:
 li a7, SYS_close
 386:	48d5                	li	a7,21
 ecall
 388:	00000073          	ecall
 ret
 38c:	8082                	ret

000000000000038e <kill>:
.global kill
kill:
 li a7, SYS_kill
 38e:	4899                	li	a7,6
 ecall
 390:	00000073          	ecall
 ret
 394:	8082                	ret

0000000000000396 <exec>:
.global exec
exec:
 li a7, SYS_exec
 396:	489d                	li	a7,7
 ecall
 398:	00000073          	ecall
 ret
 39c:	8082                	ret

000000000000039e <open>:
.global open
open:
 li a7, SYS_open
 39e:	48bd                	li	a7,15
 ecall
 3a0:	00000073          	ecall
 ret
 3a4:	8082                	ret

00000000000003a6 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 3a6:	48c5                	li	a7,17
 ecall
 3a8:	00000073          	ecall
 ret
 3ac:	8082                	ret

00000000000003ae <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 3ae:	48c9                	li	a7,18
 ecall
 3b0:	00000073          	ecall
 ret
 3b4:	8082                	ret

00000000000003b6 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 3b6:	48a1                	li	a7,8
 ecall
 3b8:	00000073          	ecall
 ret
 3bc:	8082                	ret

00000000000003be <link>:
.global link
link:
 li a7, SYS_link
 3be:	48cd                	li	a7,19
 ecall
 3c0:	00000073          	ecall
 ret
 3c4:	8082                	ret

00000000000003c6 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 3c6:	48d1                	li	a7,20
 ecall
 3c8:	00000073          	ecall
 ret
 3cc:	8082                	ret

00000000000003ce <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 3ce:	48a5                	li	a7,9
 ecall
 3d0:	00000073          	ecall
 ret
 3d4:	8082                	ret

00000000000003d6 <dup>:
.global dup
dup:
 li a7, SYS_dup
 3d6:	48a9                	li	a7,10
 ecall
 3d8:	00000073          	ecall
 ret
 3dc:	8082                	ret

00000000000003de <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 3de:	48ad                	li	a7,11
 ecall
 3e0:	00000073          	ecall
 ret
 3e4:	8082                	ret

00000000000003e6 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 3e6:	48b1                	li	a7,12
 ecall
 3e8:	00000073          	ecall
 ret
 3ec:	8082                	ret

00000000000003ee <pause>:
.global pause
pause:
 li a7, SYS_pause
 3ee:	48b5                	li	a7,13
 ecall
 3f0:	00000073          	ecall
 ret
 3f4:	8082                	ret

00000000000003f6 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 3f6:	48b9                	li	a7,14
 ecall
 3f8:	00000073          	ecall
 ret
 3fc:	8082                	ret

00000000000003fe <sync>:
.global sync
sync:
 li a7, SYS_sync
 3fe:	48d9                	li	a7,22
 ecall
 400:	00000073          	ecall
 ret
 404:	8082                	ret

0000000000000406 <trace>:
.global trace
trace:
 li a7, SYS_trace
 406:	48e9                	li	a7,26
 ecall
 408:	00000073          	ecall
 ret
 40c:	8082                	ret

000000000000040e <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 40e:	48e1                	li	a7,24
 ecall
 410:	00000073          	ecall
 ret
 414:	8082                	ret

0000000000000416 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 416:	48e5                	li	a7,25
 ecall
 418:	00000073          	ecall
 ret
 41c:	8082                	ret

000000000000041e <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 41e:	48dd                	li	a7,23
 ecall
 420:	00000073          	ecall
 ret
 424:	8082                	ret

0000000000000426 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 426:	1101                	addi	sp,sp,-32
 428:	ec06                	sd	ra,24(sp)
 42a:	e822                	sd	s0,16(sp)
 42c:	1000                	addi	s0,sp,32
 42e:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 432:	4605                	li	a2,1
 434:	fef40593          	addi	a1,s0,-17
 438:	f47ff0ef          	jal	37e <write>
}
 43c:	60e2                	ld	ra,24(sp)
 43e:	6442                	ld	s0,16(sp)
 440:	6105                	addi	sp,sp,32
 442:	8082                	ret

0000000000000444 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 444:	715d                	addi	sp,sp,-80
 446:	e486                	sd	ra,72(sp)
 448:	e0a2                	sd	s0,64(sp)
 44a:	f84a                	sd	s2,48(sp)
 44c:	f44e                	sd	s3,40(sp)
 44e:	0880                	addi	s0,sp,80
 450:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 452:	00d036b3          	snez	a3,a3
 456:	03f5d793          	srli	a5,a1,0x3f
 45a:	8efd                	and	a3,a3,a5
  neg = 0;
 45c:	4301                	li	t1,0
  if (sgn && xx < 0) {
 45e:	c681                	beqz	a3,466 <printint+0x22>
    neg = 1;
    x = -xx;
 460:	40b005b3          	neg	a1,a1
    neg = 1;
 464:	4305                	li	t1,1
  } else {
    x = xx;
  }

  i = 0;
 466:	fb840993          	addi	s3,s0,-72
  neg = 0;
 46a:	86ce                	mv	a3,s3
  i = 0;
 46c:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
 46e:	00000817          	auipc	a6,0x0
 472:	57a80813          	addi	a6,a6,1402 # 9e8 <digits>
 476:	88ba                	mv	a7,a4
 478:	0017051b          	addiw	a0,a4,1
 47c:	872a                	mv	a4,a0
 47e:	02c5f7b3          	remu	a5,a1,a2
 482:	97c2                	add	a5,a5,a6
 484:	0007c783          	lbu	a5,0(a5)
 488:	00f68023          	sb	a5,0(a3)
  } while ((x /= base) != 0);
 48c:	87ae                	mv	a5,a1
 48e:	02c5d5b3          	divu	a1,a1,a2
 492:	0685                	addi	a3,a3,1
 494:	fec7f1e3          	bgeu	a5,a2,476 <printint+0x32>
  if (neg)
 498:	00030b63          	beqz	t1,4ae <printint+0x6a>
    buf[i++] = '-';
 49c:	fd040793          	addi	a5,s0,-48
 4a0:	953e                	add	a0,a0,a5
 4a2:	02d00793          	li	a5,45
 4a6:	fef50423          	sb	a5,-24(a0)
 4aa:	0028871b          	addiw	a4,a7,2

  while (--i >= 0)
 4ae:	02e05563          	blez	a4,4d8 <printint+0x94>
 4b2:	fc26                	sd	s1,56(sp)
 4b4:	377d                	addiw	a4,a4,-1
 4b6:	00e984b3          	add	s1,s3,a4
 4ba:	19fd                	addi	s3,s3,-1
 4bc:	99ba                	add	s3,s3,a4
 4be:	1702                	slli	a4,a4,0x20
 4c0:	9301                	srli	a4,a4,0x20
 4c2:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 4c6:	0004c583          	lbu	a1,0(s1)
 4ca:	854a                	mv	a0,s2
 4cc:	f5bff0ef          	jal	426 <putc>
  while (--i >= 0)
 4d0:	14fd                	addi	s1,s1,-1
 4d2:	ff349ae3          	bne	s1,s3,4c6 <printint+0x82>
 4d6:	74e2                	ld	s1,56(sp)
}
 4d8:	60a6                	ld	ra,72(sp)
 4da:	6406                	ld	s0,64(sp)
 4dc:	7942                	ld	s2,48(sp)
 4de:	79a2                	ld	s3,40(sp)
 4e0:	6161                	addi	sp,sp,80
 4e2:	8082                	ret

00000000000004e4 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 4e4:	711d                	addi	sp,sp,-96
 4e6:	ec86                	sd	ra,88(sp)
 4e8:	e8a2                	sd	s0,80(sp)
 4ea:	e4a6                	sd	s1,72(sp)
 4ec:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 4ee:	0005c483          	lbu	s1,0(a1)
 4f2:	2a048063          	beqz	s1,792 <vprintf+0x2ae>
 4f6:	e0ca                	sd	s2,64(sp)
 4f8:	fc4e                	sd	s3,56(sp)
 4fa:	f852                	sd	s4,48(sp)
 4fc:	f456                	sd	s5,40(sp)
 4fe:	f05a                	sd	s6,32(sp)
 500:	ec5e                	sd	s7,24(sp)
 502:	e862                	sd	s8,16(sp)
 504:	8b2a                	mv	s6,a0
 506:	8a2e                	mv	s4,a1
 508:	8bb2                	mv	s7,a2
  state = 0;
 50a:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 50c:	4901                	li	s2,0
 50e:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 510:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 514:	06400c13          	li	s8,100
 518:	a00d                	j	53a <vprintf+0x56>
        putc(fd, c0);
 51a:	85a6                	mv	a1,s1
 51c:	855a                	mv	a0,s6
 51e:	f09ff0ef          	jal	426 <putc>
 522:	a019                	j	528 <vprintf+0x44>
    } else if (state == '%') {
 524:	03598363          	beq	s3,s5,54a <vprintf+0x66>
  for (i = 0; fmt[i]; i++) {
 528:	0019079b          	addiw	a5,s2,1
 52c:	893e                	mv	s2,a5
 52e:	873e                	mv	a4,a5
 530:	97d2                	add	a5,a5,s4
 532:	0007c483          	lbu	s1,0(a5)
 536:	24048763          	beqz	s1,784 <vprintf+0x2a0>
    c0 = fmt[i] & 0xff;
 53a:	0004879b          	sext.w	a5,s1
    if (state == 0) {
 53e:	fe0993e3          	bnez	s3,524 <vprintf+0x40>
      if (c0 == '%') {
 542:	fd579ce3          	bne	a5,s5,51a <vprintf+0x36>
        state = '%';
 546:	89be                	mv	s3,a5
 548:	b7c5                	j	528 <vprintf+0x44>
        c1 = fmt[i + 1] & 0xff;
 54a:	00ea06b3          	add	a3,s4,a4
 54e:	0016c603          	lbu	a2,1(a3)
      if (c1)
 552:	24060563          	beqz	a2,79c <vprintf+0x2b8>
      if (c0 == 'd') {
 556:	0b878763          	beq	a5,s8,604 <vprintf+0x120>
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 55a:	f9478693          	addi	a3,a5,-108
 55e:	0016b693          	seqz	a3,a3
 562:	f9c60593          	addi	a1,a2,-100
 566:	0015b593          	seqz	a1,a1
 56a:	8df5                	and	a1,a1,a3
 56c:	e9c5                	bnez	a1,61c <vprintf+0x138>
        c2 = fmt[i + 2] & 0xff;
 56e:	9752                	add	a4,a4,s4
 570:	00274503          	lbu	a0,2(a4)
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 574:	f9460713          	addi	a4,a2,-108
 578:	00173713          	seqz	a4,a4
 57c:	8f75                	and	a4,a4,a3
 57e:	f9c50593          	addi	a1,a0,-100
 582:	0015b593          	seqz	a1,a1
 586:	8df9                	and	a1,a1,a4
 588:	e5dd                	bnez	a1,636 <vprintf+0x152>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 58a:	07500593          	li	a1,117
 58e:	0cb78163          	beq	a5,a1,650 <vprintf+0x16c>
        printint(fd, va_arg(ap, uint32), 10, 0);
      } else if (c0 == 'l' && c1 == 'u') {
 592:	f8b60593          	addi	a1,a2,-117
 596:	0015b593          	seqz	a1,a1
 59a:	8df5                	and	a1,a1,a3
 59c:	e5f1                	bnez	a1,668 <vprintf+0x184>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 59e:	f8b50593          	addi	a1,a0,-117
 5a2:	0015b593          	seqz	a1,a1
 5a6:	8df9                	and	a1,a1,a4
 5a8:	ede9                	bnez	a1,682 <vprintf+0x19e>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 5aa:	07800593          	li	a1,120
 5ae:	0eb78763          	beq	a5,a1,69c <vprintf+0x1b8>
        printint(fd, va_arg(ap, uint32), 16, 0);
      } else if (c0 == 'l' && c1 == 'x') {
 5b2:	f8860613          	addi	a2,a2,-120
 5b6:	00163613          	seqz	a2,a2
 5ba:	8ef1                	and	a3,a3,a2
 5bc:	0e069c63          	bnez	a3,6b4 <vprintf+0x1d0>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 5c0:	f8850513          	addi	a0,a0,-120
 5c4:	00153513          	seqz	a0,a0
 5c8:	8f69                	and	a4,a4,a0
 5ca:	10071263          	bnez	a4,6ce <vprintf+0x1ea>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 5ce:	07000713          	li	a4,112
 5d2:	10e78a63          	beq	a5,a4,6e6 <vprintf+0x202>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 5d6:	06300713          	li	a4,99
 5da:	14e78a63          	beq	a5,a4,72e <vprintf+0x24a>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 5de:	07300713          	li	a4,115
 5e2:	16e78063          	beq	a5,a4,742 <vprintf+0x25e>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 5e6:	02500713          	li	a4,37
 5ea:	18e78863          	beq	a5,a4,77a <vprintf+0x296>
        putc(fd, '%');
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
 5ee:	02500593          	li	a1,37
 5f2:	855a                	mv	a0,s6
 5f4:	e33ff0ef          	jal	426 <putc>
        putc(fd, c0);
 5f8:	85a6                	mv	a1,s1
 5fa:	855a                	mv	a0,s6
 5fc:	e2bff0ef          	jal	426 <putc>
      }

      state = 0;
 600:	4981                	li	s3,0
 602:	b71d                	j	528 <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
 604:	008b8493          	addi	s1,s7,8
 608:	4685                	li	a3,1
 60a:	4629                	li	a2,10
 60c:	000ba583          	lw	a1,0(s7)
 610:	855a                	mv	a0,s6
 612:	e33ff0ef          	jal	444 <printint>
 616:	8ba6                	mv	s7,s1
      state = 0;
 618:	4981                	li	s3,0
 61a:	b739                	j	528 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 1);
 61c:	008b8493          	addi	s1,s7,8
 620:	4685                	li	a3,1
 622:	4629                	li	a2,10
 624:	000bb583          	ld	a1,0(s7)
 628:	855a                	mv	a0,s6
 62a:	e1bff0ef          	jal	444 <printint>
        i += 1;
 62e:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 630:	8ba6                	mv	s7,s1
      state = 0;
 632:	4981                	li	s3,0
 634:	bdd5                	j	528 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 1);
 636:	008b8493          	addi	s1,s7,8
 63a:	4685                	li	a3,1
 63c:	4629                	li	a2,10
 63e:	000bb583          	ld	a1,0(s7)
 642:	855a                	mv	a0,s6
 644:	e01ff0ef          	jal	444 <printint>
        i += 2;
 648:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 64a:	8ba6                	mv	s7,s1
      state = 0;
 64c:	4981                	li	s3,0
        i += 2;
 64e:	bde9                	j	528 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
 650:	008b8493          	addi	s1,s7,8
 654:	4681                	li	a3,0
 656:	4629                	li	a2,10
 658:	000be583          	lwu	a1,0(s7)
 65c:	855a                	mv	a0,s6
 65e:	de7ff0ef          	jal	444 <printint>
 662:	8ba6                	mv	s7,s1
      state = 0;
 664:	4981                	li	s3,0
 666:	b5c9                	j	528 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 668:	008b8493          	addi	s1,s7,8
 66c:	4681                	li	a3,0
 66e:	4629                	li	a2,10
 670:	000bb583          	ld	a1,0(s7)
 674:	855a                	mv	a0,s6
 676:	dcfff0ef          	jal	444 <printint>
        i += 1;
 67a:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 67c:	8ba6                	mv	s7,s1
      state = 0;
 67e:	4981                	li	s3,0
 680:	b565                	j	528 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 682:	008b8493          	addi	s1,s7,8
 686:	4681                	li	a3,0
 688:	4629                	li	a2,10
 68a:	000bb583          	ld	a1,0(s7)
 68e:	855a                	mv	a0,s6
 690:	db5ff0ef          	jal	444 <printint>
        i += 2;
 694:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 696:	8ba6                	mv	s7,s1
      state = 0;
 698:	4981                	li	s3,0
        i += 2;
 69a:	b579                	j	528 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
 69c:	008b8493          	addi	s1,s7,8
 6a0:	4681                	li	a3,0
 6a2:	4641                	li	a2,16
 6a4:	000be583          	lwu	a1,0(s7)
 6a8:	855a                	mv	a0,s6
 6aa:	d9bff0ef          	jal	444 <printint>
 6ae:	8ba6                	mv	s7,s1
      state = 0;
 6b0:	4981                	li	s3,0
 6b2:	bd9d                	j	528 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 6b4:	008b8493          	addi	s1,s7,8
 6b8:	4681                	li	a3,0
 6ba:	4641                	li	a2,16
 6bc:	000bb583          	ld	a1,0(s7)
 6c0:	855a                	mv	a0,s6
 6c2:	d83ff0ef          	jal	444 <printint>
        i += 1;
 6c6:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 6c8:	8ba6                	mv	s7,s1
      state = 0;
 6ca:	4981                	li	s3,0
 6cc:	bdb1                	j	528 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 6ce:	008b8493          	addi	s1,s7,8
 6d2:	4641                	li	a2,16
 6d4:	000bb583          	ld	a1,0(s7)
 6d8:	855a                	mv	a0,s6
 6da:	d6bff0ef          	jal	444 <printint>
        i += 2;
 6de:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 6e0:	8ba6                	mv	s7,s1
      state = 0;
 6e2:	4981                	li	s3,0
        i += 2;
 6e4:	b591                	j	528 <vprintf+0x44>
 6e6:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
 6e8:	008b8793          	addi	a5,s7,8
 6ec:	8cbe                	mv	s9,a5
 6ee:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 6f2:	03000593          	li	a1,48
 6f6:	855a                	mv	a0,s6
 6f8:	d2fff0ef          	jal	426 <putc>
  putc(fd, 'x');
 6fc:	07800593          	li	a1,120
 700:	855a                	mv	a0,s6
 702:	d25ff0ef          	jal	426 <putc>
 706:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 708:	00000b97          	auipc	s7,0x0
 70c:	2e0b8b93          	addi	s7,s7,736 # 9e8 <digits>
 710:	03c9d793          	srli	a5,s3,0x3c
 714:	97de                	add	a5,a5,s7
 716:	0007c583          	lbu	a1,0(a5)
 71a:	855a                	mv	a0,s6
 71c:	d0bff0ef          	jal	426 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 720:	0992                	slli	s3,s3,0x4
 722:	34fd                	addiw	s1,s1,-1
 724:	f4f5                	bnez	s1,710 <vprintf+0x22c>
        printptr(fd, va_arg(ap, uint64));
 726:	8be6                	mv	s7,s9
      state = 0;
 728:	4981                	li	s3,0
 72a:	6ca2                	ld	s9,8(sp)
 72c:	bbf5                	j	528 <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
 72e:	008b8493          	addi	s1,s7,8
 732:	000bc583          	lbu	a1,0(s7)
 736:	855a                	mv	a0,s6
 738:	cefff0ef          	jal	426 <putc>
 73c:	8ba6                	mv	s7,s1
      state = 0;
 73e:	4981                	li	s3,0
 740:	b3e5                	j	528 <vprintf+0x44>
        if ((s = va_arg(ap, char *)) == 0)
 742:	008b8993          	addi	s3,s7,8
 746:	000bb483          	ld	s1,0(s7)
 74a:	cc91                	beqz	s1,766 <vprintf+0x282>
        for (; *s; s++)
 74c:	0004c583          	lbu	a1,0(s1)
 750:	c195                	beqz	a1,774 <vprintf+0x290>
          putc(fd, *s);
 752:	855a                	mv	a0,s6
 754:	cd3ff0ef          	jal	426 <putc>
        for (; *s; s++)
 758:	0485                	addi	s1,s1,1
 75a:	0004c583          	lbu	a1,0(s1)
 75e:	f9f5                	bnez	a1,752 <vprintf+0x26e>
        if ((s = va_arg(ap, char *)) == 0)
 760:	8bce                	mv	s7,s3
      state = 0;
 762:	4981                	li	s3,0
 764:	b3d1                	j	528 <vprintf+0x44>
          s = "(null)";
 766:	00000497          	auipc	s1,0x0
 76a:	27a48493          	addi	s1,s1,634 # 9e0 <malloc+0x148>
        for (; *s; s++)
 76e:	02800593          	li	a1,40
 772:	b7c5                	j	752 <vprintf+0x26e>
        if ((s = va_arg(ap, char *)) == 0)
 774:	8bce                	mv	s7,s3
      state = 0;
 776:	4981                	li	s3,0
 778:	bb45                	j	528 <vprintf+0x44>
        putc(fd, '%');
 77a:	85be                	mv	a1,a5
 77c:	855a                	mv	a0,s6
 77e:	ca9ff0ef          	jal	426 <putc>
 782:	bdbd                	j	600 <vprintf+0x11c>
 784:	6906                	ld	s2,64(sp)
 786:	79e2                	ld	s3,56(sp)
 788:	7a42                	ld	s4,48(sp)
 78a:	7aa2                	ld	s5,40(sp)
 78c:	7b02                	ld	s6,32(sp)
 78e:	6be2                	ld	s7,24(sp)
 790:	6c42                	ld	s8,16(sp)
    }
  }
}
 792:	60e6                	ld	ra,88(sp)
 794:	6446                	ld	s0,80(sp)
 796:	64a6                	ld	s1,72(sp)
 798:	6125                	addi	sp,sp,96
 79a:	8082                	ret
      if (c0 == 'd') {
 79c:	06400713          	li	a4,100
 7a0:	e6e782e3          	beq	a5,a4,604 <vprintf+0x120>
      } else if (c0 == 'l' && c1 == 'd') {
 7a4:	f9478693          	addi	a3,a5,-108
 7a8:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
 7ac:	8532                	mv	a0,a2
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 7ae:	4701                	li	a4,0
 7b0:	bbe9                	j	58a <vprintf+0xa6>

00000000000007b2 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7b2:	715d                	addi	sp,sp,-80
 7b4:	ec06                	sd	ra,24(sp)
 7b6:	e822                	sd	s0,16(sp)
 7b8:	1000                	addi	s0,sp,32
 7ba:	e010                	sd	a2,0(s0)
 7bc:	e414                	sd	a3,8(s0)
 7be:	e818                	sd	a4,16(s0)
 7c0:	ec1c                	sd	a5,24(s0)
 7c2:	03043023          	sd	a6,32(s0)
 7c6:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 7ca:	8622                	mv	a2,s0
 7cc:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 7d0:	d15ff0ef          	jal	4e4 <vprintf>
}
 7d4:	60e2                	ld	ra,24(sp)
 7d6:	6442                	ld	s0,16(sp)
 7d8:	6161                	addi	sp,sp,80
 7da:	8082                	ret

00000000000007dc <printf>:

void
printf(const char *fmt, ...)
{
 7dc:	711d                	addi	sp,sp,-96
 7de:	ec06                	sd	ra,24(sp)
 7e0:	e822                	sd	s0,16(sp)
 7e2:	1000                	addi	s0,sp,32
 7e4:	e40c                	sd	a1,8(s0)
 7e6:	e810                	sd	a2,16(s0)
 7e8:	ec14                	sd	a3,24(s0)
 7ea:	f018                	sd	a4,32(s0)
 7ec:	f41c                	sd	a5,40(s0)
 7ee:	03043823          	sd	a6,48(s0)
 7f2:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 7f6:	00840613          	addi	a2,s0,8
 7fa:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 7fe:	85aa                	mv	a1,a0
 800:	4505                	li	a0,1
 802:	ce3ff0ef          	jal	4e4 <vprintf>
}
 806:	60e2                	ld	ra,24(sp)
 808:	6442                	ld	s0,16(sp)
 80a:	6125                	addi	sp,sp,96
 80c:	8082                	ret

000000000000080e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 80e:	1141                	addi	sp,sp,-16
 810:	e406                	sd	ra,8(sp)
 812:	e022                	sd	s0,0(sp)
 814:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 816:	ff050713          	addi	a4,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 81a:	00000797          	auipc	a5,0x0
 81e:	7e67b783          	ld	a5,2022(a5) # 1000 <freep>
 822:	a095                	j	886 <free+0x78>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
 824:	ff852583          	lw	a1,-8(a0)
 828:	6390                	ld	a2,0(a5)
 82a:	02059813          	slli	a6,a1,0x20
 82e:	01c85693          	srli	a3,a6,0x1c
 832:	96ba                	add	a3,a3,a4
 834:	02d60563          	beq	a2,a3,85e <free+0x50>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 838:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
 83c:	4790                	lw	a2,8(a5)
 83e:	02061593          	slli	a1,a2,0x20
 842:	01c5d693          	srli	a3,a1,0x1c
 846:	96be                	add	a3,a3,a5
 848:	02d70263          	beq	a4,a3,86c <free+0x5e>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 84c:	e398                	sd	a4,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 84e:	00000717          	auipc	a4,0x0
 852:	7af73923          	sd	a5,1970(a4) # 1000 <freep>
}
 856:	60a2                	ld	ra,8(sp)
 858:	6402                	ld	s0,0(sp)
 85a:	0141                	addi	sp,sp,16
 85c:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
 85e:	4614                	lw	a3,8(a2)
 860:	9ead                	addw	a3,a3,a1
 862:	fed52c23          	sw	a3,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 866:	6394                	ld	a3,0(a5)
 868:	6290                	ld	a2,0(a3)
 86a:	b7f9                	j	838 <free+0x2a>
    p->s.size += bp->s.size;
 86c:	ff852703          	lw	a4,-8(a0)
 870:	9f31                	addw	a4,a4,a2
 872:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 874:	ff053703          	ld	a4,-16(a0)
 878:	bfd1                	j	84c <free+0x3e>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 87a:	6394                	ld	a3,0(a5)
 87c:	00d7e463          	bltu	a5,a3,884 <free+0x76>
 880:	fad762e3          	bltu	a4,a3,824 <free+0x16>
 884:	87b6                	mv	a5,a3
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 886:	fee7fae3          	bgeu	a5,a4,87a <free+0x6c>
 88a:	6394                	ld	a3,0(a5)
 88c:	f8d76ce3          	bltu	a4,a3,824 <free+0x16>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 890:	f8d7fae3          	bgeu	a5,a3,824 <free+0x16>
 894:	87b6                	mv	a5,a3
 896:	bfc5                	j	886 <free+0x78>

0000000000000898 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 898:	7139                	addi	sp,sp,-64
 89a:	fc06                	sd	ra,56(sp)
 89c:	f822                	sd	s0,48(sp)
 89e:	f04a                	sd	s2,32(sp)
 8a0:	ec4e                	sd	s3,24(sp)
 8a2:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 8a4:	02051993          	slli	s3,a0,0x20
 8a8:	0209d993          	srli	s3,s3,0x20
 8ac:	09bd                	addi	s3,s3,15
 8ae:	0049d993          	srli	s3,s3,0x4
 8b2:	2985                	addiw	s3,s3,1
 8b4:	894e                	mv	s2,s3
  if ((prevp = freep) == 0) {
 8b6:	00000517          	auipc	a0,0x0
 8ba:	74a53503          	ld	a0,1866(a0) # 1000 <freep>
 8be:	c905                	beqz	a0,8ee <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 8c0:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 8c2:	4798                	lw	a4,8(a5)
 8c4:	09377663          	bgeu	a4,s3,950 <malloc+0xb8>
 8c8:	f426                	sd	s1,40(sp)
 8ca:	e852                	sd	s4,16(sp)
 8cc:	e456                	sd	s5,8(sp)
 8ce:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 8d0:	8a4e                	mv	s4,s3
 8d2:	6705                	lui	a4,0x1
 8d4:	00e9f363          	bgeu	s3,a4,8da <malloc+0x42>
 8d8:	6a05                	lui	s4,0x1
 8da:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 8de:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 8e2:	00000497          	auipc	s1,0x0
 8e6:	71e48493          	addi	s1,s1,1822 # 1000 <freep>
  if (p == SBRK_ERROR)
 8ea:	5afd                	li	s5,-1
 8ec:	a83d                	j	92a <malloc+0x92>
 8ee:	f426                	sd	s1,40(sp)
 8f0:	e852                	sd	s4,16(sp)
 8f2:	e456                	sd	s5,8(sp)
 8f4:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 8f6:	00000797          	auipc	a5,0x0
 8fa:	71a78793          	addi	a5,a5,1818 # 1010 <base>
 8fe:	00000717          	auipc	a4,0x0
 902:	70f73123          	sd	a5,1794(a4) # 1000 <freep>
 906:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 908:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 90c:	b7d1                	j	8d0 <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
 90e:	6398                	ld	a4,0(a5)
 910:	e118                	sd	a4,0(a0)
 912:	a899                	j	968 <malloc+0xd0>
  hp->s.size = nu;
 914:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 918:	0541                	addi	a0,a0,16
 91a:	ef5ff0ef          	jal	80e <free>
  return freep;
 91e:	6088                	ld	a0,0(s1)
      if ((p = morecore(nunits)) == 0)
 920:	c125                	beqz	a0,980 <malloc+0xe8>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 922:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 924:	4798                	lw	a4,8(a5)
 926:	03277163          	bgeu	a4,s2,948 <malloc+0xb0>
    if (p == freep)
 92a:	6098                	ld	a4,0(s1)
 92c:	853e                	mv	a0,a5
 92e:	fef71ae3          	bne	a4,a5,922 <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
 932:	8552                	mv	a0,s4
 934:	9f7ff0ef          	jal	32a <sbrk>
  if (p == SBRK_ERROR)
 938:	fd551ee3          	bne	a0,s5,914 <malloc+0x7c>
        return 0;
 93c:	4501                	li	a0,0
 93e:	74a2                	ld	s1,40(sp)
 940:	6a42                	ld	s4,16(sp)
 942:	6aa2                	ld	s5,8(sp)
 944:	6b02                	ld	s6,0(sp)
 946:	a03d                	j	974 <malloc+0xdc>
 948:	74a2                	ld	s1,40(sp)
 94a:	6a42                	ld	s4,16(sp)
 94c:	6aa2                	ld	s5,8(sp)
 94e:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 950:	fae90fe3          	beq	s2,a4,90e <malloc+0x76>
        p->s.size -= nunits;
 954:	4137073b          	subw	a4,a4,s3
 958:	c798                	sw	a4,8(a5)
        p += p->s.size;
 95a:	02071693          	slli	a3,a4,0x20
 95e:	01c6d713          	srli	a4,a3,0x1c
 962:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 964:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 968:	00000717          	auipc	a4,0x0
 96c:	68a73c23          	sd	a0,1688(a4) # 1000 <freep>
      return (void *)(p + 1);
 970:	01078513          	addi	a0,a5,16
  }
}
 974:	70e2                	ld	ra,56(sp)
 976:	7442                	ld	s0,48(sp)
 978:	7902                	ld	s2,32(sp)
 97a:	69e2                	ld	s3,24(sp)
 97c:	6121                	addi	sp,sp,64
 97e:	8082                	ret
 980:	74a2                	ld	s1,40(sp)
 982:	6a42                	ld	s4,16(sp)
 984:	6aa2                	ld	s5,8(sp)
 986:	6b02                	ld	s6,0(sp)
 988:	b7f5                	j	974 <malloc+0xdc>
