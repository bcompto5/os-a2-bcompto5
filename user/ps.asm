
user/_ps:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <main>:
#include "kernel/stat.h"
#include "user/user.h"

int
main(void)
{
   0:	81010113          	addi	sp,sp,-2032
   4:	7e113423          	sd	ra,2024(sp)
   8:	7e813023          	sd	s0,2016(sp)
   c:	7c913c23          	sd	s1,2008(sp)
  10:	7d213823          	sd	s2,2000(sp)
  14:	7d313423          	sd	s3,1992(sp)
  18:	7d413023          	sd	s4,1984(sp)
  1c:	7f010413          	addi	s0,sp,2032
  20:	dc010113          	addi	sp,sp,-576
  struct uproc p[64];
  int n, i;
  char *state;

  n = getprocs(p, 64);
  24:	04000593          	li	a1,64
  28:	dd040513          	addi	a0,s0,-560
  2c:	80050513          	addi	a0,a0,-2048
  30:	432000ef          	jal	462 <getprocs>
  if(n < 0){
  34:	02054a63          	bltz	a0,68 <main+0x68>
  38:	892a                	mv	s2,a0
    fprintf(2, "ps: getprocs failed\n");
    exit(1);
  }

  printf("PID\tPPID\tSTATE\tSIZE\tNAME\n");
  3a:	00001517          	auipc	a0,0x1
  3e:	a0650513          	addi	a0,a0,-1530 # a40 <malloc+0x15c>
  42:	7e6000ef          	jal	828 <printf>

  for(i = 0; i < n; i++){
  46:	0b205463          	blez	s2,ee <main+0xee>
  4a:	dd040493          	addi	s1,s0,-560
  4e:	81848493          	addi	s1,s1,-2024
  52:	02800793          	li	a5,40
  56:	02f90933          	mul	s2,s2,a5
  5a:	9926                	add	s2,s2,s1
  5c:	4a15                	li	s4,5
  5e:	00001997          	auipc	s3,0x1
  62:	a2298993          	addi	s3,s3,-1502 # a80 <malloc+0x19c>
  66:	a885                	j	d6 <main+0xd6>
    fprintf(2, "ps: getprocs failed\n");
  68:	00001597          	auipc	a1,0x1
  6c:	9c058593          	addi	a1,a1,-1600 # a28 <malloc+0x144>
  70:	4509                	li	a0,2
  72:	78c000ef          	jal	7fe <fprintf>
    exit(1);
  76:	4505                	li	a0,1
  78:	332000ef          	jal	3aa <exit>
    state = "???";

    // Values follow enum procstate in kernel/proc.h.
    if(p[i].state == 1)
  7c:	00001697          	auipc	a3,0x1
  80:	9a468693          	addi	a3,a3,-1628 # a20 <malloc+0x13c>
  84:	a80d                	j	b6 <main+0xb6>
  86:	00001697          	auipc	a3,0x1
  8a:	96a68693          	addi	a3,a3,-1686 # 9f0 <malloc+0x10c>
  8e:	a025                	j	b6 <main+0xb6>
  90:	00001697          	auipc	a3,0x1
  94:	97068693          	addi	a3,a3,-1680 # a00 <malloc+0x11c>
  98:	a839                	j	b6 <main+0xb6>
  9a:	00001697          	auipc	a3,0x1
  9e:	97668693          	addi	a3,a3,-1674 # a10 <malloc+0x12c>
  a2:	a811                	j	b6 <main+0xb6>
    else if(p[i].state == 3)
      state = "runnable";
    else if(p[i].state == 4)
      state = "running";
    else if(p[i].state == 5)
      state = "zombie";
  a4:	00001697          	auipc	a3,0x1
  a8:	97468693          	addi	a3,a3,-1676 # a18 <malloc+0x134>
  ac:	a029                	j	b6 <main+0xb6>
    if(p[i].state == 1)
  ae:	00001697          	auipc	a3,0x1
  b2:	93268693          	addi	a3,a3,-1742 # 9e0 <malloc+0xfc>

    printf("%d\t%d\t%s\t%lu\t%s\n",
  b6:	ff87b703          	ld	a4,-8(a5)
  ba:	fec7a603          	lw	a2,-20(a5)
  be:	fe87a583          	lw	a1,-24(a5)
  c2:	00001517          	auipc	a0,0x1
  c6:	99e50513          	addi	a0,a0,-1634 # a60 <malloc+0x17c>
  ca:	75e000ef          	jal	828 <printf>
  for(i = 0; i < n; i++){
  ce:	02848493          	addi	s1,s1,40
  d2:	01248e63          	beq	s1,s2,ee <main+0xee>
    if(p[i].state == 1)
  d6:	87a6                	mv	a5,s1
  d8:	ff04a703          	lw	a4,-16(s1)
  dc:	faea60e3          	bltu	s4,a4,7c <main+0x7c>
  e0:	ff04e703          	lwu	a4,-16(s1)
  e4:	070a                	slli	a4,a4,0x2
  e6:	974e                	add	a4,a4,s3
  e8:	4318                	lw	a4,0(a4)
  ea:	974e                	add	a4,a4,s3
  ec:	8702                	jr	a4
           p[i].pid, p[i].ppid, state, p[i].sz, p[i].name);
  }

  exit(0);
  ee:	4501                	li	a0,0
  f0:	2ba000ef          	jal	3aa <exit>

00000000000000f4 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
  f4:	1141                	addi	sp,sp,-16
  f6:	e406                	sd	ra,8(sp)
  f8:	e022                	sd	s0,0(sp)
  fa:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
  fc:	f05ff0ef          	jal	0 <main>
  exit(r);
 100:	2aa000ef          	jal	3aa <exit>

0000000000000104 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 104:	1141                	addi	sp,sp,-16
 106:	e406                	sd	ra,8(sp)
 108:	e022                	sd	s0,0(sp)
 10a:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 10c:	87aa                	mv	a5,a0
 10e:	0585                	addi	a1,a1,1
 110:	0785                	addi	a5,a5,1
 112:	fff5c703          	lbu	a4,-1(a1)
 116:	fee78fa3          	sb	a4,-1(a5)
 11a:	fb75                	bnez	a4,10e <strcpy+0xa>
    ;
  return os;
}
 11c:	60a2                	ld	ra,8(sp)
 11e:	6402                	ld	s0,0(sp)
 120:	0141                	addi	sp,sp,16
 122:	8082                	ret

0000000000000124 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 124:	1141                	addi	sp,sp,-16
 126:	e406                	sd	ra,8(sp)
 128:	e022                	sd	s0,0(sp)
 12a:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 12c:	00054783          	lbu	a5,0(a0)
 130:	cb91                	beqz	a5,144 <strcmp+0x20>
 132:	0005c703          	lbu	a4,0(a1)
 136:	00f71763          	bne	a4,a5,144 <strcmp+0x20>
    p++, q++;
 13a:	0505                	addi	a0,a0,1
 13c:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 13e:	00054783          	lbu	a5,0(a0)
 142:	fbe5                	bnez	a5,132 <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
 144:	0005c503          	lbu	a0,0(a1)
}
 148:	40a7853b          	subw	a0,a5,a0
 14c:	60a2                	ld	ra,8(sp)
 14e:	6402                	ld	s0,0(sp)
 150:	0141                	addi	sp,sp,16
 152:	8082                	ret

0000000000000154 <strlen>:

uint
strlen(const char *s)
{
 154:	1141                	addi	sp,sp,-16
 156:	e406                	sd	ra,8(sp)
 158:	e022                	sd	s0,0(sp)
 15a:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 15c:	00054783          	lbu	a5,0(a0)
 160:	cf91                	beqz	a5,17c <strlen+0x28>
 162:	00150793          	addi	a5,a0,1
 166:	86be                	mv	a3,a5
 168:	0785                	addi	a5,a5,1
 16a:	fff7c703          	lbu	a4,-1(a5)
 16e:	ff65                	bnez	a4,166 <strlen+0x12>
 170:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
 174:	60a2                	ld	ra,8(sp)
 176:	6402                	ld	s0,0(sp)
 178:	0141                	addi	sp,sp,16
 17a:	8082                	ret
  for (n = 0; s[n]; n++)
 17c:	4501                	li	a0,0
 17e:	bfdd                	j	174 <strlen+0x20>

0000000000000180 <memset>:

void *
memset(void *dst, int c, uint n)
{
 180:	1141                	addi	sp,sp,-16
 182:	e406                	sd	ra,8(sp)
 184:	e022                	sd	s0,0(sp)
 186:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 188:	ca19                	beqz	a2,19e <memset+0x1e>
 18a:	87aa                	mv	a5,a0
 18c:	1602                	slli	a2,a2,0x20
 18e:	9201                	srli	a2,a2,0x20
 190:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 194:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 198:	0785                	addi	a5,a5,1
 19a:	fee79de3          	bne	a5,a4,194 <memset+0x14>
  }
  return dst;
}
 19e:	60a2                	ld	ra,8(sp)
 1a0:	6402                	ld	s0,0(sp)
 1a2:	0141                	addi	sp,sp,16
 1a4:	8082                	ret

00000000000001a6 <strchr>:

char *
strchr(const char *s, char c)
{
 1a6:	1141                	addi	sp,sp,-16
 1a8:	e406                	sd	ra,8(sp)
 1aa:	e022                	sd	s0,0(sp)
 1ac:	0800                	addi	s0,sp,16
  for (; *s; s++)
 1ae:	00054783          	lbu	a5,0(a0)
 1b2:	c799                	beqz	a5,1c0 <strchr+0x1a>
    if (*s == c)
 1b4:	00f58763          	beq	a1,a5,1c2 <strchr+0x1c>
  for (; *s; s++)
 1b8:	0505                	addi	a0,a0,1
 1ba:	00054783          	lbu	a5,0(a0)
 1be:	fbfd                	bnez	a5,1b4 <strchr+0xe>
      return (char *)s;
  return 0;
 1c0:	4501                	li	a0,0
}
 1c2:	60a2                	ld	ra,8(sp)
 1c4:	6402                	ld	s0,0(sp)
 1c6:	0141                	addi	sp,sp,16
 1c8:	8082                	ret

00000000000001ca <gets>:

char *
gets(char *buf, int max)
{
 1ca:	711d                	addi	sp,sp,-96
 1cc:	ec86                	sd	ra,88(sp)
 1ce:	e8a2                	sd	s0,80(sp)
 1d0:	e4a6                	sd	s1,72(sp)
 1d2:	e0ca                	sd	s2,64(sp)
 1d4:	fc4e                	sd	s3,56(sp)
 1d6:	f852                	sd	s4,48(sp)
 1d8:	f456                	sd	s5,40(sp)
 1da:	f05a                	sd	s6,32(sp)
 1dc:	ec5e                	sd	s7,24(sp)
 1de:	e862                	sd	s8,16(sp)
 1e0:	1080                	addi	s0,sp,96
 1e2:	8baa                	mv	s7,a0
 1e4:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 1e6:	892a                	mv	s2,a0
 1e8:	4481                	li	s1,0
    cc = read(0, &c, 1);
 1ea:	faf40b13          	addi	s6,s0,-81
 1ee:	4a85                	li	s5,1
  for (i = 0; i + 1 < max;) {
 1f0:	8c26                	mv	s8,s1
 1f2:	0014899b          	addiw	s3,s1,1
 1f6:	84ce                	mv	s1,s3
 1f8:	0349d863          	bge	s3,s4,228 <gets+0x5e>
    cc = read(0, &c, 1);
 1fc:	8656                	mv	a2,s5
 1fe:	85da                	mv	a1,s6
 200:	4501                	li	a0,0
 202:	1c0000ef          	jal	3c2 <read>
    if (cc < 1)
 206:	02a05163          	blez	a0,228 <gets+0x5e>
      break;
    buf[i++] = c;
 20a:	faf44783          	lbu	a5,-81(s0)
 20e:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 212:	0905                	addi	s2,s2,1
 214:	ff678713          	addi	a4,a5,-10
 218:	00173713          	seqz	a4,a4
 21c:	17cd                	addi	a5,a5,-13
 21e:	0017b793          	seqz	a5,a5
 222:	8fd9                	or	a5,a5,a4
 224:	d7f1                	beqz	a5,1f0 <gets+0x26>
    buf[i++] = c;
 226:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
 228:	9c5e                	add	s8,s8,s7
 22a:	000c0023          	sb	zero,0(s8)
  return buf;
}
 22e:	855e                	mv	a0,s7
 230:	60e6                	ld	ra,88(sp)
 232:	6446                	ld	s0,80(sp)
 234:	64a6                	ld	s1,72(sp)
 236:	6906                	ld	s2,64(sp)
 238:	79e2                	ld	s3,56(sp)
 23a:	7a42                	ld	s4,48(sp)
 23c:	7aa2                	ld	s5,40(sp)
 23e:	7b02                	ld	s6,32(sp)
 240:	6be2                	ld	s7,24(sp)
 242:	6c42                	ld	s8,16(sp)
 244:	6125                	addi	sp,sp,96
 246:	8082                	ret

0000000000000248 <stat>:

int
stat(const char *n, struct stat *st)
{
 248:	1101                	addi	sp,sp,-32
 24a:	ec06                	sd	ra,24(sp)
 24c:	e822                	sd	s0,16(sp)
 24e:	e04a                	sd	s2,0(sp)
 250:	1000                	addi	s0,sp,32
 252:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 254:	4581                	li	a1,0
 256:	194000ef          	jal	3ea <open>
  if (fd < 0)
 25a:	02054263          	bltz	a0,27e <stat+0x36>
 25e:	e426                	sd	s1,8(sp)
 260:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 262:	85ca                	mv	a1,s2
 264:	19e000ef          	jal	402 <fstat>
 268:	892a                	mv	s2,a0
  close(fd);
 26a:	8526                	mv	a0,s1
 26c:	166000ef          	jal	3d2 <close>
  return r;
 270:	64a2                	ld	s1,8(sp)
}
 272:	854a                	mv	a0,s2
 274:	60e2                	ld	ra,24(sp)
 276:	6442                	ld	s0,16(sp)
 278:	6902                	ld	s2,0(sp)
 27a:	6105                	addi	sp,sp,32
 27c:	8082                	ret
    return -1;
 27e:	57fd                	li	a5,-1
 280:	893e                	mv	s2,a5
 282:	bfc5                	j	272 <stat+0x2a>

0000000000000284 <atoi>:

int
atoi(const char *s)
{
 284:	1141                	addi	sp,sp,-16
 286:	e406                	sd	ra,8(sp)
 288:	e022                	sd	s0,0(sp)
 28a:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 28c:	00054683          	lbu	a3,0(a0)
 290:	fd06879b          	addiw	a5,a3,-48
 294:	0ff7f793          	zext.b	a5,a5
 298:	4625                	li	a2,9
 29a:	02f66963          	bltu	a2,a5,2cc <atoi+0x48>
 29e:	872a                	mv	a4,a0
  n = 0;
 2a0:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 2a2:	0705                	addi	a4,a4,1
 2a4:	0025179b          	slliw	a5,a0,0x2
 2a8:	9fa9                	addw	a5,a5,a0
 2aa:	0017979b          	slliw	a5,a5,0x1
 2ae:	9fb5                	addw	a5,a5,a3
 2b0:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 2b4:	00074683          	lbu	a3,0(a4)
 2b8:	fd06879b          	addiw	a5,a3,-48
 2bc:	0ff7f793          	zext.b	a5,a5
 2c0:	fef671e3          	bgeu	a2,a5,2a2 <atoi+0x1e>
  return n;
}
 2c4:	60a2                	ld	ra,8(sp)
 2c6:	6402                	ld	s0,0(sp)
 2c8:	0141                	addi	sp,sp,16
 2ca:	8082                	ret
  n = 0;
 2cc:	4501                	li	a0,0
 2ce:	bfdd                	j	2c4 <atoi+0x40>

00000000000002d0 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 2d0:	1141                	addi	sp,sp,-16
 2d2:	e406                	sd	ra,8(sp)
 2d4:	e022                	sd	s0,0(sp)
 2d6:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 2d8:	02b57563          	bgeu	a0,a1,302 <memmove+0x32>
    while (n-- > 0)
 2dc:	00c05f63          	blez	a2,2fa <memmove+0x2a>
 2e0:	1602                	slli	a2,a2,0x20
 2e2:	9201                	srli	a2,a2,0x20
 2e4:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 2e8:	872a                	mv	a4,a0
      *dst++ = *src++;
 2ea:	0585                	addi	a1,a1,1
 2ec:	0705                	addi	a4,a4,1
 2ee:	fff5c683          	lbu	a3,-1(a1)
 2f2:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 2f6:	fee79ae3          	bne	a5,a4,2ea <memmove+0x1a>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 2fa:	60a2                	ld	ra,8(sp)
 2fc:	6402                	ld	s0,0(sp)
 2fe:	0141                	addi	sp,sp,16
 300:	8082                	ret
    while (n-- > 0)
 302:	fec05ce3          	blez	a2,2fa <memmove+0x2a>
    dst += n;
 306:	00c50733          	add	a4,a0,a2
    src += n;
 30a:	95b2                	add	a1,a1,a2
 30c:	fff6079b          	addiw	a5,a2,-1
 310:	1782                	slli	a5,a5,0x20
 312:	9381                	srli	a5,a5,0x20
 314:	fff7c793          	not	a5,a5
 318:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 31a:	15fd                	addi	a1,a1,-1
 31c:	177d                	addi	a4,a4,-1
 31e:	0005c683          	lbu	a3,0(a1)
 322:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 326:	fef71ae3          	bne	a4,a5,31a <memmove+0x4a>
 32a:	bfc1                	j	2fa <memmove+0x2a>

000000000000032c <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 32c:	1141                	addi	sp,sp,-16
 32e:	e406                	sd	ra,8(sp)
 330:	e022                	sd	s0,0(sp)
 332:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 334:	ce19                	beqz	a2,352 <memcmp+0x26>
 336:	1602                	slli	a2,a2,0x20
 338:	9201                	srli	a2,a2,0x20
 33a:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
 33e:	00054783          	lbu	a5,0(a0)
 342:	0005c703          	lbu	a4,0(a1)
 346:	00e79b63          	bne	a5,a4,35c <memcmp+0x30>
      return *p1 - *p2;
    }
    p1++;
 34a:	0505                	addi	a0,a0,1
    p2++;
 34c:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 34e:	fed518e3          	bne	a0,a3,33e <memcmp+0x12>
  }
  return 0;
 352:	4501                	li	a0,0
}
 354:	60a2                	ld	ra,8(sp)
 356:	6402                	ld	s0,0(sp)
 358:	0141                	addi	sp,sp,16
 35a:	8082                	ret
      return *p1 - *p2;
 35c:	40e7853b          	subw	a0,a5,a4
 360:	bfd5                	j	354 <memcmp+0x28>

0000000000000362 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 362:	1141                	addi	sp,sp,-16
 364:	e406                	sd	ra,8(sp)
 366:	e022                	sd	s0,0(sp)
 368:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 36a:	f67ff0ef          	jal	2d0 <memmove>
}
 36e:	60a2                	ld	ra,8(sp)
 370:	6402                	ld	s0,0(sp)
 372:	0141                	addi	sp,sp,16
 374:	8082                	ret

0000000000000376 <sbrk>:

char *
sbrk(int n)
{
 376:	1141                	addi	sp,sp,-16
 378:	e406                	sd	ra,8(sp)
 37a:	e022                	sd	s0,0(sp)
 37c:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 37e:	4585                	li	a1,1
 380:	0b2000ef          	jal	432 <sys_sbrk>
}
 384:	60a2                	ld	ra,8(sp)
 386:	6402                	ld	s0,0(sp)
 388:	0141                	addi	sp,sp,16
 38a:	8082                	ret

000000000000038c <sbrklazy>:

char *
sbrklazy(int n)
{
 38c:	1141                	addi	sp,sp,-16
 38e:	e406                	sd	ra,8(sp)
 390:	e022                	sd	s0,0(sp)
 392:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 394:	4589                	li	a1,2
 396:	09c000ef          	jal	432 <sys_sbrk>
}
 39a:	60a2                	ld	ra,8(sp)
 39c:	6402                	ld	s0,0(sp)
 39e:	0141                	addi	sp,sp,16
 3a0:	8082                	ret

00000000000003a2 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 3a2:	4885                	li	a7,1
 ecall
 3a4:	00000073          	ecall
 ret
 3a8:	8082                	ret

00000000000003aa <exit>:
.global exit
exit:
 li a7, SYS_exit
 3aa:	4889                	li	a7,2
 ecall
 3ac:	00000073          	ecall
 ret
 3b0:	8082                	ret

00000000000003b2 <wait>:
.global wait
wait:
 li a7, SYS_wait
 3b2:	488d                	li	a7,3
 ecall
 3b4:	00000073          	ecall
 ret
 3b8:	8082                	ret

00000000000003ba <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 3ba:	4891                	li	a7,4
 ecall
 3bc:	00000073          	ecall
 ret
 3c0:	8082                	ret

00000000000003c2 <read>:
.global read
read:
 li a7, SYS_read
 3c2:	4895                	li	a7,5
 ecall
 3c4:	00000073          	ecall
 ret
 3c8:	8082                	ret

00000000000003ca <write>:
.global write
write:
 li a7, SYS_write
 3ca:	48c1                	li	a7,16
 ecall
 3cc:	00000073          	ecall
 ret
 3d0:	8082                	ret

00000000000003d2 <close>:
.global close
close:
 li a7, SYS_close
 3d2:	48d5                	li	a7,21
 ecall
 3d4:	00000073          	ecall
 ret
 3d8:	8082                	ret

00000000000003da <kill>:
.global kill
kill:
 li a7, SYS_kill
 3da:	4899                	li	a7,6
 ecall
 3dc:	00000073          	ecall
 ret
 3e0:	8082                	ret

00000000000003e2 <exec>:
.global exec
exec:
 li a7, SYS_exec
 3e2:	489d                	li	a7,7
 ecall
 3e4:	00000073          	ecall
 ret
 3e8:	8082                	ret

00000000000003ea <open>:
.global open
open:
 li a7, SYS_open
 3ea:	48bd                	li	a7,15
 ecall
 3ec:	00000073          	ecall
 ret
 3f0:	8082                	ret

00000000000003f2 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 3f2:	48c5                	li	a7,17
 ecall
 3f4:	00000073          	ecall
 ret
 3f8:	8082                	ret

00000000000003fa <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 3fa:	48c9                	li	a7,18
 ecall
 3fc:	00000073          	ecall
 ret
 400:	8082                	ret

0000000000000402 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 402:	48a1                	li	a7,8
 ecall
 404:	00000073          	ecall
 ret
 408:	8082                	ret

000000000000040a <link>:
.global link
link:
 li a7, SYS_link
 40a:	48cd                	li	a7,19
 ecall
 40c:	00000073          	ecall
 ret
 410:	8082                	ret

0000000000000412 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 412:	48d1                	li	a7,20
 ecall
 414:	00000073          	ecall
 ret
 418:	8082                	ret

000000000000041a <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 41a:	48a5                	li	a7,9
 ecall
 41c:	00000073          	ecall
 ret
 420:	8082                	ret

0000000000000422 <dup>:
.global dup
dup:
 li a7, SYS_dup
 422:	48a9                	li	a7,10
 ecall
 424:	00000073          	ecall
 ret
 428:	8082                	ret

000000000000042a <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 42a:	48ad                	li	a7,11
 ecall
 42c:	00000073          	ecall
 ret
 430:	8082                	ret

0000000000000432 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 432:	48b1                	li	a7,12
 ecall
 434:	00000073          	ecall
 ret
 438:	8082                	ret

000000000000043a <pause>:
.global pause
pause:
 li a7, SYS_pause
 43a:	48b5                	li	a7,13
 ecall
 43c:	00000073          	ecall
 ret
 440:	8082                	ret

0000000000000442 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 442:	48b9                	li	a7,14
 ecall
 444:	00000073          	ecall
 ret
 448:	8082                	ret

000000000000044a <sync>:
.global sync
sync:
 li a7, SYS_sync
 44a:	48d9                	li	a7,22
 ecall
 44c:	00000073          	ecall
 ret
 450:	8082                	ret

0000000000000452 <trace>:
.global trace
trace:
 li a7, SYS_trace
 452:	48e9                	li	a7,26
 ecall
 454:	00000073          	ecall
 ret
 458:	8082                	ret

000000000000045a <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 45a:	48e1                	li	a7,24
 ecall
 45c:	00000073          	ecall
 ret
 460:	8082                	ret

0000000000000462 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 462:	48e5                	li	a7,25
 ecall
 464:	00000073          	ecall
 ret
 468:	8082                	ret

000000000000046a <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 46a:	48dd                	li	a7,23
 ecall
 46c:	00000073          	ecall
 ret
 470:	8082                	ret

0000000000000472 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 472:	1101                	addi	sp,sp,-32
 474:	ec06                	sd	ra,24(sp)
 476:	e822                	sd	s0,16(sp)
 478:	1000                	addi	s0,sp,32
 47a:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 47e:	4605                	li	a2,1
 480:	fef40593          	addi	a1,s0,-17
 484:	f47ff0ef          	jal	3ca <write>
}
 488:	60e2                	ld	ra,24(sp)
 48a:	6442                	ld	s0,16(sp)
 48c:	6105                	addi	sp,sp,32
 48e:	8082                	ret

0000000000000490 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 490:	715d                	addi	sp,sp,-80
 492:	e486                	sd	ra,72(sp)
 494:	e0a2                	sd	s0,64(sp)
 496:	f84a                	sd	s2,48(sp)
 498:	f44e                	sd	s3,40(sp)
 49a:	0880                	addi	s0,sp,80
 49c:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 49e:	00d036b3          	snez	a3,a3
 4a2:	03f5d793          	srli	a5,a1,0x3f
 4a6:	8efd                	and	a3,a3,a5
  neg = 0;
 4a8:	4301                	li	t1,0
  if (sgn && xx < 0) {
 4aa:	c681                	beqz	a3,4b2 <printint+0x22>
    neg = 1;
    x = -xx;
 4ac:	40b005b3          	neg	a1,a1
    neg = 1;
 4b0:	4305                	li	t1,1
  } else {
    x = xx;
  }

  i = 0;
 4b2:	fb840993          	addi	s3,s0,-72
  neg = 0;
 4b6:	86ce                	mv	a3,s3
  i = 0;
 4b8:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
 4ba:	00000817          	auipc	a6,0x0
 4be:	5de80813          	addi	a6,a6,1502 # a98 <digits>
 4c2:	88ba                	mv	a7,a4
 4c4:	0017051b          	addiw	a0,a4,1
 4c8:	872a                	mv	a4,a0
 4ca:	02c5f7b3          	remu	a5,a1,a2
 4ce:	97c2                	add	a5,a5,a6
 4d0:	0007c783          	lbu	a5,0(a5)
 4d4:	00f68023          	sb	a5,0(a3)
  } while ((x /= base) != 0);
 4d8:	87ae                	mv	a5,a1
 4da:	02c5d5b3          	divu	a1,a1,a2
 4de:	0685                	addi	a3,a3,1
 4e0:	fec7f1e3          	bgeu	a5,a2,4c2 <printint+0x32>
  if (neg)
 4e4:	00030b63          	beqz	t1,4fa <printint+0x6a>
    buf[i++] = '-';
 4e8:	fd040793          	addi	a5,s0,-48
 4ec:	953e                	add	a0,a0,a5
 4ee:	02d00793          	li	a5,45
 4f2:	fef50423          	sb	a5,-24(a0)
 4f6:	0028871b          	addiw	a4,a7,2

  while (--i >= 0)
 4fa:	02e05563          	blez	a4,524 <printint+0x94>
 4fe:	fc26                	sd	s1,56(sp)
 500:	377d                	addiw	a4,a4,-1
 502:	00e984b3          	add	s1,s3,a4
 506:	19fd                	addi	s3,s3,-1
 508:	99ba                	add	s3,s3,a4
 50a:	1702                	slli	a4,a4,0x20
 50c:	9301                	srli	a4,a4,0x20
 50e:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 512:	0004c583          	lbu	a1,0(s1)
 516:	854a                	mv	a0,s2
 518:	f5bff0ef          	jal	472 <putc>
  while (--i >= 0)
 51c:	14fd                	addi	s1,s1,-1
 51e:	ff349ae3          	bne	s1,s3,512 <printint+0x82>
 522:	74e2                	ld	s1,56(sp)
}
 524:	60a6                	ld	ra,72(sp)
 526:	6406                	ld	s0,64(sp)
 528:	7942                	ld	s2,48(sp)
 52a:	79a2                	ld	s3,40(sp)
 52c:	6161                	addi	sp,sp,80
 52e:	8082                	ret

0000000000000530 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 530:	711d                	addi	sp,sp,-96
 532:	ec86                	sd	ra,88(sp)
 534:	e8a2                	sd	s0,80(sp)
 536:	e4a6                	sd	s1,72(sp)
 538:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 53a:	0005c483          	lbu	s1,0(a1)
 53e:	2a048063          	beqz	s1,7de <vprintf+0x2ae>
 542:	e0ca                	sd	s2,64(sp)
 544:	fc4e                	sd	s3,56(sp)
 546:	f852                	sd	s4,48(sp)
 548:	f456                	sd	s5,40(sp)
 54a:	f05a                	sd	s6,32(sp)
 54c:	ec5e                	sd	s7,24(sp)
 54e:	e862                	sd	s8,16(sp)
 550:	8b2a                	mv	s6,a0
 552:	8a2e                	mv	s4,a1
 554:	8bb2                	mv	s7,a2
  state = 0;
 556:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 558:	4901                	li	s2,0
 55a:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 55c:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 560:	06400c13          	li	s8,100
 564:	a00d                	j	586 <vprintf+0x56>
        putc(fd, c0);
 566:	85a6                	mv	a1,s1
 568:	855a                	mv	a0,s6
 56a:	f09ff0ef          	jal	472 <putc>
 56e:	a019                	j	574 <vprintf+0x44>
    } else if (state == '%') {
 570:	03598363          	beq	s3,s5,596 <vprintf+0x66>
  for (i = 0; fmt[i]; i++) {
 574:	0019079b          	addiw	a5,s2,1
 578:	893e                	mv	s2,a5
 57a:	873e                	mv	a4,a5
 57c:	97d2                	add	a5,a5,s4
 57e:	0007c483          	lbu	s1,0(a5)
 582:	24048763          	beqz	s1,7d0 <vprintf+0x2a0>
    c0 = fmt[i] & 0xff;
 586:	0004879b          	sext.w	a5,s1
    if (state == 0) {
 58a:	fe0993e3          	bnez	s3,570 <vprintf+0x40>
      if (c0 == '%') {
 58e:	fd579ce3          	bne	a5,s5,566 <vprintf+0x36>
        state = '%';
 592:	89be                	mv	s3,a5
 594:	b7c5                	j	574 <vprintf+0x44>
        c1 = fmt[i + 1] & 0xff;
 596:	00ea06b3          	add	a3,s4,a4
 59a:	0016c603          	lbu	a2,1(a3)
      if (c1)
 59e:	24060563          	beqz	a2,7e8 <vprintf+0x2b8>
      if (c0 == 'd') {
 5a2:	0b878763          	beq	a5,s8,650 <vprintf+0x120>
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 5a6:	f9478693          	addi	a3,a5,-108
 5aa:	0016b693          	seqz	a3,a3
 5ae:	f9c60593          	addi	a1,a2,-100
 5b2:	0015b593          	seqz	a1,a1
 5b6:	8df5                	and	a1,a1,a3
 5b8:	e9c5                	bnez	a1,668 <vprintf+0x138>
        c2 = fmt[i + 2] & 0xff;
 5ba:	9752                	add	a4,a4,s4
 5bc:	00274503          	lbu	a0,2(a4)
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 5c0:	f9460713          	addi	a4,a2,-108
 5c4:	00173713          	seqz	a4,a4
 5c8:	8f75                	and	a4,a4,a3
 5ca:	f9c50593          	addi	a1,a0,-100
 5ce:	0015b593          	seqz	a1,a1
 5d2:	8df9                	and	a1,a1,a4
 5d4:	e5dd                	bnez	a1,682 <vprintf+0x152>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 5d6:	07500593          	li	a1,117
 5da:	0cb78163          	beq	a5,a1,69c <vprintf+0x16c>
        printint(fd, va_arg(ap, uint32), 10, 0);
      } else if (c0 == 'l' && c1 == 'u') {
 5de:	f8b60593          	addi	a1,a2,-117
 5e2:	0015b593          	seqz	a1,a1
 5e6:	8df5                	and	a1,a1,a3
 5e8:	e5f1                	bnez	a1,6b4 <vprintf+0x184>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 5ea:	f8b50593          	addi	a1,a0,-117
 5ee:	0015b593          	seqz	a1,a1
 5f2:	8df9                	and	a1,a1,a4
 5f4:	ede9                	bnez	a1,6ce <vprintf+0x19e>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 5f6:	07800593          	li	a1,120
 5fa:	0eb78763          	beq	a5,a1,6e8 <vprintf+0x1b8>
        printint(fd, va_arg(ap, uint32), 16, 0);
      } else if (c0 == 'l' && c1 == 'x') {
 5fe:	f8860613          	addi	a2,a2,-120
 602:	00163613          	seqz	a2,a2
 606:	8ef1                	and	a3,a3,a2
 608:	0e069c63          	bnez	a3,700 <vprintf+0x1d0>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 60c:	f8850513          	addi	a0,a0,-120
 610:	00153513          	seqz	a0,a0
 614:	8f69                	and	a4,a4,a0
 616:	10071263          	bnez	a4,71a <vprintf+0x1ea>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 61a:	07000713          	li	a4,112
 61e:	10e78a63          	beq	a5,a4,732 <vprintf+0x202>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 622:	06300713          	li	a4,99
 626:	14e78a63          	beq	a5,a4,77a <vprintf+0x24a>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 62a:	07300713          	li	a4,115
 62e:	16e78063          	beq	a5,a4,78e <vprintf+0x25e>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 632:	02500713          	li	a4,37
 636:	18e78863          	beq	a5,a4,7c6 <vprintf+0x296>
        putc(fd, '%');
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
 63a:	02500593          	li	a1,37
 63e:	855a                	mv	a0,s6
 640:	e33ff0ef          	jal	472 <putc>
        putc(fd, c0);
 644:	85a6                	mv	a1,s1
 646:	855a                	mv	a0,s6
 648:	e2bff0ef          	jal	472 <putc>
      }

      state = 0;
 64c:	4981                	li	s3,0
 64e:	b71d                	j	574 <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
 650:	008b8493          	addi	s1,s7,8
 654:	4685                	li	a3,1
 656:	4629                	li	a2,10
 658:	000ba583          	lw	a1,0(s7)
 65c:	855a                	mv	a0,s6
 65e:	e33ff0ef          	jal	490 <printint>
 662:	8ba6                	mv	s7,s1
      state = 0;
 664:	4981                	li	s3,0
 666:	b739                	j	574 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 1);
 668:	008b8493          	addi	s1,s7,8
 66c:	4685                	li	a3,1
 66e:	4629                	li	a2,10
 670:	000bb583          	ld	a1,0(s7)
 674:	855a                	mv	a0,s6
 676:	e1bff0ef          	jal	490 <printint>
        i += 1;
 67a:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 67c:	8ba6                	mv	s7,s1
      state = 0;
 67e:	4981                	li	s3,0
 680:	bdd5                	j	574 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 1);
 682:	008b8493          	addi	s1,s7,8
 686:	4685                	li	a3,1
 688:	4629                	li	a2,10
 68a:	000bb583          	ld	a1,0(s7)
 68e:	855a                	mv	a0,s6
 690:	e01ff0ef          	jal	490 <printint>
        i += 2;
 694:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 696:	8ba6                	mv	s7,s1
      state = 0;
 698:	4981                	li	s3,0
        i += 2;
 69a:	bde9                	j	574 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
 69c:	008b8493          	addi	s1,s7,8
 6a0:	4681                	li	a3,0
 6a2:	4629                	li	a2,10
 6a4:	000be583          	lwu	a1,0(s7)
 6a8:	855a                	mv	a0,s6
 6aa:	de7ff0ef          	jal	490 <printint>
 6ae:	8ba6                	mv	s7,s1
      state = 0;
 6b0:	4981                	li	s3,0
 6b2:	b5c9                	j	574 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6b4:	008b8493          	addi	s1,s7,8
 6b8:	4681                	li	a3,0
 6ba:	4629                	li	a2,10
 6bc:	000bb583          	ld	a1,0(s7)
 6c0:	855a                	mv	a0,s6
 6c2:	dcfff0ef          	jal	490 <printint>
        i += 1;
 6c6:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 6c8:	8ba6                	mv	s7,s1
      state = 0;
 6ca:	4981                	li	s3,0
 6cc:	b565                	j	574 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 6ce:	008b8493          	addi	s1,s7,8
 6d2:	4681                	li	a3,0
 6d4:	4629                	li	a2,10
 6d6:	000bb583          	ld	a1,0(s7)
 6da:	855a                	mv	a0,s6
 6dc:	db5ff0ef          	jal	490 <printint>
        i += 2;
 6e0:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 6e2:	8ba6                	mv	s7,s1
      state = 0;
 6e4:	4981                	li	s3,0
        i += 2;
 6e6:	b579                	j	574 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
 6e8:	008b8493          	addi	s1,s7,8
 6ec:	4681                	li	a3,0
 6ee:	4641                	li	a2,16
 6f0:	000be583          	lwu	a1,0(s7)
 6f4:	855a                	mv	a0,s6
 6f6:	d9bff0ef          	jal	490 <printint>
 6fa:	8ba6                	mv	s7,s1
      state = 0;
 6fc:	4981                	li	s3,0
 6fe:	bd9d                	j	574 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 700:	008b8493          	addi	s1,s7,8
 704:	4681                	li	a3,0
 706:	4641                	li	a2,16
 708:	000bb583          	ld	a1,0(s7)
 70c:	855a                	mv	a0,s6
 70e:	d83ff0ef          	jal	490 <printint>
        i += 1;
 712:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 714:	8ba6                	mv	s7,s1
      state = 0;
 716:	4981                	li	s3,0
 718:	bdb1                	j	574 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 71a:	008b8493          	addi	s1,s7,8
 71e:	4641                	li	a2,16
 720:	000bb583          	ld	a1,0(s7)
 724:	855a                	mv	a0,s6
 726:	d6bff0ef          	jal	490 <printint>
        i += 2;
 72a:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 72c:	8ba6                	mv	s7,s1
      state = 0;
 72e:	4981                	li	s3,0
        i += 2;
 730:	b591                	j	574 <vprintf+0x44>
 732:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
 734:	008b8793          	addi	a5,s7,8
 738:	8cbe                	mv	s9,a5
 73a:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 73e:	03000593          	li	a1,48
 742:	855a                	mv	a0,s6
 744:	d2fff0ef          	jal	472 <putc>
  putc(fd, 'x');
 748:	07800593          	li	a1,120
 74c:	855a                	mv	a0,s6
 74e:	d25ff0ef          	jal	472 <putc>
 752:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 754:	00000b97          	auipc	s7,0x0
 758:	344b8b93          	addi	s7,s7,836 # a98 <digits>
 75c:	03c9d793          	srli	a5,s3,0x3c
 760:	97de                	add	a5,a5,s7
 762:	0007c583          	lbu	a1,0(a5)
 766:	855a                	mv	a0,s6
 768:	d0bff0ef          	jal	472 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 76c:	0992                	slli	s3,s3,0x4
 76e:	34fd                	addiw	s1,s1,-1
 770:	f4f5                	bnez	s1,75c <vprintf+0x22c>
        printptr(fd, va_arg(ap, uint64));
 772:	8be6                	mv	s7,s9
      state = 0;
 774:	4981                	li	s3,0
 776:	6ca2                	ld	s9,8(sp)
 778:	bbf5                	j	574 <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
 77a:	008b8493          	addi	s1,s7,8
 77e:	000bc583          	lbu	a1,0(s7)
 782:	855a                	mv	a0,s6
 784:	cefff0ef          	jal	472 <putc>
 788:	8ba6                	mv	s7,s1
      state = 0;
 78a:	4981                	li	s3,0
 78c:	b3e5                	j	574 <vprintf+0x44>
        if ((s = va_arg(ap, char *)) == 0)
 78e:	008b8993          	addi	s3,s7,8
 792:	000bb483          	ld	s1,0(s7)
 796:	cc91                	beqz	s1,7b2 <vprintf+0x282>
        for (; *s; s++)
 798:	0004c583          	lbu	a1,0(s1)
 79c:	c195                	beqz	a1,7c0 <vprintf+0x290>
          putc(fd, *s);
 79e:	855a                	mv	a0,s6
 7a0:	cd3ff0ef          	jal	472 <putc>
        for (; *s; s++)
 7a4:	0485                	addi	s1,s1,1
 7a6:	0004c583          	lbu	a1,0(s1)
 7aa:	f9f5                	bnez	a1,79e <vprintf+0x26e>
        if ((s = va_arg(ap, char *)) == 0)
 7ac:	8bce                	mv	s7,s3
      state = 0;
 7ae:	4981                	li	s3,0
 7b0:	b3d1                	j	574 <vprintf+0x44>
          s = "(null)";
 7b2:	00000497          	auipc	s1,0x0
 7b6:	2c648493          	addi	s1,s1,710 # a78 <malloc+0x194>
        for (; *s; s++)
 7ba:	02800593          	li	a1,40
 7be:	b7c5                	j	79e <vprintf+0x26e>
        if ((s = va_arg(ap, char *)) == 0)
 7c0:	8bce                	mv	s7,s3
      state = 0;
 7c2:	4981                	li	s3,0
 7c4:	bb45                	j	574 <vprintf+0x44>
        putc(fd, '%');
 7c6:	85be                	mv	a1,a5
 7c8:	855a                	mv	a0,s6
 7ca:	ca9ff0ef          	jal	472 <putc>
 7ce:	bdbd                	j	64c <vprintf+0x11c>
 7d0:	6906                	ld	s2,64(sp)
 7d2:	79e2                	ld	s3,56(sp)
 7d4:	7a42                	ld	s4,48(sp)
 7d6:	7aa2                	ld	s5,40(sp)
 7d8:	7b02                	ld	s6,32(sp)
 7da:	6be2                	ld	s7,24(sp)
 7dc:	6c42                	ld	s8,16(sp)
    }
  }
}
 7de:	60e6                	ld	ra,88(sp)
 7e0:	6446                	ld	s0,80(sp)
 7e2:	64a6                	ld	s1,72(sp)
 7e4:	6125                	addi	sp,sp,96
 7e6:	8082                	ret
      if (c0 == 'd') {
 7e8:	06400713          	li	a4,100
 7ec:	e6e782e3          	beq	a5,a4,650 <vprintf+0x120>
      } else if (c0 == 'l' && c1 == 'd') {
 7f0:	f9478693          	addi	a3,a5,-108
 7f4:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
 7f8:	8532                	mv	a0,a2
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 7fa:	4701                	li	a4,0
 7fc:	bbe9                	j	5d6 <vprintf+0xa6>

00000000000007fe <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 7fe:	715d                	addi	sp,sp,-80
 800:	ec06                	sd	ra,24(sp)
 802:	e822                	sd	s0,16(sp)
 804:	1000                	addi	s0,sp,32
 806:	e010                	sd	a2,0(s0)
 808:	e414                	sd	a3,8(s0)
 80a:	e818                	sd	a4,16(s0)
 80c:	ec1c                	sd	a5,24(s0)
 80e:	03043023          	sd	a6,32(s0)
 812:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 816:	8622                	mv	a2,s0
 818:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 81c:	d15ff0ef          	jal	530 <vprintf>
}
 820:	60e2                	ld	ra,24(sp)
 822:	6442                	ld	s0,16(sp)
 824:	6161                	addi	sp,sp,80
 826:	8082                	ret

0000000000000828 <printf>:

void
printf(const char *fmt, ...)
{
 828:	711d                	addi	sp,sp,-96
 82a:	ec06                	sd	ra,24(sp)
 82c:	e822                	sd	s0,16(sp)
 82e:	1000                	addi	s0,sp,32
 830:	e40c                	sd	a1,8(s0)
 832:	e810                	sd	a2,16(s0)
 834:	ec14                	sd	a3,24(s0)
 836:	f018                	sd	a4,32(s0)
 838:	f41c                	sd	a5,40(s0)
 83a:	03043823          	sd	a6,48(s0)
 83e:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 842:	00840613          	addi	a2,s0,8
 846:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 84a:	85aa                	mv	a1,a0
 84c:	4505                	li	a0,1
 84e:	ce3ff0ef          	jal	530 <vprintf>
}
 852:	60e2                	ld	ra,24(sp)
 854:	6442                	ld	s0,16(sp)
 856:	6125                	addi	sp,sp,96
 858:	8082                	ret

000000000000085a <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 85a:	1141                	addi	sp,sp,-16
 85c:	e406                	sd	ra,8(sp)
 85e:	e022                	sd	s0,0(sp)
 860:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 862:	ff050713          	addi	a4,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 866:	00000797          	auipc	a5,0x0
 86a:	79a7b783          	ld	a5,1946(a5) # 1000 <freep>
 86e:	a095                	j	8d2 <free+0x78>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
 870:	ff852583          	lw	a1,-8(a0)
 874:	6390                	ld	a2,0(a5)
 876:	02059813          	slli	a6,a1,0x20
 87a:	01c85693          	srli	a3,a6,0x1c
 87e:	96ba                	add	a3,a3,a4
 880:	02d60563          	beq	a2,a3,8aa <free+0x50>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 884:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
 888:	4790                	lw	a2,8(a5)
 88a:	02061593          	slli	a1,a2,0x20
 88e:	01c5d693          	srli	a3,a1,0x1c
 892:	96be                	add	a3,a3,a5
 894:	02d70263          	beq	a4,a3,8b8 <free+0x5e>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 898:	e398                	sd	a4,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 89a:	00000717          	auipc	a4,0x0
 89e:	76f73323          	sd	a5,1894(a4) # 1000 <freep>
}
 8a2:	60a2                	ld	ra,8(sp)
 8a4:	6402                	ld	s0,0(sp)
 8a6:	0141                	addi	sp,sp,16
 8a8:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
 8aa:	4614                	lw	a3,8(a2)
 8ac:	9ead                	addw	a3,a3,a1
 8ae:	fed52c23          	sw	a3,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 8b2:	6394                	ld	a3,0(a5)
 8b4:	6290                	ld	a2,0(a3)
 8b6:	b7f9                	j	884 <free+0x2a>
    p->s.size += bp->s.size;
 8b8:	ff852703          	lw	a4,-8(a0)
 8bc:	9f31                	addw	a4,a4,a2
 8be:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 8c0:	ff053703          	ld	a4,-16(a0)
 8c4:	bfd1                	j	898 <free+0x3e>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8c6:	6394                	ld	a3,0(a5)
 8c8:	00d7e463          	bltu	a5,a3,8d0 <free+0x76>
 8cc:	fad762e3          	bltu	a4,a3,870 <free+0x16>
 8d0:	87b6                	mv	a5,a3
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 8d2:	fee7fae3          	bgeu	a5,a4,8c6 <free+0x6c>
 8d6:	6394                	ld	a3,0(a5)
 8d8:	f8d76ce3          	bltu	a4,a3,870 <free+0x16>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 8dc:	f8d7fae3          	bgeu	a5,a3,870 <free+0x16>
 8e0:	87b6                	mv	a5,a3
 8e2:	bfc5                	j	8d2 <free+0x78>

00000000000008e4 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 8e4:	7139                	addi	sp,sp,-64
 8e6:	fc06                	sd	ra,56(sp)
 8e8:	f822                	sd	s0,48(sp)
 8ea:	f04a                	sd	s2,32(sp)
 8ec:	ec4e                	sd	s3,24(sp)
 8ee:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 8f0:	02051993          	slli	s3,a0,0x20
 8f4:	0209d993          	srli	s3,s3,0x20
 8f8:	09bd                	addi	s3,s3,15
 8fa:	0049d993          	srli	s3,s3,0x4
 8fe:	2985                	addiw	s3,s3,1
 900:	894e                	mv	s2,s3
  if ((prevp = freep) == 0) {
 902:	00000517          	auipc	a0,0x0
 906:	6fe53503          	ld	a0,1790(a0) # 1000 <freep>
 90a:	c905                	beqz	a0,93a <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 90c:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 90e:	4798                	lw	a4,8(a5)
 910:	09377663          	bgeu	a4,s3,99c <malloc+0xb8>
 914:	f426                	sd	s1,40(sp)
 916:	e852                	sd	s4,16(sp)
 918:	e456                	sd	s5,8(sp)
 91a:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 91c:	8a4e                	mv	s4,s3
 91e:	6705                	lui	a4,0x1
 920:	00e9f363          	bgeu	s3,a4,926 <malloc+0x42>
 924:	6a05                	lui	s4,0x1
 926:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 92a:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 92e:	00000497          	auipc	s1,0x0
 932:	6d248493          	addi	s1,s1,1746 # 1000 <freep>
  if (p == SBRK_ERROR)
 936:	5afd                	li	s5,-1
 938:	a83d                	j	976 <malloc+0x92>
 93a:	f426                	sd	s1,40(sp)
 93c:	e852                	sd	s4,16(sp)
 93e:	e456                	sd	s5,8(sp)
 940:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 942:	00000797          	auipc	a5,0x0
 946:	6ce78793          	addi	a5,a5,1742 # 1010 <base>
 94a:	00000717          	auipc	a4,0x0
 94e:	6af73b23          	sd	a5,1718(a4) # 1000 <freep>
 952:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 954:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 958:	b7d1                	j	91c <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
 95a:	6398                	ld	a4,0(a5)
 95c:	e118                	sd	a4,0(a0)
 95e:	a899                	j	9b4 <malloc+0xd0>
  hp->s.size = nu;
 960:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 964:	0541                	addi	a0,a0,16
 966:	ef5ff0ef          	jal	85a <free>
  return freep;
 96a:	6088                	ld	a0,0(s1)
      if ((p = morecore(nunits)) == 0)
 96c:	c125                	beqz	a0,9cc <malloc+0xe8>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 96e:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 970:	4798                	lw	a4,8(a5)
 972:	03277163          	bgeu	a4,s2,994 <malloc+0xb0>
    if (p == freep)
 976:	6098                	ld	a4,0(s1)
 978:	853e                	mv	a0,a5
 97a:	fef71ae3          	bne	a4,a5,96e <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
 97e:	8552                	mv	a0,s4
 980:	9f7ff0ef          	jal	376 <sbrk>
  if (p == SBRK_ERROR)
 984:	fd551ee3          	bne	a0,s5,960 <malloc+0x7c>
        return 0;
 988:	4501                	li	a0,0
 98a:	74a2                	ld	s1,40(sp)
 98c:	6a42                	ld	s4,16(sp)
 98e:	6aa2                	ld	s5,8(sp)
 990:	6b02                	ld	s6,0(sp)
 992:	a03d                	j	9c0 <malloc+0xdc>
 994:	74a2                	ld	s1,40(sp)
 996:	6a42                	ld	s4,16(sp)
 998:	6aa2                	ld	s5,8(sp)
 99a:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 99c:	fae90fe3          	beq	s2,a4,95a <malloc+0x76>
        p->s.size -= nunits;
 9a0:	4137073b          	subw	a4,a4,s3
 9a4:	c798                	sw	a4,8(a5)
        p += p->s.size;
 9a6:	02071693          	slli	a3,a4,0x20
 9aa:	01c6d713          	srli	a4,a3,0x1c
 9ae:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 9b0:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 9b4:	00000717          	auipc	a4,0x0
 9b8:	64a73623          	sd	a0,1612(a4) # 1000 <freep>
      return (void *)(p + 1);
 9bc:	01078513          	addi	a0,a5,16
  }
}
 9c0:	70e2                	ld	ra,56(sp)
 9c2:	7442                	ld	s0,48(sp)
 9c4:	7902                	ld	s2,32(sp)
 9c6:	69e2                	ld	s3,24(sp)
 9c8:	6121                	addi	sp,sp,64
 9ca:	8082                	ret
 9cc:	74a2                	ld	s1,40(sp)
 9ce:	6a42                	ld	s4,16(sp)
 9d0:	6aa2                	ld	s5,8(sp)
 9d2:	6b02                	ld	s6,0(sp)
 9d4:	b7f5                	j	9c0 <malloc+0xdc>
