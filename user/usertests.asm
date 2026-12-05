
user/_usertests:     file format elf64-littleriscv


Disassembly of section .text:

0000000000000000 <copyinstr1>:
}

// what if you pass ridiculous string pointers to system calls?
void
copyinstr1(char *s)
{
       0:	711d                	addi	sp,sp,-96
       2:	ec86                	sd	ra,88(sp)
       4:	e8a2                	sd	s0,80(sp)
       6:	e4a6                	sd	s1,72(sp)
       8:	e0ca                	sd	s2,64(sp)
       a:	fc4e                	sd	s3,56(sp)
       c:	f852                	sd	s4,48(sp)
       e:	1080                	addi	s0,sp,96
  uint64 addrs[] = {0x80000000LL, 0x3fffffe000, 0x3ffffff000, 0x4000000000,
      10:	00008797          	auipc	a5,0x8
      14:	6e078793          	addi	a5,a5,1760 # 86f0 <malloc+0x2a48>
      18:	638c                	ld	a1,0(a5)
      1a:	6790                	ld	a2,8(a5)
      1c:	6b94                	ld	a3,16(a5)
      1e:	6f98                	ld	a4,24(a5)
      20:	fab43423          	sd	a1,-88(s0)
      24:	fac43823          	sd	a2,-80(s0)
      28:	fad43c23          	sd	a3,-72(s0)
      2c:	fce43023          	sd	a4,-64(s0)
      30:	739c                	ld	a5,32(a5)
      32:	fcf43423          	sd	a5,-56(s0)
                    0xffffffffffffffff};

  for (int ai = 0; ai < sizeof(addrs) / sizeof(addrs[0]); ai++) {
      36:	fa840493          	addi	s1,s0,-88
      3a:	fd040a13          	addi	s4,s0,-48
    uint64 addr = addrs[ai];

    int fd = open((char *)addr, O_CREATE | O_WRONLY);
      3e:	20100993          	li	s3,513
      42:	0004b903          	ld	s2,0(s1)
      46:	85ce                	mv	a1,s3
      48:	854a                	mv	a0,s2
      4a:	764050ef          	jal	57ae <open>
    if (fd >= 0) {
      4e:	00055d63          	bgez	a0,68 <copyinstr1+0x68>
  for (int ai = 0; ai < sizeof(addrs) / sizeof(addrs[0]); ai++) {
      52:	04a1                	addi	s1,s1,8
      54:	ff4497e3          	bne	s1,s4,42 <copyinstr1+0x42>
      printf("open(%p) returned %d, not -1\n", (void *)addr, fd);
      exit(1);
    }
  }
}
      58:	60e6                	ld	ra,88(sp)
      5a:	6446                	ld	s0,80(sp)
      5c:	64a6                	ld	s1,72(sp)
      5e:	6906                	ld	s2,64(sp)
      60:	79e2                	ld	s3,56(sp)
      62:	7a42                	ld	s4,48(sp)
      64:	6125                	addi	sp,sp,96
      66:	8082                	ret
      printf("open(%p) returned %d, not -1\n", (void *)addr, fd);
      68:	862a                	mv	a2,a0
      6a:	85ca                	mv	a1,s2
      6c:	00006517          	auipc	a0,0x6
      70:	d3450513          	addi	a0,a0,-716 # 5da0 <malloc+0xf8>
      74:	379050ef          	jal	5bec <printf>
      exit(1);
      78:	4505                	li	a0,1
      7a:	6f4050ef          	jal	576e <exit>

000000000000007e <bsstest>:
void
bsstest(char *s)
{
  int i;

  for (i = 0; i < sizeof(uninit); i++) {
      7e:	0000a797          	auipc	a5,0xa
      82:	56a78793          	addi	a5,a5,1386 # a5e8 <uninit>
      86:	0000d697          	auipc	a3,0xd
      8a:	c7268693          	addi	a3,a3,-910 # ccf8 <buf>
    if (uninit[i] != '\0') {
      8e:	0007c703          	lbu	a4,0(a5)
      92:	e709                	bnez	a4,9c <bsstest+0x1e>
  for (i = 0; i < sizeof(uninit); i++) {
      94:	0785                	addi	a5,a5,1
      96:	fed79ce3          	bne	a5,a3,8e <bsstest+0x10>
      9a:	8082                	ret
{
      9c:	1141                	addi	sp,sp,-16
      9e:	e406                	sd	ra,8(sp)
      a0:	e022                	sd	s0,0(sp)
      a2:	0800                	addi	s0,sp,16
      printf("%s: bss test failed\n", s);
      a4:	85aa                	mv	a1,a0
      a6:	00006517          	auipc	a0,0x6
      aa:	d1a50513          	addi	a0,a0,-742 # 5dc0 <malloc+0x118>
      ae:	33f050ef          	jal	5bec <printf>
      exit(1);
      b2:	4505                	li	a0,1
      b4:	6ba050ef          	jal	576e <exit>

00000000000000b8 <opentest>:
{
      b8:	1101                	addi	sp,sp,-32
      ba:	ec06                	sd	ra,24(sp)
      bc:	e822                	sd	s0,16(sp)
      be:	e426                	sd	s1,8(sp)
      c0:	1000                	addi	s0,sp,32
      c2:	84aa                	mv	s1,a0
  fd = open("echo", 0);
      c4:	4581                	li	a1,0
      c6:	00006517          	auipc	a0,0x6
      ca:	d1250513          	addi	a0,a0,-750 # 5dd8 <malloc+0x130>
      ce:	6e0050ef          	jal	57ae <open>
  if (fd < 0) {
      d2:	02054263          	bltz	a0,f6 <opentest+0x3e>
  close(fd);
      d6:	6c0050ef          	jal	5796 <close>
  fd = open("doesnotexist", 0);
      da:	4581                	li	a1,0
      dc:	00006517          	auipc	a0,0x6
      e0:	d1c50513          	addi	a0,a0,-740 # 5df8 <malloc+0x150>
      e4:	6ca050ef          	jal	57ae <open>
  if (fd >= 0) {
      e8:	02055163          	bgez	a0,10a <opentest+0x52>
}
      ec:	60e2                	ld	ra,24(sp)
      ee:	6442                	ld	s0,16(sp)
      f0:	64a2                	ld	s1,8(sp)
      f2:	6105                	addi	sp,sp,32
      f4:	8082                	ret
    printf("%s: open echo failed!\n", s);
      f6:	85a6                	mv	a1,s1
      f8:	00006517          	auipc	a0,0x6
      fc:	ce850513          	addi	a0,a0,-792 # 5de0 <malloc+0x138>
     100:	2ed050ef          	jal	5bec <printf>
    exit(1);
     104:	4505                	li	a0,1
     106:	668050ef          	jal	576e <exit>
    printf("%s: open doesnotexist succeeded!\n", s);
     10a:	85a6                	mv	a1,s1
     10c:	00006517          	auipc	a0,0x6
     110:	cfc50513          	addi	a0,a0,-772 # 5e08 <malloc+0x160>
     114:	2d9050ef          	jal	5bec <printf>
    exit(1);
     118:	4505                	li	a0,1
     11a:	654050ef          	jal	576e <exit>

000000000000011e <truncate2>:
{
     11e:	7179                	addi	sp,sp,-48
     120:	f406                	sd	ra,40(sp)
     122:	f022                	sd	s0,32(sp)
     124:	ec26                	sd	s1,24(sp)
     126:	e84a                	sd	s2,16(sp)
     128:	e44e                	sd	s3,8(sp)
     12a:	1800                	addi	s0,sp,48
     12c:	89aa                	mv	s3,a0
  unlink("truncfile");
     12e:	00006517          	auipc	a0,0x6
     132:	d0250513          	addi	a0,a0,-766 # 5e30 <malloc+0x188>
     136:	688050ef          	jal	57be <unlink>
  int fd1 = open("truncfile", O_CREATE | O_TRUNC | O_WRONLY);
     13a:	60100593          	li	a1,1537
     13e:	00006517          	auipc	a0,0x6
     142:	cf250513          	addi	a0,a0,-782 # 5e30 <malloc+0x188>
     146:	668050ef          	jal	57ae <open>
     14a:	84aa                	mv	s1,a0
  write(fd1, "abcd", 4);
     14c:	4611                	li	a2,4
     14e:	00006597          	auipc	a1,0x6
     152:	cf258593          	addi	a1,a1,-782 # 5e40 <malloc+0x198>
     156:	638050ef          	jal	578e <write>
  int fd2 = open("truncfile", O_TRUNC | O_WRONLY);
     15a:	40100593          	li	a1,1025
     15e:	00006517          	auipc	a0,0x6
     162:	cd250513          	addi	a0,a0,-814 # 5e30 <malloc+0x188>
     166:	648050ef          	jal	57ae <open>
     16a:	892a                	mv	s2,a0
  int n = write(fd1, "x", 1);
     16c:	4605                	li	a2,1
     16e:	00006597          	auipc	a1,0x6
     172:	cda58593          	addi	a1,a1,-806 # 5e48 <malloc+0x1a0>
     176:	8526                	mv	a0,s1
     178:	616050ef          	jal	578e <write>
  if (n != -1) {
     17c:	57fd                	li	a5,-1
     17e:	02f51563          	bne	a0,a5,1a8 <truncate2+0x8a>
  unlink("truncfile");
     182:	00006517          	auipc	a0,0x6
     186:	cae50513          	addi	a0,a0,-850 # 5e30 <malloc+0x188>
     18a:	634050ef          	jal	57be <unlink>
  close(fd1);
     18e:	8526                	mv	a0,s1
     190:	606050ef          	jal	5796 <close>
  close(fd2);
     194:	854a                	mv	a0,s2
     196:	600050ef          	jal	5796 <close>
}
     19a:	70a2                	ld	ra,40(sp)
     19c:	7402                	ld	s0,32(sp)
     19e:	64e2                	ld	s1,24(sp)
     1a0:	6942                	ld	s2,16(sp)
     1a2:	69a2                	ld	s3,8(sp)
     1a4:	6145                	addi	sp,sp,48
     1a6:	8082                	ret
    printf("%s: write returned %d, expected -1\n", s, n);
     1a8:	862a                	mv	a2,a0
     1aa:	85ce                	mv	a1,s3
     1ac:	00006517          	auipc	a0,0x6
     1b0:	ca450513          	addi	a0,a0,-860 # 5e50 <malloc+0x1a8>
     1b4:	239050ef          	jal	5bec <printf>
    exit(1);
     1b8:	4505                	li	a0,1
     1ba:	5b4050ef          	jal	576e <exit>

00000000000001be <createtest>:
{
     1be:	7139                	addi	sp,sp,-64
     1c0:	fc06                	sd	ra,56(sp)
     1c2:	f822                	sd	s0,48(sp)
     1c4:	f426                	sd	s1,40(sp)
     1c6:	f04a                	sd	s2,32(sp)
     1c8:	ec4e                	sd	s3,24(sp)
     1ca:	e852                	sd	s4,16(sp)
     1cc:	0080                	addi	s0,sp,64
  name[0] = 'a';
     1ce:	06100793          	li	a5,97
     1d2:	fcf40423          	sb	a5,-56(s0)
  name[2] = '\0';
     1d6:	fc040523          	sb	zero,-54(s0)
     1da:	03000493          	li	s1,48
    fd = open(name, O_CREATE | O_RDWR);
     1de:	fc840a13          	addi	s4,s0,-56
     1e2:	20200993          	li	s3,514
  for (i = 0; i < N; i++) {
     1e6:	06400913          	li	s2,100
    name[1] = '0' + i;
     1ea:	fc9404a3          	sb	s1,-55(s0)
    fd = open(name, O_CREATE | O_RDWR);
     1ee:	85ce                	mv	a1,s3
     1f0:	8552                	mv	a0,s4
     1f2:	5bc050ef          	jal	57ae <open>
    close(fd);
     1f6:	5a0050ef          	jal	5796 <close>
  for (i = 0; i < N; i++) {
     1fa:	2485                	addiw	s1,s1,1
     1fc:	0ff4f493          	zext.b	s1,s1
     200:	ff2495e3          	bne	s1,s2,1ea <createtest+0x2c>
  name[0] = 'a';
     204:	06100793          	li	a5,97
     208:	fcf40423          	sb	a5,-56(s0)
  name[2] = '\0';
     20c:	fc040523          	sb	zero,-54(s0)
     210:	03000493          	li	s1,48
    unlink(name);
     214:	fc840993          	addi	s3,s0,-56
  for (i = 0; i < N; i++) {
     218:	06400913          	li	s2,100
    name[1] = '0' + i;
     21c:	fc9404a3          	sb	s1,-55(s0)
    unlink(name);
     220:	854e                	mv	a0,s3
     222:	59c050ef          	jal	57be <unlink>
  for (i = 0; i < N; i++) {
     226:	2485                	addiw	s1,s1,1
     228:	0ff4f493          	zext.b	s1,s1
     22c:	ff2498e3          	bne	s1,s2,21c <createtest+0x5e>
}
     230:	70e2                	ld	ra,56(sp)
     232:	7442                	ld	s0,48(sp)
     234:	74a2                	ld	s1,40(sp)
     236:	7902                	ld	s2,32(sp)
     238:	69e2                	ld	s3,24(sp)
     23a:	6a42                	ld	s4,16(sp)
     23c:	6121                	addi	sp,sp,64
     23e:	8082                	ret

0000000000000240 <bigwrite>:
{
     240:	711d                	addi	sp,sp,-96
     242:	ec86                	sd	ra,88(sp)
     244:	e8a2                	sd	s0,80(sp)
     246:	e4a6                	sd	s1,72(sp)
     248:	e0ca                	sd	s2,64(sp)
     24a:	fc4e                	sd	s3,56(sp)
     24c:	f852                	sd	s4,48(sp)
     24e:	f456                	sd	s5,40(sp)
     250:	f05a                	sd	s6,32(sp)
     252:	ec5e                	sd	s7,24(sp)
     254:	e862                	sd	s8,16(sp)
     256:	e466                	sd	s9,8(sp)
     258:	1080                	addi	s0,sp,96
     25a:	8caa                	mv	s9,a0
  unlink("bigwrite");
     25c:	00006517          	auipc	a0,0x6
     260:	c1c50513          	addi	a0,a0,-996 # 5e78 <malloc+0x1d0>
     264:	55a050ef          	jal	57be <unlink>
  for (sz = 499; sz < (MAXOPBLOCKS + 2) * BSIZE; sz += 471) {
     268:	1f300493          	li	s1,499
    fd = open("bigwrite", O_CREATE | O_RDWR);
     26c:	20200b93          	li	s7,514
     270:	00006a17          	auipc	s4,0x6
     274:	c08a0a13          	addi	s4,s4,-1016 # 5e78 <malloc+0x1d0>
    if (fd < 0) {
     278:	4b09                	li	s6,2
      int cc = write(fd, buf, sz);
     27a:	0000d997          	auipc	s3,0xd
     27e:	a7e98993          	addi	s3,s3,-1410 # ccf8 <buf>
  for (sz = 499; sz < (MAXOPBLOCKS + 2) * BSIZE; sz += 471) {
     282:	6a8d                	lui	s5,0x3
     284:	1c9a8a93          	addi	s5,s5,457 # 31c9 <rmdot+0x55>
    fd = open("bigwrite", O_CREATE | O_RDWR);
     288:	85de                	mv	a1,s7
     28a:	8552                	mv	a0,s4
     28c:	522050ef          	jal	57ae <open>
     290:	892a                	mv	s2,a0
    if (fd < 0) {
     292:	04054463          	bltz	a0,2da <bigwrite+0x9a>
     296:	8c5a                	mv	s8,s6
      int cc = write(fd, buf, sz);
     298:	8626                	mv	a2,s1
     29a:	85ce                	mv	a1,s3
     29c:	854a                	mv	a0,s2
     29e:	4f0050ef          	jal	578e <write>
      if (cc != sz) {
     2a2:	04951663          	bne	a0,s1,2ee <bigwrite+0xae>
    for (i = 0; i < 2; i++) {
     2a6:	3c7d                	addiw	s8,s8,-1
     2a8:	fe0c18e3          	bnez	s8,298 <bigwrite+0x58>
    close(fd);
     2ac:	854a                	mv	a0,s2
     2ae:	4e8050ef          	jal	5796 <close>
    unlink("bigwrite");
     2b2:	8552                	mv	a0,s4
     2b4:	50a050ef          	jal	57be <unlink>
  for (sz = 499; sz < (MAXOPBLOCKS + 2) * BSIZE; sz += 471) {
     2b8:	1d74849b          	addiw	s1,s1,471
     2bc:	fd5496e3          	bne	s1,s5,288 <bigwrite+0x48>
}
     2c0:	60e6                	ld	ra,88(sp)
     2c2:	6446                	ld	s0,80(sp)
     2c4:	64a6                	ld	s1,72(sp)
     2c6:	6906                	ld	s2,64(sp)
     2c8:	79e2                	ld	s3,56(sp)
     2ca:	7a42                	ld	s4,48(sp)
     2cc:	7aa2                	ld	s5,40(sp)
     2ce:	7b02                	ld	s6,32(sp)
     2d0:	6be2                	ld	s7,24(sp)
     2d2:	6c42                	ld	s8,16(sp)
     2d4:	6ca2                	ld	s9,8(sp)
     2d6:	6125                	addi	sp,sp,96
     2d8:	8082                	ret
      printf("%s: cannot create bigwrite\n", s);
     2da:	85e6                	mv	a1,s9
     2dc:	00006517          	auipc	a0,0x6
     2e0:	bac50513          	addi	a0,a0,-1108 # 5e88 <malloc+0x1e0>
     2e4:	109050ef          	jal	5bec <printf>
      exit(1);
     2e8:	4505                	li	a0,1
     2ea:	484050ef          	jal	576e <exit>
        printf("%s: write(%d) ret %d\n", s, sz, cc);
     2ee:	86aa                	mv	a3,a0
     2f0:	8626                	mv	a2,s1
     2f2:	85e6                	mv	a1,s9
     2f4:	00006517          	auipc	a0,0x6
     2f8:	bb450513          	addi	a0,a0,-1100 # 5ea8 <malloc+0x200>
     2fc:	0f1050ef          	jal	5bec <printf>
        exit(1);
     300:	4505                	li	a0,1
     302:	46c050ef          	jal	576e <exit>

0000000000000306 <badwrite>:
// file is deleted? if the kernel has this bug, it will panic: balloc:
// out of blocks. assumed_free may need to be raised to be more than
// the number of free blocks. this test takes a long time.
void
badwrite(char *s)
{
     306:	7139                	addi	sp,sp,-64
     308:	fc06                	sd	ra,56(sp)
     30a:	f822                	sd	s0,48(sp)
     30c:	f426                	sd	s1,40(sp)
     30e:	f04a                	sd	s2,32(sp)
     310:	ec4e                	sd	s3,24(sp)
     312:	e852                	sd	s4,16(sp)
     314:	e456                	sd	s5,8(sp)
     316:	e05a                	sd	s6,0(sp)
     318:	0080                	addi	s0,sp,64
  int assumed_free = 600;

  unlink("junk");
     31a:	00006517          	auipc	a0,0x6
     31e:	ba650513          	addi	a0,a0,-1114 # 5ec0 <malloc+0x218>
     322:	49c050ef          	jal	57be <unlink>
     326:	25800913          	li	s2,600
  for (int i = 0; i < assumed_free; i++) {
    int fd = open("junk", O_CREATE | O_WRONLY);
     32a:	20100a93          	li	s5,513
     32e:	00006997          	auipc	s3,0x6
     332:	b9298993          	addi	s3,s3,-1134 # 5ec0 <malloc+0x218>
    if (fd < 0) {
      printf("open junk failed\n");
      exit(1);
    }
    write(fd, (char *)0xffffffffffL, 1);
     336:	4b05                	li	s6,1
     338:	5a7d                	li	s4,-1
     33a:	018a5a13          	srli	s4,s4,0x18
    int fd = open("junk", O_CREATE | O_WRONLY);
     33e:	85d6                	mv	a1,s5
     340:	854e                	mv	a0,s3
     342:	46c050ef          	jal	57ae <open>
     346:	84aa                	mv	s1,a0
    if (fd < 0) {
     348:	04054d63          	bltz	a0,3a2 <badwrite+0x9c>
    write(fd, (char *)0xffffffffffL, 1);
     34c:	865a                	mv	a2,s6
     34e:	85d2                	mv	a1,s4
     350:	43e050ef          	jal	578e <write>
    close(fd);
     354:	8526                	mv	a0,s1
     356:	440050ef          	jal	5796 <close>
    unlink("junk");
     35a:	854e                	mv	a0,s3
     35c:	462050ef          	jal	57be <unlink>
  for (int i = 0; i < assumed_free; i++) {
     360:	397d                	addiw	s2,s2,-1
     362:	fc091ee3          	bnez	s2,33e <badwrite+0x38>
  }

  int fd = open("junk", O_CREATE | O_WRONLY);
     366:	20100593          	li	a1,513
     36a:	00006517          	auipc	a0,0x6
     36e:	b5650513          	addi	a0,a0,-1194 # 5ec0 <malloc+0x218>
     372:	43c050ef          	jal	57ae <open>
     376:	84aa                	mv	s1,a0
  if (fd < 0) {
     378:	02054e63          	bltz	a0,3b4 <badwrite+0xae>
    printf("open junk failed\n");
    exit(1);
  }
  if (write(fd, "x", 1) != 1) {
     37c:	4605                	li	a2,1
     37e:	00006597          	auipc	a1,0x6
     382:	aca58593          	addi	a1,a1,-1334 # 5e48 <malloc+0x1a0>
     386:	408050ef          	jal	578e <write>
     38a:	4785                	li	a5,1
     38c:	02f50d63          	beq	a0,a5,3c6 <badwrite+0xc0>
    printf("write failed\n");
     390:	00006517          	auipc	a0,0x6
     394:	b5050513          	addi	a0,a0,-1200 # 5ee0 <malloc+0x238>
     398:	055050ef          	jal	5bec <printf>
    exit(1);
     39c:	4505                	li	a0,1
     39e:	3d0050ef          	jal	576e <exit>
      printf("open junk failed\n");
     3a2:	00006517          	auipc	a0,0x6
     3a6:	b2650513          	addi	a0,a0,-1242 # 5ec8 <malloc+0x220>
     3aa:	043050ef          	jal	5bec <printf>
      exit(1);
     3ae:	4505                	li	a0,1
     3b0:	3be050ef          	jal	576e <exit>
    printf("open junk failed\n");
     3b4:	00006517          	auipc	a0,0x6
     3b8:	b1450513          	addi	a0,a0,-1260 # 5ec8 <malloc+0x220>
     3bc:	031050ef          	jal	5bec <printf>
    exit(1);
     3c0:	4505                	li	a0,1
     3c2:	3ac050ef          	jal	576e <exit>
  }
  close(fd);
     3c6:	8526                	mv	a0,s1
     3c8:	3ce050ef          	jal	5796 <close>
  unlink("junk");
     3cc:	00006517          	auipc	a0,0x6
     3d0:	af450513          	addi	a0,a0,-1292 # 5ec0 <malloc+0x218>
     3d4:	3ea050ef          	jal	57be <unlink>

  exit(0);
     3d8:	4501                	li	a0,0
     3da:	394050ef          	jal	576e <exit>

00000000000003de <outofinodes>:
  }
}

void
outofinodes(char *s)
{
     3de:	711d                	addi	sp,sp,-96
     3e0:	ec86                	sd	ra,88(sp)
     3e2:	e8a2                	sd	s0,80(sp)
     3e4:	e4a6                	sd	s1,72(sp)
     3e6:	e0ca                	sd	s2,64(sp)
     3e8:	fc4e                	sd	s3,56(sp)
     3ea:	f852                	sd	s4,48(sp)
     3ec:	f456                	sd	s5,40(sp)
     3ee:	1080                	addi	s0,sp,96
  int nzz = 32 * 32;
  for (int i = 0; i < nzz; i++) {
     3f0:	4481                	li	s1,0
    char name[32];
    name[0] = 'z';
     3f2:	07a00993          	li	s3,122
    name[1] = 'z';
    name[2] = '0' + (i / 32);
    name[3] = '0' + (i % 32);
    name[4] = '\0';
    unlink(name);
     3f6:	fa040913          	addi	s2,s0,-96
    int fd = open(name, O_CREATE | O_RDWR | O_TRUNC);
     3fa:	60200a13          	li	s4,1538
  for (int i = 0; i < nzz; i++) {
     3fe:	40000a93          	li	s5,1024
    name[0] = 'z';
     402:	fb340023          	sb	s3,-96(s0)
    name[1] = 'z';
     406:	fb3400a3          	sb	s3,-95(s0)
    name[2] = '0' + (i / 32);
     40a:	41f4d71b          	sraiw	a4,s1,0x1f
     40e:	01b7571b          	srliw	a4,a4,0x1b
     412:	009707bb          	addw	a5,a4,s1
     416:	4057d69b          	sraiw	a3,a5,0x5
     41a:	0306869b          	addiw	a3,a3,48
     41e:	fad40123          	sb	a3,-94(s0)
    name[3] = '0' + (i % 32);
     422:	8bfd                	andi	a5,a5,31
     424:	9f99                	subw	a5,a5,a4
     426:	0307879b          	addiw	a5,a5,48
     42a:	faf401a3          	sb	a5,-93(s0)
    name[4] = '\0';
     42e:	fa040223          	sb	zero,-92(s0)
    unlink(name);
     432:	854a                	mv	a0,s2
     434:	38a050ef          	jal	57be <unlink>
    int fd = open(name, O_CREATE | O_RDWR | O_TRUNC);
     438:	85d2                	mv	a1,s4
     43a:	854a                	mv	a0,s2
     43c:	372050ef          	jal	57ae <open>
    if (fd < 0) {
     440:	00054763          	bltz	a0,44e <outofinodes+0x70>
      // failure is eventually expected.
      break;
    }
    close(fd);
     444:	352050ef          	jal	5796 <close>
  for (int i = 0; i < nzz; i++) {
     448:	2485                	addiw	s1,s1,1
     44a:	fb549ce3          	bne	s1,s5,402 <outofinodes+0x24>
  }

  for (int i = 0; i < nzz; i++) {
     44e:	4481                	li	s1,0
    char name[32];
    name[0] = 'z';
     450:	07a00913          	li	s2,122
    name[1] = 'z';
    name[2] = '0' + (i / 32);
    name[3] = '0' + (i % 32);
    name[4] = '\0';
    unlink(name);
     454:	fa040a13          	addi	s4,s0,-96
  for (int i = 0; i < nzz; i++) {
     458:	40000993          	li	s3,1024
    name[0] = 'z';
     45c:	fb240023          	sb	s2,-96(s0)
    name[1] = 'z';
     460:	fb2400a3          	sb	s2,-95(s0)
    name[2] = '0' + (i / 32);
     464:	41f4d71b          	sraiw	a4,s1,0x1f
     468:	01b7571b          	srliw	a4,a4,0x1b
     46c:	009707bb          	addw	a5,a4,s1
     470:	4057d69b          	sraiw	a3,a5,0x5
     474:	0306869b          	addiw	a3,a3,48
     478:	fad40123          	sb	a3,-94(s0)
    name[3] = '0' + (i % 32);
     47c:	8bfd                	andi	a5,a5,31
     47e:	9f99                	subw	a5,a5,a4
     480:	0307879b          	addiw	a5,a5,48
     484:	faf401a3          	sb	a5,-93(s0)
    name[4] = '\0';
     488:	fa040223          	sb	zero,-92(s0)
    unlink(name);
     48c:	8552                	mv	a0,s4
     48e:	330050ef          	jal	57be <unlink>
  for (int i = 0; i < nzz; i++) {
     492:	2485                	addiw	s1,s1,1
     494:	fd3494e3          	bne	s1,s3,45c <outofinodes+0x7e>
  }
}
     498:	60e6                	ld	ra,88(sp)
     49a:	6446                	ld	s0,80(sp)
     49c:	64a6                	ld	s1,72(sp)
     49e:	6906                	ld	s2,64(sp)
     4a0:	79e2                	ld	s3,56(sp)
     4a2:	7a42                	ld	s4,48(sp)
     4a4:	7aa2                	ld	s5,40(sp)
     4a6:	6125                	addi	sp,sp,96
     4a8:	8082                	ret

00000000000004aa <copyin>:
{
     4aa:	7175                	addi	sp,sp,-144
     4ac:	e506                	sd	ra,136(sp)
     4ae:	e122                	sd	s0,128(sp)
     4b0:	fca6                	sd	s1,120(sp)
     4b2:	f8ca                	sd	s2,112(sp)
     4b4:	f4ce                	sd	s3,104(sp)
     4b6:	f0d2                	sd	s4,96(sp)
     4b8:	ecd6                	sd	s5,88(sp)
     4ba:	e8da                	sd	s6,80(sp)
     4bc:	e4de                	sd	s7,72(sp)
     4be:	e0e2                	sd	s8,64(sp)
     4c0:	fc66                	sd	s9,56(sp)
     4c2:	0900                	addi	s0,sp,144
  uint64 addrs[] = {0x80000000LL, 0x3fffffe000, 0x3ffffff000, 0x4000000000,
     4c4:	00008797          	auipc	a5,0x8
     4c8:	22c78793          	addi	a5,a5,556 # 86f0 <malloc+0x2a48>
     4cc:	638c                	ld	a1,0(a5)
     4ce:	6790                	ld	a2,8(a5)
     4d0:	6b94                	ld	a3,16(a5)
     4d2:	6f98                	ld	a4,24(a5)
     4d4:	f6b43c23          	sd	a1,-136(s0)
     4d8:	f8c43023          	sd	a2,-128(s0)
     4dc:	f8d43423          	sd	a3,-120(s0)
     4e0:	f8e43823          	sd	a4,-112(s0)
     4e4:	739c                	ld	a5,32(a5)
     4e6:	f8f43c23          	sd	a5,-104(s0)
  for (int ai = 0; ai < sizeof(addrs) / sizeof(addrs[0]); ai++) {
     4ea:	f7840913          	addi	s2,s0,-136
     4ee:	fa040c93          	addi	s9,s0,-96
    int fd = open("copyin1", O_CREATE | O_WRONLY);
     4f2:	20100b13          	li	s6,513
     4f6:	00006a97          	auipc	s5,0x6
     4fa:	9faa8a93          	addi	s5,s5,-1542 # 5ef0 <malloc+0x248>
    int n = write(fd, (void *)addr, 8192);
     4fe:	6a09                	lui	s4,0x2
    n = write(1, (char *)addr, 8192);
     500:	4c05                	li	s8,1
    if (pipe(fds) < 0) {
     502:	f7040b93          	addi	s7,s0,-144
    uint64 addr = addrs[ai];
     506:	00093983          	ld	s3,0(s2)
    int fd = open("copyin1", O_CREATE | O_WRONLY);
     50a:	85da                	mv	a1,s6
     50c:	8556                	mv	a0,s5
     50e:	2a0050ef          	jal	57ae <open>
     512:	84aa                	mv	s1,a0
    if (fd < 0) {
     514:	06054a63          	bltz	a0,588 <copyin+0xde>
    int n = write(fd, (void *)addr, 8192);
     518:	8652                	mv	a2,s4
     51a:	85ce                	mv	a1,s3
     51c:	272050ef          	jal	578e <write>
    if (n >= 0) {
     520:	06055d63          	bgez	a0,59a <copyin+0xf0>
    close(fd);
     524:	8526                	mv	a0,s1
     526:	270050ef          	jal	5796 <close>
    unlink("copyin1");
     52a:	8556                	mv	a0,s5
     52c:	292050ef          	jal	57be <unlink>
    n = write(1, (char *)addr, 8192);
     530:	8652                	mv	a2,s4
     532:	85ce                	mv	a1,s3
     534:	8562                	mv	a0,s8
     536:	258050ef          	jal	578e <write>
    if (n > 0) {
     53a:	06a04b63          	bgtz	a0,5b0 <copyin+0x106>
    if (pipe(fds) < 0) {
     53e:	855e                	mv	a0,s7
     540:	23e050ef          	jal	577e <pipe>
     544:	08054163          	bltz	a0,5c6 <copyin+0x11c>
    n = write(fds[1], (char *)addr, 8192);
     548:	8652                	mv	a2,s4
     54a:	85ce                	mv	a1,s3
     54c:	f7442503          	lw	a0,-140(s0)
     550:	23e050ef          	jal	578e <write>
    if (n > 0) {
     554:	08a04263          	bgtz	a0,5d8 <copyin+0x12e>
    close(fds[0]);
     558:	f7042503          	lw	a0,-144(s0)
     55c:	23a050ef          	jal	5796 <close>
    close(fds[1]);
     560:	f7442503          	lw	a0,-140(s0)
     564:	232050ef          	jal	5796 <close>
  for (int ai = 0; ai < sizeof(addrs) / sizeof(addrs[0]); ai++) {
     568:	0921                	addi	s2,s2,8
     56a:	f9991ee3          	bne	s2,s9,506 <copyin+0x5c>
}
     56e:	60aa                	ld	ra,136(sp)
     570:	640a                	ld	s0,128(sp)
     572:	74e6                	ld	s1,120(sp)
     574:	7946                	ld	s2,112(sp)
     576:	79a6                	ld	s3,104(sp)
     578:	7a06                	ld	s4,96(sp)
     57a:	6ae6                	ld	s5,88(sp)
     57c:	6b46                	ld	s6,80(sp)
     57e:	6ba6                	ld	s7,72(sp)
     580:	6c06                	ld	s8,64(sp)
     582:	7ce2                	ld	s9,56(sp)
     584:	6149                	addi	sp,sp,144
     586:	8082                	ret
      printf("open(copyin1) failed\n");
     588:	00006517          	auipc	a0,0x6
     58c:	97050513          	addi	a0,a0,-1680 # 5ef8 <malloc+0x250>
     590:	65c050ef          	jal	5bec <printf>
      exit(1);
     594:	4505                	li	a0,1
     596:	1d8050ef          	jal	576e <exit>
      printf("write(fd, %p, 8192) returned %d, not -1\n", (void *)addr, n);
     59a:	862a                	mv	a2,a0
     59c:	85ce                	mv	a1,s3
     59e:	00006517          	auipc	a0,0x6
     5a2:	97250513          	addi	a0,a0,-1678 # 5f10 <malloc+0x268>
     5a6:	646050ef          	jal	5bec <printf>
      exit(1);
     5aa:	4505                	li	a0,1
     5ac:	1c2050ef          	jal	576e <exit>
      printf("write(1, %p, 8192) returned %d, not -1 or 0\n", (void *)addr, n);
     5b0:	862a                	mv	a2,a0
     5b2:	85ce                	mv	a1,s3
     5b4:	00006517          	auipc	a0,0x6
     5b8:	98c50513          	addi	a0,a0,-1652 # 5f40 <malloc+0x298>
     5bc:	630050ef          	jal	5bec <printf>
      exit(1);
     5c0:	4505                	li	a0,1
     5c2:	1ac050ef          	jal	576e <exit>
      printf("pipe() failed\n");
     5c6:	00006517          	auipc	a0,0x6
     5ca:	9aa50513          	addi	a0,a0,-1622 # 5f70 <malloc+0x2c8>
     5ce:	61e050ef          	jal	5bec <printf>
      exit(1);
     5d2:	4505                	li	a0,1
     5d4:	19a050ef          	jal	576e <exit>
      printf("write(pipe, %p, 8192) returned %d, not -1 or 0\n", (void *)addr,
     5d8:	862a                	mv	a2,a0
     5da:	85ce                	mv	a1,s3
     5dc:	00006517          	auipc	a0,0x6
     5e0:	9a450513          	addi	a0,a0,-1628 # 5f80 <malloc+0x2d8>
     5e4:	608050ef          	jal	5bec <printf>
      exit(1);
     5e8:	4505                	li	a0,1
     5ea:	184050ef          	jal	576e <exit>

00000000000005ee <copyout>:
{
     5ee:	7135                	addi	sp,sp,-160
     5f0:	ed06                	sd	ra,152(sp)
     5f2:	e922                	sd	s0,144(sp)
     5f4:	e526                	sd	s1,136(sp)
     5f6:	e14a                	sd	s2,128(sp)
     5f8:	fcce                	sd	s3,120(sp)
     5fa:	f8d2                	sd	s4,112(sp)
     5fc:	f4d6                	sd	s5,104(sp)
     5fe:	f0da                	sd	s6,96(sp)
     600:	ecde                	sd	s7,88(sp)
     602:	e8e2                	sd	s8,80(sp)
     604:	e4e6                	sd	s9,72(sp)
     606:	1100                	addi	s0,sp,160
  uint64 addrs[] = {0LL,          0x80000000LL, 0x3fffffe000,
     608:	00008797          	auipc	a5,0x8
     60c:	0e878793          	addi	a5,a5,232 # 86f0 <malloc+0x2a48>
     610:	7788                	ld	a0,40(a5)
     612:	7b8c                	ld	a1,48(a5)
     614:	7f90                	ld	a2,56(a5)
     616:	63b4                	ld	a3,64(a5)
     618:	67b8                	ld	a4,72(a5)
     61a:	f6a43823          	sd	a0,-144(s0)
     61e:	f6b43c23          	sd	a1,-136(s0)
     622:	f8c43023          	sd	a2,-128(s0)
     626:	f8d43423          	sd	a3,-120(s0)
     62a:	f8e43823          	sd	a4,-112(s0)
     62e:	6bbc                	ld	a5,80(a5)
     630:	f8f43c23          	sd	a5,-104(s0)
  for (int ai = 0; ai < sizeof(addrs) / sizeof(addrs[0]); ai++) {
     634:	f7040913          	addi	s2,s0,-144
     638:	fa040c93          	addi	s9,s0,-96
    int fd = open("README", 0);
     63c:	00006b17          	auipc	s6,0x6
     640:	974b0b13          	addi	s6,s6,-1676 # 5fb0 <malloc+0x308>
    int n = read(fd, (void *)addr, 8192);
     644:	6a89                	lui	s5,0x2
    if (pipe(fds) < 0) {
     646:	f6840c13          	addi	s8,s0,-152
    n = write(fds[1], "x", 1);
     64a:	4a05                	li	s4,1
     64c:	00005b97          	auipc	s7,0x5
     650:	7fcb8b93          	addi	s7,s7,2044 # 5e48 <malloc+0x1a0>
    uint64 addr = addrs[ai];
     654:	00093983          	ld	s3,0(s2)
    int fd = open("README", 0);
     658:	4581                	li	a1,0
     65a:	855a                	mv	a0,s6
     65c:	152050ef          	jal	57ae <open>
     660:	84aa                	mv	s1,a0
    if (fd < 0) {
     662:	06054863          	bltz	a0,6d2 <copyout+0xe4>
    int n = read(fd, (void *)addr, 8192);
     666:	8656                	mv	a2,s5
     668:	85ce                	mv	a1,s3
     66a:	11c050ef          	jal	5786 <read>
    if (n > 0) {
     66e:	06a04b63          	bgtz	a0,6e4 <copyout+0xf6>
    close(fd);
     672:	8526                	mv	a0,s1
     674:	122050ef          	jal	5796 <close>
    if (pipe(fds) < 0) {
     678:	8562                	mv	a0,s8
     67a:	104050ef          	jal	577e <pipe>
     67e:	06054e63          	bltz	a0,6fa <copyout+0x10c>
    n = write(fds[1], "x", 1);
     682:	8652                	mv	a2,s4
     684:	85de                	mv	a1,s7
     686:	f6c42503          	lw	a0,-148(s0)
     68a:	104050ef          	jal	578e <write>
    if (n != 1) {
     68e:	07451f63          	bne	a0,s4,70c <copyout+0x11e>
    n = read(fds[0], (void *)addr, 8192);
     692:	8656                	mv	a2,s5
     694:	85ce                	mv	a1,s3
     696:	f6842503          	lw	a0,-152(s0)
     69a:	0ec050ef          	jal	5786 <read>
    if (n > 0) {
     69e:	08a04063          	bgtz	a0,71e <copyout+0x130>
    close(fds[0]);
     6a2:	f6842503          	lw	a0,-152(s0)
     6a6:	0f0050ef          	jal	5796 <close>
    close(fds[1]);
     6aa:	f6c42503          	lw	a0,-148(s0)
     6ae:	0e8050ef          	jal	5796 <close>
  for (int ai = 0; ai < sizeof(addrs) / sizeof(addrs[0]); ai++) {
     6b2:	0921                	addi	s2,s2,8
     6b4:	fb9910e3          	bne	s2,s9,654 <copyout+0x66>
}
     6b8:	60ea                	ld	ra,152(sp)
     6ba:	644a                	ld	s0,144(sp)
     6bc:	64aa                	ld	s1,136(sp)
     6be:	690a                	ld	s2,128(sp)
     6c0:	79e6                	ld	s3,120(sp)
     6c2:	7a46                	ld	s4,112(sp)
     6c4:	7aa6                	ld	s5,104(sp)
     6c6:	7b06                	ld	s6,96(sp)
     6c8:	6be6                	ld	s7,88(sp)
     6ca:	6c46                	ld	s8,80(sp)
     6cc:	6ca6                	ld	s9,72(sp)
     6ce:	610d                	addi	sp,sp,160
     6d0:	8082                	ret
      printf("open(README) failed\n");
     6d2:	00006517          	auipc	a0,0x6
     6d6:	8e650513          	addi	a0,a0,-1818 # 5fb8 <malloc+0x310>
     6da:	512050ef          	jal	5bec <printf>
      exit(1);
     6de:	4505                	li	a0,1
     6e0:	08e050ef          	jal	576e <exit>
      printf("read(fd, %p, 8192) returned %d, not -1 or 0\n", (void *)addr, n);
     6e4:	862a                	mv	a2,a0
     6e6:	85ce                	mv	a1,s3
     6e8:	00006517          	auipc	a0,0x6
     6ec:	8e850513          	addi	a0,a0,-1816 # 5fd0 <malloc+0x328>
     6f0:	4fc050ef          	jal	5bec <printf>
      exit(1);
     6f4:	4505                	li	a0,1
     6f6:	078050ef          	jal	576e <exit>
      printf("pipe() failed\n");
     6fa:	00006517          	auipc	a0,0x6
     6fe:	87650513          	addi	a0,a0,-1930 # 5f70 <malloc+0x2c8>
     702:	4ea050ef          	jal	5bec <printf>
      exit(1);
     706:	4505                	li	a0,1
     708:	066050ef          	jal	576e <exit>
      printf("pipe write failed\n");
     70c:	00006517          	auipc	a0,0x6
     710:	8f450513          	addi	a0,a0,-1804 # 6000 <malloc+0x358>
     714:	4d8050ef          	jal	5bec <printf>
      exit(1);
     718:	4505                	li	a0,1
     71a:	054050ef          	jal	576e <exit>
      printf("read(pipe, %p, 8192) returned %d, not -1 or 0\n", (void *)addr,
     71e:	862a                	mv	a2,a0
     720:	85ce                	mv	a1,s3
     722:	00006517          	auipc	a0,0x6
     726:	8f650513          	addi	a0,a0,-1802 # 6018 <malloc+0x370>
     72a:	4c2050ef          	jal	5bec <printf>
      exit(1);
     72e:	4505                	li	a0,1
     730:	03e050ef          	jal	576e <exit>

0000000000000734 <truncate1>:
{
     734:	711d                	addi	sp,sp,-96
     736:	ec86                	sd	ra,88(sp)
     738:	e8a2                	sd	s0,80(sp)
     73a:	e4a6                	sd	s1,72(sp)
     73c:	e0ca                	sd	s2,64(sp)
     73e:	fc4e                	sd	s3,56(sp)
     740:	f852                	sd	s4,48(sp)
     742:	f456                	sd	s5,40(sp)
     744:	1080                	addi	s0,sp,96
     746:	8a2a                	mv	s4,a0
  unlink("truncfile");
     748:	00005517          	auipc	a0,0x5
     74c:	6e850513          	addi	a0,a0,1768 # 5e30 <malloc+0x188>
     750:	06e050ef          	jal	57be <unlink>
  int fd1 = open("truncfile", O_CREATE | O_WRONLY | O_TRUNC);
     754:	60100593          	li	a1,1537
     758:	00005517          	auipc	a0,0x5
     75c:	6d850513          	addi	a0,a0,1752 # 5e30 <malloc+0x188>
     760:	04e050ef          	jal	57ae <open>
     764:	84aa                	mv	s1,a0
  write(fd1, "abcd", 4);
     766:	4611                	li	a2,4
     768:	00005597          	auipc	a1,0x5
     76c:	6d858593          	addi	a1,a1,1752 # 5e40 <malloc+0x198>
     770:	01e050ef          	jal	578e <write>
  close(fd1);
     774:	8526                	mv	a0,s1
     776:	020050ef          	jal	5796 <close>
  int fd2 = open("truncfile", O_RDONLY);
     77a:	4581                	li	a1,0
     77c:	00005517          	auipc	a0,0x5
     780:	6b450513          	addi	a0,a0,1716 # 5e30 <malloc+0x188>
     784:	02a050ef          	jal	57ae <open>
     788:	84aa                	mv	s1,a0
  int n = read(fd2, buf, sizeof(buf));
     78a:	02000613          	li	a2,32
     78e:	fa040593          	addi	a1,s0,-96
     792:	7f5040ef          	jal	5786 <read>
  if (n != 4) {
     796:	4791                	li	a5,4
     798:	0af51863          	bne	a0,a5,848 <truncate1+0x114>
  fd1 = open("truncfile", O_WRONLY | O_TRUNC);
     79c:	40100593          	li	a1,1025
     7a0:	00005517          	auipc	a0,0x5
     7a4:	69050513          	addi	a0,a0,1680 # 5e30 <malloc+0x188>
     7a8:	006050ef          	jal	57ae <open>
     7ac:	89aa                	mv	s3,a0
  int fd3 = open("truncfile", O_RDONLY);
     7ae:	4581                	li	a1,0
     7b0:	00005517          	auipc	a0,0x5
     7b4:	68050513          	addi	a0,a0,1664 # 5e30 <malloc+0x188>
     7b8:	7f7040ef          	jal	57ae <open>
     7bc:	892a                	mv	s2,a0
  n = read(fd3, buf, sizeof(buf));
     7be:	02000613          	li	a2,32
     7c2:	fa040593          	addi	a1,s0,-96
     7c6:	7c1040ef          	jal	5786 <read>
     7ca:	8aaa                	mv	s5,a0
  if (n != 0) {
     7cc:	e949                	bnez	a0,85e <truncate1+0x12a>
  n = read(fd2, buf, sizeof(buf));
     7ce:	02000613          	li	a2,32
     7d2:	fa040593          	addi	a1,s0,-96
     7d6:	8526                	mv	a0,s1
     7d8:	7af040ef          	jal	5786 <read>
     7dc:	8aaa                	mv	s5,a0
  if (n != 0) {
     7de:	e155                	bnez	a0,882 <truncate1+0x14e>
  write(fd1, "abcdef", 6);
     7e0:	4619                	li	a2,6
     7e2:	00006597          	auipc	a1,0x6
     7e6:	8c658593          	addi	a1,a1,-1850 # 60a8 <malloc+0x400>
     7ea:	854e                	mv	a0,s3
     7ec:	7a3040ef          	jal	578e <write>
  n = read(fd3, buf, sizeof(buf));
     7f0:	02000613          	li	a2,32
     7f4:	fa040593          	addi	a1,s0,-96
     7f8:	854a                	mv	a0,s2
     7fa:	78d040ef          	jal	5786 <read>
  if (n != 6) {
     7fe:	4799                	li	a5,6
     800:	0af51363          	bne	a0,a5,8a6 <truncate1+0x172>
  n = read(fd2, buf, sizeof(buf));
     804:	02000613          	li	a2,32
     808:	fa040593          	addi	a1,s0,-96
     80c:	8526                	mv	a0,s1
     80e:	779040ef          	jal	5786 <read>
  if (n != 2) {
     812:	4789                	li	a5,2
     814:	0af51463          	bne	a0,a5,8bc <truncate1+0x188>
  unlink("truncfile");
     818:	00005517          	auipc	a0,0x5
     81c:	61850513          	addi	a0,a0,1560 # 5e30 <malloc+0x188>
     820:	79f040ef          	jal	57be <unlink>
  close(fd1);
     824:	854e                	mv	a0,s3
     826:	771040ef          	jal	5796 <close>
  close(fd2);
     82a:	8526                	mv	a0,s1
     82c:	76b040ef          	jal	5796 <close>
  close(fd3);
     830:	854a                	mv	a0,s2
     832:	765040ef          	jal	5796 <close>
}
     836:	60e6                	ld	ra,88(sp)
     838:	6446                	ld	s0,80(sp)
     83a:	64a6                	ld	s1,72(sp)
     83c:	6906                	ld	s2,64(sp)
     83e:	79e2                	ld	s3,56(sp)
     840:	7a42                	ld	s4,48(sp)
     842:	7aa2                	ld	s5,40(sp)
     844:	6125                	addi	sp,sp,96
     846:	8082                	ret
    printf("%s: read %d bytes, wanted 4\n", s, n);
     848:	862a                	mv	a2,a0
     84a:	85d2                	mv	a1,s4
     84c:	00005517          	auipc	a0,0x5
     850:	7fc50513          	addi	a0,a0,2044 # 6048 <malloc+0x3a0>
     854:	398050ef          	jal	5bec <printf>
    exit(1);
     858:	4505                	li	a0,1
     85a:	715040ef          	jal	576e <exit>
    printf("aaa fd3=%d\n", fd3);
     85e:	85ca                	mv	a1,s2
     860:	00006517          	auipc	a0,0x6
     864:	80850513          	addi	a0,a0,-2040 # 6068 <malloc+0x3c0>
     868:	384050ef          	jal	5bec <printf>
    printf("%s: read %d bytes, wanted 0\n", s, n);
     86c:	8656                	mv	a2,s5
     86e:	85d2                	mv	a1,s4
     870:	00006517          	auipc	a0,0x6
     874:	80850513          	addi	a0,a0,-2040 # 6078 <malloc+0x3d0>
     878:	374050ef          	jal	5bec <printf>
    exit(1);
     87c:	4505                	li	a0,1
     87e:	6f1040ef          	jal	576e <exit>
    printf("bbb fd2=%d\n", fd2);
     882:	85a6                	mv	a1,s1
     884:	00006517          	auipc	a0,0x6
     888:	81450513          	addi	a0,a0,-2028 # 6098 <malloc+0x3f0>
     88c:	360050ef          	jal	5bec <printf>
    printf("%s: read %d bytes, wanted 0\n", s, n);
     890:	8656                	mv	a2,s5
     892:	85d2                	mv	a1,s4
     894:	00005517          	auipc	a0,0x5
     898:	7e450513          	addi	a0,a0,2020 # 6078 <malloc+0x3d0>
     89c:	350050ef          	jal	5bec <printf>
    exit(1);
     8a0:	4505                	li	a0,1
     8a2:	6cd040ef          	jal	576e <exit>
    printf("%s: read %d bytes, wanted 6\n", s, n);
     8a6:	862a                	mv	a2,a0
     8a8:	85d2                	mv	a1,s4
     8aa:	00006517          	auipc	a0,0x6
     8ae:	80650513          	addi	a0,a0,-2042 # 60b0 <malloc+0x408>
     8b2:	33a050ef          	jal	5bec <printf>
    exit(1);
     8b6:	4505                	li	a0,1
     8b8:	6b7040ef          	jal	576e <exit>
    printf("%s: read %d bytes, wanted 2\n", s, n);
     8bc:	862a                	mv	a2,a0
     8be:	85d2                	mv	a1,s4
     8c0:	00006517          	auipc	a0,0x6
     8c4:	81050513          	addi	a0,a0,-2032 # 60d0 <malloc+0x428>
     8c8:	324050ef          	jal	5bec <printf>
    exit(1);
     8cc:	4505                	li	a0,1
     8ce:	6a1040ef          	jal	576e <exit>

00000000000008d2 <writetest>:
{
     8d2:	715d                	addi	sp,sp,-80
     8d4:	e486                	sd	ra,72(sp)
     8d6:	e0a2                	sd	s0,64(sp)
     8d8:	fc26                	sd	s1,56(sp)
     8da:	f84a                	sd	s2,48(sp)
     8dc:	f44e                	sd	s3,40(sp)
     8de:	f052                	sd	s4,32(sp)
     8e0:	ec56                	sd	s5,24(sp)
     8e2:	e85a                	sd	s6,16(sp)
     8e4:	e45e                	sd	s7,8(sp)
     8e6:	0880                	addi	s0,sp,80
     8e8:	8baa                	mv	s7,a0
  fd = open("small", O_CREATE | O_RDWR);
     8ea:	20200593          	li	a1,514
     8ee:	00006517          	auipc	a0,0x6
     8f2:	80250513          	addi	a0,a0,-2046 # 60f0 <malloc+0x448>
     8f6:	6b9040ef          	jal	57ae <open>
  if (fd < 0) {
     8fa:	08054f63          	bltz	a0,998 <writetest+0xc6>
     8fe:	89aa                	mv	s3,a0
     900:	4901                	li	s2,0
    if (write(fd, "aaaaaaaaaa", SZ) != SZ) {
     902:	44a9                	li	s1,10
     904:	00006a17          	auipc	s4,0x6
     908:	814a0a13          	addi	s4,s4,-2028 # 6118 <malloc+0x470>
    if (write(fd, "bbbbbbbbbb", SZ) != SZ) {
     90c:	00006b17          	auipc	s6,0x6
     910:	844b0b13          	addi	s6,s6,-1980 # 6150 <malloc+0x4a8>
  for (i = 0; i < N; i++) {
     914:	06400a93          	li	s5,100
    if (write(fd, "aaaaaaaaaa", SZ) != SZ) {
     918:	8626                	mv	a2,s1
     91a:	85d2                	mv	a1,s4
     91c:	854e                	mv	a0,s3
     91e:	671040ef          	jal	578e <write>
     922:	08951563          	bne	a0,s1,9ac <writetest+0xda>
    if (write(fd, "bbbbbbbbbb", SZ) != SZ) {
     926:	8626                	mv	a2,s1
     928:	85da                	mv	a1,s6
     92a:	854e                	mv	a0,s3
     92c:	663040ef          	jal	578e <write>
     930:	08951963          	bne	a0,s1,9c2 <writetest+0xf0>
  for (i = 0; i < N; i++) {
     934:	2905                	addiw	s2,s2,1
     936:	ff5911e3          	bne	s2,s5,918 <writetest+0x46>
  close(fd);
     93a:	854e                	mv	a0,s3
     93c:	65b040ef          	jal	5796 <close>
  fd = open("small", O_RDONLY);
     940:	4581                	li	a1,0
     942:	00005517          	auipc	a0,0x5
     946:	7ae50513          	addi	a0,a0,1966 # 60f0 <malloc+0x448>
     94a:	665040ef          	jal	57ae <open>
     94e:	84aa                	mv	s1,a0
  if (fd < 0) {
     950:	08054463          	bltz	a0,9d8 <writetest+0x106>
  i = read(fd, buf, N * SZ * 2);
     954:	7d000613          	li	a2,2000
     958:	0000c597          	auipc	a1,0xc
     95c:	3a058593          	addi	a1,a1,928 # ccf8 <buf>
     960:	627040ef          	jal	5786 <read>
  if (i != N * SZ * 2) {
     964:	7d000793          	li	a5,2000
     968:	08f51263          	bne	a0,a5,9ec <writetest+0x11a>
  close(fd);
     96c:	8526                	mv	a0,s1
     96e:	629040ef          	jal	5796 <close>
  if (unlink("small") < 0) {
     972:	00005517          	auipc	a0,0x5
     976:	77e50513          	addi	a0,a0,1918 # 60f0 <malloc+0x448>
     97a:	645040ef          	jal	57be <unlink>
     97e:	08054163          	bltz	a0,a00 <writetest+0x12e>
}
     982:	60a6                	ld	ra,72(sp)
     984:	6406                	ld	s0,64(sp)
     986:	74e2                	ld	s1,56(sp)
     988:	7942                	ld	s2,48(sp)
     98a:	79a2                	ld	s3,40(sp)
     98c:	7a02                	ld	s4,32(sp)
     98e:	6ae2                	ld	s5,24(sp)
     990:	6b42                	ld	s6,16(sp)
     992:	6ba2                	ld	s7,8(sp)
     994:	6161                	addi	sp,sp,80
     996:	8082                	ret
    printf("%s: error: creat small failed!\n", s);
     998:	85de                	mv	a1,s7
     99a:	00005517          	auipc	a0,0x5
     99e:	75e50513          	addi	a0,a0,1886 # 60f8 <malloc+0x450>
     9a2:	24a050ef          	jal	5bec <printf>
    exit(1);
     9a6:	4505                	li	a0,1
     9a8:	5c7040ef          	jal	576e <exit>
      printf("%s: error: write aa %d new file failed\n", s, i);
     9ac:	864a                	mv	a2,s2
     9ae:	85de                	mv	a1,s7
     9b0:	00005517          	auipc	a0,0x5
     9b4:	77850513          	addi	a0,a0,1912 # 6128 <malloc+0x480>
     9b8:	234050ef          	jal	5bec <printf>
      exit(1);
     9bc:	4505                	li	a0,1
     9be:	5b1040ef          	jal	576e <exit>
      printf("%s: error: write bb %d new file failed\n", s, i);
     9c2:	864a                	mv	a2,s2
     9c4:	85de                	mv	a1,s7
     9c6:	00005517          	auipc	a0,0x5
     9ca:	79a50513          	addi	a0,a0,1946 # 6160 <malloc+0x4b8>
     9ce:	21e050ef          	jal	5bec <printf>
      exit(1);
     9d2:	4505                	li	a0,1
     9d4:	59b040ef          	jal	576e <exit>
    printf("%s: error: open small failed!\n", s);
     9d8:	85de                	mv	a1,s7
     9da:	00005517          	auipc	a0,0x5
     9de:	7ae50513          	addi	a0,a0,1966 # 6188 <malloc+0x4e0>
     9e2:	20a050ef          	jal	5bec <printf>
    exit(1);
     9e6:	4505                	li	a0,1
     9e8:	587040ef          	jal	576e <exit>
    printf("%s: read failed\n", s);
     9ec:	85de                	mv	a1,s7
     9ee:	00005517          	auipc	a0,0x5
     9f2:	7ba50513          	addi	a0,a0,1978 # 61a8 <malloc+0x500>
     9f6:	1f6050ef          	jal	5bec <printf>
    exit(1);
     9fa:	4505                	li	a0,1
     9fc:	573040ef          	jal	576e <exit>
    printf("%s: unlink small failed\n", s);
     a00:	85de                	mv	a1,s7
     a02:	00005517          	auipc	a0,0x5
     a06:	7be50513          	addi	a0,a0,1982 # 61c0 <malloc+0x518>
     a0a:	1e2050ef          	jal	5bec <printf>
    exit(1);
     a0e:	4505                	li	a0,1
     a10:	55f040ef          	jal	576e <exit>

0000000000000a14 <writebig>:
{
     a14:	7139                	addi	sp,sp,-64
     a16:	fc06                	sd	ra,56(sp)
     a18:	f822                	sd	s0,48(sp)
     a1a:	f426                	sd	s1,40(sp)
     a1c:	f04a                	sd	s2,32(sp)
     a1e:	ec4e                	sd	s3,24(sp)
     a20:	e852                	sd	s4,16(sp)
     a22:	e456                	sd	s5,8(sp)
     a24:	e05a                	sd	s6,0(sp)
     a26:	0080                	addi	s0,sp,64
     a28:	8b2a                	mv	s6,a0
  fd = open("big", O_CREATE | O_RDWR);
     a2a:	20200593          	li	a1,514
     a2e:	00005517          	auipc	a0,0x5
     a32:	7b250513          	addi	a0,a0,1970 # 61e0 <malloc+0x538>
     a36:	579040ef          	jal	57ae <open>
  if (fd < 0) {
     a3a:	06054a63          	bltz	a0,aae <writebig+0x9a>
     a3e:	8a2a                	mv	s4,a0
     a40:	4481                	li	s1,0
    ((int *)buf)[0] = i;
     a42:	0000c997          	auipc	s3,0xc
     a46:	2b698993          	addi	s3,s3,694 # ccf8 <buf>
    if (write(fd, buf, BSIZE) != BSIZE) {
     a4a:	40000913          	li	s2,1024
  for (i = 0; i < MAXFILE; i++) {
     a4e:	10c00a93          	li	s5,268
    ((int *)buf)[0] = i;
     a52:	0099a023          	sw	s1,0(s3)
    if (write(fd, buf, BSIZE) != BSIZE) {
     a56:	864a                	mv	a2,s2
     a58:	85ce                	mv	a1,s3
     a5a:	8552                	mv	a0,s4
     a5c:	533040ef          	jal	578e <write>
     a60:	07251163          	bne	a0,s2,ac2 <writebig+0xae>
  for (i = 0; i < MAXFILE; i++) {
     a64:	2485                	addiw	s1,s1,1
     a66:	ff5496e3          	bne	s1,s5,a52 <writebig+0x3e>
  close(fd);
     a6a:	8552                	mv	a0,s4
     a6c:	52b040ef          	jal	5796 <close>
  fd = open("big", O_RDONLY);
     a70:	4581                	li	a1,0
     a72:	00005517          	auipc	a0,0x5
     a76:	76e50513          	addi	a0,a0,1902 # 61e0 <malloc+0x538>
     a7a:	535040ef          	jal	57ae <open>
     a7e:	8a2a                	mv	s4,a0
  n = 0;
     a80:	4481                	li	s1,0
    i = read(fd, buf, BSIZE);
     a82:	40000993          	li	s3,1024
     a86:	0000c917          	auipc	s2,0xc
     a8a:	27290913          	addi	s2,s2,626 # ccf8 <buf>
  if (fd < 0) {
     a8e:	04054563          	bltz	a0,ad8 <writebig+0xc4>
    i = read(fd, buf, BSIZE);
     a92:	864e                	mv	a2,s3
     a94:	85ca                	mv	a1,s2
     a96:	8552                	mv	a0,s4
     a98:	4ef040ef          	jal	5786 <read>
    if (i == 0) {
     a9c:	c921                	beqz	a0,aec <writebig+0xd8>
    } else if (i != BSIZE) {
     a9e:	09351b63          	bne	a0,s3,b34 <writebig+0x120>
    if (((int *)buf)[0] != n) {
     aa2:	00092683          	lw	a3,0(s2)
     aa6:	0a969263          	bne	a3,s1,b4a <writebig+0x136>
    n++;
     aaa:	2485                	addiw	s1,s1,1
    i = read(fd, buf, BSIZE);
     aac:	b7dd                	j	a92 <writebig+0x7e>
    printf("%s: error: creat big failed!\n", s);
     aae:	85da                	mv	a1,s6
     ab0:	00005517          	auipc	a0,0x5
     ab4:	73850513          	addi	a0,a0,1848 # 61e8 <malloc+0x540>
     ab8:	134050ef          	jal	5bec <printf>
    exit(1);
     abc:	4505                	li	a0,1
     abe:	4b1040ef          	jal	576e <exit>
      printf("%s: error: write big file failed i=%d\n", s, i);
     ac2:	8626                	mv	a2,s1
     ac4:	85da                	mv	a1,s6
     ac6:	00005517          	auipc	a0,0x5
     aca:	74250513          	addi	a0,a0,1858 # 6208 <malloc+0x560>
     ace:	11e050ef          	jal	5bec <printf>
      exit(1);
     ad2:	4505                	li	a0,1
     ad4:	49b040ef          	jal	576e <exit>
    printf("%s: error: open big failed!\n", s);
     ad8:	85da                	mv	a1,s6
     ada:	00005517          	auipc	a0,0x5
     ade:	75650513          	addi	a0,a0,1878 # 6230 <malloc+0x588>
     ae2:	10a050ef          	jal	5bec <printf>
    exit(1);
     ae6:	4505                	li	a0,1
     ae8:	487040ef          	jal	576e <exit>
      if (n != MAXFILE) {
     aec:	10c00793          	li	a5,268
     af0:	02f49763          	bne	s1,a5,b1e <writebig+0x10a>
  close(fd);
     af4:	8552                	mv	a0,s4
     af6:	4a1040ef          	jal	5796 <close>
  if (unlink("big") < 0) {
     afa:	00005517          	auipc	a0,0x5
     afe:	6e650513          	addi	a0,a0,1766 # 61e0 <malloc+0x538>
     b02:	4bd040ef          	jal	57be <unlink>
     b06:	04054d63          	bltz	a0,b60 <writebig+0x14c>
}
     b0a:	70e2                	ld	ra,56(sp)
     b0c:	7442                	ld	s0,48(sp)
     b0e:	74a2                	ld	s1,40(sp)
     b10:	7902                	ld	s2,32(sp)
     b12:	69e2                	ld	s3,24(sp)
     b14:	6a42                	ld	s4,16(sp)
     b16:	6aa2                	ld	s5,8(sp)
     b18:	6b02                	ld	s6,0(sp)
     b1a:	6121                	addi	sp,sp,64
     b1c:	8082                	ret
        printf("%s: read only %d blocks from big", s, n);
     b1e:	8626                	mv	a2,s1
     b20:	85da                	mv	a1,s6
     b22:	00005517          	auipc	a0,0x5
     b26:	72e50513          	addi	a0,a0,1838 # 6250 <malloc+0x5a8>
     b2a:	0c2050ef          	jal	5bec <printf>
        exit(1);
     b2e:	4505                	li	a0,1
     b30:	43f040ef          	jal	576e <exit>
      printf("%s: read failed %d\n", s, i);
     b34:	862a                	mv	a2,a0
     b36:	85da                	mv	a1,s6
     b38:	00005517          	auipc	a0,0x5
     b3c:	74050513          	addi	a0,a0,1856 # 6278 <malloc+0x5d0>
     b40:	0ac050ef          	jal	5bec <printf>
      exit(1);
     b44:	4505                	li	a0,1
     b46:	429040ef          	jal	576e <exit>
      printf("%s: read content of block %d is %d\n", s, n, ((int *)buf)[0]);
     b4a:	8626                	mv	a2,s1
     b4c:	85da                	mv	a1,s6
     b4e:	00005517          	auipc	a0,0x5
     b52:	74250513          	addi	a0,a0,1858 # 6290 <malloc+0x5e8>
     b56:	096050ef          	jal	5bec <printf>
      exit(1);
     b5a:	4505                	li	a0,1
     b5c:	413040ef          	jal	576e <exit>
    printf("%s: unlink big failed\n", s);
     b60:	85da                	mv	a1,s6
     b62:	00005517          	auipc	a0,0x5
     b66:	75650513          	addi	a0,a0,1878 # 62b8 <malloc+0x610>
     b6a:	082050ef          	jal	5bec <printf>
    exit(1);
     b6e:	4505                	li	a0,1
     b70:	3ff040ef          	jal	576e <exit>

0000000000000b74 <unlinkread>:
{
     b74:	7179                	addi	sp,sp,-48
     b76:	f406                	sd	ra,40(sp)
     b78:	f022                	sd	s0,32(sp)
     b7a:	ec26                	sd	s1,24(sp)
     b7c:	e84a                	sd	s2,16(sp)
     b7e:	e44e                	sd	s3,8(sp)
     b80:	1800                	addi	s0,sp,48
     b82:	89aa                	mv	s3,a0
  fd = open("unlinkread", O_CREATE | O_RDWR);
     b84:	20200593          	li	a1,514
     b88:	00005517          	auipc	a0,0x5
     b8c:	74850513          	addi	a0,a0,1864 # 62d0 <malloc+0x628>
     b90:	41f040ef          	jal	57ae <open>
  if (fd < 0) {
     b94:	0a054f63          	bltz	a0,c52 <unlinkread+0xde>
     b98:	84aa                	mv	s1,a0
  write(fd, "hello", SZ);
     b9a:	4615                	li	a2,5
     b9c:	00005597          	auipc	a1,0x5
     ba0:	76458593          	addi	a1,a1,1892 # 6300 <malloc+0x658>
     ba4:	3eb040ef          	jal	578e <write>
  close(fd);
     ba8:	8526                	mv	a0,s1
     baa:	3ed040ef          	jal	5796 <close>
  fd = open("unlinkread", O_RDWR);
     bae:	4589                	li	a1,2
     bb0:	00005517          	auipc	a0,0x5
     bb4:	72050513          	addi	a0,a0,1824 # 62d0 <malloc+0x628>
     bb8:	3f7040ef          	jal	57ae <open>
     bbc:	84aa                	mv	s1,a0
  if (fd < 0) {
     bbe:	0a054463          	bltz	a0,c66 <unlinkread+0xf2>
  if (unlink("unlinkread") != 0) {
     bc2:	00005517          	auipc	a0,0x5
     bc6:	70e50513          	addi	a0,a0,1806 # 62d0 <malloc+0x628>
     bca:	3f5040ef          	jal	57be <unlink>
     bce:	e555                	bnez	a0,c7a <unlinkread+0x106>
  fd1 = open("unlinkread", O_CREATE | O_RDWR);
     bd0:	20200593          	li	a1,514
     bd4:	00005517          	auipc	a0,0x5
     bd8:	6fc50513          	addi	a0,a0,1788 # 62d0 <malloc+0x628>
     bdc:	3d3040ef          	jal	57ae <open>
     be0:	892a                	mv	s2,a0
  write(fd1, "yyy", 3);
     be2:	460d                	li	a2,3
     be4:	00005597          	auipc	a1,0x5
     be8:	76458593          	addi	a1,a1,1892 # 6348 <malloc+0x6a0>
     bec:	3a3040ef          	jal	578e <write>
  close(fd1);
     bf0:	854a                	mv	a0,s2
     bf2:	3a5040ef          	jal	5796 <close>
  if (read(fd, buf, sizeof(buf)) != SZ) {
     bf6:	660d                	lui	a2,0x3
     bf8:	0000c597          	auipc	a1,0xc
     bfc:	10058593          	addi	a1,a1,256 # ccf8 <buf>
     c00:	8526                	mv	a0,s1
     c02:	385040ef          	jal	5786 <read>
     c06:	4795                	li	a5,5
     c08:	08f51363          	bne	a0,a5,c8e <unlinkread+0x11a>
  if (buf[0] != 'h') {
     c0c:	0000c717          	auipc	a4,0xc
     c10:	0ec74703          	lbu	a4,236(a4) # ccf8 <buf>
     c14:	06800793          	li	a5,104
     c18:	08f71563          	bne	a4,a5,ca2 <unlinkread+0x12e>
  if (write(fd, buf, 10) != 10) {
     c1c:	4629                	li	a2,10
     c1e:	0000c597          	auipc	a1,0xc
     c22:	0da58593          	addi	a1,a1,218 # ccf8 <buf>
     c26:	8526                	mv	a0,s1
     c28:	367040ef          	jal	578e <write>
     c2c:	47a9                	li	a5,10
     c2e:	08f51463          	bne	a0,a5,cb6 <unlinkread+0x142>
  close(fd);
     c32:	8526                	mv	a0,s1
     c34:	363040ef          	jal	5796 <close>
  unlink("unlinkread");
     c38:	00005517          	auipc	a0,0x5
     c3c:	69850513          	addi	a0,a0,1688 # 62d0 <malloc+0x628>
     c40:	37f040ef          	jal	57be <unlink>
}
     c44:	70a2                	ld	ra,40(sp)
     c46:	7402                	ld	s0,32(sp)
     c48:	64e2                	ld	s1,24(sp)
     c4a:	6942                	ld	s2,16(sp)
     c4c:	69a2                	ld	s3,8(sp)
     c4e:	6145                	addi	sp,sp,48
     c50:	8082                	ret
    printf("%s: create unlinkread failed\n", s);
     c52:	85ce                	mv	a1,s3
     c54:	00005517          	auipc	a0,0x5
     c58:	68c50513          	addi	a0,a0,1676 # 62e0 <malloc+0x638>
     c5c:	791040ef          	jal	5bec <printf>
    exit(1);
     c60:	4505                	li	a0,1
     c62:	30d040ef          	jal	576e <exit>
    printf("%s: open unlinkread failed\n", s);
     c66:	85ce                	mv	a1,s3
     c68:	00005517          	auipc	a0,0x5
     c6c:	6a050513          	addi	a0,a0,1696 # 6308 <malloc+0x660>
     c70:	77d040ef          	jal	5bec <printf>
    exit(1);
     c74:	4505                	li	a0,1
     c76:	2f9040ef          	jal	576e <exit>
    printf("%s: unlink unlinkread failed\n", s);
     c7a:	85ce                	mv	a1,s3
     c7c:	00005517          	auipc	a0,0x5
     c80:	6ac50513          	addi	a0,a0,1708 # 6328 <malloc+0x680>
     c84:	769040ef          	jal	5bec <printf>
    exit(1);
     c88:	4505                	li	a0,1
     c8a:	2e5040ef          	jal	576e <exit>
    printf("%s: unlinkread read failed", s);
     c8e:	85ce                	mv	a1,s3
     c90:	00005517          	auipc	a0,0x5
     c94:	6c050513          	addi	a0,a0,1728 # 6350 <malloc+0x6a8>
     c98:	755040ef          	jal	5bec <printf>
    exit(1);
     c9c:	4505                	li	a0,1
     c9e:	2d1040ef          	jal	576e <exit>
    printf("%s: unlinkread wrong data\n", s);
     ca2:	85ce                	mv	a1,s3
     ca4:	00005517          	auipc	a0,0x5
     ca8:	6cc50513          	addi	a0,a0,1740 # 6370 <malloc+0x6c8>
     cac:	741040ef          	jal	5bec <printf>
    exit(1);
     cb0:	4505                	li	a0,1
     cb2:	2bd040ef          	jal	576e <exit>
    printf("%s: unlinkread write failed\n", s);
     cb6:	85ce                	mv	a1,s3
     cb8:	00005517          	auipc	a0,0x5
     cbc:	6d850513          	addi	a0,a0,1752 # 6390 <malloc+0x6e8>
     cc0:	72d040ef          	jal	5bec <printf>
    exit(1);
     cc4:	4505                	li	a0,1
     cc6:	2a9040ef          	jal	576e <exit>

0000000000000cca <linktest>:
{
     cca:	1101                	addi	sp,sp,-32
     ccc:	ec06                	sd	ra,24(sp)
     cce:	e822                	sd	s0,16(sp)
     cd0:	e426                	sd	s1,8(sp)
     cd2:	e04a                	sd	s2,0(sp)
     cd4:	1000                	addi	s0,sp,32
     cd6:	892a                	mv	s2,a0
  unlink("lf1");
     cd8:	00005517          	auipc	a0,0x5
     cdc:	6d850513          	addi	a0,a0,1752 # 63b0 <malloc+0x708>
     ce0:	2df040ef          	jal	57be <unlink>
  unlink("lf2");
     ce4:	00005517          	auipc	a0,0x5
     ce8:	6d450513          	addi	a0,a0,1748 # 63b8 <malloc+0x710>
     cec:	2d3040ef          	jal	57be <unlink>
  fd = open("lf1", O_CREATE | O_RDWR);
     cf0:	20200593          	li	a1,514
     cf4:	00005517          	auipc	a0,0x5
     cf8:	6bc50513          	addi	a0,a0,1724 # 63b0 <malloc+0x708>
     cfc:	2b3040ef          	jal	57ae <open>
  if (fd < 0) {
     d00:	0c054f63          	bltz	a0,dde <linktest+0x114>
     d04:	84aa                	mv	s1,a0
  if (write(fd, "hello", SZ) != SZ) {
     d06:	4615                	li	a2,5
     d08:	00005597          	auipc	a1,0x5
     d0c:	5f858593          	addi	a1,a1,1528 # 6300 <malloc+0x658>
     d10:	27f040ef          	jal	578e <write>
     d14:	4795                	li	a5,5
     d16:	0cf51e63          	bne	a0,a5,df2 <linktest+0x128>
  close(fd);
     d1a:	8526                	mv	a0,s1
     d1c:	27b040ef          	jal	5796 <close>
  if (link("lf1", "lf2") < 0) {
     d20:	00005597          	auipc	a1,0x5
     d24:	69858593          	addi	a1,a1,1688 # 63b8 <malloc+0x710>
     d28:	00005517          	auipc	a0,0x5
     d2c:	68850513          	addi	a0,a0,1672 # 63b0 <malloc+0x708>
     d30:	29f040ef          	jal	57ce <link>
     d34:	0c054963          	bltz	a0,e06 <linktest+0x13c>
  unlink("lf1");
     d38:	00005517          	auipc	a0,0x5
     d3c:	67850513          	addi	a0,a0,1656 # 63b0 <malloc+0x708>
     d40:	27f040ef          	jal	57be <unlink>
  if (open("lf1", 0) >= 0) {
     d44:	4581                	li	a1,0
     d46:	00005517          	auipc	a0,0x5
     d4a:	66a50513          	addi	a0,a0,1642 # 63b0 <malloc+0x708>
     d4e:	261040ef          	jal	57ae <open>
     d52:	0c055463          	bgez	a0,e1a <linktest+0x150>
  fd = open("lf2", 0);
     d56:	4581                	li	a1,0
     d58:	00005517          	auipc	a0,0x5
     d5c:	66050513          	addi	a0,a0,1632 # 63b8 <malloc+0x710>
     d60:	24f040ef          	jal	57ae <open>
     d64:	84aa                	mv	s1,a0
  if (fd < 0) {
     d66:	0c054463          	bltz	a0,e2e <linktest+0x164>
  if (read(fd, buf, sizeof(buf)) != SZ) {
     d6a:	660d                	lui	a2,0x3
     d6c:	0000c597          	auipc	a1,0xc
     d70:	f8c58593          	addi	a1,a1,-116 # ccf8 <buf>
     d74:	213040ef          	jal	5786 <read>
     d78:	4795                	li	a5,5
     d7a:	0cf51463          	bne	a0,a5,e42 <linktest+0x178>
  close(fd);
     d7e:	8526                	mv	a0,s1
     d80:	217040ef          	jal	5796 <close>
  if (link("lf2", "lf2") >= 0) {
     d84:	00005597          	auipc	a1,0x5
     d88:	63458593          	addi	a1,a1,1588 # 63b8 <malloc+0x710>
     d8c:	852e                	mv	a0,a1
     d8e:	241040ef          	jal	57ce <link>
     d92:	0c055263          	bgez	a0,e56 <linktest+0x18c>
  unlink("lf2");
     d96:	00005517          	auipc	a0,0x5
     d9a:	62250513          	addi	a0,a0,1570 # 63b8 <malloc+0x710>
     d9e:	221040ef          	jal	57be <unlink>
  if (link("lf2", "lf1") >= 0) {
     da2:	00005597          	auipc	a1,0x5
     da6:	60e58593          	addi	a1,a1,1550 # 63b0 <malloc+0x708>
     daa:	00005517          	auipc	a0,0x5
     dae:	60e50513          	addi	a0,a0,1550 # 63b8 <malloc+0x710>
     db2:	21d040ef          	jal	57ce <link>
     db6:	0a055a63          	bgez	a0,e6a <linktest+0x1a0>
  if (link(".", "lf1") >= 0) {
     dba:	00005597          	auipc	a1,0x5
     dbe:	5f658593          	addi	a1,a1,1526 # 63b0 <malloc+0x708>
     dc2:	00005517          	auipc	a0,0x5
     dc6:	6fe50513          	addi	a0,a0,1790 # 64c0 <malloc+0x818>
     dca:	205040ef          	jal	57ce <link>
     dce:	0a055863          	bgez	a0,e7e <linktest+0x1b4>
}
     dd2:	60e2                	ld	ra,24(sp)
     dd4:	6442                	ld	s0,16(sp)
     dd6:	64a2                	ld	s1,8(sp)
     dd8:	6902                	ld	s2,0(sp)
     dda:	6105                	addi	sp,sp,32
     ddc:	8082                	ret
    printf("%s: create lf1 failed\n", s);
     dde:	85ca                	mv	a1,s2
     de0:	00005517          	auipc	a0,0x5
     de4:	5e050513          	addi	a0,a0,1504 # 63c0 <malloc+0x718>
     de8:	605040ef          	jal	5bec <printf>
    exit(1);
     dec:	4505                	li	a0,1
     dee:	181040ef          	jal	576e <exit>
    printf("%s: write lf1 failed\n", s);
     df2:	85ca                	mv	a1,s2
     df4:	00005517          	auipc	a0,0x5
     df8:	5e450513          	addi	a0,a0,1508 # 63d8 <malloc+0x730>
     dfc:	5f1040ef          	jal	5bec <printf>
    exit(1);
     e00:	4505                	li	a0,1
     e02:	16d040ef          	jal	576e <exit>
    printf("%s: link lf1 lf2 failed\n", s);
     e06:	85ca                	mv	a1,s2
     e08:	00005517          	auipc	a0,0x5
     e0c:	5e850513          	addi	a0,a0,1512 # 63f0 <malloc+0x748>
     e10:	5dd040ef          	jal	5bec <printf>
    exit(1);
     e14:	4505                	li	a0,1
     e16:	159040ef          	jal	576e <exit>
    printf("%s: unlinked lf1 but it is still there!\n", s);
     e1a:	85ca                	mv	a1,s2
     e1c:	00005517          	auipc	a0,0x5
     e20:	5f450513          	addi	a0,a0,1524 # 6410 <malloc+0x768>
     e24:	5c9040ef          	jal	5bec <printf>
    exit(1);
     e28:	4505                	li	a0,1
     e2a:	145040ef          	jal	576e <exit>
    printf("%s: open lf2 failed\n", s);
     e2e:	85ca                	mv	a1,s2
     e30:	00005517          	auipc	a0,0x5
     e34:	61050513          	addi	a0,a0,1552 # 6440 <malloc+0x798>
     e38:	5b5040ef          	jal	5bec <printf>
    exit(1);
     e3c:	4505                	li	a0,1
     e3e:	131040ef          	jal	576e <exit>
    printf("%s: read lf2 failed\n", s);
     e42:	85ca                	mv	a1,s2
     e44:	00005517          	auipc	a0,0x5
     e48:	61450513          	addi	a0,a0,1556 # 6458 <malloc+0x7b0>
     e4c:	5a1040ef          	jal	5bec <printf>
    exit(1);
     e50:	4505                	li	a0,1
     e52:	11d040ef          	jal	576e <exit>
    printf("%s: link lf2 lf2 succeeded! oops\n", s);
     e56:	85ca                	mv	a1,s2
     e58:	00005517          	auipc	a0,0x5
     e5c:	61850513          	addi	a0,a0,1560 # 6470 <malloc+0x7c8>
     e60:	58d040ef          	jal	5bec <printf>
    exit(1);
     e64:	4505                	li	a0,1
     e66:	109040ef          	jal	576e <exit>
    printf("%s: link non-existent succeeded! oops\n", s);
     e6a:	85ca                	mv	a1,s2
     e6c:	00005517          	auipc	a0,0x5
     e70:	62c50513          	addi	a0,a0,1580 # 6498 <malloc+0x7f0>
     e74:	579040ef          	jal	5bec <printf>
    exit(1);
     e78:	4505                	li	a0,1
     e7a:	0f5040ef          	jal	576e <exit>
    printf("%s: link . lf1 succeeded! oops\n", s);
     e7e:	85ca                	mv	a1,s2
     e80:	00005517          	auipc	a0,0x5
     e84:	64850513          	addi	a0,a0,1608 # 64c8 <malloc+0x820>
     e88:	565040ef          	jal	5bec <printf>
    exit(1);
     e8c:	4505                	li	a0,1
     e8e:	0e1040ef          	jal	576e <exit>

0000000000000e92 <validatetest>:
{
     e92:	7139                	addi	sp,sp,-64
     e94:	fc06                	sd	ra,56(sp)
     e96:	f822                	sd	s0,48(sp)
     e98:	f426                	sd	s1,40(sp)
     e9a:	f04a                	sd	s2,32(sp)
     e9c:	ec4e                	sd	s3,24(sp)
     e9e:	e852                	sd	s4,16(sp)
     ea0:	e456                	sd	s5,8(sp)
     ea2:	e05a                	sd	s6,0(sp)
     ea4:	0080                	addi	s0,sp,64
     ea6:	8b2a                	mv	s6,a0
  for (p = 0; p <= (uint)hi; p += PGSIZE) {
     ea8:	4481                	li	s1,0
    if (link("nosuchfile", (char *)p) != -1) {
     eaa:	00005997          	auipc	s3,0x5
     eae:	63e98993          	addi	s3,s3,1598 # 64e8 <malloc+0x840>
     eb2:	597d                	li	s2,-1
  for (p = 0; p <= (uint)hi; p += PGSIZE) {
     eb4:	6a85                	lui	s5,0x1
     eb6:	00114a37          	lui	s4,0x114
    if (link("nosuchfile", (char *)p) != -1) {
     eba:	85a6                	mv	a1,s1
     ebc:	854e                	mv	a0,s3
     ebe:	111040ef          	jal	57ce <link>
     ec2:	01251f63          	bne	a0,s2,ee0 <validatetest+0x4e>
  for (p = 0; p <= (uint)hi; p += PGSIZE) {
     ec6:	94d6                	add	s1,s1,s5
     ec8:	ff4499e3          	bne	s1,s4,eba <validatetest+0x28>
}
     ecc:	70e2                	ld	ra,56(sp)
     ece:	7442                	ld	s0,48(sp)
     ed0:	74a2                	ld	s1,40(sp)
     ed2:	7902                	ld	s2,32(sp)
     ed4:	69e2                	ld	s3,24(sp)
     ed6:	6a42                	ld	s4,16(sp)
     ed8:	6aa2                	ld	s5,8(sp)
     eda:	6b02                	ld	s6,0(sp)
     edc:	6121                	addi	sp,sp,64
     ede:	8082                	ret
      printf("%s: link should not succeed\n", s);
     ee0:	85da                	mv	a1,s6
     ee2:	00005517          	auipc	a0,0x5
     ee6:	61650513          	addi	a0,a0,1558 # 64f8 <malloc+0x850>
     eea:	503040ef          	jal	5bec <printf>
      exit(1);
     eee:	4505                	li	a0,1
     ef0:	07f040ef          	jal	576e <exit>

0000000000000ef4 <bigdir>:
{
     ef4:	711d                	addi	sp,sp,-96
     ef6:	ec86                	sd	ra,88(sp)
     ef8:	e8a2                	sd	s0,80(sp)
     efa:	e4a6                	sd	s1,72(sp)
     efc:	e0ca                	sd	s2,64(sp)
     efe:	fc4e                	sd	s3,56(sp)
     f00:	f852                	sd	s4,48(sp)
     f02:	f456                	sd	s5,40(sp)
     f04:	f05a                	sd	s6,32(sp)
     f06:	ec5e                	sd	s7,24(sp)
     f08:	1080                	addi	s0,sp,96
     f0a:	8baa                	mv	s7,a0
  unlink("bd");
     f0c:	00005517          	auipc	a0,0x5
     f10:	60c50513          	addi	a0,a0,1548 # 6518 <malloc+0x870>
     f14:	0ab040ef          	jal	57be <unlink>
  fd = open("bd", O_CREATE);
     f18:	20000593          	li	a1,512
     f1c:	00005517          	auipc	a0,0x5
     f20:	5fc50513          	addi	a0,a0,1532 # 6518 <malloc+0x870>
     f24:	08b040ef          	jal	57ae <open>
  if (fd < 0) {
     f28:	0c054463          	bltz	a0,ff0 <bigdir+0xfc>
  close(fd);
     f2c:	06b040ef          	jal	5796 <close>
  for (i = 0; i < N; i++) {
     f30:	4901                	li	s2,0
    name[0] = 'x';
     f32:	07800a93          	li	s5,120
    if (link("bd", name) != 0) {
     f36:	fa040a13          	addi	s4,s0,-96
     f3a:	00005997          	auipc	s3,0x5
     f3e:	5de98993          	addi	s3,s3,1502 # 6518 <malloc+0x870>
  for (i = 0; i < N; i++) {
     f42:	1f400b13          	li	s6,500
    name[0] = 'x';
     f46:	fb540023          	sb	s5,-96(s0)
    name[1] = '0' + (i / 64);
     f4a:	41f9571b          	sraiw	a4,s2,0x1f
     f4e:	01a7571b          	srliw	a4,a4,0x1a
     f52:	012707bb          	addw	a5,a4,s2
     f56:	4067d69b          	sraiw	a3,a5,0x6
     f5a:	0306869b          	addiw	a3,a3,48
     f5e:	fad400a3          	sb	a3,-95(s0)
    name[2] = '0' + (i % 64);
     f62:	03f7f793          	andi	a5,a5,63
     f66:	9f99                	subw	a5,a5,a4
     f68:	0307879b          	addiw	a5,a5,48
     f6c:	faf40123          	sb	a5,-94(s0)
    name[3] = '\0';
     f70:	fa0401a3          	sb	zero,-93(s0)
    if (link("bd", name) != 0) {
     f74:	85d2                	mv	a1,s4
     f76:	854e                	mv	a0,s3
     f78:	057040ef          	jal	57ce <link>
     f7c:	84aa                	mv	s1,a0
     f7e:	e159                	bnez	a0,1004 <bigdir+0x110>
  for (i = 0; i < N; i++) {
     f80:	2905                	addiw	s2,s2,1
     f82:	fd6912e3          	bne	s2,s6,f46 <bigdir+0x52>
  unlink("bd");
     f86:	00005517          	auipc	a0,0x5
     f8a:	59250513          	addi	a0,a0,1426 # 6518 <malloc+0x870>
     f8e:	031040ef          	jal	57be <unlink>
    name[0] = 'x';
     f92:	07800993          	li	s3,120
    if (unlink(name) != 0) {
     f96:	fa040913          	addi	s2,s0,-96
  for (i = 0; i < N; i++) {
     f9a:	1f400a13          	li	s4,500
    name[0] = 'x';
     f9e:	fb340023          	sb	s3,-96(s0)
    name[1] = '0' + (i / 64);
     fa2:	41f4d71b          	sraiw	a4,s1,0x1f
     fa6:	01a7571b          	srliw	a4,a4,0x1a
     faa:	009707bb          	addw	a5,a4,s1
     fae:	4067d69b          	sraiw	a3,a5,0x6
     fb2:	0306869b          	addiw	a3,a3,48
     fb6:	fad400a3          	sb	a3,-95(s0)
    name[2] = '0' + (i % 64);
     fba:	03f7f793          	andi	a5,a5,63
     fbe:	9f99                	subw	a5,a5,a4
     fc0:	0307879b          	addiw	a5,a5,48
     fc4:	faf40123          	sb	a5,-94(s0)
    name[3] = '\0';
     fc8:	fa0401a3          	sb	zero,-93(s0)
    if (unlink(name) != 0) {
     fcc:	854a                	mv	a0,s2
     fce:	7f0040ef          	jal	57be <unlink>
     fd2:	e531                	bnez	a0,101e <bigdir+0x12a>
  for (i = 0; i < N; i++) {
     fd4:	2485                	addiw	s1,s1,1
     fd6:	fd4494e3          	bne	s1,s4,f9e <bigdir+0xaa>
}
     fda:	60e6                	ld	ra,88(sp)
     fdc:	6446                	ld	s0,80(sp)
     fde:	64a6                	ld	s1,72(sp)
     fe0:	6906                	ld	s2,64(sp)
     fe2:	79e2                	ld	s3,56(sp)
     fe4:	7a42                	ld	s4,48(sp)
     fe6:	7aa2                	ld	s5,40(sp)
     fe8:	7b02                	ld	s6,32(sp)
     fea:	6be2                	ld	s7,24(sp)
     fec:	6125                	addi	sp,sp,96
     fee:	8082                	ret
    printf("%s: bigdir create failed\n", s);
     ff0:	85de                	mv	a1,s7
     ff2:	00005517          	auipc	a0,0x5
     ff6:	52e50513          	addi	a0,a0,1326 # 6520 <malloc+0x878>
     ffa:	3f3040ef          	jal	5bec <printf>
    exit(1);
     ffe:	4505                	li	a0,1
    1000:	76e040ef          	jal	576e <exit>
      printf("%s: bigdir i=%d link(bd, %s) failed\n", s, i, name);
    1004:	fa040693          	addi	a3,s0,-96
    1008:	864a                	mv	a2,s2
    100a:	85de                	mv	a1,s7
    100c:	00005517          	auipc	a0,0x5
    1010:	53450513          	addi	a0,a0,1332 # 6540 <malloc+0x898>
    1014:	3d9040ef          	jal	5bec <printf>
      exit(1);
    1018:	4505                	li	a0,1
    101a:	754040ef          	jal	576e <exit>
      printf("%s: bigdir unlink failed", s);
    101e:	85de                	mv	a1,s7
    1020:	00005517          	auipc	a0,0x5
    1024:	54850513          	addi	a0,a0,1352 # 6568 <malloc+0x8c0>
    1028:	3c5040ef          	jal	5bec <printf>
      exit(1);
    102c:	4505                	li	a0,1
    102e:	740040ef          	jal	576e <exit>

0000000000001032 <pgbug>:
{
    1032:	7179                	addi	sp,sp,-48
    1034:	f406                	sd	ra,40(sp)
    1036:	f022                	sd	s0,32(sp)
    1038:	ec26                	sd	s1,24(sp)
    103a:	1800                	addi	s0,sp,48
  argv[0] = 0;
    103c:	fc043c23          	sd	zero,-40(s0)
  exec(big, argv);
    1040:	00008497          	auipc	s1,0x8
    1044:	fc048493          	addi	s1,s1,-64 # 9000 <big>
    1048:	fd840593          	addi	a1,s0,-40
    104c:	6088                	ld	a0,0(s1)
    104e:	758040ef          	jal	57a6 <exec>
  pipe(big);
    1052:	6088                	ld	a0,0(s1)
    1054:	72a040ef          	jal	577e <pipe>
  exit(0);
    1058:	4501                	li	a0,0
    105a:	714040ef          	jal	576e <exit>

000000000000105e <badarg>:
{
    105e:	7139                	addi	sp,sp,-64
    1060:	fc06                	sd	ra,56(sp)
    1062:	f822                	sd	s0,48(sp)
    1064:	f426                	sd	s1,40(sp)
    1066:	f04a                	sd	s2,32(sp)
    1068:	ec4e                	sd	s3,24(sp)
    106a:	e852                	sd	s4,16(sp)
    106c:	0080                	addi	s0,sp,64
    106e:	64b1                	lui	s1,0xc
    1070:	35048493          	addi	s1,s1,848 # c350 <uninit+0x1d68>
    argv[0] = (char *)0xffffffff;
    1074:	597d                	li	s2,-1
    1076:	02095913          	srli	s2,s2,0x20
    exec("echo", argv);
    107a:	fc040a13          	addi	s4,s0,-64
    107e:	00005997          	auipc	s3,0x5
    1082:	d5a98993          	addi	s3,s3,-678 # 5dd8 <malloc+0x130>
    argv[0] = (char *)0xffffffff;
    1086:	fd243023          	sd	s2,-64(s0)
    argv[1] = 0;
    108a:	fc043423          	sd	zero,-56(s0)
    exec("echo", argv);
    108e:	85d2                	mv	a1,s4
    1090:	854e                	mv	a0,s3
    1092:	714040ef          	jal	57a6 <exec>
  for (int i = 0; i < 50000; i++) {
    1096:	34fd                	addiw	s1,s1,-1
    1098:	f4fd                	bnez	s1,1086 <badarg+0x28>
  exit(0);
    109a:	4501                	li	a0,0
    109c:	6d2040ef          	jal	576e <exit>

00000000000010a0 <copyinstr2>:
{
    10a0:	7155                	addi	sp,sp,-208
    10a2:	e586                	sd	ra,200(sp)
    10a4:	e1a2                	sd	s0,192(sp)
    10a6:	0980                	addi	s0,sp,208
  for (int i = 0; i < MAXPATH; i++)
    10a8:	f6840793          	addi	a5,s0,-152
    10ac:	fe840693          	addi	a3,s0,-24
    b[i] = 'x';
    10b0:	07800713          	li	a4,120
    10b4:	00e78023          	sb	a4,0(a5)
  for (int i = 0; i < MAXPATH; i++)
    10b8:	0785                	addi	a5,a5,1
    10ba:	fed79de3          	bne	a5,a3,10b4 <copyinstr2+0x14>
  b[MAXPATH] = '\0';
    10be:	fe040423          	sb	zero,-24(s0)
  int ret = unlink(b);
    10c2:	f6840513          	addi	a0,s0,-152
    10c6:	6f8040ef          	jal	57be <unlink>
  if (ret != -1) {
    10ca:	57fd                	li	a5,-1
    10cc:	0cf51263          	bne	a0,a5,1190 <copyinstr2+0xf0>
  int fd = open(b, O_CREATE | O_WRONLY);
    10d0:	20100593          	li	a1,513
    10d4:	f6840513          	addi	a0,s0,-152
    10d8:	6d6040ef          	jal	57ae <open>
  if (fd != -1) {
    10dc:	57fd                	li	a5,-1
    10de:	0cf51563          	bne	a0,a5,11a8 <copyinstr2+0x108>
  ret = link(b, b);
    10e2:	f6840513          	addi	a0,s0,-152
    10e6:	85aa                	mv	a1,a0
    10e8:	6e6040ef          	jal	57ce <link>
  if (ret != -1) {
    10ec:	57fd                	li	a5,-1
    10ee:	0cf51963          	bne	a0,a5,11c0 <copyinstr2+0x120>
  char *args[] = {"xx", 0};
    10f2:	00006797          	auipc	a5,0x6
    10f6:	55e78793          	addi	a5,a5,1374 # 7650 <malloc+0x19a8>
    10fa:	f4f43c23          	sd	a5,-168(s0)
    10fe:	f6043023          	sd	zero,-160(s0)
  ret = exec(b, args);
    1102:	f5840593          	addi	a1,s0,-168
    1106:	f6840513          	addi	a0,s0,-152
    110a:	69c040ef          	jal	57a6 <exec>
  if (ret != -1) {
    110e:	57fd                	li	a5,-1
    1110:	0cf51563          	bne	a0,a5,11da <copyinstr2+0x13a>
  int pid = fork();
    1114:	652040ef          	jal	5766 <fork>
  if (pid < 0) {
    1118:	0c054d63          	bltz	a0,11f2 <copyinstr2+0x152>
  if (pid == 0) {
    111c:	0e051863          	bnez	a0,120c <copyinstr2+0x16c>
    1120:	00008797          	auipc	a5,0x8
    1124:	4c078793          	addi	a5,a5,1216 # 95e0 <big.0>
    1128:	00009697          	auipc	a3,0x9
    112c:	4b868693          	addi	a3,a3,1208 # a5e0 <big.0+0x1000>
      big[i] = 'x';
    1130:	07800713          	li	a4,120
    1134:	00e78023          	sb	a4,0(a5)
    for (int i = 0; i < PGSIZE; i++)
    1138:	0785                	addi	a5,a5,1
    113a:	fed79de3          	bne	a5,a3,1134 <copyinstr2+0x94>
    big[PGSIZE] = '\0';
    113e:	00009797          	auipc	a5,0x9
    1142:	4a078123          	sb	zero,1186(a5) # a5e0 <big.0+0x1000>
    char *args2[] = {big, big, big, 0};
    1146:	00007797          	auipc	a5,0x7
    114a:	5aa78793          	addi	a5,a5,1450 # 86f0 <malloc+0x2a48>
    114e:	6fb0                	ld	a2,88(a5)
    1150:	73b4                	ld	a3,96(a5)
    1152:	77b8                	ld	a4,104(a5)
    1154:	f2c43823          	sd	a2,-208(s0)
    1158:	f2d43c23          	sd	a3,-200(s0)
    115c:	f4e43023          	sd	a4,-192(s0)
    1160:	7bbc                	ld	a5,112(a5)
    1162:	f4f43423          	sd	a5,-184(s0)
    ret = exec("echo", args2);
    1166:	f3040593          	addi	a1,s0,-208
    116a:	00005517          	auipc	a0,0x5
    116e:	c6e50513          	addi	a0,a0,-914 # 5dd8 <malloc+0x130>
    1172:	634040ef          	jal	57a6 <exec>
    if (ret != -1) {
    1176:	57fd                	li	a5,-1
    1178:	08f50663          	beq	a0,a5,1204 <copyinstr2+0x164>
      printf("exec(echo, BIG) returned %d, not -1\n", fd);
    117c:	85be                	mv	a1,a5
    117e:	00005517          	auipc	a0,0x5
    1182:	49250513          	addi	a0,a0,1170 # 6610 <malloc+0x968>
    1186:	267040ef          	jal	5bec <printf>
      exit(1);
    118a:	4505                	li	a0,1
    118c:	5e2040ef          	jal	576e <exit>
    printf("unlink(%s) returned %d, not -1\n", b, ret);
    1190:	862a                	mv	a2,a0
    1192:	f6840593          	addi	a1,s0,-152
    1196:	00005517          	auipc	a0,0x5
    119a:	3f250513          	addi	a0,a0,1010 # 6588 <malloc+0x8e0>
    119e:	24f040ef          	jal	5bec <printf>
    exit(1);
    11a2:	4505                	li	a0,1
    11a4:	5ca040ef          	jal	576e <exit>
    printf("open(%s) returned %d, not -1\n", b, fd);
    11a8:	862a                	mv	a2,a0
    11aa:	f6840593          	addi	a1,s0,-152
    11ae:	00005517          	auipc	a0,0x5
    11b2:	3fa50513          	addi	a0,a0,1018 # 65a8 <malloc+0x900>
    11b6:	237040ef          	jal	5bec <printf>
    exit(1);
    11ba:	4505                	li	a0,1
    11bc:	5b2040ef          	jal	576e <exit>
    printf("link(%s, %s) returned %d, not -1\n", b, b, ret);
    11c0:	f6840593          	addi	a1,s0,-152
    11c4:	86aa                	mv	a3,a0
    11c6:	862e                	mv	a2,a1
    11c8:	00005517          	auipc	a0,0x5
    11cc:	40050513          	addi	a0,a0,1024 # 65c8 <malloc+0x920>
    11d0:	21d040ef          	jal	5bec <printf>
    exit(1);
    11d4:	4505                	li	a0,1
    11d6:	598040ef          	jal	576e <exit>
    printf("exec(%s) returned %d, not -1\n", b, fd);
    11da:	863e                	mv	a2,a5
    11dc:	f6840593          	addi	a1,s0,-152
    11e0:	00005517          	auipc	a0,0x5
    11e4:	41050513          	addi	a0,a0,1040 # 65f0 <malloc+0x948>
    11e8:	205040ef          	jal	5bec <printf>
    exit(1);
    11ec:	4505                	li	a0,1
    11ee:	580040ef          	jal	576e <exit>
    printf("fork failed\n");
    11f2:	00007517          	auipc	a0,0x7
    11f6:	b6650513          	addi	a0,a0,-1178 # 7d58 <malloc+0x20b0>
    11fa:	1f3040ef          	jal	5bec <printf>
    exit(1);
    11fe:	4505                	li	a0,1
    1200:	56e040ef          	jal	576e <exit>
    exit(747); // OK
    1204:	2eb00513          	li	a0,747
    1208:	566040ef          	jal	576e <exit>
  int st = 0;
    120c:	f4042a23          	sw	zero,-172(s0)
  wait(&st);
    1210:	f5440513          	addi	a0,s0,-172
    1214:	562040ef          	jal	5776 <wait>
  if (st != 747) {
    1218:	f5442703          	lw	a4,-172(s0)
    121c:	2eb00793          	li	a5,747
    1220:	00f71663          	bne	a4,a5,122c <copyinstr2+0x18c>
}
    1224:	60ae                	ld	ra,200(sp)
    1226:	640e                	ld	s0,192(sp)
    1228:	6169                	addi	sp,sp,208
    122a:	8082                	ret
    printf("exec(echo, BIG) succeeded, should have failed\n");
    122c:	00005517          	auipc	a0,0x5
    1230:	40c50513          	addi	a0,a0,1036 # 6638 <malloc+0x990>
    1234:	1b9040ef          	jal	5bec <printf>
    exit(1);
    1238:	4505                	li	a0,1
    123a:	534040ef          	jal	576e <exit>

000000000000123e <truncate3>:
{
    123e:	7175                	addi	sp,sp,-144
    1240:	e506                	sd	ra,136(sp)
    1242:	e122                	sd	s0,128(sp)
    1244:	fc66                	sd	s9,56(sp)
    1246:	0900                	addi	s0,sp,144
    1248:	8caa                	mv	s9,a0
  close(open("truncfile", O_CREATE | O_TRUNC | O_WRONLY));
    124a:	60100593          	li	a1,1537
    124e:	00005517          	auipc	a0,0x5
    1252:	be250513          	addi	a0,a0,-1054 # 5e30 <malloc+0x188>
    1256:	558040ef          	jal	57ae <open>
    125a:	53c040ef          	jal	5796 <close>
  pid = fork();
    125e:	508040ef          	jal	5766 <fork>
  if (pid < 0) {
    1262:	06054d63          	bltz	a0,12dc <truncate3+0x9e>
  if (pid == 0) {
    1266:	e171                	bnez	a0,132a <truncate3+0xec>
    1268:	fca6                	sd	s1,120(sp)
    126a:	f8ca                	sd	s2,112(sp)
    126c:	f4ce                	sd	s3,104(sp)
    126e:	f0d2                	sd	s4,96(sp)
    1270:	ecd6                	sd	s5,88(sp)
    1272:	e8da                	sd	s6,80(sp)
    1274:	e4de                	sd	s7,72(sp)
    1276:	e0e2                	sd	s8,64(sp)
    1278:	06400913          	li	s2,100
      int fd = open("truncfile", O_WRONLY);
    127c:	4a85                	li	s5,1
    127e:	00005997          	auipc	s3,0x5
    1282:	bb298993          	addi	s3,s3,-1102 # 5e30 <malloc+0x188>
      int n = write(fd, "1234567890", 10);
    1286:	4a29                	li	s4,10
    1288:	00005b17          	auipc	s6,0x5
    128c:	410b0b13          	addi	s6,s6,1040 # 6698 <malloc+0x9f0>
      read(fd, buf, sizeof(buf));
    1290:	f7840c13          	addi	s8,s0,-136
    1294:	02000b93          	li	s7,32
      int fd = open("truncfile", O_WRONLY);
    1298:	85d6                	mv	a1,s5
    129a:	854e                	mv	a0,s3
    129c:	512040ef          	jal	57ae <open>
    12a0:	84aa                	mv	s1,a0
      if (fd < 0) {
    12a2:	04054f63          	bltz	a0,1300 <truncate3+0xc2>
      int n = write(fd, "1234567890", 10);
    12a6:	8652                	mv	a2,s4
    12a8:	85da                	mv	a1,s6
    12aa:	4e4040ef          	jal	578e <write>
      if (n != 10) {
    12ae:	07451363          	bne	a0,s4,1314 <truncate3+0xd6>
      close(fd);
    12b2:	8526                	mv	a0,s1
    12b4:	4e2040ef          	jal	5796 <close>
      fd = open("truncfile", O_RDONLY);
    12b8:	4581                	li	a1,0
    12ba:	854e                	mv	a0,s3
    12bc:	4f2040ef          	jal	57ae <open>
    12c0:	84aa                	mv	s1,a0
      read(fd, buf, sizeof(buf));
    12c2:	865e                	mv	a2,s7
    12c4:	85e2                	mv	a1,s8
    12c6:	4c0040ef          	jal	5786 <read>
      close(fd);
    12ca:	8526                	mv	a0,s1
    12cc:	4ca040ef          	jal	5796 <close>
    for (int i = 0; i < 100; i++) {
    12d0:	397d                	addiw	s2,s2,-1
    12d2:	fc0913e3          	bnez	s2,1298 <truncate3+0x5a>
    exit(0);
    12d6:	4501                	li	a0,0
    12d8:	496040ef          	jal	576e <exit>
    12dc:	fca6                	sd	s1,120(sp)
    12de:	f8ca                	sd	s2,112(sp)
    12e0:	f4ce                	sd	s3,104(sp)
    12e2:	f0d2                	sd	s4,96(sp)
    12e4:	ecd6                	sd	s5,88(sp)
    12e6:	e8da                	sd	s6,80(sp)
    12e8:	e4de                	sd	s7,72(sp)
    12ea:	e0e2                	sd	s8,64(sp)
    printf("%s: fork failed\n", s);
    12ec:	85e6                	mv	a1,s9
    12ee:	00005517          	auipc	a0,0x5
    12f2:	37a50513          	addi	a0,a0,890 # 6668 <malloc+0x9c0>
    12f6:	0f7040ef          	jal	5bec <printf>
    exit(1);
    12fa:	4505                	li	a0,1
    12fc:	472040ef          	jal	576e <exit>
        printf("%s: open failed\n", s);
    1300:	85e6                	mv	a1,s9
    1302:	00005517          	auipc	a0,0x5
    1306:	37e50513          	addi	a0,a0,894 # 6680 <malloc+0x9d8>
    130a:	0e3040ef          	jal	5bec <printf>
        exit(1);
    130e:	4505                	li	a0,1
    1310:	45e040ef          	jal	576e <exit>
        printf("%s: write got %d, expected 10\n", s, n);
    1314:	862a                	mv	a2,a0
    1316:	85e6                	mv	a1,s9
    1318:	00005517          	auipc	a0,0x5
    131c:	39050513          	addi	a0,a0,912 # 66a8 <malloc+0xa00>
    1320:	0cd040ef          	jal	5bec <printf>
        exit(1);
    1324:	4505                	li	a0,1
    1326:	448040ef          	jal	576e <exit>
    132a:	fca6                	sd	s1,120(sp)
    132c:	f8ca                	sd	s2,112(sp)
    132e:	f4ce                	sd	s3,104(sp)
    1330:	f0d2                	sd	s4,96(sp)
    1332:	ecd6                	sd	s5,88(sp)
    1334:	e8da                	sd	s6,80(sp)
  if (pid == 0) {
    1336:	09600913          	li	s2,150
    int fd = open("truncfile", O_CREATE | O_WRONLY | O_TRUNC);
    133a:	60100a93          	li	s5,1537
    133e:	00005a17          	auipc	s4,0x5
    1342:	af2a0a13          	addi	s4,s4,-1294 # 5e30 <malloc+0x188>
    int n = write(fd, "xxx", 3);
    1346:	498d                	li	s3,3
    1348:	00005b17          	auipc	s6,0x5
    134c:	380b0b13          	addi	s6,s6,896 # 66c8 <malloc+0xa20>
    int fd = open("truncfile", O_CREATE | O_WRONLY | O_TRUNC);
    1350:	85d6                	mv	a1,s5
    1352:	8552                	mv	a0,s4
    1354:	45a040ef          	jal	57ae <open>
    1358:	84aa                	mv	s1,a0
    if (fd < 0) {
    135a:	02054e63          	bltz	a0,1396 <truncate3+0x158>
    int n = write(fd, "xxx", 3);
    135e:	864e                	mv	a2,s3
    1360:	85da                	mv	a1,s6
    1362:	42c040ef          	jal	578e <write>
    if (n != 3) {
    1366:	05351463          	bne	a0,s3,13ae <truncate3+0x170>
    close(fd);
    136a:	8526                	mv	a0,s1
    136c:	42a040ef          	jal	5796 <close>
  for (int i = 0; i < 150; i++) {
    1370:	397d                	addiw	s2,s2,-1
    1372:	fc091fe3          	bnez	s2,1350 <truncate3+0x112>
    1376:	e4de                	sd	s7,72(sp)
    1378:	e0e2                	sd	s8,64(sp)
  wait(&xstatus);
    137a:	f9c40513          	addi	a0,s0,-100
    137e:	3f8040ef          	jal	5776 <wait>
  unlink("truncfile");
    1382:	00005517          	auipc	a0,0x5
    1386:	aae50513          	addi	a0,a0,-1362 # 5e30 <malloc+0x188>
    138a:	434040ef          	jal	57be <unlink>
  exit(xstatus);
    138e:	f9c42503          	lw	a0,-100(s0)
    1392:	3dc040ef          	jal	576e <exit>
    1396:	e4de                	sd	s7,72(sp)
    1398:	e0e2                	sd	s8,64(sp)
      printf("%s: open failed\n", s);
    139a:	85e6                	mv	a1,s9
    139c:	00005517          	auipc	a0,0x5
    13a0:	2e450513          	addi	a0,a0,740 # 6680 <malloc+0x9d8>
    13a4:	049040ef          	jal	5bec <printf>
      exit(1);
    13a8:	4505                	li	a0,1
    13aa:	3c4040ef          	jal	576e <exit>
    13ae:	e4de                	sd	s7,72(sp)
    13b0:	e0e2                	sd	s8,64(sp)
      printf("%s: write got %d, expected 3\n", s, n);
    13b2:	862a                	mv	a2,a0
    13b4:	85e6                	mv	a1,s9
    13b6:	00005517          	auipc	a0,0x5
    13ba:	31a50513          	addi	a0,a0,794 # 66d0 <malloc+0xa28>
    13be:	02f040ef          	jal	5bec <printf>
      exit(1);
    13c2:	4505                	li	a0,1
    13c4:	3aa040ef          	jal	576e <exit>

00000000000013c8 <pipe1>:
{
    13c8:	711d                	addi	sp,sp,-96
    13ca:	ec86                	sd	ra,88(sp)
    13cc:	e8a2                	sd	s0,80(sp)
    13ce:	e862                	sd	s8,16(sp)
    13d0:	1080                	addi	s0,sp,96
    13d2:	8c2a                	mv	s8,a0
  if (pipe(fds) != 0) {
    13d4:	fa840513          	addi	a0,s0,-88
    13d8:	3a6040ef          	jal	577e <pipe>
    13dc:	e925                	bnez	a0,144c <pipe1+0x84>
    13de:	e4a6                	sd	s1,72(sp)
    13e0:	fc4e                	sd	s3,56(sp)
    13e2:	84aa                	mv	s1,a0
  pid = fork();
    13e4:	382040ef          	jal	5766 <fork>
    13e8:	89aa                	mv	s3,a0
  if (pid == 0) {
    13ea:	c151                	beqz	a0,146e <pipe1+0xa6>
  } else if (pid > 0) {
    13ec:	16a05063          	blez	a0,154c <pipe1+0x184>
    13f0:	e0ca                	sd	s2,64(sp)
    13f2:	f852                	sd	s4,48(sp)
    close(fds[1]);
    13f4:	fac42503          	lw	a0,-84(s0)
    13f8:	39e040ef          	jal	5796 <close>
    total = 0;
    13fc:	89a6                	mv	s3,s1
    cc = 1;
    13fe:	4905                	li	s2,1
    while ((n = read(fds[0], buf, cc)) > 0) {
    1400:	0000ca17          	auipc	s4,0xc
    1404:	8f8a0a13          	addi	s4,s4,-1800 # ccf8 <buf>
    1408:	864a                	mv	a2,s2
    140a:	85d2                	mv	a1,s4
    140c:	fa842503          	lw	a0,-88(s0)
    1410:	376040ef          	jal	5786 <read>
    1414:	85aa                	mv	a1,a0
    1416:	0ea05963          	blez	a0,1508 <pipe1+0x140>
    141a:	0000c797          	auipc	a5,0xc
    141e:	8de78793          	addi	a5,a5,-1826 # ccf8 <buf>
    1422:	00b4863b          	addw	a2,s1,a1
        if ((buf[i] & 0xff) != (seq++ & 0xff)) {
    1426:	0007c683          	lbu	a3,0(a5)
    142a:	0ff4f713          	zext.b	a4,s1
    142e:	0ae69d63          	bne	a3,a4,14e8 <pipe1+0x120>
    1432:	2485                	addiw	s1,s1,1
      for (i = 0; i < n; i++) {
    1434:	0785                	addi	a5,a5,1
    1436:	fec498e3          	bne	s1,a2,1426 <pipe1+0x5e>
      total += n;
    143a:	00b989bb          	addw	s3,s3,a1
      cc = cc * 2;
    143e:	0019191b          	slliw	s2,s2,0x1
      if (cc > sizeof(buf))
    1442:	678d                	lui	a5,0x3
    1444:	fd27f2e3          	bgeu	a5,s2,1408 <pipe1+0x40>
        cc = sizeof(buf);
    1448:	893e                	mv	s2,a5
    144a:	bf7d                	j	1408 <pipe1+0x40>
    144c:	e4a6                	sd	s1,72(sp)
    144e:	e0ca                	sd	s2,64(sp)
    1450:	fc4e                	sd	s3,56(sp)
    1452:	f852                	sd	s4,48(sp)
    1454:	f456                	sd	s5,40(sp)
    1456:	f05a                	sd	s6,32(sp)
    1458:	ec5e                	sd	s7,24(sp)
    printf("%s: pipe() failed\n", s);
    145a:	85e2                	mv	a1,s8
    145c:	00005517          	auipc	a0,0x5
    1460:	29450513          	addi	a0,a0,660 # 66f0 <malloc+0xa48>
    1464:	788040ef          	jal	5bec <printf>
    exit(1);
    1468:	4505                	li	a0,1
    146a:	304040ef          	jal	576e <exit>
    146e:	e0ca                	sd	s2,64(sp)
    1470:	f852                	sd	s4,48(sp)
    1472:	f456                	sd	s5,40(sp)
    1474:	f05a                	sd	s6,32(sp)
    1476:	ec5e                	sd	s7,24(sp)
    close(fds[0]);
    1478:	fa842503          	lw	a0,-88(s0)
    147c:	31a040ef          	jal	5796 <close>
    for (n = 0; n < N; n++) {
    1480:	0000cb17          	auipc	s6,0xc
    1484:	878b0b13          	addi	s6,s6,-1928 # ccf8 <buf>
    1488:	416004bb          	negw	s1,s6
    148c:	0ff4f493          	zext.b	s1,s1
    1490:	409b0913          	addi	s2,s6,1033
      if (write(fds[1], buf, SZ) != SZ) {
    1494:	40900a13          	li	s4,1033
    1498:	8bda                	mv	s7,s6
    for (n = 0; n < N; n++) {
    149a:	6a85                	lui	s5,0x1
    149c:	42da8a93          	addi	s5,s5,1069 # 142d <pipe1+0x65>
{
    14a0:	87da                	mv	a5,s6
        buf[i] = seq++;
    14a2:	0097873b          	addw	a4,a5,s1
    14a6:	00e78023          	sb	a4,0(a5) # 3000 <subdir+0x47a>
      for (i = 0; i < SZ; i++)
    14aa:	0785                	addi	a5,a5,1
    14ac:	ff279be3          	bne	a5,s2,14a2 <pipe1+0xda>
      if (write(fds[1], buf, SZ) != SZ) {
    14b0:	8652                	mv	a2,s4
    14b2:	85de                	mv	a1,s7
    14b4:	fac42503          	lw	a0,-84(s0)
    14b8:	2d6040ef          	jal	578e <write>
    14bc:	01451c63          	bne	a0,s4,14d4 <pipe1+0x10c>
    14c0:	4099899b          	addiw	s3,s3,1033
    for (n = 0; n < N; n++) {
    14c4:	24a5                	addiw	s1,s1,9
    14c6:	0ff4f493          	zext.b	s1,s1
    14ca:	fd599be3          	bne	s3,s5,14a0 <pipe1+0xd8>
    exit(0);
    14ce:	4501                	li	a0,0
    14d0:	29e040ef          	jal	576e <exit>
        printf("%s: pipe1 oops 1\n", s);
    14d4:	85e2                	mv	a1,s8
    14d6:	00005517          	auipc	a0,0x5
    14da:	23250513          	addi	a0,a0,562 # 6708 <malloc+0xa60>
    14de:	70e040ef          	jal	5bec <printf>
        exit(1);
    14e2:	4505                	li	a0,1
    14e4:	28a040ef          	jal	576e <exit>
          printf("%s: pipe1 oops 2\n", s);
    14e8:	85e2                	mv	a1,s8
    14ea:	00005517          	auipc	a0,0x5
    14ee:	23650513          	addi	a0,a0,566 # 6720 <malloc+0xa78>
    14f2:	6fa040ef          	jal	5bec <printf>
          return;
    14f6:	64a6                	ld	s1,72(sp)
    14f8:	6906                	ld	s2,64(sp)
    14fa:	79e2                	ld	s3,56(sp)
    14fc:	7a42                	ld	s4,48(sp)
}
    14fe:	60e6                	ld	ra,88(sp)
    1500:	6446                	ld	s0,80(sp)
    1502:	6c42                	ld	s8,16(sp)
    1504:	6125                	addi	sp,sp,96
    1506:	8082                	ret
    if (total != N * SZ) {
    1508:	6785                	lui	a5,0x1
    150a:	42d78793          	addi	a5,a5,1069 # 142d <pipe1+0x65>
    150e:	02f98063          	beq	s3,a5,152e <pipe1+0x166>
    1512:	f456                	sd	s5,40(sp)
    1514:	f05a                	sd	s6,32(sp)
    1516:	ec5e                	sd	s7,24(sp)
      printf("%s: pipe1 oops 3 total %d\n", s, total);
    1518:	864e                	mv	a2,s3
    151a:	85e2                	mv	a1,s8
    151c:	00005517          	auipc	a0,0x5
    1520:	21c50513          	addi	a0,a0,540 # 6738 <malloc+0xa90>
    1524:	6c8040ef          	jal	5bec <printf>
      exit(1);
    1528:	4505                	li	a0,1
    152a:	244040ef          	jal	576e <exit>
    152e:	f456                	sd	s5,40(sp)
    1530:	f05a                	sd	s6,32(sp)
    1532:	ec5e                	sd	s7,24(sp)
    close(fds[0]);
    1534:	fa842503          	lw	a0,-88(s0)
    1538:	25e040ef          	jal	5796 <close>
    wait(&xstatus);
    153c:	fa440513          	addi	a0,s0,-92
    1540:	236040ef          	jal	5776 <wait>
    exit(xstatus);
    1544:	fa442503          	lw	a0,-92(s0)
    1548:	226040ef          	jal	576e <exit>
    154c:	e0ca                	sd	s2,64(sp)
    154e:	f852                	sd	s4,48(sp)
    1550:	f456                	sd	s5,40(sp)
    1552:	f05a                	sd	s6,32(sp)
    1554:	ec5e                	sd	s7,24(sp)
    printf("%s: fork() failed\n", s);
    1556:	85e2                	mv	a1,s8
    1558:	00005517          	auipc	a0,0x5
    155c:	20050513          	addi	a0,a0,512 # 6758 <malloc+0xab0>
    1560:	68c040ef          	jal	5bec <printf>
    exit(1);
    1564:	4505                	li	a0,1
    1566:	208040ef          	jal	576e <exit>

000000000000156a <exitwait>:
{
    156a:	715d                	addi	sp,sp,-80
    156c:	e486                	sd	ra,72(sp)
    156e:	e0a2                	sd	s0,64(sp)
    1570:	fc26                	sd	s1,56(sp)
    1572:	f84a                	sd	s2,48(sp)
    1574:	f44e                	sd	s3,40(sp)
    1576:	f052                	sd	s4,32(sp)
    1578:	ec56                	sd	s5,24(sp)
    157a:	0880                	addi	s0,sp,80
    157c:	8aaa                	mv	s5,a0
  for (i = 0; i < 100; i++) {
    157e:	4901                	li	s2,0
      if (wait(&xstate) != pid) {
    1580:	fbc40993          	addi	s3,s0,-68
  for (i = 0; i < 100; i++) {
    1584:	06400a13          	li	s4,100
    pid = fork();
    1588:	1de040ef          	jal	5766 <fork>
    158c:	84aa                	mv	s1,a0
    if (pid < 0) {
    158e:	02054863          	bltz	a0,15be <exitwait+0x54>
    if (pid) {
    1592:	c525                	beqz	a0,15fa <exitwait+0x90>
      if (wait(&xstate) != pid) {
    1594:	854e                	mv	a0,s3
    1596:	1e0040ef          	jal	5776 <wait>
    159a:	02951c63          	bne	a0,s1,15d2 <exitwait+0x68>
      if (i != xstate) {
    159e:	fbc42783          	lw	a5,-68(s0)
    15a2:	05279263          	bne	a5,s2,15e6 <exitwait+0x7c>
  for (i = 0; i < 100; i++) {
    15a6:	2905                	addiw	s2,s2,1
    15a8:	ff4910e3          	bne	s2,s4,1588 <exitwait+0x1e>
}
    15ac:	60a6                	ld	ra,72(sp)
    15ae:	6406                	ld	s0,64(sp)
    15b0:	74e2                	ld	s1,56(sp)
    15b2:	7942                	ld	s2,48(sp)
    15b4:	79a2                	ld	s3,40(sp)
    15b6:	7a02                	ld	s4,32(sp)
    15b8:	6ae2                	ld	s5,24(sp)
    15ba:	6161                	addi	sp,sp,80
    15bc:	8082                	ret
      printf("%s: fork failed\n", s);
    15be:	85d6                	mv	a1,s5
    15c0:	00005517          	auipc	a0,0x5
    15c4:	0a850513          	addi	a0,a0,168 # 6668 <malloc+0x9c0>
    15c8:	624040ef          	jal	5bec <printf>
      exit(1);
    15cc:	4505                	li	a0,1
    15ce:	1a0040ef          	jal	576e <exit>
        printf("%s: wait wrong pid\n", s);
    15d2:	85d6                	mv	a1,s5
    15d4:	00005517          	auipc	a0,0x5
    15d8:	19c50513          	addi	a0,a0,412 # 6770 <malloc+0xac8>
    15dc:	610040ef          	jal	5bec <printf>
        exit(1);
    15e0:	4505                	li	a0,1
    15e2:	18c040ef          	jal	576e <exit>
        printf("%s: wait wrong exit status\n", s);
    15e6:	85d6                	mv	a1,s5
    15e8:	00005517          	auipc	a0,0x5
    15ec:	1a050513          	addi	a0,a0,416 # 6788 <malloc+0xae0>
    15f0:	5fc040ef          	jal	5bec <printf>
        exit(1);
    15f4:	4505                	li	a0,1
    15f6:	178040ef          	jal	576e <exit>
      exit(i);
    15fa:	854a                	mv	a0,s2
    15fc:	172040ef          	jal	576e <exit>

0000000000001600 <twochildren>:
{
    1600:	1101                	addi	sp,sp,-32
    1602:	ec06                	sd	ra,24(sp)
    1604:	e822                	sd	s0,16(sp)
    1606:	e426                	sd	s1,8(sp)
    1608:	e04a                	sd	s2,0(sp)
    160a:	1000                	addi	s0,sp,32
    160c:	892a                	mv	s2,a0
    160e:	3e800493          	li	s1,1000
    int pid1 = fork();
    1612:	154040ef          	jal	5766 <fork>
    if (pid1 < 0) {
    1616:	02054663          	bltz	a0,1642 <twochildren+0x42>
    if (pid1 == 0) {
    161a:	cd15                	beqz	a0,1656 <twochildren+0x56>
      int pid2 = fork();
    161c:	14a040ef          	jal	5766 <fork>
      if (pid2 < 0) {
    1620:	02054d63          	bltz	a0,165a <twochildren+0x5a>
      if (pid2 == 0) {
    1624:	c529                	beqz	a0,166e <twochildren+0x6e>
        wait(0);
    1626:	4501                	li	a0,0
    1628:	14e040ef          	jal	5776 <wait>
        wait(0);
    162c:	4501                	li	a0,0
    162e:	148040ef          	jal	5776 <wait>
  for (int i = 0; i < 1000; i++) {
    1632:	34fd                	addiw	s1,s1,-1
    1634:	fcf9                	bnez	s1,1612 <twochildren+0x12>
}
    1636:	60e2                	ld	ra,24(sp)
    1638:	6442                	ld	s0,16(sp)
    163a:	64a2                	ld	s1,8(sp)
    163c:	6902                	ld	s2,0(sp)
    163e:	6105                	addi	sp,sp,32
    1640:	8082                	ret
      printf("%s: fork failed\n", s);
    1642:	85ca                	mv	a1,s2
    1644:	00005517          	auipc	a0,0x5
    1648:	02450513          	addi	a0,a0,36 # 6668 <malloc+0x9c0>
    164c:	5a0040ef          	jal	5bec <printf>
      exit(1);
    1650:	4505                	li	a0,1
    1652:	11c040ef          	jal	576e <exit>
      exit(0);
    1656:	118040ef          	jal	576e <exit>
        printf("%s: fork failed\n", s);
    165a:	85ca                	mv	a1,s2
    165c:	00005517          	auipc	a0,0x5
    1660:	00c50513          	addi	a0,a0,12 # 6668 <malloc+0x9c0>
    1664:	588040ef          	jal	5bec <printf>
        exit(1);
    1668:	4505                	li	a0,1
    166a:	104040ef          	jal	576e <exit>
        exit(0);
    166e:	100040ef          	jal	576e <exit>

0000000000001672 <forkfork>:
{
    1672:	7179                	addi	sp,sp,-48
    1674:	f406                	sd	ra,40(sp)
    1676:	f022                	sd	s0,32(sp)
    1678:	ec26                	sd	s1,24(sp)
    167a:	1800                	addi	s0,sp,48
    167c:	84aa                	mv	s1,a0
    int pid = fork();
    167e:	0e8040ef          	jal	5766 <fork>
    if (pid < 0) {
    1682:	02054b63          	bltz	a0,16b8 <forkfork+0x46>
    if (pid == 0) {
    1686:	c139                	beqz	a0,16cc <forkfork+0x5a>
    int pid = fork();
    1688:	0de040ef          	jal	5766 <fork>
    if (pid < 0) {
    168c:	02054663          	bltz	a0,16b8 <forkfork+0x46>
    if (pid == 0) {
    1690:	cd15                	beqz	a0,16cc <forkfork+0x5a>
    wait(&xstatus);
    1692:	fdc40513          	addi	a0,s0,-36
    1696:	0e0040ef          	jal	5776 <wait>
    if (xstatus != 0) {
    169a:	fdc42783          	lw	a5,-36(s0)
    169e:	ebb9                	bnez	a5,16f4 <forkfork+0x82>
    wait(&xstatus);
    16a0:	fdc40513          	addi	a0,s0,-36
    16a4:	0d2040ef          	jal	5776 <wait>
    if (xstatus != 0) {
    16a8:	fdc42783          	lw	a5,-36(s0)
    16ac:	e7a1                	bnez	a5,16f4 <forkfork+0x82>
}
    16ae:	70a2                	ld	ra,40(sp)
    16b0:	7402                	ld	s0,32(sp)
    16b2:	64e2                	ld	s1,24(sp)
    16b4:	6145                	addi	sp,sp,48
    16b6:	8082                	ret
      printf("%s: fork failed", s);
    16b8:	85a6                	mv	a1,s1
    16ba:	00005517          	auipc	a0,0x5
    16be:	0ee50513          	addi	a0,a0,238 # 67a8 <malloc+0xb00>
    16c2:	52a040ef          	jal	5bec <printf>
      exit(1);
    16c6:	4505                	li	a0,1
    16c8:	0a6040ef          	jal	576e <exit>
{
    16cc:	0c800493          	li	s1,200
        int pid1 = fork();
    16d0:	096040ef          	jal	5766 <fork>
        if (pid1 < 0) {
    16d4:	00054b63          	bltz	a0,16ea <forkfork+0x78>
        if (pid1 == 0) {
    16d8:	cd01                	beqz	a0,16f0 <forkfork+0x7e>
        wait(0);
    16da:	4501                	li	a0,0
    16dc:	09a040ef          	jal	5776 <wait>
      for (int j = 0; j < 200; j++) {
    16e0:	34fd                	addiw	s1,s1,-1
    16e2:	f4fd                	bnez	s1,16d0 <forkfork+0x5e>
      exit(0);
    16e4:	4501                	li	a0,0
    16e6:	088040ef          	jal	576e <exit>
          exit(1);
    16ea:	4505                	li	a0,1
    16ec:	082040ef          	jal	576e <exit>
          exit(0);
    16f0:	07e040ef          	jal	576e <exit>
      printf("%s: fork in child failed", s);
    16f4:	85a6                	mv	a1,s1
    16f6:	00005517          	auipc	a0,0x5
    16fa:	0c250513          	addi	a0,a0,194 # 67b8 <malloc+0xb10>
    16fe:	4ee040ef          	jal	5bec <printf>
      exit(1);
    1702:	4505                	li	a0,1
    1704:	06a040ef          	jal	576e <exit>

0000000000001708 <reparent2>:
{
    1708:	1101                	addi	sp,sp,-32
    170a:	ec06                	sd	ra,24(sp)
    170c:	e822                	sd	s0,16(sp)
    170e:	e426                	sd	s1,8(sp)
    1710:	1000                	addi	s0,sp,32
    1712:	32000493          	li	s1,800
    int pid1 = fork();
    1716:	050040ef          	jal	5766 <fork>
    if (pid1 < 0) {
    171a:	00054b63          	bltz	a0,1730 <reparent2+0x28>
    if (pid1 == 0) {
    171e:	c115                	beqz	a0,1742 <reparent2+0x3a>
    wait(0);
    1720:	4501                	li	a0,0
    1722:	054040ef          	jal	5776 <wait>
  for (int i = 0; i < 800; i++) {
    1726:	34fd                	addiw	s1,s1,-1
    1728:	f4fd                	bnez	s1,1716 <reparent2+0xe>
  exit(0);
    172a:	4501                	li	a0,0
    172c:	042040ef          	jal	576e <exit>
      printf("fork failed\n");
    1730:	00006517          	auipc	a0,0x6
    1734:	62850513          	addi	a0,a0,1576 # 7d58 <malloc+0x20b0>
    1738:	4b4040ef          	jal	5bec <printf>
      exit(1);
    173c:	4505                	li	a0,1
    173e:	030040ef          	jal	576e <exit>
      fork();
    1742:	024040ef          	jal	5766 <fork>
      fork();
    1746:	020040ef          	jal	5766 <fork>
      exit(0);
    174a:	4501                	li	a0,0
    174c:	022040ef          	jal	576e <exit>

0000000000001750 <createdelete>:
{
    1750:	7135                	addi	sp,sp,-160
    1752:	ed06                	sd	ra,152(sp)
    1754:	e922                	sd	s0,144(sp)
    1756:	e526                	sd	s1,136(sp)
    1758:	e14a                	sd	s2,128(sp)
    175a:	fcce                	sd	s3,120(sp)
    175c:	f8d2                	sd	s4,112(sp)
    175e:	f4d6                	sd	s5,104(sp)
    1760:	f0da                	sd	s6,96(sp)
    1762:	ecde                	sd	s7,88(sp)
    1764:	e8e2                	sd	s8,80(sp)
    1766:	e4e6                	sd	s9,72(sp)
    1768:	e0ea                	sd	s10,64(sp)
    176a:	fc6e                	sd	s11,56(sp)
    176c:	1100                	addi	s0,sp,160
    176e:	8daa                	mv	s11,a0
  for (pi = 0; pi < NCHILD; pi++) {
    1770:	4901                	li	s2,0
    1772:	4991                	li	s3,4
    pid = fork();
    1774:	7f3030ef          	jal	5766 <fork>
    1778:	84aa                	mv	s1,a0
    if (pid < 0) {
    177a:	04054063          	bltz	a0,17ba <createdelete+0x6a>
    if (pid == 0) {
    177e:	c921                	beqz	a0,17ce <createdelete+0x7e>
  for (pi = 0; pi < NCHILD; pi++) {
    1780:	2905                	addiw	s2,s2,1
    1782:	ff3919e3          	bne	s2,s3,1774 <createdelete+0x24>
    1786:	4491                	li	s1,4
    wait(&xstatus);
    1788:	f6c40913          	addi	s2,s0,-148
    178c:	854a                	mv	a0,s2
    178e:	7e9030ef          	jal	5776 <wait>
    if (xstatus != 0)
    1792:	f6c42a83          	lw	s5,-148(s0)
    1796:	0c0a9263          	bnez	s5,185a <createdelete+0x10a>
  for (pi = 0; pi < NCHILD; pi++) {
    179a:	34fd                	addiw	s1,s1,-1
    179c:	f8e5                	bnez	s1,178c <createdelete+0x3c>
  name[0] = name[1] = name[2] = 0;
    179e:	f6040923          	sb	zero,-142(s0)
    17a2:	03000993          	li	s3,48
    17a6:	5a7d                	li	s4,-1
      if ((i == 0 || i >= N / 2) && fd < 0) {
    17a8:	4d25                	li	s10,9
    17aa:	07000c93          	li	s9,112
      fd = open(name, 0);
    17ae:	f7040c13          	addi	s8,s0,-144
      } else if ((i >= 1 && i < N / 2) && fd >= 0) {
    17b2:	4ba1                	li	s7,8
    for (pi = 0; pi < NCHILD; pi++) {
    17b4:	07400b13          	li	s6,116
    17b8:	aa39                	j	18d6 <createdelete+0x186>
      printf("%s: fork failed\n", s);
    17ba:	85ee                	mv	a1,s11
    17bc:	00005517          	auipc	a0,0x5
    17c0:	eac50513          	addi	a0,a0,-340 # 6668 <malloc+0x9c0>
    17c4:	428040ef          	jal	5bec <printf>
      exit(1);
    17c8:	4505                	li	a0,1
    17ca:	7a5030ef          	jal	576e <exit>
      name[0] = 'p' + pi;
    17ce:	0709091b          	addiw	s2,s2,112
    17d2:	f7240823          	sb	s2,-144(s0)
      name[2] = '\0';
    17d6:	f6040923          	sb	zero,-142(s0)
        fd = open(name, O_CREATE | O_RDWR);
    17da:	f7040913          	addi	s2,s0,-144
    17de:	20200993          	li	s3,514
      for (i = 0; i < N; i++) {
    17e2:	4a51                	li	s4,20
    17e4:	a815                	j	1818 <createdelete+0xc8>
          printf("%s: create failed\n", s);
    17e6:	85ee                	mv	a1,s11
    17e8:	00005517          	auipc	a0,0x5
    17ec:	ff050513          	addi	a0,a0,-16 # 67d8 <malloc+0xb30>
    17f0:	3fc040ef          	jal	5bec <printf>
          exit(1);
    17f4:	4505                	li	a0,1
    17f6:	779030ef          	jal	576e <exit>
          name[1] = '0' + (i / 2);
    17fa:	01f4d79b          	srliw	a5,s1,0x1f
    17fe:	9fa5                	addw	a5,a5,s1
    1800:	4017d79b          	sraiw	a5,a5,0x1
    1804:	0307879b          	addiw	a5,a5,48
    1808:	f6f408a3          	sb	a5,-143(s0)
          if (unlink(name) < 0) {
    180c:	854a                	mv	a0,s2
    180e:	7b1030ef          	jal	57be <unlink>
    1812:	02054a63          	bltz	a0,1846 <createdelete+0xf6>
      for (i = 0; i < N; i++) {
    1816:	2485                	addiw	s1,s1,1
        name[1] = '0' + i;
    1818:	0304879b          	addiw	a5,s1,48
    181c:	f6f408a3          	sb	a5,-143(s0)
        fd = open(name, O_CREATE | O_RDWR);
    1820:	85ce                	mv	a1,s3
    1822:	854a                	mv	a0,s2
    1824:	78b030ef          	jal	57ae <open>
        if (fd < 0) {
    1828:	fa054fe3          	bltz	a0,17e6 <createdelete+0x96>
        close(fd);
    182c:	76b030ef          	jal	5796 <close>
        if (i > 0 && (i % 2) == 0) {
    1830:	fe9053e3          	blez	s1,1816 <createdelete+0xc6>
    1834:	0014f793          	andi	a5,s1,1
    1838:	d3e9                	beqz	a5,17fa <createdelete+0xaa>
      for (i = 0; i < N; i++) {
    183a:	2485                	addiw	s1,s1,1
    183c:	fd449ee3          	bne	s1,s4,1818 <createdelete+0xc8>
      exit(0);
    1840:	4501                	li	a0,0
    1842:	72d030ef          	jal	576e <exit>
            printf("%s: unlink failed\n", s);
    1846:	85ee                	mv	a1,s11
    1848:	00005517          	auipc	a0,0x5
    184c:	fa850513          	addi	a0,a0,-88 # 67f0 <malloc+0xb48>
    1850:	39c040ef          	jal	5bec <printf>
            exit(1);
    1854:	4505                	li	a0,1
    1856:	719030ef          	jal	576e <exit>
      exit(1);
    185a:	4505                	li	a0,1
    185c:	713030ef          	jal	576e <exit>
        printf("%s: oops createdelete %s didn't exist\n", s, name);
    1860:	f7040613          	addi	a2,s0,-144
    1864:	85ee                	mv	a1,s11
    1866:	00005517          	auipc	a0,0x5
    186a:	fa250513          	addi	a0,a0,-94 # 6808 <malloc+0xb60>
    186e:	37e040ef          	jal	5bec <printf>
        exit(1);
    1872:	4505                	li	a0,1
    1874:	6fb030ef          	jal	576e <exit>
      } else if ((i >= 1 && i < N / 2) && fd >= 0) {
    1878:	02054063          	bltz	a0,1898 <createdelete+0x148>
        printf("%s: oops createdelete %s did exist\n", s, name);
    187c:	f7040613          	addi	a2,s0,-144
    1880:	85ee                	mv	a1,s11
    1882:	00005517          	auipc	a0,0x5
    1886:	fae50513          	addi	a0,a0,-82 # 6830 <malloc+0xb88>
    188a:	362040ef          	jal	5bec <printf>
        exit(1);
    188e:	4505                	li	a0,1
    1890:	6df030ef          	jal	576e <exit>
        close(fd);
    1894:	703030ef          	jal	5796 <close>
    for (pi = 0; pi < NCHILD; pi++) {
    1898:	2485                	addiw	s1,s1,1
    189a:	0ff4f493          	zext.b	s1,s1
    189e:	03648463          	beq	s1,s6,18c6 <createdelete+0x176>
      name[0] = 'p' + pi;
    18a2:	f6940823          	sb	s1,-144(s0)
      name[1] = '0' + i;
    18a6:	f73408a3          	sb	s3,-143(s0)
      fd = open(name, 0);
    18aa:	4581                	li	a1,0
    18ac:	8562                	mv	a0,s8
    18ae:	701030ef          	jal	57ae <open>
      if ((i == 0 || i >= N / 2) && fd < 0) {
    18b2:	01f5579b          	srliw	a5,a0,0x1f
    18b6:	00f977b3          	and	a5,s2,a5
    18ba:	f3dd                	bnez	a5,1860 <createdelete+0x110>
      } else if ((i >= 1 && i < N / 2) && fd >= 0) {
    18bc:	fb4bfee3          	bgeu	s7,s4,1878 <createdelete+0x128>
      if (fd >= 0)
    18c0:	fc054ce3          	bltz	a0,1898 <createdelete+0x148>
    18c4:	bfc1                	j	1894 <createdelete+0x144>
  for (i = 0; i < N; i++) {
    18c6:	2a85                	addiw	s5,s5,1
    18c8:	2a05                	addiw	s4,s4,1
    18ca:	2985                	addiw	s3,s3,1
    18cc:	0ff9f993          	zext.b	s3,s3
    18d0:	47d1                	li	a5,20
    18d2:	00fa8a63          	beq	s5,a5,18e6 <createdelete+0x196>
      if ((i == 0 || i >= N / 2) && fd < 0) {
    18d6:	001ab913          	seqz	s2,s5
    18da:	015d27b3          	slt	a5,s10,s5
    18de:	00f96933          	or	s2,s2,a5
    18e2:	84e6                	mv	s1,s9
    18e4:	bf7d                	j	18a2 <createdelete+0x152>
  for (i = 0; i < N; i++) {
    18e6:	03000913          	li	s2,48
  name[0] = name[1] = name[2] = 0;
    18ea:	07000b13          	li	s6,112
      unlink(name);
    18ee:	f7040a13          	addi	s4,s0,-144
    for (pi = 0; pi < NCHILD; pi++) {
    18f2:	07400993          	li	s3,116
  for (i = 0; i < N; i++) {
    18f6:	04400a93          	li	s5,68
  name[0] = name[1] = name[2] = 0;
    18fa:	84da                	mv	s1,s6
      name[0] = 'p' + pi;
    18fc:	f6940823          	sb	s1,-144(s0)
      name[1] = '0' + i;
    1900:	f72408a3          	sb	s2,-143(s0)
      unlink(name);
    1904:	8552                	mv	a0,s4
    1906:	6b9030ef          	jal	57be <unlink>
    for (pi = 0; pi < NCHILD; pi++) {
    190a:	2485                	addiw	s1,s1,1
    190c:	0ff4f493          	zext.b	s1,s1
    1910:	ff3496e3          	bne	s1,s3,18fc <createdelete+0x1ac>
  for (i = 0; i < N; i++) {
    1914:	2905                	addiw	s2,s2,1
    1916:	0ff97913          	zext.b	s2,s2
    191a:	ff5910e3          	bne	s2,s5,18fa <createdelete+0x1aa>
}
    191e:	60ea                	ld	ra,152(sp)
    1920:	644a                	ld	s0,144(sp)
    1922:	64aa                	ld	s1,136(sp)
    1924:	690a                	ld	s2,128(sp)
    1926:	79e6                	ld	s3,120(sp)
    1928:	7a46                	ld	s4,112(sp)
    192a:	7aa6                	ld	s5,104(sp)
    192c:	7b06                	ld	s6,96(sp)
    192e:	6be6                	ld	s7,88(sp)
    1930:	6c46                	ld	s8,80(sp)
    1932:	6ca6                	ld	s9,72(sp)
    1934:	6d06                	ld	s10,64(sp)
    1936:	7de2                	ld	s11,56(sp)
    1938:	610d                	addi	sp,sp,160
    193a:	8082                	ret

000000000000193c <linkunlink>:
{
    193c:	711d                	addi	sp,sp,-96
    193e:	ec86                	sd	ra,88(sp)
    1940:	e8a2                	sd	s0,80(sp)
    1942:	e4a6                	sd	s1,72(sp)
    1944:	e0ca                	sd	s2,64(sp)
    1946:	fc4e                	sd	s3,56(sp)
    1948:	f852                	sd	s4,48(sp)
    194a:	f456                	sd	s5,40(sp)
    194c:	f05a                	sd	s6,32(sp)
    194e:	ec5e                	sd	s7,24(sp)
    1950:	e862                	sd	s8,16(sp)
    1952:	e466                	sd	s9,8(sp)
    1954:	e06a                	sd	s10,0(sp)
    1956:	1080                	addi	s0,sp,96
    1958:	84aa                	mv	s1,a0
  unlink("x");
    195a:	00004517          	auipc	a0,0x4
    195e:	4ee50513          	addi	a0,a0,1262 # 5e48 <malloc+0x1a0>
    1962:	65d030ef          	jal	57be <unlink>
  pid = fork();
    1966:	601030ef          	jal	5766 <fork>
  if (pid < 0) {
    196a:	04054663          	bltz	a0,19b6 <linkunlink+0x7a>
    196e:	8d2a                	mv	s10,a0
  unsigned int x = (pid ? 1 : 97);
    1970:	00153913          	seqz	s2,a0
    1974:	41200933          	neg	s2,s2
    1978:	06097913          	andi	s2,s2,96
    197c:	0905                	addi	s2,s2,1
    197e:	06400493          	li	s1,100
    x = x * 1103515245 + 12345;
    1982:	41c65ab7          	lui	s5,0x41c65
    1986:	e6da8a9b          	addiw	s5,s5,-403 # 41c64e6d <base+0x41c55175>
    198a:	6a0d                	lui	s4,0x3
    198c:	039a0a1b          	addiw	s4,s4,57 # 3039 <subdir+0x4b3>
    if ((x % 3) == 0) {
    1990:	000ab9b7          	lui	s3,0xab
    1994:	aab98993          	addi	s3,s3,-1365 # aaaab <base+0x9adb3>
    1998:	09b2                	slli	s3,s3,0xc
    199a:	aab98993          	addi	s3,s3,-1365
    } else if ((x % 3) == 1) {
    199e:	4b85                	li	s7,1
      unlink("x");
    19a0:	00004b17          	auipc	s6,0x4
    19a4:	4a8b0b13          	addi	s6,s6,1192 # 5e48 <malloc+0x1a0>
      link("cat", "x");
    19a8:	00005c97          	auipc	s9,0x5
    19ac:	eb0c8c93          	addi	s9,s9,-336 # 6858 <malloc+0xbb0>
      close(open("x", O_RDWR | O_CREATE));
    19b0:	20200c13          	li	s8,514
    19b4:	a03d                	j	19e2 <linkunlink+0xa6>
    printf("%s: fork failed\n", s);
    19b6:	85a6                	mv	a1,s1
    19b8:	00005517          	auipc	a0,0x5
    19bc:	cb050513          	addi	a0,a0,-848 # 6668 <malloc+0x9c0>
    19c0:	22c040ef          	jal	5bec <printf>
    exit(1);
    19c4:	4505                	li	a0,1
    19c6:	5a9030ef          	jal	576e <exit>
      close(open("x", O_RDWR | O_CREATE));
    19ca:	85e2                	mv	a1,s8
    19cc:	855a                	mv	a0,s6
    19ce:	5e1030ef          	jal	57ae <open>
    19d2:	5c5030ef          	jal	5796 <close>
    19d6:	a021                	j	19de <linkunlink+0xa2>
      unlink("x");
    19d8:	855a                	mv	a0,s6
    19da:	5e5030ef          	jal	57be <unlink>
  for (i = 0; i < 100; i++) {
    19de:	34fd                	addiw	s1,s1,-1
    19e0:	c885                	beqz	s1,1a10 <linkunlink+0xd4>
    x = x * 1103515245 + 12345;
    19e2:	035907bb          	mulw	a5,s2,s5
    19e6:	00fa07bb          	addw	a5,s4,a5
    19ea:	893e                	mv	s2,a5
    if ((x % 3) == 0) {
    19ec:	02079713          	slli	a4,a5,0x20
    19f0:	9301                	srli	a4,a4,0x20
    19f2:	03370733          	mul	a4,a4,s3
    19f6:	9305                	srli	a4,a4,0x21
    19f8:	0017169b          	slliw	a3,a4,0x1
    19fc:	9f35                	addw	a4,a4,a3
    19fe:	9f99                	subw	a5,a5,a4
    1a00:	d7e9                	beqz	a5,19ca <linkunlink+0x8e>
    } else if ((x % 3) == 1) {
    1a02:	fd779be3          	bne	a5,s7,19d8 <linkunlink+0x9c>
      link("cat", "x");
    1a06:	85da                	mv	a1,s6
    1a08:	8566                	mv	a0,s9
    1a0a:	5c5030ef          	jal	57ce <link>
    1a0e:	bfc1                	j	19de <linkunlink+0xa2>
  if (pid)
    1a10:	020d0363          	beqz	s10,1a36 <linkunlink+0xfa>
    wait(0);
    1a14:	4501                	li	a0,0
    1a16:	561030ef          	jal	5776 <wait>
}
    1a1a:	60e6                	ld	ra,88(sp)
    1a1c:	6446                	ld	s0,80(sp)
    1a1e:	64a6                	ld	s1,72(sp)
    1a20:	6906                	ld	s2,64(sp)
    1a22:	79e2                	ld	s3,56(sp)
    1a24:	7a42                	ld	s4,48(sp)
    1a26:	7aa2                	ld	s5,40(sp)
    1a28:	7b02                	ld	s6,32(sp)
    1a2a:	6be2                	ld	s7,24(sp)
    1a2c:	6c42                	ld	s8,16(sp)
    1a2e:	6ca2                	ld	s9,8(sp)
    1a30:	6d02                	ld	s10,0(sp)
    1a32:	6125                	addi	sp,sp,96
    1a34:	8082                	ret
    exit(0);
    1a36:	4501                	li	a0,0
    1a38:	537030ef          	jal	576e <exit>

0000000000001a3c <forktest>:
{
    1a3c:	7179                	addi	sp,sp,-48
    1a3e:	f406                	sd	ra,40(sp)
    1a40:	f022                	sd	s0,32(sp)
    1a42:	ec26                	sd	s1,24(sp)
    1a44:	e84a                	sd	s2,16(sp)
    1a46:	e44e                	sd	s3,8(sp)
    1a48:	1800                	addi	s0,sp,48
    1a4a:	89aa                	mv	s3,a0
  for (n = 0; n < N; n++) {
    1a4c:	4481                	li	s1,0
    1a4e:	3e800913          	li	s2,1000
    pid = fork();
    1a52:	515030ef          	jal	5766 <fork>
    if (pid < 0)
    1a56:	06054063          	bltz	a0,1ab6 <forktest+0x7a>
    if (pid == 0)
    1a5a:	cd11                	beqz	a0,1a76 <forktest+0x3a>
  for (n = 0; n < N; n++) {
    1a5c:	2485                	addiw	s1,s1,1
    1a5e:	ff249ae3          	bne	s1,s2,1a52 <forktest+0x16>
    printf("%s: fork claimed to work 1000 times!\n", s);
    1a62:	85ce                	mv	a1,s3
    1a64:	00005517          	auipc	a0,0x5
    1a68:	e4450513          	addi	a0,a0,-444 # 68a8 <malloc+0xc00>
    1a6c:	180040ef          	jal	5bec <printf>
    exit(1);
    1a70:	4505                	li	a0,1
    1a72:	4fd030ef          	jal	576e <exit>
      exit(0);
    1a76:	4f9030ef          	jal	576e <exit>
    printf("%s: no fork at all!\n", s);
    1a7a:	85ce                	mv	a1,s3
    1a7c:	00005517          	auipc	a0,0x5
    1a80:	de450513          	addi	a0,a0,-540 # 6860 <malloc+0xbb8>
    1a84:	168040ef          	jal	5bec <printf>
    exit(1);
    1a88:	4505                	li	a0,1
    1a8a:	4e5030ef          	jal	576e <exit>
      printf("%s: wait stopped early\n", s);
    1a8e:	85ce                	mv	a1,s3
    1a90:	00005517          	auipc	a0,0x5
    1a94:	de850513          	addi	a0,a0,-536 # 6878 <malloc+0xbd0>
    1a98:	154040ef          	jal	5bec <printf>
      exit(1);
    1a9c:	4505                	li	a0,1
    1a9e:	4d1030ef          	jal	576e <exit>
    printf("%s: wait got too many\n", s);
    1aa2:	85ce                	mv	a1,s3
    1aa4:	00005517          	auipc	a0,0x5
    1aa8:	dec50513          	addi	a0,a0,-532 # 6890 <malloc+0xbe8>
    1aac:	140040ef          	jal	5bec <printf>
    exit(1);
    1ab0:	4505                	li	a0,1
    1ab2:	4bd030ef          	jal	576e <exit>
  if (n == 0) {
    1ab6:	d0f1                	beqz	s1,1a7a <forktest+0x3e>
  for (; n > 0; n--) {
    1ab8:	00905963          	blez	s1,1aca <forktest+0x8e>
    if (wait(0) < 0) {
    1abc:	4501                	li	a0,0
    1abe:	4b9030ef          	jal	5776 <wait>
    1ac2:	fc0546e3          	bltz	a0,1a8e <forktest+0x52>
  for (; n > 0; n--) {
    1ac6:	34fd                	addiw	s1,s1,-1
    1ac8:	f8f5                	bnez	s1,1abc <forktest+0x80>
  if (wait(0) != -1) {
    1aca:	4501                	li	a0,0
    1acc:	4ab030ef          	jal	5776 <wait>
    1ad0:	57fd                	li	a5,-1
    1ad2:	fcf518e3          	bne	a0,a5,1aa2 <forktest+0x66>
}
    1ad6:	70a2                	ld	ra,40(sp)
    1ad8:	7402                	ld	s0,32(sp)
    1ada:	64e2                	ld	s1,24(sp)
    1adc:	6942                	ld	s2,16(sp)
    1ade:	69a2                	ld	s3,8(sp)
    1ae0:	6145                	addi	sp,sp,48
    1ae2:	8082                	ret

0000000000001ae4 <kernmem>:
{
    1ae4:	715d                	addi	sp,sp,-80
    1ae6:	e486                	sd	ra,72(sp)
    1ae8:	e0a2                	sd	s0,64(sp)
    1aea:	fc26                	sd	s1,56(sp)
    1aec:	f84a                	sd	s2,48(sp)
    1aee:	f44e                	sd	s3,40(sp)
    1af0:	f052                	sd	s4,32(sp)
    1af2:	ec56                	sd	s5,24(sp)
    1af4:	e85a                	sd	s6,16(sp)
    1af6:	0880                	addi	s0,sp,80
    1af8:	8b2a                	mv	s6,a0
  for (a = (char *)(KERNBASE); a < (char *)(KERNBASE + 2000000); a += 50000) {
    1afa:	4485                	li	s1,1
    1afc:	04fe                	slli	s1,s1,0x1f
    wait(&xstatus);
    1afe:	fbc40a93          	addi	s5,s0,-68
    if (xstatus != -1) // did kernel kill child?
    1b02:	5a7d                	li	s4,-1
  for (a = (char *)(KERNBASE); a < (char *)(KERNBASE + 2000000); a += 50000) {
    1b04:	69b1                	lui	s3,0xc
    1b06:	35098993          	addi	s3,s3,848 # c350 <uninit+0x1d68>
    1b0a:	1003d937          	lui	s2,0x1003d
    1b0e:	090e                	slli	s2,s2,0x3
    1b10:	48090913          	addi	s2,s2,1152 # 1003d480 <base+0x1002d788>
    pid = fork();
    1b14:	453030ef          	jal	5766 <fork>
    if (pid < 0) {
    1b18:	02054763          	bltz	a0,1b46 <kernmem+0x62>
    if (pid == 0) {
    1b1c:	cd1d                	beqz	a0,1b5a <kernmem+0x76>
    wait(&xstatus);
    1b1e:	8556                	mv	a0,s5
    1b20:	457030ef          	jal	5776 <wait>
    if (xstatus != -1) // did kernel kill child?
    1b24:	fbc42783          	lw	a5,-68(s0)
    1b28:	05479663          	bne	a5,s4,1b74 <kernmem+0x90>
  for (a = (char *)(KERNBASE); a < (char *)(KERNBASE + 2000000); a += 50000) {
    1b2c:	94ce                	add	s1,s1,s3
    1b2e:	ff2493e3          	bne	s1,s2,1b14 <kernmem+0x30>
}
    1b32:	60a6                	ld	ra,72(sp)
    1b34:	6406                	ld	s0,64(sp)
    1b36:	74e2                	ld	s1,56(sp)
    1b38:	7942                	ld	s2,48(sp)
    1b3a:	79a2                	ld	s3,40(sp)
    1b3c:	7a02                	ld	s4,32(sp)
    1b3e:	6ae2                	ld	s5,24(sp)
    1b40:	6b42                	ld	s6,16(sp)
    1b42:	6161                	addi	sp,sp,80
    1b44:	8082                	ret
      printf("%s: fork failed\n", s);
    1b46:	85da                	mv	a1,s6
    1b48:	00005517          	auipc	a0,0x5
    1b4c:	b2050513          	addi	a0,a0,-1248 # 6668 <malloc+0x9c0>
    1b50:	09c040ef          	jal	5bec <printf>
      exit(1);
    1b54:	4505                	li	a0,1
    1b56:	419030ef          	jal	576e <exit>
      printf("%s: oops could read %p = %x\n", s, a, *a);
    1b5a:	0004c683          	lbu	a3,0(s1)
    1b5e:	8626                	mv	a2,s1
    1b60:	85da                	mv	a1,s6
    1b62:	00005517          	auipc	a0,0x5
    1b66:	d6e50513          	addi	a0,a0,-658 # 68d0 <malloc+0xc28>
    1b6a:	082040ef          	jal	5bec <printf>
      exit(1);
    1b6e:	4505                	li	a0,1
    1b70:	3ff030ef          	jal	576e <exit>
      exit(1);
    1b74:	4505                	li	a0,1
    1b76:	3f9030ef          	jal	576e <exit>

0000000000001b7a <MAXVAplus>:
{
    1b7a:	7139                	addi	sp,sp,-64
    1b7c:	fc06                	sd	ra,56(sp)
    1b7e:	f822                	sd	s0,48(sp)
    1b80:	0080                	addi	s0,sp,64
  volatile uint64 a = MAXVA;
    1b82:	4785                	li	a5,1
    1b84:	179a                	slli	a5,a5,0x26
    1b86:	fcf43423          	sd	a5,-56(s0)
  for (; a != 0; a <<= 1) {
    1b8a:	fc843783          	ld	a5,-56(s0)
    1b8e:	cf9d                	beqz	a5,1bcc <MAXVAplus+0x52>
    1b90:	f426                	sd	s1,40(sp)
    1b92:	f04a                	sd	s2,32(sp)
    1b94:	ec4e                	sd	s3,24(sp)
    1b96:	89aa                	mv	s3,a0
    wait(&xstatus);
    1b98:	fc440913          	addi	s2,s0,-60
    if (xstatus != -1) // did kernel kill child?
    1b9c:	54fd                	li	s1,-1
    pid = fork();
    1b9e:	3c9030ef          	jal	5766 <fork>
    if (pid < 0) {
    1ba2:	02054963          	bltz	a0,1bd4 <MAXVAplus+0x5a>
    if (pid == 0) {
    1ba6:	c129                	beqz	a0,1be8 <MAXVAplus+0x6e>
    wait(&xstatus);
    1ba8:	854a                	mv	a0,s2
    1baa:	3cd030ef          	jal	5776 <wait>
    if (xstatus != -1) // did kernel kill child?
    1bae:	fc442783          	lw	a5,-60(s0)
    1bb2:	04979d63          	bne	a5,s1,1c0c <MAXVAplus+0x92>
  for (; a != 0; a <<= 1) {
    1bb6:	fc843783          	ld	a5,-56(s0)
    1bba:	0786                	slli	a5,a5,0x1
    1bbc:	fcf43423          	sd	a5,-56(s0)
    1bc0:	fc843783          	ld	a5,-56(s0)
    1bc4:	ffe9                	bnez	a5,1b9e <MAXVAplus+0x24>
    1bc6:	74a2                	ld	s1,40(sp)
    1bc8:	7902                	ld	s2,32(sp)
    1bca:	69e2                	ld	s3,24(sp)
}
    1bcc:	70e2                	ld	ra,56(sp)
    1bce:	7442                	ld	s0,48(sp)
    1bd0:	6121                	addi	sp,sp,64
    1bd2:	8082                	ret
      printf("%s: fork failed\n", s);
    1bd4:	85ce                	mv	a1,s3
    1bd6:	00005517          	auipc	a0,0x5
    1bda:	a9250513          	addi	a0,a0,-1390 # 6668 <malloc+0x9c0>
    1bde:	00e040ef          	jal	5bec <printf>
      exit(1);
    1be2:	4505                	li	a0,1
    1be4:	38b030ef          	jal	576e <exit>
      *(char *)a = 99;
    1be8:	fc843783          	ld	a5,-56(s0)
    1bec:	06300713          	li	a4,99
    1bf0:	00e78023          	sb	a4,0(a5)
      printf("%s: oops wrote %p\n", s, (void *)a);
    1bf4:	fc843603          	ld	a2,-56(s0)
    1bf8:	85ce                	mv	a1,s3
    1bfa:	00005517          	auipc	a0,0x5
    1bfe:	cf650513          	addi	a0,a0,-778 # 68f0 <malloc+0xc48>
    1c02:	7eb030ef          	jal	5bec <printf>
      exit(1);
    1c06:	4505                	li	a0,1
    1c08:	367030ef          	jal	576e <exit>
      exit(1);
    1c0c:	4505                	li	a0,1
    1c0e:	361030ef          	jal	576e <exit>

0000000000001c12 <stacktest>:
{
    1c12:	7179                	addi	sp,sp,-48
    1c14:	f406                	sd	ra,40(sp)
    1c16:	f022                	sd	s0,32(sp)
    1c18:	ec26                	sd	s1,24(sp)
    1c1a:	1800                	addi	s0,sp,48
    1c1c:	84aa                	mv	s1,a0
  pid = fork();
    1c1e:	349030ef          	jal	5766 <fork>
  if (pid == 0) {
    1c22:	cd11                	beqz	a0,1c3e <stacktest+0x2c>
  } else if (pid < 0) {
    1c24:	02054c63          	bltz	a0,1c5c <stacktest+0x4a>
  wait(&xstatus);
    1c28:	fdc40513          	addi	a0,s0,-36
    1c2c:	34b030ef          	jal	5776 <wait>
  if (xstatus == -1) // kernel killed child?
    1c30:	fdc42503          	lw	a0,-36(s0)
    1c34:	57fd                	li	a5,-1
    1c36:	02f50d63          	beq	a0,a5,1c70 <stacktest+0x5e>
    exit(xstatus);
    1c3a:	335030ef          	jal	576e <exit>

static inline uint64
r_sp()
{
  uint64 x;
  asm volatile("mv %0, sp" : "=r"(x));
    1c3e:	870a                	mv	a4,sp
    printf("%s: stacktest: read below stack %d\n", s, *sp);
    1c40:	77fd                	lui	a5,0xfffff
    1c42:	97ba                	add	a5,a5,a4
    1c44:	0007c603          	lbu	a2,0(a5) # fffffffffffff000 <base+0xfffffffffffef308>
    1c48:	85a6                	mv	a1,s1
    1c4a:	00005517          	auipc	a0,0x5
    1c4e:	cbe50513          	addi	a0,a0,-834 # 6908 <malloc+0xc60>
    1c52:	79b030ef          	jal	5bec <printf>
    exit(1);
    1c56:	4505                	li	a0,1
    1c58:	317030ef          	jal	576e <exit>
    printf("%s: fork failed\n", s);
    1c5c:	85a6                	mv	a1,s1
    1c5e:	00005517          	auipc	a0,0x5
    1c62:	a0a50513          	addi	a0,a0,-1526 # 6668 <malloc+0x9c0>
    1c66:	787030ef          	jal	5bec <printf>
    exit(1);
    1c6a:	4505                	li	a0,1
    1c6c:	303030ef          	jal	576e <exit>
    exit(0);
    1c70:	4501                	li	a0,0
    1c72:	2fd030ef          	jal	576e <exit>

0000000000001c76 <nowrite>:
{
    1c76:	7159                	addi	sp,sp,-112
    1c78:	f486                	sd	ra,104(sp)
    1c7a:	f0a2                	sd	s0,96(sp)
    1c7c:	eca6                	sd	s1,88(sp)
    1c7e:	e8ca                	sd	s2,80(sp)
    1c80:	e4ce                	sd	s3,72(sp)
    1c82:	e0d2                	sd	s4,64(sp)
    1c84:	1880                	addi	s0,sp,112
    1c86:	8a2a                	mv	s4,a0
  uint64 addrs[] = {0,
    1c88:	00007797          	auipc	a5,0x7
    1c8c:	a6878793          	addi	a5,a5,-1432 # 86f0 <malloc+0x2a48>
    1c90:	7788                	ld	a0,40(a5)
    1c92:	7b8c                	ld	a1,48(a5)
    1c94:	7f90                	ld	a2,56(a5)
    1c96:	63b4                	ld	a3,64(a5)
    1c98:	67b8                	ld	a4,72(a5)
    1c9a:	f8a43c23          	sd	a0,-104(s0)
    1c9e:	fab43023          	sd	a1,-96(s0)
    1ca2:	fac43423          	sd	a2,-88(s0)
    1ca6:	fad43823          	sd	a3,-80(s0)
    1caa:	fae43c23          	sd	a4,-72(s0)
    1cae:	6bbc                	ld	a5,80(a5)
    1cb0:	fcf43023          	sd	a5,-64(s0)
  for (int ai = 0; ai < sizeof(addrs) / sizeof(addrs[0]); ai++) {
    1cb4:	4481                	li	s1,0
    wait(&xstatus);
    1cb6:	fcc40913          	addi	s2,s0,-52
  for (int ai = 0; ai < sizeof(addrs) / sizeof(addrs[0]); ai++) {
    1cba:	4999                	li	s3,6
    pid = fork();
    1cbc:	2ab030ef          	jal	5766 <fork>
    if (pid == 0) {
    1cc0:	cd19                	beqz	a0,1cde <nowrite+0x68>
    } else if (pid < 0) {
    1cc2:	04054063          	bltz	a0,1d02 <nowrite+0x8c>
    wait(&xstatus);
    1cc6:	854a                	mv	a0,s2
    1cc8:	2af030ef          	jal	5776 <wait>
    if (xstatus == 0) {
    1ccc:	fcc42783          	lw	a5,-52(s0)
    1cd0:	c3b9                	beqz	a5,1d16 <nowrite+0xa0>
  for (int ai = 0; ai < sizeof(addrs) / sizeof(addrs[0]); ai++) {
    1cd2:	2485                	addiw	s1,s1,1
    1cd4:	ff3494e3          	bne	s1,s3,1cbc <nowrite+0x46>
  exit(0);
    1cd8:	4501                	li	a0,0
    1cda:	295030ef          	jal	576e <exit>
      volatile int *addr = (int *)addrs[ai];
    1cde:	048e                	slli	s1,s1,0x3
    1ce0:	fd040793          	addi	a5,s0,-48
    1ce4:	94be                	add	s1,s1,a5
    1ce6:	fc84b603          	ld	a2,-56(s1)
      *addr = 10;
    1cea:	47a9                	li	a5,10
    1cec:	c21c                	sw	a5,0(a2)
      printf("%s: write to %p did not fail!\n", s, addr);
    1cee:	85d2                	mv	a1,s4
    1cf0:	00005517          	auipc	a0,0x5
    1cf4:	c4050513          	addi	a0,a0,-960 # 6930 <malloc+0xc88>
    1cf8:	6f5030ef          	jal	5bec <printf>
      exit(0);
    1cfc:	4501                	li	a0,0
    1cfe:	271030ef          	jal	576e <exit>
      printf("%s: fork failed\n", s);
    1d02:	85d2                	mv	a1,s4
    1d04:	00005517          	auipc	a0,0x5
    1d08:	96450513          	addi	a0,a0,-1692 # 6668 <malloc+0x9c0>
    1d0c:	6e1030ef          	jal	5bec <printf>
      exit(1);
    1d10:	4505                	li	a0,1
    1d12:	25d030ef          	jal	576e <exit>
      exit(1);
    1d16:	4505                	li	a0,1
    1d18:	257030ef          	jal	576e <exit>

0000000000001d1c <manywrites>:
{
    1d1c:	7159                	addi	sp,sp,-112
    1d1e:	f486                	sd	ra,104(sp)
    1d20:	f0a2                	sd	s0,96(sp)
    1d22:	eca6                	sd	s1,88(sp)
    1d24:	e8ca                	sd	s2,80(sp)
    1d26:	e4ce                	sd	s3,72(sp)
    1d28:	ec66                	sd	s9,24(sp)
    1d2a:	1880                	addi	s0,sp,112
    1d2c:	8caa                	mv	s9,a0
  for (int ci = 0; ci < nchildren; ci++) {
    1d2e:	4901                	li	s2,0
    1d30:	4991                	li	s3,4
    int pid = fork();
    1d32:	235030ef          	jal	5766 <fork>
    1d36:	84aa                	mv	s1,a0
    if (pid < 0) {
    1d38:	02054c63          	bltz	a0,1d70 <manywrites+0x54>
    if (pid == 0) {
    1d3c:	c929                	beqz	a0,1d8e <manywrites+0x72>
  for (int ci = 0; ci < nchildren; ci++) {
    1d3e:	2905                	addiw	s2,s2,1
    1d40:	ff3919e3          	bne	s2,s3,1d32 <manywrites+0x16>
    1d44:	4491                	li	s1,4
    wait(&st);
    1d46:	f9840913          	addi	s2,s0,-104
    int st = 0;
    1d4a:	f8042c23          	sw	zero,-104(s0)
    wait(&st);
    1d4e:	854a                	mv	a0,s2
    1d50:	227030ef          	jal	5776 <wait>
    if (st != 0)
    1d54:	f9842503          	lw	a0,-104(s0)
    1d58:	0e051763          	bnez	a0,1e46 <manywrites+0x12a>
  for (int ci = 0; ci < nchildren; ci++) {
    1d5c:	34fd                	addiw	s1,s1,-1
    1d5e:	f4f5                	bnez	s1,1d4a <manywrites+0x2e>
    1d60:	e0d2                	sd	s4,64(sp)
    1d62:	fc56                	sd	s5,56(sp)
    1d64:	f85a                	sd	s6,48(sp)
    1d66:	f45e                	sd	s7,40(sp)
    1d68:	f062                	sd	s8,32(sp)
    1d6a:	e86a                	sd	s10,16(sp)
  exit(0);
    1d6c:	203030ef          	jal	576e <exit>
    1d70:	e0d2                	sd	s4,64(sp)
    1d72:	fc56                	sd	s5,56(sp)
    1d74:	f85a                	sd	s6,48(sp)
    1d76:	f45e                	sd	s7,40(sp)
    1d78:	f062                	sd	s8,32(sp)
    1d7a:	e86a                	sd	s10,16(sp)
      printf("fork failed\n");
    1d7c:	00006517          	auipc	a0,0x6
    1d80:	fdc50513          	addi	a0,a0,-36 # 7d58 <malloc+0x20b0>
    1d84:	669030ef          	jal	5bec <printf>
      exit(1);
    1d88:	4505                	li	a0,1
    1d8a:	1e5030ef          	jal	576e <exit>
    1d8e:	e0d2                	sd	s4,64(sp)
    1d90:	fc56                	sd	s5,56(sp)
    1d92:	f85a                	sd	s6,48(sp)
    1d94:	f45e                	sd	s7,40(sp)
    1d96:	f062                	sd	s8,32(sp)
    1d98:	e86a                	sd	s10,16(sp)
      name[0] = 'b';
    1d9a:	06200793          	li	a5,98
    1d9e:	f8f40c23          	sb	a5,-104(s0)
      name[1] = 'a' + ci;
    1da2:	0619079b          	addiw	a5,s2,97
    1da6:	f8f40ca3          	sb	a5,-103(s0)
      name[2] = '\0';
    1daa:	f8040d23          	sb	zero,-102(s0)
      unlink(name);
    1dae:	f9840513          	addi	a0,s0,-104
    1db2:	20d030ef          	jal	57be <unlink>
    1db6:	47f9                	li	a5,30
    1db8:	8d3e                	mv	s10,a5
          int fd = open(name, O_CREATE | O_RDWR);
    1dba:	f9840b93          	addi	s7,s0,-104
    1dbe:	20200b13          	li	s6,514
          int cc = write(fd, buf, sz);
    1dc2:	6a8d                	lui	s5,0x3
    1dc4:	0000bc17          	auipc	s8,0xb
    1dc8:	f34c0c13          	addi	s8,s8,-204 # ccf8 <buf>
        for (int i = 0; i < ci + 1; i++) {
    1dcc:	8a26                	mv	s4,s1
    1dce:	02094563          	bltz	s2,1df8 <manywrites+0xdc>
          int fd = open(name, O_CREATE | O_RDWR);
    1dd2:	85da                	mv	a1,s6
    1dd4:	855e                	mv	a0,s7
    1dd6:	1d9030ef          	jal	57ae <open>
    1dda:	89aa                	mv	s3,a0
          if (fd < 0) {
    1ddc:	02054d63          	bltz	a0,1e16 <manywrites+0xfa>
          int cc = write(fd, buf, sz);
    1de0:	8656                	mv	a2,s5
    1de2:	85e2                	mv	a1,s8
    1de4:	1ab030ef          	jal	578e <write>
          if (cc != sz) {
    1de8:	05551363          	bne	a0,s5,1e2e <manywrites+0x112>
          close(fd);
    1dec:	854e                	mv	a0,s3
    1dee:	1a9030ef          	jal	5796 <close>
        for (int i = 0; i < ci + 1; i++) {
    1df2:	2a05                	addiw	s4,s4,1
    1df4:	fd495fe3          	bge	s2,s4,1dd2 <manywrites+0xb6>
        unlink(name);
    1df8:	f9840513          	addi	a0,s0,-104
    1dfc:	1c3030ef          	jal	57be <unlink>
      for (int iters = 0; iters < howmany; iters++) {
    1e00:	fffd079b          	addiw	a5,s10,-1
    1e04:	8d3e                	mv	s10,a5
    1e06:	f3f9                	bnez	a5,1dcc <manywrites+0xb0>
      unlink(name);
    1e08:	f9840513          	addi	a0,s0,-104
    1e0c:	1b3030ef          	jal	57be <unlink>
      exit(0);
    1e10:	4501                	li	a0,0
    1e12:	15d030ef          	jal	576e <exit>
            printf("%s: cannot create %s\n", s, name);
    1e16:	f9840613          	addi	a2,s0,-104
    1e1a:	85e6                	mv	a1,s9
    1e1c:	00005517          	auipc	a0,0x5
    1e20:	b3450513          	addi	a0,a0,-1228 # 6950 <malloc+0xca8>
    1e24:	5c9030ef          	jal	5bec <printf>
            exit(1);
    1e28:	4505                	li	a0,1
    1e2a:	145030ef          	jal	576e <exit>
            printf("%s: write(%d) ret %d\n", s, sz, cc);
    1e2e:	86aa                	mv	a3,a0
    1e30:	660d                	lui	a2,0x3
    1e32:	85e6                	mv	a1,s9
    1e34:	00004517          	auipc	a0,0x4
    1e38:	07450513          	addi	a0,a0,116 # 5ea8 <malloc+0x200>
    1e3c:	5b1030ef          	jal	5bec <printf>
            exit(1);
    1e40:	4505                	li	a0,1
    1e42:	12d030ef          	jal	576e <exit>
    1e46:	e0d2                	sd	s4,64(sp)
    1e48:	fc56                	sd	s5,56(sp)
    1e4a:	f85a                	sd	s6,48(sp)
    1e4c:	f45e                	sd	s7,40(sp)
    1e4e:	f062                	sd	s8,32(sp)
    1e50:	e86a                	sd	s10,16(sp)
      exit(st);
    1e52:	11d030ef          	jal	576e <exit>

0000000000001e56 <copyinstr3>:
{
    1e56:	7179                	addi	sp,sp,-48
    1e58:	f406                	sd	ra,40(sp)
    1e5a:	f022                	sd	s0,32(sp)
    1e5c:	ec26                	sd	s1,24(sp)
    1e5e:	1800                	addi	s0,sp,48
  sbrk(8192);
    1e60:	6509                	lui	a0,0x2
    1e62:	0d9030ef          	jal	573a <sbrk>
  uint64 top = (uint64)sbrk(0);
    1e66:	4501                	li	a0,0
    1e68:	0d3030ef          	jal	573a <sbrk>
  if ((top % PGSIZE) != 0) {
    1e6c:	03451793          	slli	a5,a0,0x34
    1e70:	e7bd                	bnez	a5,1ede <copyinstr3+0x88>
  top = (uint64)sbrk(0);
    1e72:	4501                	li	a0,0
    1e74:	0c7030ef          	jal	573a <sbrk>
  if (top % PGSIZE) {
    1e78:	03451793          	slli	a5,a0,0x34
    1e7c:	ebad                	bnez	a5,1eee <copyinstr3+0x98>
  char *b = (char *)(top - 1);
    1e7e:	fff50493          	addi	s1,a0,-1 # 1fff <rwsbrk+0xa5>
  *b = 'x';
    1e82:	07800793          	li	a5,120
    1e86:	fef50fa3          	sb	a5,-1(a0)
  int ret = unlink(b);
    1e8a:	8526                	mv	a0,s1
    1e8c:	133030ef          	jal	57be <unlink>
  if (ret != -1) {
    1e90:	57fd                	li	a5,-1
    1e92:	06f51763          	bne	a0,a5,1f00 <copyinstr3+0xaa>
  int fd = open(b, O_CREATE | O_WRONLY);
    1e96:	20100593          	li	a1,513
    1e9a:	8526                	mv	a0,s1
    1e9c:	113030ef          	jal	57ae <open>
  if (fd != -1) {
    1ea0:	57fd                	li	a5,-1
    1ea2:	06f51a63          	bne	a0,a5,1f16 <copyinstr3+0xc0>
  ret = link(b, b);
    1ea6:	85a6                	mv	a1,s1
    1ea8:	8526                	mv	a0,s1
    1eaa:	125030ef          	jal	57ce <link>
  if (ret != -1) {
    1eae:	57fd                	li	a5,-1
    1eb0:	06f51e63          	bne	a0,a5,1f2c <copyinstr3+0xd6>
  char *args[] = {"xx", 0};
    1eb4:	00005797          	auipc	a5,0x5
    1eb8:	79c78793          	addi	a5,a5,1948 # 7650 <malloc+0x19a8>
    1ebc:	fcf43823          	sd	a5,-48(s0)
    1ec0:	fc043c23          	sd	zero,-40(s0)
  ret = exec(b, args);
    1ec4:	fd040593          	addi	a1,s0,-48
    1ec8:	8526                	mv	a0,s1
    1eca:	0dd030ef          	jal	57a6 <exec>
  if (ret != -1) {
    1ece:	57fd                	li	a5,-1
    1ed0:	06f51a63          	bne	a0,a5,1f44 <copyinstr3+0xee>
}
    1ed4:	70a2                	ld	ra,40(sp)
    1ed6:	7402                	ld	s0,32(sp)
    1ed8:	64e2                	ld	s1,24(sp)
    1eda:	6145                	addi	sp,sp,48
    1edc:	8082                	ret
    sbrk(PGSIZE - (top % PGSIZE));
    1ede:	0347d513          	srli	a0,a5,0x34
    1ee2:	6785                	lui	a5,0x1
    1ee4:	40a7853b          	subw	a0,a5,a0
    1ee8:	053030ef          	jal	573a <sbrk>
    1eec:	b759                	j	1e72 <copyinstr3+0x1c>
    printf("oops\n");
    1eee:	00005517          	auipc	a0,0x5
    1ef2:	a7a50513          	addi	a0,a0,-1414 # 6968 <malloc+0xcc0>
    1ef6:	4f7030ef          	jal	5bec <printf>
    exit(1);
    1efa:	4505                	li	a0,1
    1efc:	073030ef          	jal	576e <exit>
    printf("unlink(%s) returned %d, not -1\n", b, ret);
    1f00:	862a                	mv	a2,a0
    1f02:	85a6                	mv	a1,s1
    1f04:	00004517          	auipc	a0,0x4
    1f08:	68450513          	addi	a0,a0,1668 # 6588 <malloc+0x8e0>
    1f0c:	4e1030ef          	jal	5bec <printf>
    exit(1);
    1f10:	4505                	li	a0,1
    1f12:	05d030ef          	jal	576e <exit>
    printf("open(%s) returned %d, not -1\n", b, fd);
    1f16:	862a                	mv	a2,a0
    1f18:	85a6                	mv	a1,s1
    1f1a:	00004517          	auipc	a0,0x4
    1f1e:	68e50513          	addi	a0,a0,1678 # 65a8 <malloc+0x900>
    1f22:	4cb030ef          	jal	5bec <printf>
    exit(1);
    1f26:	4505                	li	a0,1
    1f28:	047030ef          	jal	576e <exit>
    printf("link(%s, %s) returned %d, not -1\n", b, b, ret);
    1f2c:	86aa                	mv	a3,a0
    1f2e:	8626                	mv	a2,s1
    1f30:	85a6                	mv	a1,s1
    1f32:	00004517          	auipc	a0,0x4
    1f36:	69650513          	addi	a0,a0,1686 # 65c8 <malloc+0x920>
    1f3a:	4b3030ef          	jal	5bec <printf>
    exit(1);
    1f3e:	4505                	li	a0,1
    1f40:	02f030ef          	jal	576e <exit>
    printf("exec(%s) returned %d, not -1\n", b, fd);
    1f44:	863e                	mv	a2,a5
    1f46:	85a6                	mv	a1,s1
    1f48:	00004517          	auipc	a0,0x4
    1f4c:	6a850513          	addi	a0,a0,1704 # 65f0 <malloc+0x948>
    1f50:	49d030ef          	jal	5bec <printf>
    exit(1);
    1f54:	4505                	li	a0,1
    1f56:	019030ef          	jal	576e <exit>

0000000000001f5a <rwsbrk>:
{
    1f5a:	1101                	addi	sp,sp,-32
    1f5c:	ec06                	sd	ra,24(sp)
    1f5e:	e822                	sd	s0,16(sp)
    1f60:	1000                	addi	s0,sp,32
  uint64 a = (uint64)sbrk(8192);
    1f62:	6509                	lui	a0,0x2
    1f64:	7d6030ef          	jal	573a <sbrk>
  if (a == (uint64)SBRK_ERROR) {
    1f68:	57fd                	li	a5,-1
    1f6a:	04f50a63          	beq	a0,a5,1fbe <rwsbrk+0x64>
    1f6e:	e426                	sd	s1,8(sp)
    1f70:	84aa                	mv	s1,a0
  if (sbrk(-8192) == SBRK_ERROR) {
    1f72:	7579                	lui	a0,0xffffe
    1f74:	7c6030ef          	jal	573a <sbrk>
    1f78:	57fd                	li	a5,-1
    1f7a:	04f50d63          	beq	a0,a5,1fd4 <rwsbrk+0x7a>
    1f7e:	e04a                	sd	s2,0(sp)
  fd = open("rwsbrk", O_CREATE | O_WRONLY);
    1f80:	20100593          	li	a1,513
    1f84:	00005517          	auipc	a0,0x5
    1f88:	a2450513          	addi	a0,a0,-1500 # 69a8 <malloc+0xd00>
    1f8c:	023030ef          	jal	57ae <open>
    1f90:	892a                	mv	s2,a0
  if (fd < 0) {
    1f92:	04054b63          	bltz	a0,1fe8 <rwsbrk+0x8e>
  n = write(fd, (void *)(a + PGSIZE), 1024);
    1f96:	6785                	lui	a5,0x1
    1f98:	94be                	add	s1,s1,a5
    1f9a:	40000613          	li	a2,1024
    1f9e:	85a6                	mv	a1,s1
    1fa0:	7ee030ef          	jal	578e <write>
    1fa4:	862a                	mv	a2,a0
  if (n >= 0) {
    1fa6:	04054a63          	bltz	a0,1ffa <rwsbrk+0xa0>
    printf("write(fd, %p, 1024) returned %d, not -1\n", (void *)a + PGSIZE, n);
    1faa:	85a6                	mv	a1,s1
    1fac:	00005517          	auipc	a0,0x5
    1fb0:	a1c50513          	addi	a0,a0,-1508 # 69c8 <malloc+0xd20>
    1fb4:	439030ef          	jal	5bec <printf>
    exit(1);
    1fb8:	4505                	li	a0,1
    1fba:	7b4030ef          	jal	576e <exit>
    1fbe:	e426                	sd	s1,8(sp)
    1fc0:	e04a                	sd	s2,0(sp)
    printf("sbrk(rwsbrk) failed\n");
    1fc2:	00005517          	auipc	a0,0x5
    1fc6:	9ae50513          	addi	a0,a0,-1618 # 6970 <malloc+0xcc8>
    1fca:	423030ef          	jal	5bec <printf>
    exit(1);
    1fce:	4505                	li	a0,1
    1fd0:	79e030ef          	jal	576e <exit>
    1fd4:	e04a                	sd	s2,0(sp)
    printf("sbrk(rwsbrk) shrink failed\n");
    1fd6:	00005517          	auipc	a0,0x5
    1fda:	9b250513          	addi	a0,a0,-1614 # 6988 <malloc+0xce0>
    1fde:	40f030ef          	jal	5bec <printf>
    exit(1);
    1fe2:	4505                	li	a0,1
    1fe4:	78a030ef          	jal	576e <exit>
    printf("open(rwsbrk) failed\n");
    1fe8:	00005517          	auipc	a0,0x5
    1fec:	9c850513          	addi	a0,a0,-1592 # 69b0 <malloc+0xd08>
    1ff0:	3fd030ef          	jal	5bec <printf>
    exit(1);
    1ff4:	4505                	li	a0,1
    1ff6:	778030ef          	jal	576e <exit>
  close(fd);
    1ffa:	854a                	mv	a0,s2
    1ffc:	79a030ef          	jal	5796 <close>
  unlink("rwsbrk");
    2000:	00005517          	auipc	a0,0x5
    2004:	9a850513          	addi	a0,a0,-1624 # 69a8 <malloc+0xd00>
    2008:	7b6030ef          	jal	57be <unlink>
  fd = open("README", O_RDONLY);
    200c:	4581                	li	a1,0
    200e:	00004517          	auipc	a0,0x4
    2012:	fa250513          	addi	a0,a0,-94 # 5fb0 <malloc+0x308>
    2016:	798030ef          	jal	57ae <open>
    201a:	892a                	mv	s2,a0
  if (fd < 0) {
    201c:	02054363          	bltz	a0,2042 <rwsbrk+0xe8>
  n = read(fd, (void *)(a + PGSIZE), 10);
    2020:	4629                	li	a2,10
    2022:	85a6                	mv	a1,s1
    2024:	762030ef          	jal	5786 <read>
    2028:	862a                	mv	a2,a0
  if (n >= 0) {
    202a:	02054563          	bltz	a0,2054 <rwsbrk+0xfa>
    printf("read(fd, %p, 10) returned %d, not -1\n", (void *)a + PGSIZE, n);
    202e:	85a6                	mv	a1,s1
    2030:	00005517          	auipc	a0,0x5
    2034:	9c850513          	addi	a0,a0,-1592 # 69f8 <malloc+0xd50>
    2038:	3b5030ef          	jal	5bec <printf>
    exit(1);
    203c:	4505                	li	a0,1
    203e:	730030ef          	jal	576e <exit>
    printf("open(README) failed\n");
    2042:	00004517          	auipc	a0,0x4
    2046:	f7650513          	addi	a0,a0,-138 # 5fb8 <malloc+0x310>
    204a:	3a3030ef          	jal	5bec <printf>
    exit(1);
    204e:	4505                	li	a0,1
    2050:	71e030ef          	jal	576e <exit>
  close(fd);
    2054:	854a                	mv	a0,s2
    2056:	740030ef          	jal	5796 <close>
  exit(0);
    205a:	4501                	li	a0,0
    205c:	712030ef          	jal	576e <exit>

0000000000002060 <sbrkbasic>:
{
    2060:	715d                	addi	sp,sp,-80
    2062:	e486                	sd	ra,72(sp)
    2064:	e0a2                	sd	s0,64(sp)
    2066:	ec56                	sd	s5,24(sp)
    2068:	0880                	addi	s0,sp,80
    206a:	8aaa                	mv	s5,a0
  pid = fork();
    206c:	6fa030ef          	jal	5766 <fork>
  if (pid < 0) {
    2070:	02054c63          	bltz	a0,20a8 <sbrkbasic+0x48>
  if (pid == 0) {
    2074:	ed31                	bnez	a0,20d0 <sbrkbasic+0x70>
    a = sbrk(TOOMUCH);
    2076:	40000537          	lui	a0,0x40000
    207a:	6c0030ef          	jal	573a <sbrk>
    if (a == (char *)SBRK_ERROR) {
    207e:	57fd                	li	a5,-1
    2080:	04f50163          	beq	a0,a5,20c2 <sbrkbasic+0x62>
    2084:	fc26                	sd	s1,56(sp)
    2086:	f84a                	sd	s2,48(sp)
    2088:	f44e                	sd	s3,40(sp)
    208a:	f052                	sd	s4,32(sp)
    for (b = a; b < a + TOOMUCH; b += PGSIZE) {
    208c:	400007b7          	lui	a5,0x40000
    2090:	97aa                	add	a5,a5,a0
      *b = 99;
    2092:	06300693          	li	a3,99
    for (b = a; b < a + TOOMUCH; b += PGSIZE) {
    2096:	6705                	lui	a4,0x1
      *b = 99;
    2098:	00d50023          	sb	a3,0(a0) # 40000000 <base+0x3fff0308>
    for (b = a; b < a + TOOMUCH; b += PGSIZE) {
    209c:	953a                	add	a0,a0,a4
    209e:	fef51de3          	bne	a0,a5,2098 <sbrkbasic+0x38>
    exit(1);
    20a2:	4505                	li	a0,1
    20a4:	6ca030ef          	jal	576e <exit>
    20a8:	fc26                	sd	s1,56(sp)
    20aa:	f84a                	sd	s2,48(sp)
    20ac:	f44e                	sd	s3,40(sp)
    20ae:	f052                	sd	s4,32(sp)
    printf("fork failed in sbrkbasic\n");
    20b0:	00005517          	auipc	a0,0x5
    20b4:	97050513          	addi	a0,a0,-1680 # 6a20 <malloc+0xd78>
    20b8:	335030ef          	jal	5bec <printf>
    exit(1);
    20bc:	4505                	li	a0,1
    20be:	6b0030ef          	jal	576e <exit>
    20c2:	fc26                	sd	s1,56(sp)
    20c4:	f84a                	sd	s2,48(sp)
    20c6:	f44e                	sd	s3,40(sp)
    20c8:	f052                	sd	s4,32(sp)
      exit(0);
    20ca:	4501                	li	a0,0
    20cc:	6a2030ef          	jal	576e <exit>
  wait(&xstatus);
    20d0:	fbc40513          	addi	a0,s0,-68
    20d4:	6a2030ef          	jal	5776 <wait>
  if (xstatus == 1) {
    20d8:	fbc42703          	lw	a4,-68(s0)
    20dc:	4785                	li	a5,1
    20de:	02f70063          	beq	a4,a5,20fe <sbrkbasic+0x9e>
    20e2:	fc26                	sd	s1,56(sp)
    20e4:	f84a                	sd	s2,48(sp)
    20e6:	f44e                	sd	s3,40(sp)
    20e8:	f052                	sd	s4,32(sp)
  a = sbrk(0);
    20ea:	4501                	li	a0,0
    20ec:	64e030ef          	jal	573a <sbrk>
    20f0:	84aa                	mv	s1,a0
  for (i = 0; i < 5000; i++) {
    20f2:	4901                	li	s2,0
    b = sbrk(1);
    20f4:	4985                	li	s3,1
  for (i = 0; i < 5000; i++) {
    20f6:	6a05                	lui	s4,0x1
    20f8:	388a0a13          	addi	s4,s4,904 # 1388 <truncate3+0x14a>
    20fc:	a005                	j	211c <sbrkbasic+0xbc>
    20fe:	fc26                	sd	s1,56(sp)
    2100:	f84a                	sd	s2,48(sp)
    2102:	f44e                	sd	s3,40(sp)
    2104:	f052                	sd	s4,32(sp)
    printf("%s: too much memory allocated!\n", s);
    2106:	85d6                	mv	a1,s5
    2108:	00005517          	auipc	a0,0x5
    210c:	93850513          	addi	a0,a0,-1736 # 6a40 <malloc+0xd98>
    2110:	2dd030ef          	jal	5bec <printf>
    exit(1);
    2114:	4505                	li	a0,1
    2116:	658030ef          	jal	576e <exit>
  for (i = 0; i < 5000; i++) {
    211a:	84be                	mv	s1,a5
    b = sbrk(1);
    211c:	854e                	mv	a0,s3
    211e:	61c030ef          	jal	573a <sbrk>
    if (b != a) {
    2122:	04951163          	bne	a0,s1,2164 <sbrkbasic+0x104>
    *b = 1;
    2126:	01348023          	sb	s3,0(s1)
    a = b + 1;
    212a:	00148793          	addi	a5,s1,1
  for (i = 0; i < 5000; i++) {
    212e:	2905                	addiw	s2,s2,1
    2130:	ff4915e3          	bne	s2,s4,211a <sbrkbasic+0xba>
  pid = fork();
    2134:	632030ef          	jal	5766 <fork>
    2138:	892a                	mv	s2,a0
  if (pid < 0) {
    213a:	04054263          	bltz	a0,217e <sbrkbasic+0x11e>
  c = sbrk(1);
    213e:	4505                	li	a0,1
    2140:	5fa030ef          	jal	573a <sbrk>
  c = sbrk(1);
    2144:	4505                	li	a0,1
    2146:	5f4030ef          	jal	573a <sbrk>
  if (c != a + 1) {
    214a:	0489                	addi	s1,s1,2
    214c:	04950363          	beq	a0,s1,2192 <sbrkbasic+0x132>
    printf("%s: sbrk test failed post-fork\n", s);
    2150:	85d6                	mv	a1,s5
    2152:	00005517          	auipc	a0,0x5
    2156:	94e50513          	addi	a0,a0,-1714 # 6aa0 <malloc+0xdf8>
    215a:	293030ef          	jal	5bec <printf>
    exit(1);
    215e:	4505                	li	a0,1
    2160:	60e030ef          	jal	576e <exit>
      printf("%s: sbrk test failed %d %p %p\n", s, i, a, b);
    2164:	872a                	mv	a4,a0
    2166:	86a6                	mv	a3,s1
    2168:	864a                	mv	a2,s2
    216a:	85d6                	mv	a1,s5
    216c:	00005517          	auipc	a0,0x5
    2170:	8f450513          	addi	a0,a0,-1804 # 6a60 <malloc+0xdb8>
    2174:	279030ef          	jal	5bec <printf>
      exit(1);
    2178:	4505                	li	a0,1
    217a:	5f4030ef          	jal	576e <exit>
    printf("%s: sbrk test fork failed\n", s);
    217e:	85d6                	mv	a1,s5
    2180:	00005517          	auipc	a0,0x5
    2184:	90050513          	addi	a0,a0,-1792 # 6a80 <malloc+0xdd8>
    2188:	265030ef          	jal	5bec <printf>
    exit(1);
    218c:	4505                	li	a0,1
    218e:	5e0030ef          	jal	576e <exit>
  if (pid == 0)
    2192:	00091563          	bnez	s2,219c <sbrkbasic+0x13c>
    exit(0);
    2196:	4501                	li	a0,0
    2198:	5d6030ef          	jal	576e <exit>
  wait(&xstatus);
    219c:	fbc40513          	addi	a0,s0,-68
    21a0:	5d6030ef          	jal	5776 <wait>
  exit(xstatus);
    21a4:	fbc42503          	lw	a0,-68(s0)
    21a8:	5c6030ef          	jal	576e <exit>

00000000000021ac <sbrkmuch>:
{
    21ac:	7179                	addi	sp,sp,-48
    21ae:	f406                	sd	ra,40(sp)
    21b0:	f022                	sd	s0,32(sp)
    21b2:	ec26                	sd	s1,24(sp)
    21b4:	e84a                	sd	s2,16(sp)
    21b6:	e44e                	sd	s3,8(sp)
    21b8:	e052                	sd	s4,0(sp)
    21ba:	1800                	addi	s0,sp,48
    21bc:	89aa                	mv	s3,a0
  oldbrk = sbrk(0);
    21be:	4501                	li	a0,0
    21c0:	57a030ef          	jal	573a <sbrk>
    21c4:	892a                	mv	s2,a0
  a = sbrk(0);
    21c6:	4501                	li	a0,0
    21c8:	572030ef          	jal	573a <sbrk>
    21cc:	84aa                	mv	s1,a0
  p = sbrk(amt);
    21ce:	06400537          	lui	a0,0x6400
    21d2:	9d05                	subw	a0,a0,s1
    21d4:	566030ef          	jal	573a <sbrk>
  if (p != a) {
    21d8:	08a49763          	bne	s1,a0,2266 <sbrkmuch+0xba>
  *lastaddr = 99;
    21dc:	064007b7          	lui	a5,0x6400
    21e0:	06300713          	li	a4,99
    21e4:	fee78fa3          	sb	a4,-1(a5) # 63fffff <base+0x63f0307>
  a = sbrk(0);
    21e8:	4501                	li	a0,0
    21ea:	550030ef          	jal	573a <sbrk>
    21ee:	84aa                	mv	s1,a0
  c = sbrk(-PGSIZE);
    21f0:	757d                	lui	a0,0xfffff
    21f2:	548030ef          	jal	573a <sbrk>
  if (c == (char *)SBRK_ERROR) {
    21f6:	57fd                	li	a5,-1
    21f8:	08f50163          	beq	a0,a5,227a <sbrkmuch+0xce>
  c = sbrk(0);
    21fc:	4501                	li	a0,0
    21fe:	53c030ef          	jal	573a <sbrk>
  if (c != a - PGSIZE) {
    2202:	77fd                	lui	a5,0xfffff
    2204:	97a6                	add	a5,a5,s1
    2206:	08f51463          	bne	a0,a5,228e <sbrkmuch+0xe2>
  a = sbrk(0);
    220a:	4501                	li	a0,0
    220c:	52e030ef          	jal	573a <sbrk>
    2210:	84aa                	mv	s1,a0
  c = sbrk(PGSIZE);
    2212:	6505                	lui	a0,0x1
    2214:	526030ef          	jal	573a <sbrk>
    2218:	8a2a                	mv	s4,a0
  if (c != a || sbrk(0) != a + PGSIZE) {
    221a:	08a49663          	bne	s1,a0,22a6 <sbrkmuch+0xfa>
    221e:	4501                	li	a0,0
    2220:	51a030ef          	jal	573a <sbrk>
    2224:	6785                	lui	a5,0x1
    2226:	97a6                	add	a5,a5,s1
    2228:	06f51f63          	bne	a0,a5,22a6 <sbrkmuch+0xfa>
  if (*lastaddr == 99) {
    222c:	064007b7          	lui	a5,0x6400
    2230:	fff7c703          	lbu	a4,-1(a5) # 63fffff <base+0x63f0307>
    2234:	06300793          	li	a5,99
    2238:	08f70363          	beq	a4,a5,22be <sbrkmuch+0x112>
  a = sbrk(0);
    223c:	4501                	li	a0,0
    223e:	4fc030ef          	jal	573a <sbrk>
    2242:	84aa                	mv	s1,a0
  c = sbrk(-(sbrk(0) - oldbrk));
    2244:	4501                	li	a0,0
    2246:	4f4030ef          	jal	573a <sbrk>
    224a:	40a9053b          	subw	a0,s2,a0
    224e:	4ec030ef          	jal	573a <sbrk>
  if (c != a) {
    2252:	08a49063          	bne	s1,a0,22d2 <sbrkmuch+0x126>
}
    2256:	70a2                	ld	ra,40(sp)
    2258:	7402                	ld	s0,32(sp)
    225a:	64e2                	ld	s1,24(sp)
    225c:	6942                	ld	s2,16(sp)
    225e:	69a2                	ld	s3,8(sp)
    2260:	6a02                	ld	s4,0(sp)
    2262:	6145                	addi	sp,sp,48
    2264:	8082                	ret
    printf("%s: sbrk test failed to grow big address space; enough phys mem?\n",
    2266:	85ce                	mv	a1,s3
    2268:	00005517          	auipc	a0,0x5
    226c:	85850513          	addi	a0,a0,-1960 # 6ac0 <malloc+0xe18>
    2270:	17d030ef          	jal	5bec <printf>
    exit(1);
    2274:	4505                	li	a0,1
    2276:	4f8030ef          	jal	576e <exit>
    printf("%s: sbrk could not deallocate\n", s);
    227a:	85ce                	mv	a1,s3
    227c:	00005517          	auipc	a0,0x5
    2280:	88c50513          	addi	a0,a0,-1908 # 6b08 <malloc+0xe60>
    2284:	169030ef          	jal	5bec <printf>
    exit(1);
    2288:	4505                	li	a0,1
    228a:	4e4030ef          	jal	576e <exit>
    printf("%s: sbrk deallocation produced wrong address, a %p c %p\n", s, a,
    228e:	86aa                	mv	a3,a0
    2290:	8626                	mv	a2,s1
    2292:	85ce                	mv	a1,s3
    2294:	00005517          	auipc	a0,0x5
    2298:	89450513          	addi	a0,a0,-1900 # 6b28 <malloc+0xe80>
    229c:	151030ef          	jal	5bec <printf>
    exit(1);
    22a0:	4505                	li	a0,1
    22a2:	4cc030ef          	jal	576e <exit>
    printf("%s: sbrk re-allocation failed, a %p c %p\n", s, a, c);
    22a6:	86d2                	mv	a3,s4
    22a8:	8626                	mv	a2,s1
    22aa:	85ce                	mv	a1,s3
    22ac:	00005517          	auipc	a0,0x5
    22b0:	8bc50513          	addi	a0,a0,-1860 # 6b68 <malloc+0xec0>
    22b4:	139030ef          	jal	5bec <printf>
    exit(1);
    22b8:	4505                	li	a0,1
    22ba:	4b4030ef          	jal	576e <exit>
    printf("%s: sbrk de-allocation didn't really deallocate\n", s);
    22be:	85ce                	mv	a1,s3
    22c0:	00005517          	auipc	a0,0x5
    22c4:	8d850513          	addi	a0,a0,-1832 # 6b98 <malloc+0xef0>
    22c8:	125030ef          	jal	5bec <printf>
    exit(1);
    22cc:	4505                	li	a0,1
    22ce:	4a0030ef          	jal	576e <exit>
    printf("%s: sbrk downsize failed, a %p c %p\n", s, a, c);
    22d2:	86aa                	mv	a3,a0
    22d4:	8626                	mv	a2,s1
    22d6:	85ce                	mv	a1,s3
    22d8:	00005517          	auipc	a0,0x5
    22dc:	8f850513          	addi	a0,a0,-1800 # 6bd0 <malloc+0xf28>
    22e0:	10d030ef          	jal	5bec <printf>
    exit(1);
    22e4:	4505                	li	a0,1
    22e6:	488030ef          	jal	576e <exit>

00000000000022ea <sbrkarg>:
{
    22ea:	7179                	addi	sp,sp,-48
    22ec:	f406                	sd	ra,40(sp)
    22ee:	f022                	sd	s0,32(sp)
    22f0:	ec26                	sd	s1,24(sp)
    22f2:	e84a                	sd	s2,16(sp)
    22f4:	e44e                	sd	s3,8(sp)
    22f6:	1800                	addi	s0,sp,48
    22f8:	89aa                	mv	s3,a0
  a = sbrk(PGSIZE);
    22fa:	6505                	lui	a0,0x1
    22fc:	43e030ef          	jal	573a <sbrk>
    2300:	892a                	mv	s2,a0
  fd = open("sbrk", O_CREATE | O_WRONLY);
    2302:	20100593          	li	a1,513
    2306:	00005517          	auipc	a0,0x5
    230a:	8f250513          	addi	a0,a0,-1806 # 6bf8 <malloc+0xf50>
    230e:	4a0030ef          	jal	57ae <open>
    2312:	84aa                	mv	s1,a0
  unlink("sbrk");
    2314:	00005517          	auipc	a0,0x5
    2318:	8e450513          	addi	a0,a0,-1820 # 6bf8 <malloc+0xf50>
    231c:	4a2030ef          	jal	57be <unlink>
  if (fd < 0) {
    2320:	0204c963          	bltz	s1,2352 <sbrkarg+0x68>
  if ((n = write(fd, a, PGSIZE)) < 0) {
    2324:	6605                	lui	a2,0x1
    2326:	85ca                	mv	a1,s2
    2328:	8526                	mv	a0,s1
    232a:	464030ef          	jal	578e <write>
    232e:	02054c63          	bltz	a0,2366 <sbrkarg+0x7c>
  close(fd);
    2332:	8526                	mv	a0,s1
    2334:	462030ef          	jal	5796 <close>
  a = sbrk(PGSIZE);
    2338:	6505                	lui	a0,0x1
    233a:	400030ef          	jal	573a <sbrk>
  if (pipe((int *)a) != 0) {
    233e:	440030ef          	jal	577e <pipe>
    2342:	ed05                	bnez	a0,237a <sbrkarg+0x90>
}
    2344:	70a2                	ld	ra,40(sp)
    2346:	7402                	ld	s0,32(sp)
    2348:	64e2                	ld	s1,24(sp)
    234a:	6942                	ld	s2,16(sp)
    234c:	69a2                	ld	s3,8(sp)
    234e:	6145                	addi	sp,sp,48
    2350:	8082                	ret
    printf("%s: open sbrk failed\n", s);
    2352:	85ce                	mv	a1,s3
    2354:	00005517          	auipc	a0,0x5
    2358:	8ac50513          	addi	a0,a0,-1876 # 6c00 <malloc+0xf58>
    235c:	091030ef          	jal	5bec <printf>
    exit(1);
    2360:	4505                	li	a0,1
    2362:	40c030ef          	jal	576e <exit>
    printf("%s: write sbrk failed\n", s);
    2366:	85ce                	mv	a1,s3
    2368:	00005517          	auipc	a0,0x5
    236c:	8b050513          	addi	a0,a0,-1872 # 6c18 <malloc+0xf70>
    2370:	07d030ef          	jal	5bec <printf>
    exit(1);
    2374:	4505                	li	a0,1
    2376:	3f8030ef          	jal	576e <exit>
    printf("%s: pipe() failed\n", s);
    237a:	85ce                	mv	a1,s3
    237c:	00004517          	auipc	a0,0x4
    2380:	37450513          	addi	a0,a0,884 # 66f0 <malloc+0xa48>
    2384:	069030ef          	jal	5bec <printf>
    exit(1);
    2388:	4505                	li	a0,1
    238a:	3e4030ef          	jal	576e <exit>

000000000000238e <argptest>:
{
    238e:	1101                	addi	sp,sp,-32
    2390:	ec06                	sd	ra,24(sp)
    2392:	e822                	sd	s0,16(sp)
    2394:	e426                	sd	s1,8(sp)
    2396:	e04a                	sd	s2,0(sp)
    2398:	1000                	addi	s0,sp,32
    239a:	892a                	mv	s2,a0
  fd = open("init", O_RDONLY);
    239c:	4581                	li	a1,0
    239e:	00005517          	auipc	a0,0x5
    23a2:	89250513          	addi	a0,a0,-1902 # 6c30 <malloc+0xf88>
    23a6:	408030ef          	jal	57ae <open>
  if (fd < 0) {
    23aa:	02054563          	bltz	a0,23d4 <argptest+0x46>
    23ae:	84aa                	mv	s1,a0
  read(fd, sbrk(0) - 1, -1);
    23b0:	4501                	li	a0,0
    23b2:	388030ef          	jal	573a <sbrk>
    23b6:	567d                	li	a2,-1
    23b8:	00c505b3          	add	a1,a0,a2
    23bc:	8526                	mv	a0,s1
    23be:	3c8030ef          	jal	5786 <read>
  close(fd);
    23c2:	8526                	mv	a0,s1
    23c4:	3d2030ef          	jal	5796 <close>
}
    23c8:	60e2                	ld	ra,24(sp)
    23ca:	6442                	ld	s0,16(sp)
    23cc:	64a2                	ld	s1,8(sp)
    23ce:	6902                	ld	s2,0(sp)
    23d0:	6105                	addi	sp,sp,32
    23d2:	8082                	ret
    printf("%s: open failed\n", s);
    23d4:	85ca                	mv	a1,s2
    23d6:	00004517          	auipc	a0,0x4
    23da:	2aa50513          	addi	a0,a0,682 # 6680 <malloc+0x9d8>
    23de:	00f030ef          	jal	5bec <printf>
    exit(1);
    23e2:	4505                	li	a0,1
    23e4:	38a030ef          	jal	576e <exit>

00000000000023e8 <sbrkbugs>:
{
    23e8:	1141                	addi	sp,sp,-16
    23ea:	e406                	sd	ra,8(sp)
    23ec:	e022                	sd	s0,0(sp)
    23ee:	0800                	addi	s0,sp,16
  int pid = fork();
    23f0:	376030ef          	jal	5766 <fork>
  if (pid < 0) {
    23f4:	00054c63          	bltz	a0,240c <sbrkbugs+0x24>
  if (pid == 0) {
    23f8:	e11d                	bnez	a0,241e <sbrkbugs+0x36>
    int sz = (uint64)sbrk(0);
    23fa:	340030ef          	jal	573a <sbrk>
    sbrk(-sz);
    23fe:	40a0053b          	negw	a0,a0
    2402:	338030ef          	jal	573a <sbrk>
    exit(0);
    2406:	4501                	li	a0,0
    2408:	366030ef          	jal	576e <exit>
    printf("fork failed\n");
    240c:	00006517          	auipc	a0,0x6
    2410:	94c50513          	addi	a0,a0,-1716 # 7d58 <malloc+0x20b0>
    2414:	7d8030ef          	jal	5bec <printf>
    exit(1);
    2418:	4505                	li	a0,1
    241a:	354030ef          	jal	576e <exit>
  wait(0);
    241e:	4501                	li	a0,0
    2420:	356030ef          	jal	5776 <wait>
  pid = fork();
    2424:	342030ef          	jal	5766 <fork>
  if (pid < 0) {
    2428:	00054f63          	bltz	a0,2446 <sbrkbugs+0x5e>
  if (pid == 0) {
    242c:	e515                	bnez	a0,2458 <sbrkbugs+0x70>
    int sz = (uint64)sbrk(0);
    242e:	30c030ef          	jal	573a <sbrk>
    sbrk(-(sz - 3500));
    2432:	6785                	lui	a5,0x1
    2434:	dac7879b          	addiw	a5,a5,-596 # dac <linktest+0xe2>
    2438:	40a7853b          	subw	a0,a5,a0
    243c:	2fe030ef          	jal	573a <sbrk>
    exit(0);
    2440:	4501                	li	a0,0
    2442:	32c030ef          	jal	576e <exit>
    printf("fork failed\n");
    2446:	00006517          	auipc	a0,0x6
    244a:	91250513          	addi	a0,a0,-1774 # 7d58 <malloc+0x20b0>
    244e:	79e030ef          	jal	5bec <printf>
    exit(1);
    2452:	4505                	li	a0,1
    2454:	31a030ef          	jal	576e <exit>
  wait(0);
    2458:	4501                	li	a0,0
    245a:	31c030ef          	jal	5776 <wait>
  pid = fork();
    245e:	308030ef          	jal	5766 <fork>
  if (pid < 0) {
    2462:	02054263          	bltz	a0,2486 <sbrkbugs+0x9e>
  if (pid == 0) {
    2466:	e90d                	bnez	a0,2498 <sbrkbugs+0xb0>
    sbrk((10 * PGSIZE + 2048) - (uint64)sbrk(0));
    2468:	2d2030ef          	jal	573a <sbrk>
    246c:	67ad                	lui	a5,0xb
    246e:	8007879b          	addiw	a5,a5,-2048 # a800 <uninit+0x218>
    2472:	40a7853b          	subw	a0,a5,a0
    2476:	2c4030ef          	jal	573a <sbrk>
    sbrk(-10);
    247a:	5559                	li	a0,-10
    247c:	2be030ef          	jal	573a <sbrk>
    exit(0);
    2480:	4501                	li	a0,0
    2482:	2ec030ef          	jal	576e <exit>
    printf("fork failed\n");
    2486:	00006517          	auipc	a0,0x6
    248a:	8d250513          	addi	a0,a0,-1838 # 7d58 <malloc+0x20b0>
    248e:	75e030ef          	jal	5bec <printf>
    exit(1);
    2492:	4505                	li	a0,1
    2494:	2da030ef          	jal	576e <exit>
  wait(0);
    2498:	4501                	li	a0,0
    249a:	2dc030ef          	jal	5776 <wait>
  exit(0);
    249e:	4501                	li	a0,0
    24a0:	2ce030ef          	jal	576e <exit>

00000000000024a4 <sbrklast>:
{
    24a4:	7179                	addi	sp,sp,-48
    24a6:	f406                	sd	ra,40(sp)
    24a8:	f022                	sd	s0,32(sp)
    24aa:	ec26                	sd	s1,24(sp)
    24ac:	e84a                	sd	s2,16(sp)
    24ae:	e44e                	sd	s3,8(sp)
    24b0:	e052                	sd	s4,0(sp)
    24b2:	1800                	addi	s0,sp,48
  uint64 top = (uint64)sbrk(0);
    24b4:	4501                	li	a0,0
    24b6:	284030ef          	jal	573a <sbrk>
  if ((top % PGSIZE) != 0)
    24ba:	03451793          	slli	a5,a0,0x34
    24be:	ebad                	bnez	a5,2530 <sbrklast+0x8c>
  sbrk(PGSIZE);
    24c0:	6505                	lui	a0,0x1
    24c2:	278030ef          	jal	573a <sbrk>
  sbrk(10);
    24c6:	4529                	li	a0,10
    24c8:	272030ef          	jal	573a <sbrk>
  sbrk(-20);
    24cc:	5531                	li	a0,-20
    24ce:	26c030ef          	jal	573a <sbrk>
  top = (uint64)sbrk(0);
    24d2:	4501                	li	a0,0
    24d4:	266030ef          	jal	573a <sbrk>
    24d8:	84aa                	mv	s1,a0
  char *p = (char *)(top - 64);
    24da:	fc050913          	addi	s2,a0,-64 # fc0 <bigdir+0xcc>
  p[0] = 'x';
    24de:	07800993          	li	s3,120
    24e2:	fd350023          	sb	s3,-64(a0)
  p[1] = '\0';
    24e6:	fc0500a3          	sb	zero,-63(a0)
  int fd = open(p, O_RDWR | O_CREATE);
    24ea:	20200593          	li	a1,514
    24ee:	854a                	mv	a0,s2
    24f0:	2be030ef          	jal	57ae <open>
    24f4:	8a2a                	mv	s4,a0
  write(fd, p, 1);
    24f6:	4605                	li	a2,1
    24f8:	85ca                	mv	a1,s2
    24fa:	294030ef          	jal	578e <write>
  close(fd);
    24fe:	8552                	mv	a0,s4
    2500:	296030ef          	jal	5796 <close>
  fd = open(p, O_RDWR);
    2504:	4589                	li	a1,2
    2506:	854a                	mv	a0,s2
    2508:	2a6030ef          	jal	57ae <open>
  p[0] = '\0';
    250c:	fc048023          	sb	zero,-64(s1)
  read(fd, p, 1);
    2510:	4605                	li	a2,1
    2512:	85ca                	mv	a1,s2
    2514:	272030ef          	jal	5786 <read>
  if (p[0] != 'x')
    2518:	fc04c783          	lbu	a5,-64(s1)
    251c:	03379263          	bne	a5,s3,2540 <sbrklast+0x9c>
}
    2520:	70a2                	ld	ra,40(sp)
    2522:	7402                	ld	s0,32(sp)
    2524:	64e2                	ld	s1,24(sp)
    2526:	6942                	ld	s2,16(sp)
    2528:	69a2                	ld	s3,8(sp)
    252a:	6a02                	ld	s4,0(sp)
    252c:	6145                	addi	sp,sp,48
    252e:	8082                	ret
    sbrk(PGSIZE - (top % PGSIZE));
    2530:	0347d513          	srli	a0,a5,0x34
    2534:	6785                	lui	a5,0x1
    2536:	40a7853b          	subw	a0,a5,a0
    253a:	200030ef          	jal	573a <sbrk>
    253e:	b749                	j	24c0 <sbrklast+0x1c>
    exit(1);
    2540:	4505                	li	a0,1
    2542:	22c030ef          	jal	576e <exit>

0000000000002546 <sbrk8000>:
{
    2546:	1141                	addi	sp,sp,-16
    2548:	e406                	sd	ra,8(sp)
    254a:	e022                	sd	s0,0(sp)
    254c:	0800                	addi	s0,sp,16
  sbrk(0x80000004);
    254e:	80000537          	lui	a0,0x80000
    2552:	0511                	addi	a0,a0,4 # ffffffff80000004 <base+0xffffffff7fff030c>
    2554:	1e6030ef          	jal	573a <sbrk>
  volatile char *top = sbrk(0);
    2558:	4501                	li	a0,0
    255a:	1e0030ef          	jal	573a <sbrk>
  *(top - 1) = *(top - 1) + 1;
    255e:	fff54783          	lbu	a5,-1(a0)
    2562:	2785                	addiw	a5,a5,1 # 1001 <bigdir+0x10d>
    2564:	fef50fa3          	sb	a5,-1(a0)
}
    2568:	60a2                	ld	ra,8(sp)
    256a:	6402                	ld	s0,0(sp)
    256c:	0141                	addi	sp,sp,16
    256e:	8082                	ret

0000000000002570 <execout>:
{
    2570:	711d                	addi	sp,sp,-96
    2572:	ec86                	sd	ra,88(sp)
    2574:	e8a2                	sd	s0,80(sp)
    2576:	e4a6                	sd	s1,72(sp)
    2578:	e0ca                	sd	s2,64(sp)
    257a:	fc4e                	sd	s3,56(sp)
    257c:	1080                	addi	s0,sp,96
  for (int avail = 0; avail < 15; avail++) {
    257e:	4901                	li	s2,0
    2580:	49bd                	li	s3,15
    int pid = fork();
    2582:	1e4030ef          	jal	5766 <fork>
    2586:	84aa                	mv	s1,a0
    if (pid < 0) {
    2588:	00054e63          	bltz	a0,25a4 <execout+0x34>
    } else if (pid == 0) {
    258c:	c51d                	beqz	a0,25ba <execout+0x4a>
      wait((int *)0);
    258e:	4501                	li	a0,0
    2590:	1e6030ef          	jal	5776 <wait>
  for (int avail = 0; avail < 15; avail++) {
    2594:	2905                	addiw	s2,s2,1
    2596:	ff3916e3          	bne	s2,s3,2582 <execout+0x12>
    259a:	f852                	sd	s4,48(sp)
    259c:	f456                	sd	s5,40(sp)
  exit(0);
    259e:	4501                	li	a0,0
    25a0:	1ce030ef          	jal	576e <exit>
    25a4:	f852                	sd	s4,48(sp)
    25a6:	f456                	sd	s5,40(sp)
      printf("fork failed\n");
    25a8:	00005517          	auipc	a0,0x5
    25ac:	7b050513          	addi	a0,a0,1968 # 7d58 <malloc+0x20b0>
    25b0:	63c030ef          	jal	5bec <printf>
      exit(1);
    25b4:	4505                	li	a0,1
    25b6:	1b8030ef          	jal	576e <exit>
    25ba:	f852                	sd	s4,48(sp)
    25bc:	f456                	sd	s5,40(sp)
        char *a = sbrk(PGSIZE);
    25be:	6985                	lui	s3,0x1
        if (a == SBRK_ERROR)
    25c0:	5a7d                	li	s4,-1
        *(a + PGSIZE - 1) = 1;
    25c2:	4a85                	li	s5,1
        char *a = sbrk(PGSIZE);
    25c4:	854e                	mv	a0,s3
    25c6:	174030ef          	jal	573a <sbrk>
        if (a == SBRK_ERROR)
    25ca:	01450663          	beq	a0,s4,25d6 <execout+0x66>
        *(a + PGSIZE - 1) = 1;
    25ce:	954e                	add	a0,a0,s3
    25d0:	ff550fa3          	sb	s5,-1(a0)
      while (1) {
    25d4:	bfc5                	j	25c4 <execout+0x54>
        sbrk(-PGSIZE);
    25d6:	79fd                	lui	s3,0xfffff
      for (int i = 0; i < avail; i++)
    25d8:	01205863          	blez	s2,25e8 <execout+0x78>
        sbrk(-PGSIZE);
    25dc:	854e                	mv	a0,s3
    25de:	15c030ef          	jal	573a <sbrk>
      for (int i = 0; i < avail; i++)
    25e2:	2485                	addiw	s1,s1,1
    25e4:	ff249ce3          	bne	s1,s2,25dc <execout+0x6c>
      close(1);
    25e8:	4505                	li	a0,1
    25ea:	1ac030ef          	jal	5796 <close>
      char *args[] = {"echo", "x", 0};
    25ee:	00003797          	auipc	a5,0x3
    25f2:	7ea78793          	addi	a5,a5,2026 # 5dd8 <malloc+0x130>
    25f6:	faf43423          	sd	a5,-88(s0)
    25fa:	00004797          	auipc	a5,0x4
    25fe:	84e78793          	addi	a5,a5,-1970 # 5e48 <malloc+0x1a0>
    2602:	faf43823          	sd	a5,-80(s0)
    2606:	fa043c23          	sd	zero,-72(s0)
      exec("echo", args);
    260a:	fa840593          	addi	a1,s0,-88
    260e:	00003517          	auipc	a0,0x3
    2612:	7ca50513          	addi	a0,a0,1994 # 5dd8 <malloc+0x130>
    2616:	190030ef          	jal	57a6 <exec>
      exit(0);
    261a:	4501                	li	a0,0
    261c:	152030ef          	jal	576e <exit>

0000000000002620 <fourteen>:
{
    2620:	1101                	addi	sp,sp,-32
    2622:	ec06                	sd	ra,24(sp)
    2624:	e822                	sd	s0,16(sp)
    2626:	e426                	sd	s1,8(sp)
    2628:	1000                	addi	s0,sp,32
    262a:	84aa                	mv	s1,a0
  if (mkdir("12345678901234") != 0) {
    262c:	00004517          	auipc	a0,0x4
    2630:	7dc50513          	addi	a0,a0,2012 # 6e08 <malloc+0x1160>
    2634:	1a2030ef          	jal	57d6 <mkdir>
    2638:	e555                	bnez	a0,26e4 <fourteen+0xc4>
  if (mkdir("12345678901234/123456789012345") != 0) {
    263a:	00004517          	auipc	a0,0x4
    263e:	62650513          	addi	a0,a0,1574 # 6c60 <malloc+0xfb8>
    2642:	194030ef          	jal	57d6 <mkdir>
    2646:	e94d                	bnez	a0,26f8 <fourteen+0xd8>
  fd = open("123456789012345/123456789012345/123456789012345", O_CREATE);
    2648:	20000593          	li	a1,512
    264c:	00004517          	auipc	a0,0x4
    2650:	66c50513          	addi	a0,a0,1644 # 6cb8 <malloc+0x1010>
    2654:	15a030ef          	jal	57ae <open>
  if (fd < 0) {
    2658:	0a054a63          	bltz	a0,270c <fourteen+0xec>
  close(fd);
    265c:	13a030ef          	jal	5796 <close>
  fd = open("12345678901234/12345678901234/12345678901234", 0);
    2660:	4581                	li	a1,0
    2662:	00004517          	auipc	a0,0x4
    2666:	6ce50513          	addi	a0,a0,1742 # 6d30 <malloc+0x1088>
    266a:	144030ef          	jal	57ae <open>
  if (fd < 0) {
    266e:	0a054963          	bltz	a0,2720 <fourteen+0x100>
  close(fd);
    2672:	124030ef          	jal	5796 <close>
  if (mkdir("12345678901234/12345678901234") == 0) {
    2676:	00004517          	auipc	a0,0x4
    267a:	72a50513          	addi	a0,a0,1834 # 6da0 <malloc+0x10f8>
    267e:	158030ef          	jal	57d6 <mkdir>
    2682:	c94d                	beqz	a0,2734 <fourteen+0x114>
  if (mkdir("123456789012345/12345678901234") == 0) {
    2684:	00004517          	auipc	a0,0x4
    2688:	77450513          	addi	a0,a0,1908 # 6df8 <malloc+0x1150>
    268c:	14a030ef          	jal	57d6 <mkdir>
    2690:	cd45                	beqz	a0,2748 <fourteen+0x128>
  unlink("123456789012345/12345678901234");
    2692:	00004517          	auipc	a0,0x4
    2696:	76650513          	addi	a0,a0,1894 # 6df8 <malloc+0x1150>
    269a:	124030ef          	jal	57be <unlink>
  unlink("12345678901234/12345678901234");
    269e:	00004517          	auipc	a0,0x4
    26a2:	70250513          	addi	a0,a0,1794 # 6da0 <malloc+0x10f8>
    26a6:	118030ef          	jal	57be <unlink>
  unlink("12345678901234/12345678901234/12345678901234");
    26aa:	00004517          	auipc	a0,0x4
    26ae:	68650513          	addi	a0,a0,1670 # 6d30 <malloc+0x1088>
    26b2:	10c030ef          	jal	57be <unlink>
  unlink("123456789012345/123456789012345/123456789012345");
    26b6:	00004517          	auipc	a0,0x4
    26ba:	60250513          	addi	a0,a0,1538 # 6cb8 <malloc+0x1010>
    26be:	100030ef          	jal	57be <unlink>
  unlink("12345678901234/123456789012345");
    26c2:	00004517          	auipc	a0,0x4
    26c6:	59e50513          	addi	a0,a0,1438 # 6c60 <malloc+0xfb8>
    26ca:	0f4030ef          	jal	57be <unlink>
  unlink("12345678901234");
    26ce:	00004517          	auipc	a0,0x4
    26d2:	73a50513          	addi	a0,a0,1850 # 6e08 <malloc+0x1160>
    26d6:	0e8030ef          	jal	57be <unlink>
}
    26da:	60e2                	ld	ra,24(sp)
    26dc:	6442                	ld	s0,16(sp)
    26de:	64a2                	ld	s1,8(sp)
    26e0:	6105                	addi	sp,sp,32
    26e2:	8082                	ret
    printf("%s: mkdir 12345678901234 failed\n", s);
    26e4:	85a6                	mv	a1,s1
    26e6:	00004517          	auipc	a0,0x4
    26ea:	55250513          	addi	a0,a0,1362 # 6c38 <malloc+0xf90>
    26ee:	4fe030ef          	jal	5bec <printf>
    exit(1);
    26f2:	4505                	li	a0,1
    26f4:	07a030ef          	jal	576e <exit>
    printf("%s: mkdir 12345678901234/123456789012345 failed\n", s);
    26f8:	85a6                	mv	a1,s1
    26fa:	00004517          	auipc	a0,0x4
    26fe:	58650513          	addi	a0,a0,1414 # 6c80 <malloc+0xfd8>
    2702:	4ea030ef          	jal	5bec <printf>
    exit(1);
    2706:	4505                	li	a0,1
    2708:	066030ef          	jal	576e <exit>
    printf(
    270c:	85a6                	mv	a1,s1
    270e:	00004517          	auipc	a0,0x4
    2712:	5da50513          	addi	a0,a0,1498 # 6ce8 <malloc+0x1040>
    2716:	4d6030ef          	jal	5bec <printf>
    exit(1);
    271a:	4505                	li	a0,1
    271c:	052030ef          	jal	576e <exit>
    printf("%s: open 12345678901234/12345678901234/12345678901234 failed\n", s);
    2720:	85a6                	mv	a1,s1
    2722:	00004517          	auipc	a0,0x4
    2726:	63e50513          	addi	a0,a0,1598 # 6d60 <malloc+0x10b8>
    272a:	4c2030ef          	jal	5bec <printf>
    exit(1);
    272e:	4505                	li	a0,1
    2730:	03e030ef          	jal	576e <exit>
    printf("%s: mkdir 12345678901234/12345678901234 succeeded!\n", s);
    2734:	85a6                	mv	a1,s1
    2736:	00004517          	auipc	a0,0x4
    273a:	68a50513          	addi	a0,a0,1674 # 6dc0 <malloc+0x1118>
    273e:	4ae030ef          	jal	5bec <printf>
    exit(1);
    2742:	4505                	li	a0,1
    2744:	02a030ef          	jal	576e <exit>
    printf("%s: mkdir 12345678901234/123456789012345 succeeded!\n", s);
    2748:	85a6                	mv	a1,s1
    274a:	00004517          	auipc	a0,0x4
    274e:	6ce50513          	addi	a0,a0,1742 # 6e18 <malloc+0x1170>
    2752:	49a030ef          	jal	5bec <printf>
    exit(1);
    2756:	4505                	li	a0,1
    2758:	016030ef          	jal	576e <exit>

000000000000275c <diskfull>:
{
    275c:	b6010113          	addi	sp,sp,-1184
    2760:	48113c23          	sd	ra,1176(sp)
    2764:	48813823          	sd	s0,1168(sp)
    2768:	48913423          	sd	s1,1160(sp)
    276c:	49213023          	sd	s2,1152(sp)
    2770:	47313c23          	sd	s3,1144(sp)
    2774:	47413823          	sd	s4,1136(sp)
    2778:	47513423          	sd	s5,1128(sp)
    277c:	47613023          	sd	s6,1120(sp)
    2780:	45713c23          	sd	s7,1112(sp)
    2784:	45813823          	sd	s8,1104(sp)
    2788:	45913423          	sd	s9,1096(sp)
    278c:	45a13023          	sd	s10,1088(sp)
    2790:	43b13c23          	sd	s11,1080(sp)
    2794:	4a010413          	addi	s0,sp,1184
    2798:	b6a43423          	sd	a0,-1176(s0)
  unlink("diskfulldir");
    279c:	00004517          	auipc	a0,0x4
    27a0:	6b450513          	addi	a0,a0,1716 # 6e50 <malloc+0x11a8>
    27a4:	01a030ef          	jal	57be <unlink>
    27a8:	03000a93          	li	s5,48
    name[0] = 'b';
    27ac:	06200d13          	li	s10,98
    name[1] = 'i';
    27b0:	06900c93          	li	s9,105
    name[2] = 'g';
    27b4:	06700c13          	li	s8,103
    unlink(name);
    27b8:	b7040b13          	addi	s6,s0,-1168
    int fd = open(name, O_CREATE | O_RDWR | O_TRUNC);
    27bc:	60200b93          	li	s7,1538
    if (fd < 0) {
    27c0:	10c00d93          	li	s11,268
      if (write(fd, buf, BSIZE) != BSIZE) {
    27c4:	b9040a13          	addi	s4,s0,-1136
    27c8:	aa8d                	j	293a <diskfull+0x1de>
      printf("%s: could not create file %s\n", s, name);
    27ca:	b7040613          	addi	a2,s0,-1168
    27ce:	b6843583          	ld	a1,-1176(s0)
    27d2:	00004517          	auipc	a0,0x4
    27d6:	68e50513          	addi	a0,a0,1678 # 6e60 <malloc+0x11b8>
    27da:	412030ef          	jal	5bec <printf>
      break;
    27de:	a039                	j	27ec <diskfull+0x90>
        close(fd);
    27e0:	854e                	mv	a0,s3
    27e2:	7b5020ef          	jal	5796 <close>
    close(fd);
    27e6:	854e                	mv	a0,s3
    27e8:	7af020ef          	jal	5796 <close>
  for (int i = 0; i < nzz; i++) {
    27ec:	4481                	li	s1,0
    name[0] = 'z';
    27ee:	07a00993          	li	s3,122
    unlink(name);
    27f2:	b9040913          	addi	s2,s0,-1136
    int fd = open(name, O_CREATE | O_RDWR | O_TRUNC);
    27f6:	60200a13          	li	s4,1538
  for (int i = 0; i < nzz; i++) {
    27fa:	08000a93          	li	s5,128
    name[0] = 'z';
    27fe:	b9340823          	sb	s3,-1136(s0)
    name[1] = 'z';
    2802:	b93408a3          	sb	s3,-1135(s0)
    name[2] = '0' + (i / 32);
    2806:	41f4d71b          	sraiw	a4,s1,0x1f
    280a:	01b7571b          	srliw	a4,a4,0x1b
    280e:	009707bb          	addw	a5,a4,s1
    2812:	4057d69b          	sraiw	a3,a5,0x5
    2816:	0306869b          	addiw	a3,a3,48
    281a:	b8d40923          	sb	a3,-1134(s0)
    name[3] = '0' + (i % 32);
    281e:	8bfd                	andi	a5,a5,31
    2820:	9f99                	subw	a5,a5,a4
    2822:	0307879b          	addiw	a5,a5,48
    2826:	b8f409a3          	sb	a5,-1133(s0)
    name[4] = '\0';
    282a:	b8040a23          	sb	zero,-1132(s0)
    unlink(name);
    282e:	854a                	mv	a0,s2
    2830:	78f020ef          	jal	57be <unlink>
    int fd = open(name, O_CREATE | O_RDWR | O_TRUNC);
    2834:	85d2                	mv	a1,s4
    2836:	854a                	mv	a0,s2
    2838:	777020ef          	jal	57ae <open>
    if (fd < 0)
    283c:	00054763          	bltz	a0,284a <diskfull+0xee>
    close(fd);
    2840:	757020ef          	jal	5796 <close>
  for (int i = 0; i < nzz; i++) {
    2844:	2485                	addiw	s1,s1,1
    2846:	fb549ce3          	bne	s1,s5,27fe <diskfull+0xa2>
  if (mkdir("diskfulldir") == 0)
    284a:	00004517          	auipc	a0,0x4
    284e:	60650513          	addi	a0,a0,1542 # 6e50 <malloc+0x11a8>
    2852:	785020ef          	jal	57d6 <mkdir>
    2856:	12050363          	beqz	a0,297c <diskfull+0x220>
  unlink("diskfulldir");
    285a:	00004517          	auipc	a0,0x4
    285e:	5f650513          	addi	a0,a0,1526 # 6e50 <malloc+0x11a8>
    2862:	75d020ef          	jal	57be <unlink>
  for (int i = 0; i < nzz; i++) {
    2866:	4481                	li	s1,0
    name[0] = 'z';
    2868:	07a00913          	li	s2,122
    unlink(name);
    286c:	b9040a13          	addi	s4,s0,-1136
  for (int i = 0; i < nzz; i++) {
    2870:	08000993          	li	s3,128
    name[0] = 'z';
    2874:	b9240823          	sb	s2,-1136(s0)
    name[1] = 'z';
    2878:	b92408a3          	sb	s2,-1135(s0)
    name[2] = '0' + (i / 32);
    287c:	41f4d71b          	sraiw	a4,s1,0x1f
    2880:	01b7571b          	srliw	a4,a4,0x1b
    2884:	009707bb          	addw	a5,a4,s1
    2888:	4057d69b          	sraiw	a3,a5,0x5
    288c:	0306869b          	addiw	a3,a3,48
    2890:	b8d40923          	sb	a3,-1134(s0)
    name[3] = '0' + (i % 32);
    2894:	8bfd                	andi	a5,a5,31
    2896:	9f99                	subw	a5,a5,a4
    2898:	0307879b          	addiw	a5,a5,48
    289c:	b8f409a3          	sb	a5,-1133(s0)
    name[4] = '\0';
    28a0:	b8040a23          	sb	zero,-1132(s0)
    unlink(name);
    28a4:	8552                	mv	a0,s4
    28a6:	719020ef          	jal	57be <unlink>
  for (int i = 0; i < nzz; i++) {
    28aa:	2485                	addiw	s1,s1,1
    28ac:	fd3494e3          	bne	s1,s3,2874 <diskfull+0x118>
    28b0:	03000493          	li	s1,48
    name[0] = 'b';
    28b4:	06200b13          	li	s6,98
    name[1] = 'i';
    28b8:	06900a93          	li	s5,105
    name[2] = 'g';
    28bc:	06700a13          	li	s4,103
    unlink(name);
    28c0:	b9040993          	addi	s3,s0,-1136
  for (int i = 0; '0' + i < 0177; i++) {
    28c4:	07f00913          	li	s2,127
    name[0] = 'b';
    28c8:	b9640823          	sb	s6,-1136(s0)
    name[1] = 'i';
    28cc:	b95408a3          	sb	s5,-1135(s0)
    name[2] = 'g';
    28d0:	b9440923          	sb	s4,-1134(s0)
    name[3] = '0' + i;
    28d4:	b89409a3          	sb	s1,-1133(s0)
    name[4] = '\0';
    28d8:	b8040a23          	sb	zero,-1132(s0)
    unlink(name);
    28dc:	854e                	mv	a0,s3
    28de:	6e1020ef          	jal	57be <unlink>
  for (int i = 0; '0' + i < 0177; i++) {
    28e2:	2485                	addiw	s1,s1,1
    28e4:	0ff4f493          	zext.b	s1,s1
    28e8:	ff2490e3          	bne	s1,s2,28c8 <diskfull+0x16c>
}
    28ec:	49813083          	ld	ra,1176(sp)
    28f0:	49013403          	ld	s0,1168(sp)
    28f4:	48813483          	ld	s1,1160(sp)
    28f8:	48013903          	ld	s2,1152(sp)
    28fc:	47813983          	ld	s3,1144(sp)
    2900:	47013a03          	ld	s4,1136(sp)
    2904:	46813a83          	ld	s5,1128(sp)
    2908:	46013b03          	ld	s6,1120(sp)
    290c:	45813b83          	ld	s7,1112(sp)
    2910:	45013c03          	ld	s8,1104(sp)
    2914:	44813c83          	ld	s9,1096(sp)
    2918:	44013d03          	ld	s10,1088(sp)
    291c:	43813d83          	ld	s11,1080(sp)
    2920:	4a010113          	addi	sp,sp,1184
    2924:	8082                	ret
    close(fd);
    2926:	854e                	mv	a0,s3
    2928:	66f020ef          	jal	5796 <close>
  for (fi = 0; done == 0 && '0' + fi < 0177; fi++) {
    292c:	2a85                	addiw	s5,s5,1 # 3001 <subdir+0x47b>
    292e:	0ffafa93          	zext.b	s5,s5
    2932:	07f00793          	li	a5,127
    2936:	eafa8be3          	beq	s5,a5,27ec <diskfull+0x90>
    name[0] = 'b';
    293a:	b7a40823          	sb	s10,-1168(s0)
    name[1] = 'i';
    293e:	b79408a3          	sb	s9,-1167(s0)
    name[2] = 'g';
    2942:	b7840923          	sb	s8,-1166(s0)
    name[3] = '0' + fi;
    2946:	b75409a3          	sb	s5,-1165(s0)
    name[4] = '\0';
    294a:	b6040a23          	sb	zero,-1164(s0)
    unlink(name);
    294e:	855a                	mv	a0,s6
    2950:	66f020ef          	jal	57be <unlink>
    int fd = open(name, O_CREATE | O_RDWR | O_TRUNC);
    2954:	85de                	mv	a1,s7
    2956:	855a                	mv	a0,s6
    2958:	657020ef          	jal	57ae <open>
    295c:	89aa                	mv	s3,a0
    if (fd < 0) {
    295e:	e60546e3          	bltz	a0,27ca <diskfull+0x6e>
    2962:	84ee                	mv	s1,s11
      if (write(fd, buf, BSIZE) != BSIZE) {
    2964:	40000913          	li	s2,1024
    2968:	864a                	mv	a2,s2
    296a:	85d2                	mv	a1,s4
    296c:	854e                	mv	a0,s3
    296e:	621020ef          	jal	578e <write>
    2972:	e72517e3          	bne	a0,s2,27e0 <diskfull+0x84>
    for (int i = 0; i < MAXFILE; i++) {
    2976:	34fd                	addiw	s1,s1,-1
    2978:	f8e5                	bnez	s1,2968 <diskfull+0x20c>
    297a:	b775                	j	2926 <diskfull+0x1ca>
    printf("%s: mkdir(diskfulldir) unexpectedly succeeded!\n", s);
    297c:	b6843583          	ld	a1,-1176(s0)
    2980:	00004517          	auipc	a0,0x4
    2984:	50050513          	addi	a0,a0,1280 # 6e80 <malloc+0x11d8>
    2988:	264030ef          	jal	5bec <printf>
    298c:	b5f9                	j	285a <diskfull+0xfe>

000000000000298e <iputtest>:
{
    298e:	1101                	addi	sp,sp,-32
    2990:	ec06                	sd	ra,24(sp)
    2992:	e822                	sd	s0,16(sp)
    2994:	e426                	sd	s1,8(sp)
    2996:	1000                	addi	s0,sp,32
    2998:	84aa                	mv	s1,a0
  if (mkdir("iputdir") < 0) {
    299a:	00004517          	auipc	a0,0x4
    299e:	51650513          	addi	a0,a0,1302 # 6eb0 <malloc+0x1208>
    29a2:	635020ef          	jal	57d6 <mkdir>
    29a6:	02054f63          	bltz	a0,29e4 <iputtest+0x56>
  if (chdir("iputdir") < 0) {
    29aa:	00004517          	auipc	a0,0x4
    29ae:	50650513          	addi	a0,a0,1286 # 6eb0 <malloc+0x1208>
    29b2:	62d020ef          	jal	57de <chdir>
    29b6:	04054163          	bltz	a0,29f8 <iputtest+0x6a>
  if (unlink("../iputdir") < 0) {
    29ba:	00004517          	auipc	a0,0x4
    29be:	53650513          	addi	a0,a0,1334 # 6ef0 <malloc+0x1248>
    29c2:	5fd020ef          	jal	57be <unlink>
    29c6:	04054363          	bltz	a0,2a0c <iputtest+0x7e>
  if (chdir("/") < 0) {
    29ca:	00004517          	auipc	a0,0x4
    29ce:	55650513          	addi	a0,a0,1366 # 6f20 <malloc+0x1278>
    29d2:	60d020ef          	jal	57de <chdir>
    29d6:	04054563          	bltz	a0,2a20 <iputtest+0x92>
}
    29da:	60e2                	ld	ra,24(sp)
    29dc:	6442                	ld	s0,16(sp)
    29de:	64a2                	ld	s1,8(sp)
    29e0:	6105                	addi	sp,sp,32
    29e2:	8082                	ret
    printf("%s: mkdir failed\n", s);
    29e4:	85a6                	mv	a1,s1
    29e6:	00004517          	auipc	a0,0x4
    29ea:	4d250513          	addi	a0,a0,1234 # 6eb8 <malloc+0x1210>
    29ee:	1fe030ef          	jal	5bec <printf>
    exit(1);
    29f2:	4505                	li	a0,1
    29f4:	57b020ef          	jal	576e <exit>
    printf("%s: chdir iputdir failed\n", s);
    29f8:	85a6                	mv	a1,s1
    29fa:	00004517          	auipc	a0,0x4
    29fe:	4d650513          	addi	a0,a0,1238 # 6ed0 <malloc+0x1228>
    2a02:	1ea030ef          	jal	5bec <printf>
    exit(1);
    2a06:	4505                	li	a0,1
    2a08:	567020ef          	jal	576e <exit>
    printf("%s: unlink ../iputdir failed\n", s);
    2a0c:	85a6                	mv	a1,s1
    2a0e:	00004517          	auipc	a0,0x4
    2a12:	4f250513          	addi	a0,a0,1266 # 6f00 <malloc+0x1258>
    2a16:	1d6030ef          	jal	5bec <printf>
    exit(1);
    2a1a:	4505                	li	a0,1
    2a1c:	553020ef          	jal	576e <exit>
    printf("%s: chdir / failed\n", s);
    2a20:	85a6                	mv	a1,s1
    2a22:	00004517          	auipc	a0,0x4
    2a26:	50650513          	addi	a0,a0,1286 # 6f28 <malloc+0x1280>
    2a2a:	1c2030ef          	jal	5bec <printf>
    exit(1);
    2a2e:	4505                	li	a0,1
    2a30:	53f020ef          	jal	576e <exit>

0000000000002a34 <exitiputtest>:
{
    2a34:	7179                	addi	sp,sp,-48
    2a36:	f406                	sd	ra,40(sp)
    2a38:	f022                	sd	s0,32(sp)
    2a3a:	ec26                	sd	s1,24(sp)
    2a3c:	1800                	addi	s0,sp,48
    2a3e:	84aa                	mv	s1,a0
  pid = fork();
    2a40:	527020ef          	jal	5766 <fork>
  if (pid < 0) {
    2a44:	02054e63          	bltz	a0,2a80 <exitiputtest+0x4c>
  if (pid == 0) {
    2a48:	e541                	bnez	a0,2ad0 <exitiputtest+0x9c>
    if (mkdir("iputdir") < 0) {
    2a4a:	00004517          	auipc	a0,0x4
    2a4e:	46650513          	addi	a0,a0,1126 # 6eb0 <malloc+0x1208>
    2a52:	585020ef          	jal	57d6 <mkdir>
    2a56:	02054f63          	bltz	a0,2a94 <exitiputtest+0x60>
    if (chdir("iputdir") < 0) {
    2a5a:	00004517          	auipc	a0,0x4
    2a5e:	45650513          	addi	a0,a0,1110 # 6eb0 <malloc+0x1208>
    2a62:	57d020ef          	jal	57de <chdir>
    2a66:	04054163          	bltz	a0,2aa8 <exitiputtest+0x74>
    if (unlink("../iputdir") < 0) {
    2a6a:	00004517          	auipc	a0,0x4
    2a6e:	48650513          	addi	a0,a0,1158 # 6ef0 <malloc+0x1248>
    2a72:	54d020ef          	jal	57be <unlink>
    2a76:	04054363          	bltz	a0,2abc <exitiputtest+0x88>
    exit(0);
    2a7a:	4501                	li	a0,0
    2a7c:	4f3020ef          	jal	576e <exit>
    printf("%s: fork failed\n", s);
    2a80:	85a6                	mv	a1,s1
    2a82:	00004517          	auipc	a0,0x4
    2a86:	be650513          	addi	a0,a0,-1050 # 6668 <malloc+0x9c0>
    2a8a:	162030ef          	jal	5bec <printf>
    exit(1);
    2a8e:	4505                	li	a0,1
    2a90:	4df020ef          	jal	576e <exit>
      printf("%s: mkdir failed\n", s);
    2a94:	85a6                	mv	a1,s1
    2a96:	00004517          	auipc	a0,0x4
    2a9a:	42250513          	addi	a0,a0,1058 # 6eb8 <malloc+0x1210>
    2a9e:	14e030ef          	jal	5bec <printf>
      exit(1);
    2aa2:	4505                	li	a0,1
    2aa4:	4cb020ef          	jal	576e <exit>
      printf("%s: child chdir failed\n", s);
    2aa8:	85a6                	mv	a1,s1
    2aaa:	00004517          	auipc	a0,0x4
    2aae:	49650513          	addi	a0,a0,1174 # 6f40 <malloc+0x1298>
    2ab2:	13a030ef          	jal	5bec <printf>
      exit(1);
    2ab6:	4505                	li	a0,1
    2ab8:	4b7020ef          	jal	576e <exit>
      printf("%s: unlink ../iputdir failed\n", s);
    2abc:	85a6                	mv	a1,s1
    2abe:	00004517          	auipc	a0,0x4
    2ac2:	44250513          	addi	a0,a0,1090 # 6f00 <malloc+0x1258>
    2ac6:	126030ef          	jal	5bec <printf>
      exit(1);
    2aca:	4505                	li	a0,1
    2acc:	4a3020ef          	jal	576e <exit>
  wait(&xstatus);
    2ad0:	fdc40513          	addi	a0,s0,-36
    2ad4:	4a3020ef          	jal	5776 <wait>
  exit(xstatus);
    2ad8:	fdc42503          	lw	a0,-36(s0)
    2adc:	493020ef          	jal	576e <exit>

0000000000002ae0 <dirtest>:
{
    2ae0:	1101                	addi	sp,sp,-32
    2ae2:	ec06                	sd	ra,24(sp)
    2ae4:	e822                	sd	s0,16(sp)
    2ae6:	e426                	sd	s1,8(sp)
    2ae8:	1000                	addi	s0,sp,32
    2aea:	84aa                	mv	s1,a0
  if (mkdir("dir0") < 0) {
    2aec:	00004517          	auipc	a0,0x4
    2af0:	46c50513          	addi	a0,a0,1132 # 6f58 <malloc+0x12b0>
    2af4:	4e3020ef          	jal	57d6 <mkdir>
    2af8:	02054f63          	bltz	a0,2b36 <dirtest+0x56>
  if (chdir("dir0") < 0) {
    2afc:	00004517          	auipc	a0,0x4
    2b00:	45c50513          	addi	a0,a0,1116 # 6f58 <malloc+0x12b0>
    2b04:	4db020ef          	jal	57de <chdir>
    2b08:	04054163          	bltz	a0,2b4a <dirtest+0x6a>
  if (chdir("..") < 0) {
    2b0c:	00004517          	auipc	a0,0x4
    2b10:	46c50513          	addi	a0,a0,1132 # 6f78 <malloc+0x12d0>
    2b14:	4cb020ef          	jal	57de <chdir>
    2b18:	04054363          	bltz	a0,2b5e <dirtest+0x7e>
  if (unlink("dir0") < 0) {
    2b1c:	00004517          	auipc	a0,0x4
    2b20:	43c50513          	addi	a0,a0,1084 # 6f58 <malloc+0x12b0>
    2b24:	49b020ef          	jal	57be <unlink>
    2b28:	04054563          	bltz	a0,2b72 <dirtest+0x92>
}
    2b2c:	60e2                	ld	ra,24(sp)
    2b2e:	6442                	ld	s0,16(sp)
    2b30:	64a2                	ld	s1,8(sp)
    2b32:	6105                	addi	sp,sp,32
    2b34:	8082                	ret
    printf("%s: mkdir failed\n", s);
    2b36:	85a6                	mv	a1,s1
    2b38:	00004517          	auipc	a0,0x4
    2b3c:	38050513          	addi	a0,a0,896 # 6eb8 <malloc+0x1210>
    2b40:	0ac030ef          	jal	5bec <printf>
    exit(1);
    2b44:	4505                	li	a0,1
    2b46:	429020ef          	jal	576e <exit>
    printf("%s: chdir dir0 failed\n", s);
    2b4a:	85a6                	mv	a1,s1
    2b4c:	00004517          	auipc	a0,0x4
    2b50:	41450513          	addi	a0,a0,1044 # 6f60 <malloc+0x12b8>
    2b54:	098030ef          	jal	5bec <printf>
    exit(1);
    2b58:	4505                	li	a0,1
    2b5a:	415020ef          	jal	576e <exit>
    printf("%s: chdir .. failed\n", s);
    2b5e:	85a6                	mv	a1,s1
    2b60:	00004517          	auipc	a0,0x4
    2b64:	42050513          	addi	a0,a0,1056 # 6f80 <malloc+0x12d8>
    2b68:	084030ef          	jal	5bec <printf>
    exit(1);
    2b6c:	4505                	li	a0,1
    2b6e:	401020ef          	jal	576e <exit>
    printf("%s: unlink dir0 failed\n", s);
    2b72:	85a6                	mv	a1,s1
    2b74:	00004517          	auipc	a0,0x4
    2b78:	42450513          	addi	a0,a0,1060 # 6f98 <malloc+0x12f0>
    2b7c:	070030ef          	jal	5bec <printf>
    exit(1);
    2b80:	4505                	li	a0,1
    2b82:	3ed020ef          	jal	576e <exit>

0000000000002b86 <subdir>:
{
    2b86:	1101                	addi	sp,sp,-32
    2b88:	ec06                	sd	ra,24(sp)
    2b8a:	e822                	sd	s0,16(sp)
    2b8c:	e426                	sd	s1,8(sp)
    2b8e:	e04a                	sd	s2,0(sp)
    2b90:	1000                	addi	s0,sp,32
    2b92:	892a                	mv	s2,a0
  unlink("ff");
    2b94:	00004517          	auipc	a0,0x4
    2b98:	54c50513          	addi	a0,a0,1356 # 70e0 <malloc+0x1438>
    2b9c:	423020ef          	jal	57be <unlink>
  if (mkdir("dd") != 0) {
    2ba0:	00004517          	auipc	a0,0x4
    2ba4:	41050513          	addi	a0,a0,1040 # 6fb0 <malloc+0x1308>
    2ba8:	42f020ef          	jal	57d6 <mkdir>
    2bac:	2e051263          	bnez	a0,2e90 <subdir+0x30a>
  fd = open("dd/ff", O_CREATE | O_RDWR);
    2bb0:	20200593          	li	a1,514
    2bb4:	00004517          	auipc	a0,0x4
    2bb8:	41c50513          	addi	a0,a0,1052 # 6fd0 <malloc+0x1328>
    2bbc:	3f3020ef          	jal	57ae <open>
    2bc0:	84aa                	mv	s1,a0
  if (fd < 0) {
    2bc2:	2e054163          	bltz	a0,2ea4 <subdir+0x31e>
  write(fd, "ff", 2);
    2bc6:	4609                	li	a2,2
    2bc8:	00004597          	auipc	a1,0x4
    2bcc:	51858593          	addi	a1,a1,1304 # 70e0 <malloc+0x1438>
    2bd0:	3bf020ef          	jal	578e <write>
  close(fd);
    2bd4:	8526                	mv	a0,s1
    2bd6:	3c1020ef          	jal	5796 <close>
  if (unlink("dd") >= 0) {
    2bda:	00004517          	auipc	a0,0x4
    2bde:	3d650513          	addi	a0,a0,982 # 6fb0 <malloc+0x1308>
    2be2:	3dd020ef          	jal	57be <unlink>
    2be6:	2c055963          	bgez	a0,2eb8 <subdir+0x332>
  if (mkdir("/dd/dd") != 0) {
    2bea:	00004517          	auipc	a0,0x4
    2bee:	43e50513          	addi	a0,a0,1086 # 7028 <malloc+0x1380>
    2bf2:	3e5020ef          	jal	57d6 <mkdir>
    2bf6:	2c051b63          	bnez	a0,2ecc <subdir+0x346>
  fd = open("dd/dd/ff", O_CREATE | O_RDWR);
    2bfa:	20200593          	li	a1,514
    2bfe:	00004517          	auipc	a0,0x4
    2c02:	45250513          	addi	a0,a0,1106 # 7050 <malloc+0x13a8>
    2c06:	3a9020ef          	jal	57ae <open>
    2c0a:	84aa                	mv	s1,a0
  if (fd < 0) {
    2c0c:	2c054a63          	bltz	a0,2ee0 <subdir+0x35a>
  write(fd, "FF", 2);
    2c10:	4609                	li	a2,2
    2c12:	00004597          	auipc	a1,0x4
    2c16:	46e58593          	addi	a1,a1,1134 # 7080 <malloc+0x13d8>
    2c1a:	375020ef          	jal	578e <write>
  close(fd);
    2c1e:	8526                	mv	a0,s1
    2c20:	377020ef          	jal	5796 <close>
  fd = open("dd/dd/../ff", 0);
    2c24:	4581                	li	a1,0
    2c26:	00004517          	auipc	a0,0x4
    2c2a:	46250513          	addi	a0,a0,1122 # 7088 <malloc+0x13e0>
    2c2e:	381020ef          	jal	57ae <open>
    2c32:	84aa                	mv	s1,a0
  if (fd < 0) {
    2c34:	2c054063          	bltz	a0,2ef4 <subdir+0x36e>
  cc = read(fd, buf, sizeof(buf));
    2c38:	660d                	lui	a2,0x3
    2c3a:	0000a597          	auipc	a1,0xa
    2c3e:	0be58593          	addi	a1,a1,190 # ccf8 <buf>
    2c42:	345020ef          	jal	5786 <read>
  if (cc != 2 || buf[0] != 'f') {
    2c46:	4789                	li	a5,2
    2c48:	2cf51063          	bne	a0,a5,2f08 <subdir+0x382>
    2c4c:	0000a717          	auipc	a4,0xa
    2c50:	0ac74703          	lbu	a4,172(a4) # ccf8 <buf>
    2c54:	06600793          	li	a5,102
    2c58:	2af71863          	bne	a4,a5,2f08 <subdir+0x382>
  close(fd);
    2c5c:	8526                	mv	a0,s1
    2c5e:	339020ef          	jal	5796 <close>
  if (link("dd/dd/ff", "dd/dd/ffff") != 0) {
    2c62:	00004597          	auipc	a1,0x4
    2c66:	47658593          	addi	a1,a1,1142 # 70d8 <malloc+0x1430>
    2c6a:	00004517          	auipc	a0,0x4
    2c6e:	3e650513          	addi	a0,a0,998 # 7050 <malloc+0x13a8>
    2c72:	35d020ef          	jal	57ce <link>
    2c76:	2a051363          	bnez	a0,2f1c <subdir+0x396>
  if (unlink("dd/dd/ff") != 0) {
    2c7a:	00004517          	auipc	a0,0x4
    2c7e:	3d650513          	addi	a0,a0,982 # 7050 <malloc+0x13a8>
    2c82:	33d020ef          	jal	57be <unlink>
    2c86:	2a051563          	bnez	a0,2f30 <subdir+0x3aa>
  if (open("dd/dd/ff", O_RDONLY) >= 0) {
    2c8a:	4581                	li	a1,0
    2c8c:	00004517          	auipc	a0,0x4
    2c90:	3c450513          	addi	a0,a0,964 # 7050 <malloc+0x13a8>
    2c94:	31b020ef          	jal	57ae <open>
    2c98:	2a055663          	bgez	a0,2f44 <subdir+0x3be>
  if (chdir("dd") != 0) {
    2c9c:	00004517          	auipc	a0,0x4
    2ca0:	31450513          	addi	a0,a0,788 # 6fb0 <malloc+0x1308>
    2ca4:	33b020ef          	jal	57de <chdir>
    2ca8:	2a051863          	bnez	a0,2f58 <subdir+0x3d2>
  if (chdir("dd/../../dd") != 0) {
    2cac:	00004517          	auipc	a0,0x4
    2cb0:	4c450513          	addi	a0,a0,1220 # 7170 <malloc+0x14c8>
    2cb4:	32b020ef          	jal	57de <chdir>
    2cb8:	2a051a63          	bnez	a0,2f6c <subdir+0x3e6>
  if (chdir("dd/../../../dd") != 0) {
    2cbc:	00004517          	auipc	a0,0x4
    2cc0:	4e450513          	addi	a0,a0,1252 # 71a0 <malloc+0x14f8>
    2cc4:	31b020ef          	jal	57de <chdir>
    2cc8:	2a051c63          	bnez	a0,2f80 <subdir+0x3fa>
  if (chdir("./..") != 0) {
    2ccc:	00004517          	auipc	a0,0x4
    2cd0:	50c50513          	addi	a0,a0,1292 # 71d8 <malloc+0x1530>
    2cd4:	30b020ef          	jal	57de <chdir>
    2cd8:	2a051e63          	bnez	a0,2f94 <subdir+0x40e>
  fd = open("dd/dd/ffff", 0);
    2cdc:	4581                	li	a1,0
    2cde:	00004517          	auipc	a0,0x4
    2ce2:	3fa50513          	addi	a0,a0,1018 # 70d8 <malloc+0x1430>
    2ce6:	2c9020ef          	jal	57ae <open>
    2cea:	84aa                	mv	s1,a0
  if (fd < 0) {
    2cec:	2a054e63          	bltz	a0,2fa8 <subdir+0x422>
  if (read(fd, buf, sizeof(buf)) != 2) {
    2cf0:	660d                	lui	a2,0x3
    2cf2:	0000a597          	auipc	a1,0xa
    2cf6:	00658593          	addi	a1,a1,6 # ccf8 <buf>
    2cfa:	28d020ef          	jal	5786 <read>
    2cfe:	4789                	li	a5,2
    2d00:	2af51e63          	bne	a0,a5,2fbc <subdir+0x436>
  close(fd);
    2d04:	8526                	mv	a0,s1
    2d06:	291020ef          	jal	5796 <close>
  if (open("dd/dd/ff", O_RDONLY) >= 0) {
    2d0a:	4581                	li	a1,0
    2d0c:	00004517          	auipc	a0,0x4
    2d10:	34450513          	addi	a0,a0,836 # 7050 <malloc+0x13a8>
    2d14:	29b020ef          	jal	57ae <open>
    2d18:	2a055c63          	bgez	a0,2fd0 <subdir+0x44a>
  if (open("dd/ff/ff", O_CREATE | O_RDWR) >= 0) {
    2d1c:	20200593          	li	a1,514
    2d20:	00004517          	auipc	a0,0x4
    2d24:	54850513          	addi	a0,a0,1352 # 7268 <malloc+0x15c0>
    2d28:	287020ef          	jal	57ae <open>
    2d2c:	2a055c63          	bgez	a0,2fe4 <subdir+0x45e>
  if (open("dd/xx/ff", O_CREATE | O_RDWR) >= 0) {
    2d30:	20200593          	li	a1,514
    2d34:	00004517          	auipc	a0,0x4
    2d38:	56450513          	addi	a0,a0,1380 # 7298 <malloc+0x15f0>
    2d3c:	273020ef          	jal	57ae <open>
    2d40:	2a055c63          	bgez	a0,2ff8 <subdir+0x472>
  if (open("dd", O_CREATE) >= 0) {
    2d44:	20000593          	li	a1,512
    2d48:	00004517          	auipc	a0,0x4
    2d4c:	26850513          	addi	a0,a0,616 # 6fb0 <malloc+0x1308>
    2d50:	25f020ef          	jal	57ae <open>
    2d54:	2a055c63          	bgez	a0,300c <subdir+0x486>
  if (open("dd", O_RDWR) >= 0) {
    2d58:	4589                	li	a1,2
    2d5a:	00004517          	auipc	a0,0x4
    2d5e:	25650513          	addi	a0,a0,598 # 6fb0 <malloc+0x1308>
    2d62:	24d020ef          	jal	57ae <open>
    2d66:	2a055d63          	bgez	a0,3020 <subdir+0x49a>
  if (open("dd", O_WRONLY) >= 0) {
    2d6a:	4585                	li	a1,1
    2d6c:	00004517          	auipc	a0,0x4
    2d70:	24450513          	addi	a0,a0,580 # 6fb0 <malloc+0x1308>
    2d74:	23b020ef          	jal	57ae <open>
    2d78:	2a055e63          	bgez	a0,3034 <subdir+0x4ae>
  if (link("dd/ff/ff", "dd/dd/xx") == 0) {
    2d7c:	00004597          	auipc	a1,0x4
    2d80:	5ac58593          	addi	a1,a1,1452 # 7328 <malloc+0x1680>
    2d84:	00004517          	auipc	a0,0x4
    2d88:	4e450513          	addi	a0,a0,1252 # 7268 <malloc+0x15c0>
    2d8c:	243020ef          	jal	57ce <link>
    2d90:	2a050c63          	beqz	a0,3048 <subdir+0x4c2>
  if (link("dd/xx/ff", "dd/dd/xx") == 0) {
    2d94:	00004597          	auipc	a1,0x4
    2d98:	59458593          	addi	a1,a1,1428 # 7328 <malloc+0x1680>
    2d9c:	00004517          	auipc	a0,0x4
    2da0:	4fc50513          	addi	a0,a0,1276 # 7298 <malloc+0x15f0>
    2da4:	22b020ef          	jal	57ce <link>
    2da8:	2a050a63          	beqz	a0,305c <subdir+0x4d6>
  if (link("dd/ff", "dd/dd/ffff") == 0) {
    2dac:	00004597          	auipc	a1,0x4
    2db0:	32c58593          	addi	a1,a1,812 # 70d8 <malloc+0x1430>
    2db4:	00004517          	auipc	a0,0x4
    2db8:	21c50513          	addi	a0,a0,540 # 6fd0 <malloc+0x1328>
    2dbc:	213020ef          	jal	57ce <link>
    2dc0:	2a050863          	beqz	a0,3070 <subdir+0x4ea>
  if (mkdir("dd/ff/ff") == 0) {
    2dc4:	00004517          	auipc	a0,0x4
    2dc8:	4a450513          	addi	a0,a0,1188 # 7268 <malloc+0x15c0>
    2dcc:	20b020ef          	jal	57d6 <mkdir>
    2dd0:	2a050a63          	beqz	a0,3084 <subdir+0x4fe>
  if (mkdir("dd/xx/ff") == 0) {
    2dd4:	00004517          	auipc	a0,0x4
    2dd8:	4c450513          	addi	a0,a0,1220 # 7298 <malloc+0x15f0>
    2ddc:	1fb020ef          	jal	57d6 <mkdir>
    2de0:	2a050c63          	beqz	a0,3098 <subdir+0x512>
  if (mkdir("dd/dd/ffff") == 0) {
    2de4:	00004517          	auipc	a0,0x4
    2de8:	2f450513          	addi	a0,a0,756 # 70d8 <malloc+0x1430>
    2dec:	1eb020ef          	jal	57d6 <mkdir>
    2df0:	2a050e63          	beqz	a0,30ac <subdir+0x526>
  if (unlink("dd/xx/ff") == 0) {
    2df4:	00004517          	auipc	a0,0x4
    2df8:	4a450513          	addi	a0,a0,1188 # 7298 <malloc+0x15f0>
    2dfc:	1c3020ef          	jal	57be <unlink>
    2e00:	2c050063          	beqz	a0,30c0 <subdir+0x53a>
  if (unlink("dd/ff/ff") == 0) {
    2e04:	00004517          	auipc	a0,0x4
    2e08:	46450513          	addi	a0,a0,1124 # 7268 <malloc+0x15c0>
    2e0c:	1b3020ef          	jal	57be <unlink>
    2e10:	2c050263          	beqz	a0,30d4 <subdir+0x54e>
  if (chdir("dd/ff") == 0) {
    2e14:	00004517          	auipc	a0,0x4
    2e18:	1bc50513          	addi	a0,a0,444 # 6fd0 <malloc+0x1328>
    2e1c:	1c3020ef          	jal	57de <chdir>
    2e20:	2c050463          	beqz	a0,30e8 <subdir+0x562>
  if (chdir("dd/xx") == 0) {
    2e24:	00004517          	auipc	a0,0x4
    2e28:	65450513          	addi	a0,a0,1620 # 7478 <malloc+0x17d0>
    2e2c:	1b3020ef          	jal	57de <chdir>
    2e30:	2c050663          	beqz	a0,30fc <subdir+0x576>
  if (unlink("dd/dd/ffff") != 0) {
    2e34:	00004517          	auipc	a0,0x4
    2e38:	2a450513          	addi	a0,a0,676 # 70d8 <malloc+0x1430>
    2e3c:	183020ef          	jal	57be <unlink>
    2e40:	2c051863          	bnez	a0,3110 <subdir+0x58a>
  if (unlink("dd/ff") != 0) {
    2e44:	00004517          	auipc	a0,0x4
    2e48:	18c50513          	addi	a0,a0,396 # 6fd0 <malloc+0x1328>
    2e4c:	173020ef          	jal	57be <unlink>
    2e50:	2c051a63          	bnez	a0,3124 <subdir+0x59e>
  if (unlink("dd") == 0) {
    2e54:	00004517          	auipc	a0,0x4
    2e58:	15c50513          	addi	a0,a0,348 # 6fb0 <malloc+0x1308>
    2e5c:	163020ef          	jal	57be <unlink>
    2e60:	2c050c63          	beqz	a0,3138 <subdir+0x5b2>
  if (unlink("dd/dd") < 0) {
    2e64:	00004517          	auipc	a0,0x4
    2e68:	68450513          	addi	a0,a0,1668 # 74e8 <malloc+0x1840>
    2e6c:	153020ef          	jal	57be <unlink>
    2e70:	2c054e63          	bltz	a0,314c <subdir+0x5c6>
  if (unlink("dd") < 0) {
    2e74:	00004517          	auipc	a0,0x4
    2e78:	13c50513          	addi	a0,a0,316 # 6fb0 <malloc+0x1308>
    2e7c:	143020ef          	jal	57be <unlink>
    2e80:	2e054063          	bltz	a0,3160 <subdir+0x5da>
}
    2e84:	60e2                	ld	ra,24(sp)
    2e86:	6442                	ld	s0,16(sp)
    2e88:	64a2                	ld	s1,8(sp)
    2e8a:	6902                	ld	s2,0(sp)
    2e8c:	6105                	addi	sp,sp,32
    2e8e:	8082                	ret
    printf("%s: mkdir dd failed\n", s);
    2e90:	85ca                	mv	a1,s2
    2e92:	00004517          	auipc	a0,0x4
    2e96:	12650513          	addi	a0,a0,294 # 6fb8 <malloc+0x1310>
    2e9a:	553020ef          	jal	5bec <printf>
    exit(1);
    2e9e:	4505                	li	a0,1
    2ea0:	0cf020ef          	jal	576e <exit>
    printf("%s: create dd/ff failed\n", s);
    2ea4:	85ca                	mv	a1,s2
    2ea6:	00004517          	auipc	a0,0x4
    2eaa:	13250513          	addi	a0,a0,306 # 6fd8 <malloc+0x1330>
    2eae:	53f020ef          	jal	5bec <printf>
    exit(1);
    2eb2:	4505                	li	a0,1
    2eb4:	0bb020ef          	jal	576e <exit>
    printf("%s: unlink dd (non-empty dir) succeeded!\n", s);
    2eb8:	85ca                	mv	a1,s2
    2eba:	00004517          	auipc	a0,0x4
    2ebe:	13e50513          	addi	a0,a0,318 # 6ff8 <malloc+0x1350>
    2ec2:	52b020ef          	jal	5bec <printf>
    exit(1);
    2ec6:	4505                	li	a0,1
    2ec8:	0a7020ef          	jal	576e <exit>
    printf("%s: subdir mkdir dd/dd failed\n", s);
    2ecc:	85ca                	mv	a1,s2
    2ece:	00004517          	auipc	a0,0x4
    2ed2:	16250513          	addi	a0,a0,354 # 7030 <malloc+0x1388>
    2ed6:	517020ef          	jal	5bec <printf>
    exit(1);
    2eda:	4505                	li	a0,1
    2edc:	093020ef          	jal	576e <exit>
    printf("%s: create dd/dd/ff failed\n", s);
    2ee0:	85ca                	mv	a1,s2
    2ee2:	00004517          	auipc	a0,0x4
    2ee6:	17e50513          	addi	a0,a0,382 # 7060 <malloc+0x13b8>
    2eea:	503020ef          	jal	5bec <printf>
    exit(1);
    2eee:	4505                	li	a0,1
    2ef0:	07f020ef          	jal	576e <exit>
    printf("%s: open dd/dd/../ff failed\n", s);
    2ef4:	85ca                	mv	a1,s2
    2ef6:	00004517          	auipc	a0,0x4
    2efa:	1a250513          	addi	a0,a0,418 # 7098 <malloc+0x13f0>
    2efe:	4ef020ef          	jal	5bec <printf>
    exit(1);
    2f02:	4505                	li	a0,1
    2f04:	06b020ef          	jal	576e <exit>
    printf("%s: dd/dd/../ff wrong content\n", s);
    2f08:	85ca                	mv	a1,s2
    2f0a:	00004517          	auipc	a0,0x4
    2f0e:	1ae50513          	addi	a0,a0,430 # 70b8 <malloc+0x1410>
    2f12:	4db020ef          	jal	5bec <printf>
    exit(1);
    2f16:	4505                	li	a0,1
    2f18:	057020ef          	jal	576e <exit>
    printf("%s: link dd/dd/ff dd/dd/ffff failed\n", s);
    2f1c:	85ca                	mv	a1,s2
    2f1e:	00004517          	auipc	a0,0x4
    2f22:	1ca50513          	addi	a0,a0,458 # 70e8 <malloc+0x1440>
    2f26:	4c7020ef          	jal	5bec <printf>
    exit(1);
    2f2a:	4505                	li	a0,1
    2f2c:	043020ef          	jal	576e <exit>
    printf("%s: unlink dd/dd/ff failed\n", s);
    2f30:	85ca                	mv	a1,s2
    2f32:	00004517          	auipc	a0,0x4
    2f36:	1de50513          	addi	a0,a0,478 # 7110 <malloc+0x1468>
    2f3a:	4b3020ef          	jal	5bec <printf>
    exit(1);
    2f3e:	4505                	li	a0,1
    2f40:	02f020ef          	jal	576e <exit>
    printf("%s: open (unlinked) dd/dd/ff succeeded\n", s);
    2f44:	85ca                	mv	a1,s2
    2f46:	00004517          	auipc	a0,0x4
    2f4a:	1ea50513          	addi	a0,a0,490 # 7130 <malloc+0x1488>
    2f4e:	49f020ef          	jal	5bec <printf>
    exit(1);
    2f52:	4505                	li	a0,1
    2f54:	01b020ef          	jal	576e <exit>
    printf("%s: chdir dd failed\n", s);
    2f58:	85ca                	mv	a1,s2
    2f5a:	00004517          	auipc	a0,0x4
    2f5e:	1fe50513          	addi	a0,a0,510 # 7158 <malloc+0x14b0>
    2f62:	48b020ef          	jal	5bec <printf>
    exit(1);
    2f66:	4505                	li	a0,1
    2f68:	007020ef          	jal	576e <exit>
    printf("%s: chdir dd/../../dd failed\n", s);
    2f6c:	85ca                	mv	a1,s2
    2f6e:	00004517          	auipc	a0,0x4
    2f72:	21250513          	addi	a0,a0,530 # 7180 <malloc+0x14d8>
    2f76:	477020ef          	jal	5bec <printf>
    exit(1);
    2f7a:	4505                	li	a0,1
    2f7c:	7f2020ef          	jal	576e <exit>
    printf("%s: chdir dd/../../../dd failed\n", s);
    2f80:	85ca                	mv	a1,s2
    2f82:	00004517          	auipc	a0,0x4
    2f86:	22e50513          	addi	a0,a0,558 # 71b0 <malloc+0x1508>
    2f8a:	463020ef          	jal	5bec <printf>
    exit(1);
    2f8e:	4505                	li	a0,1
    2f90:	7de020ef          	jal	576e <exit>
    printf("%s: chdir ./.. failed\n", s);
    2f94:	85ca                	mv	a1,s2
    2f96:	00004517          	auipc	a0,0x4
    2f9a:	24a50513          	addi	a0,a0,586 # 71e0 <malloc+0x1538>
    2f9e:	44f020ef          	jal	5bec <printf>
    exit(1);
    2fa2:	4505                	li	a0,1
    2fa4:	7ca020ef          	jal	576e <exit>
    printf("%s: open dd/dd/ffff failed\n", s);
    2fa8:	85ca                	mv	a1,s2
    2faa:	00004517          	auipc	a0,0x4
    2fae:	24e50513          	addi	a0,a0,590 # 71f8 <malloc+0x1550>
    2fb2:	43b020ef          	jal	5bec <printf>
    exit(1);
    2fb6:	4505                	li	a0,1
    2fb8:	7b6020ef          	jal	576e <exit>
    printf("%s: read dd/dd/ffff wrong len\n", s);
    2fbc:	85ca                	mv	a1,s2
    2fbe:	00004517          	auipc	a0,0x4
    2fc2:	25a50513          	addi	a0,a0,602 # 7218 <malloc+0x1570>
    2fc6:	427020ef          	jal	5bec <printf>
    exit(1);
    2fca:	4505                	li	a0,1
    2fcc:	7a2020ef          	jal	576e <exit>
    printf("%s: open (unlinked) dd/dd/ff succeeded!\n", s);
    2fd0:	85ca                	mv	a1,s2
    2fd2:	00004517          	auipc	a0,0x4
    2fd6:	26650513          	addi	a0,a0,614 # 7238 <malloc+0x1590>
    2fda:	413020ef          	jal	5bec <printf>
    exit(1);
    2fde:	4505                	li	a0,1
    2fe0:	78e020ef          	jal	576e <exit>
    printf("%s: create dd/ff/ff succeeded!\n", s);
    2fe4:	85ca                	mv	a1,s2
    2fe6:	00004517          	auipc	a0,0x4
    2fea:	29250513          	addi	a0,a0,658 # 7278 <malloc+0x15d0>
    2fee:	3ff020ef          	jal	5bec <printf>
    exit(1);
    2ff2:	4505                	li	a0,1
    2ff4:	77a020ef          	jal	576e <exit>
    printf("%s: create dd/xx/ff succeeded!\n", s);
    2ff8:	85ca                	mv	a1,s2
    2ffa:	00004517          	auipc	a0,0x4
    2ffe:	2ae50513          	addi	a0,a0,686 # 72a8 <malloc+0x1600>
    3002:	3eb020ef          	jal	5bec <printf>
    exit(1);
    3006:	4505                	li	a0,1
    3008:	766020ef          	jal	576e <exit>
    printf("%s: create dd succeeded!\n", s);
    300c:	85ca                	mv	a1,s2
    300e:	00004517          	auipc	a0,0x4
    3012:	2ba50513          	addi	a0,a0,698 # 72c8 <malloc+0x1620>
    3016:	3d7020ef          	jal	5bec <printf>
    exit(1);
    301a:	4505                	li	a0,1
    301c:	752020ef          	jal	576e <exit>
    printf("%s: open dd rdwr succeeded!\n", s);
    3020:	85ca                	mv	a1,s2
    3022:	00004517          	auipc	a0,0x4
    3026:	2c650513          	addi	a0,a0,710 # 72e8 <malloc+0x1640>
    302a:	3c3020ef          	jal	5bec <printf>
    exit(1);
    302e:	4505                	li	a0,1
    3030:	73e020ef          	jal	576e <exit>
    printf("%s: open dd wronly succeeded!\n", s);
    3034:	85ca                	mv	a1,s2
    3036:	00004517          	auipc	a0,0x4
    303a:	2d250513          	addi	a0,a0,722 # 7308 <malloc+0x1660>
    303e:	3af020ef          	jal	5bec <printf>
    exit(1);
    3042:	4505                	li	a0,1
    3044:	72a020ef          	jal	576e <exit>
    printf("%s: link dd/ff/ff dd/dd/xx succeeded!\n", s);
    3048:	85ca                	mv	a1,s2
    304a:	00004517          	auipc	a0,0x4
    304e:	2ee50513          	addi	a0,a0,750 # 7338 <malloc+0x1690>
    3052:	39b020ef          	jal	5bec <printf>
    exit(1);
    3056:	4505                	li	a0,1
    3058:	716020ef          	jal	576e <exit>
    printf("%s: link dd/xx/ff dd/dd/xx succeeded!\n", s);
    305c:	85ca                	mv	a1,s2
    305e:	00004517          	auipc	a0,0x4
    3062:	30250513          	addi	a0,a0,770 # 7360 <malloc+0x16b8>
    3066:	387020ef          	jal	5bec <printf>
    exit(1);
    306a:	4505                	li	a0,1
    306c:	702020ef          	jal	576e <exit>
    printf("%s: link dd/ff dd/dd/ffff succeeded!\n", s);
    3070:	85ca                	mv	a1,s2
    3072:	00004517          	auipc	a0,0x4
    3076:	31650513          	addi	a0,a0,790 # 7388 <malloc+0x16e0>
    307a:	373020ef          	jal	5bec <printf>
    exit(1);
    307e:	4505                	li	a0,1
    3080:	6ee020ef          	jal	576e <exit>
    printf("%s: mkdir dd/ff/ff succeeded!\n", s);
    3084:	85ca                	mv	a1,s2
    3086:	00004517          	auipc	a0,0x4
    308a:	32a50513          	addi	a0,a0,810 # 73b0 <malloc+0x1708>
    308e:	35f020ef          	jal	5bec <printf>
    exit(1);
    3092:	4505                	li	a0,1
    3094:	6da020ef          	jal	576e <exit>
    printf("%s: mkdir dd/xx/ff succeeded!\n", s);
    3098:	85ca                	mv	a1,s2
    309a:	00004517          	auipc	a0,0x4
    309e:	33650513          	addi	a0,a0,822 # 73d0 <malloc+0x1728>
    30a2:	34b020ef          	jal	5bec <printf>
    exit(1);
    30a6:	4505                	li	a0,1
    30a8:	6c6020ef          	jal	576e <exit>
    printf("%s: mkdir dd/dd/ffff succeeded!\n", s);
    30ac:	85ca                	mv	a1,s2
    30ae:	00004517          	auipc	a0,0x4
    30b2:	34250513          	addi	a0,a0,834 # 73f0 <malloc+0x1748>
    30b6:	337020ef          	jal	5bec <printf>
    exit(1);
    30ba:	4505                	li	a0,1
    30bc:	6b2020ef          	jal	576e <exit>
    printf("%s: unlink dd/xx/ff succeeded!\n", s);
    30c0:	85ca                	mv	a1,s2
    30c2:	00004517          	auipc	a0,0x4
    30c6:	35650513          	addi	a0,a0,854 # 7418 <malloc+0x1770>
    30ca:	323020ef          	jal	5bec <printf>
    exit(1);
    30ce:	4505                	li	a0,1
    30d0:	69e020ef          	jal	576e <exit>
    printf("%s: unlink dd/ff/ff succeeded!\n", s);
    30d4:	85ca                	mv	a1,s2
    30d6:	00004517          	auipc	a0,0x4
    30da:	36250513          	addi	a0,a0,866 # 7438 <malloc+0x1790>
    30de:	30f020ef          	jal	5bec <printf>
    exit(1);
    30e2:	4505                	li	a0,1
    30e4:	68a020ef          	jal	576e <exit>
    printf("%s: chdir dd/ff succeeded!\n", s);
    30e8:	85ca                	mv	a1,s2
    30ea:	00004517          	auipc	a0,0x4
    30ee:	36e50513          	addi	a0,a0,878 # 7458 <malloc+0x17b0>
    30f2:	2fb020ef          	jal	5bec <printf>
    exit(1);
    30f6:	4505                	li	a0,1
    30f8:	676020ef          	jal	576e <exit>
    printf("%s: chdir dd/xx succeeded!\n", s);
    30fc:	85ca                	mv	a1,s2
    30fe:	00004517          	auipc	a0,0x4
    3102:	38250513          	addi	a0,a0,898 # 7480 <malloc+0x17d8>
    3106:	2e7020ef          	jal	5bec <printf>
    exit(1);
    310a:	4505                	li	a0,1
    310c:	662020ef          	jal	576e <exit>
    printf("%s: unlink dd/dd/ff failed\n", s);
    3110:	85ca                	mv	a1,s2
    3112:	00004517          	auipc	a0,0x4
    3116:	ffe50513          	addi	a0,a0,-2 # 7110 <malloc+0x1468>
    311a:	2d3020ef          	jal	5bec <printf>
    exit(1);
    311e:	4505                	li	a0,1
    3120:	64e020ef          	jal	576e <exit>
    printf("%s: unlink dd/ff failed\n", s);
    3124:	85ca                	mv	a1,s2
    3126:	00004517          	auipc	a0,0x4
    312a:	37a50513          	addi	a0,a0,890 # 74a0 <malloc+0x17f8>
    312e:	2bf020ef          	jal	5bec <printf>
    exit(1);
    3132:	4505                	li	a0,1
    3134:	63a020ef          	jal	576e <exit>
    printf("%s: unlink non-empty dd succeeded!\n", s);
    3138:	85ca                	mv	a1,s2
    313a:	00004517          	auipc	a0,0x4
    313e:	38650513          	addi	a0,a0,902 # 74c0 <malloc+0x1818>
    3142:	2ab020ef          	jal	5bec <printf>
    exit(1);
    3146:	4505                	li	a0,1
    3148:	626020ef          	jal	576e <exit>
    printf("%s: unlink dd/dd failed\n", s);
    314c:	85ca                	mv	a1,s2
    314e:	00004517          	auipc	a0,0x4
    3152:	3a250513          	addi	a0,a0,930 # 74f0 <malloc+0x1848>
    3156:	297020ef          	jal	5bec <printf>
    exit(1);
    315a:	4505                	li	a0,1
    315c:	612020ef          	jal	576e <exit>
    printf("%s: unlink dd failed\n", s);
    3160:	85ca                	mv	a1,s2
    3162:	00004517          	auipc	a0,0x4
    3166:	3ae50513          	addi	a0,a0,942 # 7510 <malloc+0x1868>
    316a:	283020ef          	jal	5bec <printf>
    exit(1);
    316e:	4505                	li	a0,1
    3170:	5fe020ef          	jal	576e <exit>

0000000000003174 <rmdot>:
{
    3174:	1101                	addi	sp,sp,-32
    3176:	ec06                	sd	ra,24(sp)
    3178:	e822                	sd	s0,16(sp)
    317a:	e426                	sd	s1,8(sp)
    317c:	1000                	addi	s0,sp,32
    317e:	84aa                	mv	s1,a0
  if (mkdir("dots") != 0) {
    3180:	00004517          	auipc	a0,0x4
    3184:	3a850513          	addi	a0,a0,936 # 7528 <malloc+0x1880>
    3188:	64e020ef          	jal	57d6 <mkdir>
    318c:	e53d                	bnez	a0,31fa <rmdot+0x86>
  if (chdir("dots") != 0) {
    318e:	00004517          	auipc	a0,0x4
    3192:	39a50513          	addi	a0,a0,922 # 7528 <malloc+0x1880>
    3196:	648020ef          	jal	57de <chdir>
    319a:	e935                	bnez	a0,320e <rmdot+0x9a>
  if (unlink(".") == 0) {
    319c:	00003517          	auipc	a0,0x3
    31a0:	32450513          	addi	a0,a0,804 # 64c0 <malloc+0x818>
    31a4:	61a020ef          	jal	57be <unlink>
    31a8:	cd2d                	beqz	a0,3222 <rmdot+0xae>
  if (unlink("..") == 0) {
    31aa:	00004517          	auipc	a0,0x4
    31ae:	dce50513          	addi	a0,a0,-562 # 6f78 <malloc+0x12d0>
    31b2:	60c020ef          	jal	57be <unlink>
    31b6:	c141                	beqz	a0,3236 <rmdot+0xc2>
  if (chdir("/") != 0) {
    31b8:	00004517          	auipc	a0,0x4
    31bc:	d6850513          	addi	a0,a0,-664 # 6f20 <malloc+0x1278>
    31c0:	61e020ef          	jal	57de <chdir>
    31c4:	e159                	bnez	a0,324a <rmdot+0xd6>
  if (unlink("dots/.") == 0) {
    31c6:	00004517          	auipc	a0,0x4
    31ca:	3ca50513          	addi	a0,a0,970 # 7590 <malloc+0x18e8>
    31ce:	5f0020ef          	jal	57be <unlink>
    31d2:	c551                	beqz	a0,325e <rmdot+0xea>
  if (unlink("dots/..") == 0) {
    31d4:	00004517          	auipc	a0,0x4
    31d8:	3e450513          	addi	a0,a0,996 # 75b8 <malloc+0x1910>
    31dc:	5e2020ef          	jal	57be <unlink>
    31e0:	c949                	beqz	a0,3272 <rmdot+0xfe>
  if (unlink("dots") != 0) {
    31e2:	00004517          	auipc	a0,0x4
    31e6:	34650513          	addi	a0,a0,838 # 7528 <malloc+0x1880>
    31ea:	5d4020ef          	jal	57be <unlink>
    31ee:	ed41                	bnez	a0,3286 <rmdot+0x112>
}
    31f0:	60e2                	ld	ra,24(sp)
    31f2:	6442                	ld	s0,16(sp)
    31f4:	64a2                	ld	s1,8(sp)
    31f6:	6105                	addi	sp,sp,32
    31f8:	8082                	ret
    printf("%s: mkdir dots failed\n", s);
    31fa:	85a6                	mv	a1,s1
    31fc:	00004517          	auipc	a0,0x4
    3200:	33450513          	addi	a0,a0,820 # 7530 <malloc+0x1888>
    3204:	1e9020ef          	jal	5bec <printf>
    exit(1);
    3208:	4505                	li	a0,1
    320a:	564020ef          	jal	576e <exit>
    printf("%s: chdir dots failed\n", s);
    320e:	85a6                	mv	a1,s1
    3210:	00004517          	auipc	a0,0x4
    3214:	33850513          	addi	a0,a0,824 # 7548 <malloc+0x18a0>
    3218:	1d5020ef          	jal	5bec <printf>
    exit(1);
    321c:	4505                	li	a0,1
    321e:	550020ef          	jal	576e <exit>
    printf("%s: rm . worked!\n", s);
    3222:	85a6                	mv	a1,s1
    3224:	00004517          	auipc	a0,0x4
    3228:	33c50513          	addi	a0,a0,828 # 7560 <malloc+0x18b8>
    322c:	1c1020ef          	jal	5bec <printf>
    exit(1);
    3230:	4505                	li	a0,1
    3232:	53c020ef          	jal	576e <exit>
    printf("%s: rm .. worked!\n", s);
    3236:	85a6                	mv	a1,s1
    3238:	00004517          	auipc	a0,0x4
    323c:	34050513          	addi	a0,a0,832 # 7578 <malloc+0x18d0>
    3240:	1ad020ef          	jal	5bec <printf>
    exit(1);
    3244:	4505                	li	a0,1
    3246:	528020ef          	jal	576e <exit>
    printf("%s: chdir / failed\n", s);
    324a:	85a6                	mv	a1,s1
    324c:	00004517          	auipc	a0,0x4
    3250:	cdc50513          	addi	a0,a0,-804 # 6f28 <malloc+0x1280>
    3254:	199020ef          	jal	5bec <printf>
    exit(1);
    3258:	4505                	li	a0,1
    325a:	514020ef          	jal	576e <exit>
    printf("%s: unlink dots/. worked!\n", s);
    325e:	85a6                	mv	a1,s1
    3260:	00004517          	auipc	a0,0x4
    3264:	33850513          	addi	a0,a0,824 # 7598 <malloc+0x18f0>
    3268:	185020ef          	jal	5bec <printf>
    exit(1);
    326c:	4505                	li	a0,1
    326e:	500020ef          	jal	576e <exit>
    printf("%s: unlink dots/.. worked!\n", s);
    3272:	85a6                	mv	a1,s1
    3274:	00004517          	auipc	a0,0x4
    3278:	34c50513          	addi	a0,a0,844 # 75c0 <malloc+0x1918>
    327c:	171020ef          	jal	5bec <printf>
    exit(1);
    3280:	4505                	li	a0,1
    3282:	4ec020ef          	jal	576e <exit>
    printf("%s: unlink dots failed!\n", s);
    3286:	85a6                	mv	a1,s1
    3288:	00004517          	auipc	a0,0x4
    328c:	35850513          	addi	a0,a0,856 # 75e0 <malloc+0x1938>
    3290:	15d020ef          	jal	5bec <printf>
    exit(1);
    3294:	4505                	li	a0,1
    3296:	4d8020ef          	jal	576e <exit>

000000000000329a <dirfile>:
{
    329a:	1101                	addi	sp,sp,-32
    329c:	ec06                	sd	ra,24(sp)
    329e:	e822                	sd	s0,16(sp)
    32a0:	e426                	sd	s1,8(sp)
    32a2:	e04a                	sd	s2,0(sp)
    32a4:	1000                	addi	s0,sp,32
    32a6:	892a                	mv	s2,a0
  fd = open("dirfile", O_CREATE);
    32a8:	20000593          	li	a1,512
    32ac:	00004517          	auipc	a0,0x4
    32b0:	35450513          	addi	a0,a0,852 # 7600 <malloc+0x1958>
    32b4:	4fa020ef          	jal	57ae <open>
  if (fd < 0) {
    32b8:	0c054563          	bltz	a0,3382 <dirfile+0xe8>
  close(fd);
    32bc:	4da020ef          	jal	5796 <close>
  if (chdir("dirfile") == 0) {
    32c0:	00004517          	auipc	a0,0x4
    32c4:	34050513          	addi	a0,a0,832 # 7600 <malloc+0x1958>
    32c8:	516020ef          	jal	57de <chdir>
    32cc:	c569                	beqz	a0,3396 <dirfile+0xfc>
  fd = open("dirfile/xx", 0);
    32ce:	4581                	li	a1,0
    32d0:	00004517          	auipc	a0,0x4
    32d4:	37850513          	addi	a0,a0,888 # 7648 <malloc+0x19a0>
    32d8:	4d6020ef          	jal	57ae <open>
  if (fd >= 0) {
    32dc:	0c055763          	bgez	a0,33aa <dirfile+0x110>
  fd = open("dirfile/xx", O_CREATE);
    32e0:	20000593          	li	a1,512
    32e4:	00004517          	auipc	a0,0x4
    32e8:	36450513          	addi	a0,a0,868 # 7648 <malloc+0x19a0>
    32ec:	4c2020ef          	jal	57ae <open>
  if (fd >= 0) {
    32f0:	0c055763          	bgez	a0,33be <dirfile+0x124>
  if (mkdir("dirfile/xx") == 0) {
    32f4:	00004517          	auipc	a0,0x4
    32f8:	35450513          	addi	a0,a0,852 # 7648 <malloc+0x19a0>
    32fc:	4da020ef          	jal	57d6 <mkdir>
    3300:	0c050963          	beqz	a0,33d2 <dirfile+0x138>
  if (unlink("dirfile/xx") == 0) {
    3304:	00004517          	auipc	a0,0x4
    3308:	34450513          	addi	a0,a0,836 # 7648 <malloc+0x19a0>
    330c:	4b2020ef          	jal	57be <unlink>
    3310:	0c050b63          	beqz	a0,33e6 <dirfile+0x14c>
  if (link("README", "dirfile/xx") == 0) {
    3314:	00004597          	auipc	a1,0x4
    3318:	33458593          	addi	a1,a1,820 # 7648 <malloc+0x19a0>
    331c:	00003517          	auipc	a0,0x3
    3320:	c9450513          	addi	a0,a0,-876 # 5fb0 <malloc+0x308>
    3324:	4aa020ef          	jal	57ce <link>
    3328:	0c050963          	beqz	a0,33fa <dirfile+0x160>
  if (unlink("dirfile") != 0) {
    332c:	00004517          	auipc	a0,0x4
    3330:	2d450513          	addi	a0,a0,724 # 7600 <malloc+0x1958>
    3334:	48a020ef          	jal	57be <unlink>
    3338:	0c051b63          	bnez	a0,340e <dirfile+0x174>
  fd = open(".", O_RDWR);
    333c:	4589                	li	a1,2
    333e:	00003517          	auipc	a0,0x3
    3342:	18250513          	addi	a0,a0,386 # 64c0 <malloc+0x818>
    3346:	468020ef          	jal	57ae <open>
  if (fd >= 0) {
    334a:	0c055c63          	bgez	a0,3422 <dirfile+0x188>
  fd = open(".", 0);
    334e:	4581                	li	a1,0
    3350:	00003517          	auipc	a0,0x3
    3354:	17050513          	addi	a0,a0,368 # 64c0 <malloc+0x818>
    3358:	456020ef          	jal	57ae <open>
    335c:	84aa                	mv	s1,a0
  if (write(fd, "x", 1) > 0) {
    335e:	4605                	li	a2,1
    3360:	00003597          	auipc	a1,0x3
    3364:	ae858593          	addi	a1,a1,-1304 # 5e48 <malloc+0x1a0>
    3368:	426020ef          	jal	578e <write>
    336c:	0ca04563          	bgtz	a0,3436 <dirfile+0x19c>
  close(fd);
    3370:	8526                	mv	a0,s1
    3372:	424020ef          	jal	5796 <close>
}
    3376:	60e2                	ld	ra,24(sp)
    3378:	6442                	ld	s0,16(sp)
    337a:	64a2                	ld	s1,8(sp)
    337c:	6902                	ld	s2,0(sp)
    337e:	6105                	addi	sp,sp,32
    3380:	8082                	ret
    printf("%s: create dirfile failed\n", s);
    3382:	85ca                	mv	a1,s2
    3384:	00004517          	auipc	a0,0x4
    3388:	28450513          	addi	a0,a0,644 # 7608 <malloc+0x1960>
    338c:	061020ef          	jal	5bec <printf>
    exit(1);
    3390:	4505                	li	a0,1
    3392:	3dc020ef          	jal	576e <exit>
    printf("%s: chdir dirfile succeeded!\n", s);
    3396:	85ca                	mv	a1,s2
    3398:	00004517          	auipc	a0,0x4
    339c:	29050513          	addi	a0,a0,656 # 7628 <malloc+0x1980>
    33a0:	04d020ef          	jal	5bec <printf>
    exit(1);
    33a4:	4505                	li	a0,1
    33a6:	3c8020ef          	jal	576e <exit>
    printf("%s: create dirfile/xx succeeded!\n", s);
    33aa:	85ca                	mv	a1,s2
    33ac:	00004517          	auipc	a0,0x4
    33b0:	2ac50513          	addi	a0,a0,684 # 7658 <malloc+0x19b0>
    33b4:	039020ef          	jal	5bec <printf>
    exit(1);
    33b8:	4505                	li	a0,1
    33ba:	3b4020ef          	jal	576e <exit>
    printf("%s: create dirfile/xx succeeded!\n", s);
    33be:	85ca                	mv	a1,s2
    33c0:	00004517          	auipc	a0,0x4
    33c4:	29850513          	addi	a0,a0,664 # 7658 <malloc+0x19b0>
    33c8:	025020ef          	jal	5bec <printf>
    exit(1);
    33cc:	4505                	li	a0,1
    33ce:	3a0020ef          	jal	576e <exit>
    printf("%s: mkdir dirfile/xx succeeded!\n", s);
    33d2:	85ca                	mv	a1,s2
    33d4:	00004517          	auipc	a0,0x4
    33d8:	2ac50513          	addi	a0,a0,684 # 7680 <malloc+0x19d8>
    33dc:	011020ef          	jal	5bec <printf>
    exit(1);
    33e0:	4505                	li	a0,1
    33e2:	38c020ef          	jal	576e <exit>
    printf("%s: unlink dirfile/xx succeeded!\n", s);
    33e6:	85ca                	mv	a1,s2
    33e8:	00004517          	auipc	a0,0x4
    33ec:	2c050513          	addi	a0,a0,704 # 76a8 <malloc+0x1a00>
    33f0:	7fc020ef          	jal	5bec <printf>
    exit(1);
    33f4:	4505                	li	a0,1
    33f6:	378020ef          	jal	576e <exit>
    printf("%s: link to dirfile/xx succeeded!\n", s);
    33fa:	85ca                	mv	a1,s2
    33fc:	00004517          	auipc	a0,0x4
    3400:	2d450513          	addi	a0,a0,724 # 76d0 <malloc+0x1a28>
    3404:	7e8020ef          	jal	5bec <printf>
    exit(1);
    3408:	4505                	li	a0,1
    340a:	364020ef          	jal	576e <exit>
    printf("%s: unlink dirfile failed!\n", s);
    340e:	85ca                	mv	a1,s2
    3410:	00004517          	auipc	a0,0x4
    3414:	2e850513          	addi	a0,a0,744 # 76f8 <malloc+0x1a50>
    3418:	7d4020ef          	jal	5bec <printf>
    exit(1);
    341c:	4505                	li	a0,1
    341e:	350020ef          	jal	576e <exit>
    printf("%s: open . for writing succeeded!\n", s);
    3422:	85ca                	mv	a1,s2
    3424:	00004517          	auipc	a0,0x4
    3428:	2f450513          	addi	a0,a0,756 # 7718 <malloc+0x1a70>
    342c:	7c0020ef          	jal	5bec <printf>
    exit(1);
    3430:	4505                	li	a0,1
    3432:	33c020ef          	jal	576e <exit>
    printf("%s: write . succeeded!\n", s);
    3436:	85ca                	mv	a1,s2
    3438:	00004517          	auipc	a0,0x4
    343c:	30850513          	addi	a0,a0,776 # 7740 <malloc+0x1a98>
    3440:	7ac020ef          	jal	5bec <printf>
    exit(1);
    3444:	4505                	li	a0,1
    3446:	328020ef          	jal	576e <exit>

000000000000344a <iref>:
{
    344a:	715d                	addi	sp,sp,-80
    344c:	e486                	sd	ra,72(sp)
    344e:	e0a2                	sd	s0,64(sp)
    3450:	fc26                	sd	s1,56(sp)
    3452:	f84a                	sd	s2,48(sp)
    3454:	f44e                	sd	s3,40(sp)
    3456:	f052                	sd	s4,32(sp)
    3458:	ec56                	sd	s5,24(sp)
    345a:	e85a                	sd	s6,16(sp)
    345c:	e45e                	sd	s7,8(sp)
    345e:	0880                	addi	s0,sp,80
    3460:	8baa                	mv	s7,a0
    3462:	03300913          	li	s2,51
    if (mkdir("irefd") != 0) {
    3466:	00004a97          	auipc	s5,0x4
    346a:	2f2a8a93          	addi	s5,s5,754 # 7758 <malloc+0x1ab0>
    mkdir("");
    346e:	00004497          	auipc	s1,0x4
    3472:	df248493          	addi	s1,s1,-526 # 7260 <malloc+0x15b8>
    link("README", "");
    3476:	00003b17          	auipc	s6,0x3
    347a:	b3ab0b13          	addi	s6,s6,-1222 # 5fb0 <malloc+0x308>
    fd = open("", O_CREATE);
    347e:	20000a13          	li	s4,512
    fd = open("xx", O_CREATE);
    3482:	00004997          	auipc	s3,0x4
    3486:	1ce98993          	addi	s3,s3,462 # 7650 <malloc+0x19a8>
    348a:	a835                	j	34c6 <iref+0x7c>
      printf("%s: mkdir irefd failed\n", s);
    348c:	85de                	mv	a1,s7
    348e:	00004517          	auipc	a0,0x4
    3492:	2d250513          	addi	a0,a0,722 # 7760 <malloc+0x1ab8>
    3496:	756020ef          	jal	5bec <printf>
      exit(1);
    349a:	4505                	li	a0,1
    349c:	2d2020ef          	jal	576e <exit>
      printf("%s: chdir irefd failed\n", s);
    34a0:	85de                	mv	a1,s7
    34a2:	00004517          	auipc	a0,0x4
    34a6:	2d650513          	addi	a0,a0,726 # 7778 <malloc+0x1ad0>
    34aa:	742020ef          	jal	5bec <printf>
      exit(1);
    34ae:	4505                	li	a0,1
    34b0:	2be020ef          	jal	576e <exit>
      close(fd);
    34b4:	2e2020ef          	jal	5796 <close>
    34b8:	a825                	j	34f0 <iref+0xa6>
    unlink("xx");
    34ba:	854e                	mv	a0,s3
    34bc:	302020ef          	jal	57be <unlink>
  for (i = 0; i < NINODE + 1; i++) {
    34c0:	397d                	addiw	s2,s2,-1
    34c2:	04090063          	beqz	s2,3502 <iref+0xb8>
    if (mkdir("irefd") != 0) {
    34c6:	8556                	mv	a0,s5
    34c8:	30e020ef          	jal	57d6 <mkdir>
    34cc:	f161                	bnez	a0,348c <iref+0x42>
    if (chdir("irefd") != 0) {
    34ce:	8556                	mv	a0,s5
    34d0:	30e020ef          	jal	57de <chdir>
    34d4:	f571                	bnez	a0,34a0 <iref+0x56>
    mkdir("");
    34d6:	8526                	mv	a0,s1
    34d8:	2fe020ef          	jal	57d6 <mkdir>
    link("README", "");
    34dc:	85a6                	mv	a1,s1
    34de:	855a                	mv	a0,s6
    34e0:	2ee020ef          	jal	57ce <link>
    fd = open("", O_CREATE);
    34e4:	85d2                	mv	a1,s4
    34e6:	8526                	mv	a0,s1
    34e8:	2c6020ef          	jal	57ae <open>
    if (fd >= 0)
    34ec:	fc0554e3          	bgez	a0,34b4 <iref+0x6a>
    fd = open("xx", O_CREATE);
    34f0:	85d2                	mv	a1,s4
    34f2:	854e                	mv	a0,s3
    34f4:	2ba020ef          	jal	57ae <open>
    if (fd >= 0)
    34f8:	fc0541e3          	bltz	a0,34ba <iref+0x70>
      close(fd);
    34fc:	29a020ef          	jal	5796 <close>
    3500:	bf6d                	j	34ba <iref+0x70>
  for (i = 0; i < NINODE + 1; i++) {
    3502:	03300493          	li	s1,51
    chdir("..");
    3506:	00004997          	auipc	s3,0x4
    350a:	a7298993          	addi	s3,s3,-1422 # 6f78 <malloc+0x12d0>
    unlink("irefd");
    350e:	00004917          	auipc	s2,0x4
    3512:	24a90913          	addi	s2,s2,586 # 7758 <malloc+0x1ab0>
    chdir("..");
    3516:	854e                	mv	a0,s3
    3518:	2c6020ef          	jal	57de <chdir>
    unlink("irefd");
    351c:	854a                	mv	a0,s2
    351e:	2a0020ef          	jal	57be <unlink>
  for (i = 0; i < NINODE + 1; i++) {
    3522:	34fd                	addiw	s1,s1,-1
    3524:	f8ed                	bnez	s1,3516 <iref+0xcc>
  chdir("/");
    3526:	00004517          	auipc	a0,0x4
    352a:	9fa50513          	addi	a0,a0,-1542 # 6f20 <malloc+0x1278>
    352e:	2b0020ef          	jal	57de <chdir>
}
    3532:	60a6                	ld	ra,72(sp)
    3534:	6406                	ld	s0,64(sp)
    3536:	74e2                	ld	s1,56(sp)
    3538:	7942                	ld	s2,48(sp)
    353a:	79a2                	ld	s3,40(sp)
    353c:	7a02                	ld	s4,32(sp)
    353e:	6ae2                	ld	s5,24(sp)
    3540:	6b42                	ld	s6,16(sp)
    3542:	6ba2                	ld	s7,8(sp)
    3544:	6161                	addi	sp,sp,80
    3546:	8082                	ret

0000000000003548 <unlinkcwd>:
{
    3548:	1101                	addi	sp,sp,-32
    354a:	ec06                	sd	ra,24(sp)
    354c:	e822                	sd	s0,16(sp)
    354e:	e426                	sd	s1,8(sp)
    3550:	1000                	addi	s0,sp,32
    3552:	84aa                	mv	s1,a0
  if (mkdir("/a") < 0) {
    3554:	00004517          	auipc	a0,0x4
    3558:	23c50513          	addi	a0,a0,572 # 7790 <malloc+0x1ae8>
    355c:	27a020ef          	jal	57d6 <mkdir>
    3560:	06054a63          	bltz	a0,35d4 <unlinkcwd+0x8c>
  if (mkdir("/a/b") < 0) {
    3564:	00004517          	auipc	a0,0x4
    3568:	24c50513          	addi	a0,a0,588 # 77b0 <malloc+0x1b08>
    356c:	26a020ef          	jal	57d6 <mkdir>
    3570:	06054c63          	bltz	a0,35e8 <unlinkcwd+0xa0>
  if (chdir("/a/b") < 0) {
    3574:	00004517          	auipc	a0,0x4
    3578:	23c50513          	addi	a0,a0,572 # 77b0 <malloc+0x1b08>
    357c:	262020ef          	jal	57de <chdir>
    3580:	06054e63          	bltz	a0,35fc <unlinkcwd+0xb4>
  if (unlink("/a/b") < 0) {
    3584:	00004517          	auipc	a0,0x4
    3588:	22c50513          	addi	a0,a0,556 # 77b0 <malloc+0x1b08>
    358c:	232020ef          	jal	57be <unlink>
    3590:	08054063          	bltz	a0,3610 <unlinkcwd+0xc8>
  if (unlink("/a") < 0) {
    3594:	00004517          	auipc	a0,0x4
    3598:	1fc50513          	addi	a0,a0,508 # 7790 <malloc+0x1ae8>
    359c:	222020ef          	jal	57be <unlink>
    35a0:	08054263          	bltz	a0,3624 <unlinkcwd+0xdc>
  if (open("../", O_RDONLY) > 0) {
    35a4:	4581                	li	a1,0
    35a6:	00004517          	auipc	a0,0x4
    35aa:	27250513          	addi	a0,a0,626 # 7818 <malloc+0x1b70>
    35ae:	200020ef          	jal	57ae <open>
    35b2:	08a04363          	bgtz	a0,3638 <unlinkcwd+0xf0>
  if (open("../c", O_CREATE) > 0) {
    35b6:	20000593          	li	a1,512
    35ba:	00004517          	auipc	a0,0x4
    35be:	28e50513          	addi	a0,a0,654 # 7848 <malloc+0x1ba0>
    35c2:	1ec020ef          	jal	57ae <open>
    35c6:	08a04163          	bgtz	a0,3648 <unlinkcwd+0x100>
}
    35ca:	60e2                	ld	ra,24(sp)
    35cc:	6442                	ld	s0,16(sp)
    35ce:	64a2                	ld	s1,8(sp)
    35d0:	6105                	addi	sp,sp,32
    35d2:	8082                	ret
    printf("%s: mkdir /a failed\n", s);
    35d4:	85a6                	mv	a1,s1
    35d6:	00004517          	auipc	a0,0x4
    35da:	1c250513          	addi	a0,a0,450 # 7798 <malloc+0x1af0>
    35de:	60e020ef          	jal	5bec <printf>
    exit(1);
    35e2:	4505                	li	a0,1
    35e4:	18a020ef          	jal	576e <exit>
    printf("%s: mkdir /a/b failed\n", s);
    35e8:	85a6                	mv	a1,s1
    35ea:	00004517          	auipc	a0,0x4
    35ee:	1ce50513          	addi	a0,a0,462 # 77b8 <malloc+0x1b10>
    35f2:	5fa020ef          	jal	5bec <printf>
    exit(1);
    35f6:	4505                	li	a0,1
    35f8:	176020ef          	jal	576e <exit>
    printf("%s: chdir failed\n", s);
    35fc:	85a6                	mv	a1,s1
    35fe:	00004517          	auipc	a0,0x4
    3602:	1d250513          	addi	a0,a0,466 # 77d0 <malloc+0x1b28>
    3606:	5e6020ef          	jal	5bec <printf>
    exit(1);
    360a:	4505                	li	a0,1
    360c:	162020ef          	jal	576e <exit>
    printf("%s: unlink /a/b failed\n", s);
    3610:	85a6                	mv	a1,s1
    3612:	00004517          	auipc	a0,0x4
    3616:	1d650513          	addi	a0,a0,470 # 77e8 <malloc+0x1b40>
    361a:	5d2020ef          	jal	5bec <printf>
    exit(1);
    361e:	4505                	li	a0,1
    3620:	14e020ef          	jal	576e <exit>
    printf("%s: unlink /a failed\n", s);
    3624:	85a6                	mv	a1,s1
    3626:	00004517          	auipc	a0,0x4
    362a:	1da50513          	addi	a0,a0,474 # 7800 <malloc+0x1b58>
    362e:	5be020ef          	jal	5bec <printf>
    exit(1);
    3632:	4505                	li	a0,1
    3634:	13a020ef          	jal	576e <exit>
    printf("%s: open ../ non-existing directory\n", s);
    3638:	85a6                	mv	a1,s1
    363a:	00004517          	auipc	a0,0x4
    363e:	1e650513          	addi	a0,a0,486 # 7820 <malloc+0x1b78>
    3642:	5aa020ef          	jal	5bec <printf>
    3646:	bf85                	j	35b6 <unlinkcwd+0x6e>
    printf("%s: create ../c non-existing file\n", s);
    3648:	85a6                	mv	a1,s1
    364a:	00004517          	auipc	a0,0x4
    364e:	20650513          	addi	a0,a0,518 # 7850 <malloc+0x1ba8>
    3652:	59a020ef          	jal	5bec <printf>
}
    3656:	bf95                	j	35ca <unlinkcwd+0x82>

0000000000003658 <openiputtest>:
{
    3658:	7179                	addi	sp,sp,-48
    365a:	f406                	sd	ra,40(sp)
    365c:	f022                	sd	s0,32(sp)
    365e:	ec26                	sd	s1,24(sp)
    3660:	1800                	addi	s0,sp,48
    3662:	84aa                	mv	s1,a0
  if (mkdir("oidir") < 0) {
    3664:	00004517          	auipc	a0,0x4
    3668:	21450513          	addi	a0,a0,532 # 7878 <malloc+0x1bd0>
    366c:	16a020ef          	jal	57d6 <mkdir>
    3670:	02054a63          	bltz	a0,36a4 <openiputtest+0x4c>
  pid = fork();
    3674:	0f2020ef          	jal	5766 <fork>
  if (pid < 0) {
    3678:	04054063          	bltz	a0,36b8 <openiputtest+0x60>
  if (pid == 0) {
    367c:	e939                	bnez	a0,36d2 <openiputtest+0x7a>
    int fd = open("oidir", O_RDWR);
    367e:	4589                	li	a1,2
    3680:	00004517          	auipc	a0,0x4
    3684:	1f850513          	addi	a0,a0,504 # 7878 <malloc+0x1bd0>
    3688:	126020ef          	jal	57ae <open>
    if (fd >= 0) {
    368c:	04054063          	bltz	a0,36cc <openiputtest+0x74>
      printf("%s: open directory for write succeeded\n", s);
    3690:	85a6                	mv	a1,s1
    3692:	00004517          	auipc	a0,0x4
    3696:	20650513          	addi	a0,a0,518 # 7898 <malloc+0x1bf0>
    369a:	552020ef          	jal	5bec <printf>
      exit(1);
    369e:	4505                	li	a0,1
    36a0:	0ce020ef          	jal	576e <exit>
    printf("%s: mkdir oidir failed\n", s);
    36a4:	85a6                	mv	a1,s1
    36a6:	00004517          	auipc	a0,0x4
    36aa:	1da50513          	addi	a0,a0,474 # 7880 <malloc+0x1bd8>
    36ae:	53e020ef          	jal	5bec <printf>
    exit(1);
    36b2:	4505                	li	a0,1
    36b4:	0ba020ef          	jal	576e <exit>
    printf("%s: fork failed\n", s);
    36b8:	85a6                	mv	a1,s1
    36ba:	00003517          	auipc	a0,0x3
    36be:	fae50513          	addi	a0,a0,-82 # 6668 <malloc+0x9c0>
    36c2:	52a020ef          	jal	5bec <printf>
    exit(1);
    36c6:	4505                	li	a0,1
    36c8:	0a6020ef          	jal	576e <exit>
    exit(0);
    36cc:	4501                	li	a0,0
    36ce:	0a0020ef          	jal	576e <exit>
  pause(1);
    36d2:	4505                	li	a0,1
    36d4:	12a020ef          	jal	57fe <pause>
  if (unlink("oidir") != 0) {
    36d8:	00004517          	auipc	a0,0x4
    36dc:	1a050513          	addi	a0,a0,416 # 7878 <malloc+0x1bd0>
    36e0:	0de020ef          	jal	57be <unlink>
    36e4:	c919                	beqz	a0,36fa <openiputtest+0xa2>
    printf("%s: unlink failed\n", s);
    36e6:	85a6                	mv	a1,s1
    36e8:	00003517          	auipc	a0,0x3
    36ec:	10850513          	addi	a0,a0,264 # 67f0 <malloc+0xb48>
    36f0:	4fc020ef          	jal	5bec <printf>
    exit(1);
    36f4:	4505                	li	a0,1
    36f6:	078020ef          	jal	576e <exit>
  wait(&xstatus);
    36fa:	fdc40513          	addi	a0,s0,-36
    36fe:	078020ef          	jal	5776 <wait>
  exit(xstatus);
    3702:	fdc42503          	lw	a0,-36(s0)
    3706:	068020ef          	jal	576e <exit>

000000000000370a <forkforkfork>:
{
    370a:	1101                	addi	sp,sp,-32
    370c:	ec06                	sd	ra,24(sp)
    370e:	e822                	sd	s0,16(sp)
    3710:	e426                	sd	s1,8(sp)
    3712:	1000                	addi	s0,sp,32
    3714:	84aa                	mv	s1,a0
  unlink("stopforking");
    3716:	00004517          	auipc	a0,0x4
    371a:	1aa50513          	addi	a0,a0,426 # 78c0 <malloc+0x1c18>
    371e:	0a0020ef          	jal	57be <unlink>
  int pid = fork();
    3722:	044020ef          	jal	5766 <fork>
  if (pid < 0) {
    3726:	02054b63          	bltz	a0,375c <forkforkfork+0x52>
  if (pid == 0) {
    372a:	c125                	beqz	a0,378a <forkforkfork+0x80>
  pause(20); // two seconds
    372c:	4551                	li	a0,20
    372e:	0d0020ef          	jal	57fe <pause>
  close(open("stopforking", O_CREATE | O_RDWR));
    3732:	20200593          	li	a1,514
    3736:	00004517          	auipc	a0,0x4
    373a:	18a50513          	addi	a0,a0,394 # 78c0 <malloc+0x1c18>
    373e:	070020ef          	jal	57ae <open>
    3742:	054020ef          	jal	5796 <close>
  wait(0);
    3746:	4501                	li	a0,0
    3748:	02e020ef          	jal	5776 <wait>
  pause(10); // one second
    374c:	4529                	li	a0,10
    374e:	0b0020ef          	jal	57fe <pause>
}
    3752:	60e2                	ld	ra,24(sp)
    3754:	6442                	ld	s0,16(sp)
    3756:	64a2                	ld	s1,8(sp)
    3758:	6105                	addi	sp,sp,32
    375a:	8082                	ret
    printf("%s: fork failed", s);
    375c:	85a6                	mv	a1,s1
    375e:	00003517          	auipc	a0,0x3
    3762:	04a50513          	addi	a0,a0,74 # 67a8 <malloc+0xb00>
    3766:	486020ef          	jal	5bec <printf>
    exit(1);
    376a:	4505                	li	a0,1
    376c:	002020ef          	jal	576e <exit>
        exit(0);
    3770:	4501                	li	a0,0
    3772:	7fd010ef          	jal	576e <exit>
        close(open("stopforking", O_CREATE | O_RDWR));
    3776:	20200593          	li	a1,514
    377a:	00004517          	auipc	a0,0x4
    377e:	14650513          	addi	a0,a0,326 # 78c0 <malloc+0x1c18>
    3782:	02c020ef          	jal	57ae <open>
    3786:	010020ef          	jal	5796 <close>
      int fd = open("stopforking", 0);
    378a:	4581                	li	a1,0
    378c:	00004517          	auipc	a0,0x4
    3790:	13450513          	addi	a0,a0,308 # 78c0 <malloc+0x1c18>
    3794:	01a020ef          	jal	57ae <open>
      if (fd >= 0) {
    3798:	fc055ce3          	bgez	a0,3770 <forkforkfork+0x66>
      if (fork() < 0) {
    379c:	7cb010ef          	jal	5766 <fork>
    37a0:	fe0555e3          	bgez	a0,378a <forkforkfork+0x80>
    37a4:	bfc9                	j	3776 <forkforkfork+0x6c>

00000000000037a6 <exectest>:
{
    37a6:	711d                	addi	sp,sp,-96
    37a8:	ec86                	sd	ra,88(sp)
    37aa:	e8a2                	sd	s0,80(sp)
    37ac:	e0ca                	sd	s2,64(sp)
    37ae:	1080                	addi	s0,sp,96
    37b0:	892a                	mv	s2,a0
  char *echoargv[] = {"echo", "OK", 0};
    37b2:	00002797          	auipc	a5,0x2
    37b6:	62678793          	addi	a5,a5,1574 # 5dd8 <malloc+0x130>
    37ba:	faf43823          	sd	a5,-80(s0)
    37be:	00004797          	auipc	a5,0x4
    37c2:	11278793          	addi	a5,a5,274 # 78d0 <malloc+0x1c28>
    37c6:	faf43c23          	sd	a5,-72(s0)
    37ca:	fc043023          	sd	zero,-64(s0)
  unlink("echo-ok");
    37ce:	00004517          	auipc	a0,0x4
    37d2:	10a50513          	addi	a0,a0,266 # 78d8 <malloc+0x1c30>
    37d6:	7e9010ef          	jal	57be <unlink>
  pid = fork();
    37da:	78d010ef          	jal	5766 <fork>
  if (pid < 0) {
    37de:	04054763          	bltz	a0,382c <exectest+0x86>
    37e2:	e4a6                	sd	s1,72(sp)
    37e4:	fc4e                	sd	s3,56(sp)
    37e6:	84aa                	mv	s1,a0
  if (pid == 0) {
    37e8:	ed49                	bnez	a0,3882 <exectest+0xdc>
    int errfd = dup(1);
    37ea:	4505                	li	a0,1
    37ec:	7fb010ef          	jal	57e6 <dup>
    37f0:	89aa                	mv	s3,a0
    if (errfd < 0) {
    37f2:	04054963          	bltz	a0,3844 <exectest+0x9e>
    close(1);
    37f6:	4505                	li	a0,1
    37f8:	79f010ef          	jal	5796 <close>
    fd = open("echo-ok", O_CREATE | O_WRONLY);
    37fc:	20100593          	li	a1,513
    3800:	00004517          	auipc	a0,0x4
    3804:	0d850513          	addi	a0,a0,216 # 78d8 <malloc+0x1c30>
    3808:	7a7010ef          	jal	57ae <open>
    if (fd < 0) {
    380c:	04054663          	bltz	a0,3858 <exectest+0xb2>
    if (fd != 1) {
    3810:	4785                	li	a5,1
    3812:	04f50e63          	beq	a0,a5,386e <exectest+0xc8>
      fprintf(errfd, "%s: wrong fd\n", s);
    3816:	864a                	mv	a2,s2
    3818:	00004597          	auipc	a1,0x4
    381c:	0d858593          	addi	a1,a1,216 # 78f0 <malloc+0x1c48>
    3820:	854e                	mv	a0,s3
    3822:	3a0020ef          	jal	5bc2 <fprintf>
      exit(1);
    3826:	4505                	li	a0,1
    3828:	747010ef          	jal	576e <exit>
    382c:	e4a6                	sd	s1,72(sp)
    382e:	fc4e                	sd	s3,56(sp)
    printf("%s: fork failed\n", s);
    3830:	85ca                	mv	a1,s2
    3832:	00003517          	auipc	a0,0x3
    3836:	e3650513          	addi	a0,a0,-458 # 6668 <malloc+0x9c0>
    383a:	3b2020ef          	jal	5bec <printf>
    exit(1);
    383e:	4505                	li	a0,1
    3840:	72f010ef          	jal	576e <exit>
      printf("%s: dup failed\n", s);
    3844:	85ca                	mv	a1,s2
    3846:	00004517          	auipc	a0,0x4
    384a:	09a50513          	addi	a0,a0,154 # 78e0 <malloc+0x1c38>
    384e:	39e020ef          	jal	5bec <printf>
      exit(1);
    3852:	4505                	li	a0,1
    3854:	71b010ef          	jal	576e <exit>
      fprintf(errfd, "%s: create failed\n", s);
    3858:	864a                	mv	a2,s2
    385a:	00003597          	auipc	a1,0x3
    385e:	f7e58593          	addi	a1,a1,-130 # 67d8 <malloc+0xb30>
    3862:	854e                	mv	a0,s3
    3864:	35e020ef          	jal	5bc2 <fprintf>
      exit(1);
    3868:	4505                	li	a0,1
    386a:	705010ef          	jal	576e <exit>
    if (exec("echo", echoargv) < 0) {
    386e:	fb040593          	addi	a1,s0,-80
    3872:	00002517          	auipc	a0,0x2
    3876:	56650513          	addi	a0,a0,1382 # 5dd8 <malloc+0x130>
    387a:	72d010ef          	jal	57a6 <exec>
    387e:	02054563          	bltz	a0,38a8 <exectest+0x102>
  if (wait(&xstatus) != pid) {
    3882:	fcc40513          	addi	a0,s0,-52
    3886:	6f1010ef          	jal	5776 <wait>
    388a:	02951a63          	bne	a0,s1,38be <exectest+0x118>
  if (xstatus != 0) {
    388e:	fcc42603          	lw	a2,-52(s0)
    3892:	ce15                	beqz	a2,38ce <exectest+0x128>
    printf("%s: nonzero wait status %d\n", s, xstatus);
    3894:	85ca                	mv	a1,s2
    3896:	00004517          	auipc	a0,0x4
    389a:	09a50513          	addi	a0,a0,154 # 7930 <malloc+0x1c88>
    389e:	34e020ef          	jal	5bec <printf>
    exit(1);
    38a2:	4505                	li	a0,1
    38a4:	6cb010ef          	jal	576e <exit>
      fprintf(errfd, "%s: exec echo failed\n", s);
    38a8:	864a                	mv	a2,s2
    38aa:	00004597          	auipc	a1,0x4
    38ae:	05658593          	addi	a1,a1,86 # 7900 <malloc+0x1c58>
    38b2:	854e                	mv	a0,s3
    38b4:	30e020ef          	jal	5bc2 <fprintf>
      exit(1);
    38b8:	4505                	li	a0,1
    38ba:	6b5010ef          	jal	576e <exit>
    printf("%s: wait failed!\n", s);
    38be:	85ca                	mv	a1,s2
    38c0:	00004517          	auipc	a0,0x4
    38c4:	05850513          	addi	a0,a0,88 # 7918 <malloc+0x1c70>
    38c8:	324020ef          	jal	5bec <printf>
    38cc:	b7c9                	j	388e <exectest+0xe8>
  fd = open("echo-ok", O_RDONLY);
    38ce:	4581                	li	a1,0
    38d0:	00004517          	auipc	a0,0x4
    38d4:	00850513          	addi	a0,a0,8 # 78d8 <malloc+0x1c30>
    38d8:	6d7010ef          	jal	57ae <open>
  if (fd < 0) {
    38dc:	02054463          	bltz	a0,3904 <exectest+0x15e>
  if (read(fd, buf, 2) != 2) {
    38e0:	4609                	li	a2,2
    38e2:	fa840593          	addi	a1,s0,-88
    38e6:	6a1010ef          	jal	5786 <read>
    38ea:	4789                	li	a5,2
    38ec:	02f50663          	beq	a0,a5,3918 <exectest+0x172>
    printf("%s: read failed\n", s);
    38f0:	85ca                	mv	a1,s2
    38f2:	00003517          	auipc	a0,0x3
    38f6:	8b650513          	addi	a0,a0,-1866 # 61a8 <malloc+0x500>
    38fa:	2f2020ef          	jal	5bec <printf>
    exit(1);
    38fe:	4505                	li	a0,1
    3900:	66f010ef          	jal	576e <exit>
    printf("%s: open failed\n", s);
    3904:	85ca                	mv	a1,s2
    3906:	00003517          	auipc	a0,0x3
    390a:	d7a50513          	addi	a0,a0,-646 # 6680 <malloc+0x9d8>
    390e:	2de020ef          	jal	5bec <printf>
    exit(1);
    3912:	4505                	li	a0,1
    3914:	65b010ef          	jal	576e <exit>
  unlink("echo-ok");
    3918:	00004517          	auipc	a0,0x4
    391c:	fc050513          	addi	a0,a0,-64 # 78d8 <malloc+0x1c30>
    3920:	69f010ef          	jal	57be <unlink>
  if (buf[0] == 'O' && buf[1] == 'K')
    3924:	fa844703          	lbu	a4,-88(s0)
    3928:	04f00793          	li	a5,79
    392c:	00f71863          	bne	a4,a5,393c <exectest+0x196>
    3930:	fa944703          	lbu	a4,-87(s0)
    3934:	04b00793          	li	a5,75
    3938:	00f70c63          	beq	a4,a5,3950 <exectest+0x1aa>
    printf("%s: wrong output\n", s);
    393c:	85ca                	mv	a1,s2
    393e:	00004517          	auipc	a0,0x4
    3942:	01250513          	addi	a0,a0,18 # 7950 <malloc+0x1ca8>
    3946:	2a6020ef          	jal	5bec <printf>
    exit(1);
    394a:	4505                	li	a0,1
    394c:	623010ef          	jal	576e <exit>
    exit(0);
    3950:	4501                	li	a0,0
    3952:	61d010ef          	jal	576e <exit>

0000000000003956 <killstatus>:
{
    3956:	715d                	addi	sp,sp,-80
    3958:	e486                	sd	ra,72(sp)
    395a:	e0a2                	sd	s0,64(sp)
    395c:	fc26                	sd	s1,56(sp)
    395e:	f84a                	sd	s2,48(sp)
    3960:	f44e                	sd	s3,40(sp)
    3962:	f052                	sd	s4,32(sp)
    3964:	ec56                	sd	s5,24(sp)
    3966:	e85a                	sd	s6,16(sp)
    3968:	0880                	addi	s0,sp,80
    396a:	8b2a                	mv	s6,a0
    396c:	06400913          	li	s2,100
    pause(1);
    3970:	4a85                	li	s5,1
    wait(&xst);
    3972:	fbc40a13          	addi	s4,s0,-68
    if (xst != -1) {
    3976:	59fd                	li	s3,-1
    int pid1 = fork();
    3978:	5ef010ef          	jal	5766 <fork>
    397c:	84aa                	mv	s1,a0
    if (pid1 < 0) {
    397e:	02054663          	bltz	a0,39aa <killstatus+0x54>
    if (pid1 == 0) {
    3982:	cd15                	beqz	a0,39be <killstatus+0x68>
    pause(1);
    3984:	8556                	mv	a0,s5
    3986:	679010ef          	jal	57fe <pause>
    kill(pid1);
    398a:	8526                	mv	a0,s1
    398c:	613010ef          	jal	579e <kill>
    wait(&xst);
    3990:	8552                	mv	a0,s4
    3992:	5e5010ef          	jal	5776 <wait>
    if (xst != -1) {
    3996:	fbc42783          	lw	a5,-68(s0)
    399a:	03379563          	bne	a5,s3,39c4 <killstatus+0x6e>
  for (int i = 0; i < 100; i++) {
    399e:	397d                	addiw	s2,s2,-1
    39a0:	fc091ce3          	bnez	s2,3978 <killstatus+0x22>
  exit(0);
    39a4:	4501                	li	a0,0
    39a6:	5c9010ef          	jal	576e <exit>
      printf("%s: fork failed\n", s);
    39aa:	85da                	mv	a1,s6
    39ac:	00003517          	auipc	a0,0x3
    39b0:	cbc50513          	addi	a0,a0,-836 # 6668 <malloc+0x9c0>
    39b4:	238020ef          	jal	5bec <printf>
      exit(1);
    39b8:	4505                	li	a0,1
    39ba:	5b5010ef          	jal	576e <exit>
        getpid();
    39be:	631010ef          	jal	57ee <getpid>
      while (1) {
    39c2:	bff5                	j	39be <killstatus+0x68>
      printf("%s: status should be -1\n", s);
    39c4:	85da                	mv	a1,s6
    39c6:	00004517          	auipc	a0,0x4
    39ca:	fa250513          	addi	a0,a0,-94 # 7968 <malloc+0x1cc0>
    39ce:	21e020ef          	jal	5bec <printf>
      exit(1);
    39d2:	4505                	li	a0,1
    39d4:	59b010ef          	jal	576e <exit>

00000000000039d8 <killzero>:
{
    39d8:	7179                	addi	sp,sp,-48
    39da:	f406                	sd	ra,40(sp)
    39dc:	f022                	sd	s0,32(sp)
    39de:	e84a                	sd	s2,16(sp)
    39e0:	1800                	addi	s0,sp,48
    39e2:	892a                	mv	s2,a0
  kill(0);
    39e4:	4501                	li	a0,0
    39e6:	5b9010ef          	jal	579e <kill>
  pid = fork();
    39ea:	57d010ef          	jal	5766 <fork>
  if (pid < 0) {
    39ee:	00054863          	bltz	a0,39fe <killzero+0x26>
    39f2:	ec26                	sd	s1,24(sp)
    39f4:	84aa                	mv	s1,a0
  if (pid == 0) {
    39f6:	ed19                	bnez	a0,3a14 <killzero+0x3c>
    exit(7);
    39f8:	451d                	li	a0,7
    39fa:	575010ef          	jal	576e <exit>
    39fe:	ec26                	sd	s1,24(sp)
    printf("%s: fork failed\n", s);
    3a00:	85ca                	mv	a1,s2
    3a02:	00003517          	auipc	a0,0x3
    3a06:	c6650513          	addi	a0,a0,-922 # 6668 <malloc+0x9c0>
    3a0a:	1e2020ef          	jal	5bec <printf>
    exit(1);
    3a0e:	4505                	li	a0,1
    3a10:	55f010ef          	jal	576e <exit>
  if (wait(&xst) != pid) {
    3a14:	fdc40513          	addi	a0,s0,-36
    3a18:	55f010ef          	jal	5776 <wait>
    3a1c:	02951163          	bne	a0,s1,3a3e <killzero+0x66>
  if (xst != 7) {
    3a20:	fdc42603          	lw	a2,-36(s0)
    3a24:	479d                	li	a5,7
    3a26:	02f60663          	beq	a2,a5,3a52 <killzero+0x7a>
    printf("%s: child exited with status %d, expected 7\n", s, xst);
    3a2a:	85ca                	mv	a1,s2
    3a2c:	00004517          	auipc	a0,0x4
    3a30:	f5c50513          	addi	a0,a0,-164 # 7988 <malloc+0x1ce0>
    3a34:	1b8020ef          	jal	5bec <printf>
    exit(1);
    3a38:	4505                	li	a0,1
    3a3a:	535010ef          	jal	576e <exit>
    printf("%s: wait wrong pid\n", s);
    3a3e:	85ca                	mv	a1,s2
    3a40:	00003517          	auipc	a0,0x3
    3a44:	d3050513          	addi	a0,a0,-720 # 6770 <malloc+0xac8>
    3a48:	1a4020ef          	jal	5bec <printf>
    exit(1);
    3a4c:	4505                	li	a0,1
    3a4e:	521010ef          	jal	576e <exit>
  exit(0);
    3a52:	4501                	li	a0,0
    3a54:	51b010ef          	jal	576e <exit>

0000000000003a58 <preempt>:
{
    3a58:	7139                	addi	sp,sp,-64
    3a5a:	fc06                	sd	ra,56(sp)
    3a5c:	f822                	sd	s0,48(sp)
    3a5e:	f426                	sd	s1,40(sp)
    3a60:	f04a                	sd	s2,32(sp)
    3a62:	ec4e                	sd	s3,24(sp)
    3a64:	e852                	sd	s4,16(sp)
    3a66:	0080                	addi	s0,sp,64
    3a68:	892a                	mv	s2,a0
  pid1 = fork();
    3a6a:	4fd010ef          	jal	5766 <fork>
  if (pid1 < 0) {
    3a6e:	00054563          	bltz	a0,3a78 <preempt+0x20>
    3a72:	84aa                	mv	s1,a0
  if (pid1 == 0)
    3a74:	ed01                	bnez	a0,3a8c <preempt+0x34>
    for (;;)
    3a76:	a001                	j	3a76 <preempt+0x1e>
    printf("%s: fork failed", s);
    3a78:	85ca                	mv	a1,s2
    3a7a:	00003517          	auipc	a0,0x3
    3a7e:	d2e50513          	addi	a0,a0,-722 # 67a8 <malloc+0xb00>
    3a82:	16a020ef          	jal	5bec <printf>
    exit(1);
    3a86:	4505                	li	a0,1
    3a88:	4e7010ef          	jal	576e <exit>
  pid2 = fork();
    3a8c:	4db010ef          	jal	5766 <fork>
    3a90:	89aa                	mv	s3,a0
  if (pid2 < 0) {
    3a92:	00054463          	bltz	a0,3a9a <preempt+0x42>
  if (pid2 == 0)
    3a96:	ed01                	bnez	a0,3aae <preempt+0x56>
    for (;;)
    3a98:	a001                	j	3a98 <preempt+0x40>
    printf("%s: fork failed\n", s);
    3a9a:	85ca                	mv	a1,s2
    3a9c:	00003517          	auipc	a0,0x3
    3aa0:	bcc50513          	addi	a0,a0,-1076 # 6668 <malloc+0x9c0>
    3aa4:	148020ef          	jal	5bec <printf>
    exit(1);
    3aa8:	4505                	li	a0,1
    3aaa:	4c5010ef          	jal	576e <exit>
  pipe(pfds);
    3aae:	fc840513          	addi	a0,s0,-56
    3ab2:	4cd010ef          	jal	577e <pipe>
  pid3 = fork();
    3ab6:	4b1010ef          	jal	5766 <fork>
    3aba:	8a2a                	mv	s4,a0
  if (pid3 < 0) {
    3abc:	02054863          	bltz	a0,3aec <preempt+0x94>
  if (pid3 == 0) {
    3ac0:	e921                	bnez	a0,3b10 <preempt+0xb8>
    close(pfds[0]);
    3ac2:	fc842503          	lw	a0,-56(s0)
    3ac6:	4d1010ef          	jal	5796 <close>
    if (write(pfds[1], "x", 1) != 1)
    3aca:	4605                	li	a2,1
    3acc:	00002597          	auipc	a1,0x2
    3ad0:	37c58593          	addi	a1,a1,892 # 5e48 <malloc+0x1a0>
    3ad4:	fcc42503          	lw	a0,-52(s0)
    3ad8:	4b7010ef          	jal	578e <write>
    3adc:	4785                	li	a5,1
    3ade:	02f51163          	bne	a0,a5,3b00 <preempt+0xa8>
    close(pfds[1]);
    3ae2:	fcc42503          	lw	a0,-52(s0)
    3ae6:	4b1010ef          	jal	5796 <close>
    for (;;)
    3aea:	a001                	j	3aea <preempt+0x92>
    printf("%s: fork failed\n", s);
    3aec:	85ca                	mv	a1,s2
    3aee:	00003517          	auipc	a0,0x3
    3af2:	b7a50513          	addi	a0,a0,-1158 # 6668 <malloc+0x9c0>
    3af6:	0f6020ef          	jal	5bec <printf>
    exit(1);
    3afa:	4505                	li	a0,1
    3afc:	473010ef          	jal	576e <exit>
      printf("%s: preempt write error", s);
    3b00:	85ca                	mv	a1,s2
    3b02:	00004517          	auipc	a0,0x4
    3b06:	eb650513          	addi	a0,a0,-330 # 79b8 <malloc+0x1d10>
    3b0a:	0e2020ef          	jal	5bec <printf>
    3b0e:	bfd1                	j	3ae2 <preempt+0x8a>
  close(pfds[1]);
    3b10:	fcc42503          	lw	a0,-52(s0)
    3b14:	483010ef          	jal	5796 <close>
  if (read(pfds[0], buf, sizeof(buf)) != 1) {
    3b18:	660d                	lui	a2,0x3
    3b1a:	00009597          	auipc	a1,0x9
    3b1e:	1de58593          	addi	a1,a1,478 # ccf8 <buf>
    3b22:	fc842503          	lw	a0,-56(s0)
    3b26:	461010ef          	jal	5786 <read>
    3b2a:	4785                	li	a5,1
    3b2c:	00f50a63          	beq	a0,a5,3b40 <preempt+0xe8>
    printf("%s: preempt read error", s);
    3b30:	85ca                	mv	a1,s2
    3b32:	00004517          	auipc	a0,0x4
    3b36:	e9e50513          	addi	a0,a0,-354 # 79d0 <malloc+0x1d28>
    3b3a:	0b2020ef          	jal	5bec <printf>
    return;
    3b3e:	a099                	j	3b84 <preempt+0x12c>
  close(pfds[0]);
    3b40:	fc842503          	lw	a0,-56(s0)
    3b44:	453010ef          	jal	5796 <close>
  printf("kill... ");
    3b48:	00004517          	auipc	a0,0x4
    3b4c:	ea050513          	addi	a0,a0,-352 # 79e8 <malloc+0x1d40>
    3b50:	09c020ef          	jal	5bec <printf>
  kill(pid1);
    3b54:	8526                	mv	a0,s1
    3b56:	449010ef          	jal	579e <kill>
  kill(pid2);
    3b5a:	854e                	mv	a0,s3
    3b5c:	443010ef          	jal	579e <kill>
  kill(pid3);
    3b60:	8552                	mv	a0,s4
    3b62:	43d010ef          	jal	579e <kill>
  printf("wait... ");
    3b66:	00004517          	auipc	a0,0x4
    3b6a:	e9250513          	addi	a0,a0,-366 # 79f8 <malloc+0x1d50>
    3b6e:	07e020ef          	jal	5bec <printf>
  wait(0);
    3b72:	4501                	li	a0,0
    3b74:	403010ef          	jal	5776 <wait>
  wait(0);
    3b78:	4501                	li	a0,0
    3b7a:	3fd010ef          	jal	5776 <wait>
  wait(0);
    3b7e:	4501                	li	a0,0
    3b80:	3f7010ef          	jal	5776 <wait>
}
    3b84:	70e2                	ld	ra,56(sp)
    3b86:	7442                	ld	s0,48(sp)
    3b88:	74a2                	ld	s1,40(sp)
    3b8a:	7902                	ld	s2,32(sp)
    3b8c:	69e2                	ld	s3,24(sp)
    3b8e:	6a42                	ld	s4,16(sp)
    3b90:	6121                	addi	sp,sp,64
    3b92:	8082                	ret

0000000000003b94 <reparent>:
{
    3b94:	7179                	addi	sp,sp,-48
    3b96:	f406                	sd	ra,40(sp)
    3b98:	f022                	sd	s0,32(sp)
    3b9a:	ec26                	sd	s1,24(sp)
    3b9c:	e84a                	sd	s2,16(sp)
    3b9e:	e44e                	sd	s3,8(sp)
    3ba0:	e052                	sd	s4,0(sp)
    3ba2:	1800                	addi	s0,sp,48
    3ba4:	89aa                	mv	s3,a0
  int master_pid = getpid();
    3ba6:	449010ef          	jal	57ee <getpid>
    3baa:	8a2a                	mv	s4,a0
    3bac:	0c800913          	li	s2,200
    int pid = fork();
    3bb0:	3b7010ef          	jal	5766 <fork>
    3bb4:	84aa                	mv	s1,a0
    if (pid < 0) {
    3bb6:	00054e63          	bltz	a0,3bd2 <reparent+0x3e>
    if (pid) {
    3bba:	c121                	beqz	a0,3bfa <reparent+0x66>
      if (wait(0) != pid) {
    3bbc:	4501                	li	a0,0
    3bbe:	3b9010ef          	jal	5776 <wait>
    3bc2:	02951263          	bne	a0,s1,3be6 <reparent+0x52>
  for (int i = 0; i < 200; i++) {
    3bc6:	397d                	addiw	s2,s2,-1
    3bc8:	fe0914e3          	bnez	s2,3bb0 <reparent+0x1c>
  exit(0);
    3bcc:	4501                	li	a0,0
    3bce:	3a1010ef          	jal	576e <exit>
      printf("%s: fork failed\n", s);
    3bd2:	85ce                	mv	a1,s3
    3bd4:	00003517          	auipc	a0,0x3
    3bd8:	a9450513          	addi	a0,a0,-1388 # 6668 <malloc+0x9c0>
    3bdc:	010020ef          	jal	5bec <printf>
      exit(1);
    3be0:	4505                	li	a0,1
    3be2:	38d010ef          	jal	576e <exit>
        printf("%s: wait wrong pid\n", s);
    3be6:	85ce                	mv	a1,s3
    3be8:	00003517          	auipc	a0,0x3
    3bec:	b8850513          	addi	a0,a0,-1144 # 6770 <malloc+0xac8>
    3bf0:	7fd010ef          	jal	5bec <printf>
        exit(1);
    3bf4:	4505                	li	a0,1
    3bf6:	379010ef          	jal	576e <exit>
      int pid2 = fork();
    3bfa:	36d010ef          	jal	5766 <fork>
      if (pid2 < 0) {
    3bfe:	00054563          	bltz	a0,3c08 <reparent+0x74>
      exit(0);
    3c02:	4501                	li	a0,0
    3c04:	36b010ef          	jal	576e <exit>
        kill(master_pid);
    3c08:	8552                	mv	a0,s4
    3c0a:	395010ef          	jal	579e <kill>
        exit(1);
    3c0e:	4505                	li	a0,1
    3c10:	35f010ef          	jal	576e <exit>

0000000000003c14 <sbrkfail>:
{
    3c14:	7175                	addi	sp,sp,-144
    3c16:	e506                	sd	ra,136(sp)
    3c18:	e122                	sd	s0,128(sp)
    3c1a:	fca6                	sd	s1,120(sp)
    3c1c:	f8ca                	sd	s2,112(sp)
    3c1e:	f4ce                	sd	s3,104(sp)
    3c20:	f0d2                	sd	s4,96(sp)
    3c22:	ecd6                	sd	s5,88(sp)
    3c24:	e8da                	sd	s6,80(sp)
    3c26:	e4de                	sd	s7,72(sp)
    3c28:	e0e2                	sd	s8,64(sp)
    3c2a:	0900                	addi	s0,sp,144
    3c2c:	8c2a                	mv	s8,a0
  if (pipe(fds) != 0) {
    3c2e:	fa040513          	addi	a0,s0,-96
    3c32:	34d010ef          	jal	577e <pipe>
    3c36:	ed01                	bnez	a0,3c4e <sbrkfail+0x3a>
    3c38:	8baa                	mv	s7,a0
    3c3a:	f7040493          	addi	s1,s0,-144
    3c3e:	f9840993          	addi	s3,s0,-104
    3c42:	8926                	mv	s2,s1
    if (pids[i] != -1) {
    3c44:	5a7d                	li	s4,-1
      read(fds[0], &scratch, 1);
    3c46:	f9f40b13          	addi	s6,s0,-97
    3c4a:	4a85                	li	s5,1
    3c4c:	a095                	j	3cb0 <sbrkfail+0x9c>
    printf("%s: pipe() failed\n", s);
    3c4e:	85e2                	mv	a1,s8
    3c50:	00003517          	auipc	a0,0x3
    3c54:	aa050513          	addi	a0,a0,-1376 # 66f0 <malloc+0xa48>
    3c58:	795010ef          	jal	5bec <printf>
    exit(1);
    3c5c:	4505                	li	a0,1
    3c5e:	311010ef          	jal	576e <exit>
      if (sbrk(BIG - (uint64)sbrk(0)) == (char *)SBRK_ERROR)
    3c62:	2d9010ef          	jal	573a <sbrk>
    3c66:	064007b7          	lui	a5,0x6400
    3c6a:	40a7853b          	subw	a0,a5,a0
    3c6e:	2cd010ef          	jal	573a <sbrk>
    3c72:	57fd                	li	a5,-1
    3c74:	02f50163          	beq	a0,a5,3c96 <sbrkfail+0x82>
        write(fds[1], "1", 1);
    3c78:	4605                	li	a2,1
    3c7a:	00004597          	auipc	a1,0x4
    3c7e:	75658593          	addi	a1,a1,1878 # 83d0 <malloc+0x2728>
    3c82:	fa442503          	lw	a0,-92(s0)
    3c86:	309010ef          	jal	578e <write>
        pause(1000);
    3c8a:	3e800493          	li	s1,1000
    3c8e:	8526                	mv	a0,s1
    3c90:	36f010ef          	jal	57fe <pause>
      for (;;)
    3c94:	bfed                	j	3c8e <sbrkfail+0x7a>
        write(fds[1], "0", 1);
    3c96:	4605                	li	a2,1
    3c98:	00004597          	auipc	a1,0x4
    3c9c:	d7058593          	addi	a1,a1,-656 # 7a08 <malloc+0x1d60>
    3ca0:	fa442503          	lw	a0,-92(s0)
    3ca4:	2eb010ef          	jal	578e <write>
    3ca8:	b7cd                	j	3c8a <sbrkfail+0x76>
  for (i = 0; i < sizeof(pids) / sizeof(pids[0]); i++) {
    3caa:	0911                	addi	s2,s2,4
    3cac:	03390a63          	beq	s2,s3,3ce0 <sbrkfail+0xcc>
    if ((pids[i] = fork()) == 0) {
    3cb0:	2b7010ef          	jal	5766 <fork>
    3cb4:	00a92023          	sw	a0,0(s2)
    3cb8:	d54d                	beqz	a0,3c62 <sbrkfail+0x4e>
    if (pids[i] != -1) {
    3cba:	ff4508e3          	beq	a0,s4,3caa <sbrkfail+0x96>
      read(fds[0], &scratch, 1);
    3cbe:	8656                	mv	a2,s5
    3cc0:	85da                	mv	a1,s6
    3cc2:	fa042503          	lw	a0,-96(s0)
    3cc6:	2c1010ef          	jal	5786 <read>
      if (scratch == '0')
    3cca:	f9f44783          	lbu	a5,-97(s0)
    3cce:	fd078793          	addi	a5,a5,-48 # 63fffd0 <base+0x63f02d8>
    3cd2:	0017b793          	seqz	a5,a5
    3cd6:	00fbe7b3          	or	a5,s7,a5
    3cda:	00078b9b          	sext.w	s7,a5
    3cde:	b7f1                	j	3caa <sbrkfail+0x96>
  if (!failed) {
    3ce0:	000b8863          	beqz	s7,3cf0 <sbrkfail+0xdc>
  c = sbrk(PGSIZE);
    3ce4:	6505                	lui	a0,0x1
    3ce6:	255010ef          	jal	573a <sbrk>
    3cea:	8a2a                	mv	s4,a0
    if (pids[i] == -1)
    3cec:	597d                	li	s2,-1
    3cee:	a821                	j	3d06 <sbrkfail+0xf2>
    printf("%s: no allocation failed; allocate more?\n", s);
    3cf0:	85e2                	mv	a1,s8
    3cf2:	00004517          	auipc	a0,0x4
    3cf6:	d1e50513          	addi	a0,a0,-738 # 7a10 <malloc+0x1d68>
    3cfa:	6f3010ef          	jal	5bec <printf>
    3cfe:	b7dd                	j	3ce4 <sbrkfail+0xd0>
  for (i = 0; i < sizeof(pids) / sizeof(pids[0]); i++) {
    3d00:	0491                	addi	s1,s1,4
    3d02:	01348b63          	beq	s1,s3,3d18 <sbrkfail+0x104>
    if (pids[i] == -1)
    3d06:	4088                	lw	a0,0(s1)
    3d08:	ff250ce3          	beq	a0,s2,3d00 <sbrkfail+0xec>
    kill(pids[i]);
    3d0c:	293010ef          	jal	579e <kill>
    wait(0);
    3d10:	4501                	li	a0,0
    3d12:	265010ef          	jal	5776 <wait>
    3d16:	b7ed                	j	3d00 <sbrkfail+0xec>
  if (c == (char *)SBRK_ERROR) {
    3d18:	57fd                	li	a5,-1
    3d1a:	02fa0a63          	beq	s4,a5,3d4e <sbrkfail+0x13a>
  pid = fork();
    3d1e:	249010ef          	jal	5766 <fork>
  if (pid < 0) {
    3d22:	04054063          	bltz	a0,3d62 <sbrkfail+0x14e>
  if (pid == 0) {
    3d26:	e939                	bnez	a0,3d7c <sbrkfail+0x168>
    a = sbrk(10 * BIG);
    3d28:	3e800537          	lui	a0,0x3e800
    3d2c:	20f010ef          	jal	573a <sbrk>
    if (a == (char *)SBRK_ERROR) {
    3d30:	57fd                	li	a5,-1
    3d32:	04f50263          	beq	a0,a5,3d76 <sbrkfail+0x162>
    printf("%s: allocate a lot of memory succeeded %d\n", s, 10 * BIG);
    3d36:	3e800637          	lui	a2,0x3e800
    3d3a:	85e2                	mv	a1,s8
    3d3c:	00004517          	auipc	a0,0x4
    3d40:	d2450513          	addi	a0,a0,-732 # 7a60 <malloc+0x1db8>
    3d44:	6a9010ef          	jal	5bec <printf>
    exit(1);
    3d48:	4505                	li	a0,1
    3d4a:	225010ef          	jal	576e <exit>
    printf("%s: failed sbrk leaked memory\n", s);
    3d4e:	85e2                	mv	a1,s8
    3d50:	00004517          	auipc	a0,0x4
    3d54:	cf050513          	addi	a0,a0,-784 # 7a40 <malloc+0x1d98>
    3d58:	695010ef          	jal	5bec <printf>
    exit(1);
    3d5c:	4505                	li	a0,1
    3d5e:	211010ef          	jal	576e <exit>
    printf("%s: fork failed\n", s);
    3d62:	85e2                	mv	a1,s8
    3d64:	00003517          	auipc	a0,0x3
    3d68:	90450513          	addi	a0,a0,-1788 # 6668 <malloc+0x9c0>
    3d6c:	681010ef          	jal	5bec <printf>
    exit(1);
    3d70:	4505                	li	a0,1
    3d72:	1fd010ef          	jal	576e <exit>
      exit(0);
    3d76:	4501                	li	a0,0
    3d78:	1f7010ef          	jal	576e <exit>
  wait(&xstatus);
    3d7c:	fac40513          	addi	a0,s0,-84
    3d80:	1f7010ef          	jal	5776 <wait>
  if (xstatus != 0)
    3d84:	fac42783          	lw	a5,-84(s0)
    3d88:	ef89                	bnez	a5,3da2 <sbrkfail+0x18e>
}
    3d8a:	60aa                	ld	ra,136(sp)
    3d8c:	640a                	ld	s0,128(sp)
    3d8e:	74e6                	ld	s1,120(sp)
    3d90:	7946                	ld	s2,112(sp)
    3d92:	79a6                	ld	s3,104(sp)
    3d94:	7a06                	ld	s4,96(sp)
    3d96:	6ae6                	ld	s5,88(sp)
    3d98:	6b46                	ld	s6,80(sp)
    3d9a:	6ba6                	ld	s7,72(sp)
    3d9c:	6c06                	ld	s8,64(sp)
    3d9e:	6149                	addi	sp,sp,144
    3da0:	8082                	ret
    exit(1);
    3da2:	4505                	li	a0,1
    3da4:	1cb010ef          	jal	576e <exit>

0000000000003da8 <mem>:
{
    3da8:	7139                	addi	sp,sp,-64
    3daa:	fc06                	sd	ra,56(sp)
    3dac:	f822                	sd	s0,48(sp)
    3dae:	f426                	sd	s1,40(sp)
    3db0:	f04a                	sd	s2,32(sp)
    3db2:	ec4e                	sd	s3,24(sp)
    3db4:	0080                	addi	s0,sp,64
    3db6:	89aa                	mv	s3,a0
  if ((pid = fork()) == 0) {
    3db8:	1af010ef          	jal	5766 <fork>
    m1 = 0;
    3dbc:	4481                	li	s1,0
    while ((m2 = malloc(10001)) != 0) {
    3dbe:	6909                	lui	s2,0x2
    3dc0:	71190913          	addi	s2,s2,1809 # 2711 <fourteen+0xf1>
  if ((pid = fork()) == 0) {
    3dc4:	cd11                	beqz	a0,3de0 <mem+0x38>
    wait(&xstatus);
    3dc6:	fcc40513          	addi	a0,s0,-52
    3dca:	1ad010ef          	jal	5776 <wait>
    if (xstatus == -1) {
    3dce:	fcc42503          	lw	a0,-52(s0)
    3dd2:	57fd                	li	a5,-1
    3dd4:	04f50363          	beq	a0,a5,3e1a <mem+0x72>
    exit(xstatus);
    3dd8:	197010ef          	jal	576e <exit>
      *(char **)m2 = m1;
    3ddc:	e104                	sd	s1,0(a0)
      m1 = m2;
    3dde:	84aa                	mv	s1,a0
    while ((m2 = malloc(10001)) != 0) {
    3de0:	854a                	mv	a0,s2
    3de2:	6c7010ef          	jal	5ca8 <malloc>
    3de6:	f97d                	bnez	a0,3ddc <mem+0x34>
    while (m1) {
    3de8:	c491                	beqz	s1,3df4 <mem+0x4c>
      m2 = *(char **)m1;
    3dea:	8526                	mv	a0,s1
    3dec:	6084                	ld	s1,0(s1)
      free(m1);
    3dee:	631010ef          	jal	5c1e <free>
    while (m1) {
    3df2:	fce5                	bnez	s1,3dea <mem+0x42>
    m1 = malloc(1024 * 20);
    3df4:	6515                	lui	a0,0x5
    3df6:	6b3010ef          	jal	5ca8 <malloc>
    if (m1 == 0) {
    3dfa:	c511                	beqz	a0,3e06 <mem+0x5e>
    free(m1);
    3dfc:	623010ef          	jal	5c1e <free>
    exit(0);
    3e00:	4501                	li	a0,0
    3e02:	16d010ef          	jal	576e <exit>
      printf("%s: couldn't allocate mem?!!\n", s);
    3e06:	85ce                	mv	a1,s3
    3e08:	00004517          	auipc	a0,0x4
    3e0c:	c8850513          	addi	a0,a0,-888 # 7a90 <malloc+0x1de8>
    3e10:	5dd010ef          	jal	5bec <printf>
      exit(1);
    3e14:	4505                	li	a0,1
    3e16:	159010ef          	jal	576e <exit>
      exit(0);
    3e1a:	4501                	li	a0,0
    3e1c:	153010ef          	jal	576e <exit>

0000000000003e20 <sharedfd>:
{
    3e20:	7159                	addi	sp,sp,-112
    3e22:	f486                	sd	ra,104(sp)
    3e24:	f0a2                	sd	s0,96(sp)
    3e26:	eca6                	sd	s1,88(sp)
    3e28:	f85a                	sd	s6,48(sp)
    3e2a:	1880                	addi	s0,sp,112
    3e2c:	84aa                	mv	s1,a0
    3e2e:	8b2a                	mv	s6,a0
  unlink("sharedfd");
    3e30:	00004517          	auipc	a0,0x4
    3e34:	c8050513          	addi	a0,a0,-896 # 7ab0 <malloc+0x1e08>
    3e38:	187010ef          	jal	57be <unlink>
  fd = open("sharedfd", O_CREATE | O_RDWR);
    3e3c:	20200593          	li	a1,514
    3e40:	00004517          	auipc	a0,0x4
    3e44:	c7050513          	addi	a0,a0,-912 # 7ab0 <malloc+0x1e08>
    3e48:	167010ef          	jal	57ae <open>
  if (fd < 0) {
    3e4c:	04054863          	bltz	a0,3e9c <sharedfd+0x7c>
    3e50:	e8ca                	sd	s2,80(sp)
    3e52:	e4ce                	sd	s3,72(sp)
    3e54:	e0d2                	sd	s4,64(sp)
    3e56:	fc56                	sd	s5,56(sp)
    3e58:	89aa                	mv	s3,a0
  pid = fork();
    3e5a:	10d010ef          	jal	5766 <fork>
    3e5e:	8aaa                	mv	s5,a0
  memset(buf, pid == 0 ? 'c' : 'p', sizeof(buf));
    3e60:	07000593          	li	a1,112
    3e64:	e119                	bnez	a0,3e6a <sharedfd+0x4a>
    3e66:	06300593          	li	a1,99
    3e6a:	4629                	li	a2,10
    3e6c:	fa040513          	addi	a0,s0,-96
    3e70:	6d4010ef          	jal	5544 <memset>
    3e74:	3e800493          	li	s1,1000
    if (write(fd, buf, sizeof(buf)) != sizeof(buf)) {
    3e78:	fa040a13          	addi	s4,s0,-96
    3e7c:	4929                	li	s2,10
    3e7e:	864a                	mv	a2,s2
    3e80:	85d2                	mv	a1,s4
    3e82:	854e                	mv	a0,s3
    3e84:	10b010ef          	jal	578e <write>
    3e88:	03251963          	bne	a0,s2,3eba <sharedfd+0x9a>
  for (i = 0; i < N; i++) {
    3e8c:	34fd                	addiw	s1,s1,-1
    3e8e:	f8e5                	bnez	s1,3e7e <sharedfd+0x5e>
  if (pid == 0) {
    3e90:	040a9063          	bnez	s5,3ed0 <sharedfd+0xb0>
    3e94:	f45e                	sd	s7,40(sp)
    exit(0);
    3e96:	4501                	li	a0,0
    3e98:	0d7010ef          	jal	576e <exit>
    3e9c:	e8ca                	sd	s2,80(sp)
    3e9e:	e4ce                	sd	s3,72(sp)
    3ea0:	e0d2                	sd	s4,64(sp)
    3ea2:	fc56                	sd	s5,56(sp)
    3ea4:	f45e                	sd	s7,40(sp)
    printf("%s: cannot open sharedfd for writing", s);
    3ea6:	85a6                	mv	a1,s1
    3ea8:	00004517          	auipc	a0,0x4
    3eac:	c1850513          	addi	a0,a0,-1000 # 7ac0 <malloc+0x1e18>
    3eb0:	53d010ef          	jal	5bec <printf>
    exit(1);
    3eb4:	4505                	li	a0,1
    3eb6:	0b9010ef          	jal	576e <exit>
    3eba:	f45e                	sd	s7,40(sp)
      printf("%s: write sharedfd failed\n", s);
    3ebc:	85da                	mv	a1,s6
    3ebe:	00004517          	auipc	a0,0x4
    3ec2:	c2a50513          	addi	a0,a0,-982 # 7ae8 <malloc+0x1e40>
    3ec6:	527010ef          	jal	5bec <printf>
      exit(1);
    3eca:	4505                	li	a0,1
    3ecc:	0a3010ef          	jal	576e <exit>
    wait(&xstatus);
    3ed0:	f9c40513          	addi	a0,s0,-100
    3ed4:	0a3010ef          	jal	5776 <wait>
    if (xstatus != 0)
    3ed8:	f9c42a03          	lw	s4,-100(s0)
    3edc:	000a0663          	beqz	s4,3ee8 <sharedfd+0xc8>
    3ee0:	f45e                	sd	s7,40(sp)
      exit(xstatus);
    3ee2:	8552                	mv	a0,s4
    3ee4:	08b010ef          	jal	576e <exit>
    3ee8:	f45e                	sd	s7,40(sp)
  close(fd);
    3eea:	854e                	mv	a0,s3
    3eec:	0ab010ef          	jal	5796 <close>
  fd = open("sharedfd", 0);
    3ef0:	4581                	li	a1,0
    3ef2:	00004517          	auipc	a0,0x4
    3ef6:	bbe50513          	addi	a0,a0,-1090 # 7ab0 <malloc+0x1e08>
    3efa:	0b5010ef          	jal	57ae <open>
    3efe:	8baa                	mv	s7,a0
  nc = np = 0;
    3f00:	89d2                	mv	s3,s4
  if (fd < 0) {
    3f02:	02054363          	bltz	a0,3f28 <sharedfd+0x108>
    3f06:	faa40913          	addi	s2,s0,-86
      if (buf[i] == 'c')
    3f0a:	06300493          	li	s1,99
      if (buf[i] == 'p')
    3f0e:	07000a93          	li	s5,112
  while ((n = read(fd, buf, sizeof(buf))) > 0) {
    3f12:	4629                	li	a2,10
    3f14:	fa040593          	addi	a1,s0,-96
    3f18:	855e                	mv	a0,s7
    3f1a:	06d010ef          	jal	5786 <read>
    3f1e:	02a05b63          	blez	a0,3f54 <sharedfd+0x134>
    3f22:	fa040793          	addi	a5,s0,-96
    3f26:	a839                	j	3f44 <sharedfd+0x124>
    printf("%s: cannot open sharedfd for reading\n", s);
    3f28:	85da                	mv	a1,s6
    3f2a:	00004517          	auipc	a0,0x4
    3f2e:	bde50513          	addi	a0,a0,-1058 # 7b08 <malloc+0x1e60>
    3f32:	4bb010ef          	jal	5bec <printf>
    exit(1);
    3f36:	4505                	li	a0,1
    3f38:	037010ef          	jal	576e <exit>
        nc++;
    3f3c:	2a05                	addiw	s4,s4,1
    for (i = 0; i < sizeof(buf); i++) {
    3f3e:	0785                	addi	a5,a5,1
    3f40:	fd2789e3          	beq	a5,s2,3f12 <sharedfd+0xf2>
      if (buf[i] == 'c')
    3f44:	0007c703          	lbu	a4,0(a5)
    3f48:	fe970ae3          	beq	a4,s1,3f3c <sharedfd+0x11c>
      if (buf[i] == 'p')
    3f4c:	ff5719e3          	bne	a4,s5,3f3e <sharedfd+0x11e>
        np++;
    3f50:	2985                	addiw	s3,s3,1
    3f52:	b7f5                	j	3f3e <sharedfd+0x11e>
  close(fd);
    3f54:	855e                	mv	a0,s7
    3f56:	041010ef          	jal	5796 <close>
  unlink("sharedfd");
    3f5a:	00004517          	auipc	a0,0x4
    3f5e:	b5650513          	addi	a0,a0,-1194 # 7ab0 <malloc+0x1e08>
    3f62:	05d010ef          	jal	57be <unlink>
  if (nc == N * SZ && np == N * SZ) {
    3f66:	6789                	lui	a5,0x2
    3f68:	71078793          	addi	a5,a5,1808 # 2710 <fourteen+0xf0>
    3f6c:	00fa1763          	bne	s4,a5,3f7a <sharedfd+0x15a>
    3f70:	01499563          	bne	s3,s4,3f7a <sharedfd+0x15a>
    exit(0);
    3f74:	4501                	li	a0,0
    3f76:	7f8010ef          	jal	576e <exit>
    printf("%s: nc/np test fails\n", s);
    3f7a:	85da                	mv	a1,s6
    3f7c:	00004517          	auipc	a0,0x4
    3f80:	bb450513          	addi	a0,a0,-1100 # 7b30 <malloc+0x1e88>
    3f84:	469010ef          	jal	5bec <printf>
    exit(1);
    3f88:	4505                	li	a0,1
    3f8a:	7e4010ef          	jal	576e <exit>

0000000000003f8e <fourfiles>:
{
    3f8e:	7135                	addi	sp,sp,-160
    3f90:	ed06                	sd	ra,152(sp)
    3f92:	e922                	sd	s0,144(sp)
    3f94:	e526                	sd	s1,136(sp)
    3f96:	e14a                	sd	s2,128(sp)
    3f98:	fcce                	sd	s3,120(sp)
    3f9a:	f8d2                	sd	s4,112(sp)
    3f9c:	f4d6                	sd	s5,104(sp)
    3f9e:	f0da                	sd	s6,96(sp)
    3fa0:	ecde                	sd	s7,88(sp)
    3fa2:	e8e2                	sd	s8,80(sp)
    3fa4:	e4e6                	sd	s9,72(sp)
    3fa6:	e0ea                	sd	s10,64(sp)
    3fa8:	fc6e                	sd	s11,56(sp)
    3faa:	1100                	addi	s0,sp,160
    3fac:	8caa                	mv	s9,a0
  char *names[] = {"f0", "f1", "f2", "f3"};
    3fae:	00004797          	auipc	a5,0x4
    3fb2:	b9a78793          	addi	a5,a5,-1126 # 7b48 <malloc+0x1ea0>
    3fb6:	f6f43823          	sd	a5,-144(s0)
    3fba:	00004797          	auipc	a5,0x4
    3fbe:	b9678793          	addi	a5,a5,-1130 # 7b50 <malloc+0x1ea8>
    3fc2:	f6f43c23          	sd	a5,-136(s0)
    3fc6:	00004797          	auipc	a5,0x4
    3fca:	b9278793          	addi	a5,a5,-1134 # 7b58 <malloc+0x1eb0>
    3fce:	f8f43023          	sd	a5,-128(s0)
    3fd2:	00004797          	auipc	a5,0x4
    3fd6:	b8e78793          	addi	a5,a5,-1138 # 7b60 <malloc+0x1eb8>
    3fda:	f8f43423          	sd	a5,-120(s0)
  for (pi = 0; pi < NCHILD; pi++) {
    3fde:	f7040b93          	addi	s7,s0,-144
  char *names[] = {"f0", "f1", "f2", "f3"};
    3fe2:	895e                	mv	s2,s7
  for (pi = 0; pi < NCHILD; pi++) {
    3fe4:	4481                	li	s1,0
    3fe6:	4a11                	li	s4,4
    fname = names[pi];
    3fe8:	00093983          	ld	s3,0(s2)
    unlink(fname);
    3fec:	854e                	mv	a0,s3
    3fee:	7d0010ef          	jal	57be <unlink>
    pid = fork();
    3ff2:	774010ef          	jal	5766 <fork>
    if (pid < 0) {
    3ff6:	04054063          	bltz	a0,4036 <fourfiles+0xa8>
    if (pid == 0) {
    3ffa:	c921                	beqz	a0,404a <fourfiles+0xbc>
  for (pi = 0; pi < NCHILD; pi++) {
    3ffc:	2485                	addiw	s1,s1,1
    3ffe:	0921                	addi	s2,s2,8
    4000:	ff4494e3          	bne	s1,s4,3fe8 <fourfiles+0x5a>
    4004:	4491                	li	s1,4
    wait(&xstatus);
    4006:	f6c40913          	addi	s2,s0,-148
    400a:	854a                	mv	a0,s2
    400c:	76a010ef          	jal	5776 <wait>
    if (xstatus != 0)
    4010:	f6c42b03          	lw	s6,-148(s0)
    4014:	0a0b1463          	bnez	s6,40bc <fourfiles+0x12e>
  for (pi = 0; pi < NCHILD; pi++) {
    4018:	34fd                	addiw	s1,s1,-1
    401a:	f8e5                	bnez	s1,400a <fourfiles+0x7c>
    401c:	03000493          	li	s1,48
    while ((n = read(fd, buf, sizeof(buf))) > 0) {
    4020:	6a8d                	lui	s5,0x3
    4022:	00009a17          	auipc	s4,0x9
    4026:	cd6a0a13          	addi	s4,s4,-810 # ccf8 <buf>
    if (total != N * SZ) {
    402a:	6d05                	lui	s10,0x1
    402c:	770d0d13          	addi	s10,s10,1904 # 1770 <createdelete+0x20>
  for (i = 0; i < NCHILD; i++) {
    4030:	03400d93          	li	s11,52
    4034:	a86d                	j	40ee <fourfiles+0x160>
      printf("%s: fork failed\n", s);
    4036:	85e6                	mv	a1,s9
    4038:	00002517          	auipc	a0,0x2
    403c:	63050513          	addi	a0,a0,1584 # 6668 <malloc+0x9c0>
    4040:	3ad010ef          	jal	5bec <printf>
      exit(1);
    4044:	4505                	li	a0,1
    4046:	728010ef          	jal	576e <exit>
      fd = open(fname, O_CREATE | O_RDWR);
    404a:	20200593          	li	a1,514
    404e:	854e                	mv	a0,s3
    4050:	75e010ef          	jal	57ae <open>
    4054:	892a                	mv	s2,a0
      if (fd < 0) {
    4056:	04054063          	bltz	a0,4096 <fourfiles+0x108>
      memset(buf, '0' + pi, SZ);
    405a:	1f400613          	li	a2,500
    405e:	0304859b          	addiw	a1,s1,48
    4062:	00009517          	auipc	a0,0x9
    4066:	c9650513          	addi	a0,a0,-874 # ccf8 <buf>
    406a:	4da010ef          	jal	5544 <memset>
    406e:	44b1                	li	s1,12
        if ((n = write(fd, buf, SZ)) != SZ) {
    4070:	1f400993          	li	s3,500
    4074:	00009a17          	auipc	s4,0x9
    4078:	c84a0a13          	addi	s4,s4,-892 # ccf8 <buf>
    407c:	864e                	mv	a2,s3
    407e:	85d2                	mv	a1,s4
    4080:	854a                	mv	a0,s2
    4082:	70c010ef          	jal	578e <write>
    4086:	85aa                	mv	a1,a0
    4088:	03351163          	bne	a0,s3,40aa <fourfiles+0x11c>
      for (i = 0; i < N; i++) {
    408c:	34fd                	addiw	s1,s1,-1
    408e:	f4fd                	bnez	s1,407c <fourfiles+0xee>
      exit(0);
    4090:	4501                	li	a0,0
    4092:	6dc010ef          	jal	576e <exit>
        printf("%s: create failed\n", s);
    4096:	85e6                	mv	a1,s9
    4098:	00002517          	auipc	a0,0x2
    409c:	74050513          	addi	a0,a0,1856 # 67d8 <malloc+0xb30>
    40a0:	34d010ef          	jal	5bec <printf>
        exit(1);
    40a4:	4505                	li	a0,1
    40a6:	6c8010ef          	jal	576e <exit>
          printf("write failed %d\n", n);
    40aa:	00004517          	auipc	a0,0x4
    40ae:	abe50513          	addi	a0,a0,-1346 # 7b68 <malloc+0x1ec0>
    40b2:	33b010ef          	jal	5bec <printf>
          exit(1);
    40b6:	4505                	li	a0,1
    40b8:	6b6010ef          	jal	576e <exit>
      exit(xstatus);
    40bc:	855a                	mv	a0,s6
    40be:	6b0010ef          	jal	576e <exit>
          printf("%s: wrong char\n", s);
    40c2:	85e6                	mv	a1,s9
    40c4:	00004517          	auipc	a0,0x4
    40c8:	abc50513          	addi	a0,a0,-1348 # 7b80 <malloc+0x1ed8>
    40cc:	321010ef          	jal	5bec <printf>
          exit(1);
    40d0:	4505                	li	a0,1
    40d2:	69c010ef          	jal	576e <exit>
    close(fd);
    40d6:	854e                	mv	a0,s3
    40d8:	6be010ef          	jal	5796 <close>
    if (total != N * SZ) {
    40dc:	05a91863          	bne	s2,s10,412c <fourfiles+0x19e>
    unlink(fname);
    40e0:	8562                	mv	a0,s8
    40e2:	6dc010ef          	jal	57be <unlink>
  for (i = 0; i < NCHILD; i++) {
    40e6:	0ba1                	addi	s7,s7,8
    40e8:	2485                	addiw	s1,s1,1
    40ea:	05b48b63          	beq	s1,s11,4140 <fourfiles+0x1b2>
    fname = names[i];
    40ee:	000bbc03          	ld	s8,0(s7)
    fd = open(fname, 0);
    40f2:	4581                	li	a1,0
    40f4:	8562                	mv	a0,s8
    40f6:	6b8010ef          	jal	57ae <open>
    40fa:	89aa                	mv	s3,a0
    total = 0;
    40fc:	895a                	mv	s2,s6
    while ((n = read(fd, buf, sizeof(buf))) > 0) {
    40fe:	8656                	mv	a2,s5
    4100:	85d2                	mv	a1,s4
    4102:	854e                	mv	a0,s3
    4104:	682010ef          	jal	5786 <read>
    4108:	fca057e3          	blez	a0,40d6 <fourfiles+0x148>
    410c:	00009797          	auipc	a5,0x9
    4110:	bec78793          	addi	a5,a5,-1044 # ccf8 <buf>
    4114:	00f506b3          	add	a3,a0,a5
        if (buf[j] != '0' + i) {
    4118:	0007c703          	lbu	a4,0(a5)
    411c:	fa9713e3          	bne	a4,s1,40c2 <fourfiles+0x134>
      for (j = 0; j < n; j++) {
    4120:	0785                	addi	a5,a5,1
    4122:	fed79be3          	bne	a5,a3,4118 <fourfiles+0x18a>
      total += n;
    4126:	00a9093b          	addw	s2,s2,a0
    412a:	bfd1                	j	40fe <fourfiles+0x170>
      printf("wrong length %d\n", total);
    412c:	85ca                	mv	a1,s2
    412e:	00004517          	auipc	a0,0x4
    4132:	a6250513          	addi	a0,a0,-1438 # 7b90 <malloc+0x1ee8>
    4136:	2b7010ef          	jal	5bec <printf>
      exit(1);
    413a:	4505                	li	a0,1
    413c:	632010ef          	jal	576e <exit>
}
    4140:	60ea                	ld	ra,152(sp)
    4142:	644a                	ld	s0,144(sp)
    4144:	64aa                	ld	s1,136(sp)
    4146:	690a                	ld	s2,128(sp)
    4148:	79e6                	ld	s3,120(sp)
    414a:	7a46                	ld	s4,112(sp)
    414c:	7aa6                	ld	s5,104(sp)
    414e:	7b06                	ld	s6,96(sp)
    4150:	6be6                	ld	s7,88(sp)
    4152:	6c46                	ld	s8,80(sp)
    4154:	6ca6                	ld	s9,72(sp)
    4156:	6d06                	ld	s10,64(sp)
    4158:	7de2                	ld	s11,56(sp)
    415a:	610d                	addi	sp,sp,160
    415c:	8082                	ret

000000000000415e <concreate>:
{
    415e:	7171                	addi	sp,sp,-176
    4160:	f506                	sd	ra,168(sp)
    4162:	f122                	sd	s0,160(sp)
    4164:	ed26                	sd	s1,152(sp)
    4166:	e94a                	sd	s2,144(sp)
    4168:	e54e                	sd	s3,136(sp)
    416a:	e152                	sd	s4,128(sp)
    416c:	fcd6                	sd	s5,120(sp)
    416e:	f8da                	sd	s6,112(sp)
    4170:	f4de                	sd	s7,104(sp)
    4172:	f0e2                	sd	s8,96(sp)
    4174:	ece6                	sd	s9,88(sp)
    4176:	e8ea                	sd	s10,80(sp)
    4178:	1900                	addi	s0,sp,176
    417a:	8d2a                	mv	s10,a0
  file[0] = 'C';
    417c:	04300793          	li	a5,67
    4180:	f8f40c23          	sb	a5,-104(s0)
  file[2] = '\0';
    4184:	f8040d23          	sb	zero,-102(s0)
  for (i = 0; i < N; i++) {
    4188:	4901                	li	s2,0
    unlink(file);
    418a:	f9840993          	addi	s3,s0,-104
    if (pid && (i % 3) == 1) {
    418e:	55555b37          	lui	s6,0x55555
    4192:	556b0b13          	addi	s6,s6,1366 # 55555556 <base+0x5554585e>
    4196:	4b85                	li	s7,1
      fd = open(file, O_CREATE | O_RDWR);
    4198:	20200c13          	li	s8,514
      link("C0", file);
    419c:	00004c97          	auipc	s9,0x4
    41a0:	a0cc8c93          	addi	s9,s9,-1524 # 7ba8 <malloc+0x1f00>
      wait(&xstatus);
    41a4:	f5c40a93          	addi	s5,s0,-164
  for (i = 0; i < N; i++) {
    41a8:	02800a13          	li	s4,40
    41ac:	a481                	j	43ec <concreate+0x28e>
      link("C0", file);
    41ae:	85ce                	mv	a1,s3
    41b0:	8566                	mv	a0,s9
    41b2:	61c010ef          	jal	57ce <link>
    if (pid == 0) {
    41b6:	a40d                	j	43d8 <concreate+0x27a>
    } else if (pid == 0 && (i % 5) == 1) {
    41b8:	666667b7          	lui	a5,0x66666
    41bc:	66778793          	addi	a5,a5,1639 # 66666667 <base+0x6665696f>
    41c0:	02f907b3          	mul	a5,s2,a5
    41c4:	9785                	srai	a5,a5,0x21
    41c6:	41f9571b          	sraiw	a4,s2,0x1f
    41ca:	9f99                	subw	a5,a5,a4
    41cc:	0027971b          	slliw	a4,a5,0x2
    41d0:	9fb9                	addw	a5,a5,a4
    41d2:	40f9093b          	subw	s2,s2,a5
    41d6:	4785                	li	a5,1
    41d8:	02f90563          	beq	s2,a5,4202 <concreate+0xa4>
      fd = open(file, O_CREATE | O_RDWR);
    41dc:	20200593          	li	a1,514
    41e0:	f9840513          	addi	a0,s0,-104
    41e4:	5ca010ef          	jal	57ae <open>
      if (fd < 0) {
    41e8:	1e055363          	bgez	a0,43ce <concreate+0x270>
        printf("concreate create %s failed\n", file);
    41ec:	f9840593          	addi	a1,s0,-104
    41f0:	00004517          	auipc	a0,0x4
    41f4:	9c050513          	addi	a0,a0,-1600 # 7bb0 <malloc+0x1f08>
    41f8:	1f5010ef          	jal	5bec <printf>
        exit(1);
    41fc:	4505                	li	a0,1
    41fe:	570010ef          	jal	576e <exit>
      link("C0", file);
    4202:	f9840593          	addi	a1,s0,-104
    4206:	00004517          	auipc	a0,0x4
    420a:	9a250513          	addi	a0,a0,-1630 # 7ba8 <malloc+0x1f00>
    420e:	5c0010ef          	jal	57ce <link>
      exit(0);
    4212:	4501                	li	a0,0
    4214:	55a010ef          	jal	576e <exit>
        exit(1);
    4218:	4505                	li	a0,1
    421a:	554010ef          	jal	576e <exit>
  memset(fa, 0, sizeof(fa));
    421e:	02800613          	li	a2,40
    4222:	4581                	li	a1,0
    4224:	f7040513          	addi	a0,s0,-144
    4228:	31c010ef          	jal	5544 <memset>
  fd = open(".", 0);
    422c:	4581                	li	a1,0
    422e:	00002517          	auipc	a0,0x2
    4232:	29250513          	addi	a0,a0,658 # 64c0 <malloc+0x818>
    4236:	578010ef          	jal	57ae <open>
    423a:	892a                	mv	s2,a0
  n = 0;
    423c:	8b26                	mv	s6,s1
  while (read(fd, &de, sizeof(de)) > 0) {
    423e:	f6040a13          	addi	s4,s0,-160
    4242:	49c1                	li	s3,16
    if (de.name[0] == 'C' && de.name[2] == '\0') {
    4244:	04300a93          	li	s5,67
      if (i < 0 || i >= sizeof(fa)) {
    4248:	02700b93          	li	s7,39
      fa[i] = 1;
    424c:	4c05                	li	s8,1
  while (read(fd, &de, sizeof(de)) > 0) {
    424e:	864e                	mv	a2,s3
    4250:	85d2                	mv	a1,s4
    4252:	854a                	mv	a0,s2
    4254:	532010ef          	jal	5786 <read>
    4258:	06a05763          	blez	a0,42c6 <concreate+0x168>
    if (de.inum == 0)
    425c:	f6045783          	lhu	a5,-160(s0)
    4260:	d7fd                	beqz	a5,424e <concreate+0xf0>
    if (de.name[0] == 'C' && de.name[2] == '\0') {
    4262:	f6244783          	lbu	a5,-158(s0)
    4266:	ff5794e3          	bne	a5,s5,424e <concreate+0xf0>
    426a:	f6444783          	lbu	a5,-156(s0)
    426e:	f3e5                	bnez	a5,424e <concreate+0xf0>
      i = de.name[1] - '0';
    4270:	f6344783          	lbu	a5,-157(s0)
    4274:	fd07879b          	addiw	a5,a5,-48
      if (i < 0 || i >= sizeof(fa)) {
    4278:	00fbef63          	bltu	s7,a5,4296 <concreate+0x138>
      if (fa[i]) {
    427c:	fa040713          	addi	a4,s0,-96
    4280:	973e                	add	a4,a4,a5
    4282:	fd074703          	lbu	a4,-48(a4)
    4286:	e705                	bnez	a4,42ae <concreate+0x150>
      fa[i] = 1;
    4288:	fa040713          	addi	a4,s0,-96
    428c:	97ba                	add	a5,a5,a4
    428e:	fd878823          	sb	s8,-48(a5)
      n++;
    4292:	2b05                	addiw	s6,s6,1
    4294:	bf6d                	j	424e <concreate+0xf0>
        printf("%s: concreate weird file %s\n", s, de.name);
    4296:	f6240613          	addi	a2,s0,-158
    429a:	85ea                	mv	a1,s10
    429c:	00004517          	auipc	a0,0x4
    42a0:	93450513          	addi	a0,a0,-1740 # 7bd0 <malloc+0x1f28>
    42a4:	149010ef          	jal	5bec <printf>
        exit(1);
    42a8:	4505                	li	a0,1
    42aa:	4c4010ef          	jal	576e <exit>
        printf("%s: concreate duplicate file %s\n", s, de.name);
    42ae:	f6240613          	addi	a2,s0,-158
    42b2:	85ea                	mv	a1,s10
    42b4:	00004517          	auipc	a0,0x4
    42b8:	93c50513          	addi	a0,a0,-1732 # 7bf0 <malloc+0x1f48>
    42bc:	131010ef          	jal	5bec <printf>
        exit(1);
    42c0:	4505                	li	a0,1
    42c2:	4ac010ef          	jal	576e <exit>
  close(fd);
    42c6:	854a                	mv	a0,s2
    42c8:	4ce010ef          	jal	5796 <close>
  if (n != N) {
    42cc:	02800793          	li	a5,40
    42d0:	00fb1a63          	bne	s6,a5,42e4 <concreate+0x186>
    if (((i % 3) == 0 && pid == 0) || ((i % 3) == 1 && pid != 0)) {
    42d4:	55555a37          	lui	s4,0x55555
    42d8:	556a0a13          	addi	s4,s4,1366 # 55555556 <base+0x5554585e>
      close(open(file, 0));
    42dc:	f9840993          	addi	s3,s0,-104
  for (i = 0; i < N; i++) {
    42e0:	8ada                	mv	s5,s6
    42e2:	a049                	j	4364 <concreate+0x206>
    printf("%s: concreate not enough files in directory listing\n", s);
    42e4:	85ea                	mv	a1,s10
    42e6:	00004517          	auipc	a0,0x4
    42ea:	93250513          	addi	a0,a0,-1742 # 7c18 <malloc+0x1f70>
    42ee:	0ff010ef          	jal	5bec <printf>
    exit(1);
    42f2:	4505                	li	a0,1
    42f4:	47a010ef          	jal	576e <exit>
      printf("%s: fork failed\n", s);
    42f8:	85ea                	mv	a1,s10
    42fa:	00002517          	auipc	a0,0x2
    42fe:	36e50513          	addi	a0,a0,878 # 6668 <malloc+0x9c0>
    4302:	0eb010ef          	jal	5bec <printf>
      exit(1);
    4306:	4505                	li	a0,1
    4308:	466010ef          	jal	576e <exit>
      close(open(file, 0));
    430c:	4581                	li	a1,0
    430e:	854e                	mv	a0,s3
    4310:	49e010ef          	jal	57ae <open>
    4314:	482010ef          	jal	5796 <close>
      close(open(file, 0));
    4318:	4581                	li	a1,0
    431a:	854e                	mv	a0,s3
    431c:	492010ef          	jal	57ae <open>
    4320:	476010ef          	jal	5796 <close>
      close(open(file, 0));
    4324:	4581                	li	a1,0
    4326:	854e                	mv	a0,s3
    4328:	486010ef          	jal	57ae <open>
    432c:	46a010ef          	jal	5796 <close>
      close(open(file, 0));
    4330:	4581                	li	a1,0
    4332:	854e                	mv	a0,s3
    4334:	47a010ef          	jal	57ae <open>
    4338:	45e010ef          	jal	5796 <close>
      close(open(file, 0));
    433c:	4581                	li	a1,0
    433e:	854e                	mv	a0,s3
    4340:	46e010ef          	jal	57ae <open>
    4344:	452010ef          	jal	5796 <close>
      close(open(file, 0));
    4348:	4581                	li	a1,0
    434a:	854e                	mv	a0,s3
    434c:	462010ef          	jal	57ae <open>
    4350:	446010ef          	jal	5796 <close>
    if (pid == 0)
    4354:	06090a63          	beqz	s2,43c8 <concreate+0x26a>
      wait(0);
    4358:	4501                	li	a0,0
    435a:	41c010ef          	jal	5776 <wait>
  for (i = 0; i < N; i++) {
    435e:	2485                	addiw	s1,s1,1
    4360:	0d548563          	beq	s1,s5,442a <concreate+0x2cc>
    file[1] = '0' + i;
    4364:	0304879b          	addiw	a5,s1,48
    4368:	f8f40ca3          	sb	a5,-103(s0)
    pid = fork();
    436c:	3fa010ef          	jal	5766 <fork>
    4370:	892a                	mv	s2,a0
    if (pid < 0) {
    4372:	f80543e3          	bltz	a0,42f8 <concreate+0x19a>
    if (((i % 3) == 0 && pid == 0) || ((i % 3) == 1 && pid != 0)) {
    4376:	03448733          	mul	a4,s1,s4
    437a:	9301                	srli	a4,a4,0x20
    437c:	41f4d79b          	sraiw	a5,s1,0x1f
    4380:	9f1d                	subw	a4,a4,a5
    4382:	0017179b          	slliw	a5,a4,0x1
    4386:	9fb9                	addw	a5,a5,a4
    4388:	40f487bb          	subw	a5,s1,a5
    438c:	00a7e733          	or	a4,a5,a0
    4390:	2701                	sext.w	a4,a4
    4392:	df2d                	beqz	a4,430c <concreate+0x1ae>
    4394:	00a03733          	snez	a4,a0
    4398:	17fd                	addi	a5,a5,-1
    439a:	0017b793          	seqz	a5,a5
    439e:	8ff9                	and	a5,a5,a4
    43a0:	f7b5                	bnez	a5,430c <concreate+0x1ae>
      unlink(file);
    43a2:	854e                	mv	a0,s3
    43a4:	41a010ef          	jal	57be <unlink>
      unlink(file);
    43a8:	854e                	mv	a0,s3
    43aa:	414010ef          	jal	57be <unlink>
      unlink(file);
    43ae:	854e                	mv	a0,s3
    43b0:	40e010ef          	jal	57be <unlink>
      unlink(file);
    43b4:	854e                	mv	a0,s3
    43b6:	408010ef          	jal	57be <unlink>
      unlink(file);
    43ba:	854e                	mv	a0,s3
    43bc:	402010ef          	jal	57be <unlink>
      unlink(file);
    43c0:	854e                	mv	a0,s3
    43c2:	3fc010ef          	jal	57be <unlink>
    43c6:	b779                	j	4354 <concreate+0x1f6>
      exit(0);
    43c8:	4501                	li	a0,0
    43ca:	3a4010ef          	jal	576e <exit>
      close(fd);
    43ce:	3c8010ef          	jal	5796 <close>
    if (pid == 0) {
    43d2:	b581                	j	4212 <concreate+0xb4>
      close(fd);
    43d4:	3c2010ef          	jal	5796 <close>
      wait(&xstatus);
    43d8:	8556                	mv	a0,s5
    43da:	39c010ef          	jal	5776 <wait>
      if (xstatus != 0)
    43de:	f5c42483          	lw	s1,-164(s0)
    43e2:	e2049be3          	bnez	s1,4218 <concreate+0xba>
  for (i = 0; i < N; i++) {
    43e6:	2905                	addiw	s2,s2,1
    43e8:	e3490be3          	beq	s2,s4,421e <concreate+0xc0>
    file[1] = '0' + i;
    43ec:	0309079b          	addiw	a5,s2,48
    43f0:	f8f40ca3          	sb	a5,-103(s0)
    unlink(file);
    43f4:	854e                	mv	a0,s3
    43f6:	3c8010ef          	jal	57be <unlink>
    pid = fork();
    43fa:	36c010ef          	jal	5766 <fork>
    if (pid && (i % 3) == 1) {
    43fe:	da050de3          	beqz	a0,41b8 <concreate+0x5a>
    4402:	036907b3          	mul	a5,s2,s6
    4406:	9381                	srli	a5,a5,0x20
    4408:	41f9571b          	sraiw	a4,s2,0x1f
    440c:	9f99                	subw	a5,a5,a4
    440e:	0017971b          	slliw	a4,a5,0x1
    4412:	9fb9                	addw	a5,a5,a4
    4414:	40f907bb          	subw	a5,s2,a5
    4418:	d9778be3          	beq	a5,s7,41ae <concreate+0x50>
      fd = open(file, O_CREATE | O_RDWR);
    441c:	85e2                	mv	a1,s8
    441e:	854e                	mv	a0,s3
    4420:	38e010ef          	jal	57ae <open>
      if (fd < 0) {
    4424:	fa0558e3          	bgez	a0,43d4 <concreate+0x276>
    4428:	b3d1                	j	41ec <concreate+0x8e>
}
    442a:	70aa                	ld	ra,168(sp)
    442c:	740a                	ld	s0,160(sp)
    442e:	64ea                	ld	s1,152(sp)
    4430:	694a                	ld	s2,144(sp)
    4432:	69aa                	ld	s3,136(sp)
    4434:	6a0a                	ld	s4,128(sp)
    4436:	7ae6                	ld	s5,120(sp)
    4438:	7b46                	ld	s6,112(sp)
    443a:	7ba6                	ld	s7,104(sp)
    443c:	7c06                	ld	s8,96(sp)
    443e:	6ce6                	ld	s9,88(sp)
    4440:	6d46                	ld	s10,80(sp)
    4442:	614d                	addi	sp,sp,176
    4444:	8082                	ret

0000000000004446 <bigfile>:
{
    4446:	7139                	addi	sp,sp,-64
    4448:	fc06                	sd	ra,56(sp)
    444a:	f822                	sd	s0,48(sp)
    444c:	f426                	sd	s1,40(sp)
    444e:	f04a                	sd	s2,32(sp)
    4450:	ec4e                	sd	s3,24(sp)
    4452:	e852                	sd	s4,16(sp)
    4454:	e456                	sd	s5,8(sp)
    4456:	e05a                	sd	s6,0(sp)
    4458:	0080                	addi	s0,sp,64
    445a:	8b2a                	mv	s6,a0
  unlink("bigfile.dat");
    445c:	00003517          	auipc	a0,0x3
    4460:	7f450513          	addi	a0,a0,2036 # 7c50 <malloc+0x1fa8>
    4464:	35a010ef          	jal	57be <unlink>
  fd = open("bigfile.dat", O_CREATE | O_RDWR);
    4468:	20200593          	li	a1,514
    446c:	00003517          	auipc	a0,0x3
    4470:	7e450513          	addi	a0,a0,2020 # 7c50 <malloc+0x1fa8>
    4474:	33a010ef          	jal	57ae <open>
  if (fd < 0) {
    4478:	08054a63          	bltz	a0,450c <bigfile+0xc6>
    447c:	8a2a                	mv	s4,a0
    447e:	4481                	li	s1,0
    memset(buf, i, SZ);
    4480:	25800913          	li	s2,600
    4484:	00009997          	auipc	s3,0x9
    4488:	87498993          	addi	s3,s3,-1932 # ccf8 <buf>
  for (i = 0; i < N; i++) {
    448c:	4ad1                	li	s5,20
    memset(buf, i, SZ);
    448e:	864a                	mv	a2,s2
    4490:	85a6                	mv	a1,s1
    4492:	854e                	mv	a0,s3
    4494:	0b0010ef          	jal	5544 <memset>
    if (write(fd, buf, SZ) != SZ) {
    4498:	864a                	mv	a2,s2
    449a:	85ce                	mv	a1,s3
    449c:	8552                	mv	a0,s4
    449e:	2f0010ef          	jal	578e <write>
    44a2:	07251f63          	bne	a0,s2,4520 <bigfile+0xda>
  for (i = 0; i < N; i++) {
    44a6:	2485                	addiw	s1,s1,1
    44a8:	ff5493e3          	bne	s1,s5,448e <bigfile+0x48>
  close(fd);
    44ac:	8552                	mv	a0,s4
    44ae:	2e8010ef          	jal	5796 <close>
  fd = open("bigfile.dat", 0);
    44b2:	4581                	li	a1,0
    44b4:	00003517          	auipc	a0,0x3
    44b8:	79c50513          	addi	a0,a0,1948 # 7c50 <malloc+0x1fa8>
    44bc:	2f2010ef          	jal	57ae <open>
    44c0:	8aaa                	mv	s5,a0
  total = 0;
    44c2:	4a01                	li	s4,0
  for (i = 0;; i++) {
    44c4:	4481                	li	s1,0
    cc = read(fd, buf, SZ / 2);
    44c6:	12c00993          	li	s3,300
    44ca:	00009917          	auipc	s2,0x9
    44ce:	82e90913          	addi	s2,s2,-2002 # ccf8 <buf>
  if (fd < 0) {
    44d2:	06054163          	bltz	a0,4534 <bigfile+0xee>
    cc = read(fd, buf, SZ / 2);
    44d6:	864e                	mv	a2,s3
    44d8:	85ca                	mv	a1,s2
    44da:	8556                	mv	a0,s5
    44dc:	2aa010ef          	jal	5786 <read>
    if (cc < 0) {
    44e0:	06054463          	bltz	a0,4548 <bigfile+0x102>
    if (cc == 0)
    44e4:	c145                	beqz	a0,4584 <bigfile+0x13e>
    if (cc != SZ / 2) {
    44e6:	07351b63          	bne	a0,s3,455c <bigfile+0x116>
    if (buf[0] != i / 2 || buf[SZ / 2 - 1] != i / 2) {
    44ea:	01f4d79b          	srliw	a5,s1,0x1f
    44ee:	9fa5                	addw	a5,a5,s1
    44f0:	4017d79b          	sraiw	a5,a5,0x1
    44f4:	00094703          	lbu	a4,0(s2)
    44f8:	06f71c63          	bne	a4,a5,4570 <bigfile+0x12a>
    44fc:	12b94703          	lbu	a4,299(s2)
    4500:	06f71863          	bne	a4,a5,4570 <bigfile+0x12a>
    total += cc;
    4504:	12ca0a1b          	addiw	s4,s4,300
  for (i = 0;; i++) {
    4508:	2485                	addiw	s1,s1,1
    cc = read(fd, buf, SZ / 2);
    450a:	b7f1                	j	44d6 <bigfile+0x90>
    printf("%s: cannot create bigfile", s);
    450c:	85da                	mv	a1,s6
    450e:	00003517          	auipc	a0,0x3
    4512:	75250513          	addi	a0,a0,1874 # 7c60 <malloc+0x1fb8>
    4516:	6d6010ef          	jal	5bec <printf>
    exit(1);
    451a:	4505                	li	a0,1
    451c:	252010ef          	jal	576e <exit>
      printf("%s: write bigfile failed\n", s);
    4520:	85da                	mv	a1,s6
    4522:	00003517          	auipc	a0,0x3
    4526:	75e50513          	addi	a0,a0,1886 # 7c80 <malloc+0x1fd8>
    452a:	6c2010ef          	jal	5bec <printf>
      exit(1);
    452e:	4505                	li	a0,1
    4530:	23e010ef          	jal	576e <exit>
    printf("%s: cannot open bigfile\n", s);
    4534:	85da                	mv	a1,s6
    4536:	00003517          	auipc	a0,0x3
    453a:	76a50513          	addi	a0,a0,1898 # 7ca0 <malloc+0x1ff8>
    453e:	6ae010ef          	jal	5bec <printf>
    exit(1);
    4542:	4505                	li	a0,1
    4544:	22a010ef          	jal	576e <exit>
      printf("%s: read bigfile failed\n", s);
    4548:	85da                	mv	a1,s6
    454a:	00003517          	auipc	a0,0x3
    454e:	77650513          	addi	a0,a0,1910 # 7cc0 <malloc+0x2018>
    4552:	69a010ef          	jal	5bec <printf>
      exit(1);
    4556:	4505                	li	a0,1
    4558:	216010ef          	jal	576e <exit>
      printf("%s: short read bigfile\n", s);
    455c:	85da                	mv	a1,s6
    455e:	00003517          	auipc	a0,0x3
    4562:	78250513          	addi	a0,a0,1922 # 7ce0 <malloc+0x2038>
    4566:	686010ef          	jal	5bec <printf>
      exit(1);
    456a:	4505                	li	a0,1
    456c:	202010ef          	jal	576e <exit>
      printf("%s: read bigfile wrong data\n", s);
    4570:	85da                	mv	a1,s6
    4572:	00003517          	auipc	a0,0x3
    4576:	78650513          	addi	a0,a0,1926 # 7cf8 <malloc+0x2050>
    457a:	672010ef          	jal	5bec <printf>
      exit(1);
    457e:	4505                	li	a0,1
    4580:	1ee010ef          	jal	576e <exit>
  close(fd);
    4584:	8556                	mv	a0,s5
    4586:	210010ef          	jal	5796 <close>
  if (total != N * SZ) {
    458a:	678d                	lui	a5,0x3
    458c:	ee078793          	addi	a5,a5,-288 # 2ee0 <subdir+0x35a>
    4590:	02fa1263          	bne	s4,a5,45b4 <bigfile+0x16e>
  unlink("bigfile.dat");
    4594:	00003517          	auipc	a0,0x3
    4598:	6bc50513          	addi	a0,a0,1724 # 7c50 <malloc+0x1fa8>
    459c:	222010ef          	jal	57be <unlink>
}
    45a0:	70e2                	ld	ra,56(sp)
    45a2:	7442                	ld	s0,48(sp)
    45a4:	74a2                	ld	s1,40(sp)
    45a6:	7902                	ld	s2,32(sp)
    45a8:	69e2                	ld	s3,24(sp)
    45aa:	6a42                	ld	s4,16(sp)
    45ac:	6aa2                	ld	s5,8(sp)
    45ae:	6b02                	ld	s6,0(sp)
    45b0:	6121                	addi	sp,sp,64
    45b2:	8082                	ret
    printf("%s: read bigfile wrong total\n", s);
    45b4:	85da                	mv	a1,s6
    45b6:	00003517          	auipc	a0,0x3
    45ba:	76250513          	addi	a0,a0,1890 # 7d18 <malloc+0x2070>
    45be:	62e010ef          	jal	5bec <printf>
    exit(1);
    45c2:	4505                	li	a0,1
    45c4:	1aa010ef          	jal	576e <exit>

00000000000045c8 <bigargtest>:
{
    45c8:	7121                	addi	sp,sp,-448
    45ca:	ff06                	sd	ra,440(sp)
    45cc:	fb22                	sd	s0,432(sp)
    45ce:	f726                	sd	s1,424(sp)
    45d0:	0380                	addi	s0,sp,448
    45d2:	84aa                	mv	s1,a0
  unlink("bigarg-ok");
    45d4:	00003517          	auipc	a0,0x3
    45d8:	76450513          	addi	a0,a0,1892 # 7d38 <malloc+0x2090>
    45dc:	1e2010ef          	jal	57be <unlink>
  pid = fork();
    45e0:	186010ef          	jal	5766 <fork>
  if (pid == 0) {
    45e4:	c915                	beqz	a0,4618 <bigargtest+0x50>
  } else if (pid < 0) {
    45e6:	08054c63          	bltz	a0,467e <bigargtest+0xb6>
  wait(&xstatus);
    45ea:	fdc40513          	addi	a0,s0,-36
    45ee:	188010ef          	jal	5776 <wait>
  if (xstatus != 0)
    45f2:	fdc42503          	lw	a0,-36(s0)
    45f6:	ed51                	bnez	a0,4692 <bigargtest+0xca>
  fd = open("bigarg-ok", 0);
    45f8:	4581                	li	a1,0
    45fa:	00003517          	auipc	a0,0x3
    45fe:	73e50513          	addi	a0,a0,1854 # 7d38 <malloc+0x2090>
    4602:	1ac010ef          	jal	57ae <open>
  if (fd < 0) {
    4606:	08054863          	bltz	a0,4696 <bigargtest+0xce>
  close(fd);
    460a:	18c010ef          	jal	5796 <close>
}
    460e:	70fa                	ld	ra,440(sp)
    4610:	745a                	ld	s0,432(sp)
    4612:	74ba                	ld	s1,424(sp)
    4614:	6139                	addi	sp,sp,448
    4616:	8082                	ret
    memset(big, ' ', sizeof(big));
    4618:	19000613          	li	a2,400
    461c:	02000593          	li	a1,32
    4620:	e4840513          	addi	a0,s0,-440
    4624:	721000ef          	jal	5544 <memset>
    big[sizeof(big) - 1] = '\0';
    4628:	fc040ba3          	sb	zero,-41(s0)
    for (i = 0; i < MAXARG - 1; i++)
    462c:	00005797          	auipc	a5,0x5
    4630:	eb478793          	addi	a5,a5,-332 # 94e0 <args.1>
    4634:	00005697          	auipc	a3,0x5
    4638:	fa468693          	addi	a3,a3,-92 # 95d8 <args.1+0xf8>
      args[i] = big;
    463c:	e4840713          	addi	a4,s0,-440
    4640:	e398                	sd	a4,0(a5)
    for (i = 0; i < MAXARG - 1; i++)
    4642:	07a1                	addi	a5,a5,8
    4644:	fed79ee3          	bne	a5,a3,4640 <bigargtest+0x78>
    args[MAXARG - 1] = 0;
    4648:	00005797          	auipc	a5,0x5
    464c:	f807b823          	sd	zero,-112(a5) # 95d8 <args.1+0xf8>
    exec("echo", args);
    4650:	00005597          	auipc	a1,0x5
    4654:	e9058593          	addi	a1,a1,-368 # 94e0 <args.1>
    4658:	00001517          	auipc	a0,0x1
    465c:	78050513          	addi	a0,a0,1920 # 5dd8 <malloc+0x130>
    4660:	146010ef          	jal	57a6 <exec>
    fd = open("bigarg-ok", O_CREATE);
    4664:	20000593          	li	a1,512
    4668:	00003517          	auipc	a0,0x3
    466c:	6d050513          	addi	a0,a0,1744 # 7d38 <malloc+0x2090>
    4670:	13e010ef          	jal	57ae <open>
    close(fd);
    4674:	122010ef          	jal	5796 <close>
    exit(0);
    4678:	4501                	li	a0,0
    467a:	0f4010ef          	jal	576e <exit>
    printf("%s: bigargtest: fork failed\n", s);
    467e:	85a6                	mv	a1,s1
    4680:	00003517          	auipc	a0,0x3
    4684:	6c850513          	addi	a0,a0,1736 # 7d48 <malloc+0x20a0>
    4688:	564010ef          	jal	5bec <printf>
    exit(1);
    468c:	4505                	li	a0,1
    468e:	0e0010ef          	jal	576e <exit>
    exit(xstatus);
    4692:	0dc010ef          	jal	576e <exit>
    printf("%s: bigarg test failed!\n", s);
    4696:	85a6                	mv	a1,s1
    4698:	00003517          	auipc	a0,0x3
    469c:	6d050513          	addi	a0,a0,1744 # 7d68 <malloc+0x20c0>
    46a0:	54c010ef          	jal	5bec <printf>
    exit(1);
    46a4:	4505                	li	a0,1
    46a6:	0c8010ef          	jal	576e <exit>

00000000000046aa <partial_write>:
{
    46aa:	bb010113          	addi	sp,sp,-1104
    46ae:	44113423          	sd	ra,1096(sp)
    46b2:	44813023          	sd	s0,1088(sp)
    46b6:	42913c23          	sd	s1,1080(sp)
    46ba:	43213823          	sd	s2,1072(sp)
    46be:	43313423          	sd	s3,1064(sp)
    46c2:	43413023          	sd	s4,1056(sp)
    46c6:	41513c23          	sd	s5,1048(sp)
    46ca:	45010413          	addi	s0,sp,1104
    46ce:	8aaa                	mv	s5,a0
  unlink("testfile");
    46d0:	00003517          	auipc	a0,0x3
    46d4:	6b850513          	addi	a0,a0,1720 # 7d88 <malloc+0x20e0>
    46d8:	0e6010ef          	jal	57be <unlink>
  int fd = open("testfile", O_CREATE | O_RDWR);
    46dc:	20200593          	li	a1,514
    46e0:	00003517          	auipc	a0,0x3
    46e4:	6a850513          	addi	a0,a0,1704 # 7d88 <malloc+0x20e0>
    46e8:	0c6010ef          	jal	57ae <open>
  if (fd < 0) {
    46ec:	14054f63          	bltz	a0,484a <partial_write+0x1a0>
    46f0:	84aa                	mv	s1,a0
  int cc = write(fd, "A", 1);
    46f2:	4605                	li	a2,1
    46f4:	00003597          	auipc	a1,0x3
    46f8:	6c458593          	addi	a1,a1,1732 # 7db8 <malloc+0x2110>
    46fc:	092010ef          	jal	578e <write>
  if (cc != 1) {
    4700:	4785                	li	a5,1
    4702:	14f51e63          	bne	a0,a5,485e <partial_write+0x1b4>
  close(fd);
    4706:	8526                	mv	a0,s1
    4708:	08e010ef          	jal	5796 <close>
  fd = open("testfile", O_RDWR);
    470c:	4589                	li	a1,2
    470e:	00003517          	auipc	a0,0x3
    4712:	67a50513          	addi	a0,a0,1658 # 7d88 <malloc+0x20e0>
    4716:	098010ef          	jal	57ae <open>
    471a:	84aa                	mv	s1,a0
  if (fd < 0) {
    471c:	14054b63          	bltz	a0,4872 <partial_write+0x1c8>
  char *p = sbrk(0);
    4720:	4501                	li	a0,0
    4722:	018010ef          	jal	573a <sbrk>
  sbrk(PGSIZE - ((uint64)p % PGSIZE));
    4726:	03451793          	slli	a5,a0,0x34
    472a:	93d1                	srli	a5,a5,0x34
    472c:	6505                	lui	a0,0x1
    472e:	9d1d                	subw	a0,a0,a5
    4730:	00a010ef          	jal	573a <sbrk>
  p = sbrk(0);
    4734:	4501                	li	a0,0
    4736:	004010ef          	jal	573a <sbrk>
  if ((uint64)p % PGSIZE != 0) {
    473a:	03451793          	slli	a5,a0,0x34
    473e:	14079463          	bnez	a5,4886 <partial_write+0x1dc>
  p[-1] = 'X';
    4742:	05800793          	li	a5,88
    4746:	fef50fa3          	sb	a5,-1(a0) # fff <bigdir+0x10b>
  cc = write(fd, p - 1, 2);
    474a:	4609                	li	a2,2
    474c:	fff50593          	addi	a1,a0,-1
    4750:	8526                	mv	a0,s1
    4752:	03c010ef          	jal	578e <write>
  if (cc != -1) {
    4756:	57fd                	li	a5,-1
    4758:	14f51163          	bne	a0,a5,489a <partial_write+0x1f0>
  close(fd);
    475c:	8526                	mv	a0,s1
    475e:	038010ef          	jal	5796 <close>
  fd = open("testfile", O_RDONLY);
    4762:	4581                	li	a1,0
    4764:	00003517          	auipc	a0,0x3
    4768:	62450513          	addi	a0,a0,1572 # 7d88 <malloc+0x20e0>
    476c:	042010ef          	jal	57ae <open>
    4770:	84aa                	mv	s1,a0
  if (fd < 0) {
    4772:	12054e63          	bltz	a0,48ae <partial_write+0x204>
  cc = read(fd, &b, 1);
    4776:	4605                	li	a2,1
    4778:	fbf40593          	addi	a1,s0,-65
    477c:	00a010ef          	jal	5786 <read>
  if (cc != 1) {
    4780:	4785                	li	a5,1
    4782:	14f51063          	bne	a0,a5,48c2 <partial_write+0x218>
  close(fd);
    4786:	8526                	mv	a0,s1
    4788:	00e010ef          	jal	5796 <close>
  if (b != 'X') {
    478c:	fbf44603          	lbu	a2,-65(s0)
    4790:	05800793          	li	a5,88
    4794:	14f61163          	bne	a2,a5,48d6 <partial_write+0x22c>
  fd = open("bigfile", O_CREATE | O_RDWR);
    4798:	20200593          	li	a1,514
    479c:	00003517          	auipc	a0,0x3
    47a0:	6ec50513          	addi	a0,a0,1772 # 7e88 <malloc+0x21e0>
    47a4:	00a010ef          	jal	57ae <open>
    47a8:	8a2a                	mv	s4,a0
    47aa:	04000913          	li	s2,64
    memset(buf, 0, sizeof(buf));
    47ae:	bb840993          	addi	s3,s0,-1096
    47b2:	40000493          	li	s1,1024
    47b6:	8626                	mv	a2,s1
    47b8:	4581                	li	a1,0
    47ba:	854e                	mv	a0,s3
    47bc:	589000ef          	jal	5544 <memset>
    cc = write(fd, buf, sizeof(buf));
    47c0:	8626                	mv	a2,s1
    47c2:	85ce                	mv	a1,s3
    47c4:	8552                	mv	a0,s4
    47c6:	7c9000ef          	jal	578e <write>
    if (cc != sizeof(buf)) {
    47ca:	12951063          	bne	a0,s1,48ea <partial_write+0x240>
  for (int i = 0; i < 64; i++) {
    47ce:	397d                	addiw	s2,s2,-1
    47d0:	fe0913e3          	bnez	s2,47b6 <partial_write+0x10c>
  close(fd);
    47d4:	8552                	mv	a0,s4
    47d6:	7c1000ef          	jal	5796 <close>
  unlink("bigfile");
    47da:	00003517          	auipc	a0,0x3
    47de:	6ae50513          	addi	a0,a0,1710 # 7e88 <malloc+0x21e0>
    47e2:	7dd000ef          	jal	57be <unlink>
  fd = open("testfile", O_RDONLY);
    47e6:	4581                	li	a1,0
    47e8:	00003517          	auipc	a0,0x3
    47ec:	5a050513          	addi	a0,a0,1440 # 7d88 <malloc+0x20e0>
    47f0:	7bf000ef          	jal	57ae <open>
    47f4:	84aa                	mv	s1,a0
  if (fd < 0) {
    47f6:	10054463          	bltz	a0,48fe <partial_write+0x254>
  cc = read(fd, &b, 1);
    47fa:	4605                	li	a2,1
    47fc:	fbf40593          	addi	a1,s0,-65
    4800:	787000ef          	jal	5786 <read>
  if (cc != 1) {
    4804:	4785                	li	a5,1
    4806:	10f51663          	bne	a0,a5,4912 <partial_write+0x268>
  close(fd);
    480a:	8526                	mv	a0,s1
    480c:	78b000ef          	jal	5796 <close>
  if (b != 'X') {
    4810:	fbf44603          	lbu	a2,-65(s0)
    4814:	05800793          	li	a5,88
    4818:	10f61763          	bne	a2,a5,4926 <partial_write+0x27c>
  unlink("testfile");
    481c:	00003517          	auipc	a0,0x3
    4820:	56c50513          	addi	a0,a0,1388 # 7d88 <malloc+0x20e0>
    4824:	79b000ef          	jal	57be <unlink>
}
    4828:	44813083          	ld	ra,1096(sp)
    482c:	44013403          	ld	s0,1088(sp)
    4830:	43813483          	ld	s1,1080(sp)
    4834:	43013903          	ld	s2,1072(sp)
    4838:	42813983          	ld	s3,1064(sp)
    483c:	42013a03          	ld	s4,1056(sp)
    4840:	41813a83          	ld	s5,1048(sp)
    4844:	45010113          	addi	sp,sp,1104
    4848:	8082                	ret
    printf("%s: cannot create testfile\n", s);
    484a:	85d6                	mv	a1,s5
    484c:	00003517          	auipc	a0,0x3
    4850:	54c50513          	addi	a0,a0,1356 # 7d98 <malloc+0x20f0>
    4854:	398010ef          	jal	5bec <printf>
    exit(1);
    4858:	4505                	li	a0,1
    485a:	715000ef          	jal	576e <exit>
    printf("%s: could not write A\n", s);
    485e:	85d6                	mv	a1,s5
    4860:	00003517          	auipc	a0,0x3
    4864:	56050513          	addi	a0,a0,1376 # 7dc0 <malloc+0x2118>
    4868:	384010ef          	jal	5bec <printf>
    exit(1);
    486c:	4505                	li	a0,1
    486e:	701000ef          	jal	576e <exit>
    printf("%s: cannot re-open testfile\n", s);
    4872:	85d6                	mv	a1,s5
    4874:	00003517          	auipc	a0,0x3
    4878:	56450513          	addi	a0,a0,1380 # 7dd8 <malloc+0x2130>
    487c:	370010ef          	jal	5bec <printf>
    exit(1);
    4880:	4505                	li	a0,1
    4882:	6ed000ef          	jal	576e <exit>
    printf("%s: sbrk did not align\n", s);
    4886:	85d6                	mv	a1,s5
    4888:	00003517          	auipc	a0,0x3
    488c:	57050513          	addi	a0,a0,1392 # 7df8 <malloc+0x2150>
    4890:	35c010ef          	jal	5bec <printf>
    exit(1);
    4894:	4505                	li	a0,1
    4896:	6d9000ef          	jal	576e <exit>
    printf("%s: write succeeded, should have failed\n", s);
    489a:	85d6                	mv	a1,s5
    489c:	00003517          	auipc	a0,0x3
    48a0:	57450513          	addi	a0,a0,1396 # 7e10 <malloc+0x2168>
    48a4:	348010ef          	jal	5bec <printf>
    exit(1);
    48a8:	4505                	li	a0,1
    48aa:	6c5000ef          	jal	576e <exit>
    printf("%s: cannot re-open testfile\n", s);
    48ae:	85d6                	mv	a1,s5
    48b0:	00003517          	auipc	a0,0x3
    48b4:	52850513          	addi	a0,a0,1320 # 7dd8 <malloc+0x2130>
    48b8:	334010ef          	jal	5bec <printf>
    exit(1);
    48bc:	4505                	li	a0,1
    48be:	6b1000ef          	jal	576e <exit>
    printf("%s: cannot read testfile\n", s);
    48c2:	85d6                	mv	a1,s5
    48c4:	00003517          	auipc	a0,0x3
    48c8:	57c50513          	addi	a0,a0,1404 # 7e40 <malloc+0x2198>
    48cc:	320010ef          	jal	5bec <printf>
    exit(1);
    48d0:	4505                	li	a0,1
    48d2:	69d000ef          	jal	576e <exit>
    printf("%s: read returned %c, expected X\n", s, b);
    48d6:	85d6                	mv	a1,s5
    48d8:	00003517          	auipc	a0,0x3
    48dc:	58850513          	addi	a0,a0,1416 # 7e60 <malloc+0x21b8>
    48e0:	30c010ef          	jal	5bec <printf>
    exit(1);
    48e4:	4505                	li	a0,1
    48e6:	689000ef          	jal	576e <exit>
      printf("%s: could not write to bigfile\n", s);
    48ea:	85d6                	mv	a1,s5
    48ec:	00003517          	auipc	a0,0x3
    48f0:	5a450513          	addi	a0,a0,1444 # 7e90 <malloc+0x21e8>
    48f4:	2f8010ef          	jal	5bec <printf>
      exit(-1);
    48f8:	557d                	li	a0,-1
    48fa:	675000ef          	jal	576e <exit>
    printf("%s: cannot re-open testfile\n", s);
    48fe:	85d6                	mv	a1,s5
    4900:	00003517          	auipc	a0,0x3
    4904:	4d850513          	addi	a0,a0,1240 # 7dd8 <malloc+0x2130>
    4908:	2e4010ef          	jal	5bec <printf>
    exit(1);
    490c:	4505                	li	a0,1
    490e:	661000ef          	jal	576e <exit>
    printf("%s: cannot read testfile\n", s);
    4912:	85d6                	mv	a1,s5
    4914:	00003517          	auipc	a0,0x3
    4918:	52c50513          	addi	a0,a0,1324 # 7e40 <malloc+0x2198>
    491c:	2d0010ef          	jal	5bec <printf>
    exit(1);
    4920:	4505                	li	a0,1
    4922:	64d000ef          	jal	576e <exit>
    printf("%s: read returned %c, expected X\n", s, b);
    4926:	85d6                	mv	a1,s5
    4928:	00003517          	auipc	a0,0x3
    492c:	53850513          	addi	a0,a0,1336 # 7e60 <malloc+0x21b8>
    4930:	2bc010ef          	jal	5bec <printf>
    exit(1);
    4934:	4505                	li	a0,1
    4936:	639000ef          	jal	576e <exit>

000000000000493a <lazy_alloc>:
{
    493a:	1141                	addi	sp,sp,-16
    493c:	e406                	sd	ra,8(sp)
    493e:	e022                	sd	s0,0(sp)
    4940:	0800                	addi	s0,sp,16
  prev_end = sbrklazy(REGION_SZ);
    4942:	40000537          	lui	a0,0x40000
    4946:	60b000ef          	jal	5750 <sbrklazy>
  if (prev_end == (char *)SBRK_ERROR) {
    494a:	57fd                	li	a5,-1
    494c:	02f50a63          	beq	a0,a5,4980 <lazy_alloc+0x46>
  for (i = prev_end + PGSIZE; i < new_end; i += 64 * PGSIZE)
    4950:	6605                	lui	a2,0x1
    4952:	962a                	add	a2,a2,a0
    4954:	400017b7          	lui	a5,0x40001
    4958:	00f50733          	add	a4,a0,a5
    495c:	87b2                	mv	a5,a2
    495e:	000406b7          	lui	a3,0x40
    *(char **)i = i;
    4962:	e39c                	sd	a5,0(a5)
  for (i = prev_end + PGSIZE; i < new_end; i += 64 * PGSIZE)
    4964:	97b6                	add	a5,a5,a3
    4966:	fee79ee3          	bne	a5,a4,4962 <lazy_alloc+0x28>
  for (i = prev_end + PGSIZE; i < new_end; i += 64 * PGSIZE) {
    496a:	000406b7          	lui	a3,0x40
    if (*(char **)i != i) {
    496e:	621c                	ld	a5,0(a2)
    4970:	02c79163          	bne	a5,a2,4992 <lazy_alloc+0x58>
  for (i = prev_end + PGSIZE; i < new_end; i += 64 * PGSIZE) {
    4974:	9636                	add	a2,a2,a3
    4976:	fee61ce3          	bne	a2,a4,496e <lazy_alloc+0x34>
  exit(0);
    497a:	4501                	li	a0,0
    497c:	5f3000ef          	jal	576e <exit>
    printf("sbrklazy() failed\n");
    4980:	00003517          	auipc	a0,0x3
    4984:	53050513          	addi	a0,a0,1328 # 7eb0 <malloc+0x2208>
    4988:	264010ef          	jal	5bec <printf>
    exit(1);
    498c:	4505                	li	a0,1
    498e:	5e1000ef          	jal	576e <exit>
      printf("failed to read value from memory\n");
    4992:	00003517          	auipc	a0,0x3
    4996:	53650513          	addi	a0,a0,1334 # 7ec8 <malloc+0x2220>
    499a:	252010ef          	jal	5bec <printf>
      exit(1);
    499e:	4505                	li	a0,1
    49a0:	5cf000ef          	jal	576e <exit>

00000000000049a4 <lazy_unmap>:
{
    49a4:	7139                	addi	sp,sp,-64
    49a6:	fc06                	sd	ra,56(sp)
    49a8:	f822                	sd	s0,48(sp)
    49aa:	0080                	addi	s0,sp,64
  prev_end = sbrklazy(REGION_SZ);
    49ac:	40000537          	lui	a0,0x40000
    49b0:	5a1000ef          	jal	5750 <sbrklazy>
  if (prev_end == (char *)SBRK_ERROR) {
    49b4:	57fd                	li	a5,-1
    49b6:	04f50863          	beq	a0,a5,4a06 <lazy_unmap+0x62>
    49ba:	f426                	sd	s1,40(sp)
    49bc:	f04a                	sd	s2,32(sp)
    49be:	ec4e                	sd	s3,24(sp)
    49c0:	e852                	sd	s4,16(sp)
  for (i = prev_end + PGSIZE; i < new_end; i += PGSIZE * PGSIZE)
    49c2:	6905                	lui	s2,0x1
    49c4:	992a                	add	s2,s2,a0
    49c6:	400017b7          	lui	a5,0x40001
    49ca:	00f504b3          	add	s1,a0,a5
    49ce:	87ca                	mv	a5,s2
    49d0:	01000737          	lui	a4,0x1000
    *(char **)i = i;
    49d4:	e39c                	sd	a5,0(a5)
  for (i = prev_end + PGSIZE; i < new_end; i += PGSIZE * PGSIZE)
    49d6:	97ba                	add	a5,a5,a4
    49d8:	fe979ee3          	bne	a5,s1,49d4 <lazy_unmap+0x30>
      wait(&status);
    49dc:	fcc40993          	addi	s3,s0,-52
  for (i = prev_end + PGSIZE; i < new_end; i += PGSIZE * PGSIZE) {
    49e0:	01000a37          	lui	s4,0x1000
    pid = fork();
    49e4:	583000ef          	jal	5766 <fork>
    if (pid < 0) {
    49e8:	02054c63          	bltz	a0,4a20 <lazy_unmap+0x7c>
    } else if (pid == 0) {
    49ec:	c139                	beqz	a0,4a32 <lazy_unmap+0x8e>
      wait(&status);
    49ee:	854e                	mv	a0,s3
    49f0:	587000ef          	jal	5776 <wait>
      if (status == 0) {
    49f4:	fcc42783          	lw	a5,-52(s0)
    49f8:	c7b1                	beqz	a5,4a44 <lazy_unmap+0xa0>
  for (i = prev_end + PGSIZE; i < new_end; i += PGSIZE * PGSIZE) {
    49fa:	9952                	add	s2,s2,s4
    49fc:	fe9914e3          	bne	s2,s1,49e4 <lazy_unmap+0x40>
  exit(0);
    4a00:	4501                	li	a0,0
    4a02:	56d000ef          	jal	576e <exit>
    4a06:	f426                	sd	s1,40(sp)
    4a08:	f04a                	sd	s2,32(sp)
    4a0a:	ec4e                	sd	s3,24(sp)
    4a0c:	e852                	sd	s4,16(sp)
    printf("sbrklazy() failed\n");
    4a0e:	00003517          	auipc	a0,0x3
    4a12:	4a250513          	addi	a0,a0,1186 # 7eb0 <malloc+0x2208>
    4a16:	1d6010ef          	jal	5bec <printf>
    exit(1);
    4a1a:	4505                	li	a0,1
    4a1c:	553000ef          	jal	576e <exit>
      printf("error forking\n");
    4a20:	00003517          	auipc	a0,0x3
    4a24:	4d050513          	addi	a0,a0,1232 # 7ef0 <malloc+0x2248>
    4a28:	1c4010ef          	jal	5bec <printf>
      exit(1);
    4a2c:	4505                	li	a0,1
    4a2e:	541000ef          	jal	576e <exit>
      sbrklazy(-1L * REGION_SZ);
    4a32:	c0000537          	lui	a0,0xc0000
    4a36:	51b000ef          	jal	5750 <sbrklazy>
      *(char **)i = i;
    4a3a:	01293023          	sd	s2,0(s2) # 1000 <bigdir+0x10c>
      exit(0);
    4a3e:	4501                	li	a0,0
    4a40:	52f000ef          	jal	576e <exit>
        printf("memory not unmapped\n");
    4a44:	00003517          	auipc	a0,0x3
    4a48:	4bc50513          	addi	a0,a0,1212 # 7f00 <malloc+0x2258>
    4a4c:	1a0010ef          	jal	5bec <printf>
        exit(1);
    4a50:	4505                	li	a0,1
    4a52:	51d000ef          	jal	576e <exit>

0000000000004a56 <lazy_copy>:
{
    4a56:	7119                	addi	sp,sp,-128
    4a58:	fc86                	sd	ra,120(sp)
    4a5a:	f8a2                	sd	s0,112(sp)
    4a5c:	f4a6                	sd	s1,104(sp)
    4a5e:	f0ca                	sd	s2,96(sp)
    4a60:	ecce                	sd	s3,88(sp)
    4a62:	e8d2                	sd	s4,80(sp)
    4a64:	e4d6                	sd	s5,72(sp)
    4a66:	e0da                	sd	s6,64(sp)
    4a68:	fc5e                	sd	s7,56(sp)
    4a6a:	0100                	addi	s0,sp,128
    char *p = sbrk(0);
    4a6c:	4501                	li	a0,0
    4a6e:	4cd000ef          	jal	573a <sbrk>
    4a72:	84aa                	mv	s1,a0
    sbrklazy(4 * PGSIZE);
    4a74:	6511                	lui	a0,0x4
    4a76:	4db000ef          	jal	5750 <sbrklazy>
    open(p + 8192, 0);
    4a7a:	4581                	li	a1,0
    4a7c:	6509                	lui	a0,0x2
    4a7e:	9526                	add	a0,a0,s1
    4a80:	52f000ef          	jal	57ae <open>
    void *xx = sbrk(0);
    4a84:	4501                	li	a0,0
    4a86:	4b5000ef          	jal	573a <sbrk>
    4a8a:	84aa                	mv	s1,a0
    void *ret = sbrk(-(((uint64)xx) + 1));
    4a8c:	fff54513          	not	a0,a0
    4a90:	2501                	sext.w	a0,a0
    4a92:	4a9000ef          	jal	573a <sbrk>
    if (ret != xx) {
    4a96:	00a48c63          	beq	s1,a0,4aae <lazy_copy+0x58>
    4a9a:	85aa                	mv	a1,a0
      printf("sbrk(sbrk(0)+1) returned %p, not old sz\n", ret);
    4a9c:	00003517          	auipc	a0,0x3
    4aa0:	47c50513          	addi	a0,a0,1148 # 7f18 <malloc+0x2270>
    4aa4:	148010ef          	jal	5bec <printf>
      exit(1);
    4aa8:	4505                	li	a0,1
    4aaa:	4c5000ef          	jal	576e <exit>
  unsigned long bad[] = {
    4aae:	00004797          	auipc	a5,0x4
    4ab2:	c4278793          	addi	a5,a5,-958 # 86f0 <malloc+0x2a48>
    4ab6:	7fa8                	ld	a0,120(a5)
    4ab8:	63cc                	ld	a1,128(a5)
    4aba:	67d0                	ld	a2,136(a5)
    4abc:	6bd4                	ld	a3,144(a5)
    4abe:	6fd8                	ld	a4,152(a5)
    4ac0:	f8a43023          	sd	a0,-128(s0)
    4ac4:	f8b43423          	sd	a1,-120(s0)
    4ac8:	f8c43823          	sd	a2,-112(s0)
    4acc:	f8d43c23          	sd	a3,-104(s0)
    4ad0:	fae43023          	sd	a4,-96(s0)
    4ad4:	73dc                	ld	a5,160(a5)
    4ad6:	faf43423          	sd	a5,-88(s0)
  for (int i = 0; i < sizeof(bad) / sizeof(bad[0]); i++) {
    4ada:	f8040913          	addi	s2,s0,-128
    int fd = open("README", 0);
    4ade:	00001a97          	auipc	s5,0x1
    4ae2:	4d2a8a93          	addi	s5,s5,1234 # 5fb0 <malloc+0x308>
    if (read(fd, (char *)bad[i], 512) >= 0) {
    4ae6:	20000a13          	li	s4,512
    fd = open("junk", O_CREATE | O_RDWR | O_TRUNC);
    4aea:	60200b93          	li	s7,1538
    4aee:	00001b17          	auipc	s6,0x1
    4af2:	3d2b0b13          	addi	s6,s6,978 # 5ec0 <malloc+0x218>
    int fd = open("README", 0);
    4af6:	4581                	li	a1,0
    4af8:	8556                	mv	a0,s5
    4afa:	4b5000ef          	jal	57ae <open>
    4afe:	84aa                	mv	s1,a0
    if (fd < 0) {
    4b00:	04054563          	bltz	a0,4b4a <lazy_copy+0xf4>
    if (read(fd, (char *)bad[i], 512) >= 0) {
    4b04:	00093983          	ld	s3,0(s2)
    4b08:	8652                	mv	a2,s4
    4b0a:	85ce                	mv	a1,s3
    4b0c:	47b000ef          	jal	5786 <read>
    4b10:	04055663          	bgez	a0,4b5c <lazy_copy+0x106>
    close(fd);
    4b14:	8526                	mv	a0,s1
    4b16:	481000ef          	jal	5796 <close>
    fd = open("junk", O_CREATE | O_RDWR | O_TRUNC);
    4b1a:	85de                	mv	a1,s7
    4b1c:	855a                	mv	a0,s6
    4b1e:	491000ef          	jal	57ae <open>
    4b22:	84aa                	mv	s1,a0
    if (fd < 0) {
    4b24:	04054563          	bltz	a0,4b6e <lazy_copy+0x118>
    if (write(fd, (char *)bad[i], 512) >= 0) {
    4b28:	8652                	mv	a2,s4
    4b2a:	85ce                	mv	a1,s3
    4b2c:	463000ef          	jal	578e <write>
    4b30:	04055863          	bgez	a0,4b80 <lazy_copy+0x12a>
    close(fd);
    4b34:	8526                	mv	a0,s1
    4b36:	461000ef          	jal	5796 <close>
  for (int i = 0; i < sizeof(bad) / sizeof(bad[0]); i++) {
    4b3a:	0921                	addi	s2,s2,8
    4b3c:	fb040793          	addi	a5,s0,-80
    4b40:	faf91be3          	bne	s2,a5,4af6 <lazy_copy+0xa0>
  exit(0);
    4b44:	4501                	li	a0,0
    4b46:	429000ef          	jal	576e <exit>
      printf("cannot open README\n");
    4b4a:	00003517          	auipc	a0,0x3
    4b4e:	3fe50513          	addi	a0,a0,1022 # 7f48 <malloc+0x22a0>
    4b52:	09a010ef          	jal	5bec <printf>
      exit(1);
    4b56:	4505                	li	a0,1
    4b58:	417000ef          	jal	576e <exit>
      printf("read succeeded\n");
    4b5c:	00003517          	auipc	a0,0x3
    4b60:	40450513          	addi	a0,a0,1028 # 7f60 <malloc+0x22b8>
    4b64:	088010ef          	jal	5bec <printf>
      exit(1);
    4b68:	4505                	li	a0,1
    4b6a:	405000ef          	jal	576e <exit>
      printf("cannot open junk\n");
    4b6e:	00003517          	auipc	a0,0x3
    4b72:	40250513          	addi	a0,a0,1026 # 7f70 <malloc+0x22c8>
    4b76:	076010ef          	jal	5bec <printf>
      exit(1);
    4b7a:	4505                	li	a0,1
    4b7c:	3f3000ef          	jal	576e <exit>
      printf("write succeeded\n");
    4b80:	00003517          	auipc	a0,0x3
    4b84:	40850513          	addi	a0,a0,1032 # 7f88 <malloc+0x22e0>
    4b88:	064010ef          	jal	5bec <printf>
      exit(1);
    4b8c:	4505                	li	a0,1
    4b8e:	3e1000ef          	jal	576e <exit>

0000000000004b92 <lazy_sbrk>:
{
    4b92:	7179                	addi	sp,sp,-48
    4b94:	f406                	sd	ra,40(sp)
    4b96:	f022                	sd	s0,32(sp)
    4b98:	ec26                	sd	s1,24(sp)
    4b9a:	e84a                	sd	s2,16(sp)
    4b9c:	e44e                	sd	s3,8(sp)
    4b9e:	1800                	addi	s0,sp,48
  char *p = sbrk(0);
    4ba0:	4501                	li	a0,0
    4ba2:	399000ef          	jal	573a <sbrk>
    4ba6:	84aa                	mv	s1,a0
  while ((uint64)p < MAXVA - (1 << 30)) {
    4ba8:	0ff00793          	li	a5,255
    4bac:	07fa                	slli	a5,a5,0x1e
    4bae:	00f57e63          	bgeu	a0,a5,4bca <lazy_sbrk+0x38>
    p = sbrklazy(1 << 30);
    4bb2:	400009b7          	lui	s3,0x40000
  while ((uint64)p < MAXVA - (1 << 30)) {
    4bb6:	893e                	mv	s2,a5
    p = sbrklazy(1 << 30);
    4bb8:	854e                	mv	a0,s3
    4bba:	397000ef          	jal	5750 <sbrklazy>
    p = sbrklazy(0);
    4bbe:	4501                	li	a0,0
    4bc0:	391000ef          	jal	5750 <sbrklazy>
    4bc4:	84aa                	mv	s1,a0
  while ((uint64)p < MAXVA - (1 << 30)) {
    4bc6:	ff2569e3          	bltu	a0,s2,4bb8 <lazy_sbrk+0x26>
  int n = TRAPFRAME - PGSIZE - (uint64)p;
    4bca:	7975                	lui	s2,0xffffd
    4bcc:	4099093b          	subw	s2,s2,s1
  printf("p=%p n=%d TRAPFRAME=%lx\n", p, n, (uint64)TRAPFRAME);
    4bd0:	020006b7          	lui	a3,0x2000
    4bd4:	16fd                	addi	a3,a3,-1 # 1ffffff <base+0x1ff0307>
    4bd6:	06b6                	slli	a3,a3,0xd
    4bd8:	864a                	mv	a2,s2
    4bda:	85a6                	mv	a1,s1
    4bdc:	00003517          	auipc	a0,0x3
    4be0:	3c450513          	addi	a0,a0,964 # 7fa0 <malloc+0x22f8>
    4be4:	008010ef          	jal	5bec <printf>
  char *p1 = sbrklazy(n);
    4be8:	854a                	mv	a0,s2
    4bea:	367000ef          	jal	5750 <sbrklazy>
    4bee:	862a                	mv	a2,a0
  if (p1 < 0 || p1 != p) {
    4bf0:	00950d63          	beq	a0,s1,4c0a <lazy_sbrk+0x78>
    printf("sbrklazy(%d) returned %p, not expected %p\n", n, p1, p);
    4bf4:	86a6                	mv	a3,s1
    4bf6:	85ca                	mv	a1,s2
    4bf8:	00003517          	auipc	a0,0x3
    4bfc:	3c850513          	addi	a0,a0,968 # 7fc0 <malloc+0x2318>
    4c00:	7ed000ef          	jal	5bec <printf>
    exit(1);
    4c04:	4505                	li	a0,1
    4c06:	369000ef          	jal	576e <exit>
  p = sbrk(PGSIZE);
    4c0a:	6505                	lui	a0,0x1
    4c0c:	32f000ef          	jal	573a <sbrk>
    4c10:	862a                	mv	a2,a0
  if (p < 0 || (uint64)p != TRAPFRAME - PGSIZE) {
    4c12:	040007b7          	lui	a5,0x4000
    4c16:	17f5                	addi	a5,a5,-3 # 3fffffd <base+0x3ff0305>
    4c18:	07b2                	slli	a5,a5,0xc
    4c1a:	00f50c63          	beq	a0,a5,4c32 <lazy_sbrk+0xa0>
    printf("sbrk(%d) returned %p, not expected TRAPFRAME-PGSIZE\n", PGSIZE, p);
    4c1e:	6585                	lui	a1,0x1
    4c20:	00003517          	auipc	a0,0x3
    4c24:	3d050513          	addi	a0,a0,976 # 7ff0 <malloc+0x2348>
    4c28:	7c5000ef          	jal	5bec <printf>
    exit(1);
    4c2c:	4505                	li	a0,1
    4c2e:	341000ef          	jal	576e <exit>
  p[0] = 1;
    4c32:	040007b7          	lui	a5,0x4000
    4c36:	17f5                	addi	a5,a5,-3 # 3fffffd <base+0x3ff0305>
    4c38:	07b2                	slli	a5,a5,0xc
    4c3a:	4705                	li	a4,1
    4c3c:	00e78023          	sb	a4,0(a5)
  if (p[1] != 0) {
    4c40:	0017c783          	lbu	a5,1(a5)
    4c44:	cb91                	beqz	a5,4c58 <lazy_sbrk+0xc6>
    printf("sbrk() returned non-zero-filled memory\n");
    4c46:	00003517          	auipc	a0,0x3
    4c4a:	3e250513          	addi	a0,a0,994 # 8028 <malloc+0x2380>
    4c4e:	79f000ef          	jal	5bec <printf>
    exit(1);
    4c52:	4505                	li	a0,1
    4c54:	31b000ef          	jal	576e <exit>
  p = sbrk(1);
    4c58:	4505                	li	a0,1
    4c5a:	2e1000ef          	jal	573a <sbrk>
    4c5e:	85aa                	mv	a1,a0
  if ((uint64)p != -1) {
    4c60:	57fd                	li	a5,-1
    4c62:	00f50b63          	beq	a0,a5,4c78 <lazy_sbrk+0xe6>
    printf("sbrk(1) returned %p, expected error\n", p);
    4c66:	00003517          	auipc	a0,0x3
    4c6a:	3ea50513          	addi	a0,a0,1002 # 8050 <malloc+0x23a8>
    4c6e:	77f000ef          	jal	5bec <printf>
    exit(1);
    4c72:	4505                	li	a0,1
    4c74:	2fb000ef          	jal	576e <exit>
  p = sbrklazy(1);
    4c78:	4505                	li	a0,1
    4c7a:	2d7000ef          	jal	5750 <sbrklazy>
    4c7e:	85aa                	mv	a1,a0
  if ((uint64)p != -1) {
    4c80:	57fd                	li	a5,-1
    4c82:	00f50b63          	beq	a0,a5,4c98 <lazy_sbrk+0x106>
    printf("sbrklazy(1) returned %p, expected error\n", p);
    4c86:	00003517          	auipc	a0,0x3
    4c8a:	3f250513          	addi	a0,a0,1010 # 8078 <malloc+0x23d0>
    4c8e:	75f000ef          	jal	5bec <printf>
    exit(1);
    4c92:	4505                	li	a0,1
    4c94:	2db000ef          	jal	576e <exit>
  exit(0);
    4c98:	4501                	li	a0,0
    4c9a:	2d5000ef          	jal	576e <exit>

0000000000004c9e <lazy_copyinstr>:
{
    4c9e:	7139                	addi	sp,sp,-64
    4ca0:	fc06                	sd	ra,56(sp)
    4ca2:	f822                	sd	s0,48(sp)
    4ca4:	f426                	sd	s1,40(sp)
    4ca6:	f04a                	sd	s2,32(sp)
    4ca8:	0080                	addi	s0,sp,64
    4caa:	892a                	mv	s2,a0
  char *p = sbrk(0);
    4cac:	4501                	li	a0,0
    4cae:	28d000ef          	jal	573a <sbrk>
  sbrk(PGSIZE - ((uint64)p % PGSIZE));
    4cb2:	03451793          	slli	a5,a0,0x34
    4cb6:	93d1                	srli	a5,a5,0x34
    4cb8:	6505                	lui	a0,0x1
    4cba:	9d1d                	subw	a0,a0,a5
    4cbc:	27f000ef          	jal	573a <sbrk>
  p = sbrk(0);
    4cc0:	4501                	li	a0,0
    4cc2:	279000ef          	jal	573a <sbrk>
  if ((uint64)p % PGSIZE != 0) {
    4cc6:	03451793          	slli	a5,a0,0x34
    4cca:	eba1                	bnez	a5,4d1a <lazy_copyinstr+0x7c>
    4ccc:	84aa                	mv	s1,a0
  sbrklazy(2 * PGSIZE);
    4cce:	6509                	lui	a0,0x2
    4cd0:	281000ef          	jal	5750 <sbrklazy>
  p[4095] = '/';
    4cd4:	6505                	lui	a0,0x1
    4cd6:	00a487b3          	add	a5,s1,a0
    4cda:	02f00713          	li	a4,47
    4cde:	fee78fa3          	sb	a4,-1(a5)
  int fd = open(&p[4095], O_RDONLY);
    4ce2:	157d                	addi	a0,a0,-1 # fff <bigdir+0x10b>
    4ce4:	4581                	li	a1,0
    4ce6:	9526                	add	a0,a0,s1
    4ce8:	2c7000ef          	jal	57ae <open>
    4cec:	84aa                	mv	s1,a0
  if (fd < 0) {
    4cee:	04054063          	bltz	a0,4d2e <lazy_copyinstr+0x90>
  int r = fstat(fd, &st);
    4cf2:	fc840593          	addi	a1,s0,-56
    4cf6:	2d1000ef          	jal	57c6 <fstat>
  if (r < 0) {
    4cfa:	04054363          	bltz	a0,4d40 <lazy_copyinstr+0xa2>
  if (st.type != T_DIR) {
    4cfe:	fd041703          	lh	a4,-48(s0)
    4d02:	4785                	li	a5,1
    4d04:	04f71763          	bne	a4,a5,4d52 <lazy_copyinstr+0xb4>
  close(fd);
    4d08:	8526                	mv	a0,s1
    4d0a:	28d000ef          	jal	5796 <close>
}
    4d0e:	70e2                	ld	ra,56(sp)
    4d10:	7442                	ld	s0,48(sp)
    4d12:	74a2                	ld	s1,40(sp)
    4d14:	7902                	ld	s2,32(sp)
    4d16:	6121                	addi	sp,sp,64
    4d18:	8082                	ret
    printf("%s: sbrk did not align\n", s);
    4d1a:	85ca                	mv	a1,s2
    4d1c:	00003517          	auipc	a0,0x3
    4d20:	0dc50513          	addi	a0,a0,220 # 7df8 <malloc+0x2150>
    4d24:	6c9000ef          	jal	5bec <printf>
    exit(1);
    4d28:	4505                	li	a0,1
    4d2a:	245000ef          	jal	576e <exit>
    printf("could not open /");
    4d2e:	00003517          	auipc	a0,0x3
    4d32:	37a50513          	addi	a0,a0,890 # 80a8 <malloc+0x2400>
    4d36:	6b7000ef          	jal	5bec <printf>
    exit(1);
    4d3a:	4505                	li	a0,1
    4d3c:	233000ef          	jal	576e <exit>
    printf("could not stat /");
    4d40:	00003517          	auipc	a0,0x3
    4d44:	38050513          	addi	a0,a0,896 # 80c0 <malloc+0x2418>
    4d48:	6a5000ef          	jal	5bec <printf>
    exit(1);
    4d4c:	4505                	li	a0,1
    4d4e:	221000ef          	jal	576e <exit>
    printf("/ is not T_DIR");
    4d52:	00003517          	auipc	a0,0x3
    4d56:	38650513          	addi	a0,a0,902 # 80d8 <malloc+0x2430>
    4d5a:	693000ef          	jal	5bec <printf>
    exit(1);
    4d5e:	4505                	li	a0,1
    4d60:	20f000ef          	jal	576e <exit>

0000000000004d64 <fsfull>:
{
    4d64:	7131                	addi	sp,sp,-192
    4d66:	fd06                	sd	ra,184(sp)
    4d68:	f922                	sd	s0,176(sp)
    4d6a:	f526                	sd	s1,168(sp)
    4d6c:	f14a                	sd	s2,160(sp)
    4d6e:	ed4e                	sd	s3,152(sp)
    4d70:	e952                	sd	s4,144(sp)
    4d72:	e556                	sd	s5,136(sp)
    4d74:	e15a                	sd	s6,128(sp)
    4d76:	fcde                	sd	s7,120(sp)
    4d78:	f8e2                	sd	s8,112(sp)
    4d7a:	f4e6                	sd	s9,104(sp)
    4d7c:	f0ea                	sd	s10,96(sp)
    4d7e:	ecee                	sd	s11,88(sp)
    4d80:	0180                	addi	s0,sp,192
  printf("fsfull test\n");
    4d82:	00003517          	auipc	a0,0x3
    4d86:	36650513          	addi	a0,a0,870 # 80e8 <malloc+0x2440>
    4d8a:	663000ef          	jal	5bec <printf>
  int fsblocks = 0;
    4d8e:	4981                	li	s3,0
  for (nfiles = 0;; nfiles++) {
    4d90:	4481                	li	s1,0
    name[0] = 'f';
    4d92:	06600d93          	li	s11,102
    name[1] = '0' + nfiles / 1000;
    4d96:	106257b7          	lui	a5,0x10625
    4d9a:	dd378793          	addi	a5,a5,-557 # 10624dd3 <base+0x106150db>
    4d9e:	f4f43423          	sd	a5,-184(s0)
    name[2] = '0' + (nfiles % 1000) / 100;
    4da2:	51eb8b37          	lui	s6,0x51eb8
    4da6:	51fb0b13          	addi	s6,s6,1311 # 51eb851f <base+0x51ea8827>
    name[3] = '0' + (nfiles % 100) / 10;
    4daa:	66666ab7          	lui	s5,0x66666
    4dae:	667a8a93          	addi	s5,s5,1639 # 66666667 <base+0x6665696f>
    printf("writing %s\n", name);
    4db2:	f5040d13          	addi	s10,s0,-176
    name[0] = 'f';
    4db6:	f5b40823          	sb	s11,-176(s0)
    name[1] = '0' + nfiles / 1000;
    4dba:	f4843783          	ld	a5,-184(s0)
    4dbe:	02f487b3          	mul	a5,s1,a5
    4dc2:	9799                	srai	a5,a5,0x26
    4dc4:	41f4d69b          	sraiw	a3,s1,0x1f
    4dc8:	9f95                	subw	a5,a5,a3
    4dca:	0307871b          	addiw	a4,a5,48
    4dce:	f4e408a3          	sb	a4,-175(s0)
    name[2] = '0' + (nfiles % 1000) / 100;
    4dd2:	3e800713          	li	a4,1000
    4dd6:	02f707bb          	mulw	a5,a4,a5
    4dda:	40f487bb          	subw	a5,s1,a5
    4dde:	03678733          	mul	a4,a5,s6
    4de2:	9715                	srai	a4,a4,0x25
    4de4:	41f7d79b          	sraiw	a5,a5,0x1f
    4de8:	40f707bb          	subw	a5,a4,a5
    4dec:	0307879b          	addiw	a5,a5,48
    4df0:	f4f40923          	sb	a5,-174(s0)
    name[3] = '0' + (nfiles % 100) / 10;
    4df4:	036487b3          	mul	a5,s1,s6
    4df8:	9795                	srai	a5,a5,0x25
    4dfa:	9f95                	subw	a5,a5,a3
    4dfc:	06400713          	li	a4,100
    4e00:	02f707bb          	mulw	a5,a4,a5
    4e04:	40f487bb          	subw	a5,s1,a5
    4e08:	03578733          	mul	a4,a5,s5
    4e0c:	9709                	srai	a4,a4,0x22
    4e0e:	41f7d79b          	sraiw	a5,a5,0x1f
    4e12:	40f707bb          	subw	a5,a4,a5
    4e16:	0307879b          	addiw	a5,a5,48
    4e1a:	f4f409a3          	sb	a5,-173(s0)
    name[4] = '0' + (nfiles % 10);
    4e1e:	03548733          	mul	a4,s1,s5
    4e22:	9709                	srai	a4,a4,0x22
    4e24:	9f15                	subw	a4,a4,a3
    4e26:	0027179b          	slliw	a5,a4,0x2
    4e2a:	9fb9                	addw	a5,a5,a4
    4e2c:	0017979b          	slliw	a5,a5,0x1
    4e30:	40f487bb          	subw	a5,s1,a5
    4e34:	0307879b          	addiw	a5,a5,48
    4e38:	f4f40a23          	sb	a5,-172(s0)
    name[5] = '\0';
    4e3c:	f4040aa3          	sb	zero,-171(s0)
    printf("writing %s\n", name);
    4e40:	85ea                	mv	a1,s10
    4e42:	00003517          	auipc	a0,0x3
    4e46:	2b650513          	addi	a0,a0,694 # 80f8 <malloc+0x2450>
    4e4a:	5a3000ef          	jal	5bec <printf>
    int fd = open(name, O_CREATE | O_RDWR);
    4e4e:	20200593          	li	a1,514
    4e52:	856a                	mv	a0,s10
    4e54:	15b000ef          	jal	57ae <open>
    4e58:	892a                	mv	s2,a0
    if (fd < 0) {
    4e5a:	0e055c63          	bgez	a0,4f52 <fsfull+0x1ee>
      printf("open %s failed\n", name);
    4e5e:	f5040593          	addi	a1,s0,-176
    4e62:	00003517          	auipc	a0,0x3
    4e66:	2a650513          	addi	a0,a0,678 # 8108 <malloc+0x2460>
    4e6a:	583000ef          	jal	5bec <printf>
  while (nfiles >= 0) {
    4e6e:	0a04cc63          	bltz	s1,4f26 <fsfull+0x1c2>
    name[0] = 'f';
    4e72:	06600c93          	li	s9,102
    name[1] = '0' + nfiles / 1000;
    4e76:	10625ab7          	lui	s5,0x10625
    4e7a:	dd3a8a93          	addi	s5,s5,-557 # 10624dd3 <base+0x106150db>
    name[2] = '0' + (nfiles % 1000) / 100;
    4e7e:	3e800c13          	li	s8,1000
    4e82:	51eb8a37          	lui	s4,0x51eb8
    4e86:	51fa0a13          	addi	s4,s4,1311 # 51eb851f <base+0x51ea8827>
    name[3] = '0' + (nfiles % 100) / 10;
    4e8a:	06400b93          	li	s7,100
    4e8e:	66666937          	lui	s2,0x66666
    4e92:	66790913          	addi	s2,s2,1639 # 66666667 <base+0x6665696f>
    unlink(name);
    4e96:	f5040b13          	addi	s6,s0,-176
    name[0] = 'f';
    4e9a:	f5940823          	sb	s9,-176(s0)
    name[1] = '0' + nfiles / 1000;
    4e9e:	035487b3          	mul	a5,s1,s5
    4ea2:	9799                	srai	a5,a5,0x26
    4ea4:	41f4d69b          	sraiw	a3,s1,0x1f
    4ea8:	9f95                	subw	a5,a5,a3
    4eaa:	0307871b          	addiw	a4,a5,48
    4eae:	f4e408a3          	sb	a4,-175(s0)
    name[2] = '0' + (nfiles % 1000) / 100;
    4eb2:	02fc07bb          	mulw	a5,s8,a5
    4eb6:	40f487bb          	subw	a5,s1,a5
    4eba:	03478733          	mul	a4,a5,s4
    4ebe:	9715                	srai	a4,a4,0x25
    4ec0:	41f7d79b          	sraiw	a5,a5,0x1f
    4ec4:	40f707bb          	subw	a5,a4,a5
    4ec8:	0307879b          	addiw	a5,a5,48
    4ecc:	f4f40923          	sb	a5,-174(s0)
    name[3] = '0' + (nfiles % 100) / 10;
    4ed0:	034487b3          	mul	a5,s1,s4
    4ed4:	9795                	srai	a5,a5,0x25
    4ed6:	9f95                	subw	a5,a5,a3
    4ed8:	02fb87bb          	mulw	a5,s7,a5
    4edc:	40f487bb          	subw	a5,s1,a5
    4ee0:	03278733          	mul	a4,a5,s2
    4ee4:	9709                	srai	a4,a4,0x22
    4ee6:	41f7d79b          	sraiw	a5,a5,0x1f
    4eea:	40f707bb          	subw	a5,a4,a5
    4eee:	0307879b          	addiw	a5,a5,48
    4ef2:	f4f409a3          	sb	a5,-173(s0)
    name[4] = '0' + (nfiles % 10);
    4ef6:	03248733          	mul	a4,s1,s2
    4efa:	9709                	srai	a4,a4,0x22
    4efc:	9f15                	subw	a4,a4,a3
    4efe:	0027179b          	slliw	a5,a4,0x2
    4f02:	9fb9                	addw	a5,a5,a4
    4f04:	0017979b          	slliw	a5,a5,0x1
    4f08:	40f487bb          	subw	a5,s1,a5
    4f0c:	0307879b          	addiw	a5,a5,48
    4f10:	f4f40a23          	sb	a5,-172(s0)
    name[5] = '\0';
    4f14:	f4040aa3          	sb	zero,-171(s0)
    unlink(name);
    4f18:	855a                	mv	a0,s6
    4f1a:	0a5000ef          	jal	57be <unlink>
    nfiles--;
    4f1e:	34fd                	addiw	s1,s1,-1
  while (nfiles >= 0) {
    4f20:	57fd                	li	a5,-1
    4f22:	f6f49ce3          	bne	s1,a5,4e9a <fsfull+0x136>
  printf("fsfull test finished, %d blocks\n", fsblocks);
    4f26:	85ce                	mv	a1,s3
    4f28:	00003517          	auipc	a0,0x3
    4f2c:	20050513          	addi	a0,a0,512 # 8128 <malloc+0x2480>
    4f30:	4bd000ef          	jal	5bec <printf>
}
    4f34:	70ea                	ld	ra,184(sp)
    4f36:	744a                	ld	s0,176(sp)
    4f38:	74aa                	ld	s1,168(sp)
    4f3a:	790a                	ld	s2,160(sp)
    4f3c:	69ea                	ld	s3,152(sp)
    4f3e:	6a4a                	ld	s4,144(sp)
    4f40:	6aaa                	ld	s5,136(sp)
    4f42:	6b0a                	ld	s6,128(sp)
    4f44:	7be6                	ld	s7,120(sp)
    4f46:	7c46                	ld	s8,112(sp)
    4f48:	7ca6                	ld	s9,104(sp)
    4f4a:	7d06                	ld	s10,96(sp)
    4f4c:	6de6                	ld	s11,88(sp)
    4f4e:	6129                	addi	sp,sp,192
    4f50:	8082                	ret
    int total = 0;
    4f52:	4a01                	li	s4,0
      int cc = write(fd, buf, BSIZE);
    4f54:	40000c93          	li	s9,1024
    4f58:	00008c17          	auipc	s8,0x8
    4f5c:	da0c0c13          	addi	s8,s8,-608 # ccf8 <buf>
      if (cc < BSIZE)
    4f60:	3ff00b93          	li	s7,1023
      int cc = write(fd, buf, BSIZE);
    4f64:	8666                	mv	a2,s9
    4f66:	85e2                	mv	a1,s8
    4f68:	854a                	mv	a0,s2
    4f6a:	025000ef          	jal	578e <write>
      if (cc < BSIZE)
    4f6e:	00abd663          	bge	s7,a0,4f7a <fsfull+0x216>
      total += cc;
    4f72:	00aa0a3b          	addw	s4,s4,a0
      fsblocks++;
    4f76:	2985                	addiw	s3,s3,1 # 40000001 <base+0x3fff0309>
    while (1) {
    4f78:	b7f5                	j	4f64 <fsfull+0x200>
    printf("wrote %d bytes\n", total);
    4f7a:	85d2                	mv	a1,s4
    4f7c:	00003517          	auipc	a0,0x3
    4f80:	19c50513          	addi	a0,a0,412 # 8118 <malloc+0x2470>
    4f84:	469000ef          	jal	5bec <printf>
    close(fd);
    4f88:	854a                	mv	a0,s2
    4f8a:	00d000ef          	jal	5796 <close>
    if (total == 0)
    4f8e:	ee0a00e3          	beqz	s4,4e6e <fsfull+0x10a>
  for (nfiles = 0;; nfiles++) {
    4f92:	2485                	addiw	s1,s1,1
    4f94:	b50d                	j	4db6 <fsfull+0x52>

0000000000004f96 <linkoverflow>:

void
linkoverflow(char *s)
{
    4f96:	7175                	addi	sp,sp,-144
    4f98:	e506                	sd	ra,136(sp)
    4f9a:	e122                	sd	s0,128(sp)
    4f9c:	fca6                	sd	s1,120(sp)
    4f9e:	f8ca                	sd	s2,112(sp)
    4fa0:	f4ce                	sd	s3,104(sp)
    4fa2:	f0d2                	sd	s4,96(sp)
    4fa4:	ecd6                	sd	s5,88(sp)
    4fa6:	e8da                	sd	s6,80(sp)
    4fa8:	e4de                	sd	s7,72(sp)
    4faa:	e0e2                	sd	s8,64(sp)
    4fac:	fc66                	sd	s9,56(sp)
    4fae:	f86a                	sd	s10,48(sp)
    4fb0:	0900                	addi	s0,sp,144
    4fb2:	8d2a                	mv	s10,a0
  enum { TARGET = 32768 };
  enum { DIRS = 64 };
  struct stat st;
  int i;

  unlink("/lof");
    4fb4:	00003517          	auipc	a0,0x3
    4fb8:	19c50513          	addi	a0,a0,412 # 8150 <malloc+0x24a8>
    4fbc:	003000ef          	jal	57be <unlink>
  int fd = open("/lof", O_CREATE | O_RDWR);
    4fc0:	20200593          	li	a1,514
    4fc4:	00003517          	auipc	a0,0x3
    4fc8:	18c50513          	addi	a0,a0,396 # 8150 <malloc+0x24a8>
    4fcc:	7e2000ef          	jal	57ae <open>
  if (fd < 0) {
    4fd0:	02054863          	bltz	a0,5000 <linkoverflow+0x6a>
    printf("%s: cannot create /lof\n", s);
    exit(1);
  }
  close(fd);
    4fd4:	7c2000ef          	jal	5796 <close>

  for (i = 0; i < TARGET; i++) {
    4fd8:	4901                	li	s2,0
    int d = i % DIRS;
    int f = i / DIRS;

    char pn[16];
    pn[0] = '/';
    4fda:	02f00993          	li	s3,47
    pn[1] = 'd';
    4fde:	06400b93          	li	s7,100
    pn[2] = '_';
    4fe2:	05f00b13          	li	s6,95
    pn[3] = 'a' + (d / 16);
    pn[4] = 'a' + (d % 16);
    pn[5] = '\0';
    if (f == 0 && mkdir(pn) < 0) {
    4fe6:	f7840a13          	addi	s4,s0,-136
      printf("%s: mkdir(%s) failed\n", s, pn);
      exit(1);
    }

    pn[5] = '/';
    pn[6] = 'l';
    4fea:	06c00c93          	li	s9,108
    pn[7] = 'a' + (f / 256);
    pn[8] = 'a' + ((f / 16) % 16);
    pn[9] = 'a' + (f % 16);
    pn[10] = '\0';

    if (link("/lof", pn) < 0) {
    4fee:	00003c17          	auipc	s8,0x3
    4ff2:	162c0c13          	addi	s8,s8,354 # 8150 <malloc+0x24a8>
      }
      printf("%s: link failed after %d links (nlink=%d)\n", s, i, st.nlink);
      exit(1);
    }

    if (i % 100 == 0) {
    4ff6:	51eb8ab7          	lui	s5,0x51eb8
    4ffa:	51fa8a93          	addi	s5,s5,1311 # 51eb851f <base+0x51ea8827>
    4ffe:	a869                	j	5098 <linkoverflow+0x102>
    printf("%s: cannot create /lof\n", s);
    5000:	85ea                	mv	a1,s10
    5002:	00003517          	auipc	a0,0x3
    5006:	15650513          	addi	a0,a0,342 # 8158 <malloc+0x24b0>
    500a:	3e3000ef          	jal	5bec <printf>
    exit(1);
    500e:	4505                	li	a0,1
    5010:	75e000ef          	jal	576e <exit>
    pn[5] = '/';
    5014:	f7340ea3          	sb	s3,-131(s0)
    pn[6] = 'l';
    5018:	f7940f23          	sb	s9,-130(s0)
    pn[7] = 'a' + (f / 256);
    501c:	41f9579b          	sraiw	a5,s2,0x1f
    5020:	0127d79b          	srliw	a5,a5,0x12
    5024:	012787bb          	addw	a5,a5,s2
    5028:	40e7d79b          	sraiw	a5,a5,0xe
    502c:	0617879b          	addiw	a5,a5,97
    5030:	f6f40fa3          	sb	a5,-129(s0)
    pn[8] = 'a' + ((f / 16) % 16);
    5034:	41f4d71b          	sraiw	a4,s1,0x1f
    5038:	01c7571b          	srliw	a4,a4,0x1c
    503c:	9cb9                	addw	s1,s1,a4
    503e:	4044d79b          	sraiw	a5,s1,0x4
    5042:	41f7d69b          	sraiw	a3,a5,0x1f
    5046:	01c6d69b          	srliw	a3,a3,0x1c
    504a:	9fb5                	addw	a5,a5,a3
    504c:	8bbd                	andi	a5,a5,15
    504e:	9f95                	subw	a5,a5,a3
    5050:	0617879b          	addiw	a5,a5,97
    5054:	f8f40023          	sb	a5,-128(s0)
    pn[9] = 'a' + (f % 16);
    5058:	88bd                	andi	s1,s1,15
    505a:	9c99                	subw	s1,s1,a4
    505c:	0614849b          	addiw	s1,s1,97
    5060:	f89400a3          	sb	s1,-127(s0)
    pn[10] = '\0';
    5064:	f8040123          	sb	zero,-126(s0)
    if (link("/lof", pn) < 0) {
    5068:	85d2                	mv	a1,s4
    506a:	8562                	mv	a0,s8
    506c:	762000ef          	jal	57ce <link>
    5070:	08054a63          	bltz	a0,5104 <linkoverflow+0x16e>
    if (i % 100 == 0) {
    5074:	03590733          	mul	a4,s2,s5
    5078:	9715                	srai	a4,a4,0x25
    507a:	41f9579b          	sraiw	a5,s2,0x1f
    507e:	9f1d                	subw	a4,a4,a5
    5080:	06400793          	li	a5,100
    5084:	02e787bb          	mulw	a5,a5,a4
    5088:	40f907bb          	subw	a5,s2,a5
    508c:	10078363          	beqz	a5,5192 <linkoverflow+0x1fc>
  for (i = 0; i < TARGET; i++) {
    5090:	2905                	addiw	s2,s2,1
    5092:	67a1                	lui	a5,0x8
    5094:	08f90863          	beq	s2,a5,5124 <linkoverflow+0x18e>
    int d = i % DIRS;
    5098:	41f9571b          	sraiw	a4,s2,0x1f
    509c:	01a7571b          	srliw	a4,a4,0x1a
    50a0:	012704bb          	addw	s1,a4,s2
    50a4:	03f4f793          	andi	a5,s1,63
    50a8:	9f99                	subw	a5,a5,a4
    int f = i / DIRS;
    50aa:	4064d49b          	sraiw	s1,s1,0x6
    pn[0] = '/';
    50ae:	f7340c23          	sb	s3,-136(s0)
    pn[1] = 'd';
    50b2:	f7740ca3          	sb	s7,-135(s0)
    pn[2] = '_';
    50b6:	f7640d23          	sb	s6,-134(s0)
    pn[3] = 'a' + (d / 16);
    50ba:	41f7d71b          	sraiw	a4,a5,0x1f
    50be:	01c7571b          	srliw	a4,a4,0x1c
    50c2:	9fb9                	addw	a5,a5,a4
    50c4:	4047d69b          	sraiw	a3,a5,0x4
    50c8:	0616869b          	addiw	a3,a3,97
    50cc:	f6d40da3          	sb	a3,-133(s0)
    pn[4] = 'a' + (d % 16);
    50d0:	8bbd                	andi	a5,a5,15
    50d2:	9f99                	subw	a5,a5,a4
    50d4:	0617879b          	addiw	a5,a5,97 # 8061 <malloc+0x23b9>
    50d8:	f6f40e23          	sb	a5,-132(s0)
    pn[5] = '\0';
    50dc:	f6040ea3          	sb	zero,-131(s0)
    if (f == 0 && mkdir(pn) < 0) {
    50e0:	f895                	bnez	s1,5014 <linkoverflow+0x7e>
    50e2:	8552                	mv	a0,s4
    50e4:	6f2000ef          	jal	57d6 <mkdir>
    50e8:	f20556e3          	bgez	a0,5014 <linkoverflow+0x7e>
      printf("%s: mkdir(%s) failed\n", s, pn);
    50ec:	f7840613          	addi	a2,s0,-136
    50f0:	85ea                	mv	a1,s10
    50f2:	00003517          	auipc	a0,0x3
    50f6:	07e50513          	addi	a0,a0,126 # 8170 <malloc+0x24c8>
    50fa:	2f3000ef          	jal	5bec <printf>
      exit(1);
    50fe:	4505                	li	a0,1
    5100:	66e000ef          	jal	576e <exit>
      if (stat("/lof", &st) < 0) {
    5104:	f8840593          	addi	a1,s0,-120
    5108:	00003517          	auipc	a0,0x3
    510c:	04850513          	addi	a0,a0,72 # 8150 <malloc+0x24a8>
    5110:	4fc000ef          	jal	560c <stat>
    5114:	04054a63          	bltz	a0,5168 <linkoverflow+0x1d2>
      if (st.nlink >= 32767) {
    5118:	f9241683          	lh	a3,-110(s0)
    511c:	67a1                	lui	a5,0x8
    511e:	17fd                	addi	a5,a5,-1 # 7fff <malloc+0x2357>
    5120:	04f69e63          	bne	a3,a5,517c <linkoverflow+0x1e6>
      printf("%s: i=%d, pn=%s\n", s, i, pn);
    }
  }

  if (stat("/lof", &st) < 0) {
    5124:	f8840593          	addi	a1,s0,-120
    5128:	00003517          	auipc	a0,0x3
    512c:	02850513          	addi	a0,a0,40 # 8150 <malloc+0x24a8>
    5130:	4dc000ef          	jal	560c <stat>
    5134:	06054963          	bltz	a0,51a6 <linkoverflow+0x210>
    printf("%s: stat(/lof) failed\n", s);
    exit(1);
  }

  unlink("/lof");
    5138:	00003517          	auipc	a0,0x3
    513c:	01850513          	addi	a0,a0,24 # 8150 <malloc+0x24a8>
    5140:	67e000ef          	jal	57be <unlink>

  if (st.nlink < 0) {
    5144:	f9241603          	lh	a2,-110(s0)
    5148:	06064963          	bltz	a2,51ba <linkoverflow+0x224>
    printf("%s: negative link count: %d\n", s, st.nlink);
    exit(1);
  }
}
    514c:	60aa                	ld	ra,136(sp)
    514e:	640a                	ld	s0,128(sp)
    5150:	74e6                	ld	s1,120(sp)
    5152:	7946                	ld	s2,112(sp)
    5154:	79a6                	ld	s3,104(sp)
    5156:	7a06                	ld	s4,96(sp)
    5158:	6ae6                	ld	s5,88(sp)
    515a:	6b46                	ld	s6,80(sp)
    515c:	6ba6                	ld	s7,72(sp)
    515e:	6c06                	ld	s8,64(sp)
    5160:	7ce2                	ld	s9,56(sp)
    5162:	7d42                	ld	s10,48(sp)
    5164:	6149                	addi	sp,sp,144
    5166:	8082                	ret
        printf("%s: stat(/lof) failed\n", s);
    5168:	85ea                	mv	a1,s10
    516a:	00003517          	auipc	a0,0x3
    516e:	01e50513          	addi	a0,a0,30 # 8188 <malloc+0x24e0>
    5172:	27b000ef          	jal	5bec <printf>
        exit(1);
    5176:	4505                	li	a0,1
    5178:	5f6000ef          	jal	576e <exit>
      printf("%s: link failed after %d links (nlink=%d)\n", s, i, st.nlink);
    517c:	864a                	mv	a2,s2
    517e:	85ea                	mv	a1,s10
    5180:	00003517          	auipc	a0,0x3
    5184:	02050513          	addi	a0,a0,32 # 81a0 <malloc+0x24f8>
    5188:	265000ef          	jal	5bec <printf>
      exit(1);
    518c:	4505                	li	a0,1
    518e:	5e0000ef          	jal	576e <exit>
      printf("%s: i=%d, pn=%s\n", s, i, pn);
    5192:	86d2                	mv	a3,s4
    5194:	864a                	mv	a2,s2
    5196:	85ea                	mv	a1,s10
    5198:	00003517          	auipc	a0,0x3
    519c:	03850513          	addi	a0,a0,56 # 81d0 <malloc+0x2528>
    51a0:	24d000ef          	jal	5bec <printf>
    51a4:	b5f5                	j	5090 <linkoverflow+0xfa>
    printf("%s: stat(/lof) failed\n", s);
    51a6:	85ea                	mv	a1,s10
    51a8:	00003517          	auipc	a0,0x3
    51ac:	fe050513          	addi	a0,a0,-32 # 8188 <malloc+0x24e0>
    51b0:	23d000ef          	jal	5bec <printf>
    exit(1);
    51b4:	4505                	li	a0,1
    51b6:	5b8000ef          	jal	576e <exit>
    printf("%s: negative link count: %d\n", s, st.nlink);
    51ba:	85ea                	mv	a1,s10
    51bc:	00003517          	auipc	a0,0x3
    51c0:	02c50513          	addi	a0,a0,44 # 81e8 <malloc+0x2540>
    51c4:	229000ef          	jal	5bec <printf>
    exit(1);
    51c8:	4505                	li	a0,1
    51ca:	5a4000ef          	jal	576e <exit>

00000000000051ce <run>:

// run each test in its own process. run returns 1 if child's exit()
// indicates success.
int
run(void f(char *), char *s)
{
    51ce:	7179                	addi	sp,sp,-48
    51d0:	f406                	sd	ra,40(sp)
    51d2:	f022                	sd	s0,32(sp)
    51d4:	ec26                	sd	s1,24(sp)
    51d6:	e84a                	sd	s2,16(sp)
    51d8:	1800                	addi	s0,sp,48
    51da:	84aa                	mv	s1,a0
    51dc:	892e                	mv	s2,a1
  int pid;
  int xstatus;

  printf("test %s: ", s);
    51de:	00003517          	auipc	a0,0x3
    51e2:	02a50513          	addi	a0,a0,42 # 8208 <malloc+0x2560>
    51e6:	207000ef          	jal	5bec <printf>
  if ((pid = fork()) < 0) {
    51ea:	57c000ef          	jal	5766 <fork>
    51ee:	02054a63          	bltz	a0,5222 <run+0x54>
    printf("runtest: fork error\n");
    exit(1);
  }
  if (pid == 0) {
    51f2:	c129                	beqz	a0,5234 <run+0x66>
    f(s);
    exit(0);
  } else {
    wait(&xstatus);
    51f4:	fdc40513          	addi	a0,s0,-36
    51f8:	57e000ef          	jal	5776 <wait>
    if (xstatus != 0)
    51fc:	fdc42783          	lw	a5,-36(s0)
    5200:	cf9d                	beqz	a5,523e <run+0x70>
      printf("FAILED\n");
    5202:	00003517          	auipc	a0,0x3
    5206:	02e50513          	addi	a0,a0,46 # 8230 <malloc+0x2588>
    520a:	1e3000ef          	jal	5bec <printf>
    else
      printf("OK\n");
    return xstatus == 0;
    520e:	fdc42503          	lw	a0,-36(s0)
  }
}
    5212:	00153513          	seqz	a0,a0
    5216:	70a2                	ld	ra,40(sp)
    5218:	7402                	ld	s0,32(sp)
    521a:	64e2                	ld	s1,24(sp)
    521c:	6942                	ld	s2,16(sp)
    521e:	6145                	addi	sp,sp,48
    5220:	8082                	ret
    printf("runtest: fork error\n");
    5222:	00003517          	auipc	a0,0x3
    5226:	ff650513          	addi	a0,a0,-10 # 8218 <malloc+0x2570>
    522a:	1c3000ef          	jal	5bec <printf>
    exit(1);
    522e:	4505                	li	a0,1
    5230:	53e000ef          	jal	576e <exit>
    f(s);
    5234:	854a                	mv	a0,s2
    5236:	9482                	jalr	s1
    exit(0);
    5238:	4501                	li	a0,0
    523a:	534000ef          	jal	576e <exit>
      printf("OK\n");
    523e:	00003517          	auipc	a0,0x3
    5242:	ffa50513          	addi	a0,a0,-6 # 8238 <malloc+0x2590>
    5246:	1a7000ef          	jal	5bec <printf>
    524a:	b7d1                	j	520e <run+0x40>

000000000000524c <runtests>:

int
runtests(struct test *tests, char *justone, int continuous)
{
    524c:	7179                	addi	sp,sp,-48
    524e:	f406                	sd	ra,40(sp)
    5250:	f022                	sd	s0,32(sp)
    5252:	ec26                	sd	s1,24(sp)
    5254:	e44e                	sd	s3,8(sp)
    5256:	1800                	addi	s0,sp,48
    5258:	84aa                	mv	s1,a0
  int ntests = 0;
  for (struct test *t = tests; t->s != 0; t++) {
    525a:	6508                	ld	a0,8(a0)
    525c:	c125                	beqz	a0,52bc <runtests+0x70>
    525e:	e84a                	sd	s2,16(sp)
    5260:	e052                	sd	s4,0(sp)
    5262:	892e                	mv	s2,a1
    if ((justone == 0) || strcmp(t->s, justone) == 0) {
      ntests++;
      if (!run(t->f, t->s)) {
        if (continuous != 2) {
    5264:	1679                	addi	a2,a2,-2 # ffe <bigdir+0x10a>
    5266:	00c03a33          	snez	s4,a2
  int ntests = 0;
    526a:	4981                	li	s3,0
    526c:	a831                	j	5288 <runtests+0x3c>
      if (!run(t->f, t->s)) {
    526e:	648c                	ld	a1,8(s1)
    5270:	6088                	ld	a0,0(s1)
    5272:	f5dff0ef          	jal	51ce <run>
    5276:	00153513          	seqz	a0,a0
        if (continuous != 2) {
    527a:	00aa7533          	and	a0,s4,a0
    527e:	ed01                	bnez	a0,5296 <runtests+0x4a>
      ntests++;
    5280:	2985                	addiw	s3,s3,1
  for (struct test *t = tests; t->s != 0; t++) {
    5282:	04c1                	addi	s1,s1,16
    5284:	6488                	ld	a0,8(s1)
    5286:	c115                	beqz	a0,52aa <runtests+0x5e>
    if ((justone == 0) || strcmp(t->s, justone) == 0) {
    5288:	fe0903e3          	beqz	s2,526e <runtests+0x22>
    528c:	85ca                	mv	a1,s2
    528e:	25a000ef          	jal	54e8 <strcmp>
    5292:	f965                	bnez	a0,5282 <runtests+0x36>
    5294:	bfe9                	j	526e <runtests+0x22>
          printf("SOME TESTS FAILED\n");
    5296:	00003517          	auipc	a0,0x3
    529a:	faa50513          	addi	a0,a0,-86 # 8240 <malloc+0x2598>
    529e:	14f000ef          	jal	5bec <printf>
          return -1;
    52a2:	59fd                	li	s3,-1
    52a4:	6942                	ld	s2,16(sp)
    52a6:	6a02                	ld	s4,0(sp)
    52a8:	a019                	j	52ae <runtests+0x62>
    52aa:	6942                	ld	s2,16(sp)
    52ac:	6a02                	ld	s4,0(sp)
        }
      }
    }
  }
  return ntests;
}
    52ae:	854e                	mv	a0,s3
    52b0:	70a2                	ld	ra,40(sp)
    52b2:	7402                	ld	s0,32(sp)
    52b4:	64e2                	ld	s1,24(sp)
    52b6:	69a2                	ld	s3,8(sp)
    52b8:	6145                	addi	sp,sp,48
    52ba:	8082                	ret
  return ntests;
    52bc:	4981                	li	s3,0
    52be:	bfc5                	j	52ae <runtests+0x62>

00000000000052c0 <countfree>:

// use sbrk() to count how many free physical memory pages there are.
int
countfree()
{
    52c0:	7179                	addi	sp,sp,-48
    52c2:	f406                	sd	ra,40(sp)
    52c4:	f022                	sd	s0,32(sp)
    52c6:	ec26                	sd	s1,24(sp)
    52c8:	e84a                	sd	s2,16(sp)
    52ca:	e44e                	sd	s3,8(sp)
    52cc:	e052                	sd	s4,0(sp)
    52ce:	1800                	addi	s0,sp,48
  int n = 0;
  uint64 sz0 = (uint64)sbrk(0);
    52d0:	4501                	li	a0,0
    52d2:	468000ef          	jal	573a <sbrk>
    52d6:	8a2a                	mv	s4,a0
  int n = 0;
    52d8:	4481                	li	s1,0
  while (1) {
    char *a = sbrk(PGSIZE);
    52da:	6985                	lui	s3,0x1
    if (a == SBRK_ERROR) {
    52dc:	597d                	li	s2,-1
    char *a = sbrk(PGSIZE);
    52de:	854e                	mv	a0,s3
    52e0:	45a000ef          	jal	573a <sbrk>
    if (a == SBRK_ERROR) {
    52e4:	01250463          	beq	a0,s2,52ec <countfree+0x2c>
      break;
    }
    n += 1;
    52e8:	2485                	addiw	s1,s1,1
  while (1) {
    52ea:	bfd5                	j	52de <countfree+0x1e>
  }
  sbrk(-((uint64)sbrk(0) - sz0));
    52ec:	4501                	li	a0,0
    52ee:	44c000ef          	jal	573a <sbrk>
    52f2:	40aa053b          	subw	a0,s4,a0
    52f6:	444000ef          	jal	573a <sbrk>
  return n;
}
    52fa:	8526                	mv	a0,s1
    52fc:	70a2                	ld	ra,40(sp)
    52fe:	7402                	ld	s0,32(sp)
    5300:	64e2                	ld	s1,24(sp)
    5302:	6942                	ld	s2,16(sp)
    5304:	69a2                	ld	s3,8(sp)
    5306:	6a02                	ld	s4,0(sp)
    5308:	6145                	addi	sp,sp,48
    530a:	8082                	ret

000000000000530c <drivetests>:

int
drivetests(int quick, int continuous, char *justone)
{
    530c:	7159                	addi	sp,sp,-112
    530e:	f486                	sd	ra,104(sp)
    5310:	f0a2                	sd	s0,96(sp)
    5312:	eca6                	sd	s1,88(sp)
    5314:	e8ca                	sd	s2,80(sp)
    5316:	e4ce                	sd	s3,72(sp)
    5318:	e0d2                	sd	s4,64(sp)
    531a:	fc56                	sd	s5,56(sp)
    531c:	f85a                	sd	s6,48(sp)
    531e:	f45e                	sd	s7,40(sp)
    5320:	f062                	sd	s8,32(sp)
    5322:	ec66                	sd	s9,24(sp)
    5324:	e86a                	sd	s10,16(sp)
    5326:	e46e                	sd	s11,8(sp)
    5328:	1880                	addi	s0,sp,112
    532a:	8aaa                	mv	s5,a0
    532c:	89ae                	mv	s3,a1
    532e:	8a32                	mv	s4,a2
      printf("FAILED -- lost some free pages %d (out of %d)\n", free1, free0);
      if (continuous != 2) {
        return 1;
      }
    }
    if (justone != 0 && ntests == 0) {
    5330:	00c03cb3          	snez	s9,a2
    printf("usertests starting\n");
    5334:	00003c17          	auipc	s8,0x3
    5338:	f24c0c13          	addi	s8,s8,-220 # 8258 <malloc+0x25b0>
    n = runtests(quicktests, justone, continuous);
    533c:	00004b97          	auipc	s7,0x4
    5340:	cd4b8b93          	addi	s7,s7,-812 # 9010 <quicktests>
      if (continuous != 2) {
    5344:	4b09                	li	s6,2
      n = runtests(slowtests, justone, continuous);
    5346:	00004d17          	auipc	s10,0x4
    534a:	11ad0d13          	addi	s10,s10,282 # 9460 <slowtests>
      printf("FAILED -- lost some free pages %d (out of %d)\n", free1, free0);
    534e:	00003d97          	auipc	s11,0x3
    5352:	f42d8d93          	addi	s11,s11,-190 # 8290 <malloc+0x25e8>
    5356:	a80d                	j	5388 <drivetests+0x7c>
      if (continuous != 2) {
    5358:	09699563          	bne	s3,s6,53e2 <drivetests+0xd6>
    int ntests = 0;
    535c:	4481                	li	s1,0
    535e:	a099                	j	53a4 <drivetests+0x98>
        printf("usertests slow tests starting\n");
    5360:	00003517          	auipc	a0,0x3
    5364:	f1050513          	addi	a0,a0,-240 # 8270 <malloc+0x25c8>
    5368:	085000ef          	jal	5bec <printf>
    536c:	a081                	j	53ac <drivetests+0xa0>
        if (continuous != 2) {
    536e:	07699a63          	bne	s3,s6,53e2 <drivetests+0xd6>
    if ((free1 = countfree()) < free0) {
    5372:	f4fff0ef          	jal	52c0 <countfree>
    5376:	05254463          	blt	a0,s2,53be <drivetests+0xb2>
    if (justone != 0 && ntests == 0) {
    537a:	0014b493          	seqz	s1,s1
    537e:	009cf4b3          	and	s1,s9,s1
    5382:	e8b1                	bnez	s1,53d6 <drivetests+0xca>
      printf("NO TESTS EXECUTED\n");
      return 1;
    }
  } while (continuous);
    5384:	06098f63          	beqz	s3,5402 <drivetests+0xf6>
    printf("usertests starting\n");
    5388:	8562                	mv	a0,s8
    538a:	063000ef          	jal	5bec <printf>
    int free0 = countfree();
    538e:	f33ff0ef          	jal	52c0 <countfree>
    5392:	892a                	mv	s2,a0
    n = runtests(quicktests, justone, continuous);
    5394:	864e                	mv	a2,s3
    5396:	85d2                	mv	a1,s4
    5398:	855e                	mv	a0,s7
    539a:	eb3ff0ef          	jal	524c <runtests>
    539e:	84aa                	mv	s1,a0
    if (n < 0) {
    53a0:	fa054ce3          	bltz	a0,5358 <drivetests+0x4c>
    if (!quick) {
    53a4:	fc0a97e3          	bnez	s5,5372 <drivetests+0x66>
      if (justone == 0)
    53a8:	fa0a0ce3          	beqz	s4,5360 <drivetests+0x54>
      n = runtests(slowtests, justone, continuous);
    53ac:	864e                	mv	a2,s3
    53ae:	85d2                	mv	a1,s4
    53b0:	856a                	mv	a0,s10
    53b2:	e9bff0ef          	jal	524c <runtests>
      if (n < 0) {
    53b6:	fa054ce3          	bltz	a0,536e <drivetests+0x62>
        ntests += n;
    53ba:	9ca9                	addw	s1,s1,a0
    53bc:	bf5d                	j	5372 <drivetests+0x66>
      printf("FAILED -- lost some free pages %d (out of %d)\n", free1, free0);
    53be:	864a                	mv	a2,s2
    53c0:	85aa                	mv	a1,a0
    53c2:	856e                	mv	a0,s11
    53c4:	029000ef          	jal	5bec <printf>
      if (continuous != 2) {
    53c8:	01699d63          	bne	s3,s6,53e2 <drivetests+0xd6>
    if (justone != 0 && ntests == 0) {
    53cc:	0014b493          	seqz	s1,s1
    53d0:	009cf4b3          	and	s1,s9,s1
    53d4:	d8d5                	beqz	s1,5388 <drivetests+0x7c>
      printf("NO TESTS EXECUTED\n");
    53d6:	00003517          	auipc	a0,0x3
    53da:	eea50513          	addi	a0,a0,-278 # 82c0 <malloc+0x2618>
    53de:	00f000ef          	jal	5bec <printf>
        return 1;
    53e2:	4505                	li	a0,1
  return 0;
}
    53e4:	70a6                	ld	ra,104(sp)
    53e6:	7406                	ld	s0,96(sp)
    53e8:	64e6                	ld	s1,88(sp)
    53ea:	6946                	ld	s2,80(sp)
    53ec:	69a6                	ld	s3,72(sp)
    53ee:	6a06                	ld	s4,64(sp)
    53f0:	7ae2                	ld	s5,56(sp)
    53f2:	7b42                	ld	s6,48(sp)
    53f4:	7ba2                	ld	s7,40(sp)
    53f6:	7c02                	ld	s8,32(sp)
    53f8:	6ce2                	ld	s9,24(sp)
    53fa:	6d42                	ld	s10,16(sp)
    53fc:	6da2                	ld	s11,8(sp)
    53fe:	6165                	addi	sp,sp,112
    5400:	8082                	ret
  return 0;
    5402:	854e                	mv	a0,s3
    5404:	b7c5                	j	53e4 <drivetests+0xd8>

0000000000005406 <main>:

int
main(int argc, char *argv[])
{
    5406:	1101                	addi	sp,sp,-32
    5408:	ec06                	sd	ra,24(sp)
    540a:	e822                	sd	s0,16(sp)
    540c:	e426                	sd	s1,8(sp)
    540e:	e04a                	sd	s2,0(sp)
    5410:	1000                	addi	s0,sp,32
    5412:	84aa                	mv	s1,a0
  int continuous = 0;
  int quick = 0;
  char *justone = 0;

  if (argc == 2 && strcmp(argv[1], "-q") == 0) {
    5414:	4789                	li	a5,2
    5416:	00f50e63          	beq	a0,a5,5432 <main+0x2c>
    continuous = 1;
  } else if (argc == 2 && strcmp(argv[1], "-C") == 0) {
    continuous = 2;
  } else if (argc == 2 && argv[1][0] != '-') {
    justone = argv[1];
  } else if (argc > 1) {
    541a:	4785                	li	a5,1
    541c:	06a7c663          	blt	a5,a0,5488 <main+0x82>
  char *justone = 0;
    5420:	4601                	li	a2,0
  int quick = 0;
    5422:	4501                	li	a0,0
  int continuous = 0;
    5424:	4581                	li	a1,0
    printf("Usage: usertests [-c] [-C] [-q] [testname]\n");
    exit(1);
  }
  if (drivetests(quick, continuous, justone)) {
    5426:	ee7ff0ef          	jal	530c <drivetests>
    542a:	cd35                	beqz	a0,54a6 <main+0xa0>
    exit(1);
    542c:	4505                	li	a0,1
    542e:	340000ef          	jal	576e <exit>
    5432:	892e                	mv	s2,a1
  if (argc == 2 && strcmp(argv[1], "-q") == 0) {
    5434:	00003597          	auipc	a1,0x3
    5438:	ea458593          	addi	a1,a1,-348 # 82d8 <malloc+0x2630>
    543c:	00893503          	ld	a0,8(s2)
    5440:	0a8000ef          	jal	54e8 <strcmp>
    5444:	85aa                	mv	a1,a0
    5446:	e501                	bnez	a0,544e <main+0x48>
  char *justone = 0;
    5448:	4601                	li	a2,0
    quick = 1;
    544a:	4505                	li	a0,1
    544c:	bfe9                	j	5426 <main+0x20>
  } else if (argc == 2 && strcmp(argv[1], "-c") == 0) {
    544e:	00003597          	auipc	a1,0x3
    5452:	e9258593          	addi	a1,a1,-366 # 82e0 <malloc+0x2638>
    5456:	00893503          	ld	a0,8(s2)
    545a:	08e000ef          	jal	54e8 <strcmp>
    545e:	cd15                	beqz	a0,549a <main+0x94>
  } else if (argc == 2 && strcmp(argv[1], "-C") == 0) {
    5460:	00003597          	auipc	a1,0x3
    5464:	ed058593          	addi	a1,a1,-304 # 8330 <malloc+0x2688>
    5468:	00893503          	ld	a0,8(s2)
    546c:	07c000ef          	jal	54e8 <strcmp>
    5470:	c905                	beqz	a0,54a0 <main+0x9a>
  } else if (argc == 2 && argv[1][0] != '-') {
    5472:	00893603          	ld	a2,8(s2)
    5476:	00064703          	lbu	a4,0(a2)
    547a:	02d00793          	li	a5,45
    547e:	00f70563          	beq	a4,a5,5488 <main+0x82>
  int quick = 0;
    5482:	4501                	li	a0,0
  int continuous = 0;
    5484:	4581                	li	a1,0
    5486:	b745                	j	5426 <main+0x20>
    printf("Usage: usertests [-c] [-C] [-q] [testname]\n");
    5488:	00003517          	auipc	a0,0x3
    548c:	e6050513          	addi	a0,a0,-416 # 82e8 <malloc+0x2640>
    5490:	75c000ef          	jal	5bec <printf>
    exit(1);
    5494:	4505                	li	a0,1
    5496:	2d8000ef          	jal	576e <exit>
  char *justone = 0;
    549a:	4601                	li	a2,0
    continuous = 1;
    549c:	4585                	li	a1,1
    549e:	b761                	j	5426 <main+0x20>
    continuous = 2;
    54a0:	85a6                	mv	a1,s1
  char *justone = 0;
    54a2:	4601                	li	a2,0
    54a4:	b749                	j	5426 <main+0x20>
  }
  printf("ALL TESTS PASSED\n");
    54a6:	00003517          	auipc	a0,0x3
    54aa:	e7250513          	addi	a0,a0,-398 # 8318 <malloc+0x2670>
    54ae:	73e000ef          	jal	5bec <printf>
  exit(0);
    54b2:	4501                	li	a0,0
    54b4:	2ba000ef          	jal	576e <exit>

00000000000054b8 <start>:
//
// wrapper so that it's OK if main() does not call exit().
//
void
start(int argc, char **argv)
{
    54b8:	1141                	addi	sp,sp,-16
    54ba:	e406                	sd	ra,8(sp)
    54bc:	e022                	sd	s0,0(sp)
    54be:	0800                	addi	s0,sp,16
  int r;
  extern int main(int argc, char **argv);
  r = main(argc, argv);
    54c0:	f47ff0ef          	jal	5406 <main>
  exit(r);
    54c4:	2aa000ef          	jal	576e <exit>

00000000000054c8 <strcpy>:
}

char *
strcpy(char *s, const char *t)
{
    54c8:	1141                	addi	sp,sp,-16
    54ca:	e406                	sd	ra,8(sp)
    54cc:	e022                	sd	s0,0(sp)
    54ce:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while ((*s++ = *t++) != 0)
    54d0:	87aa                	mv	a5,a0
    54d2:	0585                	addi	a1,a1,1
    54d4:	0785                	addi	a5,a5,1
    54d6:	fff5c703          	lbu	a4,-1(a1)
    54da:	fee78fa3          	sb	a4,-1(a5)
    54de:	fb75                	bnez	a4,54d2 <strcpy+0xa>
    ;
  return os;
}
    54e0:	60a2                	ld	ra,8(sp)
    54e2:	6402                	ld	s0,0(sp)
    54e4:	0141                	addi	sp,sp,16
    54e6:	8082                	ret

00000000000054e8 <strcmp>:

int
strcmp(const char *p, const char *q)
{
    54e8:	1141                	addi	sp,sp,-16
    54ea:	e406                	sd	ra,8(sp)
    54ec:	e022                	sd	s0,0(sp)
    54ee:	0800                	addi	s0,sp,16
  while (*p && *p == *q)
    54f0:	00054783          	lbu	a5,0(a0)
    54f4:	cb91                	beqz	a5,5508 <strcmp+0x20>
    54f6:	0005c703          	lbu	a4,0(a1)
    54fa:	00f71763          	bne	a4,a5,5508 <strcmp+0x20>
    p++, q++;
    54fe:	0505                	addi	a0,a0,1
    5500:	0585                	addi	a1,a1,1
  while (*p && *p == *q)
    5502:	00054783          	lbu	a5,0(a0)
    5506:	fbe5                	bnez	a5,54f6 <strcmp+0xe>
  return (uchar)*p - (uchar)*q;
    5508:	0005c503          	lbu	a0,0(a1)
}
    550c:	40a7853b          	subw	a0,a5,a0
    5510:	60a2                	ld	ra,8(sp)
    5512:	6402                	ld	s0,0(sp)
    5514:	0141                	addi	sp,sp,16
    5516:	8082                	ret

0000000000005518 <strlen>:

uint
strlen(const char *s)
{
    5518:	1141                	addi	sp,sp,-16
    551a:	e406                	sd	ra,8(sp)
    551c:	e022                	sd	s0,0(sp)
    551e:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
    5520:	00054783          	lbu	a5,0(a0)
    5524:	cf91                	beqz	a5,5540 <strlen+0x28>
    5526:	00150793          	addi	a5,a0,1
    552a:	86be                	mv	a3,a5
    552c:	0785                	addi	a5,a5,1
    552e:	fff7c703          	lbu	a4,-1(a5)
    5532:	ff65                	bnez	a4,552a <strlen+0x12>
    5534:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
    5538:	60a2                	ld	ra,8(sp)
    553a:	6402                	ld	s0,0(sp)
    553c:	0141                	addi	sp,sp,16
    553e:	8082                	ret
  for (n = 0; s[n]; n++)
    5540:	4501                	li	a0,0
    5542:	bfdd                	j	5538 <strlen+0x20>

0000000000005544 <memset>:

void *
memset(void *dst, int c, uint n)
{
    5544:	1141                	addi	sp,sp,-16
    5546:	e406                	sd	ra,8(sp)
    5548:	e022                	sd	s0,0(sp)
    554a:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
    554c:	ca19                	beqz	a2,5562 <memset+0x1e>
    554e:	87aa                	mv	a5,a0
    5550:	1602                	slli	a2,a2,0x20
    5552:	9201                	srli	a2,a2,0x20
    5554:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    5558:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
    555c:	0785                	addi	a5,a5,1
    555e:	fee79de3          	bne	a5,a4,5558 <memset+0x14>
  }
  return dst;
}
    5562:	60a2                	ld	ra,8(sp)
    5564:	6402                	ld	s0,0(sp)
    5566:	0141                	addi	sp,sp,16
    5568:	8082                	ret

000000000000556a <strchr>:

char *
strchr(const char *s, char c)
{
    556a:	1141                	addi	sp,sp,-16
    556c:	e406                	sd	ra,8(sp)
    556e:	e022                	sd	s0,0(sp)
    5570:	0800                	addi	s0,sp,16
  for (; *s; s++)
    5572:	00054783          	lbu	a5,0(a0)
    5576:	c799                	beqz	a5,5584 <strchr+0x1a>
    if (*s == c)
    5578:	00f58763          	beq	a1,a5,5586 <strchr+0x1c>
  for (; *s; s++)
    557c:	0505                	addi	a0,a0,1
    557e:	00054783          	lbu	a5,0(a0)
    5582:	fbfd                	bnez	a5,5578 <strchr+0xe>
      return (char *)s;
  return 0;
    5584:	4501                	li	a0,0
}
    5586:	60a2                	ld	ra,8(sp)
    5588:	6402                	ld	s0,0(sp)
    558a:	0141                	addi	sp,sp,16
    558c:	8082                	ret

000000000000558e <gets>:

char *
gets(char *buf, int max)
{
    558e:	711d                	addi	sp,sp,-96
    5590:	ec86                	sd	ra,88(sp)
    5592:	e8a2                	sd	s0,80(sp)
    5594:	e4a6                	sd	s1,72(sp)
    5596:	e0ca                	sd	s2,64(sp)
    5598:	fc4e                	sd	s3,56(sp)
    559a:	f852                	sd	s4,48(sp)
    559c:	f456                	sd	s5,40(sp)
    559e:	f05a                	sd	s6,32(sp)
    55a0:	ec5e                	sd	s7,24(sp)
    55a2:	e862                	sd	s8,16(sp)
    55a4:	1080                	addi	s0,sp,96
    55a6:	8baa                	mv	s7,a0
    55a8:	8a2e                	mv	s4,a1
  int i, cc;
  char c;

  for (i = 0; i + 1 < max;) {
    55aa:	892a                	mv	s2,a0
    55ac:	4481                	li	s1,0
    cc = read(0, &c, 1);
    55ae:	faf40b13          	addi	s6,s0,-81
    55b2:	4a85                	li	s5,1
  for (i = 0; i + 1 < max;) {
    55b4:	8c26                	mv	s8,s1
    55b6:	0014899b          	addiw	s3,s1,1
    55ba:	84ce                	mv	s1,s3
    55bc:	0349d863          	bge	s3,s4,55ec <gets+0x5e>
    cc = read(0, &c, 1);
    55c0:	8656                	mv	a2,s5
    55c2:	85da                	mv	a1,s6
    55c4:	4501                	li	a0,0
    55c6:	1c0000ef          	jal	5786 <read>
    if (cc < 1)
    55ca:	02a05163          	blez	a0,55ec <gets+0x5e>
      break;
    buf[i++] = c;
    55ce:	faf44783          	lbu	a5,-81(s0)
    55d2:	00f90023          	sb	a5,0(s2)
    if (c == '\n' || c == '\r')
    55d6:	0905                	addi	s2,s2,1
    55d8:	ff678713          	addi	a4,a5,-10
    55dc:	00173713          	seqz	a4,a4
    55e0:	17cd                	addi	a5,a5,-13
    55e2:	0017b793          	seqz	a5,a5
    55e6:	8fd9                	or	a5,a5,a4
    55e8:	d7f1                	beqz	a5,55b4 <gets+0x26>
    buf[i++] = c;
    55ea:	8c4e                	mv	s8,s3
      break;
  }
  buf[i] = '\0';
    55ec:	9c5e                	add	s8,s8,s7
    55ee:	000c0023          	sb	zero,0(s8)
  return buf;
}
    55f2:	855e                	mv	a0,s7
    55f4:	60e6                	ld	ra,88(sp)
    55f6:	6446                	ld	s0,80(sp)
    55f8:	64a6                	ld	s1,72(sp)
    55fa:	6906                	ld	s2,64(sp)
    55fc:	79e2                	ld	s3,56(sp)
    55fe:	7a42                	ld	s4,48(sp)
    5600:	7aa2                	ld	s5,40(sp)
    5602:	7b02                	ld	s6,32(sp)
    5604:	6be2                	ld	s7,24(sp)
    5606:	6c42                	ld	s8,16(sp)
    5608:	6125                	addi	sp,sp,96
    560a:	8082                	ret

000000000000560c <stat>:

int
stat(const char *n, struct stat *st)
{
    560c:	1101                	addi	sp,sp,-32
    560e:	ec06                	sd	ra,24(sp)
    5610:	e822                	sd	s0,16(sp)
    5612:	e04a                	sd	s2,0(sp)
    5614:	1000                	addi	s0,sp,32
    5616:	892e                	mv	s2,a1
  int fd;
  int r;

  fd = open(n, O_RDONLY);
    5618:	4581                	li	a1,0
    561a:	194000ef          	jal	57ae <open>
  if (fd < 0)
    561e:	02054263          	bltz	a0,5642 <stat+0x36>
    5622:	e426                	sd	s1,8(sp)
    5624:	84aa                	mv	s1,a0
    return -1;
  r = fstat(fd, st);
    5626:	85ca                	mv	a1,s2
    5628:	19e000ef          	jal	57c6 <fstat>
    562c:	892a                	mv	s2,a0
  close(fd);
    562e:	8526                	mv	a0,s1
    5630:	166000ef          	jal	5796 <close>
  return r;
    5634:	64a2                	ld	s1,8(sp)
}
    5636:	854a                	mv	a0,s2
    5638:	60e2                	ld	ra,24(sp)
    563a:	6442                	ld	s0,16(sp)
    563c:	6902                	ld	s2,0(sp)
    563e:	6105                	addi	sp,sp,32
    5640:	8082                	ret
    return -1;
    5642:	57fd                	li	a5,-1
    5644:	893e                	mv	s2,a5
    5646:	bfc5                	j	5636 <stat+0x2a>

0000000000005648 <atoi>:

int
atoi(const char *s)
{
    5648:	1141                	addi	sp,sp,-16
    564a:	e406                	sd	ra,8(sp)
    564c:	e022                	sd	s0,0(sp)
    564e:	0800                	addi	s0,sp,16
  int n;

  n = 0;
  while ('0' <= *s && *s <= '9')
    5650:	00054683          	lbu	a3,0(a0)
    5654:	fd06879b          	addiw	a5,a3,-48
    5658:	0ff7f793          	zext.b	a5,a5
    565c:	4625                	li	a2,9
    565e:	02f66963          	bltu	a2,a5,5690 <atoi+0x48>
    5662:	872a                	mv	a4,a0
  n = 0;
    5664:	4501                	li	a0,0
    n = n * 10 + *s++ - '0';
    5666:	0705                	addi	a4,a4,1 # 1000001 <base+0xff0309>
    5668:	0025179b          	slliw	a5,a0,0x2
    566c:	9fa9                	addw	a5,a5,a0
    566e:	0017979b          	slliw	a5,a5,0x1
    5672:	9fb5                	addw	a5,a5,a3
    5674:	fd07851b          	addiw	a0,a5,-48
  while ('0' <= *s && *s <= '9')
    5678:	00074683          	lbu	a3,0(a4)
    567c:	fd06879b          	addiw	a5,a3,-48
    5680:	0ff7f793          	zext.b	a5,a5
    5684:	fef671e3          	bgeu	a2,a5,5666 <atoi+0x1e>
  return n;
}
    5688:	60a2                	ld	ra,8(sp)
    568a:	6402                	ld	s0,0(sp)
    568c:	0141                	addi	sp,sp,16
    568e:	8082                	ret
  n = 0;
    5690:	4501                	li	a0,0
    5692:	bfdd                	j	5688 <atoi+0x40>

0000000000005694 <memmove>:

void *
memmove(void *vdst, const void *vsrc, int n)
{
    5694:	1141                	addi	sp,sp,-16
    5696:	e406                	sd	ra,8(sp)
    5698:	e022                	sd	s0,0(sp)
    569a:	0800                	addi	s0,sp,16
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  if (src > dst) {
    569c:	02b57563          	bgeu	a0,a1,56c6 <memmove+0x32>
    while (n-- > 0)
    56a0:	00c05f63          	blez	a2,56be <memmove+0x2a>
    56a4:	1602                	slli	a2,a2,0x20
    56a6:	9201                	srli	a2,a2,0x20
    56a8:	00c507b3          	add	a5,a0,a2
  dst = vdst;
    56ac:	872a                	mv	a4,a0
      *dst++ = *src++;
    56ae:	0585                	addi	a1,a1,1
    56b0:	0705                	addi	a4,a4,1
    56b2:	fff5c683          	lbu	a3,-1(a1)
    56b6:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
    56ba:	fee79ae3          	bne	a5,a4,56ae <memmove+0x1a>
    src += n;
    while (n-- > 0)
      *--dst = *--src;
  }
  return vdst;
}
    56be:	60a2                	ld	ra,8(sp)
    56c0:	6402                	ld	s0,0(sp)
    56c2:	0141                	addi	sp,sp,16
    56c4:	8082                	ret
    while (n-- > 0)
    56c6:	fec05ce3          	blez	a2,56be <memmove+0x2a>
    dst += n;
    56ca:	00c50733          	add	a4,a0,a2
    src += n;
    56ce:	95b2                	add	a1,a1,a2
    56d0:	fff6079b          	addiw	a5,a2,-1
    56d4:	1782                	slli	a5,a5,0x20
    56d6:	9381                	srli	a5,a5,0x20
    56d8:	fff7c793          	not	a5,a5
    56dc:	97ba                	add	a5,a5,a4
      *--dst = *--src;
    56de:	15fd                	addi	a1,a1,-1
    56e0:	177d                	addi	a4,a4,-1
    56e2:	0005c683          	lbu	a3,0(a1)
    56e6:	00d70023          	sb	a3,0(a4)
    while (n-- > 0)
    56ea:	fef71ae3          	bne	a4,a5,56de <memmove+0x4a>
    56ee:	bfc1                	j	56be <memmove+0x2a>

00000000000056f0 <memcmp>:

int
memcmp(const void *s1, const void *s2, uint n)
{
    56f0:	1141                	addi	sp,sp,-16
    56f2:	e406                	sd	ra,8(sp)
    56f4:	e022                	sd	s0,0(sp)
    56f6:	0800                	addi	s0,sp,16
  const char *p1 = s1, *p2 = s2;
  while (n-- > 0) {
    56f8:	ce19                	beqz	a2,5716 <memcmp+0x26>
    56fa:	1602                	slli	a2,a2,0x20
    56fc:	9201                	srli	a2,a2,0x20
    56fe:	00c506b3          	add	a3,a0,a2
    if (*p1 != *p2) {
    5702:	00054783          	lbu	a5,0(a0)
    5706:	0005c703          	lbu	a4,0(a1)
    570a:	00e79b63          	bne	a5,a4,5720 <memcmp+0x30>
      return *p1 - *p2;
    }
    p1++;
    570e:	0505                	addi	a0,a0,1
    p2++;
    5710:	0585                	addi	a1,a1,1
  while (n-- > 0) {
    5712:	fed518e3          	bne	a0,a3,5702 <memcmp+0x12>
  }
  return 0;
    5716:	4501                	li	a0,0
}
    5718:	60a2                	ld	ra,8(sp)
    571a:	6402                	ld	s0,0(sp)
    571c:	0141                	addi	sp,sp,16
    571e:	8082                	ret
      return *p1 - *p2;
    5720:	40e7853b          	subw	a0,a5,a4
    5724:	bfd5                	j	5718 <memcmp+0x28>

0000000000005726 <memcpy>:

void *
memcpy(void *dst, const void *src, uint n)
{
    5726:	1141                	addi	sp,sp,-16
    5728:	e406                	sd	ra,8(sp)
    572a:	e022                	sd	s0,0(sp)
    572c:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
    572e:	f67ff0ef          	jal	5694 <memmove>
}
    5732:	60a2                	ld	ra,8(sp)
    5734:	6402                	ld	s0,0(sp)
    5736:	0141                	addi	sp,sp,16
    5738:	8082                	ret

000000000000573a <sbrk>:

char *
sbrk(int n)
{
    573a:	1141                	addi	sp,sp,-16
    573c:	e406                	sd	ra,8(sp)
    573e:	e022                	sd	s0,0(sp)
    5740:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_EAGER);
    5742:	4585                	li	a1,1
    5744:	0b2000ef          	jal	57f6 <sys_sbrk>
}
    5748:	60a2                	ld	ra,8(sp)
    574a:	6402                	ld	s0,0(sp)
    574c:	0141                	addi	sp,sp,16
    574e:	8082                	ret

0000000000005750 <sbrklazy>:

char *
sbrklazy(int n)
{
    5750:	1141                	addi	sp,sp,-16
    5752:	e406                	sd	ra,8(sp)
    5754:	e022                	sd	s0,0(sp)
    5756:	0800                	addi	s0,sp,16
  return sys_sbrk(n, SBRK_LAZY);
    5758:	4589                	li	a1,2
    575a:	09c000ef          	jal	57f6 <sys_sbrk>
}
    575e:	60a2                	ld	ra,8(sp)
    5760:	6402                	ld	s0,0(sp)
    5762:	0141                	addi	sp,sp,16
    5764:	8082                	ret

0000000000005766 <fork>:
# generated by usys.pl - do not edit
#include "kernel/syscall.h"
.global fork
fork:
 li a7, SYS_fork
    5766:	4885                	li	a7,1
 ecall
    5768:	00000073          	ecall
 ret
    576c:	8082                	ret

000000000000576e <exit>:
.global exit
exit:
 li a7, SYS_exit
    576e:	4889                	li	a7,2
 ecall
    5770:	00000073          	ecall
 ret
    5774:	8082                	ret

0000000000005776 <wait>:
.global wait
wait:
 li a7, SYS_wait
    5776:	488d                	li	a7,3
 ecall
    5778:	00000073          	ecall
 ret
    577c:	8082                	ret

000000000000577e <pipe>:
.global pipe
pipe:
 li a7, SYS_pipe
    577e:	4891                	li	a7,4
 ecall
    5780:	00000073          	ecall
 ret
    5784:	8082                	ret

0000000000005786 <read>:
.global read
read:
 li a7, SYS_read
    5786:	4895                	li	a7,5
 ecall
    5788:	00000073          	ecall
 ret
    578c:	8082                	ret

000000000000578e <write>:
.global write
write:
 li a7, SYS_write
    578e:	48c1                	li	a7,16
 ecall
    5790:	00000073          	ecall
 ret
    5794:	8082                	ret

0000000000005796 <close>:
.global close
close:
 li a7, SYS_close
    5796:	48d5                	li	a7,21
 ecall
    5798:	00000073          	ecall
 ret
    579c:	8082                	ret

000000000000579e <kill>:
.global kill
kill:
 li a7, SYS_kill
    579e:	4899                	li	a7,6
 ecall
    57a0:	00000073          	ecall
 ret
    57a4:	8082                	ret

00000000000057a6 <exec>:
.global exec
exec:
 li a7, SYS_exec
    57a6:	489d                	li	a7,7
 ecall
    57a8:	00000073          	ecall
 ret
    57ac:	8082                	ret

00000000000057ae <open>:
.global open
open:
 li a7, SYS_open
    57ae:	48bd                	li	a7,15
 ecall
    57b0:	00000073          	ecall
 ret
    57b4:	8082                	ret

00000000000057b6 <mknod>:
.global mknod
mknod:
 li a7, SYS_mknod
    57b6:	48c5                	li	a7,17
 ecall
    57b8:	00000073          	ecall
 ret
    57bc:	8082                	ret

00000000000057be <unlink>:
.global unlink
unlink:
 li a7, SYS_unlink
    57be:	48c9                	li	a7,18
 ecall
    57c0:	00000073          	ecall
 ret
    57c4:	8082                	ret

00000000000057c6 <fstat>:
.global fstat
fstat:
 li a7, SYS_fstat
    57c6:	48a1                	li	a7,8
 ecall
    57c8:	00000073          	ecall
 ret
    57cc:	8082                	ret

00000000000057ce <link>:
.global link
link:
 li a7, SYS_link
    57ce:	48cd                	li	a7,19
 ecall
    57d0:	00000073          	ecall
 ret
    57d4:	8082                	ret

00000000000057d6 <mkdir>:
.global mkdir
mkdir:
 li a7, SYS_mkdir
    57d6:	48d1                	li	a7,20
 ecall
    57d8:	00000073          	ecall
 ret
    57dc:	8082                	ret

00000000000057de <chdir>:
.global chdir
chdir:
 li a7, SYS_chdir
    57de:	48a5                	li	a7,9
 ecall
    57e0:	00000073          	ecall
 ret
    57e4:	8082                	ret

00000000000057e6 <dup>:
.global dup
dup:
 li a7, SYS_dup
    57e6:	48a9                	li	a7,10
 ecall
    57e8:	00000073          	ecall
 ret
    57ec:	8082                	ret

00000000000057ee <getpid>:
.global getpid
getpid:
 li a7, SYS_getpid
    57ee:	48ad                	li	a7,11
 ecall
    57f0:	00000073          	ecall
 ret
    57f4:	8082                	ret

00000000000057f6 <sys_sbrk>:
.global sys_sbrk
sys_sbrk:
 li a7, SYS_sbrk
    57f6:	48b1                	li	a7,12
 ecall
    57f8:	00000073          	ecall
 ret
    57fc:	8082                	ret

00000000000057fe <pause>:
.global pause
pause:
 li a7, SYS_pause
    57fe:	48b5                	li	a7,13
 ecall
    5800:	00000073          	ecall
 ret
    5804:	8082                	ret

0000000000005806 <uptime>:
.global uptime
uptime:
 li a7, SYS_uptime
    5806:	48b9                	li	a7,14
 ecall
    5808:	00000073          	ecall
 ret
    580c:	8082                	ret

000000000000580e <sync>:
.global sync
sync:
 li a7, SYS_sync
    580e:	48d9                	li	a7,22
 ecall
    5810:	00000073          	ecall
 ret
    5814:	8082                	ret

0000000000005816 <trace>:
.global trace
trace:
 li a7, SYS_trace
    5816:	48e9                	li	a7,26
 ecall
    5818:	00000073          	ecall
 ret
    581c:	8082                	ret

000000000000581e <sysinfo>:
.global sysinfo
sysinfo:
 li a7, SYS_sysinfo
    581e:	48e1                	li	a7,24
 ecall
    5820:	00000073          	ecall
 ret
    5824:	8082                	ret

0000000000005826 <getprocs>:
.global getprocs
getprocs:
 li a7, SYS_getprocs
    5826:	48e5                	li	a7,25
 ecall
    5828:	00000073          	ecall
 ret
    582c:	8082                	ret

000000000000582e <getpinfo>:
.global getpinfo
getpinfo:
 li a7, SYS_getpinfo
    582e:	48dd                	li	a7,23
 ecall
    5830:	00000073          	ecall
 ret
    5834:	8082                	ret

0000000000005836 <putc>:

static char digits[] = "0123456789ABCDEF";

static void
putc(int fd, char c)
{
    5836:	1101                	addi	sp,sp,-32
    5838:	ec06                	sd	ra,24(sp)
    583a:	e822                	sd	s0,16(sp)
    583c:	1000                	addi	s0,sp,32
    583e:	feb407a3          	sb	a1,-17(s0)
  write(fd, &c, 1);
    5842:	4605                	li	a2,1
    5844:	fef40593          	addi	a1,s0,-17
    5848:	f47ff0ef          	jal	578e <write>
}
    584c:	60e2                	ld	ra,24(sp)
    584e:	6442                	ld	s0,16(sp)
    5850:	6105                	addi	sp,sp,32
    5852:	8082                	ret

0000000000005854 <printint>:

static void
printint(int fd, long long xx, int base, int sgn)
{
    5854:	715d                	addi	sp,sp,-80
    5856:	e486                	sd	ra,72(sp)
    5858:	e0a2                	sd	s0,64(sp)
    585a:	f84a                	sd	s2,48(sp)
    585c:	f44e                	sd	s3,40(sp)
    585e:	0880                	addi	s0,sp,80
    5860:	892a                	mv	s2,a0
  char buf[20];
  int i, neg;
  unsigned long long x;

  neg = 0;
  if (sgn && xx < 0) {
    5862:	00d036b3          	snez	a3,a3
    5866:	03f5d793          	srli	a5,a1,0x3f
    586a:	8efd                	and	a3,a3,a5
  neg = 0;
    586c:	4301                	li	t1,0
  if (sgn && xx < 0) {
    586e:	c681                	beqz	a3,5876 <printint+0x22>
    neg = 1;
    x = -xx;
    5870:	40b005b3          	neg	a1,a1
    neg = 1;
    5874:	4305                	li	t1,1
  } else {
    x = xx;
  }

  i = 0;
    5876:	fb840993          	addi	s3,s0,-72
  neg = 0;
    587a:	86ce                	mv	a3,s3
  i = 0;
    587c:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
    587e:	00003817          	auipc	a6,0x3
    5882:	f1a80813          	addi	a6,a6,-230 # 8798 <digits>
    5886:	88ba                	mv	a7,a4
    5888:	0017051b          	addiw	a0,a4,1
    588c:	872a                	mv	a4,a0
    588e:	02c5f7b3          	remu	a5,a1,a2
    5892:	97c2                	add	a5,a5,a6
    5894:	0007c783          	lbu	a5,0(a5)
    5898:	00f68023          	sb	a5,0(a3)
  } while ((x /= base) != 0);
    589c:	87ae                	mv	a5,a1
    589e:	02c5d5b3          	divu	a1,a1,a2
    58a2:	0685                	addi	a3,a3,1
    58a4:	fec7f1e3          	bgeu	a5,a2,5886 <printint+0x32>
  if (neg)
    58a8:	00030b63          	beqz	t1,58be <printint+0x6a>
    buf[i++] = '-';
    58ac:	fd040793          	addi	a5,s0,-48
    58b0:	953e                	add	a0,a0,a5
    58b2:	02d00793          	li	a5,45
    58b6:	fef50423          	sb	a5,-24(a0)
    58ba:	0028871b          	addiw	a4,a7,2

  while (--i >= 0)
    58be:	02e05563          	blez	a4,58e8 <printint+0x94>
    58c2:	fc26                	sd	s1,56(sp)
    58c4:	377d                	addiw	a4,a4,-1
    58c6:	00e984b3          	add	s1,s3,a4
    58ca:	19fd                	addi	s3,s3,-1 # fff <bigdir+0x10b>
    58cc:	99ba                	add	s3,s3,a4
    58ce:	1702                	slli	a4,a4,0x20
    58d0:	9301                	srli	a4,a4,0x20
    58d2:	40e989b3          	sub	s3,s3,a4
    putc(fd, buf[i]);
    58d6:	0004c583          	lbu	a1,0(s1)
    58da:	854a                	mv	a0,s2
    58dc:	f5bff0ef          	jal	5836 <putc>
  while (--i >= 0)
    58e0:	14fd                	addi	s1,s1,-1
    58e2:	ff349ae3          	bne	s1,s3,58d6 <printint+0x82>
    58e6:	74e2                	ld	s1,56(sp)
}
    58e8:	60a6                	ld	ra,72(sp)
    58ea:	6406                	ld	s0,64(sp)
    58ec:	7942                	ld	s2,48(sp)
    58ee:	79a2                	ld	s3,40(sp)
    58f0:	6161                	addi	sp,sp,80
    58f2:	8082                	ret

00000000000058f4 <vprintf>:
}

// Print to the given fd. Only understands %d, %x, %p, %c, %s.
void
vprintf(int fd, const char *fmt, va_list ap)
{
    58f4:	711d                	addi	sp,sp,-96
    58f6:	ec86                	sd	ra,88(sp)
    58f8:	e8a2                	sd	s0,80(sp)
    58fa:	e4a6                	sd	s1,72(sp)
    58fc:	1080                	addi	s0,sp,96
  char *s;
  int c0, c1, c2, i, state;

  state = 0;
  for (i = 0; fmt[i]; i++) {
    58fe:	0005c483          	lbu	s1,0(a1)
    5902:	2a048063          	beqz	s1,5ba2 <vprintf+0x2ae>
    5906:	e0ca                	sd	s2,64(sp)
    5908:	fc4e                	sd	s3,56(sp)
    590a:	f852                	sd	s4,48(sp)
    590c:	f456                	sd	s5,40(sp)
    590e:	f05a                	sd	s6,32(sp)
    5910:	ec5e                	sd	s7,24(sp)
    5912:	e862                	sd	s8,16(sp)
    5914:	8b2a                	mv	s6,a0
    5916:	8a2e                	mv	s4,a1
    5918:	8bb2                	mv	s7,a2
  state = 0;
    591a:	4981                	li	s3,0
  for (i = 0; fmt[i]; i++) {
    591c:	4901                	li	s2,0
    591e:	4701                	li	a4,0
      if (c0 == '%') {
        state = '%';
      } else {
        putc(fd, c0);
      }
    } else if (state == '%') {
    5920:	02500a93          	li	s5,37
      c1 = c2 = 0;
      if (c0)
        c1 = fmt[i + 1] & 0xff;
      if (c1)
        c2 = fmt[i + 2] & 0xff;
      if (c0 == 'd') {
    5924:	06400c13          	li	s8,100
    5928:	a00d                	j	594a <vprintf+0x56>
        putc(fd, c0);
    592a:	85a6                	mv	a1,s1
    592c:	855a                	mv	a0,s6
    592e:	f09ff0ef          	jal	5836 <putc>
    5932:	a019                	j	5938 <vprintf+0x44>
    } else if (state == '%') {
    5934:	03598363          	beq	s3,s5,595a <vprintf+0x66>
  for (i = 0; fmt[i]; i++) {
    5938:	0019079b          	addiw	a5,s2,1
    593c:	893e                	mv	s2,a5
    593e:	873e                	mv	a4,a5
    5940:	97d2                	add	a5,a5,s4
    5942:	0007c483          	lbu	s1,0(a5)
    5946:	24048763          	beqz	s1,5b94 <vprintf+0x2a0>
    c0 = fmt[i] & 0xff;
    594a:	0004879b          	sext.w	a5,s1
    if (state == 0) {
    594e:	fe0993e3          	bnez	s3,5934 <vprintf+0x40>
      if (c0 == '%') {
    5952:	fd579ce3          	bne	a5,s5,592a <vprintf+0x36>
        state = '%';
    5956:	89be                	mv	s3,a5
    5958:	b7c5                	j	5938 <vprintf+0x44>
        c1 = fmt[i + 1] & 0xff;
    595a:	00ea06b3          	add	a3,s4,a4
    595e:	0016c603          	lbu	a2,1(a3)
      if (c1)
    5962:	24060563          	beqz	a2,5bac <vprintf+0x2b8>
      if (c0 == 'd') {
    5966:	0b878763          	beq	a5,s8,5a14 <vprintf+0x120>
        printint(fd, va_arg(ap, int), 10, 1);
      } else if (c0 == 'l' && c1 == 'd') {
    596a:	f9478693          	addi	a3,a5,-108
    596e:	0016b693          	seqz	a3,a3
    5972:	f9c60593          	addi	a1,a2,-100
    5976:	0015b593          	seqz	a1,a1
    597a:	8df5                	and	a1,a1,a3
    597c:	e9c5                	bnez	a1,5a2c <vprintf+0x138>
        c2 = fmt[i + 2] & 0xff;
    597e:	9752                	add	a4,a4,s4
    5980:	00274503          	lbu	a0,2(a4)
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    5984:	f9460713          	addi	a4,a2,-108
    5988:	00173713          	seqz	a4,a4
    598c:	8f75                	and	a4,a4,a3
    598e:	f9c50593          	addi	a1,a0,-100
    5992:	0015b593          	seqz	a1,a1
    5996:	8df9                	and	a1,a1,a4
    5998:	e5dd                	bnez	a1,5a46 <vprintf+0x152>
        printint(fd, va_arg(ap, uint64), 10, 1);
        i += 2;
      } else if (c0 == 'u') {
    599a:	07500593          	li	a1,117
    599e:	0cb78163          	beq	a5,a1,5a60 <vprintf+0x16c>
        printint(fd, va_arg(ap, uint32), 10, 0);
      } else if (c0 == 'l' && c1 == 'u') {
    59a2:	f8b60593          	addi	a1,a2,-117
    59a6:	0015b593          	seqz	a1,a1
    59aa:	8df5                	and	a1,a1,a3
    59ac:	e5f1                	bnez	a1,5a78 <vprintf+0x184>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
    59ae:	f8b50593          	addi	a1,a0,-117
    59b2:	0015b593          	seqz	a1,a1
    59b6:	8df9                	and	a1,a1,a4
    59b8:	ede9                	bnez	a1,5a92 <vprintf+0x19e>
        printint(fd, va_arg(ap, uint64), 10, 0);
        i += 2;
      } else if (c0 == 'x') {
    59ba:	07800593          	li	a1,120
    59be:	0eb78763          	beq	a5,a1,5aac <vprintf+0x1b8>
        printint(fd, va_arg(ap, uint32), 16, 0);
      } else if (c0 == 'l' && c1 == 'x') {
    59c2:	f8860613          	addi	a2,a2,-120
    59c6:	00163613          	seqz	a2,a2
    59ca:	8ef1                	and	a3,a3,a2
    59cc:	0e069c63          	bnez	a3,5ac4 <vprintf+0x1d0>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 1;
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
    59d0:	f8850513          	addi	a0,a0,-120
    59d4:	00153513          	seqz	a0,a0
    59d8:	8f69                	and	a4,a4,a0
    59da:	10071263          	bnez	a4,5ade <vprintf+0x1ea>
        printint(fd, va_arg(ap, uint64), 16, 0);
        i += 2;
      } else if (c0 == 'p') {
    59de:	07000713          	li	a4,112
    59e2:	10e78a63          	beq	a5,a4,5af6 <vprintf+0x202>
        printptr(fd, va_arg(ap, uint64));
      } else if (c0 == 'c') {
    59e6:	06300713          	li	a4,99
    59ea:	14e78a63          	beq	a5,a4,5b3e <vprintf+0x24a>
        putc(fd, va_arg(ap, uint32));
      } else if (c0 == 's') {
    59ee:	07300713          	li	a4,115
    59f2:	16e78063          	beq	a5,a4,5b52 <vprintf+0x25e>
        if ((s = va_arg(ap, char *)) == 0)
          s = "(null)";
        for (; *s; s++)
          putc(fd, *s);
      } else if (c0 == '%') {
    59f6:	02500713          	li	a4,37
    59fa:	18e78863          	beq	a5,a4,5b8a <vprintf+0x296>
        putc(fd, '%');
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
    59fe:	02500593          	li	a1,37
    5a02:	855a                	mv	a0,s6
    5a04:	e33ff0ef          	jal	5836 <putc>
        putc(fd, c0);
    5a08:	85a6                	mv	a1,s1
    5a0a:	855a                	mv	a0,s6
    5a0c:	e2bff0ef          	jal	5836 <putc>
      }

      state = 0;
    5a10:	4981                	li	s3,0
    5a12:	b71d                	j	5938 <vprintf+0x44>
        printint(fd, va_arg(ap, int), 10, 1);
    5a14:	008b8493          	addi	s1,s7,8
    5a18:	4685                	li	a3,1
    5a1a:	4629                	li	a2,10
    5a1c:	000ba583          	lw	a1,0(s7)
    5a20:	855a                	mv	a0,s6
    5a22:	e33ff0ef          	jal	5854 <printint>
    5a26:	8ba6                	mv	s7,s1
      state = 0;
    5a28:	4981                	li	s3,0
    5a2a:	b739                	j	5938 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 1);
    5a2c:	008b8493          	addi	s1,s7,8
    5a30:	4685                	li	a3,1
    5a32:	4629                	li	a2,10
    5a34:	000bb583          	ld	a1,0(s7)
    5a38:	855a                	mv	a0,s6
    5a3a:	e1bff0ef          	jal	5854 <printint>
        i += 1;
    5a3e:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 1);
    5a40:	8ba6                	mv	s7,s1
      state = 0;
    5a42:	4981                	li	s3,0
    5a44:	bdd5                	j	5938 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 1);
    5a46:	008b8493          	addi	s1,s7,8
    5a4a:	4685                	li	a3,1
    5a4c:	4629                	li	a2,10
    5a4e:	000bb583          	ld	a1,0(s7)
    5a52:	855a                	mv	a0,s6
    5a54:	e01ff0ef          	jal	5854 <printint>
        i += 2;
    5a58:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 1);
    5a5a:	8ba6                	mv	s7,s1
      state = 0;
    5a5c:	4981                	li	s3,0
        i += 2;
    5a5e:	bde9                	j	5938 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 10, 0);
    5a60:	008b8493          	addi	s1,s7,8
    5a64:	4681                	li	a3,0
    5a66:	4629                	li	a2,10
    5a68:	000be583          	lwu	a1,0(s7)
    5a6c:	855a                	mv	a0,s6
    5a6e:	de7ff0ef          	jal	5854 <printint>
    5a72:	8ba6                	mv	s7,s1
      state = 0;
    5a74:	4981                	li	s3,0
    5a76:	b5c9                	j	5938 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
    5a78:	008b8493          	addi	s1,s7,8
    5a7c:	4681                	li	a3,0
    5a7e:	4629                	li	a2,10
    5a80:	000bb583          	ld	a1,0(s7)
    5a84:	855a                	mv	a0,s6
    5a86:	dcfff0ef          	jal	5854 <printint>
        i += 1;
    5a8a:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 10, 0);
    5a8c:	8ba6                	mv	s7,s1
      state = 0;
    5a8e:	4981                	li	s3,0
    5a90:	b565                	j	5938 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 10, 0);
    5a92:	008b8493          	addi	s1,s7,8
    5a96:	4681                	li	a3,0
    5a98:	4629                	li	a2,10
    5a9a:	000bb583          	ld	a1,0(s7)
    5a9e:	855a                	mv	a0,s6
    5aa0:	db5ff0ef          	jal	5854 <printint>
        i += 2;
    5aa4:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 10, 0);
    5aa6:	8ba6                	mv	s7,s1
      state = 0;
    5aa8:	4981                	li	s3,0
        i += 2;
    5aaa:	b579                	j	5938 <vprintf+0x44>
        printint(fd, va_arg(ap, uint32), 16, 0);
    5aac:	008b8493          	addi	s1,s7,8
    5ab0:	4681                	li	a3,0
    5ab2:	4641                	li	a2,16
    5ab4:	000be583          	lwu	a1,0(s7)
    5ab8:	855a                	mv	a0,s6
    5aba:	d9bff0ef          	jal	5854 <printint>
    5abe:	8ba6                	mv	s7,s1
      state = 0;
    5ac0:	4981                	li	s3,0
    5ac2:	bd9d                	j	5938 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
    5ac4:	008b8493          	addi	s1,s7,8
    5ac8:	4681                	li	a3,0
    5aca:	4641                	li	a2,16
    5acc:	000bb583          	ld	a1,0(s7)
    5ad0:	855a                	mv	a0,s6
    5ad2:	d83ff0ef          	jal	5854 <printint>
        i += 1;
    5ad6:	2905                	addiw	s2,s2,1
        printint(fd, va_arg(ap, uint64), 16, 0);
    5ad8:	8ba6                	mv	s7,s1
      state = 0;
    5ada:	4981                	li	s3,0
    5adc:	bdb1                	j	5938 <vprintf+0x44>
        printint(fd, va_arg(ap, uint64), 16, 0);
    5ade:	008b8493          	addi	s1,s7,8
    5ae2:	4641                	li	a2,16
    5ae4:	000bb583          	ld	a1,0(s7)
    5ae8:	855a                	mv	a0,s6
    5aea:	d6bff0ef          	jal	5854 <printint>
        i += 2;
    5aee:	2909                	addiw	s2,s2,2
        printint(fd, va_arg(ap, uint64), 16, 0);
    5af0:	8ba6                	mv	s7,s1
      state = 0;
    5af2:	4981                	li	s3,0
        i += 2;
    5af4:	b591                	j	5938 <vprintf+0x44>
    5af6:	e466                	sd	s9,8(sp)
        printptr(fd, va_arg(ap, uint64));
    5af8:	008b8793          	addi	a5,s7,8
    5afc:	8cbe                	mv	s9,a5
    5afe:	000bb983          	ld	s3,0(s7)
  putc(fd, '0');
    5b02:	03000593          	li	a1,48
    5b06:	855a                	mv	a0,s6
    5b08:	d2fff0ef          	jal	5836 <putc>
  putc(fd, 'x');
    5b0c:	07800593          	li	a1,120
    5b10:	855a                	mv	a0,s6
    5b12:	d25ff0ef          	jal	5836 <putc>
    5b16:	44c1                	li	s1,16
    putc(fd, digits[x >> (sizeof(uint64) * 8 - 4)]);
    5b18:	00003b97          	auipc	s7,0x3
    5b1c:	c80b8b93          	addi	s7,s7,-896 # 8798 <digits>
    5b20:	03c9d793          	srli	a5,s3,0x3c
    5b24:	97de                	add	a5,a5,s7
    5b26:	0007c583          	lbu	a1,0(a5)
    5b2a:	855a                	mv	a0,s6
    5b2c:	d0bff0ef          	jal	5836 <putc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    5b30:	0992                	slli	s3,s3,0x4
    5b32:	34fd                	addiw	s1,s1,-1
    5b34:	f4f5                	bnez	s1,5b20 <vprintf+0x22c>
        printptr(fd, va_arg(ap, uint64));
    5b36:	8be6                	mv	s7,s9
      state = 0;
    5b38:	4981                	li	s3,0
    5b3a:	6ca2                	ld	s9,8(sp)
    5b3c:	bbf5                	j	5938 <vprintf+0x44>
        putc(fd, va_arg(ap, uint32));
    5b3e:	008b8493          	addi	s1,s7,8
    5b42:	000bc583          	lbu	a1,0(s7)
    5b46:	855a                	mv	a0,s6
    5b48:	cefff0ef          	jal	5836 <putc>
    5b4c:	8ba6                	mv	s7,s1
      state = 0;
    5b4e:	4981                	li	s3,0
    5b50:	b3e5                	j	5938 <vprintf+0x44>
        if ((s = va_arg(ap, char *)) == 0)
    5b52:	008b8993          	addi	s3,s7,8
    5b56:	000bb483          	ld	s1,0(s7)
    5b5a:	cc91                	beqz	s1,5b76 <vprintf+0x282>
        for (; *s; s++)
    5b5c:	0004c583          	lbu	a1,0(s1)
    5b60:	c195                	beqz	a1,5b84 <vprintf+0x290>
          putc(fd, *s);
    5b62:	855a                	mv	a0,s6
    5b64:	cd3ff0ef          	jal	5836 <putc>
        for (; *s; s++)
    5b68:	0485                	addi	s1,s1,1
    5b6a:	0004c583          	lbu	a1,0(s1)
    5b6e:	f9f5                	bnez	a1,5b62 <vprintf+0x26e>
        if ((s = va_arg(ap, char *)) == 0)
    5b70:	8bce                	mv	s7,s3
      state = 0;
    5b72:	4981                	li	s3,0
    5b74:	b3d1                	j	5938 <vprintf+0x44>
          s = "(null)";
    5b76:	00003497          	auipc	s1,0x3
    5b7a:	b7248493          	addi	s1,s1,-1166 # 86e8 <malloc+0x2a40>
        for (; *s; s++)
    5b7e:	02800593          	li	a1,40
    5b82:	b7c5                	j	5b62 <vprintf+0x26e>
        if ((s = va_arg(ap, char *)) == 0)
    5b84:	8bce                	mv	s7,s3
      state = 0;
    5b86:	4981                	li	s3,0
    5b88:	bb45                	j	5938 <vprintf+0x44>
        putc(fd, '%');
    5b8a:	85be                	mv	a1,a5
    5b8c:	855a                	mv	a0,s6
    5b8e:	ca9ff0ef          	jal	5836 <putc>
    5b92:	bdbd                	j	5a10 <vprintf+0x11c>
    5b94:	6906                	ld	s2,64(sp)
    5b96:	79e2                	ld	s3,56(sp)
    5b98:	7a42                	ld	s4,48(sp)
    5b9a:	7aa2                	ld	s5,40(sp)
    5b9c:	7b02                	ld	s6,32(sp)
    5b9e:	6be2                	ld	s7,24(sp)
    5ba0:	6c42                	ld	s8,16(sp)
    }
  }
}
    5ba2:	60e6                	ld	ra,88(sp)
    5ba4:	6446                	ld	s0,80(sp)
    5ba6:	64a6                	ld	s1,72(sp)
    5ba8:	6125                	addi	sp,sp,96
    5baa:	8082                	ret
      if (c0 == 'd') {
    5bac:	06400713          	li	a4,100
    5bb0:	e6e782e3          	beq	a5,a4,5a14 <vprintf+0x120>
      } else if (c0 == 'l' && c1 == 'd') {
    5bb4:	f9478693          	addi	a3,a5,-108
    5bb8:	0016b693          	seqz	a3,a3
      c1 = c2 = 0;
    5bbc:	8532                	mv	a0,a2
      } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    5bbe:	4701                	li	a4,0
    5bc0:	bbe9                	j	599a <vprintf+0xa6>

0000000000005bc2 <fprintf>:

void
fprintf(int fd, const char *fmt, ...)
{
    5bc2:	715d                	addi	sp,sp,-80
    5bc4:	ec06                	sd	ra,24(sp)
    5bc6:	e822                	sd	s0,16(sp)
    5bc8:	1000                	addi	s0,sp,32
    5bca:	e010                	sd	a2,0(s0)
    5bcc:	e414                	sd	a3,8(s0)
    5bce:	e818                	sd	a4,16(s0)
    5bd0:	ec1c                	sd	a5,24(s0)
    5bd2:	03043023          	sd	a6,32(s0)
    5bd6:	03143423          	sd	a7,40(s0)
  va_list ap;

  va_start(ap, fmt);
    5bda:	8622                	mv	a2,s0
    5bdc:	fe843423          	sd	s0,-24(s0)
  vprintf(fd, fmt, ap);
    5be0:	d15ff0ef          	jal	58f4 <vprintf>
}
    5be4:	60e2                	ld	ra,24(sp)
    5be6:	6442                	ld	s0,16(sp)
    5be8:	6161                	addi	sp,sp,80
    5bea:	8082                	ret

0000000000005bec <printf>:

void
printf(const char *fmt, ...)
{
    5bec:	711d                	addi	sp,sp,-96
    5bee:	ec06                	sd	ra,24(sp)
    5bf0:	e822                	sd	s0,16(sp)
    5bf2:	1000                	addi	s0,sp,32
    5bf4:	e40c                	sd	a1,8(s0)
    5bf6:	e810                	sd	a2,16(s0)
    5bf8:	ec14                	sd	a3,24(s0)
    5bfa:	f018                	sd	a4,32(s0)
    5bfc:	f41c                	sd	a5,40(s0)
    5bfe:	03043823          	sd	a6,48(s0)
    5c02:	03143c23          	sd	a7,56(s0)
  va_list ap;

  va_start(ap, fmt);
    5c06:	00840613          	addi	a2,s0,8
    5c0a:	fec43423          	sd	a2,-24(s0)
  vprintf(1, fmt, ap);
    5c0e:	85aa                	mv	a1,a0
    5c10:	4505                	li	a0,1
    5c12:	ce3ff0ef          	jal	58f4 <vprintf>
}
    5c16:	60e2                	ld	ra,24(sp)
    5c18:	6442                	ld	s0,16(sp)
    5c1a:	6125                	addi	sp,sp,96
    5c1c:	8082                	ret

0000000000005c1e <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
    5c1e:	1141                	addi	sp,sp,-16
    5c20:	e406                	sd	ra,8(sp)
    5c22:	e022                	sd	s0,0(sp)
    5c24:	0800                	addi	s0,sp,16
  Header *bp, *p;

  bp = (Header *)ap - 1;
    5c26:	ff050713          	addi	a4,a0,-16
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    5c2a:	00004797          	auipc	a5,0x4
    5c2e:	8a67b783          	ld	a5,-1882(a5) # 94d0 <freep>
    5c32:	a095                	j	5c96 <free+0x78>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
      break;
  if (bp + bp->s.size == p->s.ptr) {
    5c34:	ff852583          	lw	a1,-8(a0)
    5c38:	6390                	ld	a2,0(a5)
    5c3a:	02059813          	slli	a6,a1,0x20
    5c3e:	01c85693          	srli	a3,a6,0x1c
    5c42:	96ba                	add	a3,a3,a4
    5c44:	02d60563          	beq	a2,a3,5c6e <free+0x50>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
    5c48:	fec53823          	sd	a2,-16(a0)
  } else
    bp->s.ptr = p->s.ptr;
  if (p + p->s.size == bp) {
    5c4c:	4790                	lw	a2,8(a5)
    5c4e:	02061593          	slli	a1,a2,0x20
    5c52:	01c5d693          	srli	a3,a1,0x1c
    5c56:	96be                	add	a3,a3,a5
    5c58:	02d70263          	beq	a4,a3,5c7c <free+0x5e>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
    5c5c:	e398                	sd	a4,0(a5)
  } else
    p->s.ptr = bp;
  freep = p;
    5c5e:	00004717          	auipc	a4,0x4
    5c62:	86f73923          	sd	a5,-1934(a4) # 94d0 <freep>
}
    5c66:	60a2                	ld	ra,8(sp)
    5c68:	6402                	ld	s0,0(sp)
    5c6a:	0141                	addi	sp,sp,16
    5c6c:	8082                	ret
    bp->s.size += p->s.ptr->s.size;
    5c6e:	4614                	lw	a3,8(a2)
    5c70:	9ead                	addw	a3,a3,a1
    5c72:	fed52c23          	sw	a3,-8(a0)
    bp->s.ptr = p->s.ptr->s.ptr;
    5c76:	6394                	ld	a3,0(a5)
    5c78:	6290                	ld	a2,0(a3)
    5c7a:	b7f9                	j	5c48 <free+0x2a>
    p->s.size += bp->s.size;
    5c7c:	ff852703          	lw	a4,-8(a0)
    5c80:	9f31                	addw	a4,a4,a2
    5c82:	c798                	sw	a4,8(a5)
    p->s.ptr = bp->s.ptr;
    5c84:	ff053703          	ld	a4,-16(a0)
    5c88:	bfd1                	j	5c5c <free+0x3e>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    5c8a:	6394                	ld	a3,0(a5)
    5c8c:	00d7e463          	bltu	a5,a3,5c94 <free+0x76>
    5c90:	fad762e3          	bltu	a4,a3,5c34 <free+0x16>
    5c94:	87b6                	mv	a5,a3
  for (p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
    5c96:	fee7fae3          	bgeu	a5,a4,5c8a <free+0x6c>
    5c9a:	6394                	ld	a3,0(a5)
    5c9c:	f8d76ce3          	bltu	a4,a3,5c34 <free+0x16>
    if (p >= p->s.ptr && (bp > p || bp < p->s.ptr))
    5ca0:	f8d7fae3          	bgeu	a5,a3,5c34 <free+0x16>
    5ca4:	87b6                	mv	a5,a3
    5ca6:	bfc5                	j	5c96 <free+0x78>

0000000000005ca8 <malloc>:
  return freep;
}

void *
malloc(uint nbytes)
{
    5ca8:	7139                	addi	sp,sp,-64
    5caa:	fc06                	sd	ra,56(sp)
    5cac:	f822                	sd	s0,48(sp)
    5cae:	f04a                	sd	s2,32(sp)
    5cb0:	ec4e                	sd	s3,24(sp)
    5cb2:	0080                	addi	s0,sp,64
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1) / sizeof(Header) + 1;
    5cb4:	02051993          	slli	s3,a0,0x20
    5cb8:	0209d993          	srli	s3,s3,0x20
    5cbc:	09bd                	addi	s3,s3,15
    5cbe:	0049d993          	srli	s3,s3,0x4
    5cc2:	2985                	addiw	s3,s3,1
    5cc4:	894e                	mv	s2,s3
  if ((prevp = freep) == 0) {
    5cc6:	00004517          	auipc	a0,0x4
    5cca:	80a53503          	ld	a0,-2038(a0) # 94d0 <freep>
    5cce:	c905                	beqz	a0,5cfe <malloc+0x56>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
    5cd0:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
    5cd2:	4798                	lw	a4,8(a5)
    5cd4:	09377663          	bgeu	a4,s3,5d60 <malloc+0xb8>
    5cd8:	f426                	sd	s1,40(sp)
    5cda:	e852                	sd	s4,16(sp)
    5cdc:	e456                	sd	s5,8(sp)
    5cde:	e05a                	sd	s6,0(sp)
  if (nu < 4096)
    5ce0:	8a4e                	mv	s4,s3
    5ce2:	6705                	lui	a4,0x1
    5ce4:	00e9f363          	bgeu	s3,a4,5cea <malloc+0x42>
    5ce8:	6a05                	lui	s4,0x1
    5cea:	000a0b1b          	sext.w	s6,s4
  p = sbrk(nu * sizeof(Header));
    5cee:	004a1a1b          	slliw	s4,s4,0x4
        p->s.size = nunits;
      }
      freep = prevp;
      return (void *)(p + 1);
    }
    if (p == freep)
    5cf2:	00003497          	auipc	s1,0x3
    5cf6:	7de48493          	addi	s1,s1,2014 # 94d0 <freep>
  if (p == SBRK_ERROR)
    5cfa:	5afd                	li	s5,-1
    5cfc:	a83d                	j	5d3a <malloc+0x92>
    5cfe:	f426                	sd	s1,40(sp)
    5d00:	e852                	sd	s4,16(sp)
    5d02:	e456                	sd	s5,8(sp)
    5d04:	e05a                	sd	s6,0(sp)
    base.s.ptr = freep = prevp = &base;
    5d06:	0000a797          	auipc	a5,0xa
    5d0a:	ff278793          	addi	a5,a5,-14 # fcf8 <base>
    5d0e:	00003717          	auipc	a4,0x3
    5d12:	7cf73123          	sd	a5,1986(a4) # 94d0 <freep>
    5d16:	e39c                	sd	a5,0(a5)
    base.s.size = 0;
    5d18:	0007a423          	sw	zero,8(a5)
    if (p->s.size >= nunits) {
    5d1c:	b7d1                	j	5ce0 <malloc+0x38>
        prevp->s.ptr = p->s.ptr;
    5d1e:	6398                	ld	a4,0(a5)
    5d20:	e118                	sd	a4,0(a0)
    5d22:	a899                	j	5d78 <malloc+0xd0>
  hp->s.size = nu;
    5d24:	01652423          	sw	s6,8(a0)
  free((void *)(hp + 1));
    5d28:	0541                	addi	a0,a0,16
    5d2a:	ef5ff0ef          	jal	5c1e <free>
  return freep;
    5d2e:	6088                	ld	a0,0(s1)
      if ((p = morecore(nunits)) == 0)
    5d30:	c125                	beqz	a0,5d90 <malloc+0xe8>
  for (p = prevp->s.ptr;; prevp = p, p = p->s.ptr) {
    5d32:	611c                	ld	a5,0(a0)
    if (p->s.size >= nunits) {
    5d34:	4798                	lw	a4,8(a5)
    5d36:	03277163          	bgeu	a4,s2,5d58 <malloc+0xb0>
    if (p == freep)
    5d3a:	6098                	ld	a4,0(s1)
    5d3c:	853e                	mv	a0,a5
    5d3e:	fef71ae3          	bne	a4,a5,5d32 <malloc+0x8a>
  p = sbrk(nu * sizeof(Header));
    5d42:	8552                	mv	a0,s4
    5d44:	9f7ff0ef          	jal	573a <sbrk>
  if (p == SBRK_ERROR)
    5d48:	fd551ee3          	bne	a0,s5,5d24 <malloc+0x7c>
        return 0;
    5d4c:	4501                	li	a0,0
    5d4e:	74a2                	ld	s1,40(sp)
    5d50:	6a42                	ld	s4,16(sp)
    5d52:	6aa2                	ld	s5,8(sp)
    5d54:	6b02                	ld	s6,0(sp)
    5d56:	a03d                	j	5d84 <malloc+0xdc>
    5d58:	74a2                	ld	s1,40(sp)
    5d5a:	6a42                	ld	s4,16(sp)
    5d5c:	6aa2                	ld	s5,8(sp)
    5d5e:	6b02                	ld	s6,0(sp)
      if (p->s.size == nunits)
    5d60:	fae90fe3          	beq	s2,a4,5d1e <malloc+0x76>
        p->s.size -= nunits;
    5d64:	4137073b          	subw	a4,a4,s3
    5d68:	c798                	sw	a4,8(a5)
        p += p->s.size;
    5d6a:	02071693          	slli	a3,a4,0x20
    5d6e:	01c6d713          	srli	a4,a3,0x1c
    5d72:	97ba                	add	a5,a5,a4
        p->s.size = nunits;
    5d74:	0137a423          	sw	s3,8(a5)
      freep = prevp;
    5d78:	00003717          	auipc	a4,0x3
    5d7c:	74a73c23          	sd	a0,1880(a4) # 94d0 <freep>
      return (void *)(p + 1);
    5d80:	01078513          	addi	a0,a5,16
  }
}
    5d84:	70e2                	ld	ra,56(sp)
    5d86:	7442                	ld	s0,48(sp)
    5d88:	7902                	ld	s2,32(sp)
    5d8a:	69e2                	ld	s3,24(sp)
    5d8c:	6121                	addi	sp,sp,64
    5d8e:	8082                	ret
    5d90:	74a2                	ld	s1,40(sp)
    5d92:	6a42                	ld	s4,16(sp)
    5d94:	6aa2                	ld	s5,8(sp)
    5d96:	6b02                	ld	s6,0(sp)
    5d98:	b7f5                	j	5d84 <malloc+0xdc>
