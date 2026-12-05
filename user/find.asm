
user/_find:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <match>:
#include "kernel/stat.h"
#include "user/user.h"
#include "kernel/fs.h"

// Wildcard matcher
int match(char *pattern, char *string) {
   0:	7179                	addi	sp,sp,-48
   2:	f406                	sd	ra,40(sp)
   4:	f022                	sd	s0,32(sp)
   6:	e84a                	sd	s2,16(sp)
   8:	1800                	addi	s0,sp,48
   a:	892e                	mv	s2,a1
	if (pattern[0] == '\0') return string[0] == '\0';
   c:	00054783          	lbu	a5,0(a0)
  10:	c79d                	beqz	a5,3e <match+0x3e>
  12:	e44e                	sd	s3,8(sp)
  14:	89aa                	mv	s3,a0
	if (pattern[0] == '*') {
  16:	02a00713          	li	a4,42
  1a:	02e78763          	beq	a5,a4,48 <match+0x48>
		for (int i = 0; string[i] != '\0'; i++) {
			if (match(pattern + 1, string + i)) return 1;
		}
		return match(pattern + 1, string);
	}
	if (string[0] != '\0' && (pattern[0] == string[0])) {
  1e:	0005c703          	lbu	a4,0(a1)
  22:	8f99                	sub	a5,a5,a4
  24:	0017b793          	seqz	a5,a5
  28:	00e03733          	snez	a4,a4
  2c:	8ff9                	and	a5,a5,a4
		return match(pattern + 1, string + 1);
	}
	return 0;
  2e:	4501                	li	a0,0
	if (string[0] != '\0' && (pattern[0] == string[0])) {
  30:	e7b9                	bnez	a5,7e <match+0x7e>
  32:	69a2                	ld	s3,8(sp)
}
  34:	70a2                	ld	ra,40(sp)
  36:	7402                	ld	s0,32(sp)
  38:	6942                	ld	s2,16(sp)
  3a:	6145                	addi	sp,sp,48
  3c:	8082                	ret
	if (pattern[0] == '\0') return string[0] == '\0';
  3e:	0005c503          	lbu	a0,0(a1)
  42:	00153513          	seqz	a0,a0
  46:	b7fd                	j	34 <match+0x34>
  48:	ec26                	sd	s1,24(sp)
		for (int i = 0; string[i] != '\0'; i++) {
  4a:	84ae                	mv	s1,a1
  4c:	0005c783          	lbu	a5,0(a1)
  50:	cf99                	beqz	a5,6e <match+0x6e>
  52:	e052                	sd	s4,0(sp)
			if (match(pattern + 1, string + i)) return 1;
  54:	00150793          	addi	a5,a0,1
  58:	8a3e                	mv	s4,a5
  5a:	85a6                	mv	a1,s1
  5c:	8552                	mv	a0,s4
  5e:	fa3ff0ef          	jal	0 <match>
  62:	e50d                	bnez	a0,8c <match+0x8c>
		for (int i = 0; string[i] != '\0'; i++) {
  64:	0485                	addi	s1,s1,1
  66:	0004c783          	lbu	a5,0(s1)
  6a:	fbe5                	bnez	a5,5a <match+0x5a>
  6c:	6a02                	ld	s4,0(sp)
		return match(pattern + 1, string);
  6e:	85ca                	mv	a1,s2
  70:	00198513          	addi	a0,s3,1
  74:	f8dff0ef          	jal	0 <match>
  78:	64e2                	ld	s1,24(sp)
  7a:	69a2                	ld	s3,8(sp)
  7c:	bf65                	j	34 <match+0x34>
		return match(pattern + 1, string + 1);
  7e:	0585                	addi	a1,a1,1
  80:	00198513          	addi	a0,s3,1
  84:	f7dff0ef          	jal	0 <match>
  88:	69a2                	ld	s3,8(sp)
  8a:	b76d                	j	34 <match+0x34>
			if (match(pattern + 1, string + i)) return 1;
  8c:	4505                	li	a0,1
  8e:	64e2                	ld	s1,24(sp)
  90:	69a2                	ld	s3,8(sp)
  92:	6a02                	ld	s4,0(sp)
  94:	b745                	j	34 <match+0x34>

0000000000000096 <find>:

// Recursive find function
int find(char *path, char *pattern, char *type) {
  96:	d7010113          	addi	sp,sp,-656
  9a:	28113423          	sd	ra,648(sp)
  9e:	28813023          	sd	s0,640(sp)
  a2:	27213823          	sd	s2,624(sp)
  a6:	25813023          	sd	s8,576(sp)
  aa:	23913c23          	sd	s9,568(sp)
  ae:	0d00                	addi	s0,sp,656
  b0:	892a                	mv	s2,a0
  b2:	8c2e                	mv	s8,a1
  b4:	8cb2                	mv	s9,a2
	char buf[512], *p;
	int fd;
	struct dirent de;
	struct stat st;

	if ((fd = open(path, 0)) < 0) {
  b6:	4581                	li	a1,0
  b8:	53c000ef          	jal	5f4 <open>
  bc:	12054f63          	bltz	a0,1fa <find+0x164>
  c0:	26913c23          	sd	s1,632(sp)
  c4:	84aa                	mv	s1,a0
		fprintf(2, "find: cannot open %s\n", path);
		return -1;
	}

	if (fstat(fd, &st) < 0) {
  c6:	d7840593          	addi	a1,s0,-648
  ca:	542000ef          	jal	60c <fstat>
  ce:	12054f63          	bltz	a0,20c <find+0x176>
		close(fd);
		return -1;
	}

	if (st.type != T_DIR) {
  d2:	d8041703          	lh	a4,-640(s0)
  d6:	4785                	li	a5,1
  d8:	14f71063          	bne	a4,a5,218 <find+0x182>
		close(fd);
		return -1;
	}

	if (strlen(path) + 1 + DIRSIZ + 1 > sizeof(buf)) {
  dc:	854a                	mv	a0,s2
  de:	280000ef          	jal	35e <strlen>
  e2:	2541                	addiw	a0,a0,16
  e4:	20000793          	li	a5,512
  e8:	12a7ef63          	bltu	a5,a0,226 <find+0x190>
  ec:	27313423          	sd	s3,616(sp)
  f0:	27413023          	sd	s4,608(sp)
  f4:	25513c23          	sd	s5,600(sp)
  f8:	25613823          	sd	s6,592(sp)
  fc:	25713423          	sd	s7,584(sp)
		close(fd);
		return -1;
	}

	strcpy(buf, path);
 100:	da040a13          	addi	s4,s0,-608
 104:	85ca                	mv	a1,s2
 106:	8552                	mv	a0,s4
 108:	206000ef          	jal	30e <strcpy>
	p = buf + strlen(buf);
 10c:	8552                	mv	a0,s4
 10e:	250000ef          	jal	35e <strlen>
 112:	1502                	slli	a0,a0,0x20
 114:	9101                	srli	a0,a0,0x20
 116:	9a2a                	add	s4,s4,a0
	*p++ = '/';
 118:	001a0793          	addi	a5,s4,1
 11c:	8bbe                	mv	s7,a5
 11e:	02f00793          	li	a5,47
 122:	00fa0023          	sb	a5,0(s4)

	while (read(fd, &de, sizeof(de)) == sizeof(de)) {
 126:	d9040993          	addi	s3,s0,-624
 12a:	4941                	li	s2,16
		if (de.inum == 0 || strcmp(de.name, ".") == 0 || strcmp(de.name, "..") == 0) continue;
 12c:	d9240b13          	addi	s6,s0,-622
 130:	00001a97          	auipc	s5,0x1
 134:	ac8a8a93          	addi	s5,s5,-1336 # bf8 <malloc+0x10a>
	while (read(fd, &de, sizeof(de)) == sizeof(de)) {
 138:	864a                	mv	a2,s2
 13a:	85ce                	mv	a1,s3
 13c:	8526                	mv	a0,s1
 13e:	48e000ef          	jal	5cc <read>
 142:	0f251863          	bne	a0,s2,232 <find+0x19c>
		if (de.inum == 0 || strcmp(de.name, ".") == 0 || strcmp(de.name, "..") == 0) continue;
 146:	d9045783          	lhu	a5,-624(s0)
 14a:	d7fd                	beqz	a5,138 <find+0xa2>
 14c:	85d6                	mv	a1,s5
 14e:	855a                	mv	a0,s6
 150:	1de000ef          	jal	32e <strcmp>
 154:	d175                	beqz	a0,138 <find+0xa2>
 156:	00001597          	auipc	a1,0x1
 15a:	aaa58593          	addi	a1,a1,-1366 # c00 <malloc+0x112>
 15e:	d9240513          	addi	a0,s0,-622
 162:	1cc000ef          	jal	32e <strcmp>
 166:	d969                	beqz	a0,138 <find+0xa2>

		memmove(p, de.name, DIRSIZ);
 168:	4639                	li	a2,14
 16a:	d9240593          	addi	a1,s0,-622
 16e:	855e                	mv	a0,s7
 170:	36a000ef          	jal	4da <memmove>
		p[DIRSIZ] = '\0';
 174:	000a07a3          	sb	zero,15(s4)

		if (stat(buf, &st) < 0) continue;
 178:	d7840593          	addi	a1,s0,-648
 17c:	da040513          	addi	a0,s0,-608
 180:	2d2000ef          	jal	452 <stat>
 184:	fa054ae3          	bltz	a0,138 <find+0xa2>

		if (match(pattern, de.name)) {
 188:	d9240593          	addi	a1,s0,-622
 18c:	8562                	mv	a0,s8
 18e:	e73ff0ef          	jal	0 <match>
 192:	c921                	beqz	a0,1e2 <find+0x14c>
			if (type == 0 || (strcmp(type, "f") == 0 && (st.type == T_FILE || st.type == T_DEVICE)) || (strcmp(type, "d") == 0 && st.type == T_DIR)) {
 194:	020c8f63          	beqz	s9,1d2 <find+0x13c>
 198:	00001597          	auipc	a1,0x1
 19c:	a7058593          	addi	a1,a1,-1424 # c08 <malloc+0x11a>
 1a0:	8566                	mv	a0,s9
 1a2:	18c000ef          	jal	32e <strcmp>
 1a6:	e909                	bnez	a0,1b8 <find+0x122>
 1a8:	d8045783          	lhu	a5,-640(s0)
 1ac:	37f9                	addiw	a5,a5,-2
 1ae:	17c2                	slli	a5,a5,0x30
 1b0:	93c1                	srli	a5,a5,0x30
 1b2:	4705                	li	a4,1
 1b4:	00f77f63          	bgeu	a4,a5,1d2 <find+0x13c>
 1b8:	00001597          	auipc	a1,0x1
 1bc:	a5858593          	addi	a1,a1,-1448 # c10 <malloc+0x122>
 1c0:	8566                	mv	a0,s9
 1c2:	16c000ef          	jal	32e <strcmp>
 1c6:	ed11                	bnez	a0,1e2 <find+0x14c>
 1c8:	d8041703          	lh	a4,-640(s0)
 1cc:	4785                	li	a5,1
 1ce:	f6f715e3          	bne	a4,a5,138 <find+0xa2>
				printf("%s\n", buf);
 1d2:	da040593          	addi	a1,s0,-608
 1d6:	00001517          	auipc	a0,0x1
 1da:	a4250513          	addi	a0,a0,-1470 # c18 <malloc+0x12a>
 1de:	055000ef          	jal	a32 <printf>
			}
		}

		if (st.type == T_DIR) find(buf, pattern, type);
 1e2:	d8041703          	lh	a4,-640(s0)
 1e6:	4785                	li	a5,1
 1e8:	f4f718e3          	bne	a4,a5,138 <find+0xa2>
 1ec:	8666                	mv	a2,s9
 1ee:	85e2                	mv	a1,s8
 1f0:	da040513          	addi	a0,s0,-608
 1f4:	ea3ff0ef          	jal	96 <find>
 1f8:	b781                	j	138 <find+0xa2>
		fprintf(2, "find: cannot open %s\n", path);
 1fa:	864a                	mv	a2,s2
 1fc:	00001597          	auipc	a1,0x1
 200:	9e458593          	addi	a1,a1,-1564 # be0 <malloc+0xf2>
 204:	4509                	li	a0,2
 206:	003000ef          	jal	a08 <fprintf>
		return -1;
 20a:	a821                	j	222 <find+0x18c>
		close(fd);
 20c:	8526                	mv	a0,s1
 20e:	3ce000ef          	jal	5dc <close>
		return -1;
 212:	27813483          	ld	s1,632(sp)
 216:	a031                	j	222 <find+0x18c>
		close(fd);
 218:	8526                	mv	a0,s1
 21a:	3c2000ef          	jal	5dc <close>
		return -1;
 21e:	27813483          	ld	s1,632(sp)
		return -1;
 222:	557d                	li	a0,-1
 224:	a03d                	j	252 <find+0x1bc>
		close(fd);
 226:	8526                	mv	a0,s1
 228:	3b4000ef          	jal	5dc <close>
		return -1;
 22c:	27813483          	ld	s1,632(sp)
 230:	bfcd                	j	222 <find+0x18c>
	}
	close(fd);
 232:	8526                	mv	a0,s1
 234:	3a8000ef          	jal	5dc <close>
	return 0;
 238:	4501                	li	a0,0
 23a:	27813483          	ld	s1,632(sp)
 23e:	26813983          	ld	s3,616(sp)
 242:	26013a03          	ld	s4,608(sp)
 246:	25813a83          	ld	s5,600(sp)
 24a:	25013b03          	ld	s6,592(sp)
 24e:	24813b83          	ld	s7,584(sp)
}
 252:	28813083          	ld	ra,648(sp)
 256:	28013403          	ld	s0,640(sp)
 25a:	27013903          	ld	s2,624(sp)
 25e:	24013c03          	ld	s8,576(sp)
 262:	23813c83          	ld	s9,568(sp)
 266:	29010113          	addi	sp,sp,656
 26a:	8082                	ret

000000000000026c <main>:

int main(int argc, char *argv[]) {
 26c:	1101                	addi	sp,sp,-32
 26e:	ec06                	sd	ra,24(sp)
 270:	e822                	sd	s0,16(sp)
 272:	1000                	addi	s0,sp,32
	char *type = 0;

	if (argc != 3 && argc != 5) {
 274:	ffd5079b          	addiw	a5,a0,-3
 278:	9bf5                	andi	a5,a5,-3
 27a:	e385                	bnez	a5,29a <main+0x2e>
 27c:	e426                	sd	s1,8(sp)
 27e:	84ae                	mv	s1,a1
		fprintf(2, "usage: find <dir> <pattern> [-type f|d]\n");
		exit(1);
	}

	if (argc == 5) {
 280:	4795                	li	a5,5
	char *type = 0;
 282:	4601                	li	a2,0
	if (argc == 5) {
 284:	02f50663          	beq	a0,a5,2b0 <main+0x44>
			exit(1);
		}
		type = argv[4];
	}

	if (find(argv[1], argv[2], type) < 0) exit(1);
 288:	688c                	ld	a1,16(s1)
 28a:	6488                	ld	a0,8(s1)
 28c:	e0bff0ef          	jal	96 <find>
 290:	06054463          	bltz	a0,2f8 <main+0x8c>
	exit(0);
 294:	4501                	li	a0,0
 296:	31e000ef          	jal	5b4 <exit>
 29a:	e426                	sd	s1,8(sp)
		fprintf(2, "usage: find <dir> <pattern> [-type f|d]\n");
 29c:	00001597          	auipc	a1,0x1
 2a0:	98458593          	addi	a1,a1,-1660 # c20 <malloc+0x132>
 2a4:	4509                	li	a0,2
 2a6:	762000ef          	jal	a08 <fprintf>
		exit(1);
 2aa:	4505                	li	a0,1
 2ac:	308000ef          	jal	5b4 <exit>
		if (strcmp(argv[3], "-type") != 0 || (strcmp(argv[4], "f") != 0 && strcmp(argv[4], "d") != 0)) {
 2b0:	00001597          	auipc	a1,0x1
 2b4:	9a058593          	addi	a1,a1,-1632 # c50 <malloc+0x162>
 2b8:	6c88                	ld	a0,24(s1)
 2ba:	074000ef          	jal	32e <strcmp>
 2be:	e11d                	bnez	a0,2e4 <main+0x78>
 2c0:	00001597          	auipc	a1,0x1
 2c4:	94858593          	addi	a1,a1,-1720 # c08 <malloc+0x11a>
 2c8:	7088                	ld	a0,32(s1)
 2ca:	064000ef          	jal	32e <strcmp>
 2ce:	e119                	bnez	a0,2d4 <main+0x68>
		type = argv[4];
 2d0:	7090                	ld	a2,32(s1)
 2d2:	bf5d                	j	288 <main+0x1c>
		if (strcmp(argv[3], "-type") != 0 || (strcmp(argv[4], "f") != 0 && strcmp(argv[4], "d") != 0)) {
 2d4:	00001597          	auipc	a1,0x1
 2d8:	93c58593          	addi	a1,a1,-1732 # c10 <malloc+0x122>
 2dc:	7088                	ld	a0,32(s1)
 2de:	050000ef          	jal	32e <strcmp>
 2e2:	d57d                	beqz	a0,2d0 <main+0x64>
			fprintf(2, "usage: find <dir> <pattern> [-type f|d]\n");
 2e4:	00001597          	auipc	a1,0x1
 2e8:	93c58593          	addi	a1,a1,-1732 # c20 <malloc+0x132>
 2ec:	4509                	li	a0,2
 2ee:	71a000ef          	jal	a08 <fprintf>
			exit(1);
 2f2:	4505                	li	a0,1
 2f4:	2c0000ef          	jal	5b4 <exit>
	if (find(argv[1], argv[2], type) < 0) exit(1);
 2f8:	4505                	li	a0,1
 2fa:	2ba000ef          	jal	5b4 <exit>

00000000000002fe <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
 2fe:	1141                	addi	sp,sp,-16
 300:	e406                	sd	ra,8(sp)
 302:	e022                	sd	s0,0(sp)
 304:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
 306:	f67ff0ef          	jal	26c <main>
  exit(r);
 30a:	2aa000ef          	jal	5b4 <exit>

000000000000030e <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
 30e:	1141                	addi	sp,sp,-16
 310:	e406                	sd	ra,8(sp)
 312:	e022                	sd	s0,0(sp)
 314:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
 316:	87aa                	mv	a5,a0
 318:	0585                	addi	a1,a1,1
 31a:	0785                	addi	a5,a5,1
 31c:	fff5c703          	lbu	a4,-1(a1)
 320:	fee78fa3          	sb	a4,-1(a5)
 324:	fb75                	bnez	a4,318 <strcpy+0xa>
    ;
  return os;
}
 326:	60a2                	ld	ra,8(sp)
 328:	6402                	ld	s0,0(sp)
 32a:	0141                	addi	sp,sp,16
 32c:	8082                	ret

000000000000032e <strcmp>:

int
strcmp(const char *p, const char *q)
{
 32e:	1141                	addi	sp,sp,-16
 330:	e406                	sd	ra,8(sp)
 332:	e022                	sd	s0,0(sp)
 334:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
 336:	00054783          	lbu	a5,0(a0)
 33a:	cb91                	beqz	a5,34e <strcmp+0x20>
 33c:	0005c703          	lbu	a4,0(a1)
 340:	00f71763          	bne	a4,a5,34e <strcmp+0x20>
    p++, q++;
 344:	0505                	addi	a0,a0,1
 346:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
 348:	00054783          	lbu	a5,0(a0)
 34c:	fbe5                	bnez	a5,33c <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
 34e:	0005c503          	lbu	a0,0(a1)
}
 352:	40a7853b          	subw	a0,a5,a0
 356:	60a2                	ld	ra,8(sp)
 358:	6402                	ld	s0,0(sp)
 35a:	0141                	addi	sp,sp,16
 35c:	8082                	ret

000000000000035e <strlen>:

uint
strlen(const char *s)
{
 35e:	1141                	addi	sp,sp,-16
 360:	e406                	sd	ra,8(sp)
 362:	e022                	sd	s0,0(sp)
 364:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
 366:	00054783          	lbu	a5,0(a0)
 36a:	cf91                	beqz	a5,386 <strlen+0x28>
 36c:	00150793          	addi	a5,a0,1
 370:	86be                	mv	a3,a5
 372:	0785                	addi	a5,a5,1
 374:	fff7c703          	lbu	a4,-1(a5)
 378:	ff65                	bnez	a4,370 <strlen+0x12>
 37a:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
 37e:	60a2                	ld	ra,8(sp)
 380:	6402                	ld	s0,0(sp)
 382:	0141                	addi	sp,sp,16
 384:	8082                	ret
  for (n = 0; s[n]; n++)
 386:	4501                	li	a0,0
 388:	bfdd                	j	37e <strlen+0x20>

000000000000038a <memset>:

void *
memset(void *dst, int c, uint n)
{
 38a:	1141                	addi	sp,sp,-16
 38c:	e406                	sd	ra,8(sp)
 38e:	e022                	sd	s0,0(sp)
 390:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
 392:	ca19                	beqz	a2,3a8 <memset+0x1e>
 394:	87aa                	mv	a5,a0
 396:	1602                	slli	a2,a2,0x20
 398:	9201                	srli	a2,a2,0x20
 39a:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
 39e:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
 3a2:	0785                	addi	a5,a5,1
 3a4:	fee79de3          	bne	a5,a4,39e <memset+0x14>
  }
  return dst;
}
 3a8:	60a2                	ld	ra,8(sp)
 3aa:	6402                	ld	s0,0(sp)
 3ac:	0141                	addi	sp,sp,16
 3ae:	8082                	ret

00000000000003b0 <strchr>:

char *
strchr(const char *s, char c)
{
 3b0:	1141                	addi	sp,sp,-16
 3b2:	e406                	sd	ra,8(sp)
 3b4:	e022                	sd	s0,0(sp)
 3b6:	0800                	addi	s0,sp,16
  for (; *s; s++)
 3b8:	00054783          	lbu	a5,0(a0)
 3bc:	c799                	beqz	a5,3ca <strchr+0x1a>
    if (*s == c)
 3be:	00f58763          	beq	a1,a5,3cc <strchr+0x1c>
  for (; *s; s++)
 3c2:	0505                	addi	a0,a0,1
 3c4:	00054783          	lbu	a5,0(a0)
 3c8:	fbfd                	bnez	a5,3be <strchr+0xe>
      return (char *)s;
  return 0;
 3ca:	4501                	li	a0,0
}
 3cc:	60a2                	ld	ra,8(sp)
 3ce:	6402                	ld	s0,0(sp)
 3d0:	0141                	addi	sp,sp,16
 3d2:	8082                	ret

00000000000003d4 <gets>:

char *
gets(char *buf, int max)
{
 3d4:	711d                	addi	sp,sp,-96
 3d6:	ec86                	sd	ra,88(sp)
 3d8:	e8a2                	sd	s0,80(sp)
 3da:	e4a6                	sd	s1,72(sp)
 3dc:	e0ca                	sd	s2,64(sp)
 3de:	fc4e                	sd	s3,56(sp)
 3e0:	f852                	sd	s4,48(sp)
 3e2:	f456                	sd	s5,40(sp)
 3e4:	f05a                	sd	s6,32(sp)
 3e6:	ec5e                	sd	s7,24(sp)
 3e8:	e862                	sd	s8,16(sp)
 3ea:	1080                	addi	s0,sp,96
 3ec:	8baa                	mv	s7,a0
 3ee:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
 3f0:	892a                	mv	s2,a0
 3f2:	4481                	li	s1,0
    cc = read(0, &c, 1);
 3f4:	faf40b13          	addi	s6,s0,-81
 3f8:	4a85                	li	s5,1
  for (i = 0; i + 1 < max;) {
 3fa:	8c26                	mv	s8,s1
 3fc:	0014899b          	addiw	s3,s1,1
 400:	84ce                	mv	s1,s3
 402:	0349d863          	bge	s3,s4,432 <gets+0x5e>
    cc = read(0, &c, 1);
 406:	8656                	mv	a2,s5
 408:	85da                	mv	a1,s6
 40a:	4501                	li	a0,0
 40c:	1c0000ef          	jal	5cc <read>
    if (cc < 1)
 410:	02a05163          	blez	a0,432 <gets+0x5e>
      break;
    buf[i++] = c;
 414:	faf44783          	lbu	a5,-81(s0)
 418:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
 41c:	0905                	addi	s2,s2,1
 41e:	ff678713          	addi	a4,a5,-10
 422:	00173713          	seqz	a4,a4
 426:	17cd                	addi	a5,a5,-13
 428:	0017b793          	seqz	a5,a5
 42c:	8fd9                	or	a5,a5,a4
 42e:	d7f1                	beqz	a5,3fa <gets+0x26>
    buf[i++] = c;
 430:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
 432:	9c5e                	add	s8,s8,s7
 434:	000c0023          	sb	zero,0(s8)
  return buf;
}
 438:	855e                	mv	a0,s7
 43a:	60e6                	ld	ra,88(sp)
 43c:	6446                	ld	s0,80(sp)
 43e:	64a6                	ld	s1,72(sp)
 440:	6906                	ld	s2,64(sp)
 442:	79e2                	ld	s3,56(sp)
 444:	7a42                	ld	s4,48(sp)
 446:	7aa2                	ld	s5,40(sp)
 448:	7b02                	ld	s6,32(sp)
 44a:	6be2                	ld	s7,24(sp)
 44c:	6c42                	ld	s8,16(sp)
 44e:	6125                	addi	sp,sp,96
 450:	8082                	ret

0000000000000452 <stat>:

int
stat(const char *n, struct stat *st)
{
 452:	1101                	addi	sp,sp,-32
 454:	ec06                	sd	ra,24(sp)
 456:	e822                	sd	s0,16(sp)
 458:	e04a                	sd	s2,0(sp)
 45a:	1000                	addi	s0,sp,32
 45c:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 45e:	4581                	li	a1,0
 460:	194000ef          	jal	5f4 <open>
  if (fd < 0)
 464:	02054263          	bltz	a0,488 <stat+0x36>
 468:	e426                	sd	s1,8(sp)
 46a:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
 46c:	85ca                	mv	a1,s2
 46e:	19e000ef          	jal	60c <fstat>
 472:	892a                	mv	s2,a0
  close(fd);
 474:	8526                	mv	a0,s1
 476:	166000ef          	jal	5dc <close>
  return r;
 47a:	64a2                	ld	s1,8(sp)
}
 47c:	854a                	mv	a0,s2
 47e:	60e2                	ld	ra,24(sp)
 480:	6442                	ld	s0,16(sp)
 482:	6902                	ld	s2,0(sp)
 484:	6105                	addi	sp,sp,32
 486:	8082                	ret
    return -1;
 488:	57fd                	li	a5,-1
 48a:	893e                	mv	s2,a5
 48c:	bfc5                	j	47c <stat+0x2a>

000000000000048e <atoi>:

int
atoi(const char *s)
{
 48e:	1141                	addi	sp,sp,-16
 490:	e406                	sd	ra,8(sp)
 492:	e022                	sd	s0,0(sp)
 494:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
 496:	00054683          	lbu	a3,0(a0)
 49a:	fd06879b          	addiw	a5,a3,-48
 49e:	0ff7f793          	zext.b	a5,a5
 4a2:	4625                	li	a2,9
 4a4:	02f66963          	bltu	a2,a5,4d6 <atoi+0x48>
 4a8:	872a                	mv	a4,a0
  n = 0;
 4aa:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
 4ac:	0705                	addi	a4,a4,1
 4ae:	0025179b          	slliw	a5,a0,0x2
 4b2:	9fa9                	addw	a5,a5,a0
 4b4:	0017979b          	slliw	a5,a5,0x1
 4b8:	9fb5                	addw	a5,a5,a3
 4ba:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
 4be:	00074683          	lbu	a3,0(a4)
 4c2:	fd06879b          	addiw	a5,a3,-48
 4c6:	0ff7f793          	zext.b	a5,a5
 4ca:	fef671e3          	bgeu	a2,a5,4ac <atoi+0x1e>
  return n;
}
 4ce:	60a2                	ld	ra,8(sp)
 4d0:	6402                	ld	s0,0(sp)
 4d2:	0141                	addi	sp,sp,16
 4d4:	8082                	ret
  n = 0;
 4d6:	4501                	li	a0,0
 4d8:	bfdd                	j	4ce <atoi+0x40>

00000000000004da <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
 4da:	1141                	addi	sp,sp,-16
 4dc:	e406                	sd	ra,8(sp)
 4de:	e022                	sd	s0,0(sp)
 4e0:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
 4e2:	02b57563          	bgeu	a0,a1,50c <memmove+0x32>
    while (n-- > 0)
 4e6:	00c05f63          	blez	a2,504 <memmove+0x2a>
 4ea:	1602                	slli	a2,a2,0x20
 4ec:	9201                	srli	a2,a2,0x20
 4ee:	00c507b3          	add	a5,a0,a2
  dst = vdst;
 4f2:	872a                	mv	a4,a0
      *dst++ = *src++;
 4f4:	0585                	addi	a1,a1,1
 4f6:	0705                	addi	a4,a4,1
 4f8:	fff5c683          	lbu	a3,-1(a1)
 4fc:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
 500:	fee79ae3          	bne	a5,a4,4f4 <memmove+0x1a>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
 504:	60a2                	ld	ra,8(sp)
 506:	6402                	ld	s0,0(sp)
 508:	0141                	addi	sp,sp,16
 50a:	8082                	ret
    while (n-- > 0)
 50c:	fec05ce3          	blez	a2,504 <memmove+0x2a>
    dst += n;
 510:	00c50733          	add	a4,a0,a2
    src += n;
 514:	95b2                	add	a1,a1,a2
 516:	fff6079b          	addiw	a5,a2,-1
 51a:	1782                	slli	a5,a5,0x20
 51c:	9381                	srli	a5,a5,0x20
 51e:	fff7c793          	not	a5,a5
 522:	97ba                	add	a5,a5,a4
      *--dst = *--src;
 524:	15fd                	addi	a1,a1,-1
 526:	177d                	addi	a4,a4,-1
 528:	0005c683          	lbu	a3,0(a1)
 52c:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
 530:	fef71ae3          	bne	a4,a5,524 <memmove+0x4a>
 534:	bfc1                	j	504 <memmove+0x2a>

0000000000000536 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
 536:	1141                	addi	sp,sp,-16
 538:	e406                	sd	ra,8(sp)
 53a:	e022                	sd	s0,0(sp)
 53c:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
 53e:	ce19                	beqz	a2,55c <memcmp+0x26>
 540:	1602                	slli	a2,a2,0x20
 542:	9201                	srli	a2,a2,0x20
 544:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
 548:	00054783          	lbu	a5,0(a0)
 54c:	0005c703          	lbu	a4,0(a1)
 550:	00e79b63          	bne	a5,a4,566 <memcmp+0x30>
      return *p1 - *p2;
    }
    p1++;
 554:	0505                	addi	a0,a0,1
    p2++;
 556:	0585                	addi	a1,a1,1
  while (n-- > 0) {
 558:	fed518e3          	bne	a0,a3,548 <memcmp+0x12>
  }
  return 0;
 55c:	4501                	li	a0,0
}
 55e:	60a2                	ld	ra,8(sp)
 560:	6402                	ld	s0,0(sp)
 562:	0141                	addi	sp,sp,16
 564:	8082                	ret
      return *p1 - *p2;
 566:	40e7853b          	subw	a0,a5,a4
 56a:	bfd5                	j	55e <memcmp+0x28>

000000000000056c <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
 56c:	1141                	addi	sp,sp,-16
 56e:	e406                	sd	ra,8(sp)
 570:	e022                	sd	s0,0(sp)
 572:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
 574:	f67ff0ef          	jal	4da <memmove>
}
 578:	60a2                	ld	ra,8(sp)
 57a:	6402                	ld	s0,0(sp)
 57c:	0141                	addi	sp,sp,16
 57e:	8082                	ret

0000000000000580 <sbrk>:

char *
sbrk(int n)
{
 580:	1141                	addi	sp,sp,-16
 582:	e406                	sd	ra,8(sp)
 584:	e022                	sd	s0,0(sp)
 586:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
 588:	4585                	li	a1,1
 58a:	0b2000ef          	jal	63c <sys_sbrk>
}
 58e:	60a2                	ld	ra,8(sp)
 590:	6402                	ld	s0,0(sp)
 592:	0141                	addi	sp,sp,16
 594:	8082                	ret

0000000000000596 <sbrklazy>:

char *
sbrklazy(int n)
{
 596:	1141                	addi	sp,sp,-16
 598:	e406                	sd	ra,8(sp)
 59a:	e022                	sd	s0,0(sp)
 59c:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
 59e:	4589                	li	a1,2
 5a0:	09c000ef          	jal	63c <sys_sbrk>
}
 5a4:	60a2                	ld	ra,8(sp)
 5a6:	6402                	ld	s0,0(sp)
 5a8:	0141                	addi	sp,sp,16
 5aa:	8082                	ret

00000000000005ac <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
 5ac:	4885                	li	a7,1
 ecall
 5ae:	00000073          	ecall
 ret
 5b2:	8082                	ret

00000000000005b4 <exit>:
.global exit
exit:
 li a7, SYS_exit
 5b4:	4889                	li	a7,2
 ecall
 5b6:	00000073          	ecall
 ret
 5ba:	8082                	ret

00000000000005bc <wait>:
.global wait
wait:
 li a7, SYS_wait
 5bc:	488d                	li	a7,3
 ecall
 5be:	00000073          	ecall
 ret
 5c2:	8082                	ret

00000000000005c4 <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
 5c4:	4891                	li	a7,4
 ecall
 5c6:	00000073          	ecall
 ret
 5ca:	8082                	ret

00000000000005cc <read>:
.global read
read:
 li a7, SYS_read
 5cc:	4895                	li	a7,5
 ecall
 5ce:	00000073          	ecall
 ret
 5d2:	8082                	ret

00000000000005d4 <write>:
.global write
write:
 li a7, SYS_write
 5d4:	48c1                	li	a7,16
 ecall
 5d6:	00000073          	ecall
 ret
 5da:	8082                	ret

00000000000005dc <close>:
.global close
close:
 li a7, SYS_close
 5dc:	48d5                	li	a7,21
 ecall
 5de:	00000073          	ecall
 ret
 5e2:	8082                	ret

00000000000005e4 <kill>:
.global kill
kill:
 li a7, SYS_kill
 5e4:	4899                	li	a7,6
 ecall
 5e6:	00000073          	ecall
 ret
 5ea:	8082                	ret

00000000000005ec <exec>:
.global exec
exec:
 li a7, SYS_exec
 5ec:	489d                	li	a7,7
 ecall
 5ee:	00000073          	ecall
 ret
 5f2:	8082                	ret

00000000000005f4 <open>:
.global open
open:
 li a7, SYS_open
 5f4:	48bd                	li	a7,15
 ecall
 5f6:	00000073          	ecall
 ret
 5fa:	8082                	ret

00000000000005fc <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
 5fc:	48c5                	li	a7,17
 ecall
 5fe:	00000073          	ecall
 ret
 602:	8082                	ret

0000000000000604 <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
 604:	48c9                	li	a7,18
 ecall
 606:	00000073          	ecall
 ret
 60a:	8082                	ret

000000000000060c <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
 60c:	48a1                	li	a7,8
 ecall
 60e:	00000073          	ecall
 ret
 612:	8082                	ret

0000000000000614 <link>:
.global link
link:
 li a7, SYS_link
 614:	48cd                	li	a7,19
 ecall
 616:	00000073          	ecall
 ret
 61a:	8082                	ret

000000000000061c <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
 61c:	48d1                	li	a7,20
 ecall
 61e:	00000073          	ecall
 ret
 622:	8082                	ret

0000000000000624 <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
 624:	48a5                	li	a7,9
 ecall
 626:	00000073          	ecall
 ret
 62a:	8082                	ret

000000000000062c <dup>:
.global dup
dup:
 li a7, SYS_dup
 62c:	48a9                	li	a7,10
 ecall
 62e:	00000073          	ecall
 ret
 632:	8082                	ret

0000000000000634 <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
 634:	48ad                	li	a7,11
 ecall
 636:	00000073          	ecall
 ret
 63a:	8082                	ret

000000000000063c <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
 63c:	48b1                	li	a7,12
 ecall
 63e:	00000073          	ecall
 ret
 642:	8082                	ret

0000000000000644 <pause>:
.global pause
pause:
 li a7, SYS_pause
 644:	48b5                	li	a7,13
 ecall
 646:	00000073          	ecall
 ret
 64a:	8082                	ret

000000000000064c <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
 64c:	48b9                	li	a7,14
 ecall
 64e:	00000073          	ecall
 ret
 652:	8082                	ret

0000000000000654 <sync>:
.global sync
sync:
 li a7, SYS_sync
 654:	48d9                	li	a7,22
 ecall
 656:	00000073          	ecall
 ret
 65a:	8082                	ret

000000000000065c <trace>:
.global trace
trace:
 li a7, SYS_trace
 65c:	48e9                	li	a7,26
 ecall
 65e:	00000073          	ecall
 ret
 662:	8082                	ret

0000000000000664 <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
 664:	48e1                	li	a7,24
 ecall
 666:	00000073          	ecall
 ret
 66a:	8082                	ret

000000000000066c <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
 66c:	48e5                	li	a7,25
 ecall
 66e:	00000073          	ecall
 ret
 672:	8082                	ret

0000000000000674 <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
 674:	48dd                	li	a7,23
 ecall
 676:	00000073          	ecall
 ret
 67a:	8082                	ret

000000000000067c <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
 67c:	1101                	addi	sp,sp,-32
 67e:	ec06                	sd	ra,24(sp)
 680:	e822                	sd	s0,16(sp)
 682:	1000                	addi	s0,sp,32
 684:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
 688:	4605                	li	a2,1
 68a:	fef40593          	addi	a1,s0,-17
 68e:	f47ff0ef          	jal	5d4 <write>
}
 692:	60e2                	ld	ra,24(sp)
 694:	6442                	ld	s0,16(sp)
 696:	6105                	addi	sp,sp,32
 698:	8082                	ret

000000000000069a <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
 69a:	715d                	addi	sp,sp,-80
 69c:	e486                	sd	ra,72(sp)
 69e:	e0a2                	sd	s0,64(sp)
 6a0:	f84a                	sd	s2,48(sp)
 6a2:	f44e                	sd	s3,40(sp)
 6a4:	0880                	addi	s0,sp,80
 6a6:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
 6a8:	00d036b3          	snez	a3,a3
 6ac:	03f5d793          	srli	a5,a1,0x3f
 6b0:	8efd                	and	a3,a3,a5
  neg = 0;
 6b2:	4301                	li	t1,0
  if (sgn && xx < 0) {
 6b4:	c681                	beqz	a3,6bc <printint+0x22>
    neg = 1;
    x = -xx;
 6b6:	40b005b3          	neg	a1,a1
    neg = 1;
 6ba:	4305                	li	t1,1
  } else {
    x = xx;
  }

  i = 0;
 6bc:	fb840993          	addi	s3,s0,-72
  neg = 0;
 6c0:	86ce                	mv	a3,s3
  i = 0;
 6c2:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
 6c4:	00000817          	auipc	a6,0x0
 6c8:	59c80813          	addi	a6,a6,1436 # c60 <digits>
 6cc:	88ba                	mv	a7,a4
 6ce:	0017051b          	addiw	a0,a4,1
 6d2:	872a                	mv	a4,a0
 6d4:	02c5f7b3          	remu	a5,a1,a2
 6d8:	97c2                	add	a5,a5,a6
 6da:	0007c783          	lbu	a5,0(a5)
 6de:	00f68023          	sb	a5,0(a3)
  } while ((x /= base) != 0);
 6e2:	87ae                	mv	a5,a1
 6e4:	02c5d5b3          	divu	a1,a1,a2
 6e8:	0685                	addi	a3,a3,1
 6ea:	fec7f1e3          	bgeu	a5,a2,6cc <printint+0x32>
  if (neg)
 6ee:	00030b63          	beqz	t1,704 <printint+0x6a>
    buf[i++] = '-';
 6f2:	fd040793          	addi	a5,s0,-48
 6f6:	953e                	add	a0,a0,a5
 6f8:	02d00793          	li	a5,45
 6fc:	fef50423          	sb	a5,-24(a0)
 700:	0028871b          	addiw	a4,a7,2

  while (--i >= 0)
 704:	02e05563          	blez	a4,72e <printint+0x94>
 708:	fc26                	sd	s1,56(sp)
 70a:	377d                	addiw	a4,a4,-1
 70c:	00e984b3          	add	s1,s3,a4
 710:	19fd                	addi	s3,s3,-1
 712:	99ba                	add	s3,s3,a4
 714:	1702                	slli	a4,a4,0x20
 716:	9301                	srli	a4,a4,0x20
 718:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
 71c:	0004c583          	lbu	a1,0(s1)
 720:	854a                	mv	a0,s2
 722:	f5bff0ef          	jal	67c <putc>
  while (--i >= 0)
 726:	14fd                	addi	s1,s1,-1
 728:	ff349ae3          	bne	s1,s3,71c <printint+0x82>
 72c:	74e2                	ld	s1,56(sp)
}
 72e:	60a6                	ld	ra,72(sp)
 730:	6406                	ld	s0,64(sp)
 732:	7942                	ld	s2,48(sp)
 734:	79a2                	ld	s3,40(sp)
 736:	6161                	addi	sp,sp,80
 738:	8082                	ret

000000000000073a <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
 73a:	711d                	addi	sp,sp,-96
 73c:	ec86                	sd	ra,88(sp)
 73e:	e8a2                	sd	s0,80(sp)
 740:	e4a6                	sd	s1,72(sp)
 742:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
 744:	0005c483          	lbu	s1,0(a1)
 748:	2a048063          	beqz	s1,9e8 <vprintf+0x2ae>
 74c:	e0ca                	sd	s2,64(sp)
 74e:	fc4e                	sd	s3,56(sp)
 750:	f852                	sd	s4,48(sp)
 752:	f456                	sd	s5,40(sp)
 754:	f05a                	sd	s6,32(sp)
 756:	ec5e                	sd	s7,24(sp)
 758:	e862                	sd	s8,16(sp)
 75a:	8b2a                	mv	s6,a0
 75c:	8a2e                	mv	s4,a1
 75e:	8bb2                	mv	s7,a2
  state = 0;
 760:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
 762:	4901                	li	s2,0
 764:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
 766:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
 76a:	06400c13          	li	s8,100
 76e:	a00d                	j	790 <vprintf+0x56>
        putc(fd, c0);
 770:	85a6                	mv	a1,s1
 772:	855a                	mv	a0,s6
 774:	f09ff0ef          	jal	67c <putc>
 778:	a019                	j	77e <vprintf+0x44>
    } else if (state == '%') {
 77a:	03598363          	beq	s3,s5,7a0 <vprintf+0x66>
  for (i = 0; fmt[i]; i++) {
 77e:	0019079b          	addiw	a5,s2,1
 782:	893e                	mv	s2,a5
 784:	873e                	mv	a4,a5
 786:	97d2                	add	a5,a5,s4
 788:	0007c483          	lbu	s1,0(a5)
 78c:	24048763          	beqz	s1,9da <vprintf+0x2a0>
    c0 = fmt[i] & 0xff;
 790:	0004879b          	sext.w	a5,s1
    if (state == 0) {
 794:	fe0993e3          	bnez	s3,77a <vprintf+0x40>
      if (c0 == '%') {
 798:	fd579ce3          	bne	a5,s5,770 <vprintf+0x36>
        state = '%';
 79c:	89be                	mv	s3,a5
 79e:	b7c5                	j	77e <vprintf+0x44>
        c1 = fmt[i + 1] & 0xff;
 7a0:	00ea06b3          	add	a3,s4,a4
 7a4:	0016c603          	lbu	a2,1(a3)
      if (c1)
 7a8:	24060563          	beqz	a2,9f2 <vprintf+0x2b8>
      if (c0 == 'd') {
 7ac:	0b878763          	beq	a5,s8,85a <vprintf+0x120>
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
 7b0:	f9478693          	addi	a3,a5,-108
 7b4:	0016b693          	seqz	a3,a3
 7b8:	f9c60593          	addi	a1,a2,-100
 7bc:	0015b593          	seqz	a1,a1
 7c0:	8df5                	and	a1,a1,a3
 7c2:	e9c5                	bnez	a1,872 <vprintf+0x138>
        c2 = fmt[i + 2] & 0xff;
 7c4:	9752                	add	a4,a4,s4
 7c6:	00274503          	lbu	a0,2(a4)
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 7ca:	f9460713          	addi	a4,a2,-108
 7ce:	00173713          	seqz	a4,a4
 7d2:	8f75                	and	a4,a4,a3
 7d4:	f9c50593          	addi	a1,a0,-100
 7d8:	0015b593          	seqz	a1,a1
 7dc:	8df9                	and	a1,a1,a4
 7de:	e5dd                	bnez	a1,88c <vprintf+0x152>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
 7e0:	07500593          	li	a1,117
 7e4:	0cb78163          	beq	a5,a1,8a6 <vprintf+0x16c>
        printint(fd, va_arg(ap, uint32), 10, 0);
      } else if (c0 == 'l' && c1 == 'u') {
 7e8:	f8b60593          	addi	a1,a2,-117
 7ec:	0015b593          	seqz	a1,a1
 7f0:	8df5                	and	a1,a1,a3
 7f2:	e5f1                	bnez	a1,8be <vprintf+0x184>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
 7f4:	f8b50593          	addi	a1,a0,-117
 7f8:	0015b593          	seqz	a1,a1
 7fc:	8df9                	and	a1,a1,a4
 7fe:	ede9                	bnez	a1,8d8 <vprintf+0x19e>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
 800:	07800593          	li	a1,120
 804:	0eb78763          	beq	a5,a1,8f2 <vprintf+0x1b8>
        printint(fd, va_arg(ap, uint32), 16, 0);
      } else if (c0 == 'l' && c1 == 'x') {
 808:	f8860613          	addi	a2,a2,-120
 80c:	00163613          	seqz	a2,a2
 810:	8ef1                	and	a3,a3,a2
 812:	0e069c63          	bnez	a3,90a <vprintf+0x1d0>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
 816:	f8850513          	addi	a0,a0,-120
 81a:	00153513          	seqz	a0,a0
 81e:	8f69                	and	a4,a4,a0
 820:	10071263          	bnez	a4,924 <vprintf+0x1ea>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
 824:	07000713          	li	a4,112
 828:	10e78a63          	beq	a5,a4,93c <vprintf+0x202>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
 82c:	06300713          	li	a4,99
 830:	14e78a63          	beq	a5,a4,984 <vprintf+0x24a>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
 834:	07300713          	li	a4,115
 838:	16e78063          	beq	a5,a4,998 <vprintf+0x25e>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
 83c:	02500713          	li	a4,37
 840:	18e78863          	beq	a5,a4,9d0 <vprintf+0x296>
        putc(fd, '%');
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
 844:	02500593          	li	a1,37
 848:	855a                	mv	a0,s6
 84a:	e33ff0ef          	jal	67c <putc>
        putc(fd, c0);
 84e:	85a6                	mv	a1,s1
 850:	855a                	mv	a0,s6
 852:	e2bff0ef          	jal	67c <putc>
      }

      state = 0;
 856:	4981                	li	s3,0
 858:	b71d                	j	77e <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
 85a:	008b8493          	addi	s1,s7,8
 85e:	4685                	li	a3,1
 860:	4629                	li	a2,10
 862:	000ba583          	lw	a1,0(s7)
 866:	855a                	mv	a0,s6
 868:	e33ff0ef          	jal	69a <printint>
 86c:	8ba6                	mv	s7,s1
      state = 0;
 86e:	4981                	li	s3,0
 870:	b739                	j	77e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 1);
 872:	008b8493          	addi	s1,s7,8
 876:	4685                	li	a3,1
 878:	4629                	li	a2,10
 87a:	000bb583          	ld	a1,0(s7)
 87e:	855a                	mv	a0,s6
 880:	e1bff0ef          	jal	69a <printint>
        i += 1;
 884:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
 886:	8ba6                	mv	s7,s1
      state = 0;
 888:	4981                	li	s3,0
 88a:	bdd5                	j	77e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 1);
 88c:	008b8493          	addi	s1,s7,8
 890:	4685                	li	a3,1
 892:	4629                	li	a2,10
 894:	000bb583          	ld	a1,0(s7)
 898:	855a                	mv	a0,s6
 89a:	e01ff0ef          	jal	69a <printint>
        i += 2;
 89e:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
 8a0:	8ba6                	mv	s7,s1
      state = 0;
 8a2:	4981                	li	s3,0
        i += 2;
 8a4:	bde9                	j	77e <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
 8a6:	008b8493          	addi	s1,s7,8
 8aa:	4681                	li	a3,0
 8ac:	4629                	li	a2,10
 8ae:	000be583          	lwu	a1,0(s7)
 8b2:	855a                	mv	a0,s6
 8b4:	de7ff0ef          	jal	69a <printint>
 8b8:	8ba6                	mv	s7,s1
      state = 0;
 8ba:	4981                	li	s3,0
 8bc:	b5c9                	j	77e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 8be:	008b8493          	addi	s1,s7,8
 8c2:	4681                	li	a3,0
 8c4:	4629                	li	a2,10
 8c6:	000bb583          	ld	a1,0(s7)
 8ca:	855a                	mv	a0,s6
 8cc:	dcfff0ef          	jal	69a <printint>
        i += 1;
 8d0:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
 8d2:	8ba6                	mv	s7,s1
      state = 0;
 8d4:	4981                	li	s3,0
 8d6:	b565                	j	77e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
 8d8:	008b8493          	addi	s1,s7,8
 8dc:	4681                	li	a3,0
 8de:	4629                	li	a2,10
 8e0:	000bb583          	ld	a1,0(s7)
 8e4:	855a                	mv	a0,s6
 8e6:	db5ff0ef          	jal	69a <printint>
        i += 2;
 8ea:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
 8ec:	8ba6                	mv	s7,s1
      state = 0;
 8ee:	4981                	li	s3,0
        i += 2;
 8f0:	b579                	j	77e <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
 8f2:	008b8493          	addi	s1,s7,8
 8f6:	4681                	li	a3,0
 8f8:	4641                	li	a2,16
 8fa:	000be583          	lwu	a1,0(s7)
 8fe:	855a                	mv	a0,s6
 900:	d9bff0ef          	jal	69a <printint>
 904:	8ba6                	mv	s7,s1
      state = 0;
 906:	4981                	li	s3,0
 908:	bd9d                	j	77e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 90a:	008b8493          	addi	s1,s7,8
 90e:	4681                	li	a3,0
 910:	4641                	li	a2,16
 912:	000bb583          	ld	a1,0(s7)
 916:	855a                	mv	a0,s6
 918:	d83ff0ef          	jal	69a <printint>
        i += 1;
 91c:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
 91e:	8ba6                	mv	s7,s1
      state = 0;
 920:	4981                	li	s3,0
 922:	bdb1                	j	77e <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
 924:	008b8493          	addi	s1,s7,8
 928:	4641                	li	a2,16
 92a:	000bb583          	ld	a1,0(s7)
 92e:	855a                	mv	a0,s6
 930:	d6bff0ef          	jal	69a <printint>
        i += 2;
 934:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
 936:	8ba6                	mv	s7,s1
      state = 0;
 938:	4981                	li	s3,0
        i += 2;
 93a:	b591                	j	77e <vprintf+0x44>
 93c:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
 93e:	008b8793          	addi	a5,s7,8
 942:	8cbe                	mv	s9,a5
 944:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
 948:	03000593          	li	a1,48
 94c:	855a                	mv	a0,s6
 94e:	d2fff0ef          	jal	67c <putc>
  putc(fd, 'x');
 952:	07800593          	li	a1,120
 956:	855a                	mv	a0,s6
 958:	d25ff0ef          	jal	67c <putc>
 95c:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
 95e:	00000b97          	auipc	s7,0x0
 962:	302b8b93          	addi	s7,s7,770 # c60 <digits>
 966:	03c9d793          	srli	a5,s3,0x3c
 96a:	97de                	add	a5,a5,s7
 96c:	0007c583          	lbu	a1,0(a5)
 970:	855a                	mv	a0,s6
 972:	d0bff0ef          	jal	67c <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
 976:	0992                	slli	s3,s3,0x4
 978:	34fd                	addiw	s1,s1,-1
 97a:	f4f5                	bnez	s1,966 <vprintf+0x22c>
        printptr(fd, va_arg(ap, uint64));
 97c:	8be6                	mv	s7,s9
      state = 0;
 97e:	4981                	li	s3,0
 980:	6ca2                	ld	s9,8(sp)
 982:	bbf5                	j	77e <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
 984:	008b8493          	addi	s1,s7,8
 988:	000bc583          	lbu	a1,0(s7)
 98c:	855a                	mv	a0,s6
 98e:	cefff0ef          	jal	67c <putc>
 992:	8ba6                	mv	s7,s1
      state = 0;
 994:	4981                	li	s3,0
 996:	b3e5                	j	77e <vprintf+0x44>
        if ((s = va_arg(ap, char *)) == 0)
 998:	008b8993          	addi	s3,s7,8
 99c:	000bb483          	ld	s1,0(s7)
 9a0:	cc91                	beqz	s1,9bc <vprintf+0x282>
        for (; *s; s++)
 9a2:	0004c583          	lbu	a1,0(s1)
 9a6:	c195                	beqz	a1,9ca <vprintf+0x290>
          putc(fd, *s);
 9a8:	855a                	mv	a0,s6
 9aa:	cd3ff0ef          	jal	67c <putc>
        for (; *s; s++)
 9ae:	0485                	addi	s1,s1,1
 9b0:	0004c583          	lbu	a1,0(s1)
 9b4:	f9f5                	bnez	a1,9a8 <vprintf+0x26e>
        if ((s = va_arg(ap, char *)) == 0)
 9b6:	8bce                	mv	s7,s3
      state = 0;
 9b8:	4981                	li	s3,0
 9ba:	b3d1                	j	77e <vprintf+0x44>
          s = "(null)";
 9bc:	00000497          	auipc	s1,0x0
 9c0:	29c48493          	addi	s1,s1,668 # c58 <malloc+0x16a>
        for (; *s; s++)
 9c4:	02800593          	li	a1,40
 9c8:	b7c5                	j	9a8 <vprintf+0x26e>
        if ((s = va_arg(ap, char *)) == 0)
 9ca:	8bce                	mv	s7,s3
      state = 0;
 9cc:	4981                	li	s3,0
 9ce:	bb45                	j	77e <vprintf+0x44>
        putc(fd, '%');
 9d0:	85be                	mv	a1,a5
 9d2:	855a                	mv	a0,s6
 9d4:	ca9ff0ef          	jal	67c <putc>
 9d8:	bdbd                	j	856 <vprintf+0x11c>
 9da:	6906                	ld	s2,64(sp)
 9dc:	79e2                	ld	s3,56(sp)
 9de:	7a42                	ld	s4,48(sp)
 9e0:	7aa2                	ld	s5,40(sp)
 9e2:	7b02                	ld	s6,32(sp)
 9e4:	6be2                	ld	s7,24(sp)
 9e6:	6c42                	ld	s8,16(sp)
    }
  }
}
 9e8:	60e6                	ld	ra,88(sp)
 9ea:	6446                	ld	s0,80(sp)
 9ec:	64a6                	ld	s1,72(sp)
 9ee:	6125                	addi	sp,sp,96
 9f0:	8082                	ret
      if (c0 == 'd') {
 9f2:	06400713          	li	a4,100
 9f6:	e6e782e3          	beq	a5,a4,85a <vprintf+0x120>
      } else if (c0 == 'l' && c1 == 'd') {
 9fa:	f9478693          	addi	a3,a5,-108
 9fe:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
 a02:	8532                	mv	a0,a2
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
 a04:	4701                	li	a4,0
 a06:	bbe9                	j	7e0 <vprintf+0xa6>

0000000000000a08 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
 a08:	715d                	addi	sp,sp,-80
 a0a:	ec06                	sd	ra,24(sp)
 a0c:	e822                	sd	s0,16(sp)
 a0e:	1000                	addi	s0,sp,32
 a10:	e010                	sd	a2,0(s0)
 a12:	e414                	sd	a3,8(s0)
 a14:	e818                	sd	a4,16(s0)
 a16:	ec1c                	sd	a5,24(s0)
 a18:	03043023          	sd	a6,32(s0)
 a1c:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
 a20:	8622                	mv	a2,s0
 a22:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
 a26:	d15ff0ef          	jal	73a <vprintf>
}
 a2a:	60e2                	ld	ra,24(sp)
 a2c:	6442                	ld	s0,16(sp)
 a2e:	6161                	addi	sp,sp,80
 a30:	8082                	ret

0000000000000a32 <printf>:

void
printf(const char *fmt, ...)
{
 a32:	711d                	addi	sp,sp,-96
 a34:	ec06                	sd	ra,24(sp)
 a36:	e822                	sd	s0,16(sp)
 a38:	1000                	addi	s0,sp,32
 a3a:	e40c                	sd	a1,8(s0)
 a3c:	e810                	sd	a2,16(s0)
 a3e:	ec14                	sd	a3,24(s0)
 a40:	f018                	sd	a4,32(s0)
 a42:	f41c                	sd	a5,40(s0)
 a44:	03043823          	sd	a6,48(s0)
 a48:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
 a4c:	00840613          	addi	a2,s0,8
 a50:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
 a54:	85aa                	mv	a1,a0
 a56:	4505                	li	a0,1
 a58:	ce3ff0ef          	jal	73a <vprintf>
}
 a5c:	60e2                	ld	ra,24(sp)
 a5e:	6442                	ld	s0,16(sp)
 a60:	6125                	addi	sp,sp,96
 a62:	8082                	ret

0000000000000a64 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 a64:	1141                	addi	sp,sp,-16
 a66:	e406                	sd	ra,8(sp)
 a68:	e022                	sd	s0,0(sp)
 a6a:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
 a6c:	ff050713          	addi	a4,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 a70:	00000797          	auipc	a5,0x0
 a74:	5907b783          	ld	a5,1424(a5) # 1000 <freep>
 a78:	a095                	j	adc <free+0x78>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
 a7a:	ff852583          	lw	a1,-8(a0)
 a7e:	6390                	ld	a2,0(a5)
 a80:	02059813          	slli	a6,a1,0x20
 a84:	01c85693          	srli	a3,a6,0x1c
 a88:	96ba                	add	a3,a3,a4
 a8a:	02d60563          	beq	a2,a3,ab4 <free+0x50>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 a8e:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
 a92:	4790                	lw	a2,8(a5)
 a94:	02061593          	slli	a1,a2,0x20
 a98:	01c5d693          	srli	a3,a1,0x1c
 a9c:	96be                	add	a3,a3,a5
 a9e:	02d70263          	beq	a4,a3,ac2 <free+0x5e>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 aa2:	e398                	sd	a4,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
 aa4:	00000717          	auipc	a4,0x0
 aa8:	54f73e23          	sd	a5,1372(a4) # 1000 <freep>
}
 aac:	60a2                	ld	ra,8(sp)
 aae:	6402                	ld	s0,0(sp)
 ab0:	0141                	addi	sp,sp,16
 ab2:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
 ab4:	4614                	lw	a3,8(a2)
 ab6:	9ead                	addw	a3,a3,a1
 ab8:	fed52c23          	sw	a3,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
 abc:	6394                	ld	a3,0(a5)
 abe:	6290                	ld	a2,0(a3)
 ac0:	b7f9                	j	a8e <free+0x2a>
    p->s.size += bp->s.size;
 ac2:	ff852703          	lw	a4,-8(a0)
 ac6:	9f31                	addw	a4,a4,a2
 ac8:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
 aca:	ff053703          	ld	a4,-16(a0)
 ace:	bfd1                	j	aa2 <free+0x3e>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 ad0:	6394                	ld	a3,0(a5)
 ad2:	00d7e463          	bltu	a5,a3,ada <free+0x76>
 ad6:	fad762e3          	bltu	a4,a3,a7a <free+0x16>
 ada:	87b6                	mv	a5,a3
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 adc:	fee7fae3          	bgeu	a5,a4,ad0 <free+0x6c>
 ae0:	6394                	ld	a3,0(a5)
 ae2:	f8d76ce3          	bltu	a4,a3,a7a <free+0x16>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 ae6:	f8d7fae3          	bgeu	a5,a3,a7a <free+0x16>
 aea:	87b6                	mv	a5,a3
 aec:	bfc5                	j	adc <free+0x78>

0000000000000aee <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
 aee:	7139                	addi	sp,sp,-64
 af0:	fc06                	sd	ra,56(sp)
 af2:	f822                	sd	s0,48(sp)
 af4:	f04a                	sd	s2,32(sp)
 af6:	ec4e                	sd	s3,24(sp)
 af8:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
 afa:	02051993          	slli	s3,a0,0x20
 afe:	0209d993          	srli	s3,s3,0x20
 b02:	09bd                	addi	s3,s3,15
 b04:	0049d993          	srli	s3,s3,0x4
 b08:	2985                	addiw	s3,s3,1
 b0a:	894e                	mv	s2,s3
  if ((prevp = freep) == 0) {
 b0c:	00000517          	auipc	a0,0x0
 b10:	4f453503          	ld	a0,1268(a0) # 1000 <freep>
 b14:	c905                	beqz	a0,b44 <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 b16:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 b18:	4798                	lw	a4,8(a5)
 b1a:	09377663          	bgeu	a4,s3,ba6 <malloc+0xb8>
 b1e:	f426                	sd	s1,40(sp)
 b20:	e852                	sd	s4,16(sp)
 b22:	e456                	sd	s5,8(sp)
 b24:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
 b26:	8a4e                	mv	s4,s3
 b28:	6705                	lui	a4,0x1
 b2a:	00e9f363          	bgeu	s3,a4,b30 <malloc+0x42>
 b2e:	6a05                	lui	s4,0x1
 b30:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
 b34:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
 b38:	00000497          	auipc	s1,0x0
 b3c:	4c848493          	addi	s1,s1,1224 # 1000 <freep>
  if (p == SBRK_ERROR)
 b40:	5afd                	li	s5,-1
 b42:	a83d                	j	b80 <malloc+0x92>
 b44:	f426                	sd	s1,40(sp)
 b46:	e852                	sd	s4,16(sp)
 b48:	e456                	sd	s5,8(sp)
 b4a:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
 b4c:	00000797          	auipc	a5,0x0
 b50:	4c478793          	addi	a5,a5,1220 # 1010 <base>
 b54:	00000717          	auipc	a4,0x0
 b58:	4af73623          	sd	a5,1196(a4) # 1000 <freep>
 b5c:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
 b5e:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
 b62:	b7d1                	j	b26 <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
 b64:	6398                	ld	a4,0(a5)
 b66:	e118                	sd	a4,0(a0)
 b68:	a899                	j	bbe <malloc+0xd0>
  hp->s.size = nu;
 b6a:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
 b6e:	0541                	addi	a0,a0,16
 b70:	ef5ff0ef          	jal	a64 <free>
  return freep;
 b74:	6088                	ld	a0,0(s1)
      if ((p = morecore(nunits)) == 0)
 b76:	c125                	beqz	a0,bd6 <malloc+0xe8>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
 b78:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
 b7a:	4798                	lw	a4,8(a5)
 b7c:	03277163          	bgeu	a4,s2,b9e <malloc+0xb0>
    if (p == freep)
 b80:	6098                	ld	a4,0(s1)
 b82:	853e                	mv	a0,a5
 b84:	fef71ae3          	bne	a4,a5,b78 <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
 b88:	8552                	mv	a0,s4
 b8a:	9f7ff0ef          	jal	580 <sbrk>
  if (p == SBRK_ERROR)
 b8e:	fd551ee3          	bne	a0,s5,b6a <malloc+0x7c>
        return 0;
 b92:	4501                	li	a0,0
 b94:	74a2                	ld	s1,40(sp)
 b96:	6a42                	ld	s4,16(sp)
 b98:	6aa2                	ld	s5,8(sp)
 b9a:	6b02                	ld	s6,0(sp)
 b9c:	a03d                	j	bca <malloc+0xdc>
 b9e:	74a2                	ld	s1,40(sp)
 ba0:	6a42                	ld	s4,16(sp)
 ba2:	6aa2                	ld	s5,8(sp)
 ba4:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
 ba6:	fae90fe3          	beq	s2,a4,b64 <malloc+0x76>
        p->s.size -= nunits;
 baa:	4137073b          	subw	a4,a4,s3
 bae:	c798                	sw	a4,8(a5)
        p += p->s.size;
 bb0:	02071693          	slli	a3,a4,0x20
 bb4:	01c6d713          	srli	a4,a3,0x1c
 bb8:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
 bba:	0137a423          	sw	s3,8(a5)
      freep = prevp;
 bbe:	00000717          	auipc	a4,0x0
 bc2:	44a73123          	sd	a0,1090(a4) # 1000 <freep>
      return (void *)(p + 1);
 bc6:	01078513          	addi	a0,a5,16
  }
}
 bca:	70e2                	ld	ra,56(sp)
 bcc:	7442                	ld	s0,48(sp)
 bce:	7902                	ld	s2,32(sp)
 bd0:	69e2                	ld	s3,24(sp)
 bd2:	6121                	addi	sp,sp,64
 bd4:	8082                	ret
 bd6:	74a2                	ld	s1,40(sp)
 bd8:	6a42                	ld	s4,16(sp)
 bda:	6aa2                	ld	s5,8(sp)
 bdc:	6b02                	ld	s6,0(sp)
 bde:	b7f5                	j	bca <malloc+0xdc>
