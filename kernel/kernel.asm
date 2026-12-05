
kernel/kernel:     file format elf64-littleriscv


Disassembly of section .text:

0000000080000000 <_entry>:
_entry:
        # set up a stack for C.
        # stack0 is declared in start.c,
        # with a 4096-byte stack per CPU.
        # sp = stack0 + ((hartid + 1) * 4096)
        la sp, stack0
    80000000:	00009117          	auipc	sp,0x9
    80000004:	ad010113          	addi	sp,sp,-1328 # 80008ad0 <stack0>
        li a0, 1024*4
    80000008:	6505                	lui	a0,0x1
        csrr a1, mhartid
    8000000a:	f14025f3          	csrr	a1,mhartid
        addi a1, a1, 1
    8000000e:	0585                	addi	a1,a1,1
        mul a0, a0, a1
    80000010:	02b50533          	mul	a0,a0,a1
        add sp, sp, a0
    80000014:	912a                	add	sp,sp,a0
        # jump to start() in start.c
        call start
    80000016:	042000ef          	jal	80000058 <start>

000000008000001a <spin>:
spin:
        j spin
    8000001a:	a001                	j	8000001a <spin>

000000008000001c <timerinit>:
}

// ask each hart to generate timer interrupts.
void
timerinit()
{
    8000001c:	1141                	addi	sp,sp,-16
    8000001e:	e406                	sd	ra,8(sp)
    80000020:	e022                	sd	s0,0(sp)
    80000022:	0800                	addi	s0,sp,16
static inline uint64
r_menvcfg()
{
  uint64 x;
  // asm volatile("csrr %0, menvcfg" : "=r" (x) );
  asm volatile("csrr %0, 0x30a" : "=r"(x));
    80000024:	30a027f3          	csrr	a5,0x30a
  // enable the sstc extension (i.e. stimecmp).
  w_menvcfg(r_menvcfg() | MENVCFG_STCE);
    80000028:	577d                	li	a4,-1
    8000002a:	177e                	slli	a4,a4,0x3f
    8000002c:	8fd9                	or	a5,a5,a4

static inline void
w_menvcfg(uint64 x)
{
  // asm volatile("csrw menvcfg, %0" : : "r" (x));
  asm volatile("csrw 0x30a, %0" : : "r"(x));
    8000002e:	30a79073          	csrw	0x30a,a5

static inline uint64
r_mcounteren()
{
  uint64 x;
  asm volatile("csrr %0, mcounteren" : "=r"(x));
    80000032:	306027f3          	csrr	a5,mcounteren

  // allow supervisor to use stimecmp and time.
  w_mcounteren(r_mcounteren() | 2);
    80000036:	0027e793          	ori	a5,a5,2
  asm volatile("csrw mcounteren, %0" : : "r"(x));
    8000003a:	30679073          	csrw	mcounteren,a5
// machine-mode cycle counter
static inline uint64
r_time()
{
  uint64 x;
  asm volatile("csrr %0, time" : "=r"(x));
    8000003e:	c01027f3          	rdtime	a5

  // ask for the very first timer interrupt.
  w_stimecmp(r_time() + 1000000);
    80000042:	000f4737          	lui	a4,0xf4
    80000046:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x7ff0bdc0>
    8000004a:	97ba                	add	a5,a5,a4
  asm volatile("csrw 0x14d, %0" : : "r"(x));
    8000004c:	14d79073          	csrw	stimecmp,a5
}
    80000050:	60a2                	ld	ra,8(sp)
    80000052:	6402                	ld	s0,0(sp)
    80000054:	0141                	addi	sp,sp,16
    80000056:	8082                	ret

0000000080000058 <start>:
{
    80000058:	1141                	addi	sp,sp,-16
    8000005a:	e406                	sd	ra,8(sp)
    8000005c:	e022                	sd	s0,0(sp)
    8000005e:	0800                	addi	s0,sp,16
  asm volatile("csrr %0, mstatus" : "=r"(x));
    80000060:	300027f3          	csrr	a5,mstatus
  x &= ~MSTATUS_MPP_MASK;
    80000064:	7779                	lui	a4,0xffffe
    80000066:	7ff70713          	addi	a4,a4,2047 # ffffffffffffe7ff <end+0xffffffff7ffdc3f7>
    8000006a:	8ff9                	and	a5,a5,a4
  x |= MSTATUS_MPP_S;
    8000006c:	6705                	lui	a4,0x1
    8000006e:	80070713          	addi	a4,a4,-2048 # 800 <_entry-0x7ffff800>
    80000072:	8fd9                	or	a5,a5,a4
  asm volatile("csrw mstatus, %0" : : "r"(x));
    80000074:	30079073          	csrw	mstatus,a5
  asm volatile("csrw mepc, %0" : : "r"(x));
    80000078:	00001797          	auipc	a5,0x1
    8000007c:	e2e78793          	addi	a5,a5,-466 # 80000ea6 <main>
    80000080:	34179073          	csrw	mepc,a5
  asm volatile("csrw satp, %0" : : "r"(x));
    80000084:	4781                	li	a5,0
    80000086:	18079073          	csrw	satp,a5
  asm volatile("csrw medeleg, %0" : : "r"(x));
    8000008a:	67c1                	lui	a5,0x10
    8000008c:	17fd                	addi	a5,a5,-1 # ffff <_entry-0x7fff0001>
    8000008e:	30279073          	csrw	medeleg,a5
  asm volatile("csrw mideleg, %0" : : "r"(x));
    80000092:	30379073          	csrw	mideleg,a5
  asm volatile("csrr %0, sie" : "=r"(x));
    80000096:	104027f3          	csrr	a5,sie
  w_sie(r_sie() | SIE_SEIE | SIE_STIE);
    8000009a:	2207e793          	ori	a5,a5,544
  asm volatile("csrw sie, %0" : : "r"(x));
    8000009e:	10479073          	csrw	sie,a5
  asm volatile("csrw pmpaddr0, %0" : : "r"(x));
    800000a2:	57fd                	li	a5,-1
    800000a4:	83a9                	srli	a5,a5,0xa
    800000a6:	3b079073          	csrw	pmpaddr0,a5
  asm volatile("csrw pmpcfg0, %0" : : "r"(x));
    800000aa:	47bd                	li	a5,15
    800000ac:	3a079073          	csrw	pmpcfg0,a5
  asm volatile("csrr %0, 0x30a" : "=r"(x));
    800000b0:	30a027f3          	csrr	a5,0x30a
  w_menvcfg(r_menvcfg() | MENVCFG_ADUE);
    800000b4:	4705                	li	a4,1
    800000b6:	1776                	slli	a4,a4,0x3d
    800000b8:	8fd9                	or	a5,a5,a4
  asm volatile("csrw 0x30a, %0" : : "r"(x));
    800000ba:	30a79073          	csrw	0x30a,a5
  timerinit();
    800000be:	f5fff0ef          	jal	8000001c <timerinit>
  asm volatile("csrr %0, mhartid" : "=r"(x));
    800000c2:	f14027f3          	csrr	a5,mhartid
  w_tp(id);
    800000c6:	2781                	sext.w	a5,a5
}

static inline void
w_tp(uint64 x)
{
  asm volatile("mv tp, %0" : : "r"(x));
    800000c8:	823e                	mv	tp,a5
  asm volatile("mret");
    800000ca:	30200073          	mret
}
    800000ce:	60a2                	ld	ra,8(sp)
    800000d0:	6402                	ld	s0,0(sp)
    800000d2:	0141                	addi	sp,sp,16
    800000d4:	8082                	ret

00000000800000d6 <consolewrite>:
// user write() system calls to the console go here.
// uses sleep() and UART interrupts.
//
int
consolewrite(int user_src, uint64 src, int n)
{
    800000d6:	7119                	addi	sp,sp,-128
    800000d8:	fc86                	sd	ra,120(sp)
    800000da:	f8a2                	sd	s0,112(sp)
    800000dc:	f4a6                	sd	s1,104(sp)
    800000de:	0100                	addi	s0,sp,128
  char buf[32]; // move batches from user space to uart.
  int i = 0;

  while (i < n) {
    800000e0:	06c05b63          	blez	a2,80000156 <consolewrite+0x80>
    800000e4:	f0ca                	sd	s2,96(sp)
    800000e6:	ecce                	sd	s3,88(sp)
    800000e8:	e8d2                	sd	s4,80(sp)
    800000ea:	e4d6                	sd	s5,72(sp)
    800000ec:	e0da                	sd	s6,64(sp)
    800000ee:	fc5e                	sd	s7,56(sp)
    800000f0:	f862                	sd	s8,48(sp)
    800000f2:	f466                	sd	s9,40(sp)
    800000f4:	f06a                	sd	s10,32(sp)
    800000f6:	8b2a                	mv	s6,a0
    800000f8:	8bae                	mv	s7,a1
    800000fa:	8a32                	mv	s4,a2
  int i = 0;
    800000fc:	4481                	li	s1,0
    int nn = sizeof(buf);
    if (nn > n - i)
    800000fe:	02000c93          	li	s9,32
    80000102:	02000d13          	li	s10,32
      nn = n - i;
    if (either_copyin(buf, user_src, src + i, nn) == -1)
    80000106:	f8040a93          	addi	s5,s0,-128
    8000010a:	5c7d                	li	s8,-1
    8000010c:	a025                	j	80000134 <consolewrite+0x5e>
    if (nn > n - i)
    8000010e:	0009099b          	sext.w	s3,s2
    if (either_copyin(buf, user_src, src + i, nn) == -1)
    80000112:	86ce                	mv	a3,s3
    80000114:	01748633          	add	a2,s1,s7
    80000118:	85da                	mv	a1,s6
    8000011a:	8556                	mv	a0,s5
    8000011c:	298020ef          	jal	800023b4 <either_copyin>
    80000120:	03850d63          	beq	a0,s8,8000015a <consolewrite+0x84>
      break;
    uartwrite(buf, nn);
    80000124:	85ce                	mv	a1,s3
    80000126:	8556                	mv	a0,s5
    80000128:	7d6000ef          	jal	800008fe <uartwrite>
    i += nn;
    8000012c:	009904bb          	addw	s1,s2,s1
  while (i < n) {
    80000130:	0144d963          	bge	s1,s4,80000142 <consolewrite+0x6c>
    if (nn > n - i)
    80000134:	409a07bb          	subw	a5,s4,s1
    80000138:	893e                	mv	s2,a5
    8000013a:	fcfcdae3          	bge	s9,a5,8000010e <consolewrite+0x38>
    8000013e:	896a                	mv	s2,s10
    80000140:	b7f9                	j	8000010e <consolewrite+0x38>
    80000142:	7906                	ld	s2,96(sp)
    80000144:	69e6                	ld	s3,88(sp)
    80000146:	6a46                	ld	s4,80(sp)
    80000148:	6aa6                	ld	s5,72(sp)
    8000014a:	6b06                	ld	s6,64(sp)
    8000014c:	7be2                	ld	s7,56(sp)
    8000014e:	7c42                	ld	s8,48(sp)
    80000150:	7ca2                	ld	s9,40(sp)
    80000152:	7d02                	ld	s10,32(sp)
    80000154:	a821                	j	8000016c <consolewrite+0x96>
  int i = 0;
    80000156:	4481                	li	s1,0
    80000158:	a811                	j	8000016c <consolewrite+0x96>
    8000015a:	7906                	ld	s2,96(sp)
    8000015c:	69e6                	ld	s3,88(sp)
    8000015e:	6a46                	ld	s4,80(sp)
    80000160:	6aa6                	ld	s5,72(sp)
    80000162:	6b06                	ld	s6,64(sp)
    80000164:	7be2                	ld	s7,56(sp)
    80000166:	7c42                	ld	s8,48(sp)
    80000168:	7ca2                	ld	s9,40(sp)
    8000016a:	7d02                	ld	s10,32(sp)
  }

  return i;
}
    8000016c:	8526                	mv	a0,s1
    8000016e:	70e6                	ld	ra,120(sp)
    80000170:	7446                	ld	s0,112(sp)
    80000172:	74a6                	ld	s1,104(sp)
    80000174:	6109                	addi	sp,sp,128
    80000176:	8082                	ret

0000000080000178 <consoleread>:
// user_dst indicates whether dst is a user
// or kernel address.
//
int
consoleread(int user_dst, uint64 dst, int n)
{
    80000178:	711d                	addi	sp,sp,-96
    8000017a:	ec86                	sd	ra,88(sp)
    8000017c:	e8a2                	sd	s0,80(sp)
    8000017e:	e4a6                	sd	s1,72(sp)
    80000180:	e0ca                	sd	s2,64(sp)
    80000182:	fc4e                	sd	s3,56(sp)
    80000184:	f852                	sd	s4,48(sp)
    80000186:	f05a                	sd	s6,32(sp)
    80000188:	ec5e                	sd	s7,24(sp)
    8000018a:	1080                	addi	s0,sp,96
    8000018c:	8b2a                	mv	s6,a0
    8000018e:	8a2e                	mv	s4,a1
    80000190:	89b2                	mv	s3,a2
  uint target;
  int c;
  char cbuf;

  target = n;
    80000192:	8bb2                	mv	s7,a2
  acquire(&cons.lock);
    80000194:	00011517          	auipc	a0,0x11
    80000198:	93c50513          	addi	a0,a0,-1732 # 80010ad0 <cons>
    8000019c:	2a3000ef          	jal	80000c3e <acquire>
  while (n > 0) {
    // wait until interrupt handler has put some
    // input into cons.buffer.
    while (cons.r == cons.w) {
    800001a0:	00011497          	auipc	s1,0x11
    800001a4:	93048493          	addi	s1,s1,-1744 # 80010ad0 <cons>
      if (killed(myproc())) {
        release(&cons.lock);
        return -1;
      }
      sleep_prepare(&cons.r);
    800001a8:	00011917          	auipc	s2,0x11
    800001ac:	9c090913          	addi	s2,s2,-1600 # 80010b68 <cons+0x98>
  while (n > 0) {
    800001b0:	0d305263          	blez	s3,80000274 <consoleread+0xfc>
    while (cons.r == cons.w) {
    800001b4:	0984a783          	lw	a5,152(s1)
    800001b8:	09c4a703          	lw	a4,156(s1)
    800001bc:	0af71763          	bne	a4,a5,8000026a <consoleread+0xf2>
      if (killed(myproc())) {
    800001c0:	760010ef          	jal	80001920 <myproc>
    800001c4:	072020ef          	jal	80002236 <killed>
    800001c8:	e925                	bnez	a0,80000238 <consoleread+0xc0>
      sleep_prepare(&cons.r);
    800001ca:	854a                	mv	a0,s2
    800001cc:	611010ef          	jal	80001fdc <sleep_prepare>
      release(&cons.lock);
    800001d0:	8526                	mv	a0,s1
    800001d2:	2f1000ef          	jal	80000cc2 <release>
      sleep();
    800001d6:	643010ef          	jal	80002018 <sleep>
      acquire(&cons.lock);
    800001da:	8526                	mv	a0,s1
    800001dc:	263000ef          	jal	80000c3e <acquire>
    while (cons.r == cons.w) {
    800001e0:	0984a783          	lw	a5,152(s1)
    800001e4:	09c4a703          	lw	a4,156(s1)
    800001e8:	fcf70ce3          	beq	a4,a5,800001c0 <consoleread+0x48>
    800001ec:	f456                	sd	s5,40(sp)
    }

    c = cons.buf[cons.r++ % INPUT_BUF_SIZE];
    800001ee:	00011717          	auipc	a4,0x11
    800001f2:	8e270713          	addi	a4,a4,-1822 # 80010ad0 <cons>
    800001f6:	0017869b          	addiw	a3,a5,1
    800001fa:	08d72c23          	sw	a3,152(a4)
    800001fe:	07f7f693          	andi	a3,a5,127
    80000202:	9736                	add	a4,a4,a3
    80000204:	01874703          	lbu	a4,24(a4)
    80000208:	00070a9b          	sext.w	s5,a4

    if (c == C('D')) { // end-of-file
    8000020c:	4691                	li	a3,4
    8000020e:	04da8663          	beq	s5,a3,8000025a <consoleread+0xe2>
      }
      break;
    }

    // copy the input byte to the user-space buffer.
    cbuf = c;
    80000212:	fae407a3          	sb	a4,-81(s0)
    if (either_copyout(user_dst, dst, &cbuf, 1) == -1)
    80000216:	4685                	li	a3,1
    80000218:	faf40613          	addi	a2,s0,-81
    8000021c:	85d2                	mv	a1,s4
    8000021e:	855a                	mv	a0,s6
    80000220:	148020ef          	jal	80002368 <either_copyout>
    80000224:	57fd                	li	a5,-1
    80000226:	04f50663          	beq	a0,a5,80000272 <consoleread+0xfa>
      break;

    dst++;
    8000022a:	0a05                	addi	s4,s4,1
    --n;
    8000022c:	39fd                	addiw	s3,s3,-1

    if (c == '\n') {
    8000022e:	47a9                	li	a5,10
    80000230:	04fa8b63          	beq	s5,a5,80000286 <consoleread+0x10e>
    80000234:	7aa2                	ld	s5,40(sp)
    80000236:	bfad                	j	800001b0 <consoleread+0x38>
        release(&cons.lock);
    80000238:	00011517          	auipc	a0,0x11
    8000023c:	89850513          	addi	a0,a0,-1896 # 80010ad0 <cons>
    80000240:	283000ef          	jal	80000cc2 <release>
        return -1;
    80000244:	557d                	li	a0,-1
    }
  }
  release(&cons.lock);

  return target - n;
}
    80000246:	60e6                	ld	ra,88(sp)
    80000248:	6446                	ld	s0,80(sp)
    8000024a:	64a6                	ld	s1,72(sp)
    8000024c:	6906                	ld	s2,64(sp)
    8000024e:	79e2                	ld	s3,56(sp)
    80000250:	7a42                	ld	s4,48(sp)
    80000252:	7b02                	ld	s6,32(sp)
    80000254:	6be2                	ld	s7,24(sp)
    80000256:	6125                	addi	sp,sp,96
    80000258:	8082                	ret
      if (n < target) {
    8000025a:	0179fa63          	bgeu	s3,s7,8000026e <consoleread+0xf6>
        cons.r--;
    8000025e:	00011717          	auipc	a4,0x11
    80000262:	90f72523          	sw	a5,-1782(a4) # 80010b68 <cons+0x98>
    80000266:	7aa2                	ld	s5,40(sp)
    80000268:	a031                	j	80000274 <consoleread+0xfc>
    8000026a:	f456                	sd	s5,40(sp)
    8000026c:	b749                	j	800001ee <consoleread+0x76>
    8000026e:	7aa2                	ld	s5,40(sp)
    80000270:	a011                	j	80000274 <consoleread+0xfc>
    80000272:	7aa2                	ld	s5,40(sp)
  release(&cons.lock);
    80000274:	00011517          	auipc	a0,0x11
    80000278:	85c50513          	addi	a0,a0,-1956 # 80010ad0 <cons>
    8000027c:	247000ef          	jal	80000cc2 <release>
  return target - n;
    80000280:	413b853b          	subw	a0,s7,s3
    80000284:	b7c9                	j	80000246 <consoleread+0xce>
    80000286:	7aa2                	ld	s5,40(sp)
    80000288:	b7f5                	j	80000274 <consoleread+0xfc>

000000008000028a <consputc>:
{
    8000028a:	1141                	addi	sp,sp,-16
    8000028c:	e406                	sd	ra,8(sp)
    8000028e:	e022                	sd	s0,0(sp)
    80000290:	0800                	addi	s0,sp,16
  if (c == BACKSPACE) {
    80000292:	10000793          	li	a5,256
    80000296:	00f50863          	beq	a0,a5,800002a6 <consputc+0x1c>
    uartputc_sync(c);
    8000029a:	6ea000ef          	jal	80000984 <uartputc_sync>
}
    8000029e:	60a2                	ld	ra,8(sp)
    800002a0:	6402                	ld	s0,0(sp)
    800002a2:	0141                	addi	sp,sp,16
    800002a4:	8082                	ret
    uartputc_sync('\b');
    800002a6:	4521                	li	a0,8
    800002a8:	6dc000ef          	jal	80000984 <uartputc_sync>
    uartputc_sync(' ');
    800002ac:	02000513          	li	a0,32
    800002b0:	6d4000ef          	jal	80000984 <uartputc_sync>
    uartputc_sync('\b');
    800002b4:	4521                	li	a0,8
    800002b6:	6ce000ef          	jal	80000984 <uartputc_sync>
    800002ba:	b7d5                	j	8000029e <consputc+0x14>

00000000800002bc <consoleintr>:
// do erase/kill processing, append to cons.buf,
// wake up consoleread() if a whole line has arrived.
//
void
consoleintr(int c)
{
    800002bc:	1101                	addi	sp,sp,-32
    800002be:	ec06                	sd	ra,24(sp)
    800002c0:	e822                	sd	s0,16(sp)
    800002c2:	e426                	sd	s1,8(sp)
    800002c4:	1000                	addi	s0,sp,32
    800002c6:	84aa                	mv	s1,a0
  acquire(&cons.lock);
    800002c8:	00011517          	auipc	a0,0x11
    800002cc:	80850513          	addi	a0,a0,-2040 # 80010ad0 <cons>
    800002d0:	16f000ef          	jal	80000c3e <acquire>

  switch (c) {
    800002d4:	47d5                	li	a5,21
    800002d6:	0af48163          	beq	s1,a5,80000378 <consoleintr+0xbc>
    800002da:	0297c563          	blt	a5,s1,80000304 <consoleintr+0x48>
    800002de:	47a1                	li	a5,8
    800002e0:	0ef48663          	beq	s1,a5,800003cc <consoleintr+0x110>
    800002e4:	47c1                	li	a5,16
    800002e6:	10f49763          	bne	s1,a5,800003f4 <consoleintr+0x138>
  case C('P'): // Print process list.
    procdump();
    800002ea:	116020ef          	jal	80002400 <procdump>
      }
    }
    break;
  }

  release(&cons.lock);
    800002ee:	00010517          	auipc	a0,0x10
    800002f2:	7e250513          	addi	a0,a0,2018 # 80010ad0 <cons>
    800002f6:	1cd000ef          	jal	80000cc2 <release>
}
    800002fa:	60e2                	ld	ra,24(sp)
    800002fc:	6442                	ld	s0,16(sp)
    800002fe:	64a2                	ld	s1,8(sp)
    80000300:	6105                	addi	sp,sp,32
    80000302:	8082                	ret
  switch (c) {
    80000304:	07f00793          	li	a5,127
    80000308:	0cf48263          	beq	s1,a5,800003cc <consoleintr+0x110>
    if (c != 0 && cons.e - cons.r < INPUT_BUF_SIZE) {
    8000030c:	00010717          	auipc	a4,0x10
    80000310:	7c470713          	addi	a4,a4,1988 # 80010ad0 <cons>
    80000314:	0a072783          	lw	a5,160(a4)
    80000318:	09872703          	lw	a4,152(a4)
    8000031c:	9f99                	subw	a5,a5,a4
    8000031e:	07f00713          	li	a4,127
    80000322:	fcf766e3          	bltu	a4,a5,800002ee <consoleintr+0x32>
      c = (c == '\r') ? '\n' : c;
    80000326:	47b5                	li	a5,13
    80000328:	0cf48963          	beq	s1,a5,800003fa <consoleintr+0x13e>
      consputc(c);
    8000032c:	8526                	mv	a0,s1
    8000032e:	f5dff0ef          	jal	8000028a <consputc>
      cons.buf[cons.e++ % INPUT_BUF_SIZE] = c;
    80000332:	00010717          	auipc	a4,0x10
    80000336:	79e70713          	addi	a4,a4,1950 # 80010ad0 <cons>
    8000033a:	0a072683          	lw	a3,160(a4)
    8000033e:	0016879b          	addiw	a5,a3,1
    80000342:	863e                	mv	a2,a5
    80000344:	0af72023          	sw	a5,160(a4)
    80000348:	07f6f693          	andi	a3,a3,127
    8000034c:	9736                	add	a4,a4,a3
    8000034e:	00970c23          	sb	s1,24(a4)
      if (c == '\n' || c == C('D') || cons.e - cons.r == INPUT_BUF_SIZE) {
    80000352:	ff648713          	addi	a4,s1,-10
    80000356:	00173713          	seqz	a4,a4
    8000035a:	14f1                	addi	s1,s1,-4
    8000035c:	0014b493          	seqz	s1,s1
    80000360:	8f45                	or	a4,a4,s1
    80000362:	e361                	bnez	a4,80000422 <consoleintr+0x166>
    80000364:	00011717          	auipc	a4,0x11
    80000368:	80472703          	lw	a4,-2044(a4) # 80010b68 <cons+0x98>
    8000036c:	9f99                	subw	a5,a5,a4
    8000036e:	08000713          	li	a4,128
    80000372:	f6e79ee3          	bne	a5,a4,800002ee <consoleintr+0x32>
    80000376:	a075                	j	80000422 <consoleintr+0x166>
    80000378:	e04a                	sd	s2,0(sp)
    while (cons.e != cons.w &&
    8000037a:	00010717          	auipc	a4,0x10
    8000037e:	75670713          	addi	a4,a4,1878 # 80010ad0 <cons>
    80000382:	0a072783          	lw	a5,160(a4)
    80000386:	09c72703          	lw	a4,156(a4)
           cons.buf[(cons.e - 1) % INPUT_BUF_SIZE] != '\n') {
    8000038a:	00010497          	auipc	s1,0x10
    8000038e:	74648493          	addi	s1,s1,1862 # 80010ad0 <cons>
    while (cons.e != cons.w &&
    80000392:	4929                	li	s2,10
    80000394:	02f70863          	beq	a4,a5,800003c4 <consoleintr+0x108>
           cons.buf[(cons.e - 1) % INPUT_BUF_SIZE] != '\n') {
    80000398:	37fd                	addiw	a5,a5,-1
    8000039a:	07f7f713          	andi	a4,a5,127
    8000039e:	9726                	add	a4,a4,s1
    while (cons.e != cons.w &&
    800003a0:	01874703          	lbu	a4,24(a4)
    800003a4:	03270263          	beq	a4,s2,800003c8 <consoleintr+0x10c>
      cons.e--;
    800003a8:	0af4a023          	sw	a5,160(s1)
      consputc(BACKSPACE);
    800003ac:	10000513          	li	a0,256
    800003b0:	edbff0ef          	jal	8000028a <consputc>
    while (cons.e != cons.w &&
    800003b4:	0a04a783          	lw	a5,160(s1)
    800003b8:	09c4a703          	lw	a4,156(s1)
    800003bc:	fcf71ee3          	bne	a4,a5,80000398 <consoleintr+0xdc>
    800003c0:	6902                	ld	s2,0(sp)
    800003c2:	b735                	j	800002ee <consoleintr+0x32>
    800003c4:	6902                	ld	s2,0(sp)
    800003c6:	b725                	j	800002ee <consoleintr+0x32>
    800003c8:	6902                	ld	s2,0(sp)
    800003ca:	b715                	j	800002ee <consoleintr+0x32>
    if (cons.e != cons.w) {
    800003cc:	00010717          	auipc	a4,0x10
    800003d0:	70470713          	addi	a4,a4,1796 # 80010ad0 <cons>
    800003d4:	0a072783          	lw	a5,160(a4)
    800003d8:	09c72703          	lw	a4,156(a4)
    800003dc:	f0f709e3          	beq	a4,a5,800002ee <consoleintr+0x32>
      cons.e--;
    800003e0:	37fd                	addiw	a5,a5,-1
    800003e2:	00010717          	auipc	a4,0x10
    800003e6:	78f72723          	sw	a5,1934(a4) # 80010b70 <cons+0xa0>
      consputc(BACKSPACE);
    800003ea:	10000513          	li	a0,256
    800003ee:	e9dff0ef          	jal	8000028a <consputc>
    800003f2:	bdf5                	j	800002ee <consoleintr+0x32>
    if (c != 0 && cons.e - cons.r < INPUT_BUF_SIZE) {
    800003f4:	ee048de3          	beqz	s1,800002ee <consoleintr+0x32>
    800003f8:	bf11                	j	8000030c <consoleintr+0x50>
      consputc(c);
    800003fa:	4529                	li	a0,10
    800003fc:	e8fff0ef          	jal	8000028a <consputc>
      cons.buf[cons.e++ % INPUT_BUF_SIZE] = c;
    80000400:	00010797          	auipc	a5,0x10
    80000404:	6d078793          	addi	a5,a5,1744 # 80010ad0 <cons>
    80000408:	0a07a703          	lw	a4,160(a5)
    8000040c:	0017069b          	addiw	a3,a4,1
    80000410:	8636                	mv	a2,a3
    80000412:	0ad7a023          	sw	a3,160(a5)
    80000416:	07f77713          	andi	a4,a4,127
    8000041a:	97ba                	add	a5,a5,a4
    8000041c:	4729                	li	a4,10
    8000041e:	00e78c23          	sb	a4,24(a5)
        cons.w = cons.e;
    80000422:	00010797          	auipc	a5,0x10
    80000426:	74c7a523          	sw	a2,1866(a5) # 80010b6c <cons+0x9c>
        wakeup(&cons.r);
    8000042a:	00010517          	auipc	a0,0x10
    8000042e:	73e50513          	addi	a0,a0,1854 # 80010b68 <cons+0x98>
    80000432:	417010ef          	jal	80002048 <wakeup>
    80000436:	bd65                	j	800002ee <consoleintr+0x32>

0000000080000438 <consoleinit>:

void
consoleinit(void)
{
    80000438:	1141                	addi	sp,sp,-16
    8000043a:	e406                	sd	ra,8(sp)
    8000043c:	e022                	sd	s0,0(sp)
    8000043e:	0800                	addi	s0,sp,16
  initlock(&cons.lock, "cons");
    80000440:	00008597          	auipc	a1,0x8
    80000444:	bc058593          	addi	a1,a1,-1088 # 80008000 <etext>
    80000448:	00010517          	auipc	a0,0x10
    8000044c:	68850513          	addi	a0,a0,1672 # 80010ad0 <cons>
    80000450:	76e000ef          	jal	80000bbe <initlock>

  uartinit();
    80000454:	454000ef          	jal	800008a8 <uartinit>

  // connect read and write system calls
  // to consoleread and consolewrite.
  devsw[CONSOLE].read = consoleread;
    80000458:	00021797          	auipc	a5,0x21
    8000045c:	e1878793          	addi	a5,a5,-488 # 80021270 <devsw>
    80000460:	00000717          	auipc	a4,0x0
    80000464:	d1870713          	addi	a4,a4,-744 # 80000178 <consoleread>
    80000468:	eb98                	sd	a4,16(a5)
  devsw[CONSOLE].write = consolewrite;
    8000046a:	00000717          	auipc	a4,0x0
    8000046e:	c6c70713          	addi	a4,a4,-916 # 800000d6 <consolewrite>
    80000472:	ef98                	sd	a4,24(a5)
}
    80000474:	60a2                	ld	ra,8(sp)
    80000476:	6402                	ld	s0,0(sp)
    80000478:	0141                	addi	sp,sp,16
    8000047a:	8082                	ret

000000008000047c <printint>:

static char digits[] = "0123456789abcdef";

static void
printint(long long xx, int base, int sign)
{
    8000047c:	7139                	addi	sp,sp,-64
    8000047e:	fc06                	sd	ra,56(sp)
    80000480:	f822                	sd	s0,48(sp)
    80000482:	f04a                	sd	s2,32(sp)
    80000484:	0080                	addi	s0,sp,64
  char buf[20];
  int i;
  unsigned long long x;

  if (sign && (sign = (xx < 0)))
    80000486:	c219                	beqz	a2,8000048c <printint+0x10>
    80000488:	08054063          	bltz	a0,80000508 <printint+0x8c>
    x = -xx;
  else
    x = xx;
    8000048c:	4301                	li	t1,0

  i = 0;
    8000048e:	fc840913          	addi	s2,s0,-56
    x = xx;
    80000492:	86ca                	mv	a3,s2
  i = 0;
    80000494:	4701                	li	a4,0
  do {
    buf[i++] = digits[x % base];
    80000496:	00008817          	auipc	a6,0x8
    8000049a:	3d280813          	addi	a6,a6,978 # 80008868 <digits>
    8000049e:	88ba                	mv	a7,a4
    800004a0:	0017061b          	addiw	a2,a4,1
    800004a4:	8732                	mv	a4,a2
    800004a6:	02b577b3          	remu	a5,a0,a1
    800004aa:	97c2                	add	a5,a5,a6
    800004ac:	0007c783          	lbu	a5,0(a5)
    800004b0:	00f68023          	sb	a5,0(a3)
  } while ((x /= base) != 0);
    800004b4:	87aa                	mv	a5,a0
    800004b6:	02b55533          	divu	a0,a0,a1
    800004ba:	0685                	addi	a3,a3,1
    800004bc:	feb7f1e3          	bgeu	a5,a1,8000049e <printint+0x22>

  if (sign)
    800004c0:	00030b63          	beqz	t1,800004d6 <printint+0x5a>
    buf[i++] = '-';
    800004c4:	fe040793          	addi	a5,s0,-32
    800004c8:	963e                	add	a2,a2,a5
    800004ca:	02d00793          	li	a5,45
    800004ce:	fef60423          	sb	a5,-24(a2)
    800004d2:	0028871b          	addiw	a4,a7,2

  while (--i >= 0)
    800004d6:	02e05463          	blez	a4,800004fe <printint+0x82>
    800004da:	f426                	sd	s1,40(sp)
    800004dc:	377d                	addiw	a4,a4,-1
    800004de:	00e904b3          	add	s1,s2,a4
    800004e2:	197d                	addi	s2,s2,-1
    800004e4:	993a                	add	s2,s2,a4
    800004e6:	1702                	slli	a4,a4,0x20
    800004e8:	9301                	srli	a4,a4,0x20
    800004ea:	40e90933          	sub	s2,s2,a4
    consputc(buf[i]);
    800004ee:	0004c503          	lbu	a0,0(s1)
    800004f2:	d99ff0ef          	jal	8000028a <consputc>
  while (--i >= 0)
    800004f6:	14fd                	addi	s1,s1,-1
    800004f8:	ff249be3          	bne	s1,s2,800004ee <printint+0x72>
    800004fc:	74a2                	ld	s1,40(sp)
}
    800004fe:	70e2                	ld	ra,56(sp)
    80000500:	7442                	ld	s0,48(sp)
    80000502:	7902                	ld	s2,32(sp)
    80000504:	6121                	addi	sp,sp,64
    80000506:	8082                	ret
    x = -xx;
    80000508:	40a00533          	neg	a0,a0
  if (sign && (sign = (xx < 0)))
    8000050c:	4305                	li	t1,1
    x = -xx;
    8000050e:	b741                	j	8000048e <printint+0x12>

0000000080000510 <printk>:
}

// Print to the console.
int
printk(char *fmt, ...)
{
    80000510:	7131                	addi	sp,sp,-192
    80000512:	fc86                	sd	ra,120(sp)
    80000514:	f8a2                	sd	s0,112(sp)
    80000516:	f4a6                	sd	s1,104(sp)
    80000518:	0100                	addi	s0,sp,128
    8000051a:	84aa                	mv	s1,a0
    8000051c:	e40c                	sd	a1,8(s0)
    8000051e:	e810                	sd	a2,16(s0)
    80000520:	ec14                	sd	a3,24(s0)
    80000522:	f018                	sd	a4,32(s0)
    80000524:	f41c                	sd	a5,40(s0)
    80000526:	03043823          	sd	a6,48(s0)
    8000052a:	03143c23          	sd	a7,56(s0)
  va_list ap;
  int i, cx, c0, c1, c2;
  char *s;

  if (panicking == 0)
    8000052e:	00008797          	auipc	a5,0x8
    80000532:	5767a783          	lw	a5,1398(a5) # 80008aa4 <panicking>
    80000536:	cf9d                	beqz	a5,80000574 <printk+0x64>
    acquire(&pr.lock);

  va_start(ap, fmt);
    80000538:	00840793          	addi	a5,s0,8
    8000053c:	f8f43423          	sd	a5,-120(s0)
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    80000540:	0004c503          	lbu	a0,0(s1)
    80000544:	22050363          	beqz	a0,8000076a <printk+0x25a>
    80000548:	f0ca                	sd	s2,96(sp)
    8000054a:	ecce                	sd	s3,88(sp)
    8000054c:	e8d2                	sd	s4,80(sp)
    8000054e:	e4d6                	sd	s5,72(sp)
    80000550:	e0da                	sd	s6,64(sp)
    80000552:	fc5e                	sd	s7,56(sp)
    80000554:	f862                	sd	s8,48(sp)
    80000556:	f06a                	sd	s10,32(sp)
    80000558:	ec6e                	sd	s11,24(sp)
    8000055a:	4a01                	li	s4,0
    if (cx != '%') {
    8000055c:	02500993          	li	s3,37
      printint(va_arg(ap, uint64), 10, 1);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
      printint(va_arg(ap, uint64), 10, 1);
      i += 2;
    } else if (c0 == 'u') {
    80000560:	07500c13          	li	s8,117
      printint(va_arg(ap, uint64), 10, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
      printint(va_arg(ap, uint64), 10, 0);
      i += 2;
    } else if (c0 == 'x') {
    80000564:	07800d13          	li	s10,120
      printint(va_arg(ap, uint64), 16, 0);
      i += 1;
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
      printint(va_arg(ap, uint64), 16, 0);
      i += 2;
    } else if (c0 == 'p') {
    80000568:	07000d93          	li	s11,112
      printint(va_arg(ap, uint64), 10, 0);
    8000056c:	4b29                	li	s6,10
    if (c0 == 'd') {
    8000056e:	06400b93          	li	s7,100
    80000572:	a015                	j	80000596 <printk+0x86>
    acquire(&pr.lock);
    80000574:	00010517          	auipc	a0,0x10
    80000578:	60450513          	addi	a0,a0,1540 # 80010b78 <pr>
    8000057c:	6c2000ef          	jal	80000c3e <acquire>
    80000580:	bf65                	j	80000538 <printk+0x28>
      consputc(cx);
    80000582:	d09ff0ef          	jal	8000028a <consputc>
  for (i = 0; (cx = fmt[i] & 0xff) != 0; i++) {
    80000586:	001a079b          	addiw	a5,s4,1
    8000058a:	8a3e                	mv	s4,a5
    8000058c:	97a6                	add	a5,a5,s1
    8000058e:	0007c503          	lbu	a0,0(a5)
    80000592:	1c050363          	beqz	a0,80000758 <printk+0x248>
    if (cx != '%') {
    80000596:	ff3516e3          	bne	a0,s3,80000582 <printk+0x72>
    i++;
    8000059a:	001a091b          	addiw	s2,s4,1
    c0 = fmt[i + 0] & 0xff;
    8000059e:	012487b3          	add	a5,s1,s2
    800005a2:	0007ca83          	lbu	s5,0(a5)
    if (c0)
    800005a6:	200a8763          	beqz	s5,800007b4 <printk+0x2a4>
      c1 = fmt[i + 1] & 0xff;
    800005aa:	0017c703          	lbu	a4,1(a5)
    if (c1)
    800005ae:	1e070a63          	beqz	a4,800007a2 <printk+0x292>
    if (c0 == 'd') {
    800005b2:	037a8963          	beq	s5,s7,800005e4 <printk+0xd4>
    } else if (c0 == 'l' && c1 == 'd') {
    800005b6:	f94a8793          	addi	a5,s5,-108
    800005ba:	0017b793          	seqz	a5,a5
    800005be:	f9c70693          	addi	a3,a4,-100
    800005c2:	0016b693          	seqz	a3,a3
    800005c6:	8efd                	and	a3,a3,a5
    800005c8:	ca9d                	beqz	a3,800005fe <printk+0xee>
      printint(va_arg(ap, uint64), 10, 1);
    800005ca:	f8843783          	ld	a5,-120(s0)
    800005ce:	00878713          	addi	a4,a5,8
    800005d2:	f8e43423          	sd	a4,-120(s0)
    800005d6:	4605                	li	a2,1
    800005d8:	85da                	mv	a1,s6
    800005da:	6388                	ld	a0,0(a5)
    800005dc:	ea1ff0ef          	jal	8000047c <printint>
      i += 1;
    800005e0:	2a09                	addiw	s4,s4,2
    800005e2:	b755                	j	80000586 <printk+0x76>
      printint(va_arg(ap, int), 10, 1);
    800005e4:	f8843783          	ld	a5,-120(s0)
    800005e8:	00878713          	addi	a4,a5,8
    800005ec:	f8e43423          	sd	a4,-120(s0)
    800005f0:	4605                	li	a2,1
    800005f2:	85da                	mv	a1,s6
    800005f4:	4388                	lw	a0,0(a5)
    800005f6:	e87ff0ef          	jal	8000047c <printint>
    i++;
    800005fa:	8a4a                	mv	s4,s2
    800005fc:	b769                	j	80000586 <printk+0x76>
      c2 = fmt[i + 2] & 0xff;
    800005fe:	012486b3          	add	a3,s1,s2
    80000602:	863a                	mv	a2,a4
    80000604:	0026c703          	lbu	a4,2(a3)
    80000608:	aa65                	j	800007c0 <printk+0x2b0>
      printint(va_arg(ap, uint64), 10, 1);
    8000060a:	f8843783          	ld	a5,-120(s0)
    8000060e:	00878713          	addi	a4,a5,8
    80000612:	f8e43423          	sd	a4,-120(s0)
    80000616:	4605                	li	a2,1
    80000618:	45a9                	li	a1,10
    8000061a:	6388                	ld	a0,0(a5)
    8000061c:	e61ff0ef          	jal	8000047c <printint>
      i += 2;
    80000620:	2a0d                	addiw	s4,s4,3
    80000622:	b795                	j	80000586 <printk+0x76>
      printint(va_arg(ap, uint32), 10, 0);
    80000624:	f8843783          	ld	a5,-120(s0)
    80000628:	00878713          	addi	a4,a5,8
    8000062c:	f8e43423          	sd	a4,-120(s0)
    80000630:	4601                	li	a2,0
    80000632:	85da                	mv	a1,s6
    80000634:	0007e503          	lwu	a0,0(a5)
    80000638:	e45ff0ef          	jal	8000047c <printint>
    8000063c:	bf7d                	j	800005fa <printk+0xea>
      printint(va_arg(ap, uint64), 10, 0);
    8000063e:	f8843783          	ld	a5,-120(s0)
    80000642:	00878713          	addi	a4,a5,8
    80000646:	f8e43423          	sd	a4,-120(s0)
    8000064a:	4601                	li	a2,0
    8000064c:	85da                	mv	a1,s6
    8000064e:	6388                	ld	a0,0(a5)
    80000650:	e2dff0ef          	jal	8000047c <printint>
      i += 1;
    80000654:	2a09                	addiw	s4,s4,2
    80000656:	bf05                	j	80000586 <printk+0x76>
      printint(va_arg(ap, uint64), 10, 0);
    80000658:	f8843783          	ld	a5,-120(s0)
    8000065c:	00878713          	addi	a4,a5,8
    80000660:	f8e43423          	sd	a4,-120(s0)
    80000664:	4601                	li	a2,0
    80000666:	45a9                	li	a1,10
    80000668:	6388                	ld	a0,0(a5)
    8000066a:	e13ff0ef          	jal	8000047c <printint>
      i += 2;
    8000066e:	2a0d                	addiw	s4,s4,3
    80000670:	bf19                	j	80000586 <printk+0x76>
      printint(va_arg(ap, uint32), 16, 0);
    80000672:	f8843783          	ld	a5,-120(s0)
    80000676:	00878713          	addi	a4,a5,8
    8000067a:	f8e43423          	sd	a4,-120(s0)
    8000067e:	4601                	li	a2,0
    80000680:	45c1                	li	a1,16
    80000682:	0007e503          	lwu	a0,0(a5)
    80000686:	df7ff0ef          	jal	8000047c <printint>
    8000068a:	bf85                	j	800005fa <printk+0xea>
      printint(va_arg(ap, uint64), 16, 0);
    8000068c:	f8843783          	ld	a5,-120(s0)
    80000690:	00878713          	addi	a4,a5,8
    80000694:	f8e43423          	sd	a4,-120(s0)
    80000698:	4601                	li	a2,0
    8000069a:	45c1                	li	a1,16
    8000069c:	6388                	ld	a0,0(a5)
    8000069e:	ddfff0ef          	jal	8000047c <printint>
      i += 1;
    800006a2:	2a09                	addiw	s4,s4,2
    800006a4:	b5cd                	j	80000586 <printk+0x76>
      printint(va_arg(ap, uint64), 16, 0);
    800006a6:	f8843783          	ld	a5,-120(s0)
    800006aa:	00878713          	addi	a4,a5,8
    800006ae:	f8e43423          	sd	a4,-120(s0)
    800006b2:	45c1                	li	a1,16
    800006b4:	6388                	ld	a0,0(a5)
    800006b6:	dc7ff0ef          	jal	8000047c <printint>
      i += 2;
    800006ba:	2a0d                	addiw	s4,s4,3
    800006bc:	b5e9                	j	80000586 <printk+0x76>
    800006be:	f466                	sd	s9,40(sp)
      printptr(va_arg(ap, uint64));
    800006c0:	f8843783          	ld	a5,-120(s0)
    800006c4:	00878713          	addi	a4,a5,8
    800006c8:	f8e43423          	sd	a4,-120(s0)
    800006cc:	0007ba83          	ld	s5,0(a5)
  consputc('0');
    800006d0:	03000513          	li	a0,48
    800006d4:	bb7ff0ef          	jal	8000028a <consputc>
  consputc('x');
    800006d8:	07800513          	li	a0,120
    800006dc:	bafff0ef          	jal	8000028a <consputc>
    800006e0:	4a41                	li	s4,16
    consputc(digits[x >> (sizeof(uint64) * 8 - 4)]);
    800006e2:	00008c97          	auipc	s9,0x8
    800006e6:	186c8c93          	addi	s9,s9,390 # 80008868 <digits>
    800006ea:	03cad793          	srli	a5,s5,0x3c
    800006ee:	97e6                	add	a5,a5,s9
    800006f0:	0007c503          	lbu	a0,0(a5)
    800006f4:	b97ff0ef          	jal	8000028a <consputc>
  for (i = 0; i < (sizeof(uint64) * 2); i++, x <<= 4)
    800006f8:	0a92                	slli	s5,s5,0x4
    800006fa:	3a7d                	addiw	s4,s4,-1
    800006fc:	fe0a17e3          	bnez	s4,800006ea <printk+0x1da>
    80000700:	7ca2                	ld	s9,40(sp)
    80000702:	bde5                	j	800005fa <printk+0xea>
    } else if (c0 == 'c') {
      consputc(va_arg(ap, uint));
    80000704:	f8843783          	ld	a5,-120(s0)
    80000708:	00878713          	addi	a4,a5,8
    8000070c:	f8e43423          	sd	a4,-120(s0)
    80000710:	4388                	lw	a0,0(a5)
    80000712:	b79ff0ef          	jal	8000028a <consputc>
    80000716:	b5d5                	j	800005fa <printk+0xea>
    } else if (c0 == 's') {
      if ((s = va_arg(ap, char *)) == 0)
    80000718:	f8843783          	ld	a5,-120(s0)
    8000071c:	00878713          	addi	a4,a5,8
    80000720:	f8e43423          	sd	a4,-120(s0)
    80000724:	0007ba03          	ld	s4,0(a5)
    80000728:	000a0d63          	beqz	s4,80000742 <printk+0x232>
        s = "(null)";
      for (; *s; s++)
    8000072c:	000a4503          	lbu	a0,0(s4)
    80000730:	ec0505e3          	beqz	a0,800005fa <printk+0xea>
        consputc(*s);
    80000734:	b57ff0ef          	jal	8000028a <consputc>
      for (; *s; s++)
    80000738:	0a05                	addi	s4,s4,1
    8000073a:	000a4503          	lbu	a0,0(s4)
    8000073e:	f97d                	bnez	a0,80000734 <printk+0x224>
    80000740:	bd6d                	j	800005fa <printk+0xea>
        s = "(null)";
    80000742:	00008a17          	auipc	s4,0x8
    80000746:	8c6a0a13          	addi	s4,s4,-1850 # 80008008 <etext+0x8>
      for (; *s; s++)
    8000074a:	02800513          	li	a0,40
    8000074e:	b7dd                	j	80000734 <printk+0x224>
    } else if (c0 == '%') {
      consputc('%');
    80000750:	8556                	mv	a0,s5
    80000752:	b39ff0ef          	jal	8000028a <consputc>
    80000756:	b555                	j	800005fa <printk+0xea>
    80000758:	7906                	ld	s2,96(sp)
    8000075a:	69e6                	ld	s3,88(sp)
    8000075c:	6a46                	ld	s4,80(sp)
    8000075e:	6aa6                	ld	s5,72(sp)
    80000760:	6b06                	ld	s6,64(sp)
    80000762:	7be2                	ld	s7,56(sp)
    80000764:	7c42                	ld	s8,48(sp)
    80000766:	7d02                	ld	s10,32(sp)
    80000768:	6de2                	ld	s11,24(sp)
      consputc(c0);
    }
  }
  va_end(ap);

  if (panicking == 0)
    8000076a:	00008797          	auipc	a5,0x8
    8000076e:	33a7a783          	lw	a5,826(a5) # 80008aa4 <panicking>
    80000772:	c38d                	beqz	a5,80000794 <printk+0x284>
    release(&pr.lock);

  return 0;
}
    80000774:	4501                	li	a0,0
    80000776:	70e6                	ld	ra,120(sp)
    80000778:	7446                	ld	s0,112(sp)
    8000077a:	74a6                	ld	s1,104(sp)
    8000077c:	6129                	addi	sp,sp,192
    8000077e:	8082                	ret
    80000780:	7906                	ld	s2,96(sp)
    80000782:	69e6                	ld	s3,88(sp)
    80000784:	6a46                	ld	s4,80(sp)
    80000786:	6aa6                	ld	s5,72(sp)
    80000788:	6b06                	ld	s6,64(sp)
    8000078a:	7be2                	ld	s7,56(sp)
    8000078c:	7c42                	ld	s8,48(sp)
    8000078e:	7d02                	ld	s10,32(sp)
    80000790:	6de2                	ld	s11,24(sp)
    80000792:	bfe1                	j	8000076a <printk+0x25a>
    release(&pr.lock);
    80000794:	00010517          	auipc	a0,0x10
    80000798:	3e450513          	addi	a0,a0,996 # 80010b78 <pr>
    8000079c:	526000ef          	jal	80000cc2 <release>
  return 0;
    800007a0:	bfd1                	j	80000774 <printk+0x264>
    if (c0 == 'd') {
    800007a2:	e57a81e3          	beq	s5,s7,800005e4 <printk+0xd4>
    } else if (c0 == 'l' && c1 == 'd') {
    800007a6:	f94a8793          	addi	a5,s5,-108
    800007aa:	0017b793          	seqz	a5,a5
    800007ae:	863a                	mv	a2,a4
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    800007b0:	4681                	li	a3,0
    800007b2:	a01d                	j	800007d8 <printk+0x2c8>
    } else if (c0 == 'l' && c1 == 'd') {
    800007b4:	f94a8793          	addi	a5,s5,-108
    800007b8:	0017b793          	seqz	a5,a5
    c1 = c2 = 0;
    800007bc:	8656                	mv	a2,s5
    800007be:	8756                	mv	a4,s5
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'd') {
    800007c0:	f9460693          	addi	a3,a2,-108
    800007c4:	0016b693          	seqz	a3,a3
    800007c8:	8efd                	and	a3,a3,a5
    800007ca:	f9c70593          	addi	a1,a4,-100
    800007ce:	0015b593          	seqz	a1,a1
    800007d2:	8df5                	and	a1,a1,a3
    800007d4:	e2059be3          	bnez	a1,8000060a <printk+0xfa>
    } else if (c0 == 'u') {
    800007d8:	e58a86e3          	beq	s5,s8,80000624 <printk+0x114>
    } else if (c0 == 'l' && c1 == 'u') {
    800007dc:	f8b60593          	addi	a1,a2,-117
    800007e0:	0015b593          	seqz	a1,a1
    800007e4:	8dfd                	and	a1,a1,a5
    800007e6:	e4059ce3          	bnez	a1,8000063e <printk+0x12e>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'u') {
    800007ea:	f8b70593          	addi	a1,a4,-117
    800007ee:	0015b593          	seqz	a1,a1
    800007f2:	8df5                	and	a1,a1,a3
    800007f4:	e60592e3          	bnez	a1,80000658 <printk+0x148>
    } else if (c0 == 'x') {
    800007f8:	e7aa8de3          	beq	s5,s10,80000672 <printk+0x162>
    } else if (c0 == 'l' && c1 == 'x') {
    800007fc:	f8860613          	addi	a2,a2,-120
    80000800:	00163613          	seqz	a2,a2
    80000804:	8e7d                	and	a2,a2,a5
    80000806:	e80613e3          	bnez	a2,8000068c <printk+0x17c>
    } else if (c0 == 'l' && c1 == 'l' && c2 == 'x') {
    8000080a:	f8870713          	addi	a4,a4,-120
    8000080e:	00173713          	seqz	a4,a4
    80000812:	8f75                	and	a4,a4,a3
    80000814:	e80719e3          	bnez	a4,800006a6 <printk+0x196>
    } else if (c0 == 'p') {
    80000818:	ebba83e3          	beq	s5,s11,800006be <printk+0x1ae>
    } else if (c0 == 'c') {
    8000081c:	06300793          	li	a5,99
    80000820:	eefa82e3          	beq	s5,a5,80000704 <printk+0x1f4>
    } else if (c0 == 's') {
    80000824:	07300793          	li	a5,115
    80000828:	eefa88e3          	beq	s5,a5,80000718 <printk+0x208>
    } else if (c0 == '%') {
    8000082c:	02500793          	li	a5,37
    80000830:	f2fa80e3          	beq	s5,a5,80000750 <printk+0x240>
    } else if (c0 == 0) {
    80000834:	f40a86e3          	beqz	s5,80000780 <printk+0x270>
      consputc('%');
    80000838:	02500513          	li	a0,37
    8000083c:	a4fff0ef          	jal	8000028a <consputc>
      consputc(c0);
    80000840:	8556                	mv	a0,s5
    80000842:	a49ff0ef          	jal	8000028a <consputc>
    80000846:	bb55                	j	800005fa <printk+0xea>

0000000080000848 <panic>:

void
panic(char *s)
{
    80000848:	1101                	addi	sp,sp,-32
    8000084a:	ec06                	sd	ra,24(sp)
    8000084c:	e822                	sd	s0,16(sp)
    8000084e:	e426                	sd	s1,8(sp)
    80000850:	e04a                	sd	s2,0(sp)
    80000852:	1000                	addi	s0,sp,32
    80000854:	892a                	mv	s2,a0
  panicking = 1;
    80000856:	4485                	li	s1,1
    80000858:	00008797          	auipc	a5,0x8
    8000085c:	2497a623          	sw	s1,588(a5) # 80008aa4 <panicking>
  printk("panic: ");
    80000860:	00007517          	auipc	a0,0x7
    80000864:	7b850513          	addi	a0,a0,1976 # 80008018 <etext+0x18>
    80000868:	ca9ff0ef          	jal	80000510 <printk>
  printk("%s\n", s);
    8000086c:	85ca                	mv	a1,s2
    8000086e:	00007517          	auipc	a0,0x7
    80000872:	7b250513          	addi	a0,a0,1970 # 80008020 <etext+0x20>
    80000876:	c9bff0ef          	jal	80000510 <printk>
  panicked = 1; // freeze uart output from other CPUs
    8000087a:	00008797          	auipc	a5,0x8
    8000087e:	2297a323          	sw	s1,550(a5) # 80008aa0 <panicked>
  for (;;)
    80000882:	a001                	j	80000882 <panic+0x3a>

0000000080000884 <printkinit>:
    ;
}

void
printkinit(void)
{
    80000884:	1141                	addi	sp,sp,-16
    80000886:	e406                	sd	ra,8(sp)
    80000888:	e022                	sd	s0,0(sp)
    8000088a:	0800                	addi	s0,sp,16
  initlock(&pr.lock, "pr");
    8000088c:	00007597          	auipc	a1,0x7
    80000890:	79c58593          	addi	a1,a1,1948 # 80008028 <etext+0x28>
    80000894:	00010517          	auipc	a0,0x10
    80000898:	2e450513          	addi	a0,a0,740 # 80010b78 <pr>
    8000089c:	322000ef          	jal	80000bbe <initlock>
}
    800008a0:	60a2                	ld	ra,8(sp)
    800008a2:	6402                	ld	s0,0(sp)
    800008a4:	0141                	addi	sp,sp,16
    800008a6:	8082                	ret

00000000800008a8 <uartinit>:
extern volatile int panicking; // from printk.c
extern volatile int panicked;  // from printk.c

void
uartinit(void)
{
    800008a8:	1141                	addi	sp,sp,-16
    800008aa:	e406                	sd	ra,8(sp)
    800008ac:	e022                	sd	s0,0(sp)
    800008ae:	0800                	addi	s0,sp,16
  // disable interrupts.
  WriteReg(IER, 0x00);
    800008b0:	100007b7          	lui	a5,0x10000
    800008b4:	000780a3          	sb	zero,1(a5) # 10000001 <_entry-0x6fffffff>

  // special mode to set baud rate.
  WriteReg(LCR, LCR_BAUD_LATCH);
    800008b8:	10000737          	lui	a4,0x10000
    800008bc:	f8000693          	li	a3,-128
    800008c0:	00d701a3          	sb	a3,3(a4) # 10000003 <_entry-0x6ffffffd>

  // LSB for baud rate of 38.4K.
  WriteReg(0, 0x03);
    800008c4:	468d                	li	a3,3
    800008c6:	10000637          	lui	a2,0x10000
    800008ca:	00d60023          	sb	a3,0(a2) # 10000000 <_entry-0x70000000>

  // MSB for baud rate of 38.4K.
  WriteReg(1, 0x00);
    800008ce:	000780a3          	sb	zero,1(a5)

  // leave set-baud mode,
  // and set word length to 8 bits, no parity.
  WriteReg(LCR, LCR_EIGHT_BITS);
    800008d2:	00d701a3          	sb	a3,3(a4)

  // reset and enable FIFOs.
  WriteReg(FCR, FCR_FIFO_ENABLE | FCR_FIFO_CLEAR);
    800008d6:	8732                	mv	a4,a2
    800008d8:	461d                	li	a2,7
    800008da:	00c70123          	sb	a2,2(a4)

  // enable transmit and receive interrupts.
  WriteReg(IER, IER_TX_ENABLE | IER_RX_ENABLE);
    800008de:	00d780a3          	sb	a3,1(a5)

  initsleeplock(&tx_lock, "uart");
    800008e2:	00007597          	auipc	a1,0x7
    800008e6:	74e58593          	addi	a1,a1,1870 # 80008030 <etext+0x30>
    800008ea:	00010517          	auipc	a0,0x10
    800008ee:	2a650513          	addi	a0,a0,678 # 80010b90 <tx_lock>
    800008f2:	521030ef          	jal	80004612 <initsleeplock>
}
    800008f6:	60a2                	ld	ra,8(sp)
    800008f8:	6402                	ld	s0,0(sp)
    800008fa:	0141                	addi	sp,sp,16
    800008fc:	8082                	ret

00000000800008fe <uartwrite>:
// transmit buf[] to the uart. it blocks if the
// uart is busy, so it cannot be called from
// interrupts, only from write() system calls.
void
uartwrite(char buf[], int n)
{
    800008fe:	7139                	addi	sp,sp,-64
    80000900:	fc06                	sd	ra,56(sp)
    80000902:	f822                	sd	s0,48(sp)
    80000904:	f04a                	sd	s2,32(sp)
    80000906:	e456                	sd	s5,8(sp)
    80000908:	0080                	addi	s0,sp,64
    8000090a:	8aaa                	mv	s5,a0
    8000090c:	892e                	mv	s2,a1
  acquiresleep(&tx_lock);
    8000090e:	00010517          	auipc	a0,0x10
    80000912:	28250513          	addi	a0,a0,642 # 80010b90 <tx_lock>
    80000916:	533030ef          	jal	80004648 <acquiresleep>

  int i = 0;
  while (i < n) {
    8000091a:	05205963          	blez	s2,8000096c <uartwrite+0x6e>
    8000091e:	f426                	sd	s1,40(sp)
    80000920:	ec4e                	sd	s3,24(sp)
    80000922:	e852                	sd	s4,16(sp)
    80000924:	e05a                	sd	s6,0(sp)
  int i = 0;
    80000926:	4481                	li	s1,0
    sleep_prepare(&tx_chan);
    80000928:	00008a17          	auipc	s4,0x8
    8000092c:	180a0a13          	addi	s4,s4,384 # 80008aa8 <tx_chan>
    if (ReadReg(LSR) & LSR_TX_IDLE) {
    80000930:	100009b7          	lui	s3,0x10000
    80000934:	0995                	addi	s3,s3,5 # 10000005 <_entry-0x6ffffffb>
      WriteReg(THR, buf[i]);
    80000936:	10000b37          	lui	s6,0x10000
    8000093a:	a029                	j	80000944 <uartwrite+0x46>
      i += 1;
    } else {
      sleep();
    8000093c:	6dc010ef          	jal	80002018 <sleep>
  while (i < n) {
    80000940:	0324d263          	bge	s1,s2,80000964 <uartwrite+0x66>
    sleep_prepare(&tx_chan);
    80000944:	8552                	mv	a0,s4
    80000946:	696010ef          	jal	80001fdc <sleep_prepare>
    if (ReadReg(LSR) & LSR_TX_IDLE) {
    8000094a:	0009c783          	lbu	a5,0(s3)
    8000094e:	0207f793          	andi	a5,a5,32
    80000952:	d7ed                	beqz	a5,8000093c <uartwrite+0x3e>
      WriteReg(THR, buf[i]);
    80000954:	009a87b3          	add	a5,s5,s1
    80000958:	0007c783          	lbu	a5,0(a5)
    8000095c:	00fb0023          	sb	a5,0(s6) # 10000000 <_entry-0x70000000>
      i += 1;
    80000960:	2485                	addiw	s1,s1,1
    80000962:	bff9                	j	80000940 <uartwrite+0x42>
    80000964:	74a2                	ld	s1,40(sp)
    80000966:	69e2                	ld	s3,24(sp)
    80000968:	6a42                	ld	s4,16(sp)
    8000096a:	6b02                	ld	s6,0(sp)
    }
  }

  releasesleep(&tx_lock);
    8000096c:	00010517          	auipc	a0,0x10
    80000970:	22450513          	addi	a0,a0,548 # 80010b90 <tx_lock>
    80000974:	529030ef          	jal	8000469c <releasesleep>
}
    80000978:	70e2                	ld	ra,56(sp)
    8000097a:	7442                	ld	s0,48(sp)
    8000097c:	7902                	ld	s2,32(sp)
    8000097e:	6aa2                	ld	s5,8(sp)
    80000980:	6121                	addi	sp,sp,64
    80000982:	8082                	ret

0000000080000984 <uartputc_sync>:
// interrupts, for use by kernel printk() and
// to echo characters. it spins waiting for the uart's
// output register to be empty.
void
uartputc_sync(int c)
{
    80000984:	1101                	addi	sp,sp,-32
    80000986:	ec06                	sd	ra,24(sp)
    80000988:	e822                	sd	s0,16(sp)
    8000098a:	e426                	sd	s1,8(sp)
    8000098c:	1000                	addi	s0,sp,32
    8000098e:	84aa                	mv	s1,a0
  if (panicking == 0)
    80000990:	00008797          	auipc	a5,0x8
    80000994:	1147a783          	lw	a5,276(a5) # 80008aa4 <panicking>
    80000998:	cb91                	beqz	a5,800009ac <uartputc_sync+0x28>
    push_off();

  if (panicked) {
    8000099a:	00008797          	auipc	a5,0x8
    8000099e:	1067a783          	lw	a5,262(a5) # 80008aa0 <panicked>
    for (;;)
      ;
  }

  // wait for UART to set Transmit Holding Empty in LSR.
  while ((ReadReg(LSR) & LSR_TX_IDLE) == 0)
    800009a2:	10000737          	lui	a4,0x10000
    800009a6:	0715                	addi	a4,a4,5 # 10000005 <_entry-0x6ffffffb>
  if (panicked) {
    800009a8:	c789                	beqz	a5,800009b2 <uartputc_sync+0x2e>
    for (;;)
    800009aa:	a001                	j	800009aa <uartputc_sync+0x26>
    push_off();
    800009ac:	258000ef          	jal	80000c04 <push_off>
    800009b0:	b7ed                	j	8000099a <uartputc_sync+0x16>
  while ((ReadReg(LSR) & LSR_TX_IDLE) == 0)
    800009b2:	00074783          	lbu	a5,0(a4)
    800009b6:	0207f793          	andi	a5,a5,32
    800009ba:	dfe5                	beqz	a5,800009b2 <uartputc_sync+0x2e>
    ;
  WriteReg(THR, c);
    800009bc:	100007b7          	lui	a5,0x10000
    800009c0:	00978023          	sb	s1,0(a5) # 10000000 <_entry-0x70000000>

  if (panicking == 0)
    800009c4:	00008797          	auipc	a5,0x8
    800009c8:	0e07a783          	lw	a5,224(a5) # 80008aa4 <panicking>
    800009cc:	c791                	beqz	a5,800009d8 <uartputc_sync+0x54>
    pop_off();
}
    800009ce:	60e2                	ld	ra,24(sp)
    800009d0:	6442                	ld	s0,16(sp)
    800009d2:	64a2                	ld	s1,8(sp)
    800009d4:	6105                	addi	sp,sp,32
    800009d6:	8082                	ret
    pop_off();
    800009d8:	2a2000ef          	jal	80000c7a <pop_off>
}
    800009dc:	bfcd                	j	800009ce <uartputc_sync+0x4a>

00000000800009de <uartintr>:
// handle a uart interrupt, raised because input has
// arrived, or the uart is ready for more output, or
// both. called from devintr().
void
uartintr(void)
{
    800009de:	1101                	addi	sp,sp,-32
    800009e0:	ec06                	sd	ra,24(sp)
    800009e2:	e822                	sd	s0,16(sp)
    800009e4:	e426                	sd	s1,8(sp)
    800009e6:	e04a                	sd	s2,0(sp)
    800009e8:	1000                	addi	s0,sp,32
  ReadReg(ISR); // acknowledge the interrupt
    800009ea:	100007b7          	lui	a5,0x10000
    800009ee:	0027c783          	lbu	a5,2(a5) # 10000002 <_entry-0x6ffffffe>

  if (ReadReg(LSR) & LSR_TX_IDLE) {
    800009f2:	100007b7          	lui	a5,0x10000
    800009f6:	0057c783          	lbu	a5,5(a5) # 10000005 <_entry-0x6ffffffb>
    800009fa:	0207f793          	andi	a5,a5,32
    800009fe:	ef99                	bnez	a5,80000a1c <uartintr+0x3e>
  if (ReadReg(LSR) & LSR_RX_READY) {
    80000a00:	100004b7          	lui	s1,0x10000
    80000a04:	0495                	addi	s1,s1,5 # 10000005 <_entry-0x6ffffffb>
    return ReadReg(RHR);
    80000a06:	10000937          	lui	s2,0x10000
  if (ReadReg(LSR) & LSR_RX_READY) {
    80000a0a:	0004c783          	lbu	a5,0(s1)
    80000a0e:	8b85                	andi	a5,a5,1
    80000a10:	cf89                	beqz	a5,80000a2a <uartintr+0x4c>
  // read and process incoming characters, if any.
  while (1) {
    int c = uartgetc();
    if (c == -1)
      break;
    consoleintr(c);
    80000a12:	00094503          	lbu	a0,0(s2) # 10000000 <_entry-0x70000000>
    80000a16:	8a7ff0ef          	jal	800002bc <consoleintr>
  while (1) {
    80000a1a:	bfc5                	j	80000a0a <uartintr+0x2c>
    wakeup(&tx_chan);
    80000a1c:	00008517          	auipc	a0,0x8
    80000a20:	08c50513          	addi	a0,a0,140 # 80008aa8 <tx_chan>
    80000a24:	624010ef          	jal	80002048 <wakeup>
    80000a28:	bfe1                	j	80000a00 <uartintr+0x22>
  }
}
    80000a2a:	60e2                	ld	ra,24(sp)
    80000a2c:	6442                	ld	s0,16(sp)
    80000a2e:	64a2                	ld	s1,8(sp)
    80000a30:	6902                	ld	s2,0(sp)
    80000a32:	6105                	addi	sp,sp,32
    80000a34:	8082                	ret

0000000080000a36 <kfree>:
// which normally should have been returned by a
// call to kalloc().  (The exception is when
// initializing the allocator; see kinit above.)
void
kfree(void *pa)
{
    80000a36:	1101                	addi	sp,sp,-32
    80000a38:	ec06                	sd	ra,24(sp)
    80000a3a:	e822                	sd	s0,16(sp)
    80000a3c:	e426                	sd	s1,8(sp)
    80000a3e:	e04a                	sd	s2,0(sp)
    80000a40:	1000                	addi	s0,sp,32
  struct run *r;

  if (((uint64)pa % PGSIZE) != 0 || (char *)pa < end || (uint64)pa >= PHYSTOP)
    80000a42:	00022797          	auipc	a5,0x22
    80000a46:	9c678793          	addi	a5,a5,-1594 # 80022408 <end>
    80000a4a:	00f53733          	sltu	a4,a0,a5
    80000a4e:	47c5                	li	a5,17
    80000a50:	07ee                	slli	a5,a5,0x1b
    80000a52:	17fd                	addi	a5,a5,-1
    80000a54:	00a7b7b3          	sltu	a5,a5,a0
    80000a58:	8fd9                	or	a5,a5,a4
    80000a5a:	03451713          	slli	a4,a0,0x34
    80000a5e:	8fd9                	or	a5,a5,a4
    80000a60:	eb9d                	bnez	a5,80000a96 <kfree+0x60>
    80000a62:	84aa                	mv	s1,a0
    panic("kfree");

  // Fill with junk to catch dangling refs.
  memset(pa, 1, PGSIZE);
    80000a64:	6605                	lui	a2,0x1
    80000a66:	4585                	li	a1,1
    80000a68:	292000ef          	jal	80000cfa <memset>

  r = (struct run *)pa;

  acquire(&kmem.lock);
    80000a6c:	00010917          	auipc	s2,0x10
    80000a70:	15490913          	addi	s2,s2,340 # 80010bc0 <kmem>
    80000a74:	854a                	mv	a0,s2
    80000a76:	1c8000ef          	jal	80000c3e <acquire>
  r->next = kmem.freelist;
    80000a7a:	01893783          	ld	a5,24(s2)
    80000a7e:	e09c                	sd	a5,0(s1)
  kmem.freelist = r;
    80000a80:	00993c23          	sd	s1,24(s2)
  release(&kmem.lock);
    80000a84:	854a                	mv	a0,s2
    80000a86:	23c000ef          	jal	80000cc2 <release>
}
    80000a8a:	60e2                	ld	ra,24(sp)
    80000a8c:	6442                	ld	s0,16(sp)
    80000a8e:	64a2                	ld	s1,8(sp)
    80000a90:	6902                	ld	s2,0(sp)
    80000a92:	6105                	addi	sp,sp,32
    80000a94:	8082                	ret
    panic("kfree");
    80000a96:	00007517          	auipc	a0,0x7
    80000a9a:	5a250513          	addi	a0,a0,1442 # 80008038 <etext+0x38>
    80000a9e:	dabff0ef          	jal	80000848 <panic>

0000000080000aa2 <freerange>:
{
    80000aa2:	7179                	addi	sp,sp,-48
    80000aa4:	f406                	sd	ra,40(sp)
    80000aa6:	f022                	sd	s0,32(sp)
    80000aa8:	ec26                	sd	s1,24(sp)
    80000aaa:	1800                	addi	s0,sp,48
  p = (char *)PGROUNDUP((uint64)pa_start);
    80000aac:	6785                	lui	a5,0x1
    80000aae:	fff78713          	addi	a4,a5,-1 # fff <_entry-0x7ffff001>
    80000ab2:	00e504b3          	add	s1,a0,a4
    80000ab6:	777d                	lui	a4,0xfffff
    80000ab8:	8cf9                	and	s1,s1,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE)
    80000aba:	94be                	add	s1,s1,a5
    80000abc:	0295e263          	bltu	a1,s1,80000ae0 <freerange+0x3e>
    80000ac0:	e84a                	sd	s2,16(sp)
    80000ac2:	e44e                	sd	s3,8(sp)
    80000ac4:	e052                	sd	s4,0(sp)
    80000ac6:	892e                	mv	s2,a1
    kfree(p);
    80000ac8:	8a3a                	mv	s4,a4
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE)
    80000aca:	89be                	mv	s3,a5
    kfree(p);
    80000acc:	01448533          	add	a0,s1,s4
    80000ad0:	f67ff0ef          	jal	80000a36 <kfree>
  for (; p + PGSIZE <= (char *)pa_end; p += PGSIZE)
    80000ad4:	94ce                	add	s1,s1,s3
    80000ad6:	fe997be3          	bgeu	s2,s1,80000acc <freerange+0x2a>
    80000ada:	6942                	ld	s2,16(sp)
    80000adc:	69a2                	ld	s3,8(sp)
    80000ade:	6a02                	ld	s4,0(sp)
}
    80000ae0:	70a2                	ld	ra,40(sp)
    80000ae2:	7402                	ld	s0,32(sp)
    80000ae4:	64e2                	ld	s1,24(sp)
    80000ae6:	6145                	addi	sp,sp,48
    80000ae8:	8082                	ret

0000000080000aea <kinit>:
{
    80000aea:	1141                	addi	sp,sp,-16
    80000aec:	e406                	sd	ra,8(sp)
    80000aee:	e022                	sd	s0,0(sp)
    80000af0:	0800                	addi	s0,sp,16
  initlock(&kmem.lock, "kmem");
    80000af2:	00007597          	auipc	a1,0x7
    80000af6:	54e58593          	addi	a1,a1,1358 # 80008040 <etext+0x40>
    80000afa:	00010517          	auipc	a0,0x10
    80000afe:	0c650513          	addi	a0,a0,198 # 80010bc0 <kmem>
    80000b02:	0bc000ef          	jal	80000bbe <initlock>
  freerange(end, (void *)PHYSTOP);
    80000b06:	45c5                	li	a1,17
    80000b08:	05ee                	slli	a1,a1,0x1b
    80000b0a:	00022517          	auipc	a0,0x22
    80000b0e:	8fe50513          	addi	a0,a0,-1794 # 80022408 <end>
    80000b12:	f91ff0ef          	jal	80000aa2 <freerange>
}
    80000b16:	60a2                	ld	ra,8(sp)
    80000b18:	6402                	ld	s0,0(sp)
    80000b1a:	0141                	addi	sp,sp,16
    80000b1c:	8082                	ret

0000000080000b1e <kalloc>:
// Allocate one 4096-byte page of physical memory.
// Returns a pointer that the kernel can use.
// Returns 0 if the memory cannot be allocated.
void *
kalloc(void)
{
    80000b1e:	1101                	addi	sp,sp,-32
    80000b20:	ec06                	sd	ra,24(sp)
    80000b22:	e822                	sd	s0,16(sp)
    80000b24:	e426                	sd	s1,8(sp)
    80000b26:	1000                	addi	s0,sp,32
  struct run *r;

  acquire(&kmem.lock);
    80000b28:	00010517          	auipc	a0,0x10
    80000b2c:	09850513          	addi	a0,a0,152 # 80010bc0 <kmem>
    80000b30:	10e000ef          	jal	80000c3e <acquire>
  r = kmem.freelist;
    80000b34:	00010497          	auipc	s1,0x10
    80000b38:	0a44b483          	ld	s1,164(s1) # 80010bd8 <kmem+0x18>
  if (r)
    80000b3c:	c49d                	beqz	s1,80000b6a <kalloc+0x4c>
    kmem.freelist = r->next;
    80000b3e:	609c                	ld	a5,0(s1)
    80000b40:	00010717          	auipc	a4,0x10
    80000b44:	08f73c23          	sd	a5,152(a4) # 80010bd8 <kmem+0x18>
  release(&kmem.lock);
    80000b48:	00010517          	auipc	a0,0x10
    80000b4c:	07850513          	addi	a0,a0,120 # 80010bc0 <kmem>
    80000b50:	172000ef          	jal	80000cc2 <release>

  if (r)
    memset((char *)r, 5, PGSIZE); // fill with junk
    80000b54:	6605                	lui	a2,0x1
    80000b56:	4595                	li	a1,5
    80000b58:	8526                	mv	a0,s1
    80000b5a:	1a0000ef          	jal	80000cfa <memset>
  return (void *)r;
}
    80000b5e:	8526                	mv	a0,s1
    80000b60:	60e2                	ld	ra,24(sp)
    80000b62:	6442                	ld	s0,16(sp)
    80000b64:	64a2                	ld	s1,8(sp)
    80000b66:	6105                	addi	sp,sp,32
    80000b68:	8082                	ret
  release(&kmem.lock);
    80000b6a:	00010517          	auipc	a0,0x10
    80000b6e:	05650513          	addi	a0,a0,86 # 80010bc0 <kmem>
    80000b72:	150000ef          	jal	80000cc2 <release>
  if (r)
    80000b76:	b7e5                	j	80000b5e <kalloc+0x40>

0000000080000b78 <freemem>:

uint64
freemem(void)
{
    80000b78:	1101                	addi	sp,sp,-32
    80000b7a:	ec06                	sd	ra,24(sp)
    80000b7c:	e822                	sd	s0,16(sp)
    80000b7e:	e426                	sd	s1,8(sp)
    80000b80:	1000                	addi	s0,sp,32
  struct run *r;
  uint64 pages = 0;

  acquire(&kmem.lock);
    80000b82:	00010517          	auipc	a0,0x10
    80000b86:	03e50513          	addi	a0,a0,62 # 80010bc0 <kmem>
    80000b8a:	0b4000ef          	jal	80000c3e <acquire>
  r = kmem.freelist;
    80000b8e:	00010797          	auipc	a5,0x10
    80000b92:	04a7b783          	ld	a5,74(a5) # 80010bd8 <kmem+0x18>
  while (r) {
    80000b96:	c395                	beqz	a5,80000bba <freemem+0x42>
  uint64 pages = 0;
    80000b98:	4481                	li	s1,0
    pages++;
    80000b9a:	0485                	addi	s1,s1,1
    r = r->next;
    80000b9c:	639c                	ld	a5,0(a5)
  while (r) {
    80000b9e:	fff5                	bnez	a5,80000b9a <freemem+0x22>
  }
  release(&kmem.lock);
    80000ba0:	00010517          	auipc	a0,0x10
    80000ba4:	02050513          	addi	a0,a0,32 # 80010bc0 <kmem>
    80000ba8:	11a000ef          	jal	80000cc2 <release>

  return pages * PGSIZE;
}
    80000bac:	00c49513          	slli	a0,s1,0xc
    80000bb0:	60e2                	ld	ra,24(sp)
    80000bb2:	6442                	ld	s0,16(sp)
    80000bb4:	64a2                	ld	s1,8(sp)
    80000bb6:	6105                	addi	sp,sp,32
    80000bb8:	8082                	ret
  uint64 pages = 0;
    80000bba:	4481                	li	s1,0
    80000bbc:	b7d5                	j	80000ba0 <freemem+0x28>

0000000080000bbe <initlock>:
#include "proc.h"
#include "defs.h"

void
initlock(struct spinlock *lk, char *name)
{
    80000bbe:	1141                	addi	sp,sp,-16
    80000bc0:	e406                	sd	ra,8(sp)
    80000bc2:	e022                	sd	s0,0(sp)
    80000bc4:	0800                	addi	s0,sp,16
  lk->name = name;
    80000bc6:	e50c                	sd	a1,8(a0)
  lk->locked = 0;
    80000bc8:	00052023          	sw	zero,0(a0)
  lk->cpu = 0;
    80000bcc:	00053823          	sd	zero,16(a0)
}
    80000bd0:	60a2                	ld	ra,8(sp)
    80000bd2:	6402                	ld	s0,0(sp)
    80000bd4:	0141                	addi	sp,sp,16
    80000bd6:	8082                	ret

0000000080000bd8 <holding>:
// Interrupts must be off.
int
holding(struct spinlock *lk)
{
  int r;
  r = (lk->locked && lk->cpu == mycpu());
    80000bd8:	411c                	lw	a5,0(a0)
    80000bda:	e399                	bnez	a5,80000be0 <holding+0x8>
    80000bdc:	4501                	li	a0,0
  return r;
}
    80000bde:	8082                	ret
{
    80000be0:	1101                	addi	sp,sp,-32
    80000be2:	ec06                	sd	ra,24(sp)
    80000be4:	e822                	sd	s0,16(sp)
    80000be6:	e426                	sd	s1,8(sp)
    80000be8:	1000                	addi	s0,sp,32
  r = (lk->locked && lk->cpu == mycpu());
    80000bea:	691c                	ld	a5,16(a0)
    80000bec:	84be                	mv	s1,a5
    80000bee:	513000ef          	jal	80001900 <mycpu>
    80000bf2:	40a48533          	sub	a0,s1,a0
    80000bf6:	00153513          	seqz	a0,a0
}
    80000bfa:	60e2                	ld	ra,24(sp)
    80000bfc:	6442                	ld	s0,16(sp)
    80000bfe:	64a2                	ld	s1,8(sp)
    80000c00:	6105                	addi	sp,sp,32
    80000c02:	8082                	ret

0000000080000c04 <push_off>:
// it takes two pop_off()s to undo two push_off()s.  Also, if interrupts
// are initially off, then push_off, pop_off leaves them off.

void
push_off(void)
{
    80000c04:	1101                	addi	sp,sp,-32
    80000c06:	ec06                	sd	ra,24(sp)
    80000c08:	e822                	sd	s0,16(sp)
    80000c0a:	e426                	sd	s1,8(sp)
    80000c0c:	1000                	addi	s0,sp,32
  __asm__ __volatile__("csrrc %0, sstatus, %1" : "=r"(x) : "rK"(x) : "memory");
    80000c0e:	100177f3          	csrrci	a5,sstatus,2
    80000c12:	84be                	mv	s1,a5
  // disable interrupts to prevent an involuntary context
  // switch while using mycpu().
  uint64 flags = rc_sstatus(SSTATUS_SIE);
  int old = !!(flags & SSTATUS_SIE);

  if (mycpu()->noff == 0)
    80000c14:	4ed000ef          	jal	80001900 <mycpu>
    80000c18:	5d3c                	lw	a5,120(a0)
    80000c1a:	cb99                	beqz	a5,80000c30 <push_off+0x2c>
    mycpu()->intena = old;
  mycpu()->noff += 1;
    80000c1c:	4e5000ef          	jal	80001900 <mycpu>
    80000c20:	5d3c                	lw	a5,120(a0)
    80000c22:	2785                	addiw	a5,a5,1
    80000c24:	dd3c                	sw	a5,120(a0)
}
    80000c26:	60e2                	ld	ra,24(sp)
    80000c28:	6442                	ld	s0,16(sp)
    80000c2a:	64a2                	ld	s1,8(sp)
    80000c2c:	6105                	addi	sp,sp,32
    80000c2e:	8082                	ret
    mycpu()->intena = old;
    80000c30:	4d1000ef          	jal	80001900 <mycpu>
  int old = !!(flags & SSTATUS_SIE);
    80000c34:	0014d793          	srli	a5,s1,0x1
    80000c38:	8b85                	andi	a5,a5,1
    mycpu()->intena = old;
    80000c3a:	dd7c                	sw	a5,124(a0)
    80000c3c:	b7c5                	j	80000c1c <push_off+0x18>

0000000080000c3e <acquire>:
{
    80000c3e:	1101                	addi	sp,sp,-32
    80000c40:	ec06                	sd	ra,24(sp)
    80000c42:	e822                	sd	s0,16(sp)
    80000c44:	e426                	sd	s1,8(sp)
    80000c46:	1000                	addi	s0,sp,32
    80000c48:	84aa                	mv	s1,a0
  push_off(); // disable interrupts to avoid deadlock.
    80000c4a:	fbbff0ef          	jal	80000c04 <push_off>
  if (holding(lk))
    80000c4e:	8526                	mv	a0,s1
    80000c50:	f89ff0ef          	jal	80000bd8 <holding>
  while (__atomic_exchange_n(&lk->locked, 1, __ATOMIC_ACQUIRE) != 0)
    80000c54:	4705                	li	a4,1
  if (holding(lk))
    80000c56:	ed01                	bnez	a0,80000c6e <acquire+0x30>
  while (__atomic_exchange_n(&lk->locked, 1, __ATOMIC_ACQUIRE) != 0)
    80000c58:	0ce4a7af          	amoswap.w.aq	a5,a4,(s1)
    80000c5c:	fff5                	bnez	a5,80000c58 <acquire+0x1a>
  lk->cpu = mycpu();
    80000c5e:	4a3000ef          	jal	80001900 <mycpu>
    80000c62:	e888                	sd	a0,16(s1)
}
    80000c64:	60e2                	ld	ra,24(sp)
    80000c66:	6442                	ld	s0,16(sp)
    80000c68:	64a2                	ld	s1,8(sp)
    80000c6a:	6105                	addi	sp,sp,32
    80000c6c:	8082                	ret
    panic("acquire");
    80000c6e:	00007517          	auipc	a0,0x7
    80000c72:	3da50513          	addi	a0,a0,986 # 80008048 <etext+0x48>
    80000c76:	bd3ff0ef          	jal	80000848 <panic>

0000000080000c7a <pop_off>:

void
pop_off(void)
{
    80000c7a:	1141                	addi	sp,sp,-16
    80000c7c:	e406                	sd	ra,8(sp)
    80000c7e:	e022                	sd	s0,0(sp)
    80000c80:	0800                	addi	s0,sp,16
  struct cpu *c = mycpu();
    80000c82:	47f000ef          	jal	80001900 <mycpu>
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80000c86:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80000c8a:	8b89                	andi	a5,a5,2
  if (intr_get())
    80000c8c:	ef99                	bnez	a5,80000caa <pop_off+0x30>
    panic("pop_off - interruptible");
  if (c->noff < 1)
    80000c8e:	5d3c                	lw	a5,120(a0)
    80000c90:	02f05363          	blez	a5,80000cb6 <pop_off+0x3c>
    panic("pop_off");
  c->noff -= 1;
    80000c94:	37fd                	addiw	a5,a5,-1
    80000c96:	dd3c                	sw	a5,120(a0)
  if (c->noff == 0 && c->intena)
    80000c98:	e789                	bnez	a5,80000ca2 <pop_off+0x28>
    80000c9a:	5d7c                	lw	a5,124(a0)
    80000c9c:	c399                	beqz	a5,80000ca2 <pop_off+0x28>
  __asm__ __volatile__("csrs sstatus, %0" ::"rK"(x) : "memory");
    80000c9e:	10016073          	csrsi	sstatus,2
    intr_on();
}
    80000ca2:	60a2                	ld	ra,8(sp)
    80000ca4:	6402                	ld	s0,0(sp)
    80000ca6:	0141                	addi	sp,sp,16
    80000ca8:	8082                	ret
    panic("pop_off - interruptible");
    80000caa:	00007517          	auipc	a0,0x7
    80000cae:	3a650513          	addi	a0,a0,934 # 80008050 <etext+0x50>
    80000cb2:	b97ff0ef          	jal	80000848 <panic>
    panic("pop_off");
    80000cb6:	00007517          	auipc	a0,0x7
    80000cba:	3b250513          	addi	a0,a0,946 # 80008068 <etext+0x68>
    80000cbe:	b8bff0ef          	jal	80000848 <panic>

0000000080000cc2 <release>:
{
    80000cc2:	1101                	addi	sp,sp,-32
    80000cc4:	ec06                	sd	ra,24(sp)
    80000cc6:	e822                	sd	s0,16(sp)
    80000cc8:	e426                	sd	s1,8(sp)
    80000cca:	1000                	addi	s0,sp,32
    80000ccc:	84aa                	mv	s1,a0
  if (!holding(lk))
    80000cce:	f0bff0ef          	jal	80000bd8 <holding>
    80000cd2:	cd11                	beqz	a0,80000cee <release+0x2c>
  lk->cpu = 0;
    80000cd4:	0004b823          	sd	zero,16(s1)
  __atomic_store_n(&lk->locked, 0, __ATOMIC_RELEASE);
    80000cd8:	0310000f          	fence	rw,w
    80000cdc:	0004a023          	sw	zero,0(s1)
  pop_off();
    80000ce0:	f9bff0ef          	jal	80000c7a <pop_off>
}
    80000ce4:	60e2                	ld	ra,24(sp)
    80000ce6:	6442                	ld	s0,16(sp)
    80000ce8:	64a2                	ld	s1,8(sp)
    80000cea:	6105                	addi	sp,sp,32
    80000cec:	8082                	ret
    panic("release");
    80000cee:	00007517          	auipc	a0,0x7
    80000cf2:	38250513          	addi	a0,a0,898 # 80008070 <etext+0x70>
    80000cf6:	b53ff0ef          	jal	80000848 <panic>

0000000080000cfa <memset>:
#include "types.h"

void *
memset(void *dst, int c, uint n)
{
    80000cfa:	1141                	addi	sp,sp,-16
    80000cfc:	e406                	sd	ra,8(sp)
    80000cfe:	e022                	sd	s0,0(sp)
    80000d00:	0800                	addi	s0,sp,16
  char *cdst = (char *)dst;
  int i;
  for (i = 0; i < n; i++) {
    80000d02:	ca19                	beqz	a2,80000d18 <memset+0x1e>
    80000d04:	87aa                	mv	a5,a0
    80000d06:	1602                	slli	a2,a2,0x20
    80000d08:	9201                	srli	a2,a2,0x20
    80000d0a:	00a60733          	add	a4,a2,a0
    cdst[i] = c;
    80000d0e:	00b78023          	sb	a1,0(a5)
  for (i = 0; i < n; i++) {
    80000d12:	0785                	addi	a5,a5,1
    80000d14:	fee79de3          	bne	a5,a4,80000d0e <memset+0x14>
  }
  return dst;
}
    80000d18:	60a2                	ld	ra,8(sp)
    80000d1a:	6402                	ld	s0,0(sp)
    80000d1c:	0141                	addi	sp,sp,16
    80000d1e:	8082                	ret

0000000080000d20 <memcmp>:

int
memcmp(const void *v1, const void *v2, uint n)
{
    80000d20:	1141                	addi	sp,sp,-16
    80000d22:	e406                	sd	ra,8(sp)
    80000d24:	e022                	sd	s0,0(sp)
    80000d26:	0800                	addi	s0,sp,16
  const uchar *s1, *s2;

  s1 = v1;
  s2 = v2;
  while (n-- > 0) {
    80000d28:	ce19                	beqz	a2,80000d46 <memcmp+0x26>
    80000d2a:	1602                	slli	a2,a2,0x20
    80000d2c:	9201                	srli	a2,a2,0x20
    80000d2e:	00c506b3          	add	a3,a0,a2
    if (*s1 != *s2)
    80000d32:	00054783          	lbu	a5,0(a0)
    80000d36:	0005c703          	lbu	a4,0(a1)
    80000d3a:	00e79b63          	bne	a5,a4,80000d50 <memcmp+0x30>
      return *s1 - *s2;
    s1++, s2++;
    80000d3e:	0505                	addi	a0,a0,1
    80000d40:	0585                	addi	a1,a1,1
  while (n-- > 0) {
    80000d42:	fed518e3          	bne	a0,a3,80000d32 <memcmp+0x12>
  }

  return 0;
    80000d46:	4501                	li	a0,0
}
    80000d48:	60a2                	ld	ra,8(sp)
    80000d4a:	6402                	ld	s0,0(sp)
    80000d4c:	0141                	addi	sp,sp,16
    80000d4e:	8082                	ret
      return *s1 - *s2;
    80000d50:	40e7853b          	subw	a0,a5,a4
    80000d54:	bfd5                	j	80000d48 <memcmp+0x28>

0000000080000d56 <memmove>:

void *
memmove(void *dst, const void *src, uint n)
{
    80000d56:	1141                	addi	sp,sp,-16
    80000d58:	e406                	sd	ra,8(sp)
    80000d5a:	e022                	sd	s0,0(sp)
    80000d5c:	0800                	addi	s0,sp,16
  const char *s;
  char *d;

  if (n == 0)
    80000d5e:	c61d                	beqz	a2,80000d8c <memmove+0x36>
    return dst;

  s = src;
  d = dst;
  if (s < d && s + n > d) {
    80000d60:	00a5f963          	bgeu	a1,a0,80000d72 <memmove+0x1c>
    80000d64:	02061693          	slli	a3,a2,0x20
    80000d68:	9281                	srli	a3,a3,0x20
    80000d6a:	00d58733          	add	a4,a1,a3
    80000d6e:	02e56363          	bltu	a0,a4,80000d94 <memmove+0x3e>
    s += n;
    d += n;
    while (n-- > 0)
      *--d = *--s;
  } else
    while (n-- > 0)
    80000d72:	1602                	slli	a2,a2,0x20
    80000d74:	9201                	srli	a2,a2,0x20
    80000d76:	00c587b3          	add	a5,a1,a2
{
    80000d7a:	872a                	mv	a4,a0
      *d++ = *s++;
    80000d7c:	0585                	addi	a1,a1,1
    80000d7e:	0705                	addi	a4,a4,1
    80000d80:	fff5c683          	lbu	a3,-1(a1)
    80000d84:	fed70fa3          	sb	a3,-1(a4)
    while (n-- > 0)
    80000d88:	fef59ae3          	bne	a1,a5,80000d7c <memmove+0x26>

  return dst;
}
    80000d8c:	60a2                	ld	ra,8(sp)
    80000d8e:	6402                	ld	s0,0(sp)
    80000d90:	0141                	addi	sp,sp,16
    80000d92:	8082                	ret
    d += n;
    80000d94:	96aa                	add	a3,a3,a0
    while (n-- > 0)
    80000d96:	fff6079b          	addiw	a5,a2,-1 # fff <_entry-0x7ffff001>
    80000d9a:	1782                	slli	a5,a5,0x20
    80000d9c:	9381                	srli	a5,a5,0x20
    80000d9e:	fff7c793          	not	a5,a5
    80000da2:	97ba                	add	a5,a5,a4
      *--d = *--s;
    80000da4:	177d                	addi	a4,a4,-1
    80000da6:	16fd                	addi	a3,a3,-1
    80000da8:	00074603          	lbu	a2,0(a4)
    80000dac:	00c68023          	sb	a2,0(a3)
    while (n-- > 0)
    80000db0:	fee79ae3          	bne	a5,a4,80000da4 <memmove+0x4e>
    80000db4:	bfe1                	j	80000d8c <memmove+0x36>

0000000080000db6 <memcpy>:

// memcpy exists to placate GCC.  Use memmove.
void *
memcpy(void *dst, const void *src, uint n)
{
    80000db6:	1141                	addi	sp,sp,-16
    80000db8:	e406                	sd	ra,8(sp)
    80000dba:	e022                	sd	s0,0(sp)
    80000dbc:	0800                	addi	s0,sp,16
  return memmove(dst, src, n);
    80000dbe:	f99ff0ef          	jal	80000d56 <memmove>
}
    80000dc2:	60a2                	ld	ra,8(sp)
    80000dc4:	6402                	ld	s0,0(sp)
    80000dc6:	0141                	addi	sp,sp,16
    80000dc8:	8082                	ret

0000000080000dca <strncmp>:

int
strncmp(const char *p, const char *q, uint n)
{
    80000dca:	1141                	addi	sp,sp,-16
    80000dcc:	e406                	sd	ra,8(sp)
    80000dce:	e022                	sd	s0,0(sp)
    80000dd0:	0800                	addi	s0,sp,16
  while (n > 0 && *p && *p == *q)
    80000dd2:	ce01                	beqz	a2,80000dea <strncmp+0x20>
    80000dd4:	00054783          	lbu	a5,0(a0)
    80000dd8:	cb99                	beqz	a5,80000dee <strncmp+0x24>
    80000dda:	0005c703          	lbu	a4,0(a1)
    80000dde:	00f71863          	bne	a4,a5,80000dee <strncmp+0x24>
    n--, p++, q++;
    80000de2:	367d                	addiw	a2,a2,-1
    80000de4:	0505                	addi	a0,a0,1
    80000de6:	0585                	addi	a1,a1,1
  while (n > 0 && *p && *p == *q)
    80000de8:	f675                	bnez	a2,80000dd4 <strncmp+0xa>
  if (n == 0)
    return 0;
    80000dea:	4501                	li	a0,0
    80000dec:	a031                	j	80000df8 <strncmp+0x2e>
  return (uchar)*p - (uchar)*q;
    80000dee:	00054503          	lbu	a0,0(a0)
    80000df2:	0005c783          	lbu	a5,0(a1)
    80000df6:	9d1d                	subw	a0,a0,a5
}
    80000df8:	60a2                	ld	ra,8(sp)
    80000dfa:	6402                	ld	s0,0(sp)
    80000dfc:	0141                	addi	sp,sp,16
    80000dfe:	8082                	ret

0000000080000e00 <strncpy>:

char *
strncpy(char *s, const char *t, int n)
{
    80000e00:	1141                	addi	sp,sp,-16
    80000e02:	e406                	sd	ra,8(sp)
    80000e04:	e022                	sd	s0,0(sp)
    80000e06:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  while (n-- > 0 && (*s++ = *t++) != 0)
    80000e08:	87aa                	mv	a5,a0
    80000e0a:	a011                	j	80000e0e <strncpy+0xe>
    80000e0c:	8636                	mv	a2,a3
    80000e0e:	02c05763          	blez	a2,80000e3c <strncpy+0x3c>
    80000e12:	fff6069b          	addiw	a3,a2,-1
    80000e16:	0785                	addi	a5,a5,1
    80000e18:	0005c703          	lbu	a4,0(a1)
    80000e1c:	fee78fa3          	sb	a4,-1(a5)
    80000e20:	0585                	addi	a1,a1,1
    80000e22:	f76d                	bnez	a4,80000e0c <strncpy+0xc>
    ;
  while (n-- > 0)
    80000e24:	873e                	mv	a4,a5
    80000e26:	00d05b63          	blez	a3,80000e3c <strncpy+0x3c>
    80000e2a:	9fb1                	addw	a5,a5,a2
    80000e2c:	37fd                	addiw	a5,a5,-1
    *s++ = 0;
    80000e2e:	0705                	addi	a4,a4,1
    80000e30:	fe070fa3          	sb	zero,-1(a4)
  while (n-- > 0)
    80000e34:	40e786bb          	subw	a3,a5,a4
    80000e38:	fed04be3          	bgtz	a3,80000e2e <strncpy+0x2e>
  return os;
}
    80000e3c:	60a2                	ld	ra,8(sp)
    80000e3e:	6402                	ld	s0,0(sp)
    80000e40:	0141                	addi	sp,sp,16
    80000e42:	8082                	ret

0000000080000e44 <safestrcpy>:

// Like strncpy but guaranteed to NUL-terminate.
char *
safestrcpy(char *s, const char *t, int n)
{
    80000e44:	1141                	addi	sp,sp,-16
    80000e46:	e406                	sd	ra,8(sp)
    80000e48:	e022                	sd	s0,0(sp)
    80000e4a:	0800                	addi	s0,sp,16
  char *os;

  os = s;
  if (n <= 0)
    80000e4c:	02c05363          	blez	a2,80000e72 <safestrcpy+0x2e>
    80000e50:	fff6069b          	addiw	a3,a2,-1
    80000e54:	1682                	slli	a3,a3,0x20
    80000e56:	9281                	srli	a3,a3,0x20
    80000e58:	96ae                	add	a3,a3,a1
    80000e5a:	87aa                	mv	a5,a0
    return os;
  while (--n > 0 && (*s++ = *t++) != 0)
    80000e5c:	00d58963          	beq	a1,a3,80000e6e <safestrcpy+0x2a>
    80000e60:	0585                	addi	a1,a1,1
    80000e62:	0785                	addi	a5,a5,1
    80000e64:	fff5c703          	lbu	a4,-1(a1)
    80000e68:	fee78fa3          	sb	a4,-1(a5)
    80000e6c:	fb65                	bnez	a4,80000e5c <safestrcpy+0x18>
    ;
  *s = 0;
    80000e6e:	00078023          	sb	zero,0(a5)
  return os;
}
    80000e72:	60a2                	ld	ra,8(sp)
    80000e74:	6402                	ld	s0,0(sp)
    80000e76:	0141                	addi	sp,sp,16
    80000e78:	8082                	ret

0000000080000e7a <strlen>:

int
strlen(const char *s)
{
    80000e7a:	1141                	addi	sp,sp,-16
    80000e7c:	e406                	sd	ra,8(sp)
    80000e7e:	e022                	sd	s0,0(sp)
    80000e80:	0800                	addi	s0,sp,16
  int n;

  for (n = 0; s[n]; n++)
    80000e82:	00054783          	lbu	a5,0(a0)
    80000e86:	cf91                	beqz	a5,80000ea2 <strlen+0x28>
    80000e88:	00150793          	addi	a5,a0,1
    80000e8c:	86be                	mv	a3,a5
    80000e8e:	0785                	addi	a5,a5,1
    80000e90:	fff7c703          	lbu	a4,-1(a5)
    80000e94:	ff65                	bnez	a4,80000e8c <strlen+0x12>
    80000e96:	40a6853b          	subw	a0,a3,a0
    ;
  return n;
}
    80000e9a:	60a2                	ld	ra,8(sp)
    80000e9c:	6402                	ld	s0,0(sp)
    80000e9e:	0141                	addi	sp,sp,16
    80000ea0:	8082                	ret
  for (n = 0; s[n]; n++)
    80000ea2:	4501                	li	a0,0
    80000ea4:	bfdd                	j	80000e9a <strlen+0x20>

0000000080000ea6 <main>:
volatile static int started = 0;

// start() jumps here in supervisor mode on all CPUs.
void
main()
{
    80000ea6:	1141                	addi	sp,sp,-16
    80000ea8:	e406                	sd	ra,8(sp)
    80000eaa:	e022                	sd	s0,0(sp)
    80000eac:	0800                	addi	s0,sp,16
  if (cpuid() == 0) {
    80000eae:	23f000ef          	jal	800018ec <cpuid>
    virtio_disk_init(); // emulated hard disk
    userinit();         // first user process

    __atomic_store_n(&started, 1, __ATOMIC_RELEASE);
  } else {
    while (__atomic_load_n(&started, __ATOMIC_ACQUIRE) == 0)
    80000eb2:	00008717          	auipc	a4,0x8
    80000eb6:	bfa70713          	addi	a4,a4,-1030 # 80008aac <started>
  if (cpuid() == 0) {
    80000eba:	c51d                	beqz	a0,80000ee8 <main+0x42>
    while (__atomic_load_n(&started, __ATOMIC_ACQUIRE) == 0)
    80000ebc:	431c                	lw	a5,0(a4)
    80000ebe:	0230000f          	fence	r,rw
    80000ec2:	2781                	sext.w	a5,a5
    80000ec4:	dfe5                	beqz	a5,80000ebc <main+0x16>
      ;

    printk("hart %d starting\n", cpuid());
    80000ec6:	227000ef          	jal	800018ec <cpuid>
    80000eca:	85aa                	mv	a1,a0
    80000ecc:	00007517          	auipc	a0,0x7
    80000ed0:	1cc50513          	addi	a0,a0,460 # 80008098 <etext+0x98>
    80000ed4:	e3cff0ef          	jal	80000510 <printk>
    kvminithart();  // turn on paging
    80000ed8:	082000ef          	jal	80000f5a <kvminithart>
    trapinithart(); // install kernel trap vector
    80000edc:	1bb010ef          	jal	80002896 <trapinithart>
    plicinithart(); // ask PLIC for device interrupts
    80000ee0:	5a9040ef          	jal	80005c88 <plicinithart>
  }

  scheduler();
    80000ee4:	6cb000ef          	jal	80001dae <scheduler>
    consoleinit();
    80000ee8:	d50ff0ef          	jal	80000438 <consoleinit>
    printkinit();
    80000eec:	999ff0ef          	jal	80000884 <printkinit>
    printk("\n");
    80000ef0:	00007517          	auipc	a0,0x7
    80000ef4:	18850513          	addi	a0,a0,392 # 80008078 <etext+0x78>
    80000ef8:	e18ff0ef          	jal	80000510 <printk>
    printk("xv6 kernel is booting\n");
    80000efc:	00007517          	auipc	a0,0x7
    80000f00:	18450513          	addi	a0,a0,388 # 80008080 <etext+0x80>
    80000f04:	e0cff0ef          	jal	80000510 <printk>
    printk("\n");
    80000f08:	00007517          	auipc	a0,0x7
    80000f0c:	17050513          	addi	a0,a0,368 # 80008078 <etext+0x78>
    80000f10:	e00ff0ef          	jal	80000510 <printk>
    kinit();            // physical page allocator
    80000f14:	bd7ff0ef          	jal	80000aea <kinit>
    kvminit();          // create kernel page table
    80000f18:	2c2000ef          	jal	800011da <kvminit>
    kvminithart();      // turn on paging
    80000f1c:	03e000ef          	jal	80000f5a <kvminithart>
    procinit();         // process table
    80000f20:	10d000ef          	jal	8000182c <procinit>
    trapinit();         // trap vectors
    80000f24:	14f010ef          	jal	80002872 <trapinit>
    trapinithart();     // install kernel trap vector
    80000f28:	16f010ef          	jal	80002896 <trapinithart>
    plicinit();         // set up interrupt controller
    80000f2c:	543040ef          	jal	80005c6e <plicinit>
    plicinithart();     // ask PLIC for device interrupts
    80000f30:	559040ef          	jal	80005c88 <plicinithart>
    binit();            // buffer cache
    80000f34:	264020ef          	jal	80003198 <binit>
    iinit();            // inode table
    80000f38:	7be020ef          	jal	800036f6 <iinit>
    fileinit();         // file table
    80000f3c:	7e2030ef          	jal	8000471e <fileinit>
    virtio_disk_init(); // emulated hard disk
    80000f40:	639040ef          	jal	80005d78 <virtio_disk_init>
    userinit();         // first user process
    80000f44:	4bd000ef          	jal	80001c00 <userinit>
    __atomic_store_n(&started, 1, __ATOMIC_RELEASE);
    80000f48:	00008797          	auipc	a5,0x8
    80000f4c:	b6478793          	addi	a5,a5,-1180 # 80008aac <started>
    80000f50:	4705                	li	a4,1
    80000f52:	0310000f          	fence	rw,w
    80000f56:	c398                	sw	a4,0(a5)
    80000f58:	b771                	j	80000ee4 <main+0x3e>

0000000080000f5a <kvminithart>:

// Switch the current CPU's h/w page table register to
// the kernel's page table, and enable paging.
void
kvminithart()
{
    80000f5a:	1141                	addi	sp,sp,-16
    80000f5c:	e406                	sd	ra,8(sp)
    80000f5e:	e022                	sd	s0,0(sp)
    80000f60:	0800                	addi	s0,sp,16
// flush the TLB.
static inline void
sfence_vma()
{
  // the zero, zero means flush all TLB entries.
  asm volatile("sfence.vma zero, zero" ::: "memory");
    80000f62:	12000073          	sfence.vma
  // wait for any previous writes to the page table memory to finish.
  sfence_vma();

  w_satp(MAKE_SATP(kernel_pagetable));
    80000f66:	00008797          	auipc	a5,0x8
    80000f6a:	b4a7b783          	ld	a5,-1206(a5) # 80008ab0 <kernel_pagetable>
    80000f6e:	83b1                	srli	a5,a5,0xc
    80000f70:	577d                	li	a4,-1
    80000f72:	177e                	slli	a4,a4,0x3f
    80000f74:	8fd9                	or	a5,a5,a4
  asm volatile("csrw satp, %0" : : "r"(x));
    80000f76:	18079073          	csrw	satp,a5
  asm volatile("sfence.vma zero, zero" ::: "memory");
    80000f7a:	12000073          	sfence.vma

  // flush stale entries from the TLB.
  sfence_vma();
}
    80000f7e:	60a2                	ld	ra,8(sp)
    80000f80:	6402                	ld	s0,0(sp)
    80000f82:	0141                	addi	sp,sp,16
    80000f84:	8082                	ret

0000000080000f86 <walk>:
//   21..29 -- 9 bits of level-1 index.
//   12..20 -- 9 bits of level-0 index.
//    0..11 -- 12 bits of byte offset within the page.
pte_t *
walk(pagetable_t pagetable, uint64 va, int alloc)
{
    80000f86:	7139                	addi	sp,sp,-64
    80000f88:	fc06                	sd	ra,56(sp)
    80000f8a:	f822                	sd	s0,48(sp)
    80000f8c:	f426                	sd	s1,40(sp)
    80000f8e:	f04a                	sd	s2,32(sp)
    80000f90:	ec4e                	sd	s3,24(sp)
    80000f92:	e852                	sd	s4,16(sp)
    80000f94:	e456                	sd	s5,8(sp)
    80000f96:	e05a                	sd	s6,0(sp)
    80000f98:	0080                	addi	s0,sp,64
    80000f9a:	84aa                	mv	s1,a0
    80000f9c:	89ae                	mv	s3,a1
    80000f9e:	8b32                	mv	s6,a2
  if (va >= MAXVA)
    80000fa0:	57fd                	li	a5,-1
    80000fa2:	83e9                	srli	a5,a5,0x1a
    80000fa4:	4a79                	li	s4,30
    panic("walk");

  for (int level = 2; level > 0; level--) {
    80000fa6:	4ab1                	li	s5,12
  if (va >= MAXVA)
    80000fa8:	06b7e363          	bltu	a5,a1,8000100e <walk+0x88>
    pte_t *pte = &pagetable[PX(level, va)];
    80000fac:	0149d933          	srl	s2,s3,s4
    80000fb0:	1ff97913          	andi	s2,s2,511
    80000fb4:	090e                	slli	s2,s2,0x3
    80000fb6:	9926                	add	s2,s2,s1
    if (*pte & PTE_V) {
    80000fb8:	00093483          	ld	s1,0(s2)
    80000fbc:	0014f793          	andi	a5,s1,1
      pagetable = (pagetable_t)PTE2PA(*pte);
    80000fc0:	80a9                	srli	s1,s1,0xa
    80000fc2:	04b2                	slli	s1,s1,0xc
    if (*pte & PTE_V) {
    80000fc4:	e395                	bnez	a5,80000fe8 <walk+0x62>
    } else {
      if (!alloc || (pagetable = (pde_t *)kalloc()) == 0)
    80000fc6:	040b0a63          	beqz	s6,8000101a <walk+0x94>
    80000fca:	b55ff0ef          	jal	80000b1e <kalloc>
    80000fce:	84aa                	mv	s1,a0
    80000fd0:	c50d                	beqz	a0,80000ffa <walk+0x74>
        return 0;
      memset(pagetable, 0, PGSIZE);
    80000fd2:	6605                	lui	a2,0x1
    80000fd4:	4581                	li	a1,0
    80000fd6:	d25ff0ef          	jal	80000cfa <memset>
      *pte = PA2PTE(pagetable) | PTE_V;
    80000fda:	00c4d793          	srli	a5,s1,0xc
    80000fde:	07aa                	slli	a5,a5,0xa
    80000fe0:	0017e793          	ori	a5,a5,1
    80000fe4:	00f93023          	sd	a5,0(s2)
  for (int level = 2; level > 0; level--) {
    80000fe8:	3a5d                	addiw	s4,s4,-9
    80000fea:	fd5a11e3          	bne	s4,s5,80000fac <walk+0x26>
    }
  }
  return &pagetable[PX(0, va)];
    80000fee:	00c9d513          	srli	a0,s3,0xc
    80000ff2:	1ff57513          	andi	a0,a0,511
    80000ff6:	050e                	slli	a0,a0,0x3
    80000ff8:	9526                	add	a0,a0,s1
}
    80000ffa:	70e2                	ld	ra,56(sp)
    80000ffc:	7442                	ld	s0,48(sp)
    80000ffe:	74a2                	ld	s1,40(sp)
    80001000:	7902                	ld	s2,32(sp)
    80001002:	69e2                	ld	s3,24(sp)
    80001004:	6a42                	ld	s4,16(sp)
    80001006:	6aa2                	ld	s5,8(sp)
    80001008:	6b02                	ld	s6,0(sp)
    8000100a:	6121                	addi	sp,sp,64
    8000100c:	8082                	ret
    panic("walk");
    8000100e:	00007517          	auipc	a0,0x7
    80001012:	0a250513          	addi	a0,a0,162 # 800080b0 <etext+0xb0>
    80001016:	833ff0ef          	jal	80000848 <panic>
        return 0;
    8000101a:	4501                	li	a0,0
    8000101c:	bff9                	j	80000ffa <walk+0x74>

000000008000101e <walkaddr>:
walkaddr(pagetable_t pagetable, uint64 va)
{
  pte_t *pte;
  uint64 pa;

  if (va >= MAXVA)
    8000101e:	57fd                	li	a5,-1
    80001020:	83e9                	srli	a5,a5,0x1a
    80001022:	00b7f463          	bgeu	a5,a1,8000102a <walkaddr+0xc>
    return 0;
    80001026:	4501                	li	a0,0
    return 0;
  if ((*pte & PTE_U) == 0)
    return 0;
  pa = PTE2PA(*pte);
  return pa;
}
    80001028:	8082                	ret
{
    8000102a:	1141                	addi	sp,sp,-16
    8000102c:	e406                	sd	ra,8(sp)
    8000102e:	e022                	sd	s0,0(sp)
    80001030:	0800                	addi	s0,sp,16
  pte = walk(pagetable, va, 0);
    80001032:	4601                	li	a2,0
    80001034:	f53ff0ef          	jal	80000f86 <walk>
  if (pte == 0)
    80001038:	c519                	beqz	a0,80001046 <walkaddr+0x28>
  if ((*pte & PTE_V) == 0)
    8000103a:	6108                	ld	a0,0(a0)
  if ((*pte & PTE_U) == 0)
    8000103c:	01157713          	andi	a4,a0,17
    80001040:	47c5                	li	a5,17
    80001042:	00f70763          	beq	a4,a5,80001050 <walkaddr+0x32>
    return 0;
    80001046:	4501                	li	a0,0
}
    80001048:	60a2                	ld	ra,8(sp)
    8000104a:	6402                	ld	s0,0(sp)
    8000104c:	0141                	addi	sp,sp,16
    8000104e:	8082                	ret
  pa = PTE2PA(*pte);
    80001050:	8129                	srli	a0,a0,0xa
    80001052:	0532                	slli	a0,a0,0xc
  return pa;
    80001054:	bfd5                	j	80001048 <walkaddr+0x2a>

0000000080001056 <mappages>:
// va and size MUST be page-aligned.
// Returns 0 on success, -1 if walk() couldn't
// allocate a needed page-table page.
int
mappages(pagetable_t pagetable, uint64 va, uint64 size, uint64 pa, int perm)
{
    80001056:	715d                	addi	sp,sp,-80
    80001058:	e486                	sd	ra,72(sp)
    8000105a:	e0a2                	sd	s0,64(sp)
    8000105c:	fc26                	sd	s1,56(sp)
    8000105e:	f84a                	sd	s2,48(sp)
    80001060:	f44e                	sd	s3,40(sp)
    80001062:	f052                	sd	s4,32(sp)
    80001064:	ec56                	sd	s5,24(sp)
    80001066:	e85a                	sd	s6,16(sp)
    80001068:	e45e                	sd	s7,8(sp)
    8000106a:	0880                	addi	s0,sp,80
  uint64 a, last;
  pte_t *pte;

  if ((va % PGSIZE) != 0)
    8000106c:	03459793          	slli	a5,a1,0x34
    80001070:	e7b1                	bnez	a5,800010bc <mappages+0x66>
    80001072:	8a2a                	mv	s4,a0
    80001074:	8aba                	mv	s5,a4
    panic("mappages: va not aligned");

  if ((size % PGSIZE) != 0)
    80001076:	03461793          	slli	a5,a2,0x34
    8000107a:	e7b9                	bnez	a5,800010c8 <mappages+0x72>
    panic("mappages: size not aligned");

  if (size == 0)
    8000107c:	ce21                	beqz	a2,800010d4 <mappages+0x7e>
    panic("mappages: size");

  a = va;
  last = va + size - PGSIZE;
    8000107e:	77fd                	lui	a5,0xfffff
    80001080:	963e                	add	a2,a2,a5
    80001082:	00b60933          	add	s2,a2,a1
  a = va;
    80001086:	84ae                	mv	s1,a1
  for (;;) {
    if ((pte = walk(pagetable, a, 1)) == 0)
    80001088:	4b05                	li	s6,1
    8000108a:	40b689b3          	sub	s3,a3,a1
    if (*pte & PTE_V)
      panic("mappages: remap");
    *pte = PA2PTE(pa) | perm | PTE_V;
    if (a == last)
      break;
    a += PGSIZE;
    8000108e:	6b85                	lui	s7,0x1
    if ((pte = walk(pagetable, a, 1)) == 0)
    80001090:	865a                	mv	a2,s6
    80001092:	85a6                	mv	a1,s1
    80001094:	8552                	mv	a0,s4
    80001096:	ef1ff0ef          	jal	80000f86 <walk>
    8000109a:	c929                	beqz	a0,800010ec <mappages+0x96>
    if (*pte & PTE_V)
    8000109c:	611c                	ld	a5,0(a0)
    8000109e:	8b85                	andi	a5,a5,1
    800010a0:	e3a1                	bnez	a5,800010e0 <mappages+0x8a>
    *pte = PA2PTE(pa) | perm | PTE_V;
    800010a2:	013487b3          	add	a5,s1,s3
    800010a6:	83b1                	srli	a5,a5,0xc
    800010a8:	07aa                	slli	a5,a5,0xa
    800010aa:	0157e7b3          	or	a5,a5,s5
    800010ae:	0017e793          	ori	a5,a5,1
    800010b2:	e11c                	sd	a5,0(a0)
    if (a == last)
    800010b4:	05248863          	beq	s1,s2,80001104 <mappages+0xae>
    a += PGSIZE;
    800010b8:	94de                	add	s1,s1,s7
    if ((pte = walk(pagetable, a, 1)) == 0)
    800010ba:	bfd9                	j	80001090 <mappages+0x3a>
    panic("mappages: va not aligned");
    800010bc:	00007517          	auipc	a0,0x7
    800010c0:	ffc50513          	addi	a0,a0,-4 # 800080b8 <etext+0xb8>
    800010c4:	f84ff0ef          	jal	80000848 <panic>
    panic("mappages: size not aligned");
    800010c8:	00007517          	auipc	a0,0x7
    800010cc:	01050513          	addi	a0,a0,16 # 800080d8 <etext+0xd8>
    800010d0:	f78ff0ef          	jal	80000848 <panic>
    panic("mappages: size");
    800010d4:	00007517          	auipc	a0,0x7
    800010d8:	02450513          	addi	a0,a0,36 # 800080f8 <etext+0xf8>
    800010dc:	f6cff0ef          	jal	80000848 <panic>
      panic("mappages: remap");
    800010e0:	00007517          	auipc	a0,0x7
    800010e4:	02850513          	addi	a0,a0,40 # 80008108 <etext+0x108>
    800010e8:	f60ff0ef          	jal	80000848 <panic>
      return -1;
    800010ec:	557d                	li	a0,-1
    pa += PGSIZE;
  }
  return 0;
}
    800010ee:	60a6                	ld	ra,72(sp)
    800010f0:	6406                	ld	s0,64(sp)
    800010f2:	74e2                	ld	s1,56(sp)
    800010f4:	7942                	ld	s2,48(sp)
    800010f6:	79a2                	ld	s3,40(sp)
    800010f8:	7a02                	ld	s4,32(sp)
    800010fa:	6ae2                	ld	s5,24(sp)
    800010fc:	6b42                	ld	s6,16(sp)
    800010fe:	6ba2                	ld	s7,8(sp)
    80001100:	6161                	addi	sp,sp,80
    80001102:	8082                	ret
  return 0;
    80001104:	4501                	li	a0,0
    80001106:	b7e5                	j	800010ee <mappages+0x98>

0000000080001108 <kvmmap>:
{
    80001108:	1141                	addi	sp,sp,-16
    8000110a:	e406                	sd	ra,8(sp)
    8000110c:	e022                	sd	s0,0(sp)
    8000110e:	0800                	addi	s0,sp,16
    80001110:	87b6                	mv	a5,a3
  if (mappages(kpgtbl, va, sz, pa, perm) != 0)
    80001112:	86b2                	mv	a3,a2
    80001114:	863e                	mv	a2,a5
    80001116:	f41ff0ef          	jal	80001056 <mappages>
    8000111a:	e509                	bnez	a0,80001124 <kvmmap+0x1c>
}
    8000111c:	60a2                	ld	ra,8(sp)
    8000111e:	6402                	ld	s0,0(sp)
    80001120:	0141                	addi	sp,sp,16
    80001122:	8082                	ret
    panic("kvmmap");
    80001124:	00007517          	auipc	a0,0x7
    80001128:	ff450513          	addi	a0,a0,-12 # 80008118 <etext+0x118>
    8000112c:	f1cff0ef          	jal	80000848 <panic>

0000000080001130 <kvmmake>:
{
    80001130:	1101                	addi	sp,sp,-32
    80001132:	ec06                	sd	ra,24(sp)
    80001134:	e822                	sd	s0,16(sp)
    80001136:	e426                	sd	s1,8(sp)
    80001138:	e04a                	sd	s2,0(sp)
    8000113a:	1000                	addi	s0,sp,32
  kpgtbl = (pagetable_t)kalloc();
    8000113c:	9e3ff0ef          	jal	80000b1e <kalloc>
    80001140:	84aa                	mv	s1,a0
  memset(kpgtbl, 0, PGSIZE);
    80001142:	6605                	lui	a2,0x1
    80001144:	4581                	li	a1,0
    80001146:	bb5ff0ef          	jal	80000cfa <memset>
  kvmmap(kpgtbl, UART0, UART0, PGSIZE, PTE_R | PTE_W);
    8000114a:	4719                	li	a4,6
    8000114c:	6685                	lui	a3,0x1
    8000114e:	10000637          	lui	a2,0x10000
    80001152:	85b2                	mv	a1,a2
    80001154:	8526                	mv	a0,s1
    80001156:	fb3ff0ef          	jal	80001108 <kvmmap>
  kvmmap(kpgtbl, VIRTIO0, VIRTIO0, PGSIZE, PTE_R | PTE_W);
    8000115a:	4719                	li	a4,6
    8000115c:	6685                	lui	a3,0x1
    8000115e:	10001637          	lui	a2,0x10001
    80001162:	85b2                	mv	a1,a2
    80001164:	8526                	mv	a0,s1
    80001166:	fa3ff0ef          	jal	80001108 <kvmmap>
  kvmmap(kpgtbl, PLIC, PLIC, 0x4000000, PTE_R | PTE_W);
    8000116a:	4719                	li	a4,6
    8000116c:	040006b7          	lui	a3,0x4000
    80001170:	0c000637          	lui	a2,0xc000
    80001174:	85b2                	mv	a1,a2
    80001176:	8526                	mv	a0,s1
    80001178:	f91ff0ef          	jal	80001108 <kvmmap>
  kvmmap(kpgtbl, KERNBASE, KERNBASE, (uint64)etext - KERNBASE, PTE_R | PTE_X);
    8000117c:	00007917          	auipc	s2,0x7
    80001180:	e8490913          	addi	s2,s2,-380 # 80008000 <etext>
    80001184:	4729                	li	a4,10
    80001186:	800006b7          	lui	a3,0x80000
    8000118a:	96ca                	add	a3,a3,s2
    8000118c:	4605                	li	a2,1
    8000118e:	067e                	slli	a2,a2,0x1f
    80001190:	85b2                	mv	a1,a2
    80001192:	8526                	mv	a0,s1
    80001194:	f75ff0ef          	jal	80001108 <kvmmap>
  kvmmap(kpgtbl, (uint64)etext, (uint64)etext, PHYSTOP - (uint64)etext,
    80001198:	4719                	li	a4,6
    8000119a:	46c5                	li	a3,17
    8000119c:	06ee                	slli	a3,a3,0x1b
    8000119e:	412686b3          	sub	a3,a3,s2
    800011a2:	864a                	mv	a2,s2
    800011a4:	85ca                	mv	a1,s2
    800011a6:	8526                	mv	a0,s1
    800011a8:	f61ff0ef          	jal	80001108 <kvmmap>
  kvmmap(kpgtbl, TRAMPOLINE, (uint64)trampoline, PGSIZE, PTE_R | PTE_X);
    800011ac:	4729                	li	a4,10
    800011ae:	6685                	lui	a3,0x1
    800011b0:	00006617          	auipc	a2,0x6
    800011b4:	e5060613          	addi	a2,a2,-432 # 80007000 <_trampoline>
    800011b8:	040005b7          	lui	a1,0x4000
    800011bc:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    800011be:	05b2                	slli	a1,a1,0xc
    800011c0:	8526                	mv	a0,s1
    800011c2:	f47ff0ef          	jal	80001108 <kvmmap>
  proc_mapstacks(kpgtbl);
    800011c6:	8526                	mv	a0,s1
    800011c8:	5e0000ef          	jal	800017a8 <proc_mapstacks>
}
    800011cc:	8526                	mv	a0,s1
    800011ce:	60e2                	ld	ra,24(sp)
    800011d0:	6442                	ld	s0,16(sp)
    800011d2:	64a2                	ld	s1,8(sp)
    800011d4:	6902                	ld	s2,0(sp)
    800011d6:	6105                	addi	sp,sp,32
    800011d8:	8082                	ret

00000000800011da <kvminit>:
{
    800011da:	1141                	addi	sp,sp,-16
    800011dc:	e406                	sd	ra,8(sp)
    800011de:	e022                	sd	s0,0(sp)
    800011e0:	0800                	addi	s0,sp,16
  kernel_pagetable = kvmmake();
    800011e2:	f4fff0ef          	jal	80001130 <kvmmake>
    800011e6:	00008797          	auipc	a5,0x8
    800011ea:	8ca7b523          	sd	a0,-1846(a5) # 80008ab0 <kernel_pagetable>
}
    800011ee:	60a2                	ld	ra,8(sp)
    800011f0:	6402                	ld	s0,0(sp)
    800011f2:	0141                	addi	sp,sp,16
    800011f4:	8082                	ret

00000000800011f6 <uvmcreate>:

// create an empty user page table.
// returns 0 if out of memory.
pagetable_t
uvmcreate()
{
    800011f6:	1101                	addi	sp,sp,-32
    800011f8:	ec06                	sd	ra,24(sp)
    800011fa:	e822                	sd	s0,16(sp)
    800011fc:	e426                	sd	s1,8(sp)
    800011fe:	1000                	addi	s0,sp,32
  pagetable_t pagetable;
  pagetable = (pagetable_t)kalloc();
    80001200:	91fff0ef          	jal	80000b1e <kalloc>
    80001204:	84aa                	mv	s1,a0
  if (pagetable == 0)
    80001206:	c509                	beqz	a0,80001210 <uvmcreate+0x1a>
    return 0;
  memset(pagetable, 0, PGSIZE);
    80001208:	6605                	lui	a2,0x1
    8000120a:	4581                	li	a1,0
    8000120c:	aefff0ef          	jal	80000cfa <memset>
  return pagetable;
}
    80001210:	8526                	mv	a0,s1
    80001212:	60e2                	ld	ra,24(sp)
    80001214:	6442                	ld	s0,16(sp)
    80001216:	64a2                	ld	s1,8(sp)
    80001218:	6105                	addi	sp,sp,32
    8000121a:	8082                	ret

000000008000121c <uvmunmap>:
// Remove npages of mappings starting from va. va must be
// page-aligned. It's OK if the mappings don't exist.
// Optionally free the physical memory.
void
uvmunmap(pagetable_t pagetable, uint64 va, uint64 npages, int do_free)
{
    8000121c:	7139                	addi	sp,sp,-64
    8000121e:	fc06                	sd	ra,56(sp)
    80001220:	f822                	sd	s0,48(sp)
    80001222:	0080                	addi	s0,sp,64
  uint64 a;
  pte_t *pte;

  if ((va % PGSIZE) != 0)
    80001224:	03459793          	slli	a5,a1,0x34
    80001228:	e38d                	bnez	a5,8000124a <uvmunmap+0x2e>
    8000122a:	f04a                	sd	s2,32(sp)
    8000122c:	ec4e                	sd	s3,24(sp)
    8000122e:	e852                	sd	s4,16(sp)
    80001230:	e456                	sd	s5,8(sp)
    80001232:	e05a                	sd	s6,0(sp)
    80001234:	8a2a                	mv	s4,a0
    80001236:	892e                	mv	s2,a1
    80001238:	8ab6                	mv	s5,a3
    panic("uvmunmap: not aligned");

  for (a = va; a < va + npages * PGSIZE; a += PGSIZE) {
    8000123a:	0632                	slli	a2,a2,0xc
    8000123c:	00b609b3          	add	s3,a2,a1
    80001240:	6b05                	lui	s6,0x1
    80001242:	0535f963          	bgeu	a1,s3,80001294 <uvmunmap+0x78>
    80001246:	f426                	sd	s1,40(sp)
    80001248:	a015                	j	8000126c <uvmunmap+0x50>
    8000124a:	f426                	sd	s1,40(sp)
    8000124c:	f04a                	sd	s2,32(sp)
    8000124e:	ec4e                	sd	s3,24(sp)
    80001250:	e852                	sd	s4,16(sp)
    80001252:	e456                	sd	s5,8(sp)
    80001254:	e05a                	sd	s6,0(sp)
    panic("uvmunmap: not aligned");
    80001256:	00007517          	auipc	a0,0x7
    8000125a:	eca50513          	addi	a0,a0,-310 # 80008120 <etext+0x120>
    8000125e:	deaff0ef          	jal	80000848 <panic>
      continue;
    if (do_free) {
      uint64 pa = PTE2PA(*pte);
      kfree((void *)pa);
    }
    *pte = 0;
    80001262:	0004b023          	sd	zero,0(s1)
  for (a = va; a < va + npages * PGSIZE; a += PGSIZE) {
    80001266:	995a                	add	s2,s2,s6
    80001268:	03397563          	bgeu	s2,s3,80001292 <uvmunmap+0x76>
    if ((pte = walk(pagetable, a, 0)) == 0) // leaf page table entry allocated?
    8000126c:	4601                	li	a2,0
    8000126e:	85ca                	mv	a1,s2
    80001270:	8552                	mv	a0,s4
    80001272:	d15ff0ef          	jal	80000f86 <walk>
    80001276:	84aa                	mv	s1,a0
    80001278:	d57d                	beqz	a0,80001266 <uvmunmap+0x4a>
    if ((*pte & PTE_V) == 0) // has physical page been allocated?
    8000127a:	611c                	ld	a5,0(a0)
    8000127c:	0017f713          	andi	a4,a5,1
    80001280:	d37d                	beqz	a4,80001266 <uvmunmap+0x4a>
    if (do_free) {
    80001282:	fe0a80e3          	beqz	s5,80001262 <uvmunmap+0x46>
      uint64 pa = PTE2PA(*pte);
    80001286:	83a9                	srli	a5,a5,0xa
      kfree((void *)pa);
    80001288:	00c79513          	slli	a0,a5,0xc
    8000128c:	faaff0ef          	jal	80000a36 <kfree>
    80001290:	bfc9                	j	80001262 <uvmunmap+0x46>
    80001292:	74a2                	ld	s1,40(sp)
    80001294:	7902                	ld	s2,32(sp)
    80001296:	69e2                	ld	s3,24(sp)
    80001298:	6a42                	ld	s4,16(sp)
    8000129a:	6aa2                	ld	s5,8(sp)
    8000129c:	6b02                	ld	s6,0(sp)
  }
}
    8000129e:	70e2                	ld	ra,56(sp)
    800012a0:	7442                	ld	s0,48(sp)
    800012a2:	6121                	addi	sp,sp,64
    800012a4:	8082                	ret

00000000800012a6 <uvmdealloc>:
// need to be less than oldsz.  oldsz can be larger than the actual
// process size.  Returns the new process size.
uint64
uvmdealloc(pagetable_t pagetable, uint64 oldsz, uint64 newsz)
{
  if (newsz >= oldsz)
    800012a6:	04b67163          	bgeu	a2,a1,800012e8 <uvmdealloc+0x42>
{
    800012aa:	1101                	addi	sp,sp,-32
    800012ac:	ec06                	sd	ra,24(sp)
    800012ae:	e822                	sd	s0,16(sp)
    800012b0:	e426                	sd	s1,8(sp)
    800012b2:	1000                	addi	s0,sp,32
    800012b4:	84b2                	mv	s1,a2
    return oldsz;

  if (PGROUNDUP(newsz) < PGROUNDUP(oldsz)) {
    800012b6:	6785                	lui	a5,0x1
    800012b8:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    800012ba:	00f60733          	add	a4,a2,a5
    800012be:	76fd                	lui	a3,0xfffff
    800012c0:	8f75                	and	a4,a4,a3
    800012c2:	97ae                	add	a5,a5,a1
    800012c4:	8ff5                	and	a5,a5,a3
    800012c6:	00f76863          	bltu	a4,a5,800012d6 <uvmdealloc+0x30>
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    uvmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
  }

  return newsz;
    800012ca:	8526                	mv	a0,s1
}
    800012cc:	60e2                	ld	ra,24(sp)
    800012ce:	6442                	ld	s0,16(sp)
    800012d0:	64a2                	ld	s1,8(sp)
    800012d2:	6105                	addi	sp,sp,32
    800012d4:	8082                	ret
    int npages = (PGROUNDUP(oldsz) - PGROUNDUP(newsz)) / PGSIZE;
    800012d6:	8f99                	sub	a5,a5,a4
    800012d8:	83b1                	srli	a5,a5,0xc
    uvmunmap(pagetable, PGROUNDUP(newsz), npages, 1);
    800012da:	4685                	li	a3,1
    800012dc:	0007861b          	sext.w	a2,a5
    800012e0:	85ba                	mv	a1,a4
    800012e2:	f3bff0ef          	jal	8000121c <uvmunmap>
    800012e6:	b7d5                	j	800012ca <uvmdealloc+0x24>
    return oldsz;
    800012e8:	852e                	mv	a0,a1
}
    800012ea:	8082                	ret

00000000800012ec <uvmalloc>:
  if (newsz < oldsz)
    800012ec:	08b66e63          	bltu	a2,a1,80001388 <uvmalloc+0x9c>
{
    800012f0:	715d                	addi	sp,sp,-80
    800012f2:	e486                	sd	ra,72(sp)
    800012f4:	e0a2                	sd	s0,64(sp)
    800012f6:	f052                	sd	s4,32(sp)
    800012f8:	ec56                	sd	s5,24(sp)
    800012fa:	e45e                	sd	s7,8(sp)
    800012fc:	0880                	addi	s0,sp,80
    800012fe:	8aaa                	mv	s5,a0
    80001300:	8a32                	mv	s4,a2
  oldsz = PGROUNDUP(oldsz);
    80001302:	6785                	lui	a5,0x1
    80001304:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    80001306:	95be                	add	a1,a1,a5
    80001308:	77fd                	lui	a5,0xfffff
    8000130a:	8fed                	and	a5,a5,a1
    8000130c:	8bbe                	mv	s7,a5
  for (a = oldsz; a < newsz; a += PGSIZE) {
    8000130e:	04c7f163          	bgeu	a5,a2,80001350 <uvmalloc+0x64>
    80001312:	fc26                	sd	s1,56(sp)
    80001314:	f84a                	sd	s2,48(sp)
    80001316:	f44e                	sd	s3,40(sp)
    80001318:	e85a                	sd	s6,16(sp)
    8000131a:	893e                	mv	s2,a5
    memset(mem, 0, PGSIZE);
    8000131c:	6985                	lui	s3,0x1
    if (mappages(pagetable, a, PGSIZE, (uint64)mem, PTE_R | PTE_U | xperm) !=
    8000131e:	0126eb13          	ori	s6,a3,18
    mem = kalloc();
    80001322:	ffcff0ef          	jal	80000b1e <kalloc>
    80001326:	84aa                	mv	s1,a0
    if (mem == 0) {
    80001328:	c515                	beqz	a0,80001354 <uvmalloc+0x68>
    memset(mem, 0, PGSIZE);
    8000132a:	864e                	mv	a2,s3
    8000132c:	4581                	li	a1,0
    8000132e:	9cdff0ef          	jal	80000cfa <memset>
    if (mappages(pagetable, a, PGSIZE, (uint64)mem, PTE_R | PTE_U | xperm) !=
    80001332:	875a                	mv	a4,s6
    80001334:	86a6                	mv	a3,s1
    80001336:	864e                	mv	a2,s3
    80001338:	85ca                	mv	a1,s2
    8000133a:	8556                	mv	a0,s5
    8000133c:	d1bff0ef          	jal	80001056 <mappages>
    80001340:	e91d                	bnez	a0,80001376 <uvmalloc+0x8a>
  for (a = oldsz; a < newsz; a += PGSIZE) {
    80001342:	994e                	add	s2,s2,s3
    80001344:	fd496fe3          	bltu	s2,s4,80001322 <uvmalloc+0x36>
    80001348:	74e2                	ld	s1,56(sp)
    8000134a:	7942                	ld	s2,48(sp)
    8000134c:	79a2                	ld	s3,40(sp)
    8000134e:	6b42                	ld	s6,16(sp)
  return newsz;
    80001350:	8552                	mv	a0,s4
    80001352:	a819                	j	80001368 <uvmalloc+0x7c>
      uvmdealloc(pagetable, a, oldsz);
    80001354:	865e                	mv	a2,s7
    80001356:	85ca                	mv	a1,s2
    80001358:	8556                	mv	a0,s5
    8000135a:	f4dff0ef          	jal	800012a6 <uvmdealloc>
      return 0;
    8000135e:	4501                	li	a0,0
    80001360:	74e2                	ld	s1,56(sp)
    80001362:	7942                	ld	s2,48(sp)
    80001364:	79a2                	ld	s3,40(sp)
    80001366:	6b42                	ld	s6,16(sp)
}
    80001368:	60a6                	ld	ra,72(sp)
    8000136a:	6406                	ld	s0,64(sp)
    8000136c:	7a02                	ld	s4,32(sp)
    8000136e:	6ae2                	ld	s5,24(sp)
    80001370:	6ba2                	ld	s7,8(sp)
    80001372:	6161                	addi	sp,sp,80
    80001374:	8082                	ret
      kfree(mem);
    80001376:	8526                	mv	a0,s1
    80001378:	ebeff0ef          	jal	80000a36 <kfree>
      uvmdealloc(pagetable, a, oldsz);
    8000137c:	865e                	mv	a2,s7
    8000137e:	85ca                	mv	a1,s2
    80001380:	8556                	mv	a0,s5
    80001382:	f25ff0ef          	jal	800012a6 <uvmdealloc>
      return 0;
    80001386:	bfe1                	j	8000135e <uvmalloc+0x72>
    return oldsz;
    80001388:	852e                	mv	a0,a1
}
    8000138a:	8082                	ret

000000008000138c <freewalk>:

// Recursively free page-table pages.
// All leaf mappings must already have been removed.
void
freewalk(pagetable_t pagetable)
{
    8000138c:	7179                	addi	sp,sp,-48
    8000138e:	f406                	sd	ra,40(sp)
    80001390:	f022                	sd	s0,32(sp)
    80001392:	ec26                	sd	s1,24(sp)
    80001394:	e84a                	sd	s2,16(sp)
    80001396:	e44e                	sd	s3,8(sp)
    80001398:	1800                	addi	s0,sp,48
    8000139a:	89aa                	mv	s3,a0
  // there are 2^9 = 512 PTEs in a page table.
  for (int i = 0; i < 512; i++) {
    8000139c:	84aa                	mv	s1,a0
    8000139e:	6905                	lui	s2,0x1
    800013a0:	992a                	add	s2,s2,a0
    800013a2:	a811                	j	800013b6 <freewalk+0x2a>
      // this PTE points to a lower-level page table.
      uint64 child = PTE2PA(pte);
      freewalk((pagetable_t)child);
      pagetable[i] = 0;
    } else if (pte & PTE_V) {
      panic("freewalk: leaf");
    800013a4:	00007517          	auipc	a0,0x7
    800013a8:	d9450513          	addi	a0,a0,-620 # 80008138 <etext+0x138>
    800013ac:	c9cff0ef          	jal	80000848 <panic>
  for (int i = 0; i < 512; i++) {
    800013b0:	04a1                	addi	s1,s1,8
    800013b2:	03248163          	beq	s1,s2,800013d4 <freewalk+0x48>
    pte_t pte = pagetable[i];
    800013b6:	609c                	ld	a5,0(s1)
    if ((pte & PTE_V) && (pte & (PTE_R | PTE_W | PTE_X)) == 0) {
    800013b8:	0017f713          	andi	a4,a5,1
    800013bc:	db75                	beqz	a4,800013b0 <freewalk+0x24>
    800013be:	00e7f713          	andi	a4,a5,14
    800013c2:	f36d                	bnez	a4,800013a4 <freewalk+0x18>
      uint64 child = PTE2PA(pte);
    800013c4:	83a9                	srli	a5,a5,0xa
      freewalk((pagetable_t)child);
    800013c6:	00c79513          	slli	a0,a5,0xc
    800013ca:	fc3ff0ef          	jal	8000138c <freewalk>
      pagetable[i] = 0;
    800013ce:	0004b023          	sd	zero,0(s1)
    if ((pte & PTE_V) && (pte & (PTE_R | PTE_W | PTE_X)) == 0) {
    800013d2:	bff9                	j	800013b0 <freewalk+0x24>
    }
  }
  kfree((void *)pagetable);
    800013d4:	854e                	mv	a0,s3
    800013d6:	e60ff0ef          	jal	80000a36 <kfree>
}
    800013da:	70a2                	ld	ra,40(sp)
    800013dc:	7402                	ld	s0,32(sp)
    800013de:	64e2                	ld	s1,24(sp)
    800013e0:	6942                	ld	s2,16(sp)
    800013e2:	69a2                	ld	s3,8(sp)
    800013e4:	6145                	addi	sp,sp,48
    800013e6:	8082                	ret

00000000800013e8 <uvmfree>:

// Free user memory pages,
// then free page-table pages.
void
uvmfree(pagetable_t pagetable, uint64 sz)
{
    800013e8:	1101                	addi	sp,sp,-32
    800013ea:	ec06                	sd	ra,24(sp)
    800013ec:	e822                	sd	s0,16(sp)
    800013ee:	e426                	sd	s1,8(sp)
    800013f0:	1000                	addi	s0,sp,32
    800013f2:	84aa                	mv	s1,a0
  if (sz > 0)
    800013f4:	e989                	bnez	a1,80001406 <uvmfree+0x1e>
    uvmunmap(pagetable, 0, PGROUNDUP(sz) / PGSIZE, 1);
  freewalk(pagetable);
    800013f6:	8526                	mv	a0,s1
    800013f8:	f95ff0ef          	jal	8000138c <freewalk>
}
    800013fc:	60e2                	ld	ra,24(sp)
    800013fe:	6442                	ld	s0,16(sp)
    80001400:	64a2                	ld	s1,8(sp)
    80001402:	6105                	addi	sp,sp,32
    80001404:	8082                	ret
    uvmunmap(pagetable, 0, PGROUNDUP(sz) / PGSIZE, 1);
    80001406:	6785                	lui	a5,0x1
    80001408:	17fd                	addi	a5,a5,-1 # fff <_entry-0x7ffff001>
    8000140a:	95be                	add	a1,a1,a5
    8000140c:	4685                	li	a3,1
    8000140e:	00c5d613          	srli	a2,a1,0xc
    80001412:	4581                	li	a1,0
    80001414:	e09ff0ef          	jal	8000121c <uvmunmap>
    80001418:	bff9                	j	800013f6 <uvmfree+0xe>

000000008000141a <uvmcopy>:
  pte_t *pte;
  uint64 pa, i;
  uint flags;
  char *mem;

  for (i = 0; i < sz; i += PGSIZE) {
    8000141a:	ca59                	beqz	a2,800014b0 <uvmcopy+0x96>
{
    8000141c:	715d                	addi	sp,sp,-80
    8000141e:	e486                	sd	ra,72(sp)
    80001420:	e0a2                	sd	s0,64(sp)
    80001422:	fc26                	sd	s1,56(sp)
    80001424:	f84a                	sd	s2,48(sp)
    80001426:	f44e                	sd	s3,40(sp)
    80001428:	f052                	sd	s4,32(sp)
    8000142a:	ec56                	sd	s5,24(sp)
    8000142c:	e85a                	sd	s6,16(sp)
    8000142e:	e45e                	sd	s7,8(sp)
    80001430:	0880                	addi	s0,sp,80
    80001432:	8b2a                	mv	s6,a0
    80001434:	8bae                	mv	s7,a1
    80001436:	8ab2                	mv	s5,a2
  for (i = 0; i < sz; i += PGSIZE) {
    80001438:	4481                	li	s1,0
      continue; // physical page hasn't been allocated
    pa = PTE2PA(*pte);
    flags = PTE_FLAGS(*pte);
    if ((mem = kalloc()) == 0)
      goto err;
    memmove(mem, (char *)pa, PGSIZE);
    8000143a:	6a05                	lui	s4,0x1
    8000143c:	a021                	j	80001444 <uvmcopy+0x2a>
  for (i = 0; i < sz; i += PGSIZE) {
    8000143e:	94d2                	add	s1,s1,s4
    80001440:	0554fc63          	bgeu	s1,s5,80001498 <uvmcopy+0x7e>
    if ((pte = walk(old, i, 0)) == 0)
    80001444:	4601                	li	a2,0
    80001446:	85a6                	mv	a1,s1
    80001448:	855a                	mv	a0,s6
    8000144a:	b3dff0ef          	jal	80000f86 <walk>
    8000144e:	d965                	beqz	a0,8000143e <uvmcopy+0x24>
    if ((*pte & PTE_V) == 0)
    80001450:	00053983          	ld	s3,0(a0)
    80001454:	0019f793          	andi	a5,s3,1
    80001458:	d3fd                	beqz	a5,8000143e <uvmcopy+0x24>
    if ((mem = kalloc()) == 0)
    8000145a:	ec4ff0ef          	jal	80000b1e <kalloc>
    8000145e:	892a                	mv	s2,a0
    80001460:	c11d                	beqz	a0,80001486 <uvmcopy+0x6c>
    pa = PTE2PA(*pte);
    80001462:	00a9d593          	srli	a1,s3,0xa
    memmove(mem, (char *)pa, PGSIZE);
    80001466:	8652                	mv	a2,s4
    80001468:	05b2                	slli	a1,a1,0xc
    8000146a:	8edff0ef          	jal	80000d56 <memmove>
    if (mappages(new, i, PGSIZE, (uint64)mem, flags) != 0) {
    8000146e:	3ff9f713          	andi	a4,s3,1023
    80001472:	86ca                	mv	a3,s2
    80001474:	8652                	mv	a2,s4
    80001476:	85a6                	mv	a1,s1
    80001478:	855e                	mv	a0,s7
    8000147a:	bddff0ef          	jal	80001056 <mappages>
    8000147e:	d161                	beqz	a0,8000143e <uvmcopy+0x24>
      kfree(mem);
    80001480:	854a                	mv	a0,s2
    80001482:	db4ff0ef          	jal	80000a36 <kfree>
    }
  }
  return 0;

err:
  uvmunmap(new, 0, i / PGSIZE, 1);
    80001486:	4685                	li	a3,1
    80001488:	00c4d613          	srli	a2,s1,0xc
    8000148c:	4581                	li	a1,0
    8000148e:	855e                	mv	a0,s7
    80001490:	d8dff0ef          	jal	8000121c <uvmunmap>
  return -1;
    80001494:	557d                	li	a0,-1
    80001496:	a011                	j	8000149a <uvmcopy+0x80>
  return 0;
    80001498:	4501                	li	a0,0
}
    8000149a:	60a6                	ld	ra,72(sp)
    8000149c:	6406                	ld	s0,64(sp)
    8000149e:	74e2                	ld	s1,56(sp)
    800014a0:	7942                	ld	s2,48(sp)
    800014a2:	79a2                	ld	s3,40(sp)
    800014a4:	7a02                	ld	s4,32(sp)
    800014a6:	6ae2                	ld	s5,24(sp)
    800014a8:	6b42                	ld	s6,16(sp)
    800014aa:	6ba2                	ld	s7,8(sp)
    800014ac:	6161                	addi	sp,sp,80
    800014ae:	8082                	ret
  return 0;
    800014b0:	4501                	li	a0,0
}
    800014b2:	8082                	ret

00000000800014b4 <uvmclear>:

// mark a PTE invalid for user access.
// used by exec for the user stack guard page.
void
uvmclear(pagetable_t pagetable, uint64 va)
{
    800014b4:	1141                	addi	sp,sp,-16
    800014b6:	e406                	sd	ra,8(sp)
    800014b8:	e022                	sd	s0,0(sp)
    800014ba:	0800                	addi	s0,sp,16
  pte_t *pte;

  pte = walk(pagetable, va, 0);
    800014bc:	4601                	li	a2,0
    800014be:	ac9ff0ef          	jal	80000f86 <walk>
  if (pte == 0)
    800014c2:	c901                	beqz	a0,800014d2 <uvmclear+0x1e>
    panic("uvmclear");
  *pte &= ~PTE_U;
    800014c4:	611c                	ld	a5,0(a0)
    800014c6:	9bbd                	andi	a5,a5,-17
    800014c8:	e11c                	sd	a5,0(a0)
}
    800014ca:	60a2                	ld	ra,8(sp)
    800014cc:	6402                	ld	s0,0(sp)
    800014ce:	0141                	addi	sp,sp,16
    800014d0:	8082                	ret
    panic("uvmclear");
    800014d2:	00007517          	auipc	a0,0x7
    800014d6:	c7650513          	addi	a0,a0,-906 # 80008148 <etext+0x148>
    800014da:	b6eff0ef          	jal	80000848 <panic>

00000000800014de <ismapped>:
  return mem;
}

int
ismapped(pagetable_t pagetable, uint64 va)
{
    800014de:	1141                	addi	sp,sp,-16
    800014e0:	e406                	sd	ra,8(sp)
    800014e2:	e022                	sd	s0,0(sp)
    800014e4:	0800                	addi	s0,sp,16
  pte_t *pte = walk(pagetable, va, 0);
    800014e6:	4601                	li	a2,0
    800014e8:	a9fff0ef          	jal	80000f86 <walk>
  if (pte == 0) {
    800014ec:	c119                	beqz	a0,800014f2 <ismapped+0x14>
    return 0;
  }
  if (*pte & PTE_V) {
    800014ee:	6108                	ld	a0,0(a0)
    800014f0:	8905                	andi	a0,a0,1
    return 1;
  }
  return 0;
}
    800014f2:	60a2                	ld	ra,8(sp)
    800014f4:	6402                	ld	s0,0(sp)
    800014f6:	0141                	addi	sp,sp,16
    800014f8:	8082                	ret

00000000800014fa <vmfault>:
{
    800014fa:	7179                	addi	sp,sp,-48
    800014fc:	f406                	sd	ra,40(sp)
    800014fe:	f022                	sd	s0,32(sp)
    80001500:	e052                	sd	s4,0(sp)
    80001502:	1800                	addi	s0,sp,48
  if (va >= psz)
    80001504:	00b66d63          	bltu	a2,a1,8000151e <vmfault+0x24>
    return 0;
    80001508:	4a01                	li	s4,0
}
    8000150a:	8552                	mv	a0,s4
    8000150c:	70a2                	ld	ra,40(sp)
    8000150e:	7402                	ld	s0,32(sp)
    80001510:	6a02                	ld	s4,0(sp)
    80001512:	6145                	addi	sp,sp,48
    80001514:	8082                	ret
    80001516:	64e2                	ld	s1,24(sp)
    80001518:	6942                	ld	s2,16(sp)
    8000151a:	69a2                	ld	s3,8(sp)
    8000151c:	b7f5                	j	80001508 <vmfault+0xe>
    8000151e:	e84a                	sd	s2,16(sp)
    80001520:	e44e                	sd	s3,8(sp)
  va = PGROUNDDOWN(va);
    80001522:	77fd                	lui	a5,0xfffff
    80001524:	00f67933          	and	s2,a2,a5
  if (ismapped(pagetable, va)) {
    80001528:	85ca                	mv	a1,s2
    8000152a:	89aa                	mv	s3,a0
    8000152c:	fb3ff0ef          	jal	800014de <ismapped>
    80001530:	c501                	beqz	a0,80001538 <vmfault+0x3e>
    80001532:	6942                	ld	s2,16(sp)
    80001534:	69a2                	ld	s3,8(sp)
    80001536:	bfc9                	j	80001508 <vmfault+0xe>
    80001538:	ec26                	sd	s1,24(sp)
  mem = (uint64)kalloc();
    8000153a:	de4ff0ef          	jal	80000b1e <kalloc>
    8000153e:	84aa                	mv	s1,a0
  if (mem == 0)
    80001540:	d979                	beqz	a0,80001516 <vmfault+0x1c>
  mem = (uint64)kalloc();
    80001542:	8a2a                	mv	s4,a0
  memset((void *)mem, 0, PGSIZE);
    80001544:	6605                	lui	a2,0x1
    80001546:	4581                	li	a1,0
    80001548:	fb2ff0ef          	jal	80000cfa <memset>
  if (mappages(pagetable, va, PGSIZE, mem, PTE_W | PTE_U | PTE_R) != 0) {
    8000154c:	4759                	li	a4,22
    8000154e:	86a6                	mv	a3,s1
    80001550:	6605                	lui	a2,0x1
    80001552:	85ca                	mv	a1,s2
    80001554:	854e                	mv	a0,s3
    80001556:	b01ff0ef          	jal	80001056 <mappages>
    8000155a:	e509                	bnez	a0,80001564 <vmfault+0x6a>
    8000155c:	64e2                	ld	s1,24(sp)
    8000155e:	6942                	ld	s2,16(sp)
    80001560:	69a2                	ld	s3,8(sp)
    80001562:	b765                	j	8000150a <vmfault+0x10>
    kfree((void *)mem);
    80001564:	8526                	mv	a0,s1
    80001566:	cd0ff0ef          	jal	80000a36 <kfree>
    return 0;
    8000156a:	64e2                	ld	s1,24(sp)
    8000156c:	6942                	ld	s2,16(sp)
    8000156e:	69a2                	ld	s3,8(sp)
    80001570:	bf61                	j	80001508 <vmfault+0xe>

0000000080001572 <copyout>:
  while (len > 0) {
    80001572:	cf55                	beqz	a4,8000162e <copyout+0xbc>
{
    80001574:	7159                	addi	sp,sp,-112
    80001576:	f486                	sd	ra,104(sp)
    80001578:	f0a2                	sd	s0,96(sp)
    8000157a:	eca6                	sd	s1,88(sp)
    8000157c:	e8ca                	sd	s2,80(sp)
    8000157e:	e4ce                	sd	s3,72(sp)
    80001580:	e0d2                	sd	s4,64(sp)
    80001582:	fc56                	sd	s5,56(sp)
    80001584:	f85a                	sd	s6,48(sp)
    80001586:	f45e                	sd	s7,40(sp)
    80001588:	f062                	sd	s8,32(sp)
    8000158a:	ec66                	sd	s9,24(sp)
    8000158c:	e86a                	sd	s10,16(sp)
    8000158e:	e46e                	sd	s11,8(sp)
    80001590:	1880                	addi	s0,sp,112
    80001592:	8baa                	mv	s7,a0
    80001594:	8dae                	mv	s11,a1
    80001596:	84b2                	mv	s1,a2
    80001598:	8b36                	mv	s6,a3
    8000159a:	8aba                	mv	s5,a4
    va0 = PGROUNDDOWN(dstva);
    8000159c:	7d7d                	lui	s10,0xfffff
    if (va0 >= MAXVA)
    8000159e:	5cfd                	li	s9,-1
    800015a0:	01acdc93          	srli	s9,s9,0x1a
    n = PGSIZE - (dstva - va0);
    800015a4:	6c05                	lui	s8,0x1
    800015a6:	a089                	j	800015e8 <copyout+0x76>
      return -1;
    800015a8:	557d                	li	a0,-1
}
    800015aa:	70a6                	ld	ra,104(sp)
    800015ac:	7406                	ld	s0,96(sp)
    800015ae:	64e6                	ld	s1,88(sp)
    800015b0:	6946                	ld	s2,80(sp)
    800015b2:	69a6                	ld	s3,72(sp)
    800015b4:	6a06                	ld	s4,64(sp)
    800015b6:	7ae2                	ld	s5,56(sp)
    800015b8:	7b42                	ld	s6,48(sp)
    800015ba:	7ba2                	ld	s7,40(sp)
    800015bc:	7c02                	ld	s8,32(sp)
    800015be:	6ce2                	ld	s9,24(sp)
    800015c0:	6d42                	ld	s10,16(sp)
    800015c2:	6da2                	ld	s11,8(sp)
    800015c4:	6165                	addi	sp,sp,112
    800015c6:	8082                	ret
    memmove((void *)(pa0 + (dstva - va0)), src, n);
    800015c8:	03449513          	slli	a0,s1,0x34
    800015cc:	9151                	srli	a0,a0,0x34
    800015ce:	0009061b          	sext.w	a2,s2
    800015d2:	85da                	mv	a1,s6
    800015d4:	954e                	add	a0,a0,s3
    800015d6:	f80ff0ef          	jal	80000d56 <memmove>
    len -= n;
    800015da:	412a8ab3          	sub	s5,s5,s2
    src += n;
    800015de:	9b4a                	add	s6,s6,s2
    dstva = va0 + PGSIZE;
    800015e0:	018a04b3          	add	s1,s4,s8
  while (len > 0) {
    800015e4:	040a8363          	beqz	s5,8000162a <copyout+0xb8>
    va0 = PGROUNDDOWN(dstva);
    800015e8:	01a4fa33          	and	s4,s1,s10
    if (va0 >= MAXVA)
    800015ec:	fb4ceee3          	bltu	s9,s4,800015a8 <copyout+0x36>
    pa0 = walkaddr(pagetable, va0);
    800015f0:	85d2                	mv	a1,s4
    800015f2:	855e                	mv	a0,s7
    800015f4:	a2bff0ef          	jal	8000101e <walkaddr>
    800015f8:	89aa                	mv	s3,a0
    if (pa0 == 0) {
    800015fa:	e909                	bnez	a0,8000160c <copyout+0x9a>
      if ((pa0 = vmfault(pagetable, psz, va0, 0)) == 0) {
    800015fc:	4681                	li	a3,0
    800015fe:	8652                	mv	a2,s4
    80001600:	85ee                	mv	a1,s11
    80001602:	855e                	mv	a0,s7
    80001604:	ef7ff0ef          	jal	800014fa <vmfault>
    80001608:	89aa                	mv	s3,a0
    8000160a:	dd59                	beqz	a0,800015a8 <copyout+0x36>
    pte = walk(pagetable, va0, 0);
    8000160c:	4601                	li	a2,0
    8000160e:	85d2                	mv	a1,s4
    80001610:	855e                	mv	a0,s7
    80001612:	975ff0ef          	jal	80000f86 <walk>
    if ((*pte & PTE_W) == 0)
    80001616:	611c                	ld	a5,0(a0)
    80001618:	8b91                	andi	a5,a5,4
    8000161a:	d7d9                	beqz	a5,800015a8 <copyout+0x36>
    n = PGSIZE - (dstva - va0);
    8000161c:	409a0933          	sub	s2,s4,s1
    80001620:	9962                	add	s2,s2,s8
    if (n > len)
    80001622:	fb2af3e3          	bgeu	s5,s2,800015c8 <copyout+0x56>
    80001626:	8956                	mv	s2,s5
    80001628:	b745                	j	800015c8 <copyout+0x56>
  return 0;
    8000162a:	4501                	li	a0,0
    8000162c:	bfbd                	j	800015aa <copyout+0x38>
    8000162e:	4501                	li	a0,0
}
    80001630:	8082                	ret

0000000080001632 <copyin>:
  while (len > 0) {
    80001632:	cf49                	beqz	a4,800016cc <copyin+0x9a>
{
    80001634:	711d                	addi	sp,sp,-96
    80001636:	ec86                	sd	ra,88(sp)
    80001638:	e8a2                	sd	s0,80(sp)
    8000163a:	e4a6                	sd	s1,72(sp)
    8000163c:	e0ca                	sd	s2,64(sp)
    8000163e:	fc4e                	sd	s3,56(sp)
    80001640:	f852                	sd	s4,48(sp)
    80001642:	f456                	sd	s5,40(sp)
    80001644:	f05a                	sd	s6,32(sp)
    80001646:	ec5e                	sd	s7,24(sp)
    80001648:	e862                	sd	s8,16(sp)
    8000164a:	e466                	sd	s9,8(sp)
    8000164c:	e06a                	sd	s10,0(sp)
    8000164e:	1080                	addi	s0,sp,96
    80001650:	8baa                	mv	s7,a0
    80001652:	8cae                	mv	s9,a1
    80001654:	8ab2                	mv	s5,a2
    80001656:	84b6                	mv	s1,a3
    80001658:	89ba                	mv	s3,a4
    va0 = PGROUNDDOWN(srcva);
    8000165a:	7c7d                	lui	s8,0xfffff
      if ((pa0 = vmfault(pagetable, psz, va0, 1)) == 0) {
    8000165c:	4d05                	li	s10,1
    n = PGSIZE - (srcva - va0);
    8000165e:	6b05                	lui	s6,0x1
    80001660:	a03d                	j	8000168e <copyin+0x5c>
    80001662:	409a0933          	sub	s2,s4,s1
    80001666:	995a                	add	s2,s2,s6
    if (n > len)
    80001668:	0129f363          	bgeu	s3,s2,8000166e <copyin+0x3c>
    8000166c:	894e                	mv	s2,s3
    memmove(dst, (void *)(pa0 + (srcva - va0)), n);
    8000166e:	03449593          	slli	a1,s1,0x34
    80001672:	91d1                	srli	a1,a1,0x34
    80001674:	0009061b          	sext.w	a2,s2
    80001678:	95aa                	add	a1,a1,a0
    8000167a:	8556                	mv	a0,s5
    8000167c:	edaff0ef          	jal	80000d56 <memmove>
    len -= n;
    80001680:	412989b3          	sub	s3,s3,s2
    dst += n;
    80001684:	9aca                	add	s5,s5,s2
    srcva = va0 + PGSIZE;
    80001686:	016a04b3          	add	s1,s4,s6
  while (len > 0) {
    8000168a:	02098263          	beqz	s3,800016ae <copyin+0x7c>
    va0 = PGROUNDDOWN(srcva);
    8000168e:	0184fa33          	and	s4,s1,s8
    pa0 = walkaddr(pagetable, va0);
    80001692:	85d2                	mv	a1,s4
    80001694:	855e                	mv	a0,s7
    80001696:	989ff0ef          	jal	8000101e <walkaddr>
    if (pa0 == 0) {
    8000169a:	f561                	bnez	a0,80001662 <copyin+0x30>
      if ((pa0 = vmfault(pagetable, psz, va0, 1)) == 0) {
    8000169c:	86ea                	mv	a3,s10
    8000169e:	8652                	mv	a2,s4
    800016a0:	85e6                	mv	a1,s9
    800016a2:	855e                	mv	a0,s7
    800016a4:	e57ff0ef          	jal	800014fa <vmfault>
    800016a8:	fd4d                	bnez	a0,80001662 <copyin+0x30>
        return -1;
    800016aa:	557d                	li	a0,-1
    800016ac:	a011                	j	800016b0 <copyin+0x7e>
  return 0;
    800016ae:	4501                	li	a0,0
}
    800016b0:	60e6                	ld	ra,88(sp)
    800016b2:	6446                	ld	s0,80(sp)
    800016b4:	64a6                	ld	s1,72(sp)
    800016b6:	6906                	ld	s2,64(sp)
    800016b8:	79e2                	ld	s3,56(sp)
    800016ba:	7a42                	ld	s4,48(sp)
    800016bc:	7aa2                	ld	s5,40(sp)
    800016be:	7b02                	ld	s6,32(sp)
    800016c0:	6be2                	ld	s7,24(sp)
    800016c2:	6c42                	ld	s8,16(sp)
    800016c4:	6ca2                	ld	s9,8(sp)
    800016c6:	6d02                	ld	s10,0(sp)
    800016c8:	6125                	addi	sp,sp,96
    800016ca:	8082                	ret
  return 0;
    800016cc:	4501                	li	a0,0
}
    800016ce:	8082                	ret

00000000800016d0 <copyinstr>:
  while (got_null == 0 && max > 0) {
    800016d0:	c771                	beqz	a4,8000179c <copyinstr+0xcc>
{
    800016d2:	711d                	addi	sp,sp,-96
    800016d4:	ec86                	sd	ra,88(sp)
    800016d6:	e8a2                	sd	s0,80(sp)
    800016d8:	e4a6                	sd	s1,72(sp)
    800016da:	e0ca                	sd	s2,64(sp)
    800016dc:	fc4e                	sd	s3,56(sp)
    800016de:	f852                	sd	s4,48(sp)
    800016e0:	f456                	sd	s5,40(sp)
    800016e2:	f05a                	sd	s6,32(sp)
    800016e4:	ec5e                	sd	s7,24(sp)
    800016e6:	e862                	sd	s8,16(sp)
    800016e8:	e466                	sd	s9,8(sp)
    800016ea:	1080                	addi	s0,sp,96
    800016ec:	8b2a                	mv	s6,a0
    800016ee:	8c2e                	mv	s8,a1
    800016f0:	8932                	mv	s2,a2
    800016f2:	84b6                	mv	s1,a3
    800016f4:	8a3a                	mv	s4,a4
    va0 = PGROUNDDOWN(srcva);
    800016f6:	7bfd                	lui	s7,0xfffff
      if ((pa0 = vmfault(pagetable, psz, va0, 1)) == 0) {
    800016f8:	4c85                	li	s9,1
    n = PGSIZE - (srcva - va0);
    800016fa:	6a85                	lui	s5,0x1
    800016fc:	a881                	j	8000174c <copyinstr+0x7c>
      if ((pa0 = vmfault(pagetable, psz, va0, 1)) == 0) {
    800016fe:	86e6                	mv	a3,s9
    80001700:	864e                	mv	a2,s3
    80001702:	85e2                	mv	a1,s8
    80001704:	855a                	mv	a0,s6
    80001706:	df5ff0ef          	jal	800014fa <vmfault>
    8000170a:	e921                	bnez	a0,8000175a <copyinstr+0x8a>
        return -1;
    8000170c:	557d                	li	a0,-1
    8000170e:	a801                	j	8000171e <copyinstr+0x4e>
        *dst = '\0';
    80001710:	00078023          	sb	zero,0(a5) # fffffffffffff000 <end+0xffffffff7ffdcbf8>
        got_null = 1;
    80001714:	4785                	li	a5,1
  if (got_null) {
    80001716:	0017c793          	xori	a5,a5,1
    8000171a:	40f0053b          	negw	a0,a5
}
    8000171e:	60e6                	ld	ra,88(sp)
    80001720:	6446                	ld	s0,80(sp)
    80001722:	64a6                	ld	s1,72(sp)
    80001724:	6906                	ld	s2,64(sp)
    80001726:	79e2                	ld	s3,56(sp)
    80001728:	7a42                	ld	s4,48(sp)
    8000172a:	7aa2                	ld	s5,40(sp)
    8000172c:	7b02                	ld	s6,32(sp)
    8000172e:	6be2                	ld	s7,24(sp)
    80001730:	6c42                	ld	s8,16(sp)
    80001732:	6ca2                	ld	s9,8(sp)
    80001734:	6125                	addi	sp,sp,96
    80001736:	8082                	ret
    80001738:	fffa0713          	addi	a4,s4,-1 # fff <_entry-0x7ffff001>
    8000173c:	974a                	add	a4,a4,s2
      --max;
    8000173e:	40a70a33          	sub	s4,a4,a0
    srcva = va0 + PGSIZE;
    80001742:	015984b3          	add	s1,s3,s5
  while (got_null == 0 && max > 0) {
    80001746:	04e50563          	beq	a0,a4,80001790 <copyinstr+0xc0>
{
    8000174a:	893e                	mv	s2,a5
    va0 = PGROUNDDOWN(srcva);
    8000174c:	0174f9b3          	and	s3,s1,s7
    pa0 = walkaddr(pagetable, va0);
    80001750:	85ce                	mv	a1,s3
    80001752:	855a                	mv	a0,s6
    80001754:	8cbff0ef          	jal	8000101e <walkaddr>
    if (pa0 == 0) {
    80001758:	d15d                	beqz	a0,800016fe <copyinstr+0x2e>
    n = PGSIZE - (srcva - va0);
    8000175a:	40998633          	sub	a2,s3,s1
    8000175e:	9656                	add	a2,a2,s5
    if (n > max)
    80001760:	00ca7363          	bgeu	s4,a2,80001766 <copyinstr+0x96>
    80001764:	8652                	mv	a2,s4
    while (n > 0) {
    80001766:	c61d                	beqz	a2,80001794 <copyinstr+0xc4>
    char *p = (char *)(pa0 + (srcva - va0));
    80001768:	03449593          	slli	a1,s1,0x34
    8000176c:	91d1                	srli	a1,a1,0x34
    8000176e:	95aa                	add	a1,a1,a0
    80001770:	87ca                	mv	a5,s2
      if (*p == '\0') {
    80001772:	412585b3          	sub	a1,a1,s2
    while (n > 0) {
    80001776:	964a                	add	a2,a2,s2
    80001778:	853e                	mv	a0,a5
      if (*p == '\0') {
    8000177a:	00f58733          	add	a4,a1,a5
    8000177e:	00074683          	lbu	a3,0(a4)
    80001782:	d6d9                	beqz	a3,80001710 <copyinstr+0x40>
        *dst = *p;
    80001784:	00d78023          	sb	a3,0(a5)
      dst++;
    80001788:	0785                	addi	a5,a5,1
    while (n > 0) {
    8000178a:	fec797e3          	bne	a5,a2,80001778 <copyinstr+0xa8>
    8000178e:	b76d                	j	80001738 <copyinstr+0x68>
    srcva = va0 + PGSIZE;
    80001790:	4781                	li	a5,0
    80001792:	b751                	j	80001716 <copyinstr+0x46>
    80001794:	6485                	lui	s1,0x1
    80001796:	94ce                	add	s1,s1,s3
    80001798:	87ca                	mv	a5,s2
    8000179a:	bf45                	j	8000174a <copyinstr+0x7a>
    8000179c:	4781                	li	a5,0
  if (got_null) {
    8000179e:	0017c793          	xori	a5,a5,1
    800017a2:	40f0053b          	negw	a0,a5
}
    800017a6:	8082                	ret

00000000800017a8 <proc_mapstacks>:
// Allocate a page for each process's kernel stack.
// Map it high in memory, followed by an invalid
// guard page.
void
proc_mapstacks(pagetable_t kpgtbl)
{
    800017a8:	715d                	addi	sp,sp,-80
    800017aa:	e486                	sd	ra,72(sp)
    800017ac:	e0a2                	sd	s0,64(sp)
    800017ae:	fc26                	sd	s1,56(sp)
    800017b0:	f84a                	sd	s2,48(sp)
    800017b2:	f44e                	sd	s3,40(sp)
    800017b4:	f052                	sd	s4,32(sp)
    800017b6:	ec56                	sd	s5,24(sp)
    800017b8:	e85a                	sd	s6,16(sp)
    800017ba:	e45e                	sd	s7,8(sp)
    800017bc:	0880                	addi	s0,sp,80
    800017be:	8a2a                	mv	s4,a0
    800017c0:	4481                	li	s1,0

  for (p = proc; p < &proc[NPROC]; p++) {
    char *pa = kalloc();
    if (pa == 0)
      panic("kalloc");
    uint64 va = KSTACK((int)(p - proc));
    800017c2:	aaaab7b7          	lui	a5,0xaaaab
    800017c6:	aab78793          	addi	a5,a5,-1365 # ffffffffaaaaaaab <end+0xffffffff2aa886a3>
    800017ca:	02079993          	slli	s3,a5,0x20
    800017ce:	99be                	add	s3,s3,a5
    800017d0:	04000937          	lui	s2,0x4000
    800017d4:	197d                	addi	s2,s2,-1 # 3ffffff <_entry-0x7c000001>
    800017d6:	0932                	slli	s2,s2,0xc
    kvmmap(kpgtbl, va, (uint64)pa, PGSIZE, PTE_R | PTE_W);
    800017d8:	4b99                	li	s7,6
    800017da:	6b05                	lui	s6,0x1
  for (p = proc; p < &proc[NPROC]; p++) {
    800017dc:	6a99                	lui	s5,0x6
    char *pa = kalloc();
    800017de:	b40ff0ef          	jal	80000b1e <kalloc>
    800017e2:	862a                	mv	a2,a0
    if (pa == 0)
    800017e4:	cd15                	beqz	a0,80001820 <proc_mapstacks+0x78>
    uint64 va = KSTACK((int)(p - proc));
    800017e6:	4074d593          	srai	a1,s1,0x7
    800017ea:	033585b3          	mul	a1,a1,s3
    800017ee:	05b6                	slli	a1,a1,0xd
    800017f0:	6789                	lui	a5,0x2
    800017f2:	9dbd                	addw	a1,a1,a5
    kvmmap(kpgtbl, va, (uint64)pa, PGSIZE, PTE_R | PTE_W);
    800017f4:	875e                	mv	a4,s7
    800017f6:	86da                	mv	a3,s6
    800017f8:	40b905b3          	sub	a1,s2,a1
    800017fc:	8552                	mv	a0,s4
    800017fe:	90bff0ef          	jal	80001108 <kvmmap>
  for (p = proc; p < &proc[NPROC]; p++) {
    80001802:	18048493          	addi	s1,s1,384 # 1180 <_entry-0x7fffee80>
    80001806:	fd549ce3          	bne	s1,s5,800017de <proc_mapstacks+0x36>
  }
}
    8000180a:	60a6                	ld	ra,72(sp)
    8000180c:	6406                	ld	s0,64(sp)
    8000180e:	74e2                	ld	s1,56(sp)
    80001810:	7942                	ld	s2,48(sp)
    80001812:	79a2                	ld	s3,40(sp)
    80001814:	7a02                	ld	s4,32(sp)
    80001816:	6ae2                	ld	s5,24(sp)
    80001818:	6b42                	ld	s6,16(sp)
    8000181a:	6ba2                	ld	s7,8(sp)
    8000181c:	6161                	addi	sp,sp,80
    8000181e:	8082                	ret
      panic("kalloc");
    80001820:	00007517          	auipc	a0,0x7
    80001824:	93850513          	addi	a0,a0,-1736 # 80008158 <etext+0x158>
    80001828:	820ff0ef          	jal	80000848 <panic>

000000008000182c <procinit>:

// initialize the proc table.
void
procinit(void)
{
    8000182c:	7139                	addi	sp,sp,-64
    8000182e:	fc06                	sd	ra,56(sp)
    80001830:	f822                	sd	s0,48(sp)
    80001832:	f426                	sd	s1,40(sp)
    80001834:	f04a                	sd	s2,32(sp)
    80001836:	ec4e                	sd	s3,24(sp)
    80001838:	e852                	sd	s4,16(sp)
    8000183a:	e456                	sd	s5,8(sp)
    8000183c:	e05a                	sd	s6,0(sp)
    8000183e:	0080                	addi	s0,sp,64
  struct proc *p;

  initlock(&pid_lock, "nextpid");
    80001840:	00007597          	auipc	a1,0x7
    80001844:	92058593          	addi	a1,a1,-1760 # 80008160 <etext+0x160>
    80001848:	0000f517          	auipc	a0,0xf
    8000184c:	39850513          	addi	a0,a0,920 # 80010be0 <pid_lock>
    80001850:	b6eff0ef          	jal	80000bbe <initlock>
  initlock(&wait_lock, "wait_lock");
    80001854:	00007597          	auipc	a1,0x7
    80001858:	91458593          	addi	a1,a1,-1772 # 80008168 <etext+0x168>
    8000185c:	0000f517          	auipc	a0,0xf
    80001860:	39c50513          	addi	a0,a0,924 # 80010bf8 <wait_lock>
    80001864:	b5aff0ef          	jal	80000bbe <initlock>
  initlock(&scheduler_lock, "scheduler");
    80001868:	00007597          	auipc	a1,0x7
    8000186c:	91058593          	addi	a1,a1,-1776 # 80008178 <etext+0x178>
    80001870:	0000f517          	auipc	a0,0xf
    80001874:	3a050513          	addi	a0,a0,928 # 80010c10 <scheduler_lock>
    80001878:	b46ff0ef          	jal	80000bbe <initlock>
    8000187c:	4901                	li	s2,0
  for (p = proc; p < &proc[NPROC]; p++) {
    8000187e:	0000f497          	auipc	s1,0xf
    80001882:	7aa48493          	addi	s1,s1,1962 # 80011028 <proc>
    initlock(&p->lock, "proc");
    80001886:	00007a97          	auipc	s5,0x7
    8000188a:	902a8a93          	addi	s5,s5,-1790 # 80008188 <etext+0x188>
    p->state = UNUSED;
    p->kstack = KSTACK((int)(p - proc));
    8000188e:	aaaab7b7          	lui	a5,0xaaaab
    80001892:	aab78793          	addi	a5,a5,-1365 # ffffffffaaaaaaab <end+0xffffffff2aa886a3>
    80001896:	02079a13          	slli	s4,a5,0x20
    8000189a:	9a3e                	add	s4,s4,a5
    8000189c:	040009b7          	lui	s3,0x4000
    800018a0:	19fd                	addi	s3,s3,-1 # 3ffffff <_entry-0x7c000001>
    800018a2:	09b2                	slli	s3,s3,0xc
  for (p = proc; p < &proc[NPROC]; p++) {
    800018a4:	00015b17          	auipc	s6,0x15
    800018a8:	784b0b13          	addi	s6,s6,1924 # 80017028 <tickslock>
    initlock(&p->lock, "proc");
    800018ac:	85d6                	mv	a1,s5
    800018ae:	8526                	mv	a0,s1
    800018b0:	b0eff0ef          	jal	80000bbe <initlock>
    p->state = UNUSED;
    800018b4:	0004ac23          	sw	zero,24(s1)
    p->kstack = KSTACK((int)(p - proc));
    800018b8:	40795793          	srai	a5,s2,0x7
    800018bc:	034787b3          	mul	a5,a5,s4
    800018c0:	07b6                	slli	a5,a5,0xd
    800018c2:	6709                	lui	a4,0x2
    800018c4:	9fb9                	addw	a5,a5,a4
    800018c6:	40f987b3          	sub	a5,s3,a5
    800018ca:	e0bc                	sd	a5,64(s1)
  for (p = proc; p < &proc[NPROC]; p++) {
    800018cc:	18048493          	addi	s1,s1,384
    800018d0:	18090913          	addi	s2,s2,384
    800018d4:	fd649ce3          	bne	s1,s6,800018ac <procinit+0x80>
  }
}
    800018d8:	70e2                	ld	ra,56(sp)
    800018da:	7442                	ld	s0,48(sp)
    800018dc:	74a2                	ld	s1,40(sp)
    800018de:	7902                	ld	s2,32(sp)
    800018e0:	69e2                	ld	s3,24(sp)
    800018e2:	6a42                	ld	s4,16(sp)
    800018e4:	6aa2                	ld	s5,8(sp)
    800018e6:	6b02                	ld	s6,0(sp)
    800018e8:	6121                	addi	sp,sp,64
    800018ea:	8082                	ret

00000000800018ec <cpuid>:
// Must be called with interrupts disabled,
// to prevent race with process being moved
// to a different CPU.
int
cpuid()
{
    800018ec:	1141                	addi	sp,sp,-16
    800018ee:	e406                	sd	ra,8(sp)
    800018f0:	e022                	sd	s0,0(sp)
    800018f2:	0800                	addi	s0,sp,16
  asm volatile("mv %0, tp" : "=r"(x));
    800018f4:	8512                	mv	a0,tp
  int id = r_tp();
  return id;
}
    800018f6:	2501                	sext.w	a0,a0
    800018f8:	60a2                	ld	ra,8(sp)
    800018fa:	6402                	ld	s0,0(sp)
    800018fc:	0141                	addi	sp,sp,16
    800018fe:	8082                	ret

0000000080001900 <mycpu>:

// Return this CPU's cpu struct.
// Interrupts must be disabled.
struct cpu *
mycpu(void)
{
    80001900:	1141                	addi	sp,sp,-16
    80001902:	e406                	sd	ra,8(sp)
    80001904:	e022                	sd	s0,0(sp)
    80001906:	0800                	addi	s0,sp,16
    80001908:	8792                	mv	a5,tp
  int id = cpuid();
  struct cpu *c = &cpus[id];
    8000190a:	2781                	sext.w	a5,a5
    8000190c:	079e                	slli	a5,a5,0x7
  return c;
}
    8000190e:	0000f517          	auipc	a0,0xf
    80001912:	31a50513          	addi	a0,a0,794 # 80010c28 <cpus>
    80001916:	953e                	add	a0,a0,a5
    80001918:	60a2                	ld	ra,8(sp)
    8000191a:	6402                	ld	s0,0(sp)
    8000191c:	0141                	addi	sp,sp,16
    8000191e:	8082                	ret

0000000080001920 <myproc>:

// Return the current struct proc *, or zero if none.
struct proc *
myproc(void)
{
    80001920:	1101                	addi	sp,sp,-32
    80001922:	ec06                	sd	ra,24(sp)
    80001924:	e822                	sd	s0,16(sp)
    80001926:	e426                	sd	s1,8(sp)
    80001928:	1000                	addi	s0,sp,32
  push_off();
    8000192a:	adaff0ef          	jal	80000c04 <push_off>
    8000192e:	8792                	mv	a5,tp
  struct cpu *c = mycpu();
  struct proc *p = c->proc;
    80001930:	2781                	sext.w	a5,a5
    80001932:	079e                	slli	a5,a5,0x7
    80001934:	0000f717          	auipc	a4,0xf
    80001938:	2ac70713          	addi	a4,a4,684 # 80010be0 <pid_lock>
    8000193c:	97ba                	add	a5,a5,a4
    8000193e:	67bc                	ld	a5,72(a5)
    80001940:	84be                	mv	s1,a5
  pop_off();
    80001942:	b38ff0ef          	jal	80000c7a <pop_off>
  return p;
}
    80001946:	8526                	mv	a0,s1
    80001948:	60e2                	ld	ra,24(sp)
    8000194a:	6442                	ld	s0,16(sp)
    8000194c:	64a2                	ld	s1,8(sp)
    8000194e:	6105                	addi	sp,sp,32
    80001950:	8082                	ret

0000000080001952 <forkret>:

// A fork child's very first scheduling by scheduler()
// will swtch to forkret.
void
forkret(void)
{
    80001952:	7179                	addi	sp,sp,-48
    80001954:	f406                	sd	ra,40(sp)
    80001956:	f022                	sd	s0,32(sp)
    80001958:	ec26                	sd	s1,24(sp)
    8000195a:	1800                	addi	s0,sp,48
  extern char userret[];
  static int first = 1;
  struct proc *p = myproc();
    8000195c:	fc5ff0ef          	jal	80001920 <myproc>
    80001960:	84aa                	mv	s1,a0

  // Still holding p->lock from scheduler.
  release(&p->lock);
    80001962:	b60ff0ef          	jal	80000cc2 <release>

  if (first) {
    80001966:	00007797          	auipc	a5,0x7
    8000196a:	11a7a783          	lw	a5,282(a5) # 80008a80 <first.1>
    8000196e:	cf85                	beqz	a5,800019a6 <forkret+0x54>
    first = 0;
    80001970:	00007797          	auipc	a5,0x7
    80001974:	1007a823          	sw	zero,272(a5) # 80008a80 <first.1>

    // File system initialization must be run in the context of a
    // regular process (e.g., because it calls sleep), and thus cannot
    // be run from main().
    fsinit(ROOTDEV);
    80001978:	4505                	li	a0,1
    8000197a:	280020ef          	jal	80003bfa <fsinit>

    // We can invoke kexec() now that file system is initialized.
    // Put the return value (argc) of kexec into a0.
    p->trapframe->a0 = kexec("/init", (char *[]){"/init", 0});
    8000197e:	00007797          	auipc	a5,0x7
    80001982:	81278793          	addi	a5,a5,-2030 # 80008190 <etext+0x190>
    80001986:	fcf43823          	sd	a5,-48(s0)
    8000198a:	fc043c23          	sd	zero,-40(s0)
    8000198e:	fd040593          	addi	a1,s0,-48
    80001992:	853e                	mv	a0,a5
    80001994:	52e030ef          	jal	80004ec2 <kexec>
    80001998:	6cbc                	ld	a5,88(s1)
    8000199a:	fba8                	sd	a0,112(a5)
    if (p->trapframe->a0 == -1) {
    8000199c:	6cbc                	ld	a5,88(s1)
    8000199e:	7bb8                	ld	a4,112(a5)
    800019a0:	57fd                	li	a5,-1
    800019a2:	02f70d63          	beq	a4,a5,800019dc <forkret+0x8a>
      panic("exec");
    }
  }

  // return to user space, mimicing usertrap()'s return.
  prepare_return();
    800019a6:	70d000ef          	jal	800028b2 <prepare_return>
  uint64 satp = MAKE_SATP(p->pagetable);
    800019aa:	68a8                	ld	a0,80(s1)
    800019ac:	8131                	srli	a0,a0,0xc
  uint64 trampoline_userret = TRAMPOLINE + (userret - trampoline);
    800019ae:	04000737          	lui	a4,0x4000
    800019b2:	177d                	addi	a4,a4,-1 # 3ffffff <_entry-0x7c000001>
    800019b4:	0732                	slli	a4,a4,0xc
    800019b6:	00005797          	auipc	a5,0x5
    800019ba:	6e678793          	addi	a5,a5,1766 # 8000709c <userret>
    800019be:	00005697          	auipc	a3,0x5
    800019c2:	64268693          	addi	a3,a3,1602 # 80007000 <_trampoline>
    800019c6:	8f95                	sub	a5,a5,a3
    800019c8:	97ba                	add	a5,a5,a4
  ((void (*)(uint64))trampoline_userret)(satp);
    800019ca:	577d                	li	a4,-1
    800019cc:	177e                	slli	a4,a4,0x3f
    800019ce:	8d59                	or	a0,a0,a4
    800019d0:	9782                	jalr	a5
}
    800019d2:	70a2                	ld	ra,40(sp)
    800019d4:	7402                	ld	s0,32(sp)
    800019d6:	64e2                	ld	s1,24(sp)
    800019d8:	6145                	addi	sp,sp,48
    800019da:	8082                	ret
      panic("exec");
    800019dc:	00006517          	auipc	a0,0x6
    800019e0:	7bc50513          	addi	a0,a0,1980 # 80008198 <etext+0x198>
    800019e4:	e65fe0ef          	jal	80000848 <panic>

00000000800019e8 <allocpid>:
{
    800019e8:	1101                	addi	sp,sp,-32
    800019ea:	ec06                	sd	ra,24(sp)
    800019ec:	e822                	sd	s0,16(sp)
    800019ee:	e426                	sd	s1,8(sp)
    800019f0:	1000                	addi	s0,sp,32
  acquire(&pid_lock);
    800019f2:	0000f517          	auipc	a0,0xf
    800019f6:	1ee50513          	addi	a0,a0,494 # 80010be0 <pid_lock>
    800019fa:	a44ff0ef          	jal	80000c3e <acquire>
  pid = nextpid;
    800019fe:	00007797          	auipc	a5,0x7
    80001a02:	08678793          	addi	a5,a5,134 # 80008a84 <nextpid>
    80001a06:	4384                	lw	s1,0(a5)
  nextpid = nextpid + 1;
    80001a08:	0014871b          	addiw	a4,s1,1
    80001a0c:	c398                	sw	a4,0(a5)
  release(&pid_lock);
    80001a0e:	0000f517          	auipc	a0,0xf
    80001a12:	1d250513          	addi	a0,a0,466 # 80010be0 <pid_lock>
    80001a16:	aacff0ef          	jal	80000cc2 <release>
}
    80001a1a:	8526                	mv	a0,s1
    80001a1c:	60e2                	ld	ra,24(sp)
    80001a1e:	6442                	ld	s0,16(sp)
    80001a20:	64a2                	ld	s1,8(sp)
    80001a22:	6105                	addi	sp,sp,32
    80001a24:	8082                	ret

0000000080001a26 <proc_pagetable>:
{
    80001a26:	1101                	addi	sp,sp,-32
    80001a28:	ec06                	sd	ra,24(sp)
    80001a2a:	e822                	sd	s0,16(sp)
    80001a2c:	e426                	sd	s1,8(sp)
    80001a2e:	e04a                	sd	s2,0(sp)
    80001a30:	1000                	addi	s0,sp,32
    80001a32:	892a                	mv	s2,a0
  pagetable = uvmcreate();
    80001a34:	fc2ff0ef          	jal	800011f6 <uvmcreate>
    80001a38:	84aa                	mv	s1,a0
  if (pagetable == 0)
    80001a3a:	cd05                	beqz	a0,80001a72 <proc_pagetable+0x4c>
  if (mappages(pagetable, TRAMPOLINE, PGSIZE, (uint64)trampoline,
    80001a3c:	4729                	li	a4,10
    80001a3e:	00005697          	auipc	a3,0x5
    80001a42:	5c268693          	addi	a3,a3,1474 # 80007000 <_trampoline>
    80001a46:	6605                	lui	a2,0x1
    80001a48:	040005b7          	lui	a1,0x4000
    80001a4c:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80001a4e:	05b2                	slli	a1,a1,0xc
    80001a50:	e06ff0ef          	jal	80001056 <mappages>
    80001a54:	02054663          	bltz	a0,80001a80 <proc_pagetable+0x5a>
  if (mappages(pagetable, TRAPFRAME, PGSIZE, (uint64)(p->trapframe),
    80001a58:	4719                	li	a4,6
    80001a5a:	05893683          	ld	a3,88(s2)
    80001a5e:	6605                	lui	a2,0x1
    80001a60:	020005b7          	lui	a1,0x2000
    80001a64:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e000001>
    80001a66:	05b6                	slli	a1,a1,0xd
    80001a68:	8526                	mv	a0,s1
    80001a6a:	decff0ef          	jal	80001056 <mappages>
    80001a6e:	00054f63          	bltz	a0,80001a8c <proc_pagetable+0x66>
}
    80001a72:	8526                	mv	a0,s1
    80001a74:	60e2                	ld	ra,24(sp)
    80001a76:	6442                	ld	s0,16(sp)
    80001a78:	64a2                	ld	s1,8(sp)
    80001a7a:	6902                	ld	s2,0(sp)
    80001a7c:	6105                	addi	sp,sp,32
    80001a7e:	8082                	ret
    uvmfree(pagetable, 0);
    80001a80:	4581                	li	a1,0
    80001a82:	8526                	mv	a0,s1
    80001a84:	965ff0ef          	jal	800013e8 <uvmfree>
    return 0;
    80001a88:	4481                	li	s1,0
    80001a8a:	b7e5                	j	80001a72 <proc_pagetable+0x4c>
    uvmunmap(pagetable, TRAMPOLINE, 1, 0);
    80001a8c:	4681                	li	a3,0
    80001a8e:	4605                	li	a2,1
    80001a90:	040005b7          	lui	a1,0x4000
    80001a94:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80001a96:	05b2                	slli	a1,a1,0xc
    80001a98:	8526                	mv	a0,s1
    80001a9a:	f82ff0ef          	jal	8000121c <uvmunmap>
    uvmfree(pagetable, 0);
    80001a9e:	4581                	li	a1,0
    80001aa0:	8526                	mv	a0,s1
    80001aa2:	947ff0ef          	jal	800013e8 <uvmfree>
    return 0;
    80001aa6:	b7cd                	j	80001a88 <proc_pagetable+0x62>

0000000080001aa8 <proc_freepagetable>:
{
    80001aa8:	1101                	addi	sp,sp,-32
    80001aaa:	ec06                	sd	ra,24(sp)
    80001aac:	e822                	sd	s0,16(sp)
    80001aae:	e426                	sd	s1,8(sp)
    80001ab0:	e04a                	sd	s2,0(sp)
    80001ab2:	1000                	addi	s0,sp,32
    80001ab4:	84aa                	mv	s1,a0
    80001ab6:	892e                	mv	s2,a1
  uvmunmap(pagetable, TRAMPOLINE, 1, 0);
    80001ab8:	4681                	li	a3,0
    80001aba:	4605                	li	a2,1
    80001abc:	040005b7          	lui	a1,0x4000
    80001ac0:	15fd                	addi	a1,a1,-1 # 3ffffff <_entry-0x7c000001>
    80001ac2:	05b2                	slli	a1,a1,0xc
    80001ac4:	f58ff0ef          	jal	8000121c <uvmunmap>
  uvmunmap(pagetable, TRAPFRAME, 1, 0);
    80001ac8:	4681                	li	a3,0
    80001aca:	4605                	li	a2,1
    80001acc:	020005b7          	lui	a1,0x2000
    80001ad0:	15fd                	addi	a1,a1,-1 # 1ffffff <_entry-0x7e000001>
    80001ad2:	05b6                	slli	a1,a1,0xd
    80001ad4:	8526                	mv	a0,s1
    80001ad6:	f46ff0ef          	jal	8000121c <uvmunmap>
  uvmfree(pagetable, sz);
    80001ada:	85ca                	mv	a1,s2
    80001adc:	8526                	mv	a0,s1
    80001ade:	90bff0ef          	jal	800013e8 <uvmfree>
}
    80001ae2:	60e2                	ld	ra,24(sp)
    80001ae4:	6442                	ld	s0,16(sp)
    80001ae6:	64a2                	ld	s1,8(sp)
    80001ae8:	6902                	ld	s2,0(sp)
    80001aea:	6105                	addi	sp,sp,32
    80001aec:	8082                	ret

0000000080001aee <freeproc>:
{
    80001aee:	1101                	addi	sp,sp,-32
    80001af0:	ec06                	sd	ra,24(sp)
    80001af2:	e822                	sd	s0,16(sp)
    80001af4:	e426                	sd	s1,8(sp)
    80001af6:	1000                	addi	s0,sp,32
    80001af8:	84aa                	mv	s1,a0
  if (p->trapframe)
    80001afa:	6d28                	ld	a0,88(a0)
    80001afc:	c119                	beqz	a0,80001b02 <freeproc+0x14>
    kfree((void *)p->trapframe);
    80001afe:	f39fe0ef          	jal	80000a36 <kfree>
  p->trapframe = 0;
    80001b02:	0404bc23          	sd	zero,88(s1)
  if (p->pagetable)
    80001b06:	68a8                	ld	a0,80(s1)
    80001b08:	c501                	beqz	a0,80001b10 <freeproc+0x22>
    proc_freepagetable(p->pagetable, p->sz);
    80001b0a:	64ac                	ld	a1,72(s1)
    80001b0c:	f9dff0ef          	jal	80001aa8 <proc_freepagetable>
  p->pagetable = 0;
    80001b10:	0404b823          	sd	zero,80(s1)
  p->sz = 0;
    80001b14:	0404b423          	sd	zero,72(s1)
  p->pid = 0;
    80001b18:	0204a823          	sw	zero,48(s1)
  p->name[0] = 0;
    80001b1c:	14048c23          	sb	zero,344(s1)
  p->chan = 0;
    80001b20:	0204b023          	sd	zero,32(s1)
  p->killed = 0;
    80001b24:	0204a423          	sw	zero,40(s1)
  p->xstate = 0;
    80001b28:	0204a623          	sw	zero,44(s1)
  p->state = UNUSED;
    80001b2c:	0004ac23          	sw	zero,24(s1)
  p->tracemask = 0;
    80001b30:	1604a423          	sw	zero,360(s1)
}
    80001b34:	60e2                	ld	ra,24(sp)
    80001b36:	6442                	ld	s0,16(sp)
    80001b38:	64a2                	ld	s1,8(sp)
    80001b3a:	6105                	addi	sp,sp,32
    80001b3c:	8082                	ret

0000000080001b3e <allocproc>:
{
    80001b3e:	1101                	addi	sp,sp,-32
    80001b40:	ec06                	sd	ra,24(sp)
    80001b42:	e822                	sd	s0,16(sp)
    80001b44:	e426                	sd	s1,8(sp)
    80001b46:	e04a                	sd	s2,0(sp)
    80001b48:	1000                	addi	s0,sp,32
  for (p = proc; p < &proc[NPROC]; p++) {
    80001b4a:	0000f497          	auipc	s1,0xf
    80001b4e:	4de48493          	addi	s1,s1,1246 # 80011028 <proc>
    80001b52:	00015917          	auipc	s2,0x15
    80001b56:	4d690913          	addi	s2,s2,1238 # 80017028 <tickslock>
    acquire(&p->lock);
    80001b5a:	8526                	mv	a0,s1
    80001b5c:	8e2ff0ef          	jal	80000c3e <acquire>
    if (p->state == UNUSED) {
    80001b60:	4c9c                	lw	a5,24(s1)
    80001b62:	cb91                	beqz	a5,80001b76 <allocproc+0x38>
      release(&p->lock);
    80001b64:	8526                	mv	a0,s1
    80001b66:	95cff0ef          	jal	80000cc2 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    80001b6a:	18048493          	addi	s1,s1,384
    80001b6e:	ff2496e3          	bne	s1,s2,80001b5a <allocproc+0x1c>
  return 0;
    80001b72:	4481                	li	s1,0
    80001b74:	a8b9                	j	80001bd2 <allocproc+0x94>
  p->pid = allocpid();
    80001b76:	e73ff0ef          	jal	800019e8 <allocpid>
    80001b7a:	d888                	sw	a0,48(s1)
  p->state = USED;
    80001b7c:	4785                	li	a5,1
    80001b7e:	cc9c                	sw	a5,24(s1)
  p->runticks = 0;
    80001b80:	1604a623          	sw	zero,364(s1)
  p->nsched = 0;
    80001b84:	1604a823          	sw	zero,368(s1)
  p->ctime = ticks;
    80001b88:	00007797          	auipc	a5,0x7
    80001b8c:	f387a783          	lw	a5,-200(a5) # 80008ac0 <ticks>
    80001b90:	16f4aa23          	sw	a5,372(s1)
  p->level = 0;
    80001b94:	1604ac23          	sw	zero,376(s1)
  p->ticks_in_level = 0;
    80001b98:	1604ae23          	sw	zero,380(s1)
  if ((p->trapframe = (struct trapframe *)kalloc()) == 0) {
    80001b9c:	f83fe0ef          	jal	80000b1e <kalloc>
    80001ba0:	892a                	mv	s2,a0
    80001ba2:	eca8                	sd	a0,88(s1)
    80001ba4:	cd15                	beqz	a0,80001be0 <allocproc+0xa2>
  p->pagetable = proc_pagetable(p);
    80001ba6:	8526                	mv	a0,s1
    80001ba8:	e7fff0ef          	jal	80001a26 <proc_pagetable>
    80001bac:	892a                	mv	s2,a0
    80001bae:	e8a8                	sd	a0,80(s1)
  if (p->pagetable == 0) {
    80001bb0:	c121                	beqz	a0,80001bf0 <allocproc+0xb2>
  memset(&p->context, 0, sizeof(p->context));
    80001bb2:	07000613          	li	a2,112
    80001bb6:	4581                	li	a1,0
    80001bb8:	06048513          	addi	a0,s1,96
    80001bbc:	93eff0ef          	jal	80000cfa <memset>
  p->context.ra = (uint64)forkret;
    80001bc0:	00000797          	auipc	a5,0x0
    80001bc4:	d9278793          	addi	a5,a5,-622 # 80001952 <forkret>
    80001bc8:	f0bc                	sd	a5,96(s1)
  p->context.sp = p->kstack + PGSIZE;
    80001bca:	60bc                	ld	a5,64(s1)
    80001bcc:	6705                	lui	a4,0x1
    80001bce:	97ba                	add	a5,a5,a4
    80001bd0:	f4bc                	sd	a5,104(s1)
}
    80001bd2:	8526                	mv	a0,s1
    80001bd4:	60e2                	ld	ra,24(sp)
    80001bd6:	6442                	ld	s0,16(sp)
    80001bd8:	64a2                	ld	s1,8(sp)
    80001bda:	6902                	ld	s2,0(sp)
    80001bdc:	6105                	addi	sp,sp,32
    80001bde:	8082                	ret
    freeproc(p);
    80001be0:	8526                	mv	a0,s1
    80001be2:	f0dff0ef          	jal	80001aee <freeproc>
    release(&p->lock);
    80001be6:	8526                	mv	a0,s1
    80001be8:	8daff0ef          	jal	80000cc2 <release>
    return 0;
    80001bec:	84ca                	mv	s1,s2
    80001bee:	b7d5                	j	80001bd2 <allocproc+0x94>
    freeproc(p);
    80001bf0:	8526                	mv	a0,s1
    80001bf2:	efdff0ef          	jal	80001aee <freeproc>
    release(&p->lock);
    80001bf6:	8526                	mv	a0,s1
    80001bf8:	8caff0ef          	jal	80000cc2 <release>
    return 0;
    80001bfc:	84ca                	mv	s1,s2
    80001bfe:	bfd1                	j	80001bd2 <allocproc+0x94>

0000000080001c00 <userinit>:
{
    80001c00:	1101                	addi	sp,sp,-32
    80001c02:	ec06                	sd	ra,24(sp)
    80001c04:	e822                	sd	s0,16(sp)
    80001c06:	e426                	sd	s1,8(sp)
    80001c08:	1000                	addi	s0,sp,32
  p = allocproc();
    80001c0a:	f35ff0ef          	jal	80001b3e <allocproc>
    80001c0e:	84aa                	mv	s1,a0
  initproc = p;
    80001c10:	00007797          	auipc	a5,0x7
    80001c14:	eaa7b423          	sd	a0,-344(a5) # 80008ab8 <initproc>
  p->cwd = namei("/");
    80001c18:	00006517          	auipc	a0,0x6
    80001c1c:	58850513          	addi	a0,a0,1416 # 800081a0 <etext+0x1a0>
    80001c20:	532020ef          	jal	80004152 <namei>
    80001c24:	14a4b823          	sd	a0,336(s1)
  p->state = RUNNABLE;
    80001c28:	478d                	li	a5,3
    80001c2a:	cc9c                	sw	a5,24(s1)
  release(&p->lock);
    80001c2c:	8526                	mv	a0,s1
    80001c2e:	894ff0ef          	jal	80000cc2 <release>
}
    80001c32:	60e2                	ld	ra,24(sp)
    80001c34:	6442                	ld	s0,16(sp)
    80001c36:	64a2                	ld	s1,8(sp)
    80001c38:	6105                	addi	sp,sp,32
    80001c3a:	8082                	ret

0000000080001c3c <growproc>:
{
    80001c3c:	1101                	addi	sp,sp,-32
    80001c3e:	ec06                	sd	ra,24(sp)
    80001c40:	e822                	sd	s0,16(sp)
    80001c42:	e426                	sd	s1,8(sp)
    80001c44:	e04a                	sd	s2,0(sp)
    80001c46:	1000                	addi	s0,sp,32
    80001c48:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80001c4a:	cd7ff0ef          	jal	80001920 <myproc>
    80001c4e:	892a                	mv	s2,a0
  sz = p->sz;
    80001c50:	652c                	ld	a1,72(a0)
  if (n > 0) {
    80001c52:	02905b63          	blez	s1,80001c88 <growproc+0x4c>
    if (sz + n > TRAPFRAME) {
    80001c56:	00b48633          	add	a2,s1,a1
    80001c5a:	020007b7          	lui	a5,0x2000
    80001c5e:	17fd                	addi	a5,a5,-1 # 1ffffff <_entry-0x7e000001>
    80001c60:	07b6                	slli	a5,a5,0xd
    80001c62:	02c7e163          	bltu	a5,a2,80001c84 <growproc+0x48>
    if ((sz = uvmalloc(p->pagetable, sz, sz + n, PTE_W)) == 0) {
    80001c66:	4691                	li	a3,4
    80001c68:	6928                	ld	a0,80(a0)
    80001c6a:	e82ff0ef          	jal	800012ec <uvmalloc>
    80001c6e:	85aa                	mv	a1,a0
    80001c70:	c911                	beqz	a0,80001c84 <growproc+0x48>
  p->sz = sz;
    80001c72:	04b93423          	sd	a1,72(s2)
  return 0;
    80001c76:	4501                	li	a0,0
}
    80001c78:	60e2                	ld	ra,24(sp)
    80001c7a:	6442                	ld	s0,16(sp)
    80001c7c:	64a2                	ld	s1,8(sp)
    80001c7e:	6902                	ld	s2,0(sp)
    80001c80:	6105                	addi	sp,sp,32
    80001c82:	8082                	ret
      return -1;
    80001c84:	557d                	li	a0,-1
    80001c86:	bfcd                	j	80001c78 <growproc+0x3c>
  } else if (n < 0) {
    80001c88:	fe04d5e3          	bgez	s1,80001c72 <growproc+0x36>
    sz = uvmdealloc(p->pagetable, sz, sz + n);
    80001c8c:	00b48633          	add	a2,s1,a1
    80001c90:	6928                	ld	a0,80(a0)
    80001c92:	e14ff0ef          	jal	800012a6 <uvmdealloc>
    80001c96:	85aa                	mv	a1,a0
    80001c98:	bfe9                	j	80001c72 <growproc+0x36>

0000000080001c9a <kfork>:
{
    80001c9a:	7139                	addi	sp,sp,-64
    80001c9c:	fc06                	sd	ra,56(sp)
    80001c9e:	f822                	sd	s0,48(sp)
    80001ca0:	f426                	sd	s1,40(sp)
    80001ca2:	e456                	sd	s5,8(sp)
    80001ca4:	0080                	addi	s0,sp,64
  struct proc *p = myproc();
    80001ca6:	c7bff0ef          	jal	80001920 <myproc>
    80001caa:	8aaa                	mv	s5,a0
  if ((np = allocproc()) == 0) {
    80001cac:	e93ff0ef          	jal	80001b3e <allocproc>
    80001cb0:	cd3d                	beqz	a0,80001d2e <kfork+0x94>
    80001cb2:	e852                	sd	s4,16(sp)
    80001cb4:	8a2a                	mv	s4,a0
  if (uvmcopy(p->pagetable, np->pagetable, p->sz) < 0) {
    80001cb6:	048ab603          	ld	a2,72(s5)
    80001cba:	692c                	ld	a1,80(a0)
    80001cbc:	050ab503          	ld	a0,80(s5)
    80001cc0:	f5aff0ef          	jal	8000141a <uvmcopy>
    80001cc4:	04054e63          	bltz	a0,80001d20 <kfork+0x86>
    80001cc8:	f04a                	sd	s2,32(sp)
    80001cca:	ec4e                	sd	s3,24(sp)
  np->sz = p->sz;
    80001ccc:	048ab783          	ld	a5,72(s5)
    80001cd0:	04fa3423          	sd	a5,72(s4)
  *(np->trapframe) = *(p->trapframe);
    80001cd4:	058ab683          	ld	a3,88(s5)
    80001cd8:	87b6                	mv	a5,a3
    80001cda:	058a3703          	ld	a4,88(s4)
    80001cde:	12068693          	addi	a3,a3,288
    80001ce2:	6388                	ld	a0,0(a5)
    80001ce4:	678c                	ld	a1,8(a5)
    80001ce6:	6b90                	ld	a2,16(a5)
    80001ce8:	e308                	sd	a0,0(a4)
    80001cea:	e70c                	sd	a1,8(a4)
    80001cec:	eb10                	sd	a2,16(a4)
    80001cee:	6f90                	ld	a2,24(a5)
    80001cf0:	ef10                	sd	a2,24(a4)
    80001cf2:	02078793          	addi	a5,a5,32
    80001cf6:	02070713          	addi	a4,a4,32 # 1020 <_entry-0x7fffefe0>
    80001cfa:	fed794e3          	bne	a5,a3,80001ce2 <kfork+0x48>
  np->parent = p;
    80001cfe:	035a3c23          	sd	s5,56(s4)
  np->tracemask = p->tracemask;
    80001d02:	168aa783          	lw	a5,360(s5)
    80001d06:	16fa2423          	sw	a5,360(s4)
  np->trapframe->a0 = 0;
    80001d0a:	058a3783          	ld	a5,88(s4)
    80001d0e:	0607b823          	sd	zero,112(a5)
  for (i = 0; i < NOFILE; i++)
    80001d12:	0d0a8493          	addi	s1,s5,208
    80001d16:	0d0a0913          	addi	s2,s4,208
    80001d1a:	150a8993          	addi	s3,s5,336
    80001d1e:	a831                	j	80001d3a <kfork+0xa0>
    freeproc(np);
    80001d20:	8552                	mv	a0,s4
    80001d22:	dcdff0ef          	jal	80001aee <freeproc>
    release(&np->lock);
    80001d26:	8552                	mv	a0,s4
    80001d28:	f9bfe0ef          	jal	80000cc2 <release>
    return -1;
    80001d2c:	6a42                	ld	s4,16(sp)
    return -1;
    80001d2e:	54fd                	li	s1,-1
    80001d30:	a885                	j	80001da0 <kfork+0x106>
  for (i = 0; i < NOFILE; i++)
    80001d32:	04a1                	addi	s1,s1,8
    80001d34:	0921                	addi	s2,s2,8
    80001d36:	01348963          	beq	s1,s3,80001d48 <kfork+0xae>
    if (p->ofile[i])
    80001d3a:	6088                	ld	a0,0(s1)
    80001d3c:	d97d                	beqz	a0,80001d32 <kfork+0x98>
      np->ofile[i] = filedup(p->ofile[i]);
    80001d3e:	263020ef          	jal	800047a0 <filedup>
    80001d42:	00a93023          	sd	a0,0(s2)
    80001d46:	b7f5                	j	80001d32 <kfork+0x98>
  np->cwd = idup(p->cwd);
    80001d48:	150ab503          	ld	a0,336(s5)
    80001d4c:	33d010ef          	jal	80003888 <idup>
    80001d50:	14aa3823          	sd	a0,336(s4)
  safestrcpy(np->name, p->name, sizeof(p->name));
    80001d54:	4641                	li	a2,16
    80001d56:	158a8593          	addi	a1,s5,344
    80001d5a:	158a0513          	addi	a0,s4,344
    80001d5e:	8e6ff0ef          	jal	80000e44 <safestrcpy>
  pid = np->pid;
    80001d62:	030a2483          	lw	s1,48(s4)
  release(&np->lock);
    80001d66:	8552                	mv	a0,s4
    80001d68:	f5bfe0ef          	jal	80000cc2 <release>
  acquire(&wait_lock);
    80001d6c:	0000f517          	auipc	a0,0xf
    80001d70:	e8c50513          	addi	a0,a0,-372 # 80010bf8 <wait_lock>
    80001d74:	ecbfe0ef          	jal	80000c3e <acquire>
  np->parent = p;
    80001d78:	035a3c23          	sd	s5,56(s4)
  release(&wait_lock);
    80001d7c:	0000f517          	auipc	a0,0xf
    80001d80:	e7c50513          	addi	a0,a0,-388 # 80010bf8 <wait_lock>
    80001d84:	f3ffe0ef          	jal	80000cc2 <release>
  acquire(&np->lock);
    80001d88:	8552                	mv	a0,s4
    80001d8a:	eb5fe0ef          	jal	80000c3e <acquire>
  np->state = RUNNABLE;
    80001d8e:	478d                	li	a5,3
    80001d90:	00fa2c23          	sw	a5,24(s4)
  release(&np->lock);
    80001d94:	8552                	mv	a0,s4
    80001d96:	f2dfe0ef          	jal	80000cc2 <release>
    80001d9a:	7902                	ld	s2,32(sp)
    80001d9c:	69e2                	ld	s3,24(sp)
    80001d9e:	6a42                	ld	s4,16(sp)
}
    80001da0:	8526                	mv	a0,s1
    80001da2:	70e2                	ld	ra,56(sp)
    80001da4:	7442                	ld	s0,48(sp)
    80001da6:	74a2                	ld	s1,40(sp)
    80001da8:	6aa2                	ld	s5,8(sp)
    80001daa:	6121                	addi	sp,sp,64
    80001dac:	8082                	ret

0000000080001dae <scheduler>:
{
    80001dae:	7119                	addi	sp,sp,-128
    80001db0:	fc86                	sd	ra,120(sp)
    80001db2:	f8a2                	sd	s0,112(sp)
    80001db4:	f4a6                	sd	s1,104(sp)
    80001db6:	f0ca                	sd	s2,96(sp)
    80001db8:	ecce                	sd	s3,88(sp)
    80001dba:	e8d2                	sd	s4,80(sp)
    80001dbc:	e4d6                	sd	s5,72(sp)
    80001dbe:	e0da                	sd	s6,64(sp)
    80001dc0:	fc5e                	sd	s7,56(sp)
    80001dc2:	f862                	sd	s8,48(sp)
    80001dc4:	f466                	sd	s9,40(sp)
    80001dc6:	f06a                	sd	s10,32(sp)
    80001dc8:	ec6e                	sd	s11,24(sp)
    80001dca:	0100                	addi	s0,sp,128
    80001dcc:	8792                	mv	a5,tp
  int id = r_tp();
    80001dce:	2781                	sext.w	a5,a5
  c->proc = 0;
    80001dd0:	00779693          	slli	a3,a5,0x7
    80001dd4:	0000f717          	auipc	a4,0xf
    80001dd8:	e0c70713          	addi	a4,a4,-500 # 80010be0 <pid_lock>
    80001ddc:	9736                	add	a4,a4,a3
    80001dde:	04073423          	sd	zero,72(a4)
          swtch(&c->context, &p->context);
    80001de2:	0000f717          	auipc	a4,0xf
    80001de6:	e4e70713          	addi	a4,a4,-434 # 80010c30 <cpus+0x8>
    80001dea:	9736                	add	a4,a4,a3
    80001dec:	f8e43423          	sd	a4,-120(s0)
        p = &proc[index];
    80001df0:	0000fa97          	auipc	s5,0xf
    80001df4:	238a8a93          	addi	s5,s5,568 # 80011028 <proc>
    for (level = 0; level < 4 && found == 0; level++) {
    80001df8:	4d91                	li	s11,4
          c->proc = p;
    80001dfa:	0000f717          	auipc	a4,0xf
    80001dfe:	de670713          	addi	a4,a4,-538 # 80010be0 <pid_lock>
    80001e02:	00d70d33          	add	s10,a4,a3
    80001e06:	a8d1                	j	80001eda <scheduler+0x12c>
    for (level = 0; level < 4 && found == 0; level++) {
    80001e08:	2c05                	addiw	s8,s8,1 # fffffffffffff001 <end+0xffffffff7ffdcbf9>
    80001e0a:	0c91                	addi	s9,s9,4
    80001e0c:	0fbc0263          	beq	s8,s11,80001ef0 <scheduler+0x142>
      acquire(&scheduler_lock);
    80001e10:	0000f517          	auipc	a0,0xf
    80001e14:	e0050513          	addi	a0,a0,-512 # 80010c10 <scheduler_lock>
    80001e18:	e27fe0ef          	jal	80000c3e <acquire>
      start = scheduler_cursor[level];
    80001e1c:	000cab03          	lw	s6,0(s9)
      release(&scheduler_lock);
    80001e20:	0000f517          	auipc	a0,0xf
    80001e24:	df050513          	addi	a0,a0,-528 # 80010c10 <scheduler_lock>
    80001e28:	e9bfe0ef          	jal	80000cc2 <release>
      for (i = 1; i <= NPROC; i++) {
    80001e2c:	001b099b          	addiw	s3,s6,1
    80001e30:	041b0b1b          	addiw	s6,s6,65
    80001e34:	a039                	j	80001e42 <scheduler+0x94>
        release(&p->lock);
    80001e36:	8552                	mv	a0,s4
    80001e38:	e8bfe0ef          	jal	80000cc2 <release>
      for (i = 1; i <= NPROC; i++) {
    80001e3c:	2985                	addiw	s3,s3,1
    80001e3e:	fd6985e3          	beq	s3,s6,80001e08 <scheduler+0x5a>
        index = (start + i) % NPROC;
    80001e42:	41f9d79b          	sraiw	a5,s3,0x1f
    80001e46:	01a7d79b          	srliw	a5,a5,0x1a
    80001e4a:	013784bb          	addw	s1,a5,s3
    80001e4e:	03f4f493          	andi	s1,s1,63
    80001e52:	9c9d                	subw	s1,s1,a5
        p = &proc[index];
    80001e54:	00149913          	slli	s2,s1,0x1
    80001e58:	9926                	add	s2,s2,s1
    80001e5a:	091e                	slli	s2,s2,0x7
    80001e5c:	012a8a33          	add	s4,s5,s2
        acquire(&p->lock);
    80001e60:	8552                	mv	a0,s4
    80001e62:	dddfe0ef          	jal	80000c3e <acquire>
        if (p->state == RUNNABLE && p->level == level) {
    80001e66:	018a2783          	lw	a5,24(s4)
    80001e6a:	fd7796e3          	bne	a5,s7,80001e36 <scheduler+0x88>
    80001e6e:	178a2783          	lw	a5,376(s4)
    80001e72:	fd8792e3          	bne	a5,s8,80001e36 <scheduler+0x88>
          p->state = RUNNING;
    80001e76:	01ba2c23          	sw	s11,24(s4)
          p->nsched++;
    80001e7a:	170a2703          	lw	a4,368(s4)
    80001e7e:	2705                	addiw	a4,a4,1
    80001e80:	16ea2823          	sw	a4,368(s4)
          acquire(&scheduler_lock);
    80001e84:	0000f517          	auipc	a0,0xf
    80001e88:	d8c50513          	addi	a0,a0,-628 # 80010c10 <scheduler_lock>
    80001e8c:	db3fe0ef          	jal	80000c3e <acquire>
          scheduler_cursor[level] = index;
    80001e90:	0c0a                	slli	s8,s8,0x2
    80001e92:	00007797          	auipc	a5,0x7
    80001e96:	bfe78793          	addi	a5,a5,-1026 # 80008a90 <scheduler_cursor>
    80001e9a:	97e2                	add	a5,a5,s8
    80001e9c:	c384                	sw	s1,0(a5)
          release(&scheduler_lock);
    80001e9e:	0000f517          	auipc	a0,0xf
    80001ea2:	d7250513          	addi	a0,a0,-654 # 80010c10 <scheduler_lock>
    80001ea6:	e1dfe0ef          	jal	80000cc2 <release>
          c->proc = p;
    80001eaa:	054d3423          	sd	s4,72(s10) # fffffffffffff048 <end+0xffffffff7ffdcc40>
          swtch(&c->context, &p->context);
    80001eae:	06090593          	addi	a1,s2,96
    80001eb2:	95d6                	add	a1,a1,s5
    80001eb4:	f8843503          	ld	a0,-120(s0)
    80001eb8:	151000ef          	jal	80002808 <swtch>
    80001ebc:	8792                	mv	a5,tp
          mycpu()->intena = 0;
    80001ebe:	2781                	sext.w	a5,a5
    80001ec0:	079e                	slli	a5,a5,0x7
    80001ec2:	0000f717          	auipc	a4,0xf
    80001ec6:	d1e70713          	addi	a4,a4,-738 # 80010be0 <pid_lock>
    80001eca:	97ba                	add	a5,a5,a4
    80001ecc:	0c07a223          	sw	zero,196(a5)
          c->proc = 0;
    80001ed0:	040d3423          	sd	zero,72(s10)
        release(&p->lock);
    80001ed4:	8552                	mv	a0,s4
    80001ed6:	dedfe0ef          	jal	80000cc2 <release>
  __asm__ __volatile__("csrs sstatus, %0" ::"rK"(x) : "memory");
    80001eda:	10016073          	csrsi	sstatus,2
  __asm__ __volatile__("csrc sstatus, %0" ::"rK"(x) : "memory");
    80001ede:	10017073          	csrci	sstatus,2
    for (level = 0; level < 4 && found == 0; level++) {
    80001ee2:	00007c97          	auipc	s9,0x7
    80001ee6:	baec8c93          	addi	s9,s9,-1106 # 80008a90 <scheduler_cursor>
    80001eea:	4c01                	li	s8,0
        if (p->state == RUNNABLE && p->level == level) {
    80001eec:	4b8d                	li	s7,3
    80001eee:	b70d                	j	80001e10 <scheduler+0x62>
      asm volatile("wfi");
    80001ef0:	10500073          	wfi
    80001ef4:	b7dd                	j	80001eda <scheduler+0x12c>

0000000080001ef6 <sched>:
{
    80001ef6:	7179                	addi	sp,sp,-48
    80001ef8:	f406                	sd	ra,40(sp)
    80001efa:	f022                	sd	s0,32(sp)
    80001efc:	ec26                	sd	s1,24(sp)
    80001efe:	e84a                	sd	s2,16(sp)
    80001f00:	e44e                	sd	s3,8(sp)
    80001f02:	1800                	addi	s0,sp,48
  struct proc *p = myproc();
    80001f04:	a1dff0ef          	jal	80001920 <myproc>
    80001f08:	84aa                	mv	s1,a0
  if (!holding(&p->lock))
    80001f0a:	ccffe0ef          	jal	80000bd8 <holding>
    80001f0e:	c92d                	beqz	a0,80001f80 <sched+0x8a>
  asm volatile("mv %0, tp" : "=r"(x));
    80001f10:	8792                	mv	a5,tp
  if (mycpu()->noff != 1)
    80001f12:	2781                	sext.w	a5,a5
    80001f14:	079e                	slli	a5,a5,0x7
    80001f16:	0000f717          	auipc	a4,0xf
    80001f1a:	cca70713          	addi	a4,a4,-822 # 80010be0 <pid_lock>
    80001f1e:	97ba                	add	a5,a5,a4
    80001f20:	0c07a703          	lw	a4,192(a5)
    80001f24:	4785                	li	a5,1
    80001f26:	06f71363          	bne	a4,a5,80001f8c <sched+0x96>
  if (p->state == RUNNING)
    80001f2a:	4c98                	lw	a4,24(s1)
    80001f2c:	4791                	li	a5,4
    80001f2e:	06f70563          	beq	a4,a5,80001f98 <sched+0xa2>
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80001f32:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80001f36:	8b89                	andi	a5,a5,2
  if (intr_get())
    80001f38:	e7b5                	bnez	a5,80001fa4 <sched+0xae>
  asm volatile("mv %0, tp" : "=r"(x));
    80001f3a:	8792                	mv	a5,tp
  intena = mycpu()->intena;
    80001f3c:	0000f917          	auipc	s2,0xf
    80001f40:	ca490913          	addi	s2,s2,-860 # 80010be0 <pid_lock>
    80001f44:	2781                	sext.w	a5,a5
    80001f46:	079e                	slli	a5,a5,0x7
    80001f48:	97ca                	add	a5,a5,s2
    80001f4a:	0c47a983          	lw	s3,196(a5)
    80001f4e:	8792                	mv	a5,tp
  swtch(&p->context, &mycpu()->context);
    80001f50:	2781                	sext.w	a5,a5
    80001f52:	079e                	slli	a5,a5,0x7
    80001f54:	0000f597          	auipc	a1,0xf
    80001f58:	cdc58593          	addi	a1,a1,-804 # 80010c30 <cpus+0x8>
    80001f5c:	95be                	add	a1,a1,a5
    80001f5e:	06048513          	addi	a0,s1,96
    80001f62:	0a7000ef          	jal	80002808 <swtch>
    80001f66:	8792                	mv	a5,tp
  mycpu()->intena = intena;
    80001f68:	2781                	sext.w	a5,a5
    80001f6a:	079e                	slli	a5,a5,0x7
    80001f6c:	993e                	add	s2,s2,a5
    80001f6e:	0d392223          	sw	s3,196(s2)
}
    80001f72:	70a2                	ld	ra,40(sp)
    80001f74:	7402                	ld	s0,32(sp)
    80001f76:	64e2                	ld	s1,24(sp)
    80001f78:	6942                	ld	s2,16(sp)
    80001f7a:	69a2                	ld	s3,8(sp)
    80001f7c:	6145                	addi	sp,sp,48
    80001f7e:	8082                	ret
    panic("sched p->lock");
    80001f80:	00006517          	auipc	a0,0x6
    80001f84:	22850513          	addi	a0,a0,552 # 800081a8 <etext+0x1a8>
    80001f88:	8c1fe0ef          	jal	80000848 <panic>
    panic("sched locks");
    80001f8c:	00006517          	auipc	a0,0x6
    80001f90:	22c50513          	addi	a0,a0,556 # 800081b8 <etext+0x1b8>
    80001f94:	8b5fe0ef          	jal	80000848 <panic>
    panic("sched RUNNING");
    80001f98:	00006517          	auipc	a0,0x6
    80001f9c:	23050513          	addi	a0,a0,560 # 800081c8 <etext+0x1c8>
    80001fa0:	8a9fe0ef          	jal	80000848 <panic>
    panic("sched interruptible");
    80001fa4:	00006517          	auipc	a0,0x6
    80001fa8:	23450513          	addi	a0,a0,564 # 800081d8 <etext+0x1d8>
    80001fac:	89dfe0ef          	jal	80000848 <panic>

0000000080001fb0 <yield>:
{
    80001fb0:	1101                	addi	sp,sp,-32
    80001fb2:	ec06                	sd	ra,24(sp)
    80001fb4:	e822                	sd	s0,16(sp)
    80001fb6:	e426                	sd	s1,8(sp)
    80001fb8:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80001fba:	967ff0ef          	jal	80001920 <myproc>
    80001fbe:	84aa                	mv	s1,a0
  acquire(&p->lock);
    80001fc0:	c7ffe0ef          	jal	80000c3e <acquire>
  p->state = RUNNABLE;
    80001fc4:	478d                	li	a5,3
    80001fc6:	cc9c                	sw	a5,24(s1)
  sched();
    80001fc8:	f2fff0ef          	jal	80001ef6 <sched>
  release(&p->lock);
    80001fcc:	8526                	mv	a0,s1
    80001fce:	cf5fe0ef          	jal	80000cc2 <release>
}
    80001fd2:	60e2                	ld	ra,24(sp)
    80001fd4:	6442                	ld	s0,16(sp)
    80001fd6:	64a2                	ld	s1,8(sp)
    80001fd8:	6105                	addi	sp,sp,32
    80001fda:	8082                	ret

0000000080001fdc <sleep_prepare>:

// Register current process as waiting for wakeups on chan.
void
sleep_prepare(void *chan)
{
    80001fdc:	1101                	addi	sp,sp,-32
    80001fde:	ec06                	sd	ra,24(sp)
    80001fe0:	e822                	sd	s0,16(sp)
    80001fe2:	e426                	sd	s1,8(sp)
    80001fe4:	e04a                	sd	s2,0(sp)
    80001fe6:	1000                	addi	s0,sp,32
    80001fe8:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80001fea:	937ff0ef          	jal	80001920 <myproc>
    80001fee:	892a                	mv	s2,a0

  acquire(&p->lock);
    80001ff0:	c4ffe0ef          	jal	80000c3e <acquire>
  if (chan == 0)
    80001ff4:	cc81                	beqz	s1,8000200c <sleep_prepare+0x30>
    panic("sleep_prepare: zero chan");
  p->chan = chan;
    80001ff6:	02993023          	sd	s1,32(s2)
  release(&p->lock);
    80001ffa:	854a                	mv	a0,s2
    80001ffc:	cc7fe0ef          	jal	80000cc2 <release>
}
    80002000:	60e2                	ld	ra,24(sp)
    80002002:	6442                	ld	s0,16(sp)
    80002004:	64a2                	ld	s1,8(sp)
    80002006:	6902                	ld	s2,0(sp)
    80002008:	6105                	addi	sp,sp,32
    8000200a:	8082                	ret
    panic("sleep_prepare: zero chan");
    8000200c:	00006517          	auipc	a0,0x6
    80002010:	1e450513          	addi	a0,a0,484 # 800081f0 <etext+0x1f0>
    80002014:	835fe0ef          	jal	80000848 <panic>

0000000080002018 <sleep>:
// Put the thread to sleep.  Assumes sleep_prepare() was called before.
// If the channel registered by sleep_prepare() has been woken up in
// the meantime, do not go to sleep, and instead return immediately.
void
sleep(void)
{
    80002018:	1101                	addi	sp,sp,-32
    8000201a:	ec06                	sd	ra,24(sp)
    8000201c:	e822                	sd	s0,16(sp)
    8000201e:	e426                	sd	s1,8(sp)
    80002020:	1000                	addi	s0,sp,32
  struct proc *p = myproc();
    80002022:	8ffff0ef          	jal	80001920 <myproc>
    80002026:	84aa                	mv	s1,a0

  acquire(&p->lock);
    80002028:	c17fe0ef          	jal	80000c3e <acquire>
  if (p->chan != 0) {
    8000202c:	709c                	ld	a5,32(s1)
    8000202e:	c789                	beqz	a5,80002038 <sleep+0x20>
    p->state = SLEEPING;
    80002030:	4789                	li	a5,2
    80002032:	cc9c                	sw	a5,24(s1)
    sched();
    80002034:	ec3ff0ef          	jal	80001ef6 <sched>
  }
  release(&p->lock);
    80002038:	8526                	mv	a0,s1
    8000203a:	c89fe0ef          	jal	80000cc2 <release>
}
    8000203e:	60e2                	ld	ra,24(sp)
    80002040:	6442                	ld	s0,16(sp)
    80002042:	64a2                	ld	s1,8(sp)
    80002044:	6105                	addi	sp,sp,32
    80002046:	8082                	ret

0000000080002048 <wakeup>:

// Wake up all processes sleeping on channel chan.
void
wakeup(void *chan)
{
    80002048:	7139                	addi	sp,sp,-64
    8000204a:	fc06                	sd	ra,56(sp)
    8000204c:	f822                	sd	s0,48(sp)
    8000204e:	f426                	sd	s1,40(sp)
    80002050:	f04a                	sd	s2,32(sp)
    80002052:	ec4e                	sd	s3,24(sp)
    80002054:	e852                	sd	s4,16(sp)
    80002056:	e456                	sd	s5,8(sp)
    80002058:	0080                	addi	s0,sp,64
    8000205a:	892a                	mv	s2,a0
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    8000205c:	0000f497          	auipc	s1,0xf
    80002060:	fcc48493          	addi	s1,s1,-52 # 80011028 <proc>
      // signal that the wakeup happened by clearing p->chan.
      p->chan = 0;

      // If this waiting process has gotten so far as to actually
      // go to sleep, also set it back to RUNNING.
      if (p->state == SLEEPING) {
    80002064:	4a09                	li	s4,2
        p->state = RUNNABLE;
    80002066:	4a8d                	li	s5,3
  for (p = proc; p < &proc[NPROC]; p++) {
    80002068:	00015997          	auipc	s3,0x15
    8000206c:	fc098993          	addi	s3,s3,-64 # 80017028 <tickslock>
    80002070:	a801                	j	80002080 <wakeup+0x38>
      }
    }
    release(&p->lock);
    80002072:	8526                	mv	a0,s1
    80002074:	c4ffe0ef          	jal	80000cc2 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    80002078:	18048493          	addi	s1,s1,384
    8000207c:	03348063          	beq	s1,s3,8000209c <wakeup+0x54>
    acquire(&p->lock);
    80002080:	8526                	mv	a0,s1
    80002082:	bbdfe0ef          	jal	80000c3e <acquire>
    if (p->chan == chan) {
    80002086:	709c                	ld	a5,32(s1)
    80002088:	ff2795e3          	bne	a5,s2,80002072 <wakeup+0x2a>
      p->chan = 0;
    8000208c:	0204b023          	sd	zero,32(s1)
      if (p->state == SLEEPING) {
    80002090:	4c9c                	lw	a5,24(s1)
    80002092:	ff4790e3          	bne	a5,s4,80002072 <wakeup+0x2a>
        p->state = RUNNABLE;
    80002096:	0154ac23          	sw	s5,24(s1)
    8000209a:	bfe1                	j	80002072 <wakeup+0x2a>
  }
}
    8000209c:	70e2                	ld	ra,56(sp)
    8000209e:	7442                	ld	s0,48(sp)
    800020a0:	74a2                	ld	s1,40(sp)
    800020a2:	7902                	ld	s2,32(sp)
    800020a4:	69e2                	ld	s3,24(sp)
    800020a6:	6a42                	ld	s4,16(sp)
    800020a8:	6aa2                	ld	s5,8(sp)
    800020aa:	6121                	addi	sp,sp,64
    800020ac:	8082                	ret

00000000800020ae <reparent>:
{
    800020ae:	7179                	addi	sp,sp,-48
    800020b0:	f406                	sd	ra,40(sp)
    800020b2:	f022                	sd	s0,32(sp)
    800020b4:	ec26                	sd	s1,24(sp)
    800020b6:	e84a                	sd	s2,16(sp)
    800020b8:	e44e                	sd	s3,8(sp)
    800020ba:	e052                	sd	s4,0(sp)
    800020bc:	1800                	addi	s0,sp,48
    800020be:	892a                	mv	s2,a0
  for (pp = proc; pp < &proc[NPROC]; pp++) {
    800020c0:	0000f497          	auipc	s1,0xf
    800020c4:	f6848493          	addi	s1,s1,-152 # 80011028 <proc>
      pp->parent = initproc;
    800020c8:	00007a17          	auipc	s4,0x7
    800020cc:	9f0a0a13          	addi	s4,s4,-1552 # 80008ab8 <initproc>
  for (pp = proc; pp < &proc[NPROC]; pp++) {
    800020d0:	00015997          	auipc	s3,0x15
    800020d4:	f5898993          	addi	s3,s3,-168 # 80017028 <tickslock>
    800020d8:	a029                	j	800020e2 <reparent+0x34>
    800020da:	18048493          	addi	s1,s1,384
    800020de:	01348b63          	beq	s1,s3,800020f4 <reparent+0x46>
    if (pp->parent == p) {
    800020e2:	7c9c                	ld	a5,56(s1)
    800020e4:	ff279be3          	bne	a5,s2,800020da <reparent+0x2c>
      pp->parent = initproc;
    800020e8:	000a3503          	ld	a0,0(s4)
    800020ec:	fc88                	sd	a0,56(s1)
      wakeup(initproc);
    800020ee:	f5bff0ef          	jal	80002048 <wakeup>
    800020f2:	b7e5                	j	800020da <reparent+0x2c>
}
    800020f4:	70a2                	ld	ra,40(sp)
    800020f6:	7402                	ld	s0,32(sp)
    800020f8:	64e2                	ld	s1,24(sp)
    800020fa:	6942                	ld	s2,16(sp)
    800020fc:	69a2                	ld	s3,8(sp)
    800020fe:	6a02                	ld	s4,0(sp)
    80002100:	6145                	addi	sp,sp,48
    80002102:	8082                	ret

0000000080002104 <kexit>:
{
    80002104:	7179                	addi	sp,sp,-48
    80002106:	f406                	sd	ra,40(sp)
    80002108:	f022                	sd	s0,32(sp)
    8000210a:	ec26                	sd	s1,24(sp)
    8000210c:	e84a                	sd	s2,16(sp)
    8000210e:	e44e                	sd	s3,8(sp)
    80002110:	e052                	sd	s4,0(sp)
    80002112:	1800                	addi	s0,sp,48
    80002114:	8a2a                	mv	s4,a0
  struct proc *p = myproc();
    80002116:	80bff0ef          	jal	80001920 <myproc>
    8000211a:	89aa                	mv	s3,a0
  if (p == initproc)
    8000211c:	00007797          	auipc	a5,0x7
    80002120:	99c7b783          	ld	a5,-1636(a5) # 80008ab8 <initproc>
    80002124:	0d050493          	addi	s1,a0,208
    80002128:	15050913          	addi	s2,a0,336
    8000212c:	00a79b63          	bne	a5,a0,80002142 <kexit+0x3e>
    panic("init exiting");
    80002130:	00006517          	auipc	a0,0x6
    80002134:	0e050513          	addi	a0,a0,224 # 80008210 <etext+0x210>
    80002138:	f10fe0ef          	jal	80000848 <panic>
  for (int fd = 0; fd < NOFILE; fd++) {
    8000213c:	04a1                	addi	s1,s1,8
    8000213e:	01248963          	beq	s1,s2,80002150 <kexit+0x4c>
    if (p->ofile[fd]) {
    80002142:	6088                	ld	a0,0(s1)
    80002144:	dd65                	beqz	a0,8000213c <kexit+0x38>
      fileclose(f);
    80002146:	6a0020ef          	jal	800047e6 <fileclose>
      p->ofile[fd] = 0;
    8000214a:	0004b023          	sd	zero,0(s1)
    8000214e:	b7fd                	j	8000213c <kexit+0x38>
  begin_op();
    80002150:	1e0020ef          	jal	80004330 <begin_op>
  iput(p->cwd);
    80002154:	1509b503          	ld	a0,336(s3)
    80002158:	0e9010ef          	jal	80003a40 <iput>
  end_op();
    8000215c:	260020ef          	jal	800043bc <end_op>
  p->cwd = 0;
    80002160:	1409b823          	sd	zero,336(s3)
  acquire(&wait_lock);
    80002164:	0000f517          	auipc	a0,0xf
    80002168:	a9450513          	addi	a0,a0,-1388 # 80010bf8 <wait_lock>
    8000216c:	ad3fe0ef          	jal	80000c3e <acquire>
  reparent(p);
    80002170:	854e                	mv	a0,s3
    80002172:	f3dff0ef          	jal	800020ae <reparent>
  wakeup(p->parent);
    80002176:	0389b503          	ld	a0,56(s3)
    8000217a:	ecfff0ef          	jal	80002048 <wakeup>
  acquire(&p->lock);
    8000217e:	854e                	mv	a0,s3
    80002180:	abffe0ef          	jal	80000c3e <acquire>
  p->xstate = status;
    80002184:	0349a623          	sw	s4,44(s3)
  p->state = ZOMBIE;
    80002188:	4795                	li	a5,5
    8000218a:	00f9ac23          	sw	a5,24(s3)
  release(&wait_lock);
    8000218e:	0000f517          	auipc	a0,0xf
    80002192:	a6a50513          	addi	a0,a0,-1430 # 80010bf8 <wait_lock>
    80002196:	b2dfe0ef          	jal	80000cc2 <release>
  sched();
    8000219a:	d5dff0ef          	jal	80001ef6 <sched>
  panic("zombie exit");
    8000219e:	00006517          	auipc	a0,0x6
    800021a2:	08250513          	addi	a0,a0,130 # 80008220 <etext+0x220>
    800021a6:	ea2fe0ef          	jal	80000848 <panic>

00000000800021aa <kkill>:
// Kill the process with the given pid.
// The victim won't exit until it tries to return
// to user space (see usertrap() in trap.c).
int
kkill(int pid)
{
    800021aa:	7179                	addi	sp,sp,-48
    800021ac:	f406                	sd	ra,40(sp)
    800021ae:	f022                	sd	s0,32(sp)
    800021b0:	ec26                	sd	s1,24(sp)
    800021b2:	e84a                	sd	s2,16(sp)
    800021b4:	e44e                	sd	s3,8(sp)
    800021b6:	1800                	addi	s0,sp,48
    800021b8:	892a                	mv	s2,a0
  struct proc *p;

  if (pid == 0)
    return -1;

  for (p = proc; p < &proc[NPROC]; p++) {
    800021ba:	0000f497          	auipc	s1,0xf
    800021be:	e6e48493          	addi	s1,s1,-402 # 80011028 <proc>
    800021c2:	00015997          	auipc	s3,0x15
    800021c6:	e6698993          	addi	s3,s3,-410 # 80017028 <tickslock>
  if (pid == 0)
    800021ca:	cd11                	beqz	a0,800021e6 <kkill+0x3c>
    acquire(&p->lock);
    800021cc:	8526                	mv	a0,s1
    800021ce:	a71fe0ef          	jal	80000c3e <acquire>
    if (p->pid == pid) {
    800021d2:	589c                	lw	a5,48(s1)
    800021d4:	01278b63          	beq	a5,s2,800021ea <kkill+0x40>
        p->state = RUNNABLE;
      }
      release(&p->lock);
      return 0;
    }
    release(&p->lock);
    800021d8:	8526                	mv	a0,s1
    800021da:	ae9fe0ef          	jal	80000cc2 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    800021de:	18048493          	addi	s1,s1,384
    800021e2:	ff3495e3          	bne	s1,s3,800021cc <kkill+0x22>
    return -1;
    800021e6:	557d                	li	a0,-1
    800021e8:	a819                	j	800021fe <kkill+0x54>
      p->killed = 1;
    800021ea:	4785                	li	a5,1
    800021ec:	d49c                	sw	a5,40(s1)
      if (p->state == SLEEPING) {
    800021ee:	4c98                	lw	a4,24(s1)
    800021f0:	4789                	li	a5,2
    800021f2:	00f70d63          	beq	a4,a5,8000220c <kkill+0x62>
      release(&p->lock);
    800021f6:	8526                	mv	a0,s1
    800021f8:	acbfe0ef          	jal	80000cc2 <release>
      return 0;
    800021fc:	4501                	li	a0,0
  }
  return -1;
}
    800021fe:	70a2                	ld	ra,40(sp)
    80002200:	7402                	ld	s0,32(sp)
    80002202:	64e2                	ld	s1,24(sp)
    80002204:	6942                	ld	s2,16(sp)
    80002206:	69a2                	ld	s3,8(sp)
    80002208:	6145                	addi	sp,sp,48
    8000220a:	8082                	ret
        p->state = RUNNABLE;
    8000220c:	478d                	li	a5,3
    8000220e:	cc9c                	sw	a5,24(s1)
    80002210:	b7dd                	j	800021f6 <kkill+0x4c>

0000000080002212 <setkilled>:

void
setkilled(struct proc *p)
{
    80002212:	1101                	addi	sp,sp,-32
    80002214:	ec06                	sd	ra,24(sp)
    80002216:	e822                	sd	s0,16(sp)
    80002218:	e426                	sd	s1,8(sp)
    8000221a:	1000                	addi	s0,sp,32
    8000221c:	84aa                	mv	s1,a0
  acquire(&p->lock);
    8000221e:	a21fe0ef          	jal	80000c3e <acquire>
  p->killed = 1;
    80002222:	4785                	li	a5,1
    80002224:	d49c                	sw	a5,40(s1)
  release(&p->lock);
    80002226:	8526                	mv	a0,s1
    80002228:	a9bfe0ef          	jal	80000cc2 <release>
}
    8000222c:	60e2                	ld	ra,24(sp)
    8000222e:	6442                	ld	s0,16(sp)
    80002230:	64a2                	ld	s1,8(sp)
    80002232:	6105                	addi	sp,sp,32
    80002234:	8082                	ret

0000000080002236 <killed>:

int
killed(struct proc *p)
{
    80002236:	1101                	addi	sp,sp,-32
    80002238:	ec06                	sd	ra,24(sp)
    8000223a:	e822                	sd	s0,16(sp)
    8000223c:	e426                	sd	s1,8(sp)
    8000223e:	e04a                	sd	s2,0(sp)
    80002240:	1000                	addi	s0,sp,32
    80002242:	84aa                	mv	s1,a0
  int k;

  acquire(&p->lock);
    80002244:	9fbfe0ef          	jal	80000c3e <acquire>
  k = p->killed;
    80002248:	549c                	lw	a5,40(s1)
    8000224a:	893e                	mv	s2,a5
  release(&p->lock);
    8000224c:	8526                	mv	a0,s1
    8000224e:	a75fe0ef          	jal	80000cc2 <release>
  return k;
}
    80002252:	854a                	mv	a0,s2
    80002254:	60e2                	ld	ra,24(sp)
    80002256:	6442                	ld	s0,16(sp)
    80002258:	64a2                	ld	s1,8(sp)
    8000225a:	6902                	ld	s2,0(sp)
    8000225c:	6105                	addi	sp,sp,32
    8000225e:	8082                	ret

0000000080002260 <kwait>:
{
    80002260:	715d                	addi	sp,sp,-80
    80002262:	e486                	sd	ra,72(sp)
    80002264:	e0a2                	sd	s0,64(sp)
    80002266:	fc26                	sd	s1,56(sp)
    80002268:	f84a                	sd	s2,48(sp)
    8000226a:	f44e                	sd	s3,40(sp)
    8000226c:	f052                	sd	s4,32(sp)
    8000226e:	ec56                	sd	s5,24(sp)
    80002270:	e85a                	sd	s6,16(sp)
    80002272:	e45e                	sd	s7,8(sp)
    80002274:	0880                	addi	s0,sp,80
    80002276:	8baa                	mv	s7,a0
  struct proc *p = myproc();
    80002278:	ea8ff0ef          	jal	80001920 <myproc>
    8000227c:	892a                	mv	s2,a0
  acquire(&wait_lock);
    8000227e:	0000f517          	auipc	a0,0xf
    80002282:	97a50513          	addi	a0,a0,-1670 # 80010bf8 <wait_lock>
    80002286:	9b9fe0ef          	jal	80000c3e <acquire>
        if (pp->state == ZOMBIE) {
    8000228a:	4a15                	li	s4,5
        havekids = 1;
    8000228c:	4a85                	li	s5,1
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    8000228e:	00015997          	auipc	s3,0x15
    80002292:	d9a98993          	addi	s3,s3,-614 # 80017028 <tickslock>
    release(&wait_lock);
    80002296:	0000fb17          	auipc	s6,0xf
    8000229a:	962b0b13          	addi	s6,s6,-1694 # 80010bf8 <wait_lock>
    8000229e:	a07d                	j	8000234c <kwait+0xec>
          pid = pp->pid;
    800022a0:	0304a983          	lw	s3,48(s1)
          if (addr != 0 &&
    800022a4:	000b8e63          	beqz	s7,800022c0 <kwait+0x60>
              copyout(p->pagetable, p->sz, addr, (char *)&pp->xstate,
    800022a8:	4711                	li	a4,4
    800022aa:	02c48693          	addi	a3,s1,44
    800022ae:	865e                	mv	a2,s7
    800022b0:	04893583          	ld	a1,72(s2)
    800022b4:	05093503          	ld	a0,80(s2)
    800022b8:	abaff0ef          	jal	80001572 <copyout>
          if (addr != 0 &&
    800022bc:	02054c63          	bltz	a0,800022f4 <kwait+0x94>
          pp->parent = 0;
    800022c0:	0204bc23          	sd	zero,56(s1)
          freeproc(pp);
    800022c4:	8526                	mv	a0,s1
    800022c6:	829ff0ef          	jal	80001aee <freeproc>
          release(&pp->lock);
    800022ca:	8526                	mv	a0,s1
    800022cc:	9f7fe0ef          	jal	80000cc2 <release>
          release(&wait_lock);
    800022d0:	0000f517          	auipc	a0,0xf
    800022d4:	92850513          	addi	a0,a0,-1752 # 80010bf8 <wait_lock>
    800022d8:	9ebfe0ef          	jal	80000cc2 <release>
}
    800022dc:	854e                	mv	a0,s3
    800022de:	60a6                	ld	ra,72(sp)
    800022e0:	6406                	ld	s0,64(sp)
    800022e2:	74e2                	ld	s1,56(sp)
    800022e4:	7942                	ld	s2,48(sp)
    800022e6:	79a2                	ld	s3,40(sp)
    800022e8:	7a02                	ld	s4,32(sp)
    800022ea:	6ae2                	ld	s5,24(sp)
    800022ec:	6b42                	ld	s6,16(sp)
    800022ee:	6ba2                	ld	s7,8(sp)
    800022f0:	6161                	addi	sp,sp,80
    800022f2:	8082                	ret
            release(&pp->lock);
    800022f4:	8526                	mv	a0,s1
    800022f6:	9cdfe0ef          	jal	80000cc2 <release>
            release(&wait_lock);
    800022fa:	0000f517          	auipc	a0,0xf
    800022fe:	8fe50513          	addi	a0,a0,-1794 # 80010bf8 <wait_lock>
    80002302:	9c1fe0ef          	jal	80000cc2 <release>
            return -1;
    80002306:	a8b9                	j	80002364 <kwait+0x104>
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    80002308:	18048493          	addi	s1,s1,384
    8000230c:	03348063          	beq	s1,s3,8000232c <kwait+0xcc>
      if (pp->parent == p) {
    80002310:	7c9c                	ld	a5,56(s1)
    80002312:	ff279be3          	bne	a5,s2,80002308 <kwait+0xa8>
        acquire(&pp->lock);
    80002316:	8526                	mv	a0,s1
    80002318:	927fe0ef          	jal	80000c3e <acquire>
        if (pp->state == ZOMBIE) {
    8000231c:	4c9c                	lw	a5,24(s1)
    8000231e:	f94781e3          	beq	a5,s4,800022a0 <kwait+0x40>
        release(&pp->lock);
    80002322:	8526                	mv	a0,s1
    80002324:	99ffe0ef          	jal	80000cc2 <release>
        havekids = 1;
    80002328:	8756                	mv	a4,s5
    8000232a:	bff9                	j	80002308 <kwait+0xa8>
    if (!havekids || killed(p)) {
    8000232c:	c715                	beqz	a4,80002358 <kwait+0xf8>
    8000232e:	854a                	mv	a0,s2
    80002330:	f07ff0ef          	jal	80002236 <killed>
    80002334:	e115                	bnez	a0,80002358 <kwait+0xf8>
    sleep_prepare(p); //DOC: wait-sleep
    80002336:	854a                	mv	a0,s2
    80002338:	ca5ff0ef          	jal	80001fdc <sleep_prepare>
    release(&wait_lock);
    8000233c:	855a                	mv	a0,s6
    8000233e:	985fe0ef          	jal	80000cc2 <release>
    sleep();
    80002342:	cd7ff0ef          	jal	80002018 <sleep>
    acquire(&wait_lock);
    80002346:	855a                	mv	a0,s6
    80002348:	8f7fe0ef          	jal	80000c3e <acquire>
    havekids = 0;
    8000234c:	4701                	li	a4,0
    for (pp = proc; pp < &proc[NPROC]; pp++) {
    8000234e:	0000f497          	auipc	s1,0xf
    80002352:	cda48493          	addi	s1,s1,-806 # 80011028 <proc>
    80002356:	bf6d                	j	80002310 <kwait+0xb0>
      release(&wait_lock);
    80002358:	0000f517          	auipc	a0,0xf
    8000235c:	8a050513          	addi	a0,a0,-1888 # 80010bf8 <wait_lock>
    80002360:	963fe0ef          	jal	80000cc2 <release>
            return -1;
    80002364:	59fd                	li	s3,-1
    80002366:	bf9d                	j	800022dc <kwait+0x7c>

0000000080002368 <either_copyout>:
// Copy to either a user address, or kernel address,
// depending on usr_dst.
// Returns 0 on success, -1 on error.
int
either_copyout(int user_dst, uint64 dst, void *src, uint64 len)
{
    80002368:	7179                	addi	sp,sp,-48
    8000236a:	f406                	sd	ra,40(sp)
    8000236c:	f022                	sd	s0,32(sp)
    8000236e:	ec26                	sd	s1,24(sp)
    80002370:	e84a                	sd	s2,16(sp)
    80002372:	e44e                	sd	s3,8(sp)
    80002374:	e052                	sd	s4,0(sp)
    80002376:	1800                	addi	s0,sp,48
    80002378:	84aa                	mv	s1,a0
    8000237a:	8a2e                	mv	s4,a1
    8000237c:	89b2                	mv	s3,a2
    8000237e:	8936                	mv	s2,a3
  struct proc *p = myproc();
    80002380:	da0ff0ef          	jal	80001920 <myproc>
  if (user_dst) {
    80002384:	c085                	beqz	s1,800023a4 <either_copyout+0x3c>
    return copyout(p->pagetable, p->sz, dst, src, len);
    80002386:	874a                	mv	a4,s2
    80002388:	86ce                	mv	a3,s3
    8000238a:	8652                	mv	a2,s4
    8000238c:	652c                	ld	a1,72(a0)
    8000238e:	6928                	ld	a0,80(a0)
    80002390:	9e2ff0ef          	jal	80001572 <copyout>
  } else {
    memmove((char *)dst, src, len);
    return 0;
  }
}
    80002394:	70a2                	ld	ra,40(sp)
    80002396:	7402                	ld	s0,32(sp)
    80002398:	64e2                	ld	s1,24(sp)
    8000239a:	6942                	ld	s2,16(sp)
    8000239c:	69a2                	ld	s3,8(sp)
    8000239e:	6a02                	ld	s4,0(sp)
    800023a0:	6145                	addi	sp,sp,48
    800023a2:	8082                	ret
    memmove((char *)dst, src, len);
    800023a4:	0009061b          	sext.w	a2,s2
    800023a8:	85ce                	mv	a1,s3
    800023aa:	8552                	mv	a0,s4
    800023ac:	9abfe0ef          	jal	80000d56 <memmove>
    return 0;
    800023b0:	8526                	mv	a0,s1
    800023b2:	b7cd                	j	80002394 <either_copyout+0x2c>

00000000800023b4 <either_copyin>:
// Copy from either a user address, or kernel address,
// depending on usr_src.
// Returns 0 on success, -1 on error.
int
either_copyin(void *dst, int user_src, uint64 src, uint64 len)
{
    800023b4:	7179                	addi	sp,sp,-48
    800023b6:	f406                	sd	ra,40(sp)
    800023b8:	f022                	sd	s0,32(sp)
    800023ba:	ec26                	sd	s1,24(sp)
    800023bc:	e84a                	sd	s2,16(sp)
    800023be:	e44e                	sd	s3,8(sp)
    800023c0:	e052                	sd	s4,0(sp)
    800023c2:	1800                	addi	s0,sp,48
    800023c4:	8a2a                	mv	s4,a0
    800023c6:	84ae                	mv	s1,a1
    800023c8:	89b2                	mv	s3,a2
    800023ca:	8936                	mv	s2,a3
  struct proc *p = myproc();
    800023cc:	d54ff0ef          	jal	80001920 <myproc>
  if (user_src) {
    800023d0:	c085                	beqz	s1,800023f0 <either_copyin+0x3c>
    return copyin(p->pagetable, p->sz, dst, src, len);
    800023d2:	874a                	mv	a4,s2
    800023d4:	86ce                	mv	a3,s3
    800023d6:	8652                	mv	a2,s4
    800023d8:	652c                	ld	a1,72(a0)
    800023da:	6928                	ld	a0,80(a0)
    800023dc:	a56ff0ef          	jal	80001632 <copyin>
  } else {
    memmove(dst, (char *)src, len);
    return 0;
  }
}
    800023e0:	70a2                	ld	ra,40(sp)
    800023e2:	7402                	ld	s0,32(sp)
    800023e4:	64e2                	ld	s1,24(sp)
    800023e6:	6942                	ld	s2,16(sp)
    800023e8:	69a2                	ld	s3,8(sp)
    800023ea:	6a02                	ld	s4,0(sp)
    800023ec:	6145                	addi	sp,sp,48
    800023ee:	8082                	ret
    memmove(dst, (char *)src, len);
    800023f0:	0009061b          	sext.w	a2,s2
    800023f4:	85ce                	mv	a1,s3
    800023f6:	8552                	mv	a0,s4
    800023f8:	95ffe0ef          	jal	80000d56 <memmove>
    return 0;
    800023fc:	8526                	mv	a0,s1
    800023fe:	b7cd                	j	800023e0 <either_copyin+0x2c>

0000000080002400 <procdump>:
// Print a process listing to console.  For debugging.
// Runs when user types ^P on console.
// No lock to avoid wedging a stuck machine further.
void
procdump(void)
{
    80002400:	715d                	addi	sp,sp,-80
    80002402:	e486                	sd	ra,72(sp)
    80002404:	e0a2                	sd	s0,64(sp)
    80002406:	fc26                	sd	s1,56(sp)
    80002408:	f84a                	sd	s2,48(sp)
    8000240a:	f44e                	sd	s3,40(sp)
    8000240c:	f052                	sd	s4,32(sp)
    8000240e:	ec56                	sd	s5,24(sp)
    80002410:	e85a                	sd	s6,16(sp)
    80002412:	e45e                	sd	s7,8(sp)
    80002414:	0880                	addi	s0,sp,80
    // clang-format on
  };
  struct proc *p;
  char *state;

  printk("\n");
    80002416:	00006517          	auipc	a0,0x6
    8000241a:	c6250513          	addi	a0,a0,-926 # 80008078 <etext+0x78>
    8000241e:	8f2fe0ef          	jal	80000510 <printk>
  for (p = proc; p < &proc[NPROC]; p++) {
    80002422:	0000f497          	auipc	s1,0xf
    80002426:	d5e48493          	addi	s1,s1,-674 # 80011180 <proc+0x158>
    8000242a:	00015917          	auipc	s2,0x15
    8000242e:	d5690913          	addi	s2,s2,-682 # 80017180 <bcache+0x140>
    if (p->state == UNUSED)
      continue;
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80002432:	4b15                	li	s6,5
      state = states[p->state];
    else
      state = "???";
    80002434:	00006a97          	auipc	s5,0x6
    80002438:	dfca8a93          	addi	s5,s5,-516 # 80008230 <etext+0x230>
    printk("%d %s %s", p->pid, state, p->name);
    8000243c:	00006a17          	auipc	s4,0x6
    80002440:	dfca0a13          	addi	s4,s4,-516 # 80008238 <etext+0x238>
    printk("\n");
    80002444:	00006997          	auipc	s3,0x6
    80002448:	c3498993          	addi	s3,s3,-972 # 80008078 <etext+0x78>
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    8000244c:	00006b97          	auipc	s7,0x6
    80002450:	434b8b93          	addi	s7,s7,1076 # 80008880 <states.0>
    80002454:	a829                	j	8000246e <procdump+0x6e>
    printk("%d %s %s", p->pid, state, p->name);
    80002456:	ed86a583          	lw	a1,-296(a3)
    8000245a:	8552                	mv	a0,s4
    8000245c:	8b4fe0ef          	jal	80000510 <printk>
    printk("\n");
    80002460:	854e                	mv	a0,s3
    80002462:	8aefe0ef          	jal	80000510 <printk>
  for (p = proc; p < &proc[NPROC]; p++) {
    80002466:	18048493          	addi	s1,s1,384
    8000246a:	03248063          	beq	s1,s2,8000248a <procdump+0x8a>
    if (p->state == UNUSED)
    8000246e:	86a6                	mv	a3,s1
    80002470:	ec04a783          	lw	a5,-320(s1)
    80002474:	dbed                	beqz	a5,80002466 <procdump+0x66>
      state = "???";
    80002476:	8656                	mv	a2,s5
    if (p->state >= 0 && p->state < NELEM(states) && states[p->state])
    80002478:	fcfb6fe3          	bltu	s6,a5,80002456 <procdump+0x56>
    8000247c:	02079713          	slli	a4,a5,0x20
    80002480:	01d75793          	srli	a5,a4,0x1d
    80002484:	97de                	add	a5,a5,s7
    80002486:	6390                	ld	a2,0(a5)
      state = states[p->state];
    80002488:	b7f9                	j	80002456 <procdump+0x56>
  }
}
    8000248a:	60a6                	ld	ra,72(sp)
    8000248c:	6406                	ld	s0,64(sp)
    8000248e:	74e2                	ld	s1,56(sp)
    80002490:	7942                	ld	s2,48(sp)
    80002492:	79a2                	ld	s3,40(sp)
    80002494:	7a02                	ld	s4,32(sp)
    80002496:	6ae2                	ld	s5,24(sp)
    80002498:	6b42                	ld	s6,16(sp)
    8000249a:	6ba2                	ld	s7,8(sp)
    8000249c:	6161                	addi	sp,sp,80
    8000249e:	8082                	ret

00000000800024a0 <nproc>:


uint64
nproc(void)
{
    800024a0:	7179                	addi	sp,sp,-48
    800024a2:	f406                	sd	ra,40(sp)
    800024a4:	f022                	sd	s0,32(sp)
    800024a6:	ec26                	sd	s1,24(sp)
    800024a8:	e84a                	sd	s2,16(sp)
    800024aa:	e44e                	sd	s3,8(sp)
    800024ac:	1800                	addi	s0,sp,48
  struct proc *p;
  uint64 count = 0;
    800024ae:	4901                	li	s2,0

  for (p = proc; p < &proc[NPROC]; p++){
    800024b0:	0000f497          	auipc	s1,0xf
    800024b4:	b7848493          	addi	s1,s1,-1160 # 80011028 <proc>
    800024b8:	00015997          	auipc	s3,0x15
    800024bc:	b7098993          	addi	s3,s3,-1168 # 80017028 <tickslock>
    acquire(&p->lock);
    800024c0:	8526                	mv	a0,s1
    800024c2:	f7cfe0ef          	jal	80000c3e <acquire>
    if (p->state != UNUSED)
    800024c6:	4c9c                	lw	a5,24(s1)
      count++;
    800024c8:	00f037b3          	snez	a5,a5
    800024cc:	993e                	add	s2,s2,a5
    release(&p->lock);
    800024ce:	8526                	mv	a0,s1
    800024d0:	ff2fe0ef          	jal	80000cc2 <release>
  for (p = proc; p < &proc[NPROC]; p++){
    800024d4:	18048493          	addi	s1,s1,384
    800024d8:	ff3494e3          	bne	s1,s3,800024c0 <nproc+0x20>
  }

  return count;
}
    800024dc:	854a                	mv	a0,s2
    800024de:	70a2                	ld	ra,40(sp)
    800024e0:	7402                	ld	s0,32(sp)
    800024e2:	64e2                	ld	s1,24(sp)
    800024e4:	6942                	ld	s2,16(sp)
    800024e6:	69a2                	ld	s3,8(sp)
    800024e8:	6145                	addi	sp,sp,48
    800024ea:	8082                	ret

00000000800024ec <proc_getprocs>:


int
proc_getprocs(uint64 addr, int max)
{
    800024ec:	7135                	addi	sp,sp,-160
    800024ee:	ed06                	sd	ra,152(sp)
    800024f0:	e922                	sd	s0,144(sp)
    800024f2:	e14a                	sd	s2,128(sp)
    800024f4:	fcce                	sd	s3,120(sp)
    800024f6:	f0da                	sd	s6,96(sp)
    800024f8:	1100                	addi	s0,sp,160
    800024fa:	89aa                	mv	s3,a0
    800024fc:	8b2e                	mv	s6,a1
  struct proc *p;
  struct uproc info;
  int count = 0;
  uint64 dst;
  struct proc *current = myproc();
    800024fe:	c22ff0ef          	jal	80001920 <myproc>

  if (max < 0)
    80002502:	040b4863          	bltz	s6,80002552 <proc_getprocs+0x66>
    80002506:	e526                	sd	s1,136(sp)
    80002508:	f8d2                	sd	s4,112(sp)
    8000250a:	f4d6                	sd	s5,104(sp)
    8000250c:	ecde                	sd	s7,88(sp)
    8000250e:	e8e2                	sd	s8,80(sp)
    80002510:	e4e6                	sd	s9,72(sp)
    80002512:	e0ea                	sd	s10,64(sp)
    80002514:	fc6e                	sd	s11,56(sp)
    80002516:	8aaa                	mv	s5,a0
    80002518:	4901                	li	s2,0
    8000251a:	0000f497          	auipc	s1,0xf
    8000251e:	b0e48493          	addi	s1,s1,-1266 # 80011028 <proc>
    return -1;

  dst = addr;

  for (p = proc; p < &proc[NPROC] && count < max; p++){
    acquire(&wait_lock);
    80002522:	0000ea17          	auipc	s4,0xe
    80002526:	6d6a0a13          	addi	s4,s4,1750 # 80010bf8 <wait_lock>
    if (p->state != UNUSED){
      info.pid = p->pid;
      info.ppid = p->parent ? p->parent->pid : 0;
      info.state = p->state;
      info.sz = p->sz;
      safestrcpy(info.name, p->name, sizeof(info.name));
    8000252a:	f6840d93          	addi	s11,s0,-152
    8000252e:	f8040d13          	addi	s10,s0,-128
    80002532:	4cc1                	li	s9,16
      release(&p->lock);
      release(&wait_lock);

      if (copyout(current->pagetable, current->sz, dst,
    80002534:	02800c13          	li	s8,40
  for (p = proc; p < &proc[NPROC] && count < max; p++){
    80002538:	00015b97          	auipc	s7,0x15
    8000253c:	af0b8b93          	addi	s7,s7,-1296 # 80017028 <tickslock>
    80002540:	a085                	j	800025a0 <proc_getprocs+0xb4>
    80002542:	64aa                	ld	s1,136(sp)
    80002544:	7a46                	ld	s4,112(sp)
    80002546:	7aa6                	ld	s5,104(sp)
    80002548:	6be6                	ld	s7,88(sp)
    8000254a:	6c46                	ld	s8,80(sp)
    8000254c:	6ca6                	ld	s9,72(sp)
    8000254e:	6d06                	ld	s10,64(sp)
    80002550:	7de2                	ld	s11,56(sp)
    return -1;
    80002552:	597d                	li	s2,-1
    80002554:	a841                	j	800025e4 <proc_getprocs+0xf8>
      info.ppid = p->parent ? p->parent->pid : 0;
    80002556:	f6e42623          	sw	a4,-148(s0)
      info.state = p->state;
    8000255a:	f6f42823          	sw	a5,-144(s0)
      info.sz = p->sz;
    8000255e:	64bc                	ld	a5,72(s1)
    80002560:	f6f43c23          	sd	a5,-136(s0)
      safestrcpy(info.name, p->name, sizeof(info.name));
    80002564:	8666                	mv	a2,s9
    80002566:	15858593          	addi	a1,a1,344
    8000256a:	856a                	mv	a0,s10
    8000256c:	8d9fe0ef          	jal	80000e44 <safestrcpy>
      release(&p->lock);
    80002570:	8526                	mv	a0,s1
    80002572:	f50fe0ef          	jal	80000cc2 <release>
      release(&wait_lock);
    80002576:	8552                	mv	a0,s4
    80002578:	f4afe0ef          	jal	80000cc2 <release>
      if (copyout(current->pagetable, current->sz, dst,
    8000257c:	8762                	mv	a4,s8
    8000257e:	86ee                	mv	a3,s11
    80002580:	864e                	mv	a2,s3
    80002582:	048ab583          	ld	a1,72(s5)
    80002586:	050ab503          	ld	a0,80(s5)
    8000258a:	fe9fe0ef          	jal	80001572 <copyout>
    8000258e:	fa054ae3          	bltz	a0,80002542 <proc_getprocs+0x56>
                 (char *)&info, sizeof(info)) < 0)
        return -1;

      dst += sizeof(info);
    80002592:	02898993          	addi	s3,s3,40
      count++;
    80002596:	2905                	addiw	s2,s2,1
  for (p = proc; p < &proc[NPROC] && count < max; p++){
    80002598:	18048493          	addi	s1,s1,384
    8000259c:	05748c63          	beq	s1,s7,800025f4 <proc_getprocs+0x108>
    800025a0:	03695a63          	bge	s2,s6,800025d4 <proc_getprocs+0xe8>
    acquire(&wait_lock);
    800025a4:	8552                	mv	a0,s4
    800025a6:	e98fe0ef          	jal	80000c3e <acquire>
    acquire(&p->lock);
    800025aa:	8526                	mv	a0,s1
    800025ac:	e92fe0ef          	jal	80000c3e <acquire>
    if (p->state != UNUSED){
    800025b0:	4c9c                	lw	a5,24(s1)
    800025b2:	cb91                	beqz	a5,800025c6 <proc_getprocs+0xda>
    800025b4:	85a6                	mv	a1,s1
      info.pid = p->pid;
    800025b6:	5898                	lw	a4,48(s1)
    800025b8:	f6e42423          	sw	a4,-152(s0)
      info.ppid = p->parent ? p->parent->pid : 0;
    800025bc:	7c94                	ld	a3,56(s1)
    800025be:	4701                	li	a4,0
    800025c0:	dad9                	beqz	a3,80002556 <proc_getprocs+0x6a>
    800025c2:	5a98                	lw	a4,48(a3)
    800025c4:	bf49                	j	80002556 <proc_getprocs+0x6a>
    } else {
      release(&p->lock);
    800025c6:	8526                	mv	a0,s1
    800025c8:	efafe0ef          	jal	80000cc2 <release>
      release(&wait_lock);
    800025cc:	8552                	mv	a0,s4
    800025ce:	ef4fe0ef          	jal	80000cc2 <release>
    800025d2:	b7d9                	j	80002598 <proc_getprocs+0xac>
    800025d4:	64aa                	ld	s1,136(sp)
    800025d6:	7a46                	ld	s4,112(sp)
    800025d8:	7aa6                	ld	s5,104(sp)
    800025da:	6be6                	ld	s7,88(sp)
    800025dc:	6c46                	ld	s8,80(sp)
    800025de:	6ca6                	ld	s9,72(sp)
    800025e0:	6d06                	ld	s10,64(sp)
    800025e2:	7de2                	ld	s11,56(sp)
    }
  }

  return count;
}
    800025e4:	854a                	mv	a0,s2
    800025e6:	60ea                	ld	ra,152(sp)
    800025e8:	644a                	ld	s0,144(sp)
    800025ea:	690a                	ld	s2,128(sp)
    800025ec:	79e6                	ld	s3,120(sp)
    800025ee:	7b06                	ld	s6,96(sp)
    800025f0:	610d                	addi	sp,sp,160
    800025f2:	8082                	ret
    800025f4:	64aa                	ld	s1,136(sp)
    800025f6:	7a46                	ld	s4,112(sp)
    800025f8:	7aa6                	ld	s5,104(sp)
    800025fa:	6be6                	ld	s7,88(sp)
    800025fc:	6c46                	ld	s8,80(sp)
    800025fe:	6ca6                	ld	s9,72(sp)
    80002600:	6d06                	ld	s10,64(sp)
    80002602:	7de2                	ld	s11,56(sp)
    80002604:	b7c5                	j	800025e4 <proc_getprocs+0xf8>

0000000080002606 <proc_getpinfo>:

int
proc_getpinfo(uint64 addr, int max)
{
    80002606:	7175                	addi	sp,sp,-144
    80002608:	e506                	sd	ra,136(sp)
    8000260a:	e122                	sd	s0,128(sp)
    8000260c:	f8ca                	sd	s2,112(sp)
    8000260e:	f4ce                	sd	s3,104(sp)
    80002610:	f0d2                	sd	s4,96(sp)
    80002612:	0900                	addi	s0,sp,144
    80002614:	89aa                	mv	s3,a0
    80002616:	8a2e                	mv	s4,a1
  struct proc *p;
  struct pinfo info;
  int count = 0;
  uint64 dst;
  struct proc *current = myproc();
    80002618:	b08ff0ef          	jal	80001920 <myproc>

  if (max < 0)
    8000261c:	040a4263          	bltz	s4,80002660 <proc_getpinfo+0x5a>
    80002620:	fca6                	sd	s1,120(sp)
    80002622:	ecd6                	sd	s5,88(sp)
    80002624:	e8da                	sd	s6,80(sp)
    80002626:	e4de                	sd	s7,72(sp)
    80002628:	e0e2                	sd	s8,64(sp)
    8000262a:	fc66                	sd	s9,56(sp)
    8000262c:	f86a                	sd	s10,48(sp)
    8000262e:	8aaa                	mv	s5,a0
    80002630:	4901                	li	s2,0
    80002632:	0000f497          	auipc	s1,0xf
    80002636:	9f648493          	addi	s1,s1,-1546 # 80011028 <proc>
      info.state = p->state;
      info.level = p->level;
      info.runticks = p->runticks;
      info.nsched = p->nsched;
      info.ctime = p->ctime;
      safestrcpy(info.name, p->name, sizeof(info.name));
    8000263a:	f7840d13          	addi	s10,s0,-136
    8000263e:	f9040c93          	addi	s9,s0,-112
    80002642:	4c41                	li	s8,16

      release(&p->lock);

      if (copyout(current->pagetable, current->sz, dst,
    80002644:	02800b93          	li	s7,40
  for (p = proc; p < &proc[NPROC] && count < max; p++) {
    80002648:	00015b17          	auipc	s6,0x15
    8000264c:	9e0b0b13          	addi	s6,s6,-1568 # 80017028 <tickslock>
    80002650:	a00d                	j	80002672 <proc_getpinfo+0x6c>
    80002652:	74e6                	ld	s1,120(sp)
    80002654:	6ae6                	ld	s5,88(sp)
    80002656:	6b46                	ld	s6,80(sp)
    80002658:	6ba6                	ld	s7,72(sp)
    8000265a:	6c06                	ld	s8,64(sp)
    8000265c:	7ce2                	ld	s9,56(sp)
    8000265e:	7d42                	ld	s10,48(sp)
    return -1;
    80002660:	597d                	li	s2,-1
    80002662:	a059                	j	800026e8 <proc_getpinfo+0xe2>
        return -1;

      dst += sizeof(info);
      count++;
    } else {
      release(&p->lock);
    80002664:	8526                	mv	a0,s1
    80002666:	e5cfe0ef          	jal	80000cc2 <release>
  for (p = proc; p < &proc[NPROC] && count < max; p++) {
    8000266a:	18048493          	addi	s1,s1,384
    8000266e:	09648563          	beq	s1,s6,800026f8 <proc_getpinfo+0xf2>
    80002672:	07495463          	bge	s2,s4,800026da <proc_getpinfo+0xd4>
    acquire(&p->lock);
    80002676:	8526                	mv	a0,s1
    80002678:	dc6fe0ef          	jal	80000c3e <acquire>
    if (p->state != UNUSED) {
    8000267c:	4c9c                	lw	a5,24(s1)
    8000267e:	d3fd                	beqz	a5,80002664 <proc_getpinfo+0x5e>
      info.pid = p->pid;
    80002680:	5898                	lw	a4,48(s1)
    80002682:	f6e42c23          	sw	a4,-136(s0)
      info.state = p->state;
    80002686:	f6f42e23          	sw	a5,-132(s0)
      info.level = p->level;
    8000268a:	1784a783          	lw	a5,376(s1)
    8000268e:	f8f42023          	sw	a5,-128(s0)
      info.runticks = p->runticks;
    80002692:	16c4a783          	lw	a5,364(s1)
    80002696:	f8f42223          	sw	a5,-124(s0)
      info.nsched = p->nsched;
    8000269a:	1704a783          	lw	a5,368(s1)
    8000269e:	f8f42423          	sw	a5,-120(s0)
      info.ctime = p->ctime;
    800026a2:	1744a783          	lw	a5,372(s1)
    800026a6:	f8f42623          	sw	a5,-116(s0)
      safestrcpy(info.name, p->name, sizeof(info.name));
    800026aa:	8662                	mv	a2,s8
    800026ac:	15848593          	addi	a1,s1,344
    800026b0:	8566                	mv	a0,s9
    800026b2:	f92fe0ef          	jal	80000e44 <safestrcpy>
      release(&p->lock);
    800026b6:	8526                	mv	a0,s1
    800026b8:	e0afe0ef          	jal	80000cc2 <release>
      if (copyout(current->pagetable, current->sz, dst,
    800026bc:	875e                	mv	a4,s7
    800026be:	86ea                	mv	a3,s10
    800026c0:	864e                	mv	a2,s3
    800026c2:	048ab583          	ld	a1,72(s5)
    800026c6:	050ab503          	ld	a0,80(s5)
    800026ca:	ea9fe0ef          	jal	80001572 <copyout>
    800026ce:	f80542e3          	bltz	a0,80002652 <proc_getpinfo+0x4c>
      dst += sizeof(info);
    800026d2:	02898993          	addi	s3,s3,40
      count++;
    800026d6:	2905                	addiw	s2,s2,1
    800026d8:	bf49                	j	8000266a <proc_getpinfo+0x64>
    800026da:	74e6                	ld	s1,120(sp)
    800026dc:	6ae6                	ld	s5,88(sp)
    800026de:	6b46                	ld	s6,80(sp)
    800026e0:	6ba6                	ld	s7,72(sp)
    800026e2:	6c06                	ld	s8,64(sp)
    800026e4:	7ce2                	ld	s9,56(sp)
    800026e6:	7d42                	ld	s10,48(sp)
    }
  }

  return count;
}
    800026e8:	854a                	mv	a0,s2
    800026ea:	60aa                	ld	ra,136(sp)
    800026ec:	640a                	ld	s0,128(sp)
    800026ee:	7946                	ld	s2,112(sp)
    800026f0:	79a6                	ld	s3,104(sp)
    800026f2:	7a06                	ld	s4,96(sp)
    800026f4:	6149                	addi	sp,sp,144
    800026f6:	8082                	ret
    800026f8:	74e6                	ld	s1,120(sp)
    800026fa:	6ae6                	ld	s5,88(sp)
    800026fc:	6b46                	ld	s6,80(sp)
    800026fe:	6ba6                	ld	s7,72(sp)
    80002700:	6c06                	ld	s8,64(sp)
    80002702:	7ce2                	ld	s9,56(sp)
    80002704:	7d42                	ld	s10,48(sp)
    80002706:	b7cd                	j	800026e8 <proc_getpinfo+0xe2>

0000000080002708 <priority_boost>:

void
priority_boost(void)
{
    80002708:	1101                	addi	sp,sp,-32
    8000270a:	ec06                	sd	ra,24(sp)
    8000270c:	e822                	sd	s0,16(sp)
    8000270e:	e426                	sd	s1,8(sp)
    80002710:	e04a                	sd	s2,0(sp)
    80002712:	1000                	addi	s0,sp,32
  struct proc *p;

  for (p = proc; p < &proc[NPROC]; p++) {
    80002714:	0000f497          	auipc	s1,0xf
    80002718:	91448493          	addi	s1,s1,-1772 # 80011028 <proc>
    8000271c:	00015917          	auipc	s2,0x15
    80002720:	90c90913          	addi	s2,s2,-1780 # 80017028 <tickslock>
    80002724:	a801                	j	80002734 <priority_boost+0x2c>
    if (p->state != UNUSED) {
      p->level = 0;
      p->ticks_in_level = 0;
    }

    release(&p->lock);
    80002726:	8526                	mv	a0,s1
    80002728:	d9afe0ef          	jal	80000cc2 <release>
  for (p = proc; p < &proc[NPROC]; p++) {
    8000272c:	18048493          	addi	s1,s1,384
    80002730:	01248c63          	beq	s1,s2,80002748 <priority_boost+0x40>
    acquire(&p->lock);
    80002734:	8526                	mv	a0,s1
    80002736:	d08fe0ef          	jal	80000c3e <acquire>
    if (p->state != UNUSED) {
    8000273a:	4c9c                	lw	a5,24(s1)
    8000273c:	d7ed                	beqz	a5,80002726 <priority_boost+0x1e>
      p->level = 0;
    8000273e:	1604ac23          	sw	zero,376(s1)
      p->ticks_in_level = 0;
    80002742:	1604ae23          	sw	zero,380(s1)
    80002746:	b7c5                	j	80002726 <priority_boost+0x1e>
  }
}
    80002748:	60e2                	ld	ra,24(sp)
    8000274a:	6442                	ld	s0,16(sp)
    8000274c:	64a2                	ld	s1,8(sp)
    8000274e:	6902                	ld	s2,0(sp)
    80002750:	6105                	addi	sp,sp,32
    80002752:	8082                	ret

0000000080002754 <mlfq_tick>:

int mlfq_tick(struct proc *p)
{
    80002754:	7139                	addi	sp,sp,-64
    80002756:	fc06                	sd	ra,56(sp)
    80002758:	f822                	sd	s0,48(sp)
    8000275a:	f426                	sd	s1,40(sp)
    8000275c:	e852                	sd	s4,16(sp)
    8000275e:	0080                	addi	s0,sp,64
    80002760:	84aa                	mv	s1,a0
  struct proc *q;
  int level;
  int should_yield = 0;

  // Charge this timer tick to the process
  acquire(&p->lock);
    80002762:	cdcfe0ef          	jal	80000c3e <acquire>

  p->runticks++;
    80002766:	16c4a783          	lw	a5,364(s1)
    8000276a:	2785                	addiw	a5,a5,1
    8000276c:	16f4a623          	sw	a5,364(s1)
  p->ticks_in_level++;
    80002770:	17c4a783          	lw	a5,380(s1)
    80002774:	2785                	addiw	a5,a5,1
    80002776:	16f4ae23          	sw	a5,380(s1)

  // Check whether the process used its time slice
  if (p->ticks_in_level >= (1 << p->level)) {
    8000277a:	1784aa03          	lw	s4,376(s1)
    8000277e:	4705                	li	a4,1
    80002780:	0147173b          	sllw	a4,a4,s4
    80002784:	02e7c863          	blt	a5,a4,800027b4 <mlfq_tick+0x60>
    if (p->level < 3)
    80002788:	4789                	li	a5,2
    8000278a:	0147c563          	blt	a5,s4,80002794 <mlfq_tick+0x40>
      p->level++;
    8000278e:	2a05                	addiw	s4,s4,1
    80002790:	1744ac23          	sw	s4,376(s1)
    
    p->ticks_in_level = 0;
    80002794:	1604ae23          	sw	zero,380(s1)
    should_yield = 1;
  }

  level = p->level;

  release(&p->lock);
    80002798:	8526                	mv	a0,s1
    8000279a:	d28fe0ef          	jal	80000cc2 <release>

  // A process that used its slice must yield
  if (should_yield)
    8000279e:	a021                	j	800027a6 <mlfq_tick+0x52>
    800027a0:	7902                	ld	s2,32(sp)
    800027a2:	69e2                	ld	s3,24(sp)
    800027a4:	6aa2                	ld	s5,8(sp)
    return 1;
    800027a6:	4505                	li	a0,1
    if (should_yield)
      return 1;
  }

  return 0;
}
    800027a8:	70e2                	ld	ra,56(sp)
    800027aa:	7442                	ld	s0,48(sp)
    800027ac:	74a2                	ld	s1,40(sp)
    800027ae:	6a42                	ld	s4,16(sp)
    800027b0:	6121                	addi	sp,sp,64
    800027b2:	8082                	ret
    800027b4:	f04a                	sd	s2,32(sp)
    800027b6:	ec4e                	sd	s3,24(sp)
    800027b8:	e456                	sd	s5,8(sp)
  release(&p->lock);
    800027ba:	8526                	mv	a0,s1
    800027bc:	d06fe0ef          	jal	80000cc2 <release>
  for (q = proc; q < &proc[NPROC]; q++) {
    800027c0:	0000f497          	auipc	s1,0xf
    800027c4:	86848493          	addi	s1,s1,-1944 # 80011028 <proc>
    if (q->state == RUNNABLE && q->level < level)
    800027c8:	490d                	li	s2,3
  for (q = proc; q < &proc[NPROC]; q++) {
    800027ca:	00015997          	auipc	s3,0x15
    800027ce:	85e98993          	addi	s3,s3,-1954 # 80017028 <tickslock>
    800027d2:	a821                	j	800027ea <mlfq_tick+0x96>
    if (q->state == RUNNABLE && q->level < level)
    800027d4:	1784aa83          	lw	s5,376(s1)
    release(&q->lock);
    800027d8:	8526                	mv	a0,s1
    800027da:	ce8fe0ef          	jal	80000cc2 <release>
    if (should_yield)
    800027de:	fd4ac1e3          	blt	s5,s4,800027a0 <mlfq_tick+0x4c>
  for (q = proc; q < &proc[NPROC]; q++) {
    800027e2:	18048493          	addi	s1,s1,384
    800027e6:	01348c63          	beq	s1,s3,800027fe <mlfq_tick+0xaa>
    acquire(&q->lock);
    800027ea:	8526                	mv	a0,s1
    800027ec:	c52fe0ef          	jal	80000c3e <acquire>
    if (q->state == RUNNABLE && q->level < level)
    800027f0:	4c9c                	lw	a5,24(s1)
    800027f2:	ff2781e3          	beq	a5,s2,800027d4 <mlfq_tick+0x80>
    release(&q->lock);
    800027f6:	8526                	mv	a0,s1
    800027f8:	ccafe0ef          	jal	80000cc2 <release>
    if (should_yield)
    800027fc:	b7dd                	j	800027e2 <mlfq_tick+0x8e>
  return 0;
    800027fe:	4501                	li	a0,0
    80002800:	7902                	ld	s2,32(sp)
    80002802:	69e2                	ld	s3,24(sp)
    80002804:	6aa2                	ld	s5,8(sp)
    80002806:	b74d                	j	800027a8 <mlfq_tick+0x54>

0000000080002808 <swtch>:
# Save current registers in old. Load from new.	


.globl swtch
swtch:
        sd ra, 0(a0)
    80002808:	00153023          	sd	ra,0(a0)
        sd sp, 8(a0)
    8000280c:	00253423          	sd	sp,8(a0)
        sd s0, 16(a0)
    80002810:	e900                	sd	s0,16(a0)
        sd s1, 24(a0)
    80002812:	ed04                	sd	s1,24(a0)
        sd s2, 32(a0)
    80002814:	03253023          	sd	s2,32(a0)
        sd s3, 40(a0)
    80002818:	03353423          	sd	s3,40(a0)
        sd s4, 48(a0)
    8000281c:	03453823          	sd	s4,48(a0)
        sd s5, 56(a0)
    80002820:	03553c23          	sd	s5,56(a0)
        sd s6, 64(a0)
    80002824:	05653023          	sd	s6,64(a0)
        sd s7, 72(a0)
    80002828:	05753423          	sd	s7,72(a0)
        sd s8, 80(a0)
    8000282c:	05853823          	sd	s8,80(a0)
        sd s9, 88(a0)
    80002830:	05953c23          	sd	s9,88(a0)
        sd s10, 96(a0)
    80002834:	07a53023          	sd	s10,96(a0)
        sd s11, 104(a0)
    80002838:	07b53423          	sd	s11,104(a0)

        ld ra, 0(a1)
    8000283c:	0005b083          	ld	ra,0(a1)
        ld sp, 8(a1)
    80002840:	0085b103          	ld	sp,8(a1)
        ld s0, 16(a1)
    80002844:	6980                	ld	s0,16(a1)
        ld s1, 24(a1)
    80002846:	6d84                	ld	s1,24(a1)
        ld s2, 32(a1)
    80002848:	0205b903          	ld	s2,32(a1)
        ld s3, 40(a1)
    8000284c:	0285b983          	ld	s3,40(a1)
        ld s4, 48(a1)
    80002850:	0305ba03          	ld	s4,48(a1)
        ld s5, 56(a1)
    80002854:	0385ba83          	ld	s5,56(a1)
        ld s6, 64(a1)
    80002858:	0405bb03          	ld	s6,64(a1)
        ld s7, 72(a1)
    8000285c:	0485bb83          	ld	s7,72(a1)
        ld s8, 80(a1)
    80002860:	0505bc03          	ld	s8,80(a1)
        ld s9, 88(a1)
    80002864:	0585bc83          	ld	s9,88(a1)
        ld s10, 96(a1)
    80002868:	0605bd03          	ld	s10,96(a1)
        ld s11, 104(a1)
    8000286c:	0685bd83          	ld	s11,104(a1)
        
        ret
    80002870:	8082                	ret

0000000080002872 <trapinit>:

extern int devintr();

void
trapinit(void)
{
    80002872:	1141                	addi	sp,sp,-16
    80002874:	e406                	sd	ra,8(sp)
    80002876:	e022                	sd	s0,0(sp)
    80002878:	0800                	addi	s0,sp,16
  initlock(&tickslock, "time");
    8000287a:	00006597          	auipc	a1,0x6
    8000287e:	9fe58593          	addi	a1,a1,-1538 # 80008278 <etext+0x278>
    80002882:	00014517          	auipc	a0,0x14
    80002886:	7a650513          	addi	a0,a0,1958 # 80017028 <tickslock>
    8000288a:	b34fe0ef          	jal	80000bbe <initlock>
}
    8000288e:	60a2                	ld	ra,8(sp)
    80002890:	6402                	ld	s0,0(sp)
    80002892:	0141                	addi	sp,sp,16
    80002894:	8082                	ret

0000000080002896 <trapinithart>:

// set up to take exceptions and traps while in the kernel.
void
trapinithart(void)
{
    80002896:	1141                	addi	sp,sp,-16
    80002898:	e406                	sd	ra,8(sp)
    8000289a:	e022                	sd	s0,0(sp)
    8000289c:	0800                	addi	s0,sp,16
  asm volatile("csrw stvec, %0" : : "r"(x));
    8000289e:	00003797          	auipc	a5,0x3
    800028a2:	37278793          	addi	a5,a5,882 # 80005c10 <kernelvec>
    800028a6:	10579073          	csrw	stvec,a5
  w_stvec((uint64)kernelvec);
}
    800028aa:	60a2                	ld	ra,8(sp)
    800028ac:	6402                	ld	s0,0(sp)
    800028ae:	0141                	addi	sp,sp,16
    800028b0:	8082                	ret

00000000800028b2 <prepare_return>:
//
// set up trapframe and control registers for a return to user space
//
void
prepare_return(void)
{
    800028b2:	1141                	addi	sp,sp,-16
    800028b4:	e406                	sd	ra,8(sp)
    800028b6:	e022                	sd	s0,0(sp)
    800028b8:	0800                	addi	s0,sp,16
  struct proc *p = myproc();
    800028ba:	866ff0ef          	jal	80001920 <myproc>
  __asm__ __volatile__("csrc sstatus, %0" ::"rK"(x) : "memory");
    800028be:	10017073          	csrci	sstatus,2
  // kerneltrap() to usertrap(). because a trap from kernel
  // code to usertrap would be a disaster, turn off interrupts.
  intr_off();

  // send syscalls, interrupts, and exceptions to uservec in trampoline.S
  uint64 trampoline_uservec = TRAMPOLINE + (uservec - trampoline);
    800028c2:	04000737          	lui	a4,0x4000
    800028c6:	177d                	addi	a4,a4,-1 # 3ffffff <_entry-0x7c000001>
    800028c8:	0732                	slli	a4,a4,0xc
    800028ca:	00004797          	auipc	a5,0x4
    800028ce:	73678793          	addi	a5,a5,1846 # 80007000 <_trampoline>
    800028d2:	00004697          	auipc	a3,0x4
    800028d6:	72e68693          	addi	a3,a3,1838 # 80007000 <_trampoline>
    800028da:	8f95                	sub	a5,a5,a3
    800028dc:	97ba                	add	a5,a5,a4
  asm volatile("csrw stvec, %0" : : "r"(x));
    800028de:	10579073          	csrw	stvec,a5
  w_stvec(trampoline_uservec);

  // set up trapframe values that uservec will need when
  // the process next traps into the kernel.
  p->trapframe->kernel_satp = r_satp();         // kernel page table
    800028e2:	6d3c                	ld	a5,88(a0)
  asm volatile("csrr %0, satp" : "=r"(x));
    800028e4:	18002773          	csrr	a4,satp
    800028e8:	e398                	sd	a4,0(a5)
  p->trapframe->kernel_sp = p->kstack + PGSIZE; // process's kernel stack
    800028ea:	6d38                	ld	a4,88(a0)
    800028ec:	613c                	ld	a5,64(a0)
    800028ee:	6685                	lui	a3,0x1
    800028f0:	97b6                	add	a5,a5,a3
    800028f2:	e71c                	sd	a5,8(a4)
  p->trapframe->kernel_trap = (uint64)usertrap;
    800028f4:	6d3c                	ld	a5,88(a0)
    800028f6:	00000717          	auipc	a4,0x0
    800028fa:	10670713          	addi	a4,a4,262 # 800029fc <usertrap>
    800028fe:	eb98                	sd	a4,16(a5)
  p->trapframe->kernel_hartid = r_tp(); // hartid for cpuid()
    80002900:	6d3c                	ld	a5,88(a0)
  asm volatile("mv %0, tp" : "=r"(x));
    80002902:	8712                	mv	a4,tp
    80002904:	f398                	sd	a4,32(a5)
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80002906:	100027f3          	csrr	a5,sstatus
  // set up the registers that trampoline.S's sret will use
  // to get to user space.

  // set S Previous Privilege mode to User.
  unsigned long x = r_sstatus();
  x &= ~SSTATUS_SPP; // clear SPP to 0 for user mode
    8000290a:	eff7f793          	andi	a5,a5,-257
  x |= SSTATUS_SPIE; // enable interrupts in user mode
    8000290e:	0207e793          	ori	a5,a5,32
  asm volatile("csrw sstatus, %0" : : "r"(x));
    80002912:	10079073          	csrw	sstatus,a5
  w_sstatus(x);

  // set S Exception Program Counter to the saved user pc.
  w_sepc(p->trapframe->epc);
    80002916:	6d3c                	ld	a5,88(a0)
  asm volatile("csrw sepc, %0" : : "r"(x));
    80002918:	6f9c                	ld	a5,24(a5)
    8000291a:	14179073          	csrw	sepc,a5
}
    8000291e:	60a2                	ld	ra,8(sp)
    80002920:	6402                	ld	s0,0(sp)
    80002922:	0141                	addi	sp,sp,16
    80002924:	8082                	ret

0000000080002926 <clockintr>:
  w_sstatus(sstatus);
}

void
clockintr()
{
    80002926:	1141                	addi	sp,sp,-16
    80002928:	e406                	sd	ra,8(sp)
    8000292a:	e022                	sd	s0,0(sp)
    8000292c:	0800                	addi	s0,sp,16
  if (cpuid() == 0) {
    8000292e:	fbffe0ef          	jal	800018ec <cpuid>
    80002932:	cd11                	beqz	a0,8000294e <clockintr+0x28>
  asm volatile("csrr %0, time" : "=r"(x));
    80002934:	c01027f3          	rdtime	a5
  }

  // ask for the next timer interrupt. this also clears
  // the interrupt request. 1000000 is about a tenth
  // of a second.
  w_stimecmp(r_time() + 1000000);
    80002938:	000f4737          	lui	a4,0xf4
    8000293c:	24070713          	addi	a4,a4,576 # f4240 <_entry-0x7ff0bdc0>
    80002940:	97ba                	add	a5,a5,a4
  asm volatile("csrw 0x14d, %0" : : "r"(x));
    80002942:	14d79073          	csrw	stimecmp,a5
}
    80002946:	60a2                	ld	ra,8(sp)
    80002948:	6402                	ld	s0,0(sp)
    8000294a:	0141                	addi	sp,sp,16
    8000294c:	8082                	ret
    acquire(&tickslock);
    8000294e:	00014517          	auipc	a0,0x14
    80002952:	6da50513          	addi	a0,a0,1754 # 80017028 <tickslock>
    80002956:	ae8fe0ef          	jal	80000c3e <acquire>
    ticks++;
    8000295a:	00006717          	auipc	a4,0x6
    8000295e:	16670713          	addi	a4,a4,358 # 80008ac0 <ticks>
    80002962:	431c                	lw	a5,0(a4)
    80002964:	2785                	addiw	a5,a5,1
    80002966:	c31c                	sw	a5,0(a4)
    if (ticks % 64 == 0)
    80002968:	03f7f793          	andi	a5,a5,63
    8000296c:	cf91                	beqz	a5,80002988 <clockintr+0x62>
    wakeup(&ticks);
    8000296e:	00006517          	auipc	a0,0x6
    80002972:	15250513          	addi	a0,a0,338 # 80008ac0 <ticks>
    80002976:	ed2ff0ef          	jal	80002048 <wakeup>
    release(&tickslock);
    8000297a:	00014517          	auipc	a0,0x14
    8000297e:	6ae50513          	addi	a0,a0,1710 # 80017028 <tickslock>
    80002982:	b40fe0ef          	jal	80000cc2 <release>
    80002986:	b77d                	j	80002934 <clockintr+0xe>
      priority_boost();
    80002988:	d81ff0ef          	jal	80002708 <priority_boost>
    8000298c:	b7cd                	j	8000296e <clockintr+0x48>

000000008000298e <devintr>:
// returns 2 if timer interrupt,
// 1 if other device,
// 0 if not recognized.
int
devintr()
{
    8000298e:	1101                	addi	sp,sp,-32
    80002990:	ec06                	sd	ra,24(sp)
    80002992:	e822                	sd	s0,16(sp)
    80002994:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, scause" : "=r"(x));
    80002996:	14202773          	csrr	a4,scause
  uint64 scause = r_scause();

  if (scause == 0x8000000000000009L) {
    8000299a:	57fd                	li	a5,-1
    8000299c:	17fe                	slli	a5,a5,0x3f
    8000299e:	07a5                	addi	a5,a5,9
    800029a0:	00f70c63          	beq	a4,a5,800029b8 <devintr+0x2a>
    // now allowed to interrupt again.
    if (irq)
      plic_complete(irq);

    return 1;
  } else if (scause == 0x8000000000000005L) {
    800029a4:	57fd                	li	a5,-1
    800029a6:	17fe                	slli	a5,a5,0x3f
    800029a8:	0795                	addi	a5,a5,5
    // timer interrupt.
    clockintr();
    return 2;
  } else {
    return 0;
    800029aa:	4501                	li	a0,0
  } else if (scause == 0x8000000000000005L) {
    800029ac:	04f70463          	beq	a4,a5,800029f4 <devintr+0x66>
  }
}
    800029b0:	60e2                	ld	ra,24(sp)
    800029b2:	6442                	ld	s0,16(sp)
    800029b4:	6105                	addi	sp,sp,32
    800029b6:	8082                	ret
    800029b8:	e426                	sd	s1,8(sp)
    int irq = plic_claim();
    800029ba:	302030ef          	jal	80005cbc <plic_claim>
    800029be:	84aa                	mv	s1,a0
    if (irq == UART0_IRQ) {
    800029c0:	47a9                	li	a5,10
    800029c2:	02f50363          	beq	a0,a5,800029e8 <devintr+0x5a>
    } else if (irq == VIRTIO0_IRQ) {
    800029c6:	4785                	li	a5,1
    800029c8:	02f50363          	beq	a0,a5,800029ee <devintr+0x60>
    } else if (irq) {
    800029cc:	c919                	beqz	a0,800029e2 <devintr+0x54>
      printk("unexpected interrupt irq=%d\n", irq);
    800029ce:	85aa                	mv	a1,a0
    800029d0:	00006517          	auipc	a0,0x6
    800029d4:	8b050513          	addi	a0,a0,-1872 # 80008280 <etext+0x280>
    800029d8:	b39fd0ef          	jal	80000510 <printk>
      plic_complete(irq);
    800029dc:	8526                	mv	a0,s1
    800029de:	2fe030ef          	jal	80005cdc <plic_complete>
    return 1;
    800029e2:	4505                	li	a0,1
    800029e4:	64a2                	ld	s1,8(sp)
    800029e6:	b7e9                	j	800029b0 <devintr+0x22>
      uartintr();
    800029e8:	ff7fd0ef          	jal	800009de <uartintr>
    if (irq)
    800029ec:	bfc5                	j	800029dc <devintr+0x4e>
      virtio_disk_intr();
    800029ee:	774030ef          	jal	80006162 <virtio_disk_intr>
    if (irq)
    800029f2:	b7ed                	j	800029dc <devintr+0x4e>
    clockintr();
    800029f4:	f33ff0ef          	jal	80002926 <clockintr>
    return 2;
    800029f8:	4509                	li	a0,2
    800029fa:	bf5d                	j	800029b0 <devintr+0x22>

00000000800029fc <usertrap>:
{
    800029fc:	1101                	addi	sp,sp,-32
    800029fe:	ec06                	sd	ra,24(sp)
    80002a00:	e822                	sd	s0,16(sp)
    80002a02:	e426                	sd	s1,8(sp)
    80002a04:	e04a                	sd	s2,0(sp)
    80002a06:	1000                	addi	s0,sp,32
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80002a08:	100027f3          	csrr	a5,sstatus
  if ((r_sstatus() & SSTATUS_SPP) != 0)
    80002a0c:	1007f793          	andi	a5,a5,256
    80002a10:	eba5                	bnez	a5,80002a80 <usertrap+0x84>
  asm volatile("csrw stvec, %0" : : "r"(x));
    80002a12:	00003797          	auipc	a5,0x3
    80002a16:	1fe78793          	addi	a5,a5,510 # 80005c10 <kernelvec>
    80002a1a:	10579073          	csrw	stvec,a5
  struct proc *p = myproc();
    80002a1e:	f03fe0ef          	jal	80001920 <myproc>
    80002a22:	84aa                	mv	s1,a0
  p->trapframe->epc = r_sepc();
    80002a24:	6d3c                	ld	a5,88(a0)
  asm volatile("csrr %0, sepc" : "=r"(x));
    80002a26:	14102773          	csrr	a4,sepc
    80002a2a:	ef98                	sd	a4,24(a5)
  asm volatile("csrr %0, scause" : "=r"(x));
    80002a2c:	14202773          	csrr	a4,scause
  if (r_scause() == 8) {
    80002a30:	47a1                	li	a5,8
    80002a32:	04f70d63          	beq	a4,a5,80002a8c <usertrap+0x90>
  } else if ((which_dev = devintr()) != 0) {
    80002a36:	f59ff0ef          	jal	8000298e <devintr>
    80002a3a:	892a                	mv	s2,a0
    80002a3c:	e54d                	bnez	a0,80002ae6 <usertrap+0xea>
    80002a3e:	14202773          	csrr	a4,scause
  } else if ((r_scause() == 15 || r_scause() == 13) &&
    80002a42:	47bd                	li	a5,15
    80002a44:	08f70463          	beq	a4,a5,80002acc <usertrap+0xd0>
    80002a48:	14202773          	csrr	a4,scause
    80002a4c:	47b5                	li	a5,13
    80002a4e:	06f70f63          	beq	a4,a5,80002acc <usertrap+0xd0>
    80002a52:	142025f3          	csrr	a1,scause
    printk("usertrap(): unexpected scause 0x%lx pid=%d\n", r_scause(), p->pid);
    80002a56:	5890                	lw	a2,48(s1)
    80002a58:	00006517          	auipc	a0,0x6
    80002a5c:	86850513          	addi	a0,a0,-1944 # 800082c0 <etext+0x2c0>
    80002a60:	ab1fd0ef          	jal	80000510 <printk>
  asm volatile("csrr %0, sepc" : "=r"(x));
    80002a64:	141025f3          	csrr	a1,sepc
  asm volatile("csrr %0, stval" : "=r"(x));
    80002a68:	14302673          	csrr	a2,stval
    printk("            sepc=0x%lx stval=0x%lx\n", r_sepc(), r_stval());
    80002a6c:	00006517          	auipc	a0,0x6
    80002a70:	88450513          	addi	a0,a0,-1916 # 800082f0 <etext+0x2f0>
    80002a74:	a9dfd0ef          	jal	80000510 <printk>
    setkilled(p);
    80002a78:	8526                	mv	a0,s1
    80002a7a:	f98ff0ef          	jal	80002212 <setkilled>
    80002a7e:	a015                	j	80002aa2 <usertrap+0xa6>
    panic("usertrap: not from user mode");
    80002a80:	00006517          	auipc	a0,0x6
    80002a84:	82050513          	addi	a0,a0,-2016 # 800082a0 <etext+0x2a0>
    80002a88:	dc1fd0ef          	jal	80000848 <panic>
    if (killed(p))
    80002a8c:	faaff0ef          	jal	80002236 <killed>
    80002a90:	e915                	bnez	a0,80002ac4 <usertrap+0xc8>
    p->trapframe->epc += 4;
    80002a92:	6cb8                	ld	a4,88(s1)
    80002a94:	6f1c                	ld	a5,24(a4)
    80002a96:	0791                	addi	a5,a5,4
    80002a98:	ef1c                	sd	a5,24(a4)
  __asm__ __volatile__("csrs sstatus, %0" ::"rK"(x) : "memory");
    80002a9a:	10016073          	csrsi	sstatus,2
    syscall();
    80002a9e:	25a000ef          	jal	80002cf8 <syscall>
  if (killed(p))
    80002aa2:	8526                	mv	a0,s1
    80002aa4:	f92ff0ef          	jal	80002236 <killed>
    80002aa8:	e521                	bnez	a0,80002af0 <usertrap+0xf4>
  prepare_return();
    80002aaa:	e09ff0ef          	jal	800028b2 <prepare_return>
  uint64 satp = MAKE_SATP(p->pagetable);
    80002aae:	68a8                	ld	a0,80(s1)
    80002ab0:	8131                	srli	a0,a0,0xc
    80002ab2:	57fd                	li	a5,-1
    80002ab4:	17fe                	slli	a5,a5,0x3f
    80002ab6:	8d5d                	or	a0,a0,a5
}
    80002ab8:	60e2                	ld	ra,24(sp)
    80002aba:	6442                	ld	s0,16(sp)
    80002abc:	64a2                	ld	s1,8(sp)
    80002abe:	6902                	ld	s2,0(sp)
    80002ac0:	6105                	addi	sp,sp,32
    80002ac2:	8082                	ret
      kexit(-1);
    80002ac4:	557d                	li	a0,-1
    80002ac6:	e3eff0ef          	jal	80002104 <kexit>
    80002aca:	b7e1                	j	80002a92 <usertrap+0x96>
  asm volatile("csrr %0, stval" : "=r"(x));
    80002acc:	14302673          	csrr	a2,stval
  asm volatile("csrr %0, scause" : "=r"(x));
    80002ad0:	142026f3          	csrr	a3,scause
             vmfault(p->pagetable, p->sz, r_stval(),
    80002ad4:	16cd                	addi	a3,a3,-13 # ff3 <_entry-0x7ffff00d>
    80002ad6:	0016b693          	seqz	a3,a3
    80002ada:	64ac                	ld	a1,72(s1)
    80002adc:	68a8                	ld	a0,80(s1)
    80002ade:	a1dfe0ef          	jal	800014fa <vmfault>
  } else if ((r_scause() == 15 || r_scause() == 13) &&
    80002ae2:	f161                	bnez	a0,80002aa2 <usertrap+0xa6>
    80002ae4:	b7bd                	j	80002a52 <usertrap+0x56>
  if (killed(p))
    80002ae6:	8526                	mv	a0,s1
    80002ae8:	f4eff0ef          	jal	80002236 <killed>
    80002aec:	c511                	beqz	a0,80002af8 <usertrap+0xfc>
    80002aee:	a011                	j	80002af2 <usertrap+0xf6>
    80002af0:	4901                	li	s2,0
    kexit(-1);
    80002af2:	557d                	li	a0,-1
    80002af4:	e10ff0ef          	jal	80002104 <kexit>
  if (which_dev == 2 && mlfq_tick(p))
    80002af8:	4789                	li	a5,2
    80002afa:	faf918e3          	bne	s2,a5,80002aaa <usertrap+0xae>
    80002afe:	8526                	mv	a0,s1
    80002b00:	c55ff0ef          	jal	80002754 <mlfq_tick>
    80002b04:	d15d                	beqz	a0,80002aaa <usertrap+0xae>
    yield();
    80002b06:	caaff0ef          	jal	80001fb0 <yield>
    80002b0a:	b745                	j	80002aaa <usertrap+0xae>

0000000080002b0c <kerneltrap>:
{
    80002b0c:	7179                	addi	sp,sp,-48
    80002b0e:	f406                	sd	ra,40(sp)
    80002b10:	f022                	sd	s0,32(sp)
    80002b12:	ec26                	sd	s1,24(sp)
    80002b14:	e84a                	sd	s2,16(sp)
    80002b16:	e44e                	sd	s3,8(sp)
    80002b18:	e052                	sd	s4,0(sp)
    80002b1a:	1800                	addi	s0,sp,48
  asm volatile("csrr %0, sepc" : "=r"(x));
    80002b1c:	141029f3          	csrr	s3,sepc
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80002b20:	10002973          	csrr	s2,sstatus
  asm volatile("csrr %0, scause" : "=r"(x));
    80002b24:	142027f3          	csrr	a5,scause
    80002b28:	8a3e                	mv	s4,a5
  if ((sstatus & SSTATUS_SPP) == 0)
    80002b2a:	10097793          	andi	a5,s2,256
    80002b2e:	cf95                	beqz	a5,80002b6a <kerneltrap+0x5e>
  asm volatile("csrr %0, sstatus" : "=r"(x));
    80002b30:	100027f3          	csrr	a5,sstatus
  return (x & SSTATUS_SIE) != 0;
    80002b34:	8b89                	andi	a5,a5,2
  if (intr_get() != 0)
    80002b36:	e3a1                	bnez	a5,80002b76 <kerneltrap+0x6a>
  if ((which_dev = devintr()) == 0) {
    80002b38:	e57ff0ef          	jal	8000298e <devintr>
    80002b3c:	84aa                	mv	s1,a0
    80002b3e:	c131                	beqz	a0,80002b82 <kerneltrap+0x76>
  struct proc *p = myproc();
    80002b40:	de1fe0ef          	jal	80001920 <myproc>
  if (which_dev == 2 && p != 0 && mlfq_tick(p))
    80002b44:	14f9                	addi	s1,s1,-2
    80002b46:	0014b493          	seqz	s1,s1
    80002b4a:	00a037b3          	snez	a5,a0
    80002b4e:	8cfd                	and	s1,s1,a5
    80002b50:	e8b1                	bnez	s1,80002ba4 <kerneltrap+0x98>
  asm volatile("csrw sepc, %0" : : "r"(x));
    80002b52:	14199073          	csrw	sepc,s3
  asm volatile("csrw sstatus, %0" : : "r"(x));
    80002b56:	10091073          	csrw	sstatus,s2
}
    80002b5a:	70a2                	ld	ra,40(sp)
    80002b5c:	7402                	ld	s0,32(sp)
    80002b5e:	64e2                	ld	s1,24(sp)
    80002b60:	6942                	ld	s2,16(sp)
    80002b62:	69a2                	ld	s3,8(sp)
    80002b64:	6a02                	ld	s4,0(sp)
    80002b66:	6145                	addi	sp,sp,48
    80002b68:	8082                	ret
    panic("kerneltrap: not from supervisor mode");
    80002b6a:	00005517          	auipc	a0,0x5
    80002b6e:	7ae50513          	addi	a0,a0,1966 # 80008318 <etext+0x318>
    80002b72:	cd7fd0ef          	jal	80000848 <panic>
    panic("kerneltrap: interrupts enabled");
    80002b76:	00005517          	auipc	a0,0x5
    80002b7a:	7ca50513          	addi	a0,a0,1994 # 80008340 <etext+0x340>
    80002b7e:	ccbfd0ef          	jal	80000848 <panic>
  asm volatile("csrr %0, sepc" : "=r"(x));
    80002b82:	14102673          	csrr	a2,sepc
  asm volatile("csrr %0, stval" : "=r"(x));
    80002b86:	143026f3          	csrr	a3,stval
    printk("scause=0x%lx sepc=0x%lx stval=0x%lx\n", scause, r_sepc(),
    80002b8a:	85d2                	mv	a1,s4
    80002b8c:	00005517          	auipc	a0,0x5
    80002b90:	7d450513          	addi	a0,a0,2004 # 80008360 <etext+0x360>
    80002b94:	97dfd0ef          	jal	80000510 <printk>
    panic("kerneltrap");
    80002b98:	00005517          	auipc	a0,0x5
    80002b9c:	7f050513          	addi	a0,a0,2032 # 80008388 <etext+0x388>
    80002ba0:	ca9fd0ef          	jal	80000848 <panic>
  if (which_dev == 2 && p != 0 && mlfq_tick(p))
    80002ba4:	bb1ff0ef          	jal	80002754 <mlfq_tick>
    80002ba8:	d54d                	beqz	a0,80002b52 <kerneltrap+0x46>
    yield();
    80002baa:	c06ff0ef          	jal	80001fb0 <yield>
    80002bae:	b755                	j	80002b52 <kerneltrap+0x46>

0000000080002bb0 <argraw>:
  return strlen(buf);
}

static uint64
argraw(int n)
{
    80002bb0:	1101                	addi	sp,sp,-32
    80002bb2:	ec06                	sd	ra,24(sp)
    80002bb4:	e822                	sd	s0,16(sp)
    80002bb6:	e426                	sd	s1,8(sp)
    80002bb8:	1000                	addi	s0,sp,32
    80002bba:	84aa                	mv	s1,a0
  struct proc *p = myproc();
    80002bbc:	d65fe0ef          	jal	80001920 <myproc>
  switch (n) {
    80002bc0:	4795                	li	a5,5
    80002bc2:	0497e163          	bltu	a5,s1,80002c04 <argraw+0x54>
    80002bc6:	048a                	slli	s1,s1,0x2
    80002bc8:	00006717          	auipc	a4,0x6
    80002bcc:	ce870713          	addi	a4,a4,-792 # 800088b0 <states.0+0x30>
    80002bd0:	94ba                	add	s1,s1,a4
    80002bd2:	409c                	lw	a5,0(s1)
    80002bd4:	97ba                	add	a5,a5,a4
    80002bd6:	8782                	jr	a5
  case 0:
    return p->trapframe->a0;
    80002bd8:	6d3c                	ld	a5,88(a0)
    80002bda:	7ba8                	ld	a0,112(a5)
  case 5:
    return p->trapframe->a5;
  }
  panic("argraw");
  return -1;
}
    80002bdc:	60e2                	ld	ra,24(sp)
    80002bde:	6442                	ld	s0,16(sp)
    80002be0:	64a2                	ld	s1,8(sp)
    80002be2:	6105                	addi	sp,sp,32
    80002be4:	8082                	ret
    return p->trapframe->a1;
    80002be6:	6d3c                	ld	a5,88(a0)
    80002be8:	7fa8                	ld	a0,120(a5)
    80002bea:	bfcd                	j	80002bdc <argraw+0x2c>
    return p->trapframe->a2;
    80002bec:	6d3c                	ld	a5,88(a0)
    80002bee:	63c8                	ld	a0,128(a5)
    80002bf0:	b7f5                	j	80002bdc <argraw+0x2c>
    return p->trapframe->a3;
    80002bf2:	6d3c                	ld	a5,88(a0)
    80002bf4:	67c8                	ld	a0,136(a5)
    80002bf6:	b7dd                	j	80002bdc <argraw+0x2c>
    return p->trapframe->a4;
    80002bf8:	6d3c                	ld	a5,88(a0)
    80002bfa:	6bc8                	ld	a0,144(a5)
    80002bfc:	b7c5                	j	80002bdc <argraw+0x2c>
    return p->trapframe->a5;
    80002bfe:	6d3c                	ld	a5,88(a0)
    80002c00:	6fc8                	ld	a0,152(a5)
    80002c02:	bfe9                	j	80002bdc <argraw+0x2c>
  panic("argraw");
    80002c04:	00005517          	auipc	a0,0x5
    80002c08:	79450513          	addi	a0,a0,1940 # 80008398 <etext+0x398>
    80002c0c:	c3dfd0ef          	jal	80000848 <panic>

0000000080002c10 <fetchaddr>:
{
    80002c10:	1101                	addi	sp,sp,-32
    80002c12:	ec06                	sd	ra,24(sp)
    80002c14:	e822                	sd	s0,16(sp)
    80002c16:	e426                	sd	s1,8(sp)
    80002c18:	e04a                	sd	s2,0(sp)
    80002c1a:	1000                	addi	s0,sp,32
    80002c1c:	84aa                	mv	s1,a0
    80002c1e:	892e                	mv	s2,a1
  struct proc *p = myproc();
    80002c20:	d01fe0ef          	jal	80001920 <myproc>
  if (addr >= p->sz ||
    80002c24:	652c                	ld	a1,72(a0)
    80002c26:	02b4f663          	bgeu	s1,a1,80002c52 <fetchaddr+0x42>
      addr + sizeof(uint64) > p->sz) // both tests needed, in case of overflow
    80002c2a:	00848793          	addi	a5,s1,8
  if (addr >= p->sz ||
    80002c2e:	02f5e263          	bltu	a1,a5,80002c52 <fetchaddr+0x42>
  if (copyin(p->pagetable, p->sz, (char *)ip, addr, sizeof(*ip)) != 0)
    80002c32:	4721                	li	a4,8
    80002c34:	86a6                	mv	a3,s1
    80002c36:	864a                	mv	a2,s2
    80002c38:	6928                	ld	a0,80(a0)
    80002c3a:	9f9fe0ef          	jal	80001632 <copyin>
    80002c3e:	00a03533          	snez	a0,a0
    80002c42:	40a0053b          	negw	a0,a0
}
    80002c46:	60e2                	ld	ra,24(sp)
    80002c48:	6442                	ld	s0,16(sp)
    80002c4a:	64a2                	ld	s1,8(sp)
    80002c4c:	6902                	ld	s2,0(sp)
    80002c4e:	6105                	addi	sp,sp,32
    80002c50:	8082                	ret
    return -1;
    80002c52:	557d                	li	a0,-1
    80002c54:	bfcd                	j	80002c46 <fetchaddr+0x36>

0000000080002c56 <fetchstr>:
{
    80002c56:	7179                	addi	sp,sp,-48
    80002c58:	f406                	sd	ra,40(sp)
    80002c5a:	f022                	sd	s0,32(sp)
    80002c5c:	ec26                	sd	s1,24(sp)
    80002c5e:	e84a                	sd	s2,16(sp)
    80002c60:	e44e                	sd	s3,8(sp)
    80002c62:	1800                	addi	s0,sp,48
    80002c64:	89aa                	mv	s3,a0
    80002c66:	84ae                	mv	s1,a1
    80002c68:	8932                	mv	s2,a2
  struct proc *p = myproc();
    80002c6a:	cb7fe0ef          	jal	80001920 <myproc>
  if (copyinstr(p->pagetable, p->sz, buf, addr, max) < 0)
    80002c6e:	874a                	mv	a4,s2
    80002c70:	86ce                	mv	a3,s3
    80002c72:	8626                	mv	a2,s1
    80002c74:	652c                	ld	a1,72(a0)
    80002c76:	6928                	ld	a0,80(a0)
    80002c78:	a59fe0ef          	jal	800016d0 <copyinstr>
    80002c7c:	00054c63          	bltz	a0,80002c94 <fetchstr+0x3e>
  return strlen(buf);
    80002c80:	8526                	mv	a0,s1
    80002c82:	9f8fe0ef          	jal	80000e7a <strlen>
}
    80002c86:	70a2                	ld	ra,40(sp)
    80002c88:	7402                	ld	s0,32(sp)
    80002c8a:	64e2                	ld	s1,24(sp)
    80002c8c:	6942                	ld	s2,16(sp)
    80002c8e:	69a2                	ld	s3,8(sp)
    80002c90:	6145                	addi	sp,sp,48
    80002c92:	8082                	ret
    return -1;
    80002c94:	557d                	li	a0,-1
    80002c96:	bfc5                	j	80002c86 <fetchstr+0x30>

0000000080002c98 <argint>:

// Fetch the nth 32-bit system call argument.
void
argint(int n, int *ip)
{
    80002c98:	1101                	addi	sp,sp,-32
    80002c9a:	ec06                	sd	ra,24(sp)
    80002c9c:	e822                	sd	s0,16(sp)
    80002c9e:	e426                	sd	s1,8(sp)
    80002ca0:	1000                	addi	s0,sp,32
    80002ca2:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80002ca4:	f0dff0ef          	jal	80002bb0 <argraw>
    80002ca8:	c088                	sw	a0,0(s1)
}
    80002caa:	60e2                	ld	ra,24(sp)
    80002cac:	6442                	ld	s0,16(sp)
    80002cae:	64a2                	ld	s1,8(sp)
    80002cb0:	6105                	addi	sp,sp,32
    80002cb2:	8082                	ret

0000000080002cb4 <argaddr>:
// Retrieve an argument as a pointer.
// Doesn't check for legality, since
// copyin/copyout will do that.
void
argaddr(int n, uint64 *ip)
{
    80002cb4:	1101                	addi	sp,sp,-32
    80002cb6:	ec06                	sd	ra,24(sp)
    80002cb8:	e822                	sd	s0,16(sp)
    80002cba:	e426                	sd	s1,8(sp)
    80002cbc:	1000                	addi	s0,sp,32
    80002cbe:	84ae                	mv	s1,a1
  *ip = argraw(n);
    80002cc0:	ef1ff0ef          	jal	80002bb0 <argraw>
    80002cc4:	e088                	sd	a0,0(s1)
}
    80002cc6:	60e2                	ld	ra,24(sp)
    80002cc8:	6442                	ld	s0,16(sp)
    80002cca:	64a2                	ld	s1,8(sp)
    80002ccc:	6105                	addi	sp,sp,32
    80002cce:	8082                	ret

0000000080002cd0 <argstr>:
// Fetch the nth word-sized system call argument as a null-terminated string.
// Copies into buf, at most max.
// Returns string length if OK (not including nul), -1 if error.
int
argstr(int n, char *buf, int max)
{
    80002cd0:	1101                	addi	sp,sp,-32
    80002cd2:	ec06                	sd	ra,24(sp)
    80002cd4:	e822                	sd	s0,16(sp)
    80002cd6:	e426                	sd	s1,8(sp)
    80002cd8:	e04a                	sd	s2,0(sp)
    80002cda:	1000                	addi	s0,sp,32
    80002cdc:	892e                	mv	s2,a1
    80002cde:	84b2                	mv	s1,a2
  *ip = argraw(n);
    80002ce0:	ed1ff0ef          	jal	80002bb0 <argraw>
  uint64 addr;
  argaddr(n, &addr);
  return fetchstr(addr, buf, max);
    80002ce4:	8626                	mv	a2,s1
    80002ce6:	85ca                	mv	a1,s2
    80002ce8:	f6fff0ef          	jal	80002c56 <fetchstr>
}
    80002cec:	60e2                	ld	ra,24(sp)
    80002cee:	6442                	ld	s0,16(sp)
    80002cf0:	64a2                	ld	s1,8(sp)
    80002cf2:	6902                	ld	s2,0(sp)
    80002cf4:	6105                	addi	sp,sp,32
    80002cf6:	8082                	ret

0000000080002cf8 <syscall>:
  [SYS_getpinfo] "getpinfo",
};

void
syscall(void)
{
    80002cf8:	7131                	addi	sp,sp,-192
    80002cfa:	fd06                	sd	ra,184(sp)
    80002cfc:	f922                	sd	s0,176(sp)
    80002cfe:	f526                	sd	s1,168(sp)
    80002d00:	f14a                	sd	s2,160(sp)
    80002d02:	0180                	addi	s0,sp,192
  int string_arg;
  int no_arg;
  int string_ok;
  uint64 arg0;
  char str[128];
  struct proc *p = myproc();
    80002d04:	c1dfe0ef          	jal	80001920 <myproc>
    80002d08:	84aa                	mv	s1,a0

num = p->trapframe->a7;
    80002d0a:	6d34                	ld	a3,88(a0)
    80002d0c:	76dc                	ld	a5,168(a3)
    80002d0e:	0007891b          	sext.w	s2,a5

  if (num > 0 && num < NELEM(syscalls) && syscalls[num]) {
    80002d12:	fff7861b          	addiw	a2,a5,-1
    80002d16:	4765                	li	a4,25
    80002d18:	16c76163          	bltu	a4,a2,80002e7a <syscall+0x182>
    80002d1c:	ed4e                	sd	s3,152(sp)
    80002d1e:	00391613          	slli	a2,s2,0x3
    80002d22:	00006717          	auipc	a4,0x6
    80002d26:	ba670713          	addi	a4,a4,-1114 # 800088c8 <syscalls>
    80002d2a:	9732                	add	a4,a4,a2
    80002d2c:	00073983          	ld	s3,0(a4)
    80002d30:	14098463          	beqz	s3,80002e78 <syscall+0x180>
    80002d34:	e952                	sd	s4,144(sp)
    80002d36:	e556                	sd	s5,136(sp)
    arg0 = p->trapframe->a0;
    80002d38:	7ab8                	ld	a4,112(a3)
    80002d3a:	8aba                	mv	s5,a4

    string_arg = num == SYS_open || num == SYS_exec ||
    80002d3c:	87ca                	mv	a5,s2
    80002d3e:	4751                	li	a4,20
    80002d40:	05276863          	bltu	a4,s2,80002d90 <syscall+0x98>
    80002d44:	00108737          	lui	a4,0x108
    80002d48:	28070713          	addi	a4,a4,640 # 108280 <_entry-0x7fef7d80>
    80002d4c:	01275733          	srl	a4,a4,s2
    80002d50:	8b05                	andi	a4,a4,1
    arg0 = p->trapframe->a0;
    80002d52:	4685                	li	a3,1
    80002d54:	cf15                	beqz	a4,80002d90 <syscall+0x98>
    80002d56:	00405737          	lui	a4,0x405
    80002d5a:	80270713          	addi	a4,a4,-2046 # 404802 <_entry-0x7fbfb7fe>
    80002d5e:	00f757b3          	srl	a5,a4,a5
    80002d62:	8b85                	andi	a5,a5,1
    80002d64:	8a3e                	mv	s4,a5
    no_arg = num == SYS_fork || num == SYS_getpid ||
             num == SYS_uptime || num == SYS_sync;

    string_ok = 0;

    if (string_arg && (p->tracemask & (1 << num))) {
    80002d66:	12068d63          	beqz	a3,80002ea0 <syscall+0x1a8>
    80002d6a:	1684a783          	lw	a5,360(s1)
    80002d6e:	4127d7bb          	sraw	a5,a5,s2
    80002d72:	8b85                	andi	a5,a5,1
    80002d74:	ef85                	bnez	a5,80002dac <syscall+0xb4>
      if (fetchstr(arg0, str, sizeof(str)) >= 0)
        string_ok = 1;
    }

    ret = syscalls[num]();
    80002d76:	9982                	jalr	s3
    p->trapframe->a0 = ret;
    80002d78:	6cbc                	ld	a5,88(s1)
    80002d7a:	fba8                	sd	a0,112(a5)

    if (p->tracemask & (1 << num)) {
    80002d7c:	1684a783          	lw	a5,360(s1)
    80002d80:	4127d7bb          	sraw	a5,a5,s2
    80002d84:	8b85                	andi	a5,a5,1
    80002d86:	efa5                	bnez	a5,80002dfe <syscall+0x106>
    80002d88:	69ea                	ld	s3,152(sp)
    80002d8a:	6a4a                	ld	s4,144(sp)
    80002d8c:	6aaa                	ld	s5,136(sp)
    80002d8e:	a219                	j	80002e94 <syscall+0x19c>
                 num == SYS_unlink || num == SYS_link ||
    80002d90:	fee9069b          	addiw	a3,s2,-18
    80002d94:	0026b693          	sltiu	a3,a3,2
    80002d98:	fef90713          	addi	a4,s2,-17
    80002d9c:	00173713          	seqz	a4,a4
    80002da0:	8ed9                	or	a3,a3,a4
    no_arg = num == SYS_fork || num == SYS_getpid ||
    80002da2:	4759                	li	a4,22
             num == SYS_uptime || num == SYS_sync;
    80002da4:	4a01                	li	s4,0
    80002da6:	faf778e3          	bgeu	a4,a5,80002d56 <syscall+0x5e>
    80002daa:	bf75                	j	80002d66 <syscall+0x6e>
      if (fetchstr(arg0, str, sizeof(str)) >= 0)
    80002dac:	08000613          	li	a2,128
    80002db0:	f4040593          	addi	a1,s0,-192
    80002db4:	8556                	mv	a0,s5
    80002db6:	ea1ff0ef          	jal	80002c56 <fetchstr>
    80002dba:	8a2a                	mv	s4,a0
    ret = syscalls[num]();
    80002dbc:	9982                	jalr	s3
    p->trapframe->a0 = ret;
    80002dbe:	6cbc                	ld	a5,88(s1)
    80002dc0:	fba8                	sd	a0,112(a5)
    if (p->tracemask & (1 << num)) {
    80002dc2:	1684a783          	lw	a5,360(s1)
    80002dc6:	4127d7bb          	sraw	a5,a5,s2
    80002dca:	8b85                	andi	a5,a5,1
    80002dcc:	0e078763          	beqz	a5,80002eba <syscall+0x1c2>
      if (string_arg) {
        if (string_ok)
    80002dd0:	020a4763          	bltz	s4,80002dfe <syscall+0x106>
          printk("[%d] %s(\"%s\") -> %ld\n",
    80002dd4:	090e                	slli	s2,s2,0x3
    80002dd6:	00006797          	auipc	a5,0x6
    80002dda:	af278793          	addi	a5,a5,-1294 # 800088c8 <syscalls>
    80002dde:	97ca                	add	a5,a5,s2
    80002de0:	872a                	mv	a4,a0
    80002de2:	f4040693          	addi	a3,s0,-192
    80002de6:	6ff0                	ld	a2,216(a5)
    80002de8:	588c                	lw	a1,48(s1)
    80002dea:	00005517          	auipc	a0,0x5
    80002dee:	5b650513          	addi	a0,a0,1462 # 800083a0 <etext+0x3a0>
    80002df2:	f1efd0ef          	jal	80000510 <printk>
    80002df6:	69ea                	ld	s3,152(sp)
    80002df8:	6a4a                	ld	s4,144(sp)
    80002dfa:	6aaa                	ld	s5,136(sp)
    80002dfc:	a861                	j	80002e94 <syscall+0x19c>
                 p->pid, syscall_names[num], str, ret);
        else
          printk("[%d] %s(?) -> %ld\n",
    80002dfe:	090e                	slli	s2,s2,0x3
    80002e00:	00006797          	auipc	a5,0x6
    80002e04:	ac878793          	addi	a5,a5,-1336 # 800088c8 <syscalls>
    80002e08:	97ca                	add	a5,a5,s2
    80002e0a:	86aa                	mv	a3,a0
    80002e0c:	6ff0                	ld	a2,216(a5)
    80002e0e:	588c                	lw	a1,48(s1)
    80002e10:	00005517          	auipc	a0,0x5
    80002e14:	5a850513          	addi	a0,a0,1448 # 800083b8 <etext+0x3b8>
    80002e18:	ef8fd0ef          	jal	80000510 <printk>
    80002e1c:	69ea                	ld	s3,152(sp)
    80002e1e:	6a4a                	ld	s4,144(sp)
    80002e20:	6aaa                	ld	s5,136(sp)
    80002e22:	a88d                	j	80002e94 <syscall+0x19c>
                 p->pid, syscall_names[num], ret);
      } else if (no_arg) {
    80002e24:	020a0563          	beqz	s4,80002e4e <syscall+0x156>
        printk("[%d] %s() -> %ld\n",
    80002e28:	090e                	slli	s2,s2,0x3
    80002e2a:	00006797          	auipc	a5,0x6
    80002e2e:	a9e78793          	addi	a5,a5,-1378 # 800088c8 <syscalls>
    80002e32:	97ca                	add	a5,a5,s2
    80002e34:	86aa                	mv	a3,a0
    80002e36:	6ff0                	ld	a2,216(a5)
    80002e38:	588c                	lw	a1,48(s1)
    80002e3a:	00005517          	auipc	a0,0x5
    80002e3e:	59650513          	addi	a0,a0,1430 # 800083d0 <etext+0x3d0>
    80002e42:	ecefd0ef          	jal	80000510 <printk>
    80002e46:	69ea                	ld	s3,152(sp)
    80002e48:	6a4a                	ld	s4,144(sp)
    80002e4a:	6aaa                	ld	s5,136(sp)
    80002e4c:	a0a1                	j	80002e94 <syscall+0x19c>
               p->pid, syscall_names[num], ret);
      } else {
        printk("[%d] %s(%d) -> %ld\n",
    80002e4e:	090e                	slli	s2,s2,0x3
    80002e50:	00006797          	auipc	a5,0x6
    80002e54:	a7878793          	addi	a5,a5,-1416 # 800088c8 <syscalls>
    80002e58:	97ca                	add	a5,a5,s2
    80002e5a:	872a                	mv	a4,a0
    80002e5c:	000a869b          	sext.w	a3,s5
    80002e60:	6ff0                	ld	a2,216(a5)
    80002e62:	588c                	lw	a1,48(s1)
    80002e64:	00005517          	auipc	a0,0x5
    80002e68:	58450513          	addi	a0,a0,1412 # 800083e8 <etext+0x3e8>
    80002e6c:	ea4fd0ef          	jal	80000510 <printk>
    80002e70:	69ea                	ld	s3,152(sp)
    80002e72:	6a4a                	ld	s4,144(sp)
    80002e74:	6aaa                	ld	s5,136(sp)
    80002e76:	a839                	j	80002e94 <syscall+0x19c>
    80002e78:	69ea                	ld	s3,152(sp)
               p->pid, syscall_names[num], (int)arg0, ret);
      }
    }
  } else {
    printk("%d %s: unknown sys call %d\n",
    80002e7a:	86ca                	mv	a3,s2
    80002e7c:	15848613          	addi	a2,s1,344
    80002e80:	588c                	lw	a1,48(s1)
    80002e82:	00005517          	auipc	a0,0x5
    80002e86:	57e50513          	addi	a0,a0,1406 # 80008400 <etext+0x400>
    80002e8a:	e86fd0ef          	jal	80000510 <printk>
           p->pid, p->name, num);
    p->trapframe->a0 = -1;
    80002e8e:	6cbc                	ld	a5,88(s1)
    80002e90:	577d                	li	a4,-1
    80002e92:	fbb8                	sd	a4,112(a5)
  }
}
    80002e94:	70ea                	ld	ra,184(sp)
    80002e96:	744a                	ld	s0,176(sp)
    80002e98:	74aa                	ld	s1,168(sp)
    80002e9a:	790a                	ld	s2,160(sp)
    80002e9c:	6129                	addi	sp,sp,192
    80002e9e:	8082                	ret
    ret = syscalls[num]();
    80002ea0:	9982                	jalr	s3
    p->trapframe->a0 = ret;
    80002ea2:	6cbc                	ld	a5,88(s1)
    80002ea4:	fba8                	sd	a0,112(a5)
    if (p->tracemask & (1 << num)) {
    80002ea6:	1684a783          	lw	a5,360(s1)
    80002eaa:	4127d7bb          	sraw	a5,a5,s2
    80002eae:	8b85                	andi	a5,a5,1
    80002eb0:	fbb5                	bnez	a5,80002e24 <syscall+0x12c>
    80002eb2:	69ea                	ld	s3,152(sp)
    80002eb4:	6a4a                	ld	s4,144(sp)
    80002eb6:	6aaa                	ld	s5,136(sp)
    80002eb8:	bff1                	j	80002e94 <syscall+0x19c>
    80002eba:	69ea                	ld	s3,152(sp)
    80002ebc:	6a4a                	ld	s4,144(sp)
    80002ebe:	6aaa                	ld	s5,136(sp)
    80002ec0:	bfd1                	j	80002e94 <syscall+0x19c>

0000000080002ec2 <sys_exit>:
#include "vm.h"
#include "sysinfo.h"

uint64
sys_exit(void)
{
    80002ec2:	1101                	addi	sp,sp,-32
    80002ec4:	ec06                	sd	ra,24(sp)
    80002ec6:	e822                	sd	s0,16(sp)
    80002ec8:	1000                	addi	s0,sp,32
  int n;
  argint(0, &n);
    80002eca:	fec40593          	addi	a1,s0,-20
    80002ece:	4501                	li	a0,0
    80002ed0:	dc9ff0ef          	jal	80002c98 <argint>
  kexit(n);
    80002ed4:	fec42503          	lw	a0,-20(s0)
    80002ed8:	a2cff0ef          	jal	80002104 <kexit>
  return 0; // not reached
}
    80002edc:	4501                	li	a0,0
    80002ede:	60e2                	ld	ra,24(sp)
    80002ee0:	6442                	ld	s0,16(sp)
    80002ee2:	6105                	addi	sp,sp,32
    80002ee4:	8082                	ret

0000000080002ee6 <sys_getpid>:

uint64
sys_getpid(void)
{
    80002ee6:	1141                	addi	sp,sp,-16
    80002ee8:	e406                	sd	ra,8(sp)
    80002eea:	e022                	sd	s0,0(sp)
    80002eec:	0800                	addi	s0,sp,16
  return myproc()->pid;
    80002eee:	a33fe0ef          	jal	80001920 <myproc>
}
    80002ef2:	5908                	lw	a0,48(a0)
    80002ef4:	60a2                	ld	ra,8(sp)
    80002ef6:	6402                	ld	s0,0(sp)
    80002ef8:	0141                	addi	sp,sp,16
    80002efa:	8082                	ret

0000000080002efc <sys_fork>:

uint64
sys_fork(void)
{
    80002efc:	1141                	addi	sp,sp,-16
    80002efe:	e406                	sd	ra,8(sp)
    80002f00:	e022                	sd	s0,0(sp)
    80002f02:	0800                	addi	s0,sp,16
  return kfork();
    80002f04:	d97fe0ef          	jal	80001c9a <kfork>
}
    80002f08:	60a2                	ld	ra,8(sp)
    80002f0a:	6402                	ld	s0,0(sp)
    80002f0c:	0141                	addi	sp,sp,16
    80002f0e:	8082                	ret

0000000080002f10 <sys_wait>:

uint64
sys_wait(void)
{
    80002f10:	1101                	addi	sp,sp,-32
    80002f12:	ec06                	sd	ra,24(sp)
    80002f14:	e822                	sd	s0,16(sp)
    80002f16:	1000                	addi	s0,sp,32
  uint64 p;
  argaddr(0, &p);
    80002f18:	fe840593          	addi	a1,s0,-24
    80002f1c:	4501                	li	a0,0
    80002f1e:	d97ff0ef          	jal	80002cb4 <argaddr>
  return kwait(p);
    80002f22:	fe843503          	ld	a0,-24(s0)
    80002f26:	b3aff0ef          	jal	80002260 <kwait>
}
    80002f2a:	60e2                	ld	ra,24(sp)
    80002f2c:	6442                	ld	s0,16(sp)
    80002f2e:	6105                	addi	sp,sp,32
    80002f30:	8082                	ret

0000000080002f32 <sys_sbrk>:

uint64
sys_sbrk(void)
{
    80002f32:	7179                	addi	sp,sp,-48
    80002f34:	f406                	sd	ra,40(sp)
    80002f36:	f022                	sd	s0,32(sp)
    80002f38:	ec26                	sd	s1,24(sp)
    80002f3a:	1800                	addi	s0,sp,48
  uint64 addr;
  int t;
  int n;

  argint(0, &n);
    80002f3c:	fd840593          	addi	a1,s0,-40
    80002f40:	4501                	li	a0,0
    80002f42:	d57ff0ef          	jal	80002c98 <argint>
  argint(1, &t);
    80002f46:	fdc40593          	addi	a1,s0,-36
    80002f4a:	4505                	li	a0,1
    80002f4c:	d4dff0ef          	jal	80002c98 <argint>
  addr = myproc()->sz;
    80002f50:	9d1fe0ef          	jal	80001920 <myproc>
    80002f54:	6524                	ld	s1,72(a0)

  if (t == SBRK_EAGER || n < 0) {
    80002f56:	fdc42703          	lw	a4,-36(s0)
    80002f5a:	4785                	li	a5,1
    80002f5c:	02f70a63          	beq	a4,a5,80002f90 <sys_sbrk+0x5e>
    80002f60:	fd842783          	lw	a5,-40(s0)
    80002f64:	0207c663          	bltz	a5,80002f90 <sys_sbrk+0x5e>
    }
  } else {
    // Lazily allocate memory for this process: increase its memory
    // size but don't allocate memory. If the processes uses the
    // memory, vmfault() will allocate it.
    if (addr + n < addr)
    80002f68:	00978733          	add	a4,a5,s1
      return -1;
    if (addr + n > TRAPFRAME)
    80002f6c:	020007b7          	lui	a5,0x2000
    80002f70:	17fd                	addi	a5,a5,-1 # 1ffffff <_entry-0x7e000001>
    80002f72:	07b6                	slli	a5,a5,0xd
    80002f74:	00e7b7b3          	sltu	a5,a5,a4
    if (addr + n < addr)
    80002f78:	00973733          	sltu	a4,a4,s1
    if (addr + n > TRAPFRAME)
    80002f7c:	8fd9                	or	a5,a5,a4
    80002f7e:	e79d                	bnez	a5,80002fac <sys_sbrk+0x7a>
      return -1;
    myproc()->sz += n;
    80002f80:	9a1fe0ef          	jal	80001920 <myproc>
    80002f84:	fd842703          	lw	a4,-40(s0)
    80002f88:	653c                	ld	a5,72(a0)
    80002f8a:	97ba                	add	a5,a5,a4
    80002f8c:	e53c                	sd	a5,72(a0)
    80002f8e:	a039                	j	80002f9c <sys_sbrk+0x6a>
    if (growproc(n) < 0) {
    80002f90:	fd842503          	lw	a0,-40(s0)
    80002f94:	ca9fe0ef          	jal	80001c3c <growproc>
    80002f98:	00054863          	bltz	a0,80002fa8 <sys_sbrk+0x76>
  }
  return addr;
}
    80002f9c:	8526                	mv	a0,s1
    80002f9e:	70a2                	ld	ra,40(sp)
    80002fa0:	7402                	ld	s0,32(sp)
    80002fa2:	64e2                	ld	s1,24(sp)
    80002fa4:	6145                	addi	sp,sp,48
    80002fa6:	8082                	ret
      return -1;
    80002fa8:	54fd                	li	s1,-1
    80002faa:	bfcd                	j	80002f9c <sys_sbrk+0x6a>
      return -1;
    80002fac:	54fd                	li	s1,-1
    80002fae:	b7fd                	j	80002f9c <sys_sbrk+0x6a>

0000000080002fb0 <sys_pause>:

uint64
sys_pause(void)
{
    80002fb0:	7139                	addi	sp,sp,-64
    80002fb2:	fc06                	sd	ra,56(sp)
    80002fb4:	f822                	sd	s0,48(sp)
    80002fb6:	0080                	addi	s0,sp,64
  int n;
  uint ticks0;

  argint(0, &n);
    80002fb8:	fcc40593          	addi	a1,s0,-52
    80002fbc:	4501                	li	a0,0
    80002fbe:	cdbff0ef          	jal	80002c98 <argint>
  if (n < 0)
    80002fc2:	fcc42783          	lw	a5,-52(s0)
    80002fc6:	0807c063          	bltz	a5,80003046 <sys_pause+0x96>
    n = 0;
  acquire(&tickslock);
    80002fca:	00014517          	auipc	a0,0x14
    80002fce:	05e50513          	addi	a0,a0,94 # 80017028 <tickslock>
    80002fd2:	c6dfd0ef          	jal	80000c3e <acquire>
  ticks0 = ticks;
  while (ticks - ticks0 < n) {
    80002fd6:	fcc42783          	lw	a5,-52(s0)
    80002fda:	cbb9                	beqz	a5,80003030 <sys_pause+0x80>
    80002fdc:	f426                	sd	s1,40(sp)
    80002fde:	f04a                	sd	s2,32(sp)
    80002fe0:	ec4e                	sd	s3,24(sp)
  ticks0 = ticks;
    80002fe2:	00006997          	auipc	s3,0x6
    80002fe6:	ade9a983          	lw	s3,-1314(s3) # 80008ac0 <ticks>
    if (killed(myproc())) {
      release(&tickslock);
      return -1;
    }
    sleep_prepare(&ticks);
    80002fea:	00006917          	auipc	s2,0x6
    80002fee:	ad690913          	addi	s2,s2,-1322 # 80008ac0 <ticks>
    release(&tickslock);
    80002ff2:	00014497          	auipc	s1,0x14
    80002ff6:	03648493          	addi	s1,s1,54 # 80017028 <tickslock>
    if (killed(myproc())) {
    80002ffa:	927fe0ef          	jal	80001920 <myproc>
    80002ffe:	a38ff0ef          	jal	80002236 <killed>
    80003002:	e529                	bnez	a0,8000304c <sys_pause+0x9c>
    sleep_prepare(&ticks);
    80003004:	854a                	mv	a0,s2
    80003006:	fd7fe0ef          	jal	80001fdc <sleep_prepare>
    release(&tickslock);
    8000300a:	8526                	mv	a0,s1
    8000300c:	cb7fd0ef          	jal	80000cc2 <release>
    sleep();
    80003010:	808ff0ef          	jal	80002018 <sleep>
    acquire(&tickslock);
    80003014:	8526                	mv	a0,s1
    80003016:	c29fd0ef          	jal	80000c3e <acquire>
  while (ticks - ticks0 < n) {
    8000301a:	00092783          	lw	a5,0(s2)
    8000301e:	413787bb          	subw	a5,a5,s3
    80003022:	fcc42703          	lw	a4,-52(s0)
    80003026:	fce7eae3          	bltu	a5,a4,80002ffa <sys_pause+0x4a>
    8000302a:	74a2                	ld	s1,40(sp)
    8000302c:	7902                	ld	s2,32(sp)
    8000302e:	69e2                	ld	s3,24(sp)
  }
  release(&tickslock);
    80003030:	00014517          	auipc	a0,0x14
    80003034:	ff850513          	addi	a0,a0,-8 # 80017028 <tickslock>
    80003038:	c8bfd0ef          	jal	80000cc2 <release>
  return 0;
    8000303c:	4501                	li	a0,0
}
    8000303e:	70e2                	ld	ra,56(sp)
    80003040:	7442                	ld	s0,48(sp)
    80003042:	6121                	addi	sp,sp,64
    80003044:	8082                	ret
    n = 0;
    80003046:	fc042623          	sw	zero,-52(s0)
    8000304a:	b741                	j	80002fca <sys_pause+0x1a>
      release(&tickslock);
    8000304c:	00014517          	auipc	a0,0x14
    80003050:	fdc50513          	addi	a0,a0,-36 # 80017028 <tickslock>
    80003054:	c6ffd0ef          	jal	80000cc2 <release>
      return -1;
    80003058:	557d                	li	a0,-1
    8000305a:	74a2                	ld	s1,40(sp)
    8000305c:	7902                	ld	s2,32(sp)
    8000305e:	69e2                	ld	s3,24(sp)
    80003060:	bff9                	j	8000303e <sys_pause+0x8e>

0000000080003062 <sys_kill>:

uint64
sys_kill(void)
{
    80003062:	1101                	addi	sp,sp,-32
    80003064:	ec06                	sd	ra,24(sp)
    80003066:	e822                	sd	s0,16(sp)
    80003068:	1000                	addi	s0,sp,32
  int pid;

  argint(0, &pid);
    8000306a:	fec40593          	addi	a1,s0,-20
    8000306e:	4501                	li	a0,0
    80003070:	c29ff0ef          	jal	80002c98 <argint>
  return kkill(pid);
    80003074:	fec42503          	lw	a0,-20(s0)
    80003078:	932ff0ef          	jal	800021aa <kkill>
}
    8000307c:	60e2                	ld	ra,24(sp)
    8000307e:	6442                	ld	s0,16(sp)
    80003080:	6105                	addi	sp,sp,32
    80003082:	8082                	ret

0000000080003084 <sys_uptime>:

// return how many clock tick interrupts have occurred
// since start.
uint64
sys_uptime(void)
{
    80003084:	1101                	addi	sp,sp,-32
    80003086:	ec06                	sd	ra,24(sp)
    80003088:	e822                	sd	s0,16(sp)
    8000308a:	e426                	sd	s1,8(sp)
    8000308c:	1000                	addi	s0,sp,32
  uint xticks;

  acquire(&tickslock);
    8000308e:	00014517          	auipc	a0,0x14
    80003092:	f9a50513          	addi	a0,a0,-102 # 80017028 <tickslock>
    80003096:	ba9fd0ef          	jal	80000c3e <acquire>
  xticks = ticks;
    8000309a:	00006797          	auipc	a5,0x6
    8000309e:	a267a783          	lw	a5,-1498(a5) # 80008ac0 <ticks>
    800030a2:	84be                	mv	s1,a5
  release(&tickslock);
    800030a4:	00014517          	auipc	a0,0x14
    800030a8:	f8450513          	addi	a0,a0,-124 # 80017028 <tickslock>
    800030ac:	c17fd0ef          	jal	80000cc2 <release>
  return xticks;
}
    800030b0:	02049513          	slli	a0,s1,0x20
    800030b4:	9101                	srli	a0,a0,0x20
    800030b6:	60e2                	ld	ra,24(sp)
    800030b8:	6442                	ld	s0,16(sp)
    800030ba:	64a2                	ld	s1,8(sp)
    800030bc:	6105                	addi	sp,sp,32
    800030be:	8082                	ret

00000000800030c0 <sys_trace>:

uint64
sys_trace(void)
{
    800030c0:	1101                	addi	sp,sp,-32
    800030c2:	ec06                	sd	ra,24(sp)
    800030c4:	e822                	sd	s0,16(sp)
    800030c6:	1000                	addi	s0,sp,32
  int mask;
  argint(0, &mask);
    800030c8:	fec40593          	addi	a1,s0,-20
    800030cc:	4501                	li	a0,0
    800030ce:	bcbff0ef          	jal	80002c98 <argint>
  myproc()->tracemask = mask;
    800030d2:	84ffe0ef          	jal	80001920 <myproc>
    800030d6:	fec42783          	lw	a5,-20(s0)
    800030da:	16f52423          	sw	a5,360(a0)
  return 0;
}
    800030de:	4501                	li	a0,0
    800030e0:	60e2                	ld	ra,24(sp)
    800030e2:	6442                	ld	s0,16(sp)
    800030e4:	6105                	addi	sp,sp,32
    800030e6:	8082                	ret

00000000800030e8 <sys_sysinfo>:


uint64
sys_sysinfo(void)
{
    800030e8:	7139                	addi	sp,sp,-64
    800030ea:	fc06                	sd	ra,56(sp)
    800030ec:	f822                	sd	s0,48(sp)
    800030ee:	f426                	sd	s1,40(sp)
    800030f0:	0080                	addi	s0,sp,64
  uint64 addr;
  struct sysinfo info;
  struct proc *p = myproc();
    800030f2:	82ffe0ef          	jal	80001920 <myproc>
    800030f6:	84aa                	mv	s1,a0

  argaddr(0, &addr);
    800030f8:	fd840593          	addi	a1,s0,-40
    800030fc:	4501                	li	a0,0
    800030fe:	bb7ff0ef          	jal	80002cb4 <argaddr>

  info.freemem = freemem();
    80003102:	a77fd0ef          	jal	80000b78 <freemem>
    80003106:	fca43023          	sd	a0,-64(s0)
  info.nproc = nproc();
    8000310a:	b96ff0ef          	jal	800024a0 <nproc>
    8000310e:	fca43423          	sd	a0,-56(s0)
  info.nopenfile = nopenfile();
    80003112:	1f9010ef          	jal	80004b0a <nopenfile>
    80003116:	fca43823          	sd	a0,-48(s0)

  if(copyout(p->pagetable, p->sz, addr, (char *)&info, sizeof(info)) < 0)
    8000311a:	4761                	li	a4,24
    8000311c:	fc040693          	addi	a3,s0,-64
    80003120:	fd843603          	ld	a2,-40(s0)
    80003124:	64ac                	ld	a1,72(s1)
    80003126:	68a8                	ld	a0,80(s1)
    80003128:	c4afe0ef          	jal	80001572 <copyout>
    return -1;

  return 0;
}
    8000312c:	957d                	srai	a0,a0,0x3f
    8000312e:	70e2                	ld	ra,56(sp)
    80003130:	7442                	ld	s0,48(sp)
    80003132:	74a2                	ld	s1,40(sp)
    80003134:	6121                	addi	sp,sp,64
    80003136:	8082                	ret

0000000080003138 <sys_getprocs>:


uint64
sys_getprocs(void)
{
    80003138:	1101                	addi	sp,sp,-32
    8000313a:	ec06                	sd	ra,24(sp)
    8000313c:	e822                	sd	s0,16(sp)
    8000313e:	1000                	addi	s0,sp,32
  uint64 addr;
  int max;

  argaddr(0, &addr);
    80003140:	fe840593          	addi	a1,s0,-24
    80003144:	4501                	li	a0,0
    80003146:	b6fff0ef          	jal	80002cb4 <argaddr>
  argint(1, &max);
    8000314a:	fe440593          	addi	a1,s0,-28
    8000314e:	4505                	li	a0,1
    80003150:	b49ff0ef          	jal	80002c98 <argint>

  return proc_getprocs(addr, max);
    80003154:	fe442583          	lw	a1,-28(s0)
    80003158:	fe843503          	ld	a0,-24(s0)
    8000315c:	b90ff0ef          	jal	800024ec <proc_getprocs>
}
    80003160:	60e2                	ld	ra,24(sp)
    80003162:	6442                	ld	s0,16(sp)
    80003164:	6105                	addi	sp,sp,32
    80003166:	8082                	ret

0000000080003168 <sys_getpinfo>:

uint64
sys_getpinfo(void)
{
    80003168:	1101                	addi	sp,sp,-32
    8000316a:	ec06                	sd	ra,24(sp)
    8000316c:	e822                	sd	s0,16(sp)
    8000316e:	1000                	addi	s0,sp,32
  uint64 addr;
  int max;

  argaddr(0, &addr);
    80003170:	fe840593          	addi	a1,s0,-24
    80003174:	4501                	li	a0,0
    80003176:	b3fff0ef          	jal	80002cb4 <argaddr>
  argint(1, &max);
    8000317a:	fe440593          	addi	a1,s0,-28
    8000317e:	4505                	li	a0,1
    80003180:	b19ff0ef          	jal	80002c98 <argint>

  return proc_getpinfo(addr, max);
    80003184:	fe442583          	lw	a1,-28(s0)
    80003188:	fe843503          	ld	a0,-24(s0)
    8000318c:	c7aff0ef          	jal	80002606 <proc_getpinfo>
}
    80003190:	60e2                	ld	ra,24(sp)
    80003192:	6442                	ld	s0,16(sp)
    80003194:	6105                	addi	sp,sp,32
    80003196:	8082                	ret

0000000080003198 <binit>:
  struct buf head;
} bcache;

void
binit(void)
{
    80003198:	7179                	addi	sp,sp,-48
    8000319a:	f406                	sd	ra,40(sp)
    8000319c:	f022                	sd	s0,32(sp)
    8000319e:	ec26                	sd	s1,24(sp)
    800031a0:	e84a                	sd	s2,16(sp)
    800031a2:	e44e                	sd	s3,8(sp)
    800031a4:	e052                	sd	s4,0(sp)
    800031a6:	1800                	addi	s0,sp,48
  struct buf *b;

  initlock(&bcache.lock, "bcache");
    800031a8:	00005597          	auipc	a1,0x5
    800031ac:	34858593          	addi	a1,a1,840 # 800084f0 <etext+0x4f0>
    800031b0:	00014517          	auipc	a0,0x14
    800031b4:	e9050513          	addi	a0,a0,-368 # 80017040 <bcache>
    800031b8:	a07fd0ef          	jal	80000bbe <initlock>

  // Create linked list of buffers
  bcache.head.prev = &bcache.head;
    800031bc:	0001c797          	auipc	a5,0x1c
    800031c0:	e8478793          	addi	a5,a5,-380 # 8001f040 <bcache+0x8000>
    800031c4:	0001c717          	auipc	a4,0x1c
    800031c8:	0e470713          	addi	a4,a4,228 # 8001f2a8 <bcache+0x8268>
    800031cc:	2ae7b823          	sd	a4,688(a5)
  bcache.head.next = &bcache.head;
    800031d0:	2ae7bc23          	sd	a4,696(a5)
  for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
    800031d4:	00014497          	auipc	s1,0x14
    800031d8:	e8448493          	addi	s1,s1,-380 # 80017058 <bcache+0x18>
    b->next = bcache.head.next;
    800031dc:	893e                	mv	s2,a5
    b->prev = &bcache.head;
    800031de:	89ba                	mv	s3,a4
    initsleeplock(&b->lock, "buffer");
    800031e0:	00005a17          	auipc	s4,0x5
    800031e4:	318a0a13          	addi	s4,s4,792 # 800084f8 <etext+0x4f8>
    b->next = bcache.head.next;
    800031e8:	2b893783          	ld	a5,696(s2)
    800031ec:	e8bc                	sd	a5,80(s1)
    b->prev = &bcache.head;
    800031ee:	0534b423          	sd	s3,72(s1)
    initsleeplock(&b->lock, "buffer");
    800031f2:	85d2                	mv	a1,s4
    800031f4:	01048513          	addi	a0,s1,16
    800031f8:	41a010ef          	jal	80004612 <initsleeplock>
    bcache.head.next->prev = b;
    800031fc:	2b893783          	ld	a5,696(s2)
    80003200:	e7a4                	sd	s1,72(a5)
    bcache.head.next = b;
    80003202:	2a993c23          	sd	s1,696(s2)
  for (b = bcache.buf; b < bcache.buf + NBUF; b++) {
    80003206:	45848493          	addi	s1,s1,1112
    8000320a:	fd349fe3          	bne	s1,s3,800031e8 <binit+0x50>
  }
}
    8000320e:	70a2                	ld	ra,40(sp)
    80003210:	7402                	ld	s0,32(sp)
    80003212:	64e2                	ld	s1,24(sp)
    80003214:	6942                	ld	s2,16(sp)
    80003216:	69a2                	ld	s3,8(sp)
    80003218:	6a02                	ld	s4,0(sp)
    8000321a:	6145                	addi	sp,sp,48
    8000321c:	8082                	ret

000000008000321e <bread>:
}

// Return a locked buf with the contents of the indicated block.
struct buf *
bread(uint dev, uint blockno)
{
    8000321e:	7179                	addi	sp,sp,-48
    80003220:	f406                	sd	ra,40(sp)
    80003222:	f022                	sd	s0,32(sp)
    80003224:	ec26                	sd	s1,24(sp)
    80003226:	e84a                	sd	s2,16(sp)
    80003228:	e44e                	sd	s3,8(sp)
    8000322a:	1800                	addi	s0,sp,48
    8000322c:	892a                	mv	s2,a0
    8000322e:	89ae                	mv	s3,a1
  acquire(&bcache.lock);
    80003230:	00014517          	auipc	a0,0x14
    80003234:	e1050513          	addi	a0,a0,-496 # 80017040 <bcache>
    80003238:	a07fd0ef          	jal	80000c3e <acquire>
  for (b = bcache.head.next; b != &bcache.head; b = b->next) {
    8000323c:	0001c497          	auipc	s1,0x1c
    80003240:	0bc4b483          	ld	s1,188(s1) # 8001f2f8 <bcache+0x82b8>
    80003244:	0001c797          	auipc	a5,0x1c
    80003248:	06478793          	addi	a5,a5,100 # 8001f2a8 <bcache+0x8268>
    8000324c:	02f48b63          	beq	s1,a5,80003282 <bread+0x64>
    80003250:	873e                	mv	a4,a5
    80003252:	a021                	j	8000325a <bread+0x3c>
    80003254:	68a4                	ld	s1,80(s1)
    80003256:	02e48663          	beq	s1,a4,80003282 <bread+0x64>
    if (b->dev == dev && b->blockno == blockno) {
    8000325a:	449c                	lw	a5,8(s1)
    8000325c:	ff279ce3          	bne	a5,s2,80003254 <bread+0x36>
    80003260:	44dc                	lw	a5,12(s1)
    80003262:	ff3799e3          	bne	a5,s3,80003254 <bread+0x36>
      b->refcnt++;
    80003266:	40bc                	lw	a5,64(s1)
    80003268:	2785                	addiw	a5,a5,1
    8000326a:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    8000326c:	00014517          	auipc	a0,0x14
    80003270:	dd450513          	addi	a0,a0,-556 # 80017040 <bcache>
    80003274:	a4ffd0ef          	jal	80000cc2 <release>
      acquiresleep(&b->lock);
    80003278:	01048513          	addi	a0,s1,16
    8000327c:	3cc010ef          	jal	80004648 <acquiresleep>
      return b;
    80003280:	a889                	j	800032d2 <bread+0xb4>
  for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
    80003282:	0001c497          	auipc	s1,0x1c
    80003286:	06e4b483          	ld	s1,110(s1) # 8001f2f0 <bcache+0x82b0>
    8000328a:	0001c797          	auipc	a5,0x1c
    8000328e:	01e78793          	addi	a5,a5,30 # 8001f2a8 <bcache+0x8268>
    80003292:	00f48863          	beq	s1,a5,800032a2 <bread+0x84>
    80003296:	873e                	mv	a4,a5
    if (b->refcnt == 0) {
    80003298:	40bc                	lw	a5,64(s1)
    8000329a:	cb91                	beqz	a5,800032ae <bread+0x90>
  for (b = bcache.head.prev; b != &bcache.head; b = b->prev) {
    8000329c:	64a4                	ld	s1,72(s1)
    8000329e:	fee49de3          	bne	s1,a4,80003298 <bread+0x7a>
  panic("bget: no buffers");
    800032a2:	00005517          	auipc	a0,0x5
    800032a6:	25e50513          	addi	a0,a0,606 # 80008500 <etext+0x500>
    800032aa:	d9efd0ef          	jal	80000848 <panic>
      b->dev = dev;
    800032ae:	0124a423          	sw	s2,8(s1)
      b->blockno = blockno;
    800032b2:	0134a623          	sw	s3,12(s1)
      b->valid = 0;
    800032b6:	0004a023          	sw	zero,0(s1)
      b->refcnt = 1;
    800032ba:	4785                	li	a5,1
    800032bc:	c0bc                	sw	a5,64(s1)
      release(&bcache.lock);
    800032be:	00014517          	auipc	a0,0x14
    800032c2:	d8250513          	addi	a0,a0,-638 # 80017040 <bcache>
    800032c6:	9fdfd0ef          	jal	80000cc2 <release>
      acquiresleep(&b->lock);
    800032ca:	01048513          	addi	a0,s1,16
    800032ce:	37a010ef          	jal	80004648 <acquiresleep>
  struct buf *b;

  b = bget(dev, blockno);
  if (!b->valid) {
    800032d2:	409c                	lw	a5,0(s1)
    800032d4:	cb89                	beqz	a5,800032e6 <bread+0xc8>
    virtio_disk_rw(b, 0);
    b->valid = 1;
  }
  return b;
}
    800032d6:	8526                	mv	a0,s1
    800032d8:	70a2                	ld	ra,40(sp)
    800032da:	7402                	ld	s0,32(sp)
    800032dc:	64e2                	ld	s1,24(sp)
    800032de:	6942                	ld	s2,16(sp)
    800032e0:	69a2                	ld	s3,8(sp)
    800032e2:	6145                	addi	sp,sp,48
    800032e4:	8082                	ret
    virtio_disk_rw(b, 0);
    800032e6:	4581                	li	a1,0
    800032e8:	8526                	mv	a0,s1
    800032ea:	449020ef          	jal	80005f32 <virtio_disk_rw>
    b->valid = 1;
    800032ee:	4785                	li	a5,1
    800032f0:	c09c                	sw	a5,0(s1)
  return b;
    800032f2:	b7d5                	j	800032d6 <bread+0xb8>

00000000800032f4 <bwrite>:

// Write b's contents to disk.  Must be locked.
// Only the log calls bwrite.
void
bwrite(struct buf *b)
{
    800032f4:	1101                	addi	sp,sp,-32
    800032f6:	ec06                	sd	ra,24(sp)
    800032f8:	e822                	sd	s0,16(sp)
    800032fa:	e426                	sd	s1,8(sp)
    800032fc:	1000                	addi	s0,sp,32
    800032fe:	84aa                	mv	s1,a0
  if (!holdingsleep(&b->lock))
    80003300:	0541                	addi	a0,a0,16
    80003302:	3d2010ef          	jal	800046d4 <holdingsleep>
    80003306:	c911                	beqz	a0,8000331a <bwrite+0x26>
    panic("bwrite");
  virtio_disk_rw(b, 1);
    80003308:	4585                	li	a1,1
    8000330a:	8526                	mv	a0,s1
    8000330c:	427020ef          	jal	80005f32 <virtio_disk_rw>
}
    80003310:	60e2                	ld	ra,24(sp)
    80003312:	6442                	ld	s0,16(sp)
    80003314:	64a2                	ld	s1,8(sp)
    80003316:	6105                	addi	sp,sp,32
    80003318:	8082                	ret
    panic("bwrite");
    8000331a:	00005517          	auipc	a0,0x5
    8000331e:	1fe50513          	addi	a0,a0,510 # 80008518 <etext+0x518>
    80003322:	d26fd0ef          	jal	80000848 <panic>

0000000080003326 <brelse>:

// Release a locked buffer.
// Move to the head of the most-recently-used list.
void
brelse(struct buf *b)
{
    80003326:	1101                	addi	sp,sp,-32
    80003328:	ec06                	sd	ra,24(sp)
    8000332a:	e822                	sd	s0,16(sp)
    8000332c:	e426                	sd	s1,8(sp)
    8000332e:	e04a                	sd	s2,0(sp)
    80003330:	1000                	addi	s0,sp,32
    80003332:	84aa                	mv	s1,a0
  if (!holdingsleep(&b->lock))
    80003334:	01050913          	addi	s2,a0,16
    80003338:	854a                	mv	a0,s2
    8000333a:	39a010ef          	jal	800046d4 <holdingsleep>
    8000333e:	c125                	beqz	a0,8000339e <brelse+0x78>
    panic("brelse");

  releasesleep(&b->lock);
    80003340:	854a                	mv	a0,s2
    80003342:	35a010ef          	jal	8000469c <releasesleep>

  acquire(&bcache.lock);
    80003346:	00014517          	auipc	a0,0x14
    8000334a:	cfa50513          	addi	a0,a0,-774 # 80017040 <bcache>
    8000334e:	8f1fd0ef          	jal	80000c3e <acquire>
  b->refcnt--;
    80003352:	40bc                	lw	a5,64(s1)
    80003354:	37fd                	addiw	a5,a5,-1
    80003356:	c0bc                	sw	a5,64(s1)
  if (b->refcnt == 0) {
    80003358:	e79d                	bnez	a5,80003386 <brelse+0x60>
    // no one is waiting for it.
    b->next->prev = b->prev;
    8000335a:	68b8                	ld	a4,80(s1)
    8000335c:	64bc                	ld	a5,72(s1)
    8000335e:	e73c                	sd	a5,72(a4)
    b->prev->next = b->next;
    80003360:	68b8                	ld	a4,80(s1)
    80003362:	ebb8                	sd	a4,80(a5)
    b->next = bcache.head.next;
    80003364:	0001c797          	auipc	a5,0x1c
    80003368:	cdc78793          	addi	a5,a5,-804 # 8001f040 <bcache+0x8000>
    8000336c:	2b87b703          	ld	a4,696(a5)
    80003370:	e8b8                	sd	a4,80(s1)
    b->prev = &bcache.head;
    80003372:	0001c717          	auipc	a4,0x1c
    80003376:	f3670713          	addi	a4,a4,-202 # 8001f2a8 <bcache+0x8268>
    8000337a:	e4b8                	sd	a4,72(s1)
    bcache.head.next->prev = b;
    8000337c:	2b87b703          	ld	a4,696(a5)
    80003380:	e724                	sd	s1,72(a4)
    bcache.head.next = b;
    80003382:	2a97bc23          	sd	s1,696(a5)
  }

  release(&bcache.lock);
    80003386:	00014517          	auipc	a0,0x14
    8000338a:	cba50513          	addi	a0,a0,-838 # 80017040 <bcache>
    8000338e:	935fd0ef          	jal	80000cc2 <release>
}
    80003392:	60e2                	ld	ra,24(sp)
    80003394:	6442                	ld	s0,16(sp)
    80003396:	64a2                	ld	s1,8(sp)
    80003398:	6902                	ld	s2,0(sp)
    8000339a:	6105                	addi	sp,sp,32
    8000339c:	8082                	ret
    panic("brelse");
    8000339e:	00005517          	auipc	a0,0x5
    800033a2:	18250513          	addi	a0,a0,386 # 80008520 <etext+0x520>
    800033a6:	ca2fd0ef          	jal	80000848 <panic>

00000000800033aa <bpin>:

void
bpin(struct buf *b)
{
    800033aa:	1101                	addi	sp,sp,-32
    800033ac:	ec06                	sd	ra,24(sp)
    800033ae:	e822                	sd	s0,16(sp)
    800033b0:	e426                	sd	s1,8(sp)
    800033b2:	1000                	addi	s0,sp,32
    800033b4:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    800033b6:	00014517          	auipc	a0,0x14
    800033ba:	c8a50513          	addi	a0,a0,-886 # 80017040 <bcache>
    800033be:	881fd0ef          	jal	80000c3e <acquire>
  b->refcnt++;
    800033c2:	40bc                	lw	a5,64(s1)
    800033c4:	2785                	addiw	a5,a5,1
    800033c6:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    800033c8:	00014517          	auipc	a0,0x14
    800033cc:	c7850513          	addi	a0,a0,-904 # 80017040 <bcache>
    800033d0:	8f3fd0ef          	jal	80000cc2 <release>
}
    800033d4:	60e2                	ld	ra,24(sp)
    800033d6:	6442                	ld	s0,16(sp)
    800033d8:	64a2                	ld	s1,8(sp)
    800033da:	6105                	addi	sp,sp,32
    800033dc:	8082                	ret

00000000800033de <bunpin>:

void
bunpin(struct buf *b)
{
    800033de:	1101                	addi	sp,sp,-32
    800033e0:	ec06                	sd	ra,24(sp)
    800033e2:	e822                	sd	s0,16(sp)
    800033e4:	e426                	sd	s1,8(sp)
    800033e6:	1000                	addi	s0,sp,32
    800033e8:	84aa                	mv	s1,a0
  acquire(&bcache.lock);
    800033ea:	00014517          	auipc	a0,0x14
    800033ee:	c5650513          	addi	a0,a0,-938 # 80017040 <bcache>
    800033f2:	84dfd0ef          	jal	80000c3e <acquire>
  b->refcnt--;
    800033f6:	40bc                	lw	a5,64(s1)
    800033f8:	37fd                	addiw	a5,a5,-1
    800033fa:	c0bc                	sw	a5,64(s1)
  release(&bcache.lock);
    800033fc:	00014517          	auipc	a0,0x14
    80003400:	c4450513          	addi	a0,a0,-956 # 80017040 <bcache>
    80003404:	8bffd0ef          	jal	80000cc2 <release>
}
    80003408:	60e2                	ld	ra,24(sp)
    8000340a:	6442                	ld	s0,16(sp)
    8000340c:	64a2                	ld	s1,8(sp)
    8000340e:	6105                	addi	sp,sp,32
    80003410:	8082                	ret

0000000080003412 <bfree>:
}

// Free a disk block.
static void
bfree(int dev, uint b)
{
    80003412:	1101                	addi	sp,sp,-32
    80003414:	ec06                	sd	ra,24(sp)
    80003416:	e822                	sd	s0,16(sp)
    80003418:	e426                	sd	s1,8(sp)
    8000341a:	e04a                	sd	s2,0(sp)
    8000341c:	1000                	addi	s0,sp,32
    8000341e:	84ae                	mv	s1,a1
  struct buf *bp;
  int bi, m;

  bp = bread(dev, BBLOCK(b, sb));
    80003420:	00d5d79b          	srliw	a5,a1,0xd
    80003424:	0001c597          	auipc	a1,0x1c
    80003428:	2f85a583          	lw	a1,760(a1) # 8001f71c <sb+0x1c>
    8000342c:	9dbd                	addw	a1,a1,a5
    8000342e:	df1ff0ef          	jal	8000321e <bread>
  bi = b % BPB;
  m = 1 << (bi % 8);
    80003432:	0074f713          	andi	a4,s1,7
    80003436:	4785                	li	a5,1
    80003438:	00e797bb          	sllw	a5,a5,a4
  bi = b % BPB;
    8000343c:	14ce                	slli	s1,s1,0x33
  if ((bp->data[bi / 8] & m) == 0)
    8000343e:	90d9                	srli	s1,s1,0x36
    80003440:	00950733          	add	a4,a0,s1
    80003444:	05874703          	lbu	a4,88(a4)
    80003448:	00e7f6b3          	and	a3,a5,a4
    8000344c:	c29d                	beqz	a3,80003472 <bfree+0x60>
    8000344e:	892a                	mv	s2,a0
    panic("freeing free block");
  bp->data[bi / 8] &= ~m;
    80003450:	94aa                	add	s1,s1,a0
    80003452:	fff7c793          	not	a5,a5
    80003456:	8f7d                	and	a4,a4,a5
    80003458:	04e48c23          	sb	a4,88(s1)
  log_write(bp);
    8000345c:	082010ef          	jal	800044de <log_write>
  brelse(bp);
    80003460:	854a                	mv	a0,s2
    80003462:	ec5ff0ef          	jal	80003326 <brelse>
}
    80003466:	60e2                	ld	ra,24(sp)
    80003468:	6442                	ld	s0,16(sp)
    8000346a:	64a2                	ld	s1,8(sp)
    8000346c:	6902                	ld	s2,0(sp)
    8000346e:	6105                	addi	sp,sp,32
    80003470:	8082                	ret
    panic("freeing free block");
    80003472:	00005517          	auipc	a0,0x5
    80003476:	0b650513          	addi	a0,a0,182 # 80008528 <etext+0x528>
    8000347a:	bcefd0ef          	jal	80000848 <panic>

000000008000347e <balloc>:
{
    8000347e:	715d                	addi	sp,sp,-80
    80003480:	e486                	sd	ra,72(sp)
    80003482:	e0a2                	sd	s0,64(sp)
    80003484:	fc26                	sd	s1,56(sp)
    80003486:	0880                	addi	s0,sp,80
  for (b = 0; b < sb.size; b += BPB) {
    80003488:	0001c797          	auipc	a5,0x1c
    8000348c:	27c7a783          	lw	a5,636(a5) # 8001f704 <sb+0x4>
    80003490:	0e078263          	beqz	a5,80003574 <balloc+0xf6>
    80003494:	f84a                	sd	s2,48(sp)
    80003496:	f44e                	sd	s3,40(sp)
    80003498:	f052                	sd	s4,32(sp)
    8000349a:	ec56                	sd	s5,24(sp)
    8000349c:	e85a                	sd	s6,16(sp)
    8000349e:	e45e                	sd	s7,8(sp)
    800034a0:	e062                	sd	s8,0(sp)
    800034a2:	8baa                	mv	s7,a0
    800034a4:	4a81                	li	s5,0
    bp = bread(dev, BBLOCK(b, sb));
    800034a6:	0001cb17          	auipc	s6,0x1c
    800034aa:	25ab0b13          	addi	s6,s6,602 # 8001f700 <sb>
      m = 1 << (bi % 8);
    800034ae:	4985                	li	s3,1
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    800034b0:	6a09                	lui	s4,0x2
  for (b = 0; b < sb.size; b += BPB) {
    800034b2:	6c09                	lui	s8,0x2
    800034b4:	a09d                	j	8000351a <balloc+0x9c>
        bp->data[bi / 8] |= m;           // Mark block in use.
    800034b6:	97ca                	add	a5,a5,s2
    800034b8:	8e55                	or	a2,a2,a3
    800034ba:	04c78c23          	sb	a2,88(a5)
        log_write(bp);
    800034be:	854a                	mv	a0,s2
    800034c0:	01e010ef          	jal	800044de <log_write>
        brelse(bp);
    800034c4:	854a                	mv	a0,s2
    800034c6:	e61ff0ef          	jal	80003326 <brelse>
  bp = bread(dev, bno);
    800034ca:	85a6                	mv	a1,s1
    800034cc:	855e                	mv	a0,s7
    800034ce:	d51ff0ef          	jal	8000321e <bread>
    800034d2:	892a                	mv	s2,a0
  memset(bp->data, 0, BSIZE);
    800034d4:	40000613          	li	a2,1024
    800034d8:	4581                	li	a1,0
    800034da:	05850513          	addi	a0,a0,88
    800034de:	81dfd0ef          	jal	80000cfa <memset>
  log_write(bp);
    800034e2:	854a                	mv	a0,s2
    800034e4:	7fb000ef          	jal	800044de <log_write>
  brelse(bp);
    800034e8:	854a                	mv	a0,s2
    800034ea:	e3dff0ef          	jal	80003326 <brelse>
        return b + bi;
    800034ee:	7942                	ld	s2,48(sp)
    800034f0:	79a2                	ld	s3,40(sp)
    800034f2:	7a02                	ld	s4,32(sp)
    800034f4:	6ae2                	ld	s5,24(sp)
    800034f6:	6b42                	ld	s6,16(sp)
    800034f8:	6ba2                	ld	s7,8(sp)
    800034fa:	6c02                	ld	s8,0(sp)
}
    800034fc:	8526                	mv	a0,s1
    800034fe:	60a6                	ld	ra,72(sp)
    80003500:	6406                	ld	s0,64(sp)
    80003502:	74e2                	ld	s1,56(sp)
    80003504:	6161                	addi	sp,sp,80
    80003506:	8082                	ret
    brelse(bp);
    80003508:	854a                	mv	a0,s2
    8000350a:	e1dff0ef          	jal	80003326 <brelse>
  for (b = 0; b < sb.size; b += BPB) {
    8000350e:	015c0abb          	addw	s5,s8,s5
    80003512:	004b2783          	lw	a5,4(s6)
    80003516:	04faf863          	bgeu	s5,a5,80003566 <balloc+0xe8>
    bp = bread(dev, BBLOCK(b, sb));
    8000351a:	40dad59b          	sraiw	a1,s5,0xd
    8000351e:	01cb2783          	lw	a5,28(s6)
    80003522:	9dbd                	addw	a1,a1,a5
    80003524:	855e                	mv	a0,s7
    80003526:	cf9ff0ef          	jal	8000321e <bread>
    8000352a:	892a                	mv	s2,a0
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    8000352c:	004b2503          	lw	a0,4(s6)
    80003530:	84d6                	mv	s1,s5
    80003532:	4701                	li	a4,0
    80003534:	fca4fae3          	bgeu	s1,a0,80003508 <balloc+0x8a>
      m = 1 << (bi % 8);
    80003538:	00777693          	andi	a3,a4,7
    8000353c:	00d996bb          	sllw	a3,s3,a3
      if ((bp->data[bi / 8] & m) == 0) { // Is block free?
    80003540:	41f7579b          	sraiw	a5,a4,0x1f
    80003544:	01d7d79b          	srliw	a5,a5,0x1d
    80003548:	9fb9                	addw	a5,a5,a4
    8000354a:	4037d79b          	sraiw	a5,a5,0x3
    8000354e:	00f90633          	add	a2,s2,a5
    80003552:	05864603          	lbu	a2,88(a2) # 1058 <_entry-0x7fffefa8>
    80003556:	00c6f5b3          	and	a1,a3,a2
    8000355a:	ddb1                	beqz	a1,800034b6 <balloc+0x38>
    for (bi = 0; bi < BPB && b + bi < sb.size; bi++) {
    8000355c:	2705                	addiw	a4,a4,1
    8000355e:	2485                	addiw	s1,s1,1
    80003560:	fd471ae3          	bne	a4,s4,80003534 <balloc+0xb6>
    80003564:	b755                	j	80003508 <balloc+0x8a>
    80003566:	7942                	ld	s2,48(sp)
    80003568:	79a2                	ld	s3,40(sp)
    8000356a:	7a02                	ld	s4,32(sp)
    8000356c:	6ae2                	ld	s5,24(sp)
    8000356e:	6b42                	ld	s6,16(sp)
    80003570:	6ba2                	ld	s7,8(sp)
    80003572:	6c02                	ld	s8,0(sp)
  printk("balloc: out of blocks\n");
    80003574:	00005517          	auipc	a0,0x5
    80003578:	fcc50513          	addi	a0,a0,-52 # 80008540 <etext+0x540>
    8000357c:	f95fc0ef          	jal	80000510 <printk>
  return 0;
    80003580:	4481                	li	s1,0
    80003582:	bfad                	j	800034fc <balloc+0x7e>

0000000080003584 <bmap>:
// Return the disk block address of the nth block in inode ip.
// If there is no such block, bmap allocates one.
// returns 0 if out of disk space.
static uint
bmap(struct inode *ip, uint bn)
{
    80003584:	7179                	addi	sp,sp,-48
    80003586:	f406                	sd	ra,40(sp)
    80003588:	f022                	sd	s0,32(sp)
    8000358a:	ec26                	sd	s1,24(sp)
    8000358c:	e84a                	sd	s2,16(sp)
    8000358e:	e44e                	sd	s3,8(sp)
    80003590:	1800                	addi	s0,sp,48
    80003592:	892a                	mv	s2,a0
  uint addr, *a;
  struct buf *bp;

  if (bn < NDIRECT) {
    80003594:	47ad                	li	a5,11
    80003596:	02b7e363          	bltu	a5,a1,800035bc <bmap+0x38>
    if ((addr = ip->addrs[bn]) == 0) {
    8000359a:	02059793          	slli	a5,a1,0x20
    8000359e:	01e7d593          	srli	a1,a5,0x1e
    800035a2:	00b509b3          	add	s3,a0,a1
    800035a6:	0509a483          	lw	s1,80(s3)
    800035aa:	e0b5                	bnez	s1,8000360e <bmap+0x8a>
      addr = balloc(ip->dev);
    800035ac:	4108                	lw	a0,0(a0)
    800035ae:	ed1ff0ef          	jal	8000347e <balloc>
    800035b2:	84aa                	mv	s1,a0
      if (addr == 0)
    800035b4:	cd29                	beqz	a0,8000360e <bmap+0x8a>
        return 0;
      ip->addrs[bn] = addr;
    800035b6:	04a9a823          	sw	a0,80(s3)
    800035ba:	a891                	j	8000360e <bmap+0x8a>
    }
    return addr;
  }
  bn -= NDIRECT;
    800035bc:	ff45879b          	addiw	a5,a1,-12
    800035c0:	873e                	mv	a4,a5
    800035c2:	89be                	mv	s3,a5

  if (bn < NINDIRECT) {
    800035c4:	0ff00793          	li	a5,255
    800035c8:	06e7e763          	bltu	a5,a4,80003636 <bmap+0xb2>
    // Load indirect block, allocating if necessary.
    if ((addr = ip->addrs[NDIRECT]) == 0) {
    800035cc:	08052483          	lw	s1,128(a0)
    800035d0:	e891                	bnez	s1,800035e4 <bmap+0x60>
      addr = balloc(ip->dev);
    800035d2:	4108                	lw	a0,0(a0)
    800035d4:	eabff0ef          	jal	8000347e <balloc>
    800035d8:	84aa                	mv	s1,a0
      if (addr == 0)
    800035da:	c915                	beqz	a0,8000360e <bmap+0x8a>
    800035dc:	e052                	sd	s4,0(sp)
        return 0;
      ip->addrs[NDIRECT] = addr;
    800035de:	08a92023          	sw	a0,128(s2)
    800035e2:	a011                	j	800035e6 <bmap+0x62>
    800035e4:	e052                	sd	s4,0(sp)
    }
    bp = bread(ip->dev, addr);
    800035e6:	85a6                	mv	a1,s1
    800035e8:	00092503          	lw	a0,0(s2)
    800035ec:	c33ff0ef          	jal	8000321e <bread>
    800035f0:	8a2a                	mv	s4,a0
    a = (uint *)bp->data;
    800035f2:	05850793          	addi	a5,a0,88
    if ((addr = a[bn]) == 0) {
    800035f6:	02099713          	slli	a4,s3,0x20
    800035fa:	01e75593          	srli	a1,a4,0x1e
    800035fe:	97ae                	add	a5,a5,a1
    80003600:	89be                	mv	s3,a5
    80003602:	4384                	lw	s1,0(a5)
    80003604:	cc89                	beqz	s1,8000361e <bmap+0x9a>
      if (addr) {
        a[bn] = addr;
        log_write(bp);
      }
    }
    brelse(bp);
    80003606:	8552                	mv	a0,s4
    80003608:	d1fff0ef          	jal	80003326 <brelse>
    return addr;
    8000360c:	6a02                	ld	s4,0(sp)
  }

  panic("bmap: out of range");
}
    8000360e:	8526                	mv	a0,s1
    80003610:	70a2                	ld	ra,40(sp)
    80003612:	7402                	ld	s0,32(sp)
    80003614:	64e2                	ld	s1,24(sp)
    80003616:	6942                	ld	s2,16(sp)
    80003618:	69a2                	ld	s3,8(sp)
    8000361a:	6145                	addi	sp,sp,48
    8000361c:	8082                	ret
      addr = balloc(ip->dev);
    8000361e:	00092503          	lw	a0,0(s2)
    80003622:	e5dff0ef          	jal	8000347e <balloc>
    80003626:	84aa                	mv	s1,a0
      if (addr) {
    80003628:	dd79                	beqz	a0,80003606 <bmap+0x82>
        a[bn] = addr;
    8000362a:	00a9a023          	sw	a0,0(s3)
        log_write(bp);
    8000362e:	8552                	mv	a0,s4
    80003630:	6af000ef          	jal	800044de <log_write>
    80003634:	bfc9                	j	80003606 <bmap+0x82>
    80003636:	e052                	sd	s4,0(sp)
  panic("bmap: out of range");
    80003638:	00005517          	auipc	a0,0x5
    8000363c:	f2050513          	addi	a0,a0,-224 # 80008558 <etext+0x558>
    80003640:	a08fd0ef          	jal	80000848 <panic>

0000000080003644 <iget>:
{
    80003644:	7179                	addi	sp,sp,-48
    80003646:	f406                	sd	ra,40(sp)
    80003648:	f022                	sd	s0,32(sp)
    8000364a:	ec26                	sd	s1,24(sp)
    8000364c:	e84a                	sd	s2,16(sp)
    8000364e:	e44e                	sd	s3,8(sp)
    80003650:	e052                	sd	s4,0(sp)
    80003652:	1800                	addi	s0,sp,48
    80003654:	89aa                	mv	s3,a0
    80003656:	8a2e                	mv	s4,a1
  acquire(&itable.lock);
    80003658:	0001c517          	auipc	a0,0x1c
    8000365c:	0c850513          	addi	a0,a0,200 # 8001f720 <itable>
    80003660:	ddefd0ef          	jal	80000c3e <acquire>
  empty = 0;
    80003664:	4901                	li	s2,0
  for (ip = &itable.inode[0]; ip < &itable.inode[NINODE]; ip++) {
    80003666:	0001c497          	auipc	s1,0x1c
    8000366a:	0d248493          	addi	s1,s1,210 # 8001f738 <itable+0x18>
    8000366e:	0001e697          	auipc	a3,0x1e
    80003672:	b5a68693          	addi	a3,a3,-1190 # 800211c8 <log>
    80003676:	a819                	j	8000368c <iget+0x48>
    if (empty == 0 && ip->ref == 0) // Remember empty slot.
    80003678:	0017b793          	seqz	a5,a5
    8000367c:	00193713          	seqz	a4,s2
    80003680:	8ff9                	and	a5,a5,a4
    80003682:	eb85                	bnez	a5,800036b2 <iget+0x6e>
  for (ip = &itable.inode[0]; ip < &itable.inode[NINODE]; ip++) {
    80003684:	08848493          	addi	s1,s1,136
    80003688:	02d48763          	beq	s1,a3,800036b6 <iget+0x72>
    if (ip->ref > 0 && ip->dev == dev && ip->inum == inum) {
    8000368c:	449c                	lw	a5,8(s1)
    8000368e:	fef055e3          	blez	a5,80003678 <iget+0x34>
    80003692:	4098                	lw	a4,0(s1)
    80003694:	ff3718e3          	bne	a4,s3,80003684 <iget+0x40>
    80003698:	40d8                	lw	a4,4(s1)
    8000369a:	ff4715e3          	bne	a4,s4,80003684 <iget+0x40>
      ip->ref++;
    8000369e:	2785                	addiw	a5,a5,1
    800036a0:	c49c                	sw	a5,8(s1)
      release(&itable.lock);
    800036a2:	0001c517          	auipc	a0,0x1c
    800036a6:	07e50513          	addi	a0,a0,126 # 8001f720 <itable>
    800036aa:	e18fd0ef          	jal	80000cc2 <release>
      return ip;
    800036ae:	8926                	mv	s2,s1
    800036b0:	a025                	j	800036d8 <iget+0x94>
      empty = ip;
    800036b2:	8926                	mv	s2,s1
    800036b4:	bfc1                	j	80003684 <iget+0x40>
  if (empty == 0)
    800036b6:	02090a63          	beqz	s2,800036ea <iget+0xa6>
  ip->dev = dev;
    800036ba:	01392023          	sw	s3,0(s2)
  ip->inum = inum;
    800036be:	01492223          	sw	s4,4(s2)
  ip->ref = 1;
    800036c2:	4785                	li	a5,1
    800036c4:	00f92423          	sw	a5,8(s2)
  ip->valid = 0;
    800036c8:	04092023          	sw	zero,64(s2)
  release(&itable.lock);
    800036cc:	0001c517          	auipc	a0,0x1c
    800036d0:	05450513          	addi	a0,a0,84 # 8001f720 <itable>
    800036d4:	deefd0ef          	jal	80000cc2 <release>
}
    800036d8:	854a                	mv	a0,s2
    800036da:	70a2                	ld	ra,40(sp)
    800036dc:	7402                	ld	s0,32(sp)
    800036de:	64e2                	ld	s1,24(sp)
    800036e0:	6942                	ld	s2,16(sp)
    800036e2:	69a2                	ld	s3,8(sp)
    800036e4:	6a02                	ld	s4,0(sp)
    800036e6:	6145                	addi	sp,sp,48
    800036e8:	8082                	ret
    panic("iget: no inodes");
    800036ea:	00005517          	auipc	a0,0x5
    800036ee:	e8650513          	addi	a0,a0,-378 # 80008570 <etext+0x570>
    800036f2:	956fd0ef          	jal	80000848 <panic>

00000000800036f6 <iinit>:
{
    800036f6:	7179                	addi	sp,sp,-48
    800036f8:	f406                	sd	ra,40(sp)
    800036fa:	f022                	sd	s0,32(sp)
    800036fc:	ec26                	sd	s1,24(sp)
    800036fe:	e84a                	sd	s2,16(sp)
    80003700:	e44e                	sd	s3,8(sp)
    80003702:	1800                	addi	s0,sp,48
  initlock(&itable.lock, "itable");
    80003704:	00005597          	auipc	a1,0x5
    80003708:	e7c58593          	addi	a1,a1,-388 # 80008580 <etext+0x580>
    8000370c:	0001c517          	auipc	a0,0x1c
    80003710:	01450513          	addi	a0,a0,20 # 8001f720 <itable>
    80003714:	caafd0ef          	jal	80000bbe <initlock>
  for (i = 0; i < NINODE; i++) {
    80003718:	0001c497          	auipc	s1,0x1c
    8000371c:	03048493          	addi	s1,s1,48 # 8001f748 <itable+0x28>
    80003720:	0001e997          	auipc	s3,0x1e
    80003724:	ab898993          	addi	s3,s3,-1352 # 800211d8 <log+0x10>
    initsleeplock(&itable.inode[i].lock, "inode");
    80003728:	00005917          	auipc	s2,0x5
    8000372c:	e6090913          	addi	s2,s2,-416 # 80008588 <etext+0x588>
    80003730:	85ca                	mv	a1,s2
    80003732:	8526                	mv	a0,s1
    80003734:	6df000ef          	jal	80004612 <initsleeplock>
  for (i = 0; i < NINODE; i++) {
    80003738:	08848493          	addi	s1,s1,136
    8000373c:	ff349ae3          	bne	s1,s3,80003730 <iinit+0x3a>
}
    80003740:	70a2                	ld	ra,40(sp)
    80003742:	7402                	ld	s0,32(sp)
    80003744:	64e2                	ld	s1,24(sp)
    80003746:	6942                	ld	s2,16(sp)
    80003748:	69a2                	ld	s3,8(sp)
    8000374a:	6145                	addi	sp,sp,48
    8000374c:	8082                	ret

000000008000374e <ialloc>:
{
    8000374e:	7139                	addi	sp,sp,-64
    80003750:	fc06                	sd	ra,56(sp)
    80003752:	f822                	sd	s0,48(sp)
    80003754:	0080                	addi	s0,sp,64
  for (inum = 1; inum < sb.ninodes; inum++) {
    80003756:	0001c717          	auipc	a4,0x1c
    8000375a:	fb672703          	lw	a4,-74(a4) # 8001f70c <sb+0xc>
    8000375e:	4785                	li	a5,1
    80003760:	06e7f063          	bgeu	a5,a4,800037c0 <ialloc+0x72>
    80003764:	f426                	sd	s1,40(sp)
    80003766:	f04a                	sd	s2,32(sp)
    80003768:	ec4e                	sd	s3,24(sp)
    8000376a:	e852                	sd	s4,16(sp)
    8000376c:	e456                	sd	s5,8(sp)
    8000376e:	e05a                	sd	s6,0(sp)
    80003770:	8aaa                	mv	s5,a0
    80003772:	8b2e                	mv	s6,a1
    80003774:	893e                	mv	s2,a5
    bp = bread(dev, IBLOCK(inum, sb));
    80003776:	0001ca17          	auipc	s4,0x1c
    8000377a:	f8aa0a13          	addi	s4,s4,-118 # 8001f700 <sb>
    8000377e:	00495593          	srli	a1,s2,0x4
    80003782:	018a2783          	lw	a5,24(s4)
    80003786:	9dbd                	addw	a1,a1,a5
    80003788:	8556                	mv	a0,s5
    8000378a:	a95ff0ef          	jal	8000321e <bread>
    8000378e:	84aa                	mv	s1,a0
    dip = (struct dinode *)bp->data + inum % IPB;
    80003790:	05850993          	addi	s3,a0,88
    80003794:	00f97793          	andi	a5,s2,15
    80003798:	079a                	slli	a5,a5,0x6
    8000379a:	99be                	add	s3,s3,a5
    if (dip->type == 0) { // a free inode
    8000379c:	00099783          	lh	a5,0(s3)
    800037a0:	cb9d                	beqz	a5,800037d6 <ialloc+0x88>
    brelse(bp);
    800037a2:	b85ff0ef          	jal	80003326 <brelse>
  for (inum = 1; inum < sb.ninodes; inum++) {
    800037a6:	0905                	addi	s2,s2,1
    800037a8:	00ca2703          	lw	a4,12(s4)
    800037ac:	0009079b          	sext.w	a5,s2
    800037b0:	fce7e7e3          	bltu	a5,a4,8000377e <ialloc+0x30>
    800037b4:	74a2                	ld	s1,40(sp)
    800037b6:	7902                	ld	s2,32(sp)
    800037b8:	69e2                	ld	s3,24(sp)
    800037ba:	6a42                	ld	s4,16(sp)
    800037bc:	6aa2                	ld	s5,8(sp)
    800037be:	6b02                	ld	s6,0(sp)
  printk("ialloc: no inodes\n");
    800037c0:	00005517          	auipc	a0,0x5
    800037c4:	dd050513          	addi	a0,a0,-560 # 80008590 <etext+0x590>
    800037c8:	d49fc0ef          	jal	80000510 <printk>
  return 0;
    800037cc:	4501                	li	a0,0
}
    800037ce:	70e2                	ld	ra,56(sp)
    800037d0:	7442                	ld	s0,48(sp)
    800037d2:	6121                	addi	sp,sp,64
    800037d4:	8082                	ret
      memset(dip, 0, sizeof(*dip));
    800037d6:	04000613          	li	a2,64
    800037da:	4581                	li	a1,0
    800037dc:	854e                	mv	a0,s3
    800037de:	d1cfd0ef          	jal	80000cfa <memset>
      dip->type = type;
    800037e2:	01699023          	sh	s6,0(s3)
      log_write(bp); // mark it allocated on the disk
    800037e6:	8526                	mv	a0,s1
    800037e8:	4f7000ef          	jal	800044de <log_write>
      brelse(bp);
    800037ec:	8526                	mv	a0,s1
    800037ee:	b39ff0ef          	jal	80003326 <brelse>
      return iget(dev, inum);
    800037f2:	0009059b          	sext.w	a1,s2
    800037f6:	8556                	mv	a0,s5
    800037f8:	e4dff0ef          	jal	80003644 <iget>
    800037fc:	74a2                	ld	s1,40(sp)
    800037fe:	7902                	ld	s2,32(sp)
    80003800:	69e2                	ld	s3,24(sp)
    80003802:	6a42                	ld	s4,16(sp)
    80003804:	6aa2                	ld	s5,8(sp)
    80003806:	6b02                	ld	s6,0(sp)
    80003808:	b7d9                	j	800037ce <ialloc+0x80>

000000008000380a <iupdate>:
{
    8000380a:	1101                	addi	sp,sp,-32
    8000380c:	ec06                	sd	ra,24(sp)
    8000380e:	e822                	sd	s0,16(sp)
    80003810:	e426                	sd	s1,8(sp)
    80003812:	e04a                	sd	s2,0(sp)
    80003814:	1000                	addi	s0,sp,32
    80003816:	84aa                	mv	s1,a0
  bp = bread(ip->dev, IBLOCK(ip->inum, sb));
    80003818:	415c                	lw	a5,4(a0)
    8000381a:	0047d79b          	srliw	a5,a5,0x4
    8000381e:	0001c597          	auipc	a1,0x1c
    80003822:	efa5a583          	lw	a1,-262(a1) # 8001f718 <sb+0x18>
    80003826:	9dbd                	addw	a1,a1,a5
    80003828:	4108                	lw	a0,0(a0)
    8000382a:	9f5ff0ef          	jal	8000321e <bread>
    8000382e:	892a                	mv	s2,a0
  dip = (struct dinode *)bp->data + ip->inum % IPB;
    80003830:	05850793          	addi	a5,a0,88
    80003834:	40d8                	lw	a4,4(s1)
    80003836:	8b3d                	andi	a4,a4,15
    80003838:	071a                	slli	a4,a4,0x6
    8000383a:	97ba                	add	a5,a5,a4
  dip->type = ip->type;
    8000383c:	04449703          	lh	a4,68(s1)
    80003840:	00e79023          	sh	a4,0(a5)
  dip->major = ip->major;
    80003844:	04649703          	lh	a4,70(s1)
    80003848:	00e79123          	sh	a4,2(a5)
  dip->minor = ip->minor;
    8000384c:	04849703          	lh	a4,72(s1)
    80003850:	00e79223          	sh	a4,4(a5)
  dip->nlink = ip->nlink;
    80003854:	04a49703          	lh	a4,74(s1)
    80003858:	00e79323          	sh	a4,6(a5)
  dip->size = ip->size;
    8000385c:	44f8                	lw	a4,76(s1)
    8000385e:	c798                	sw	a4,8(a5)
  memmove(dip->addrs, ip->addrs, sizeof(ip->addrs));
    80003860:	03400613          	li	a2,52
    80003864:	05048593          	addi	a1,s1,80
    80003868:	00c78513          	addi	a0,a5,12
    8000386c:	ceafd0ef          	jal	80000d56 <memmove>
  log_write(bp);
    80003870:	854a                	mv	a0,s2
    80003872:	46d000ef          	jal	800044de <log_write>
  brelse(bp);
    80003876:	854a                	mv	a0,s2
    80003878:	aafff0ef          	jal	80003326 <brelse>
}
    8000387c:	60e2                	ld	ra,24(sp)
    8000387e:	6442                	ld	s0,16(sp)
    80003880:	64a2                	ld	s1,8(sp)
    80003882:	6902                	ld	s2,0(sp)
    80003884:	6105                	addi	sp,sp,32
    80003886:	8082                	ret

0000000080003888 <idup>:
{
    80003888:	1101                	addi	sp,sp,-32
    8000388a:	ec06                	sd	ra,24(sp)
    8000388c:	e822                	sd	s0,16(sp)
    8000388e:	e426                	sd	s1,8(sp)
    80003890:	1000                	addi	s0,sp,32
    80003892:	84aa                	mv	s1,a0
  acquire(&itable.lock);
    80003894:	0001c517          	auipc	a0,0x1c
    80003898:	e8c50513          	addi	a0,a0,-372 # 8001f720 <itable>
    8000389c:	ba2fd0ef          	jal	80000c3e <acquire>
  ip->ref++;
    800038a0:	449c                	lw	a5,8(s1)
    800038a2:	2785                	addiw	a5,a5,1
    800038a4:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    800038a6:	0001c517          	auipc	a0,0x1c
    800038aa:	e7a50513          	addi	a0,a0,-390 # 8001f720 <itable>
    800038ae:	c14fd0ef          	jal	80000cc2 <release>
}
    800038b2:	8526                	mv	a0,s1
    800038b4:	60e2                	ld	ra,24(sp)
    800038b6:	6442                	ld	s0,16(sp)
    800038b8:	64a2                	ld	s1,8(sp)
    800038ba:	6105                	addi	sp,sp,32
    800038bc:	8082                	ret

00000000800038be <ilock>:
{
    800038be:	1101                	addi	sp,sp,-32
    800038c0:	ec06                	sd	ra,24(sp)
    800038c2:	e822                	sd	s0,16(sp)
    800038c4:	e426                	sd	s1,8(sp)
    800038c6:	1000                	addi	s0,sp,32
  if (ip == 0 || ip->ref < 1)
    800038c8:	cd19                	beqz	a0,800038e6 <ilock+0x28>
    800038ca:	84aa                	mv	s1,a0
    800038cc:	451c                	lw	a5,8(a0)
    800038ce:	00f05c63          	blez	a5,800038e6 <ilock+0x28>
  acquiresleep(&ip->lock);
    800038d2:	0541                	addi	a0,a0,16
    800038d4:	575000ef          	jal	80004648 <acquiresleep>
  if (ip->valid == 0) {
    800038d8:	40bc                	lw	a5,64(s1)
    800038da:	cf89                	beqz	a5,800038f4 <ilock+0x36>
}
    800038dc:	60e2                	ld	ra,24(sp)
    800038de:	6442                	ld	s0,16(sp)
    800038e0:	64a2                	ld	s1,8(sp)
    800038e2:	6105                	addi	sp,sp,32
    800038e4:	8082                	ret
    800038e6:	e04a                	sd	s2,0(sp)
    panic("ilock");
    800038e8:	00005517          	auipc	a0,0x5
    800038ec:	cc050513          	addi	a0,a0,-832 # 800085a8 <etext+0x5a8>
    800038f0:	f59fc0ef          	jal	80000848 <panic>
    800038f4:	e04a                	sd	s2,0(sp)
    bp = bread(ip->dev, IBLOCK(ip->inum, sb));
    800038f6:	40dc                	lw	a5,4(s1)
    800038f8:	0047d79b          	srliw	a5,a5,0x4
    800038fc:	0001c597          	auipc	a1,0x1c
    80003900:	e1c5a583          	lw	a1,-484(a1) # 8001f718 <sb+0x18>
    80003904:	9dbd                	addw	a1,a1,a5
    80003906:	4088                	lw	a0,0(s1)
    80003908:	917ff0ef          	jal	8000321e <bread>
    8000390c:	892a                	mv	s2,a0
    dip = (struct dinode *)bp->data + ip->inum % IPB;
    8000390e:	05850593          	addi	a1,a0,88
    80003912:	40dc                	lw	a5,4(s1)
    80003914:	8bbd                	andi	a5,a5,15
    80003916:	079a                	slli	a5,a5,0x6
    80003918:	95be                	add	a1,a1,a5
    ip->type = dip->type;
    8000391a:	00059783          	lh	a5,0(a1)
    8000391e:	04f49223          	sh	a5,68(s1)
    ip->major = dip->major;
    80003922:	00259783          	lh	a5,2(a1)
    80003926:	04f49323          	sh	a5,70(s1)
    ip->minor = dip->minor;
    8000392a:	00459783          	lh	a5,4(a1)
    8000392e:	04f49423          	sh	a5,72(s1)
    ip->nlink = dip->nlink;
    80003932:	00659783          	lh	a5,6(a1)
    80003936:	04f49523          	sh	a5,74(s1)
    ip->size = dip->size;
    8000393a:	459c                	lw	a5,8(a1)
    8000393c:	c4fc                	sw	a5,76(s1)
    memmove(ip->addrs, dip->addrs, sizeof(ip->addrs));
    8000393e:	03400613          	li	a2,52
    80003942:	05b1                	addi	a1,a1,12
    80003944:	05048513          	addi	a0,s1,80
    80003948:	c0efd0ef          	jal	80000d56 <memmove>
    brelse(bp);
    8000394c:	854a                	mv	a0,s2
    8000394e:	9d9ff0ef          	jal	80003326 <brelse>
    ip->valid = 1;
    80003952:	4785                	li	a5,1
    80003954:	c0bc                	sw	a5,64(s1)
    if (ip->type == 0)
    80003956:	04449783          	lh	a5,68(s1)
    8000395a:	c399                	beqz	a5,80003960 <ilock+0xa2>
    8000395c:	6902                	ld	s2,0(sp)
    8000395e:	bfbd                	j	800038dc <ilock+0x1e>
      panic("ilock: no type");
    80003960:	00005517          	auipc	a0,0x5
    80003964:	c5050513          	addi	a0,a0,-944 # 800085b0 <etext+0x5b0>
    80003968:	ee1fc0ef          	jal	80000848 <panic>

000000008000396c <iunlock>:
{
    8000396c:	1101                	addi	sp,sp,-32
    8000396e:	ec06                	sd	ra,24(sp)
    80003970:	e822                	sd	s0,16(sp)
    80003972:	e426                	sd	s1,8(sp)
    80003974:	e04a                	sd	s2,0(sp)
    80003976:	1000                	addi	s0,sp,32
  if (ip == 0 || !holdingsleep(&ip->lock) || ip->ref < 1)
    80003978:	c505                	beqz	a0,800039a0 <iunlock+0x34>
    8000397a:	84aa                	mv	s1,a0
    8000397c:	01050913          	addi	s2,a0,16
    80003980:	854a                	mv	a0,s2
    80003982:	553000ef          	jal	800046d4 <holdingsleep>
    80003986:	cd09                	beqz	a0,800039a0 <iunlock+0x34>
    80003988:	449c                	lw	a5,8(s1)
    8000398a:	00f05b63          	blez	a5,800039a0 <iunlock+0x34>
  releasesleep(&ip->lock);
    8000398e:	854a                	mv	a0,s2
    80003990:	50d000ef          	jal	8000469c <releasesleep>
}
    80003994:	60e2                	ld	ra,24(sp)
    80003996:	6442                	ld	s0,16(sp)
    80003998:	64a2                	ld	s1,8(sp)
    8000399a:	6902                	ld	s2,0(sp)
    8000399c:	6105                	addi	sp,sp,32
    8000399e:	8082                	ret
    panic("iunlock");
    800039a0:	00005517          	auipc	a0,0x5
    800039a4:	c2050513          	addi	a0,a0,-992 # 800085c0 <etext+0x5c0>
    800039a8:	ea1fc0ef          	jal	80000848 <panic>

00000000800039ac <itrunc>:

// Truncate inode (discard contents).
// Caller must hold ip->lock.
void
itrunc(struct inode *ip)
{
    800039ac:	7179                	addi	sp,sp,-48
    800039ae:	f406                	sd	ra,40(sp)
    800039b0:	f022                	sd	s0,32(sp)
    800039b2:	ec26                	sd	s1,24(sp)
    800039b4:	e84a                	sd	s2,16(sp)
    800039b6:	e44e                	sd	s3,8(sp)
    800039b8:	1800                	addi	s0,sp,48
    800039ba:	89aa                	mv	s3,a0
  int i, j;
  struct buf *bp;
  uint *a;

  for (i = 0; i < NDIRECT; i++) {
    800039bc:	05050493          	addi	s1,a0,80
    800039c0:	08050913          	addi	s2,a0,128
    800039c4:	a021                	j	800039cc <itrunc+0x20>
    800039c6:	0491                	addi	s1,s1,4
    800039c8:	01248b63          	beq	s1,s2,800039de <itrunc+0x32>
    if (ip->addrs[i]) {
    800039cc:	408c                	lw	a1,0(s1)
    800039ce:	dde5                	beqz	a1,800039c6 <itrunc+0x1a>
      bfree(ip->dev, ip->addrs[i]);
    800039d0:	0009a503          	lw	a0,0(s3)
    800039d4:	a3fff0ef          	jal	80003412 <bfree>
      ip->addrs[i] = 0;
    800039d8:	0004a023          	sw	zero,0(s1)
    800039dc:	b7ed                	j	800039c6 <itrunc+0x1a>
    }
  }

  if (ip->addrs[NDIRECT]) {
    800039de:	0809a583          	lw	a1,128(s3)
    800039e2:	ed89                	bnez	a1,800039fc <itrunc+0x50>
    brelse(bp);
    bfree(ip->dev, ip->addrs[NDIRECT]);
    ip->addrs[NDIRECT] = 0;
  }

  ip->size = 0;
    800039e4:	0409a623          	sw	zero,76(s3)
  iupdate(ip);
    800039e8:	854e                	mv	a0,s3
    800039ea:	e21ff0ef          	jal	8000380a <iupdate>
}
    800039ee:	70a2                	ld	ra,40(sp)
    800039f0:	7402                	ld	s0,32(sp)
    800039f2:	64e2                	ld	s1,24(sp)
    800039f4:	6942                	ld	s2,16(sp)
    800039f6:	69a2                	ld	s3,8(sp)
    800039f8:	6145                	addi	sp,sp,48
    800039fa:	8082                	ret
    800039fc:	e052                	sd	s4,0(sp)
    bp = bread(ip->dev, ip->addrs[NDIRECT]);
    800039fe:	0009a503          	lw	a0,0(s3)
    80003a02:	81dff0ef          	jal	8000321e <bread>
    80003a06:	8a2a                	mv	s4,a0
    for (j = 0; j < NINDIRECT; j++) {
    80003a08:	05850493          	addi	s1,a0,88
    80003a0c:	45850913          	addi	s2,a0,1112
    80003a10:	a021                	j	80003a18 <itrunc+0x6c>
    80003a12:	0491                	addi	s1,s1,4
    80003a14:	01248963          	beq	s1,s2,80003a26 <itrunc+0x7a>
      if (a[j])
    80003a18:	408c                	lw	a1,0(s1)
    80003a1a:	dde5                	beqz	a1,80003a12 <itrunc+0x66>
        bfree(ip->dev, a[j]);
    80003a1c:	0009a503          	lw	a0,0(s3)
    80003a20:	9f3ff0ef          	jal	80003412 <bfree>
    80003a24:	b7fd                	j	80003a12 <itrunc+0x66>
    brelse(bp);
    80003a26:	8552                	mv	a0,s4
    80003a28:	8ffff0ef          	jal	80003326 <brelse>
    bfree(ip->dev, ip->addrs[NDIRECT]);
    80003a2c:	0809a583          	lw	a1,128(s3)
    80003a30:	0009a503          	lw	a0,0(s3)
    80003a34:	9dfff0ef          	jal	80003412 <bfree>
    ip->addrs[NDIRECT] = 0;
    80003a38:	0809a023          	sw	zero,128(s3)
    80003a3c:	6a02                	ld	s4,0(sp)
    80003a3e:	b75d                	j	800039e4 <itrunc+0x38>

0000000080003a40 <iput>:
{
    80003a40:	7179                	addi	sp,sp,-48
    80003a42:	f406                	sd	ra,40(sp)
    80003a44:	f022                	sd	s0,32(sp)
    80003a46:	ec26                	sd	s1,24(sp)
    80003a48:	1800                	addi	s0,sp,48
    80003a4a:	84aa                	mv	s1,a0
  acquire(&itable.lock);
    80003a4c:	0001c517          	auipc	a0,0x1c
    80003a50:	cd450513          	addi	a0,a0,-812 # 8001f720 <itable>
    80003a54:	9eafd0ef          	jal	80000c3e <acquire>
  int last = (ip->ref == 1 && ip->valid && ip->nlink == 0);
    80003a58:	449c                	lw	a5,8(s1)
    80003a5a:	4705                	li	a4,1
    80003a5c:	00e78f63          	beq	a5,a4,80003a7a <iput+0x3a>
  ip->ref--;
    80003a60:	37fd                	addiw	a5,a5,-1
    80003a62:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    80003a64:	0001c517          	auipc	a0,0x1c
    80003a68:	cbc50513          	addi	a0,a0,-836 # 8001f720 <itable>
    80003a6c:	a56fd0ef          	jal	80000cc2 <release>
}
    80003a70:	70a2                	ld	ra,40(sp)
    80003a72:	7402                	ld	s0,32(sp)
    80003a74:	64e2                	ld	s1,24(sp)
    80003a76:	6145                	addi	sp,sp,48
    80003a78:	8082                	ret
  int last = (ip->ref == 1 && ip->valid && ip->nlink == 0);
    80003a7a:	40b8                	lw	a4,64(s1)
    80003a7c:	d375                	beqz	a4,80003a60 <iput+0x20>
    80003a7e:	e84a                	sd	s2,16(sp)
    80003a80:	e052                	sd	s4,0(sp)
  uint dev = ip->dev, inum = ip->inum;
    80003a82:	0004aa03          	lw	s4,0(s1)
    80003a86:	0044a903          	lw	s2,4(s1)
  if (last) {
    80003a8a:	04a49703          	lh	a4,74(s1)
    80003a8e:	ef3d                	bnez	a4,80003b0c <iput+0xcc>
    80003a90:	e44e                	sd	s3,8(sp)
    acquiresleep(&ip->lock);
    80003a92:	01048793          	addi	a5,s1,16
    80003a96:	89be                	mv	s3,a5
    80003a98:	853e                	mv	a0,a5
    80003a9a:	3af000ef          	jal	80004648 <acquiresleep>
    release(&itable.lock);
    80003a9e:	0001c517          	auipc	a0,0x1c
    80003aa2:	c8250513          	addi	a0,a0,-894 # 8001f720 <itable>
    80003aa6:	a1cfd0ef          	jal	80000cc2 <release>
    itrunc(ip); // free the data blocks (type stays nonzero on disk)
    80003aaa:	8526                	mv	a0,s1
    80003aac:	f01ff0ef          	jal	800039ac <itrunc>
    ip->valid = 0;
    80003ab0:	0404a023          	sw	zero,64(s1)
    releasesleep(&ip->lock);
    80003ab4:	854e                	mv	a0,s3
    80003ab6:	3e7000ef          	jal	8000469c <releasesleep>
    acquire(&itable.lock);
    80003aba:	0001c517          	auipc	a0,0x1c
    80003abe:	c6650513          	addi	a0,a0,-922 # 8001f720 <itable>
    80003ac2:	97cfd0ef          	jal	80000c3e <acquire>
  ip->ref--;
    80003ac6:	449c                	lw	a5,8(s1)
    80003ac8:	37fd                	addiw	a5,a5,-1
    80003aca:	c49c                	sw	a5,8(s1)
  release(&itable.lock);
    80003acc:	0001c517          	auipc	a0,0x1c
    80003ad0:	c5450513          	addi	a0,a0,-940 # 8001f720 <itable>
    80003ad4:	9eefd0ef          	jal	80000cc2 <release>
  struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80003ad8:	0049579b          	srliw	a5,s2,0x4
    80003adc:	0001c597          	auipc	a1,0x1c
    80003ae0:	c3c5a583          	lw	a1,-964(a1) # 8001f718 <sb+0x18>
    80003ae4:	9dbd                	addw	a1,a1,a5
    80003ae6:	8552                	mv	a0,s4
    80003ae8:	f36ff0ef          	jal	8000321e <bread>
    80003aec:	84aa                	mv	s1,a0
  struct dinode *dip = (struct dinode *)bp->data + inum % IPB;
    80003aee:	00f97793          	andi	a5,s2,15
  dip->type = 0;
    80003af2:	079a                	slli	a5,a5,0x6
    80003af4:	97aa                	add	a5,a5,a0
    80003af6:	04079c23          	sh	zero,88(a5)
  log_write(bp);
    80003afa:	1e5000ef          	jal	800044de <log_write>
  brelse(bp);
    80003afe:	8526                	mv	a0,s1
    80003b00:	827ff0ef          	jal	80003326 <brelse>
}
    80003b04:	6942                	ld	s2,16(sp)
    80003b06:	69a2                	ld	s3,8(sp)
    80003b08:	6a02                	ld	s4,0(sp)
    80003b0a:	b79d                	j	80003a70 <iput+0x30>
    80003b0c:	6942                	ld	s2,16(sp)
    80003b0e:	6a02                	ld	s4,0(sp)
    80003b10:	bf81                	j	80003a60 <iput+0x20>

0000000080003b12 <iunlockput>:
{
    80003b12:	1101                	addi	sp,sp,-32
    80003b14:	ec06                	sd	ra,24(sp)
    80003b16:	e822                	sd	s0,16(sp)
    80003b18:	e426                	sd	s1,8(sp)
    80003b1a:	1000                	addi	s0,sp,32
    80003b1c:	84aa                	mv	s1,a0
  iunlock(ip);
    80003b1e:	e4fff0ef          	jal	8000396c <iunlock>
  iput(ip);
    80003b22:	8526                	mv	a0,s1
    80003b24:	f1dff0ef          	jal	80003a40 <iput>
}
    80003b28:	60e2                	ld	ra,24(sp)
    80003b2a:	6442                	ld	s0,16(sp)
    80003b2c:	64a2                	ld	s1,8(sp)
    80003b2e:	6105                	addi	sp,sp,32
    80003b30:	8082                	ret

0000000080003b32 <ireclaim>:
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80003b32:	0001c717          	auipc	a4,0x1c
    80003b36:	bda72703          	lw	a4,-1062(a4) # 8001f70c <sb+0xc>
    80003b3a:	4785                	li	a5,1
    80003b3c:	0ae7fe63          	bgeu	a5,a4,80003bf8 <ireclaim+0xc6>
{
    80003b40:	7139                	addi	sp,sp,-64
    80003b42:	fc06                	sd	ra,56(sp)
    80003b44:	f822                	sd	s0,48(sp)
    80003b46:	f426                	sd	s1,40(sp)
    80003b48:	f04a                	sd	s2,32(sp)
    80003b4a:	ec4e                	sd	s3,24(sp)
    80003b4c:	e852                	sd	s4,16(sp)
    80003b4e:	e456                	sd	s5,8(sp)
    80003b50:	e05a                	sd	s6,0(sp)
    80003b52:	0080                	addi	s0,sp,64
    80003b54:	8aaa                	mv	s5,a0
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80003b56:	84be                	mv	s1,a5
    struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80003b58:	0001ca17          	auipc	s4,0x1c
    80003b5c:	ba8a0a13          	addi	s4,s4,-1112 # 8001f700 <sb>
      printk("ireclaim: orphaned inode %d\n", inum);
    80003b60:	00005b17          	auipc	s6,0x5
    80003b64:	a68b0b13          	addi	s6,s6,-1432 # 800085c8 <etext+0x5c8>
    80003b68:	a099                	j	80003bae <ireclaim+0x7c>
    80003b6a:	85ce                	mv	a1,s3
    80003b6c:	855a                	mv	a0,s6
    80003b6e:	9a3fc0ef          	jal	80000510 <printk>
      ip = iget(dev, inum);
    80003b72:	85ce                	mv	a1,s3
    80003b74:	8556                	mv	a0,s5
    80003b76:	acfff0ef          	jal	80003644 <iget>
    80003b7a:	89aa                	mv	s3,a0
    brelse(bp);
    80003b7c:	854a                	mv	a0,s2
    80003b7e:	fa8ff0ef          	jal	80003326 <brelse>
    if (ip) {
    80003b82:	00098f63          	beqz	s3,80003ba0 <ireclaim+0x6e>
      begin_op();
    80003b86:	7aa000ef          	jal	80004330 <begin_op>
      ilock(ip);
    80003b8a:	854e                	mv	a0,s3
    80003b8c:	d33ff0ef          	jal	800038be <ilock>
      iunlock(ip);
    80003b90:	854e                	mv	a0,s3
    80003b92:	ddbff0ef          	jal	8000396c <iunlock>
      iput(ip);
    80003b96:	854e                	mv	a0,s3
    80003b98:	ea9ff0ef          	jal	80003a40 <iput>
      end_op();
    80003b9c:	021000ef          	jal	800043bc <end_op>
  for (int inum = 1; inum < sb.ninodes; inum++) {
    80003ba0:	0485                	addi	s1,s1,1
    80003ba2:	00ca2703          	lw	a4,12(s4)
    80003ba6:	0004879b          	sext.w	a5,s1
    80003baa:	02e7fd63          	bgeu	a5,a4,80003be4 <ireclaim+0xb2>
    80003bae:	0004899b          	sext.w	s3,s1
    struct buf *bp = bread(dev, IBLOCK(inum, sb));
    80003bb2:	0044d593          	srli	a1,s1,0x4
    80003bb6:	018a2783          	lw	a5,24(s4)
    80003bba:	9dbd                	addw	a1,a1,a5
    80003bbc:	8556                	mv	a0,s5
    80003bbe:	e60ff0ef          	jal	8000321e <bread>
    80003bc2:	892a                	mv	s2,a0
    struct dinode *dip = (struct dinode *)bp->data + inum % IPB;
    80003bc4:	05850793          	addi	a5,a0,88
    80003bc8:	00f9f713          	andi	a4,s3,15
    80003bcc:	071a                	slli	a4,a4,0x6
    80003bce:	97ba                	add	a5,a5,a4
    if (dip->type != 0 && dip->nlink == 0) { // is an orphaned inode
    80003bd0:	00079703          	lh	a4,0(a5)
    80003bd4:	c701                	beqz	a4,80003bdc <ireclaim+0xaa>
    80003bd6:	00679783          	lh	a5,6(a5)
    80003bda:	dbc1                	beqz	a5,80003b6a <ireclaim+0x38>
    brelse(bp);
    80003bdc:	854a                	mv	a0,s2
    80003bde:	f48ff0ef          	jal	80003326 <brelse>
    if (ip) {
    80003be2:	bf7d                	j	80003ba0 <ireclaim+0x6e>
}
    80003be4:	70e2                	ld	ra,56(sp)
    80003be6:	7442                	ld	s0,48(sp)
    80003be8:	74a2                	ld	s1,40(sp)
    80003bea:	7902                	ld	s2,32(sp)
    80003bec:	69e2                	ld	s3,24(sp)
    80003bee:	6a42                	ld	s4,16(sp)
    80003bf0:	6aa2                	ld	s5,8(sp)
    80003bf2:	6b02                	ld	s6,0(sp)
    80003bf4:	6121                	addi	sp,sp,64
    80003bf6:	8082                	ret
    80003bf8:	8082                	ret

0000000080003bfa <fsinit>:
{
    80003bfa:	1101                	addi	sp,sp,-32
    80003bfc:	ec06                	sd	ra,24(sp)
    80003bfe:	e822                	sd	s0,16(sp)
    80003c00:	e426                	sd	s1,8(sp)
    80003c02:	e04a                	sd	s2,0(sp)
    80003c04:	1000                	addi	s0,sp,32
    80003c06:	892a                	mv	s2,a0
  bp = bread(dev, 1);
    80003c08:	4585                	li	a1,1
    80003c0a:	e14ff0ef          	jal	8000321e <bread>
    80003c0e:	84aa                	mv	s1,a0
  memmove(sb, bp->data, sizeof(*sb));
    80003c10:	02000613          	li	a2,32
    80003c14:	05850593          	addi	a1,a0,88
    80003c18:	0001c517          	auipc	a0,0x1c
    80003c1c:	ae850513          	addi	a0,a0,-1304 # 8001f700 <sb>
    80003c20:	936fd0ef          	jal	80000d56 <memmove>
  brelse(bp);
    80003c24:	8526                	mv	a0,s1
    80003c26:	f00ff0ef          	jal	80003326 <brelse>
  if (sb.magic != FSMAGIC)
    80003c2a:	0001c717          	auipc	a4,0x1c
    80003c2e:	ad672703          	lw	a4,-1322(a4) # 8001f700 <sb>
    80003c32:	102037b7          	lui	a5,0x10203
    80003c36:	04078793          	addi	a5,a5,64 # 10203040 <_entry-0x6fdfcfc0>
    80003c3a:	02f71263          	bne	a4,a5,80003c5e <fsinit+0x64>
  initlog(dev, &sb);
    80003c3e:	0001c597          	auipc	a1,0x1c
    80003c42:	ac258593          	addi	a1,a1,-1342 # 8001f700 <sb>
    80003c46:	854a                	mv	a0,s2
    80003c48:	666000ef          	jal	800042ae <initlog>
  ireclaim(dev);
    80003c4c:	854a                	mv	a0,s2
    80003c4e:	ee5ff0ef          	jal	80003b32 <ireclaim>
}
    80003c52:	60e2                	ld	ra,24(sp)
    80003c54:	6442                	ld	s0,16(sp)
    80003c56:	64a2                	ld	s1,8(sp)
    80003c58:	6902                	ld	s2,0(sp)
    80003c5a:	6105                	addi	sp,sp,32
    80003c5c:	8082                	ret
    panic("invalid file system");
    80003c5e:	00005517          	auipc	a0,0x5
    80003c62:	98a50513          	addi	a0,a0,-1654 # 800085e8 <etext+0x5e8>
    80003c66:	be3fc0ef          	jal	80000848 <panic>

0000000080003c6a <stati>:

// Copy stat information from inode.
// Caller must hold ip->lock.
void
stati(struct inode *ip, struct stat *st)
{
    80003c6a:	1141                	addi	sp,sp,-16
    80003c6c:	e406                	sd	ra,8(sp)
    80003c6e:	e022                	sd	s0,0(sp)
    80003c70:	0800                	addi	s0,sp,16
  st->dev = ip->dev;
    80003c72:	411c                	lw	a5,0(a0)
    80003c74:	c19c                	sw	a5,0(a1)
  st->ino = ip->inum;
    80003c76:	415c                	lw	a5,4(a0)
    80003c78:	c1dc                	sw	a5,4(a1)
  st->type = ip->type;
    80003c7a:	04451783          	lh	a5,68(a0)
    80003c7e:	00f59423          	sh	a5,8(a1)
  st->nlink = ip->nlink;
    80003c82:	04a51783          	lh	a5,74(a0)
    80003c86:	00f59523          	sh	a5,10(a1)
  st->size = ip->size;
    80003c8a:	04c56783          	lwu	a5,76(a0)
    80003c8e:	e99c                	sd	a5,16(a1)
}
    80003c90:	60a2                	ld	ra,8(sp)
    80003c92:	6402                	ld	s0,0(sp)
    80003c94:	0141                	addi	sp,sp,16
    80003c96:	8082                	ret

0000000080003c98 <readi>:
readi(struct inode *ip, int user_dst, uint64 dst, uint off, uint n)
{
  uint tot, m;
  struct buf *bp;

  if (off > ip->size || off + n < off)
    80003c98:	457c                	lw	a5,76(a0)
    80003c9a:	0ed7e663          	bltu	a5,a3,80003d86 <readi+0xee>
{
    80003c9e:	7159                	addi	sp,sp,-112
    80003ca0:	f486                	sd	ra,104(sp)
    80003ca2:	f0a2                	sd	s0,96(sp)
    80003ca4:	eca6                	sd	s1,88(sp)
    80003ca6:	e0d2                	sd	s4,64(sp)
    80003ca8:	fc56                	sd	s5,56(sp)
    80003caa:	f85a                	sd	s6,48(sp)
    80003cac:	f45e                	sd	s7,40(sp)
    80003cae:	1880                	addi	s0,sp,112
    80003cb0:	8b2a                	mv	s6,a0
    80003cb2:	8bae                	mv	s7,a1
    80003cb4:	8a32                	mv	s4,a2
    80003cb6:	84b6                	mv	s1,a3
    80003cb8:	8aba                	mv	s5,a4
  if (off > ip->size || off + n < off)
    80003cba:	9f35                	addw	a4,a4,a3
    return 0;
    80003cbc:	4501                	li	a0,0
  if (off > ip->size || off + n < off)
    80003cbe:	0ad76b63          	bltu	a4,a3,80003d74 <readi+0xdc>
    80003cc2:	e4ce                	sd	s3,72(sp)
  if (off + n > ip->size)
    80003cc4:	00e7f463          	bgeu	a5,a4,80003ccc <readi+0x34>
    n = ip->size - off;
    80003cc8:	40d78abb          	subw	s5,a5,a3

  for (tot = 0; tot < n; tot += m, off += m, dst += m) {
    80003ccc:	080a8b63          	beqz	s5,80003d62 <readi+0xca>
    80003cd0:	e8ca                	sd	s2,80(sp)
    80003cd2:	f062                	sd	s8,32(sp)
    80003cd4:	ec66                	sd	s9,24(sp)
    80003cd6:	e86a                	sd	s10,16(sp)
    80003cd8:	e46e                	sd	s11,8(sp)
    80003cda:	4981                	li	s3,0
    uint addr = bmap(ip, off / BSIZE);
    if (addr == 0)
      break;
    bp = bread(ip->dev, addr);
    m = min(n - tot, BSIZE - off % BSIZE);
    80003cdc:	40000c93          	li	s9,1024
    if (either_copyout(user_dst, dst, bp->data + (off % BSIZE), m) == -1) {
    80003ce0:	5c7d                	li	s8,-1
    80003ce2:	a80d                	j	80003d14 <readi+0x7c>
    80003ce4:	020d1d93          	slli	s11,s10,0x20
    80003ce8:	020ddd93          	srli	s11,s11,0x20
    80003cec:	05890613          	addi	a2,s2,88
    80003cf0:	86ee                	mv	a3,s11
    80003cf2:	963e                	add	a2,a2,a5
    80003cf4:	85d2                	mv	a1,s4
    80003cf6:	855e                	mv	a0,s7
    80003cf8:	e70fe0ef          	jal	80002368 <either_copyout>
    80003cfc:	05850363          	beq	a0,s8,80003d42 <readi+0xaa>
      brelse(bp);
      tot = -1;
      break;
    }
    brelse(bp);
    80003d00:	854a                	mv	a0,s2
    80003d02:	e24ff0ef          	jal	80003326 <brelse>
  for (tot = 0; tot < n; tot += m, off += m, dst += m) {
    80003d06:	013d09bb          	addw	s3,s10,s3
    80003d0a:	009d04bb          	addw	s1,s10,s1
    80003d0e:	9a6e                	add	s4,s4,s11
    80003d10:	0559f363          	bgeu	s3,s5,80003d56 <readi+0xbe>
    uint addr = bmap(ip, off / BSIZE);
    80003d14:	00a4d59b          	srliw	a1,s1,0xa
    80003d18:	855a                	mv	a0,s6
    80003d1a:	86bff0ef          	jal	80003584 <bmap>
    80003d1e:	85aa                	mv	a1,a0
    if (addr == 0)
    80003d20:	c139                	beqz	a0,80003d66 <readi+0xce>
    bp = bread(ip->dev, addr);
    80003d22:	000b2503          	lw	a0,0(s6)
    80003d26:	cf8ff0ef          	jal	8000321e <bread>
    80003d2a:	892a                	mv	s2,a0
    m = min(n - tot, BSIZE - off % BSIZE);
    80003d2c:	3ff4f793          	andi	a5,s1,1023
    80003d30:	40fc873b          	subw	a4,s9,a5
    80003d34:	413a86bb          	subw	a3,s5,s3
    80003d38:	8d3a                	mv	s10,a4
    80003d3a:	fae6f5e3          	bgeu	a3,a4,80003ce4 <readi+0x4c>
    80003d3e:	8d36                	mv	s10,a3
    80003d40:	b755                	j	80003ce4 <readi+0x4c>
      brelse(bp);
    80003d42:	854a                	mv	a0,s2
    80003d44:	de2ff0ef          	jal	80003326 <brelse>
      tot = -1;
    80003d48:	59fd                	li	s3,-1
      break;
    80003d4a:	6946                	ld	s2,80(sp)
    80003d4c:	7c02                	ld	s8,32(sp)
    80003d4e:	6ce2                	ld	s9,24(sp)
    80003d50:	6d42                	ld	s10,16(sp)
    80003d52:	6da2                	ld	s11,8(sp)
    80003d54:	a831                	j	80003d70 <readi+0xd8>
    80003d56:	6946                	ld	s2,80(sp)
    80003d58:	7c02                	ld	s8,32(sp)
    80003d5a:	6ce2                	ld	s9,24(sp)
    80003d5c:	6d42                	ld	s10,16(sp)
    80003d5e:	6da2                	ld	s11,8(sp)
    80003d60:	a801                	j	80003d70 <readi+0xd8>
  for (tot = 0; tot < n; tot += m, off += m, dst += m) {
    80003d62:	89d6                	mv	s3,s5
    80003d64:	a031                	j	80003d70 <readi+0xd8>
    80003d66:	6946                	ld	s2,80(sp)
    80003d68:	7c02                	ld	s8,32(sp)
    80003d6a:	6ce2                	ld	s9,24(sp)
    80003d6c:	6d42                	ld	s10,16(sp)
    80003d6e:	6da2                	ld	s11,8(sp)
  }
  return tot;
    80003d70:	854e                	mv	a0,s3
    80003d72:	69a6                	ld	s3,72(sp)
}
    80003d74:	70a6                	ld	ra,104(sp)
    80003d76:	7406                	ld	s0,96(sp)
    80003d78:	64e6                	ld	s1,88(sp)
    80003d7a:	6a06                	ld	s4,64(sp)
    80003d7c:	7ae2                	ld	s5,56(sp)
    80003d7e:	7b42                	ld	s6,48(sp)
    80003d80:	7ba2                	ld	s7,40(sp)
    80003d82:	6165                	addi	sp,sp,112
    80003d84:	8082                	ret
    return 0;
    80003d86:	4501                	li	a0,0
}
    80003d88:	8082                	ret

0000000080003d8a <writei>:
writei(struct inode *ip, int user_src, uint64 src, uint off, uint n)
{
  uint tot, m;
  struct buf *bp;

  if (off > ip->size || off + n < off)
    80003d8a:	457c                	lw	a5,76(a0)
    80003d8c:	10d7e163          	bltu	a5,a3,80003e8e <writei+0x104>
{
    80003d90:	7159                	addi	sp,sp,-112
    80003d92:	f486                	sd	ra,104(sp)
    80003d94:	f0a2                	sd	s0,96(sp)
    80003d96:	e8ca                	sd	s2,80(sp)
    80003d98:	e0d2                	sd	s4,64(sp)
    80003d9a:	fc56                	sd	s5,56(sp)
    80003d9c:	f85a                	sd	s6,48(sp)
    80003d9e:	f45e                	sd	s7,40(sp)
    80003da0:	1880                	addi	s0,sp,112
    80003da2:	8aaa                	mv	s5,a0
    80003da4:	8bae                	mv	s7,a1
    80003da6:	8a32                	mv	s4,a2
    80003da8:	8936                	mv	s2,a3
    80003daa:	8b3a                	mv	s6,a4
  if (off > ip->size || off + n < off)
    80003dac:	9f35                	addw	a4,a4,a3
    return -1;
  if (off + n > MAXFILE * BSIZE)
    80003dae:	000437b7          	lui	a5,0x43
    80003db2:	00e7b7b3          	sltu	a5,a5,a4
  if (off > ip->size || off + n < off)
    80003db6:	00d73733          	sltu	a4,a4,a3
  if (off + n > MAXFILE * BSIZE)
    80003dba:	8fd9                	or	a5,a5,a4
    80003dbc:	ef91                	bnez	a5,80003dd8 <writei+0x4e>
    80003dbe:	e4ce                	sd	s3,72(sp)
    return -1;

  for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80003dc0:	0a0b0f63          	beqz	s6,80003e7e <writei+0xf4>
    80003dc4:	eca6                	sd	s1,88(sp)
    80003dc6:	f062                	sd	s8,32(sp)
    80003dc8:	ec66                	sd	s9,24(sp)
    80003dca:	e86a                	sd	s10,16(sp)
    80003dcc:	e46e                	sd	s11,8(sp)
    80003dce:	4981                	li	s3,0
    uint addr = bmap(ip, off / BSIZE);
    if (addr == 0)
      break;
    bp = bread(ip->dev, addr);
    m = min(n - tot, BSIZE - off % BSIZE);
    80003dd0:	40000c93          	li	s9,1024
    if (either_copyin(bp->data + (off % BSIZE), user_src, src, m) == -1) {
    80003dd4:	5c7d                	li	s8,-1
    80003dd6:	a835                	j	80003e12 <writei+0x88>
    return -1;
    80003dd8:	557d                	li	a0,-1
    80003dda:	a849                	j	80003e6c <writei+0xe2>
    if (either_copyin(bp->data + (off % BSIZE), user_src, src, m) == -1) {
    80003ddc:	020d1d93          	slli	s11,s10,0x20
    80003de0:	020ddd93          	srli	s11,s11,0x20
    80003de4:	05848513          	addi	a0,s1,88
    80003de8:	86ee                	mv	a3,s11
    80003dea:	8652                	mv	a2,s4
    80003dec:	85de                	mv	a1,s7
    80003dee:	953e                	add	a0,a0,a5
    80003df0:	dc4fe0ef          	jal	800023b4 <either_copyin>
    80003df4:	05850663          	beq	a0,s8,80003e40 <writei+0xb6>
      // Might have partially updated the block, so we need to log it.
      log_write(bp);
      brelse(bp);
      break;
    }
    log_write(bp);
    80003df8:	8526                	mv	a0,s1
    80003dfa:	6e4000ef          	jal	800044de <log_write>
    brelse(bp);
    80003dfe:	8526                	mv	a0,s1
    80003e00:	d26ff0ef          	jal	80003326 <brelse>
  for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80003e04:	013d09bb          	addw	s3,s10,s3
    80003e08:	012d093b          	addw	s2,s10,s2
    80003e0c:	9a6e                	add	s4,s4,s11
    80003e0e:	0369ff63          	bgeu	s3,s6,80003e4c <writei+0xc2>
    uint addr = bmap(ip, off / BSIZE);
    80003e12:	00a9559b          	srliw	a1,s2,0xa
    80003e16:	8556                	mv	a0,s5
    80003e18:	f6cff0ef          	jal	80003584 <bmap>
    80003e1c:	85aa                	mv	a1,a0
    if (addr == 0)
    80003e1e:	c51d                	beqz	a0,80003e4c <writei+0xc2>
    bp = bread(ip->dev, addr);
    80003e20:	000aa503          	lw	a0,0(s5)
    80003e24:	bfaff0ef          	jal	8000321e <bread>
    80003e28:	84aa                	mv	s1,a0
    m = min(n - tot, BSIZE - off % BSIZE);
    80003e2a:	3ff97793          	andi	a5,s2,1023
    80003e2e:	40fc873b          	subw	a4,s9,a5
    80003e32:	413b06bb          	subw	a3,s6,s3
    80003e36:	8d3a                	mv	s10,a4
    80003e38:	fae6f2e3          	bgeu	a3,a4,80003ddc <writei+0x52>
    80003e3c:	8d36                	mv	s10,a3
    80003e3e:	bf79                	j	80003ddc <writei+0x52>
      log_write(bp);
    80003e40:	8526                	mv	a0,s1
    80003e42:	69c000ef          	jal	800044de <log_write>
      brelse(bp);
    80003e46:	8526                	mv	a0,s1
    80003e48:	cdeff0ef          	jal	80003326 <brelse>
  }

  if (off > ip->size)
    80003e4c:	04caa783          	lw	a5,76(s5)
    80003e50:	0327f963          	bgeu	a5,s2,80003e82 <writei+0xf8>
    ip->size = off;
    80003e54:	052aa623          	sw	s2,76(s5)
    80003e58:	64e6                	ld	s1,88(sp)
    80003e5a:	7c02                	ld	s8,32(sp)
    80003e5c:	6ce2                	ld	s9,24(sp)
    80003e5e:	6d42                	ld	s10,16(sp)
    80003e60:	6da2                	ld	s11,8(sp)

  // write the i-node back to disk even if the size didn't change
  // because the loop above might have called bmap() and added a new
  // block to ip->addrs[].
  iupdate(ip);
    80003e62:	8556                	mv	a0,s5
    80003e64:	9a7ff0ef          	jal	8000380a <iupdate>

  return tot;
    80003e68:	854e                	mv	a0,s3
    80003e6a:	69a6                	ld	s3,72(sp)
}
    80003e6c:	70a6                	ld	ra,104(sp)
    80003e6e:	7406                	ld	s0,96(sp)
    80003e70:	6946                	ld	s2,80(sp)
    80003e72:	6a06                	ld	s4,64(sp)
    80003e74:	7ae2                	ld	s5,56(sp)
    80003e76:	7b42                	ld	s6,48(sp)
    80003e78:	7ba2                	ld	s7,40(sp)
    80003e7a:	6165                	addi	sp,sp,112
    80003e7c:	8082                	ret
  for (tot = 0; tot < n; tot += m, off += m, src += m) {
    80003e7e:	89da                	mv	s3,s6
    80003e80:	b7cd                	j	80003e62 <writei+0xd8>
    80003e82:	64e6                	ld	s1,88(sp)
    80003e84:	7c02                	ld	s8,32(sp)
    80003e86:	6ce2                	ld	s9,24(sp)
    80003e88:	6d42                	ld	s10,16(sp)
    80003e8a:	6da2                	ld	s11,8(sp)
    80003e8c:	bfd9                	j	80003e62 <writei+0xd8>
    return -1;
    80003e8e:	557d                	li	a0,-1
}
    80003e90:	8082                	ret

0000000080003e92 <namecmp>:

// Directories

int
namecmp(const char *s, const char *t)
{
    80003e92:	1141                	addi	sp,sp,-16
    80003e94:	e406                	sd	ra,8(sp)
    80003e96:	e022                	sd	s0,0(sp)
    80003e98:	0800                	addi	s0,sp,16
  return strncmp(s, t, DIRSIZ);
    80003e9a:	4639                	li	a2,14
    80003e9c:	f2ffc0ef          	jal	80000dca <strncmp>
}
    80003ea0:	60a2                	ld	ra,8(sp)
    80003ea2:	6402                	ld	s0,0(sp)
    80003ea4:	0141                	addi	sp,sp,16
    80003ea6:	8082                	ret

0000000080003ea8 <dirlookup>:

// Look for a directory entry in a directory.
// If found, set *poff to byte offset of entry.
struct inode *
dirlookup(struct inode *dp, char *name, uint *poff)
{
    80003ea8:	711d                	addi	sp,sp,-96
    80003eaa:	ec86                	sd	ra,88(sp)
    80003eac:	e8a2                	sd	s0,80(sp)
    80003eae:	e4a6                	sd	s1,72(sp)
    80003eb0:	e0ca                	sd	s2,64(sp)
    80003eb2:	fc4e                	sd	s3,56(sp)
    80003eb4:	f852                	sd	s4,48(sp)
    80003eb6:	f456                	sd	s5,40(sp)
    80003eb8:	f05a                	sd	s6,32(sp)
    80003eba:	ec5e                	sd	s7,24(sp)
    80003ebc:	1080                	addi	s0,sp,96
  uint off, inum;
  struct dirent de;

  if (dp->type != T_DIR)
    80003ebe:	04451703          	lh	a4,68(a0)
    80003ec2:	4785                	li	a5,1
    80003ec4:	02f71963          	bne	a4,a5,80003ef6 <dirlookup+0x4e>
    80003ec8:	892a                	mv	s2,a0
    80003eca:	8aae                	mv	s5,a1
    80003ecc:	8bb2                	mv	s7,a2
    panic("dirlookup not DIR");

  for (off = 0; off < dp->size; off += sizeof(de)) {
    80003ece:	457c                	lw	a5,76(a0)
    80003ed0:	4481                	li	s1,0
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80003ed2:	fa040a13          	addi	s4,s0,-96
    80003ed6:	49c1                	li	s3,16
      panic("dirlookup read");
    if (de.inum == 0)
      continue;
    if (namecmp(name, de.name) == 0) {
    80003ed8:	fa240b13          	addi	s6,s0,-94
  for (off = 0; off < dp->size; off += sizeof(de)) {
    80003edc:	ef95                	bnez	a5,80003f18 <dirlookup+0x70>
      inum = de.inum;
      return iget(dp->dev, inum);
    }
  }

  return 0;
    80003ede:	4501                	li	a0,0
}
    80003ee0:	60e6                	ld	ra,88(sp)
    80003ee2:	6446                	ld	s0,80(sp)
    80003ee4:	64a6                	ld	s1,72(sp)
    80003ee6:	6906                	ld	s2,64(sp)
    80003ee8:	79e2                	ld	s3,56(sp)
    80003eea:	7a42                	ld	s4,48(sp)
    80003eec:	7aa2                	ld	s5,40(sp)
    80003eee:	7b02                	ld	s6,32(sp)
    80003ef0:	6be2                	ld	s7,24(sp)
    80003ef2:	6125                	addi	sp,sp,96
    80003ef4:	8082                	ret
    panic("dirlookup not DIR");
    80003ef6:	00004517          	auipc	a0,0x4
    80003efa:	70a50513          	addi	a0,a0,1802 # 80008600 <etext+0x600>
    80003efe:	94bfc0ef          	jal	80000848 <panic>
      panic("dirlookup read");
    80003f02:	00004517          	auipc	a0,0x4
    80003f06:	71650513          	addi	a0,a0,1814 # 80008618 <etext+0x618>
    80003f0a:	93ffc0ef          	jal	80000848 <panic>
  for (off = 0; off < dp->size; off += sizeof(de)) {
    80003f0e:	24c1                	addiw	s1,s1,16
    80003f10:	04c92783          	lw	a5,76(s2)
    80003f14:	fcf4f5e3          	bgeu	s1,a5,80003ede <dirlookup+0x36>
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80003f18:	874e                	mv	a4,s3
    80003f1a:	86a6                	mv	a3,s1
    80003f1c:	8652                	mv	a2,s4
    80003f1e:	4581                	li	a1,0
    80003f20:	854a                	mv	a0,s2
    80003f22:	d77ff0ef          	jal	80003c98 <readi>
    80003f26:	fd351ee3          	bne	a0,s3,80003f02 <dirlookup+0x5a>
    if (de.inum == 0)
    80003f2a:	fa045783          	lhu	a5,-96(s0)
    80003f2e:	d3e5                	beqz	a5,80003f0e <dirlookup+0x66>
    if (namecmp(name, de.name) == 0) {
    80003f30:	85da                	mv	a1,s6
    80003f32:	8556                	mv	a0,s5
    80003f34:	f5fff0ef          	jal	80003e92 <namecmp>
    80003f38:	f979                	bnez	a0,80003f0e <dirlookup+0x66>
      if (poff)
    80003f3a:	000b8463          	beqz	s7,80003f42 <dirlookup+0x9a>
        *poff = off;
    80003f3e:	009ba023          	sw	s1,0(s7)
      return iget(dp->dev, inum);
    80003f42:	fa045583          	lhu	a1,-96(s0)
    80003f46:	00092503          	lw	a0,0(s2)
    80003f4a:	efaff0ef          	jal	80003644 <iget>
    80003f4e:	bf49                	j	80003ee0 <dirlookup+0x38>

0000000080003f50 <namex>:
// If parent != 0, return the inode for the parent and copy the final
// path element into name, which must have room for DIRSIZ bytes.
// Must be called inside a transaction since it calls iput().
static struct inode *
namex(char *path, int nameiparent, char *name)
{
    80003f50:	711d                	addi	sp,sp,-96
    80003f52:	ec86                	sd	ra,88(sp)
    80003f54:	e8a2                	sd	s0,80(sp)
    80003f56:	e4a6                	sd	s1,72(sp)
    80003f58:	e0ca                	sd	s2,64(sp)
    80003f5a:	fc4e                	sd	s3,56(sp)
    80003f5c:	f852                	sd	s4,48(sp)
    80003f5e:	f456                	sd	s5,40(sp)
    80003f60:	f05a                	sd	s6,32(sp)
    80003f62:	ec5e                	sd	s7,24(sp)
    80003f64:	e862                	sd	s8,16(sp)
    80003f66:	e466                	sd	s9,8(sp)
    80003f68:	e06a                	sd	s10,0(sp)
    80003f6a:	1080                	addi	s0,sp,96
    80003f6c:	84aa                	mv	s1,a0
    80003f6e:	8b2e                	mv	s6,a1
    80003f70:	8ab2                	mv	s5,a2
  struct inode *ip, *next;

  if (*path == '/')
    80003f72:	00054703          	lbu	a4,0(a0)
    80003f76:	02f00793          	li	a5,47
    80003f7a:	00f70f63          	beq	a4,a5,80003f98 <namex+0x48>
    ip = iget(ROOTDEV, ROOTINO);
  else
    ip = idup(myproc()->cwd);
    80003f7e:	9a3fd0ef          	jal	80001920 <myproc>
    80003f82:	15053503          	ld	a0,336(a0)
    80003f86:	903ff0ef          	jal	80003888 <idup>
    80003f8a:	8a2a                	mv	s4,a0
  while (*path == '/')
    80003f8c:	02f00993          	li	s3,47
  if (len >= DIRSIZ)
    80003f90:	4c35                	li	s8,13
    memmove(name, s, DIRSIZ);
    80003f92:	4cb9                	li	s9,14

  while ((path = skipelem(path, name)) != 0) {
    ilock(ip);
    if (ip->type != T_DIR) {
    80003f94:	4b85                	li	s7,1
    80003f96:	a075                	j	80004042 <namex+0xf2>
    ip = iget(ROOTDEV, ROOTINO);
    80003f98:	4585                	li	a1,1
    80003f9a:	852e                	mv	a0,a1
    80003f9c:	ea8ff0ef          	jal	80003644 <iget>
    80003fa0:	8a2a                	mv	s4,a0
    80003fa2:	b7ed                	j	80003f8c <namex+0x3c>
      iunlockput(ip);
    80003fa4:	8552                	mv	a0,s4
    80003fa6:	b6dff0ef          	jal	80003b12 <iunlockput>
      return 0;
    80003faa:	4a01                	li	s4,0
  if (nameiparent) {
    iput(ip);
    return 0;
  }
  return ip;
}
    80003fac:	8552                	mv	a0,s4
    80003fae:	60e6                	ld	ra,88(sp)
    80003fb0:	6446                	ld	s0,80(sp)
    80003fb2:	64a6                	ld	s1,72(sp)
    80003fb4:	6906                	ld	s2,64(sp)
    80003fb6:	79e2                	ld	s3,56(sp)
    80003fb8:	7a42                	ld	s4,48(sp)
    80003fba:	7aa2                	ld	s5,40(sp)
    80003fbc:	7b02                	ld	s6,32(sp)
    80003fbe:	6be2                	ld	s7,24(sp)
    80003fc0:	6c42                	ld	s8,16(sp)
    80003fc2:	6ca2                	ld	s9,8(sp)
    80003fc4:	6d02                	ld	s10,0(sp)
    80003fc6:	6125                	addi	sp,sp,96
    80003fc8:	8082                	ret
      iunlockput(ip);
    80003fca:	8552                	mv	a0,s4
    80003fcc:	b47ff0ef          	jal	80003b12 <iunlockput>
      return 0;
    80003fd0:	bfe9                	j	80003faa <namex+0x5a>
      iunlock(ip);
    80003fd2:	8552                	mv	a0,s4
    80003fd4:	999ff0ef          	jal	8000396c <iunlock>
      return ip;
    80003fd8:	bfd1                	j	80003fac <namex+0x5c>
      iunlockput(ip);
    80003fda:	8552                	mv	a0,s4
    80003fdc:	b37ff0ef          	jal	80003b12 <iunlockput>
      return 0;
    80003fe0:	8a4a                	mv	s4,s2
    80003fe2:	b7e9                	j	80003fac <namex+0x5c>
  while (*path != '/' && *path != 0)
    80003fe4:	8926                	mv	s2,s1
  len = path - s;
    80003fe6:	4d01                	li	s10,0
    80003fe8:	4601                	li	a2,0
    memmove(name, s, len);
    80003fea:	2601                	sext.w	a2,a2
    80003fec:	85a6                	mv	a1,s1
    80003fee:	8556                	mv	a0,s5
    80003ff0:	d67fc0ef          	jal	80000d56 <memmove>
    name[len] = 0;
    80003ff4:	9d56                	add	s10,s10,s5
    80003ff6:	000d0023          	sb	zero,0(s10)
    80003ffa:	84ca                	mv	s1,s2
  while (*path == '/')
    80003ffc:	0004c783          	lbu	a5,0(s1)
    80004000:	01379763          	bne	a5,s3,8000400e <namex+0xbe>
    path++;
    80004004:	0485                	addi	s1,s1,1
  while (*path == '/')
    80004006:	0004c783          	lbu	a5,0(s1)
    8000400a:	ff378de3          	beq	a5,s3,80004004 <namex+0xb4>
    ilock(ip);
    8000400e:	8552                	mv	a0,s4
    80004010:	8afff0ef          	jal	800038be <ilock>
    if (ip->type != T_DIR) {
    80004014:	044a1783          	lh	a5,68(s4)
    80004018:	f97796e3          	bne	a5,s7,80003fa4 <namex+0x54>
    if (ip->nlink == 0) {
    8000401c:	04aa1783          	lh	a5,74(s4)
    80004020:	d7cd                	beqz	a5,80003fca <namex+0x7a>
    if (nameiparent && *path == '\0') {
    80004022:	000b0563          	beqz	s6,8000402c <namex+0xdc>
    80004026:	0004c783          	lbu	a5,0(s1)
    8000402a:	d7c5                	beqz	a5,80003fd2 <namex+0x82>
    if ((next = dirlookup(ip, name, 0)) == 0) {
    8000402c:	4601                	li	a2,0
    8000402e:	85d6                	mv	a1,s5
    80004030:	8552                	mv	a0,s4
    80004032:	e77ff0ef          	jal	80003ea8 <dirlookup>
    80004036:	892a                	mv	s2,a0
    80004038:	d14d                	beqz	a0,80003fda <namex+0x8a>
    iunlockput(ip);
    8000403a:	8552                	mv	a0,s4
    8000403c:	ad7ff0ef          	jal	80003b12 <iunlockput>
    ip = next;
    80004040:	8a4a                	mv	s4,s2
  while (*path == '/')
    80004042:	0004c783          	lbu	a5,0(s1)
    80004046:	01379763          	bne	a5,s3,80004054 <namex+0x104>
    path++;
    8000404a:	0485                	addi	s1,s1,1
  while (*path == '/')
    8000404c:	0004c783          	lbu	a5,0(s1)
    80004050:	ff378de3          	beq	a5,s3,8000404a <namex+0xfa>
  if (*path == 0)
    80004054:	c7a1                	beqz	a5,8000409c <namex+0x14c>
  while (*path != '/' && *path != 0)
    80004056:	0004c703          	lbu	a4,0(s1)
    8000405a:	fd170793          	addi	a5,a4,-47
    8000405e:	00f037b3          	snez	a5,a5
    80004062:	00e03733          	snez	a4,a4
    80004066:	8ff9                	and	a5,a5,a4
    80004068:	dfb5                	beqz	a5,80003fe4 <namex+0x94>
    8000406a:	8926                	mv	s2,s1
    path++;
    8000406c:	0905                	addi	s2,s2,1
  while (*path != '/' && *path != 0)
    8000406e:	00094703          	lbu	a4,0(s2)
    80004072:	fd170793          	addi	a5,a4,-47
    80004076:	00f037b3          	snez	a5,a5
    8000407a:	00e03733          	snez	a4,a4
    8000407e:	8ff9                	and	a5,a5,a4
    80004080:	f7f5                	bnez	a5,8000406c <namex+0x11c>
  len = path - s;
    80004082:	40990633          	sub	a2,s2,s1
    80004086:	00060d1b          	sext.w	s10,a2
  if (len >= DIRSIZ)
    8000408a:	f7ac50e3          	bge	s8,s10,80003fea <namex+0x9a>
    memmove(name, s, DIRSIZ);
    8000408e:	8666                	mv	a2,s9
    80004090:	85a6                	mv	a1,s1
    80004092:	8556                	mv	a0,s5
    80004094:	cc3fc0ef          	jal	80000d56 <memmove>
    80004098:	84ca                	mv	s1,s2
    8000409a:	b78d                	j	80003ffc <namex+0xac>
  if (nameiparent) {
    8000409c:	f00b08e3          	beqz	s6,80003fac <namex+0x5c>
    iput(ip);
    800040a0:	8552                	mv	a0,s4
    800040a2:	99fff0ef          	jal	80003a40 <iput>
    return 0;
    800040a6:	b711                	j	80003faa <namex+0x5a>

00000000800040a8 <dirlink>:
{
    800040a8:	715d                	addi	sp,sp,-80
    800040aa:	e486                	sd	ra,72(sp)
    800040ac:	e0a2                	sd	s0,64(sp)
    800040ae:	f84a                	sd	s2,48(sp)
    800040b0:	ec56                	sd	s5,24(sp)
    800040b2:	e85a                	sd	s6,16(sp)
    800040b4:	0880                	addi	s0,sp,80
    800040b6:	892a                	mv	s2,a0
    800040b8:	8aae                	mv	s5,a1
    800040ba:	8b32                	mv	s6,a2
  if ((ip = dirlookup(dp, name, 0)) != 0) {
    800040bc:	4601                	li	a2,0
    800040be:	debff0ef          	jal	80003ea8 <dirlookup>
    800040c2:	ed1d                	bnez	a0,80004100 <dirlink+0x58>
    800040c4:	fc26                	sd	s1,56(sp)
  for (off = 0; off < dp->size; off += sizeof(de)) {
    800040c6:	04c92483          	lw	s1,76(s2)
    800040ca:	c4b9                	beqz	s1,80004118 <dirlink+0x70>
    800040cc:	f44e                	sd	s3,40(sp)
    800040ce:	f052                	sd	s4,32(sp)
    800040d0:	4481                	li	s1,0
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    800040d2:	fb040a13          	addi	s4,s0,-80
    800040d6:	49c1                	li	s3,16
    800040d8:	874e                	mv	a4,s3
    800040da:	86a6                	mv	a3,s1
    800040dc:	8652                	mv	a2,s4
    800040de:	4581                	li	a1,0
    800040e0:	854a                	mv	a0,s2
    800040e2:	bb7ff0ef          	jal	80003c98 <readi>
    800040e6:	03351163          	bne	a0,s3,80004108 <dirlink+0x60>
    if (de.inum == 0)
    800040ea:	fb045783          	lhu	a5,-80(s0)
    800040ee:	c39d                	beqz	a5,80004114 <dirlink+0x6c>
  for (off = 0; off < dp->size; off += sizeof(de)) {
    800040f0:	24c1                	addiw	s1,s1,16
    800040f2:	04c92783          	lw	a5,76(s2)
    800040f6:	fef4e1e3          	bltu	s1,a5,800040d8 <dirlink+0x30>
    800040fa:	79a2                	ld	s3,40(sp)
    800040fc:	7a02                	ld	s4,32(sp)
    800040fe:	a829                	j	80004118 <dirlink+0x70>
    iput(ip);
    80004100:	941ff0ef          	jal	80003a40 <iput>
    return -1;
    80004104:	557d                	li	a0,-1
    80004106:	a83d                	j	80004144 <dirlink+0x9c>
      panic("dirlink read");
    80004108:	00004517          	auipc	a0,0x4
    8000410c:	52050513          	addi	a0,a0,1312 # 80008628 <etext+0x628>
    80004110:	f38fc0ef          	jal	80000848 <panic>
    80004114:	79a2                	ld	s3,40(sp)
    80004116:	7a02                	ld	s4,32(sp)
  strncpy(de.name, name, DIRSIZ);
    80004118:	4639                	li	a2,14
    8000411a:	85d6                	mv	a1,s5
    8000411c:	fb240513          	addi	a0,s0,-78
    80004120:	ce1fc0ef          	jal	80000e00 <strncpy>
  de.inum = inum;
    80004124:	fb641823          	sh	s6,-80(s0)
  if (writei(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    80004128:	4741                	li	a4,16
    8000412a:	86a6                	mv	a3,s1
    8000412c:	fb040613          	addi	a2,s0,-80
    80004130:	4581                	li	a1,0
    80004132:	854a                	mv	a0,s2
    80004134:	c57ff0ef          	jal	80003d8a <writei>
    80004138:	1541                	addi	a0,a0,-16
    8000413a:	00a03533          	snez	a0,a0
    8000413e:	40a0053b          	negw	a0,a0
    80004142:	74e2                	ld	s1,56(sp)
}
    80004144:	60a6                	ld	ra,72(sp)
    80004146:	6406                	ld	s0,64(sp)
    80004148:	7942                	ld	s2,48(sp)
    8000414a:	6ae2                	ld	s5,24(sp)
    8000414c:	6b42                	ld	s6,16(sp)
    8000414e:	6161                	addi	sp,sp,80
    80004150:	8082                	ret

0000000080004152 <namei>:

struct inode *
namei(char *path)
{
    80004152:	1101                	addi	sp,sp,-32
    80004154:	ec06                	sd	ra,24(sp)
    80004156:	e822                	sd	s0,16(sp)
    80004158:	1000                	addi	s0,sp,32
  char name[DIRSIZ];
  return namex(path, 0, name);
    8000415a:	fe040613          	addi	a2,s0,-32
    8000415e:	4581                	li	a1,0
    80004160:	df1ff0ef          	jal	80003f50 <namex>
}
    80004164:	60e2                	ld	ra,24(sp)
    80004166:	6442                	ld	s0,16(sp)
    80004168:	6105                	addi	sp,sp,32
    8000416a:	8082                	ret

000000008000416c <nameiparent>:

struct inode *
nameiparent(char *path, char *name)
{
    8000416c:	1141                	addi	sp,sp,-16
    8000416e:	e406                	sd	ra,8(sp)
    80004170:	e022                	sd	s0,0(sp)
    80004172:	0800                	addi	s0,sp,16
    80004174:	862e                	mv	a2,a1
  return namex(path, 1, name);
    80004176:	4585                	li	a1,1
    80004178:	dd9ff0ef          	jal	80003f50 <namex>
}
    8000417c:	60a2                	ld	ra,8(sp)
    8000417e:	6402                	ld	s0,0(sp)
    80004180:	0141                	addi	sp,sp,16
    80004182:	8082                	ret

0000000080004184 <write_head>:
// Write in-memory log header to disk.
// This is the true point at which the
// current transaction commits.
static void
write_head(void)
{
    80004184:	1101                	addi	sp,sp,-32
    80004186:	ec06                	sd	ra,24(sp)
    80004188:	e822                	sd	s0,16(sp)
    8000418a:	e426                	sd	s1,8(sp)
    8000418c:	e04a                	sd	s2,0(sp)
    8000418e:	1000                	addi	s0,sp,32
  struct buf *buf = bread(log.dev, log.start);
    80004190:	0001d917          	auipc	s2,0x1d
    80004194:	03890913          	addi	s2,s2,56 # 800211c8 <log>
    80004198:	01892583          	lw	a1,24(s2)
    8000419c:	02492503          	lw	a0,36(s2)
    800041a0:	87eff0ef          	jal	8000321e <bread>
    800041a4:	84aa                	mv	s1,a0
  struct logheader *hb = (struct logheader *)(buf->data);
  int i;
  hb->n = log.lh.n;
    800041a6:	02c92603          	lw	a2,44(s2)
    800041aa:	cd30                	sw	a2,88(a0)
  for (i = 0; i < log.lh.n; i++) {
    800041ac:	00c05f63          	blez	a2,800041ca <write_head+0x46>
    800041b0:	0001d717          	auipc	a4,0x1d
    800041b4:	04870713          	addi	a4,a4,72 # 800211f8 <log+0x30>
    800041b8:	87aa                	mv	a5,a0
    800041ba:	060a                	slli	a2,a2,0x2
    800041bc:	962a                	add	a2,a2,a0
    hb->block[i] = log.lh.block[i];
    800041be:	4314                	lw	a3,0(a4)
    800041c0:	cff4                	sw	a3,92(a5)
  for (i = 0; i < log.lh.n; i++) {
    800041c2:	0711                	addi	a4,a4,4
    800041c4:	0791                	addi	a5,a5,4 # 43004 <_entry-0x7ffbcffc>
    800041c6:	fec79ce3          	bne	a5,a2,800041be <write_head+0x3a>
  }
  bwrite(buf);
    800041ca:	8526                	mv	a0,s1
    800041cc:	928ff0ef          	jal	800032f4 <bwrite>
  brelse(buf);
    800041d0:	8526                	mv	a0,s1
    800041d2:	954ff0ef          	jal	80003326 <brelse>
}
    800041d6:	60e2                	ld	ra,24(sp)
    800041d8:	6442                	ld	s0,16(sp)
    800041da:	64a2                	ld	s1,8(sp)
    800041dc:	6902                	ld	s2,0(sp)
    800041de:	6105                	addi	sp,sp,32
    800041e0:	8082                	ret

00000000800041e2 <install_trans>:
  for (tail = 0; tail < log.lh.n; tail++) {
    800041e2:	0001d797          	auipc	a5,0x1d
    800041e6:	0127a783          	lw	a5,18(a5) # 800211f4 <log+0x2c>
    800041ea:	0cf05163          	blez	a5,800042ac <install_trans+0xca>
{
    800041ee:	715d                	addi	sp,sp,-80
    800041f0:	e486                	sd	ra,72(sp)
    800041f2:	e0a2                	sd	s0,64(sp)
    800041f4:	fc26                	sd	s1,56(sp)
    800041f6:	f84a                	sd	s2,48(sp)
    800041f8:	f44e                	sd	s3,40(sp)
    800041fa:	f052                	sd	s4,32(sp)
    800041fc:	ec56                	sd	s5,24(sp)
    800041fe:	e85a                	sd	s6,16(sp)
    80004200:	e45e                	sd	s7,8(sp)
    80004202:	e062                	sd	s8,0(sp)
    80004204:	0880                	addi	s0,sp,80
    80004206:	8b2a                	mv	s6,a0
    80004208:	0001da97          	auipc	s5,0x1d
    8000420c:	ff0a8a93          	addi	s5,s5,-16 # 800211f8 <log+0x30>
  for (tail = 0; tail < log.lh.n; tail++) {
    80004210:	4981                	li	s3,0
      printk("recovering tail %d dst %d\n", tail, log.lh.block[tail]);
    80004212:	00004c17          	auipc	s8,0x4
    80004216:	426c0c13          	addi	s8,s8,1062 # 80008638 <etext+0x638>
    struct buf *lbuf = bread(log.dev, log.start + tail + 1); // read log block
    8000421a:	0001da17          	auipc	s4,0x1d
    8000421e:	faea0a13          	addi	s4,s4,-82 # 800211c8 <log>
    memmove(dbuf->data, lbuf->data, BSIZE); // copy block to dst
    80004222:	40000b93          	li	s7,1024
    80004226:	a025                	j	8000424e <install_trans+0x6c>
      printk("recovering tail %d dst %d\n", tail, log.lh.block[tail]);
    80004228:	000aa603          	lw	a2,0(s5)
    8000422c:	85ce                	mv	a1,s3
    8000422e:	8562                	mv	a0,s8
    80004230:	ae0fc0ef          	jal	80000510 <printk>
    80004234:	a839                	j	80004252 <install_trans+0x70>
    brelse(lbuf);
    80004236:	854a                	mv	a0,s2
    80004238:	8eeff0ef          	jal	80003326 <brelse>
    brelse(dbuf);
    8000423c:	8526                	mv	a0,s1
    8000423e:	8e8ff0ef          	jal	80003326 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
    80004242:	2985                	addiw	s3,s3,1
    80004244:	0a91                	addi	s5,s5,4
    80004246:	02ca2783          	lw	a5,44(s4)
    8000424a:	04f9d563          	bge	s3,a5,80004294 <install_trans+0xb2>
    if (recovering) {
    8000424e:	fc0b1de3          	bnez	s6,80004228 <install_trans+0x46>
    struct buf *lbuf = bread(log.dev, log.start + tail + 1); // read log block
    80004252:	018a2583          	lw	a1,24(s4)
    80004256:	013585bb          	addw	a1,a1,s3
    8000425a:	2585                	addiw	a1,a1,1
    8000425c:	024a2503          	lw	a0,36(s4)
    80004260:	fbffe0ef          	jal	8000321e <bread>
    80004264:	892a                	mv	s2,a0
    struct buf *dbuf = bread(log.dev, log.lh.block[tail]);   // read dst
    80004266:	000aa583          	lw	a1,0(s5)
    8000426a:	024a2503          	lw	a0,36(s4)
    8000426e:	fb1fe0ef          	jal	8000321e <bread>
    80004272:	84aa                	mv	s1,a0
    memmove(dbuf->data, lbuf->data, BSIZE); // copy block to dst
    80004274:	865e                	mv	a2,s7
    80004276:	05890593          	addi	a1,s2,88
    8000427a:	05850513          	addi	a0,a0,88
    8000427e:	ad9fc0ef          	jal	80000d56 <memmove>
    bwrite(dbuf);                           // write dst to disk
    80004282:	8526                	mv	a0,s1
    80004284:	870ff0ef          	jal	800032f4 <bwrite>
    if (recovering == 0)
    80004288:	fa0b17e3          	bnez	s6,80004236 <install_trans+0x54>
      bunpin(dbuf);
    8000428c:	8526                	mv	a0,s1
    8000428e:	950ff0ef          	jal	800033de <bunpin>
    80004292:	b755                	j	80004236 <install_trans+0x54>
}
    80004294:	60a6                	ld	ra,72(sp)
    80004296:	6406                	ld	s0,64(sp)
    80004298:	74e2                	ld	s1,56(sp)
    8000429a:	7942                	ld	s2,48(sp)
    8000429c:	79a2                	ld	s3,40(sp)
    8000429e:	7a02                	ld	s4,32(sp)
    800042a0:	6ae2                	ld	s5,24(sp)
    800042a2:	6b42                	ld	s6,16(sp)
    800042a4:	6ba2                	ld	s7,8(sp)
    800042a6:	6c02                	ld	s8,0(sp)
    800042a8:	6161                	addi	sp,sp,80
    800042aa:	8082                	ret
    800042ac:	8082                	ret

00000000800042ae <initlog>:
{
    800042ae:	7179                	addi	sp,sp,-48
    800042b0:	f406                	sd	ra,40(sp)
    800042b2:	f022                	sd	s0,32(sp)
    800042b4:	ec26                	sd	s1,24(sp)
    800042b6:	e84a                	sd	s2,16(sp)
    800042b8:	e44e                	sd	s3,8(sp)
    800042ba:	1800                	addi	s0,sp,48
    800042bc:	84aa                	mv	s1,a0
    800042be:	89ae                	mv	s3,a1
  initlock(&log.lock, "log");
    800042c0:	0001d917          	auipc	s2,0x1d
    800042c4:	f0890913          	addi	s2,s2,-248 # 800211c8 <log>
    800042c8:	00004597          	auipc	a1,0x4
    800042cc:	39058593          	addi	a1,a1,912 # 80008658 <etext+0x658>
    800042d0:	854a                	mv	a0,s2
    800042d2:	8edfc0ef          	jal	80000bbe <initlock>
  log.start = sb->logstart;
    800042d6:	0149a583          	lw	a1,20(s3)
    800042da:	00b92c23          	sw	a1,24(s2)
  log.dev = dev;
    800042de:	02992223          	sw	s1,36(s2)
  struct buf *buf = bread(log.dev, log.start);
    800042e2:	8526                	mv	a0,s1
    800042e4:	f3bfe0ef          	jal	8000321e <bread>
  log.lh.n = lh->n;
    800042e8:	4d30                	lw	a2,88(a0)
    800042ea:	02c92623          	sw	a2,44(s2)
  for (i = 0; i < log.lh.n; i++) {
    800042ee:	00c05f63          	blez	a2,8000430c <initlog+0x5e>
    800042f2:	87aa                	mv	a5,a0
    800042f4:	0001d717          	auipc	a4,0x1d
    800042f8:	f0470713          	addi	a4,a4,-252 # 800211f8 <log+0x30>
    800042fc:	060a                	slli	a2,a2,0x2
    800042fe:	962a                	add	a2,a2,a0
    log.lh.block[i] = lh->block[i];
    80004300:	4ff4                	lw	a3,92(a5)
    80004302:	c314                	sw	a3,0(a4)
  for (i = 0; i < log.lh.n; i++) {
    80004304:	0791                	addi	a5,a5,4
    80004306:	0711                	addi	a4,a4,4
    80004308:	fec79ce3          	bne	a5,a2,80004300 <initlog+0x52>
  brelse(buf);
    8000430c:	81aff0ef          	jal	80003326 <brelse>

static void
recover_from_log(void)
{
  read_head();
  install_trans(1); // if committed, copy from log to disk
    80004310:	4505                	li	a0,1
    80004312:	ed1ff0ef          	jal	800041e2 <install_trans>
  log.lh.n = 0;
    80004316:	0001d797          	auipc	a5,0x1d
    8000431a:	ec07af23          	sw	zero,-290(a5) # 800211f4 <log+0x2c>
  write_head(); // clear the log
    8000431e:	e67ff0ef          	jal	80004184 <write_head>
}
    80004322:	70a2                	ld	ra,40(sp)
    80004324:	7402                	ld	s0,32(sp)
    80004326:	64e2                	ld	s1,24(sp)
    80004328:	6942                	ld	s2,16(sp)
    8000432a:	69a2                	ld	s3,8(sp)
    8000432c:	6145                	addi	sp,sp,48
    8000432e:	8082                	ret

0000000080004330 <begin_op>:
}

// called at the start of each FS system call.
void
begin_op(void)
{
    80004330:	1101                	addi	sp,sp,-32
    80004332:	ec06                	sd	ra,24(sp)
    80004334:	e822                	sd	s0,16(sp)
    80004336:	e426                	sd	s1,8(sp)
    80004338:	e04a                	sd	s2,0(sp)
    8000433a:	1000                	addi	s0,sp,32
  acquire(&log.lock);
    8000433c:	0001d517          	auipc	a0,0x1d
    80004340:	e8c50513          	addi	a0,a0,-372 # 800211c8 <log>
    80004344:	8fbfc0ef          	jal	80000c3e <acquire>
  while (1) {
    if (log.committing) {
    80004348:	0001d497          	auipc	s1,0x1d
    8000434c:	e8048493          	addi	s1,s1,-384 # 800211c8 <log>
      sleep_prepare(&log);
      release(&log.lock);
      sleep();
      acquire(&log.lock);
    } else if (log.lh.n + (log.outstanding + 1) * MAXOPBLOCKS > LOGBLOCKS) {
    80004350:	4979                	li	s2,30
    80004352:	a821                	j	8000436a <begin_op+0x3a>
      sleep_prepare(&log);
    80004354:	8526                	mv	a0,s1
    80004356:	c87fd0ef          	jal	80001fdc <sleep_prepare>
      release(&log.lock);
    8000435a:	8526                	mv	a0,s1
    8000435c:	967fc0ef          	jal	80000cc2 <release>
      sleep();
    80004360:	cb9fd0ef          	jal	80002018 <sleep>
      acquire(&log.lock);
    80004364:	8526                	mv	a0,s1
    80004366:	8d9fc0ef          	jal	80000c3e <acquire>
    if (log.committing) {
    8000436a:	509c                	lw	a5,32(s1)
    8000436c:	f7e5                	bnez	a5,80004354 <begin_op+0x24>
    } else if (log.lh.n + (log.outstanding + 1) * MAXOPBLOCKS > LOGBLOCKS) {
    8000436e:	4cd8                	lw	a4,28(s1)
    80004370:	2705                	addiw	a4,a4,1
    80004372:	0027179b          	slliw	a5,a4,0x2
    80004376:	9fb9                	addw	a5,a5,a4
    80004378:	0017979b          	slliw	a5,a5,0x1
    8000437c:	54d4                	lw	a3,44(s1)
    8000437e:	9fb5                	addw	a5,a5,a3
    80004380:	00f95e63          	bge	s2,a5,8000439c <begin_op+0x6c>
      // this op might exhaust log space; wait for commit.
      sleep_prepare(&log);
    80004384:	8526                	mv	a0,s1
    80004386:	c57fd0ef          	jal	80001fdc <sleep_prepare>
      release(&log.lock);
    8000438a:	8526                	mv	a0,s1
    8000438c:	937fc0ef          	jal	80000cc2 <release>
      sleep();
    80004390:	c89fd0ef          	jal	80002018 <sleep>
      acquire(&log.lock);
    80004394:	8526                	mv	a0,s1
    80004396:	8a9fc0ef          	jal	80000c3e <acquire>
    8000439a:	bfc1                	j	8000436a <begin_op+0x3a>
    } else {
      log.outstanding += 1;
    8000439c:	0001d797          	auipc	a5,0x1d
    800043a0:	e4e7a423          	sw	a4,-440(a5) # 800211e4 <log+0x1c>
      release(&log.lock);
    800043a4:	0001d517          	auipc	a0,0x1d
    800043a8:	e2450513          	addi	a0,a0,-476 # 800211c8 <log>
    800043ac:	917fc0ef          	jal	80000cc2 <release>
      break;
    }
  }
}
    800043b0:	60e2                	ld	ra,24(sp)
    800043b2:	6442                	ld	s0,16(sp)
    800043b4:	64a2                	ld	s1,8(sp)
    800043b6:	6902                	ld	s2,0(sp)
    800043b8:	6105                	addi	sp,sp,32
    800043ba:	8082                	ret

00000000800043bc <end_op>:

// called at the end of each FS system call.
// commits if this was the last outstanding operation.
void
end_op(void)
{
    800043bc:	7139                	addi	sp,sp,-64
    800043be:	fc06                	sd	ra,56(sp)
    800043c0:	f822                	sd	s0,48(sp)
    800043c2:	f426                	sd	s1,40(sp)
    800043c4:	f04a                	sd	s2,32(sp)
    800043c6:	0080                	addi	s0,sp,64
  int do_commit = 0;

  acquire(&log.lock);
    800043c8:	0001d497          	auipc	s1,0x1d
    800043cc:	e0048493          	addi	s1,s1,-512 # 800211c8 <log>
    800043d0:	8526                	mv	a0,s1
    800043d2:	86dfc0ef          	jal	80000c3e <acquire>
  log.outstanding -= 1;
    800043d6:	4cdc                	lw	a5,28(s1)
    800043d8:	37fd                	addiw	a5,a5,-1
    800043da:	893e                	mv	s2,a5
    800043dc:	ccdc                	sw	a5,28(s1)
  if (log.committing)
    800043de:	509c                	lw	a5,32(s1)
    800043e0:	e7b9                	bnez	a5,8000442e <end_op+0x72>
    panic("log.committing");
  if (log.outstanding == 0) {
    800043e2:	04091f63          	bnez	s2,80004440 <end_op+0x84>
    do_commit = 1;
    log.committing = 1;
    800043e6:	0001d497          	auipc	s1,0x1d
    800043ea:	de248493          	addi	s1,s1,-542 # 800211c8 <log>
    800043ee:	4785                	li	a5,1
    800043f0:	d09c                	sw	a5,32(s1)
    // begin_op() may be waiting for log space,
    // and decrementing log.outstanding has decreased
    // the amount of reserved space.
    wakeup(&log);
  }
  release(&log.lock);
    800043f2:	8526                	mv	a0,s1
    800043f4:	8cffc0ef          	jal	80000cc2 <release>
}

static void
commit()
{
  if (log.lh.n > 0) {
    800043f8:	54dc                	lw	a5,44(s1)
    800043fa:	06f04063          	bgtz	a5,8000445a <end_op+0x9e>
    acquire(&log.lock);
    800043fe:	0001d497          	auipc	s1,0x1d
    80004402:	dca48493          	addi	s1,s1,-566 # 800211c8 <log>
    80004406:	8526                	mv	a0,s1
    80004408:	837fc0ef          	jal	80000c3e <acquire>
    log.committing = 0;
    8000440c:	0204a023          	sw	zero,32(s1)
    log.ncommit += 1;
    80004410:	549c                	lw	a5,40(s1)
    80004412:	2785                	addiw	a5,a5,1
    80004414:	d49c                	sw	a5,40(s1)
    wakeup(&log);
    80004416:	8526                	mv	a0,s1
    80004418:	c31fd0ef          	jal	80002048 <wakeup>
    release(&log.lock);
    8000441c:	8526                	mv	a0,s1
    8000441e:	8a5fc0ef          	jal	80000cc2 <release>
}
    80004422:	70e2                	ld	ra,56(sp)
    80004424:	7442                	ld	s0,48(sp)
    80004426:	74a2                	ld	s1,40(sp)
    80004428:	7902                	ld	s2,32(sp)
    8000442a:	6121                	addi	sp,sp,64
    8000442c:	8082                	ret
    8000442e:	ec4e                	sd	s3,24(sp)
    80004430:	e852                	sd	s4,16(sp)
    80004432:	e456                	sd	s5,8(sp)
    panic("log.committing");
    80004434:	00004517          	auipc	a0,0x4
    80004438:	22c50513          	addi	a0,a0,556 # 80008660 <etext+0x660>
    8000443c:	c0cfc0ef          	jal	80000848 <panic>
    wakeup(&log);
    80004440:	0001d517          	auipc	a0,0x1d
    80004444:	d8850513          	addi	a0,a0,-632 # 800211c8 <log>
    80004448:	c01fd0ef          	jal	80002048 <wakeup>
  release(&log.lock);
    8000444c:	0001d517          	auipc	a0,0x1d
    80004450:	d7c50513          	addi	a0,a0,-644 # 800211c8 <log>
    80004454:	86ffc0ef          	jal	80000cc2 <release>
  if (do_commit) {
    80004458:	b7e9                	j	80004422 <end_op+0x66>
    8000445a:	ec4e                	sd	s3,24(sp)
    8000445c:	e852                	sd	s4,16(sp)
    8000445e:	e456                	sd	s5,8(sp)
  for (tail = 0; tail < log.lh.n; tail++) {
    80004460:	0001da97          	auipc	s5,0x1d
    80004464:	d98a8a93          	addi	s5,s5,-616 # 800211f8 <log+0x30>
    struct buf *to = bread(log.dev, log.start + tail + 1); // log block
    80004468:	0001da17          	auipc	s4,0x1d
    8000446c:	d60a0a13          	addi	s4,s4,-672 # 800211c8 <log>
    80004470:	018a2583          	lw	a1,24(s4)
    80004474:	012585bb          	addw	a1,a1,s2
    80004478:	2585                	addiw	a1,a1,1
    8000447a:	024a2503          	lw	a0,36(s4)
    8000447e:	da1fe0ef          	jal	8000321e <bread>
    80004482:	84aa                	mv	s1,a0
    struct buf *from = bread(log.dev, log.lh.block[tail]); // cache block
    80004484:	000aa583          	lw	a1,0(s5)
    80004488:	024a2503          	lw	a0,36(s4)
    8000448c:	d93fe0ef          	jal	8000321e <bread>
    80004490:	89aa                	mv	s3,a0
    memmove(to->data, from->data, BSIZE);
    80004492:	40000613          	li	a2,1024
    80004496:	05850593          	addi	a1,a0,88
    8000449a:	05848513          	addi	a0,s1,88
    8000449e:	8b9fc0ef          	jal	80000d56 <memmove>
    bwrite(to); // write the log
    800044a2:	8526                	mv	a0,s1
    800044a4:	e51fe0ef          	jal	800032f4 <bwrite>
    brelse(from);
    800044a8:	854e                	mv	a0,s3
    800044aa:	e7dfe0ef          	jal	80003326 <brelse>
    brelse(to);
    800044ae:	8526                	mv	a0,s1
    800044b0:	e77fe0ef          	jal	80003326 <brelse>
  for (tail = 0; tail < log.lh.n; tail++) {
    800044b4:	2905                	addiw	s2,s2,1
    800044b6:	0a91                	addi	s5,s5,4
    800044b8:	02ca2783          	lw	a5,44(s4)
    800044bc:	faf94ae3          	blt	s2,a5,80004470 <end_op+0xb4>
    write_log();      // Write modified blocks from cache to log
    write_head();     // Write header to disk -- the real commit
    800044c0:	cc5ff0ef          	jal	80004184 <write_head>
    install_trans(0); // Now install writes to home locations
    800044c4:	4501                	li	a0,0
    800044c6:	d1dff0ef          	jal	800041e2 <install_trans>
    log.lh.n = 0;
    800044ca:	0001d797          	auipc	a5,0x1d
    800044ce:	d207a523          	sw	zero,-726(a5) # 800211f4 <log+0x2c>
    write_head(); // Erase the transaction from the log
    800044d2:	cb3ff0ef          	jal	80004184 <write_head>
    800044d6:	69e2                	ld	s3,24(sp)
    800044d8:	6a42                	ld	s4,16(sp)
    800044da:	6aa2                	ld	s5,8(sp)
    800044dc:	b70d                	j	800043fe <end_op+0x42>

00000000800044de <log_write>:
//   modify bp->data[]
//   log_write(bp)
//   brelse(bp)
void
log_write(struct buf *b)
{
    800044de:	1101                	addi	sp,sp,-32
    800044e0:	ec06                	sd	ra,24(sp)
    800044e2:	e822                	sd	s0,16(sp)
    800044e4:	e426                	sd	s1,8(sp)
    800044e6:	1000                	addi	s0,sp,32
    800044e8:	84aa                	mv	s1,a0
  int i;

  acquire(&log.lock);
    800044ea:	0001d517          	auipc	a0,0x1d
    800044ee:	cde50513          	addi	a0,a0,-802 # 800211c8 <log>
    800044f2:	f4cfc0ef          	jal	80000c3e <acquire>
  if (log.lh.n >= LOGBLOCKS)
    800044f6:	0001d617          	auipc	a2,0x1d
    800044fa:	cfe62603          	lw	a2,-770(a2) # 800211f4 <log+0x2c>
    800044fe:	47f5                	li	a5,29
    80004500:	04c7cc63          	blt	a5,a2,80004558 <log_write+0x7a>
    panic("too big a transaction");
  if (log.outstanding < 1)
    80004504:	0001d797          	auipc	a5,0x1d
    80004508:	ce07a783          	lw	a5,-800(a5) # 800211e4 <log+0x1c>
    8000450c:	04f05c63          	blez	a5,80004564 <log_write+0x86>
    panic("log_write outside of trans");

  for (i = 0; i < log.lh.n; i++) {
    80004510:	4781                	li	a5,0
    80004512:	04c05f63          	blez	a2,80004570 <log_write+0x92>
    if (log.lh.block[i] == b->blockno) // log absorption
    80004516:	44cc                	lw	a1,12(s1)
    80004518:	0001d717          	auipc	a4,0x1d
    8000451c:	ce070713          	addi	a4,a4,-800 # 800211f8 <log+0x30>
  for (i = 0; i < log.lh.n; i++) {
    80004520:	4781                	li	a5,0
    if (log.lh.block[i] == b->blockno) // log absorption
    80004522:	4314                	lw	a3,0(a4)
    80004524:	04b68663          	beq	a3,a1,80004570 <log_write+0x92>
  for (i = 0; i < log.lh.n; i++) {
    80004528:	2785                	addiw	a5,a5,1
    8000452a:	0711                	addi	a4,a4,4
    8000452c:	fef61be3          	bne	a2,a5,80004522 <log_write+0x44>
      break;
  }
  log.lh.block[i] = b->blockno;
    80004530:	0621                	addi	a2,a2,8
    80004532:	060a                	slli	a2,a2,0x2
    80004534:	0001d797          	auipc	a5,0x1d
    80004538:	c9478793          	addi	a5,a5,-876 # 800211c8 <log>
    8000453c:	97b2                	add	a5,a5,a2
    8000453e:	44d8                	lw	a4,12(s1)
    80004540:	cb98                	sw	a4,16(a5)
  if (i == log.lh.n) { // Add new block to log?
    bpin(b);
    80004542:	8526                	mv	a0,s1
    80004544:	e67fe0ef          	jal	800033aa <bpin>
    log.lh.n++;
    80004548:	0001d717          	auipc	a4,0x1d
    8000454c:	c8070713          	addi	a4,a4,-896 # 800211c8 <log>
    80004550:	575c                	lw	a5,44(a4)
    80004552:	2785                	addiw	a5,a5,1
    80004554:	d75c                	sw	a5,44(a4)
    80004556:	a80d                	j	80004588 <log_write+0xaa>
    panic("too big a transaction");
    80004558:	00004517          	auipc	a0,0x4
    8000455c:	11850513          	addi	a0,a0,280 # 80008670 <etext+0x670>
    80004560:	ae8fc0ef          	jal	80000848 <panic>
    panic("log_write outside of trans");
    80004564:	00004517          	auipc	a0,0x4
    80004568:	12450513          	addi	a0,a0,292 # 80008688 <etext+0x688>
    8000456c:	adcfc0ef          	jal	80000848 <panic>
  log.lh.block[i] = b->blockno;
    80004570:	00878693          	addi	a3,a5,8
    80004574:	068a                	slli	a3,a3,0x2
    80004576:	0001d717          	auipc	a4,0x1d
    8000457a:	c5270713          	addi	a4,a4,-942 # 800211c8 <log>
    8000457e:	9736                	add	a4,a4,a3
    80004580:	44d4                	lw	a3,12(s1)
    80004582:	cb14                	sw	a3,16(a4)
  if (i == log.lh.n) { // Add new block to log?
    80004584:	faf60fe3          	beq	a2,a5,80004542 <log_write+0x64>
  }
  release(&log.lock);
    80004588:	0001d517          	auipc	a0,0x1d
    8000458c:	c4050513          	addi	a0,a0,-960 # 800211c8 <log>
    80004590:	f32fc0ef          	jal	80000cc2 <release>
}
    80004594:	60e2                	ld	ra,24(sp)
    80004596:	6442                	ld	s0,16(sp)
    80004598:	64a2                	ld	s1,8(sp)
    8000459a:	6105                	addi	sp,sp,32
    8000459c:	8082                	ret

000000008000459e <sys_sync>:

uint64
sys_sync(void)
{
    8000459e:	1101                	addi	sp,sp,-32
    800045a0:	ec06                	sd	ra,24(sp)
    800045a2:	e822                	sd	s0,16(sp)
    800045a4:	1000                	addi	s0,sp,32
  acquire(&log.lock);
    800045a6:	0001d517          	auipc	a0,0x1d
    800045aa:	c2250513          	addi	a0,a0,-990 # 800211c8 <log>
    800045ae:	e90fc0ef          	jal	80000c3e <acquire>
  if (log.committing || log.outstanding > 0) {
    800045b2:	0001d797          	auipc	a5,0x1d
    800045b6:	c367a783          	lw	a5,-970(a5) # 800211e8 <log+0x20>
    800045ba:	e799                	bnez	a5,800045c8 <sys_sync+0x2a>
    800045bc:	0001d797          	auipc	a5,0x1d
    800045c0:	c287a783          	lw	a5,-984(a5) # 800211e4 <log+0x1c>
    800045c4:	02f05c63          	blez	a5,800045fc <sys_sync+0x5e>
    800045c8:	e426                	sd	s1,8(sp)
    800045ca:	e04a                	sd	s2,0(sp)
    int n = log.ncommit + 1;
    800045cc:	0001d917          	auipc	s2,0x1d
    800045d0:	c2492903          	lw	s2,-988(s2) # 800211f0 <log+0x28>
    while (log.ncommit < n) {
      sleep_prepare(&log);
    800045d4:	0001d497          	auipc	s1,0x1d
    800045d8:	bf448493          	addi	s1,s1,-1036 # 800211c8 <log>
    800045dc:	8526                	mv	a0,s1
    800045de:	9fffd0ef          	jal	80001fdc <sleep_prepare>
      release(&log.lock);
    800045e2:	8526                	mv	a0,s1
    800045e4:	edefc0ef          	jal	80000cc2 <release>
      sleep();
    800045e8:	a31fd0ef          	jal	80002018 <sleep>
      acquire(&log.lock);
    800045ec:	8526                	mv	a0,s1
    800045ee:	e50fc0ef          	jal	80000c3e <acquire>
    while (log.ncommit < n) {
    800045f2:	549c                	lw	a5,40(s1)
    800045f4:	fef954e3          	bge	s2,a5,800045dc <sys_sync+0x3e>
    800045f8:	64a2                	ld	s1,8(sp)
    800045fa:	6902                	ld	s2,0(sp)
    }
  }
  release(&log.lock);
    800045fc:	0001d517          	auipc	a0,0x1d
    80004600:	bcc50513          	addi	a0,a0,-1076 # 800211c8 <log>
    80004604:	ebefc0ef          	jal	80000cc2 <release>
  return 0;
}
    80004608:	4501                	li	a0,0
    8000460a:	60e2                	ld	ra,24(sp)
    8000460c:	6442                	ld	s0,16(sp)
    8000460e:	6105                	addi	sp,sp,32
    80004610:	8082                	ret

0000000080004612 <initsleeplock>:
#include "proc.h"
#include "sleeplock.h"

void
initsleeplock(struct sleeplock *lk, char *name)
{
    80004612:	1101                	addi	sp,sp,-32
    80004614:	ec06                	sd	ra,24(sp)
    80004616:	e822                	sd	s0,16(sp)
    80004618:	e426                	sd	s1,8(sp)
    8000461a:	e04a                	sd	s2,0(sp)
    8000461c:	1000                	addi	s0,sp,32
    8000461e:	84aa                	mv	s1,a0
    80004620:	892e                	mv	s2,a1
  initlock(&lk->lk, "sleep lock");
    80004622:	00004597          	auipc	a1,0x4
    80004626:	08658593          	addi	a1,a1,134 # 800086a8 <etext+0x6a8>
    8000462a:	0521                	addi	a0,a0,8
    8000462c:	d92fc0ef          	jal	80000bbe <initlock>
  lk->name = name;
    80004630:	0324b023          	sd	s2,32(s1)
  lk->locked = 0;
    80004634:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    80004638:	0204a423          	sw	zero,40(s1)
}
    8000463c:	60e2                	ld	ra,24(sp)
    8000463e:	6442                	ld	s0,16(sp)
    80004640:	64a2                	ld	s1,8(sp)
    80004642:	6902                	ld	s2,0(sp)
    80004644:	6105                	addi	sp,sp,32
    80004646:	8082                	ret

0000000080004648 <acquiresleep>:

void
acquiresleep(struct sleeplock *lk)
{
    80004648:	1101                	addi	sp,sp,-32
    8000464a:	ec06                	sd	ra,24(sp)
    8000464c:	e822                	sd	s0,16(sp)
    8000464e:	e426                	sd	s1,8(sp)
    80004650:	e04a                	sd	s2,0(sp)
    80004652:	1000                	addi	s0,sp,32
    80004654:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    80004656:	00850913          	addi	s2,a0,8
    8000465a:	854a                	mv	a0,s2
    8000465c:	de2fc0ef          	jal	80000c3e <acquire>
  while (lk->locked) {
    80004660:	409c                	lw	a5,0(s1)
    80004662:	cf91                	beqz	a5,8000467e <acquiresleep+0x36>
    sleep_prepare(lk);
    80004664:	8526                	mv	a0,s1
    80004666:	977fd0ef          	jal	80001fdc <sleep_prepare>
    release(&lk->lk);
    8000466a:	854a                	mv	a0,s2
    8000466c:	e56fc0ef          	jal	80000cc2 <release>
    sleep();
    80004670:	9a9fd0ef          	jal	80002018 <sleep>
    acquire(&lk->lk);
    80004674:	854a                	mv	a0,s2
    80004676:	dc8fc0ef          	jal	80000c3e <acquire>
  while (lk->locked) {
    8000467a:	409c                	lw	a5,0(s1)
    8000467c:	f7e5                	bnez	a5,80004664 <acquiresleep+0x1c>
  }
  lk->locked = 1;
    8000467e:	4785                	li	a5,1
    80004680:	c09c                	sw	a5,0(s1)
  lk->pid = myproc()->pid;
    80004682:	a9efd0ef          	jal	80001920 <myproc>
    80004686:	591c                	lw	a5,48(a0)
    80004688:	d49c                	sw	a5,40(s1)
  release(&lk->lk);
    8000468a:	854a                	mv	a0,s2
    8000468c:	e36fc0ef          	jal	80000cc2 <release>
}
    80004690:	60e2                	ld	ra,24(sp)
    80004692:	6442                	ld	s0,16(sp)
    80004694:	64a2                	ld	s1,8(sp)
    80004696:	6902                	ld	s2,0(sp)
    80004698:	6105                	addi	sp,sp,32
    8000469a:	8082                	ret

000000008000469c <releasesleep>:

void
releasesleep(struct sleeplock *lk)
{
    8000469c:	1101                	addi	sp,sp,-32
    8000469e:	ec06                	sd	ra,24(sp)
    800046a0:	e822                	sd	s0,16(sp)
    800046a2:	e426                	sd	s1,8(sp)
    800046a4:	e04a                	sd	s2,0(sp)
    800046a6:	1000                	addi	s0,sp,32
    800046a8:	84aa                	mv	s1,a0
  acquire(&lk->lk);
    800046aa:	00850913          	addi	s2,a0,8
    800046ae:	854a                	mv	a0,s2
    800046b0:	d8efc0ef          	jal	80000c3e <acquire>
  lk->locked = 0;
    800046b4:	0004a023          	sw	zero,0(s1)
  lk->pid = 0;
    800046b8:	0204a423          	sw	zero,40(s1)
  wakeup(lk);
    800046bc:	8526                	mv	a0,s1
    800046be:	98bfd0ef          	jal	80002048 <wakeup>
  release(&lk->lk);
    800046c2:	854a                	mv	a0,s2
    800046c4:	dfefc0ef          	jal	80000cc2 <release>
}
    800046c8:	60e2                	ld	ra,24(sp)
    800046ca:	6442                	ld	s0,16(sp)
    800046cc:	64a2                	ld	s1,8(sp)
    800046ce:	6902                	ld	s2,0(sp)
    800046d0:	6105                	addi	sp,sp,32
    800046d2:	8082                	ret

00000000800046d4 <holdingsleep>:

int
holdingsleep(struct sleeplock *lk)
{
    800046d4:	7179                	addi	sp,sp,-48
    800046d6:	f406                	sd	ra,40(sp)
    800046d8:	f022                	sd	s0,32(sp)
    800046da:	ec26                	sd	s1,24(sp)
    800046dc:	e84a                	sd	s2,16(sp)
    800046de:	1800                	addi	s0,sp,48
    800046e0:	84aa                	mv	s1,a0
  int r;

  acquire(&lk->lk);
    800046e2:	00850913          	addi	s2,a0,8
    800046e6:	854a                	mv	a0,s2
    800046e8:	d56fc0ef          	jal	80000c3e <acquire>
  r = lk->locked && (lk->pid == myproc()->pid);
    800046ec:	409c                	lw	a5,0(s1)
    800046ee:	ef81                	bnez	a5,80004706 <holdingsleep+0x32>
    800046f0:	4481                	li	s1,0
  release(&lk->lk);
    800046f2:	854a                	mv	a0,s2
    800046f4:	dcefc0ef          	jal	80000cc2 <release>
  return r;
}
    800046f8:	8526                	mv	a0,s1
    800046fa:	70a2                	ld	ra,40(sp)
    800046fc:	7402                	ld	s0,32(sp)
    800046fe:	64e2                	ld	s1,24(sp)
    80004700:	6942                	ld	s2,16(sp)
    80004702:	6145                	addi	sp,sp,48
    80004704:	8082                	ret
    80004706:	e44e                	sd	s3,8(sp)
  r = lk->locked && (lk->pid == myproc()->pid);
    80004708:	0284a983          	lw	s3,40(s1)
    8000470c:	a14fd0ef          	jal	80001920 <myproc>
    80004710:	5904                	lw	s1,48(a0)
    80004712:	413484b3          	sub	s1,s1,s3
    80004716:	0014b493          	seqz	s1,s1
    8000471a:	69a2                	ld	s3,8(sp)
    8000471c:	bfd9                	j	800046f2 <holdingsleep+0x1e>

000000008000471e <fileinit>:
  struct file file[NFILE];
} ftable;

void
fileinit(void)
{
    8000471e:	1141                	addi	sp,sp,-16
    80004720:	e406                	sd	ra,8(sp)
    80004722:	e022                	sd	s0,0(sp)
    80004724:	0800                	addi	s0,sp,16
  initlock(&ftable.lock, "ftable");
    80004726:	00004597          	auipc	a1,0x4
    8000472a:	f9258593          	addi	a1,a1,-110 # 800086b8 <etext+0x6b8>
    8000472e:	0001d517          	auipc	a0,0x1d
    80004732:	be250513          	addi	a0,a0,-1054 # 80021310 <ftable>
    80004736:	c88fc0ef          	jal	80000bbe <initlock>
}
    8000473a:	60a2                	ld	ra,8(sp)
    8000473c:	6402                	ld	s0,0(sp)
    8000473e:	0141                	addi	sp,sp,16
    80004740:	8082                	ret

0000000080004742 <filealloc>:

// Allocate a file structure.
struct file *
filealloc(void)
{
    80004742:	1101                	addi	sp,sp,-32
    80004744:	ec06                	sd	ra,24(sp)
    80004746:	e822                	sd	s0,16(sp)
    80004748:	e426                	sd	s1,8(sp)
    8000474a:	1000                	addi	s0,sp,32
  struct file *f;

  acquire(&ftable.lock);
    8000474c:	0001d517          	auipc	a0,0x1d
    80004750:	bc450513          	addi	a0,a0,-1084 # 80021310 <ftable>
    80004754:	ceafc0ef          	jal	80000c3e <acquire>
  for (f = ftable.file; f < ftable.file + NFILE; f++) {
    80004758:	0001d497          	auipc	s1,0x1d
    8000475c:	bd048493          	addi	s1,s1,-1072 # 80021328 <ftable+0x18>
    80004760:	0001e717          	auipc	a4,0x1e
    80004764:	b6870713          	addi	a4,a4,-1176 # 800222c8 <disk>
    if (f->ref == 0) {
    80004768:	40dc                	lw	a5,4(s1)
    8000476a:	cf89                	beqz	a5,80004784 <filealloc+0x42>
  for (f = ftable.file; f < ftable.file + NFILE; f++) {
    8000476c:	02848493          	addi	s1,s1,40
    80004770:	fee49ce3          	bne	s1,a4,80004768 <filealloc+0x26>
      f->ref = 1;
      release(&ftable.lock);
      return f;
    }
  }
  release(&ftable.lock);
    80004774:	0001d517          	auipc	a0,0x1d
    80004778:	b9c50513          	addi	a0,a0,-1124 # 80021310 <ftable>
    8000477c:	d46fc0ef          	jal	80000cc2 <release>
  return 0;
    80004780:	4481                	li	s1,0
    80004782:	a809                	j	80004794 <filealloc+0x52>
      f->ref = 1;
    80004784:	4785                	li	a5,1
    80004786:	c0dc                	sw	a5,4(s1)
      release(&ftable.lock);
    80004788:	0001d517          	auipc	a0,0x1d
    8000478c:	b8850513          	addi	a0,a0,-1144 # 80021310 <ftable>
    80004790:	d32fc0ef          	jal	80000cc2 <release>
}
    80004794:	8526                	mv	a0,s1
    80004796:	60e2                	ld	ra,24(sp)
    80004798:	6442                	ld	s0,16(sp)
    8000479a:	64a2                	ld	s1,8(sp)
    8000479c:	6105                	addi	sp,sp,32
    8000479e:	8082                	ret

00000000800047a0 <filedup>:

// Increment ref count for file f.
struct file *
filedup(struct file *f)
{
    800047a0:	1101                	addi	sp,sp,-32
    800047a2:	ec06                	sd	ra,24(sp)
    800047a4:	e822                	sd	s0,16(sp)
    800047a6:	e426                	sd	s1,8(sp)
    800047a8:	1000                	addi	s0,sp,32
    800047aa:	84aa                	mv	s1,a0
  acquire(&ftable.lock);
    800047ac:	0001d517          	auipc	a0,0x1d
    800047b0:	b6450513          	addi	a0,a0,-1180 # 80021310 <ftable>
    800047b4:	c8afc0ef          	jal	80000c3e <acquire>
  if (f->ref < 1)
    800047b8:	40dc                	lw	a5,4(s1)
    800047ba:	02f05063          	blez	a5,800047da <filedup+0x3a>
    panic("filedup");
  f->ref++;
    800047be:	2785                	addiw	a5,a5,1
    800047c0:	c0dc                	sw	a5,4(s1)
  release(&ftable.lock);
    800047c2:	0001d517          	auipc	a0,0x1d
    800047c6:	b4e50513          	addi	a0,a0,-1202 # 80021310 <ftable>
    800047ca:	cf8fc0ef          	jal	80000cc2 <release>
  return f;
}
    800047ce:	8526                	mv	a0,s1
    800047d0:	60e2                	ld	ra,24(sp)
    800047d2:	6442                	ld	s0,16(sp)
    800047d4:	64a2                	ld	s1,8(sp)
    800047d6:	6105                	addi	sp,sp,32
    800047d8:	8082                	ret
    panic("filedup");
    800047da:	00004517          	auipc	a0,0x4
    800047de:	ee650513          	addi	a0,a0,-282 # 800086c0 <etext+0x6c0>
    800047e2:	866fc0ef          	jal	80000848 <panic>

00000000800047e6 <fileclose>:

// Close file f.  (Decrement ref count, close when reaches 0.)
void
fileclose(struct file *f)
{
    800047e6:	7139                	addi	sp,sp,-64
    800047e8:	fc06                	sd	ra,56(sp)
    800047ea:	f822                	sd	s0,48(sp)
    800047ec:	f426                	sd	s1,40(sp)
    800047ee:	0080                	addi	s0,sp,64
    800047f0:	84aa                	mv	s1,a0
  struct file ff;

  acquire(&ftable.lock);
    800047f2:	0001d517          	auipc	a0,0x1d
    800047f6:	b1e50513          	addi	a0,a0,-1250 # 80021310 <ftable>
    800047fa:	c44fc0ef          	jal	80000c3e <acquire>
  if (f->ref < 1)
    800047fe:	40dc                	lw	a5,4(s1)
    80004800:	04f05a63          	blez	a5,80004854 <fileclose+0x6e>
    panic("fileclose");
  if (--f->ref > 0) {
    80004804:	37fd                	addiw	a5,a5,-1
    80004806:	c0dc                	sw	a5,4(s1)
    80004808:	06f04063          	bgtz	a5,80004868 <fileclose+0x82>
    8000480c:	f04a                	sd	s2,32(sp)
    8000480e:	ec4e                	sd	s3,24(sp)
    80004810:	e852                	sd	s4,16(sp)
    80004812:	e456                	sd	s5,8(sp)
    release(&ftable.lock);
    return;
  }
  ff = *f;
    80004814:	0004a903          	lw	s2,0(s1)
    80004818:	0094c783          	lbu	a5,9(s1)
    8000481c:	89be                	mv	s3,a5
    8000481e:	689c                	ld	a5,16(s1)
    80004820:	8a3e                	mv	s4,a5
    80004822:	6c9c                	ld	a5,24(s1)
    80004824:	8abe                	mv	s5,a5
  f->ref = 0;
    80004826:	0004a223          	sw	zero,4(s1)
  f->type = FD_NONE;
    8000482a:	0004a023          	sw	zero,0(s1)
  release(&ftable.lock);
    8000482e:	0001d517          	auipc	a0,0x1d
    80004832:	ae250513          	addi	a0,a0,-1310 # 80021310 <ftable>
    80004836:	c8cfc0ef          	jal	80000cc2 <release>

  if (ff.type == FD_PIPE) {
    8000483a:	4785                	li	a5,1
    8000483c:	04f90163          	beq	s2,a5,8000487e <fileclose+0x98>
    pipeclose(ff.pipe, ff.writable);
  } else if (ff.type == FD_INODE || ff.type == FD_DEVICE) {
    80004840:	ffe9079b          	addiw	a5,s2,-2
    80004844:	4705                	li	a4,1
    80004846:	04f77563          	bgeu	a4,a5,80004890 <fileclose+0xaa>
    8000484a:	7902                	ld	s2,32(sp)
    8000484c:	69e2                	ld	s3,24(sp)
    8000484e:	6a42                	ld	s4,16(sp)
    80004850:	6aa2                	ld	s5,8(sp)
    80004852:	a00d                	j	80004874 <fileclose+0x8e>
    80004854:	f04a                	sd	s2,32(sp)
    80004856:	ec4e                	sd	s3,24(sp)
    80004858:	e852                	sd	s4,16(sp)
    8000485a:	e456                	sd	s5,8(sp)
    panic("fileclose");
    8000485c:	00004517          	auipc	a0,0x4
    80004860:	e6c50513          	addi	a0,a0,-404 # 800086c8 <etext+0x6c8>
    80004864:	fe5fb0ef          	jal	80000848 <panic>
    release(&ftable.lock);
    80004868:	0001d517          	auipc	a0,0x1d
    8000486c:	aa850513          	addi	a0,a0,-1368 # 80021310 <ftable>
    80004870:	c52fc0ef          	jal	80000cc2 <release>
    begin_op();
    iput(ff.ip);
    end_op();
  }
}
    80004874:	70e2                	ld	ra,56(sp)
    80004876:	7442                	ld	s0,48(sp)
    80004878:	74a2                	ld	s1,40(sp)
    8000487a:	6121                	addi	sp,sp,64
    8000487c:	8082                	ret
    pipeclose(ff.pipe, ff.writable);
    8000487e:	85ce                	mv	a1,s3
    80004880:	8552                	mv	a0,s4
    80004882:	398000ef          	jal	80004c1a <pipeclose>
    80004886:	7902                	ld	s2,32(sp)
    80004888:	69e2                	ld	s3,24(sp)
    8000488a:	6a42                	ld	s4,16(sp)
    8000488c:	6aa2                	ld	s5,8(sp)
    8000488e:	b7dd                	j	80004874 <fileclose+0x8e>
    begin_op();
    80004890:	aa1ff0ef          	jal	80004330 <begin_op>
    iput(ff.ip);
    80004894:	8556                	mv	a0,s5
    80004896:	9aaff0ef          	jal	80003a40 <iput>
    end_op();
    8000489a:	b23ff0ef          	jal	800043bc <end_op>
    8000489e:	7902                	ld	s2,32(sp)
    800048a0:	69e2                	ld	s3,24(sp)
    800048a2:	6a42                	ld	s4,16(sp)
    800048a4:	6aa2                	ld	s5,8(sp)
    800048a6:	b7f9                	j	80004874 <fileclose+0x8e>

00000000800048a8 <filestat>:

// Get metadata about file f.
// addr is a user virtual address, pointing to a struct stat.
int
filestat(struct file *f, uint64 addr)
{
    800048a8:	715d                	addi	sp,sp,-80
    800048aa:	e486                	sd	ra,72(sp)
    800048ac:	e0a2                	sd	s0,64(sp)
    800048ae:	fc26                	sd	s1,56(sp)
    800048b0:	f052                	sd	s4,32(sp)
    800048b2:	0880                	addi	s0,sp,80
    800048b4:	84aa                	mv	s1,a0
    800048b6:	8a2e                	mv	s4,a1
  struct proc *p = myproc();
    800048b8:	868fd0ef          	jal	80001920 <myproc>
  struct stat st;

  if (f->type == FD_INODE || f->type == FD_DEVICE) {
    800048bc:	409c                	lw	a5,0(s1)
    800048be:	37f9                	addiw	a5,a5,-2
    800048c0:	4705                	li	a4,1
    800048c2:	04f76463          	bltu	a4,a5,8000490a <filestat+0x62>
    800048c6:	f84a                	sd	s2,48(sp)
    800048c8:	f44e                	sd	s3,40(sp)
    800048ca:	892a                	mv	s2,a0
    ilock(f->ip);
    800048cc:	6c88                	ld	a0,24(s1)
    800048ce:	ff1fe0ef          	jal	800038be <ilock>
    stati(f->ip, &st);
    800048d2:	fb840993          	addi	s3,s0,-72
    800048d6:	85ce                	mv	a1,s3
    800048d8:	6c88                	ld	a0,24(s1)
    800048da:	b90ff0ef          	jal	80003c6a <stati>
    iunlock(f->ip);
    800048de:	6c88                	ld	a0,24(s1)
    800048e0:	88cff0ef          	jal	8000396c <iunlock>
    if (copyout(p->pagetable, p->sz, addr, (char *)&st, sizeof(st)) < 0)
    800048e4:	4761                	li	a4,24
    800048e6:	86ce                	mv	a3,s3
    800048e8:	8652                	mv	a2,s4
    800048ea:	04893583          	ld	a1,72(s2)
    800048ee:	05093503          	ld	a0,80(s2)
    800048f2:	c81fc0ef          	jal	80001572 <copyout>
    800048f6:	41f5551b          	sraiw	a0,a0,0x1f
    800048fa:	7942                	ld	s2,48(sp)
    800048fc:	79a2                	ld	s3,40(sp)
      return -1;
    return 0;
  }
  return -1;
}
    800048fe:	60a6                	ld	ra,72(sp)
    80004900:	6406                	ld	s0,64(sp)
    80004902:	74e2                	ld	s1,56(sp)
    80004904:	7a02                	ld	s4,32(sp)
    80004906:	6161                	addi	sp,sp,80
    80004908:	8082                	ret
  return -1;
    8000490a:	557d                	li	a0,-1
    8000490c:	bfcd                	j	800048fe <filestat+0x56>

000000008000490e <fileread>:

// Read from file f.
// addr is a user virtual address.
int
fileread(struct file *f, uint64 addr, int n)
{
    8000490e:	7179                	addi	sp,sp,-48
    80004910:	f406                	sd	ra,40(sp)
    80004912:	f022                	sd	s0,32(sp)
    80004914:	e84a                	sd	s2,16(sp)
    80004916:	1800                	addi	s0,sp,48
  int r = 0;

  if (f->readable == 0 || n < 0)
    80004918:	00854783          	lbu	a5,8(a0)
    8000491c:	0017b793          	seqz	a5,a5
    80004920:	01f6571b          	srliw	a4,a2,0x1f
    80004924:	8fd9                	or	a5,a5,a4
    80004926:	e3c5                	bnez	a5,800049c6 <fileread+0xb8>
    80004928:	ec26                	sd	s1,24(sp)
    8000492a:	e44e                	sd	s3,8(sp)
    8000492c:	84aa                	mv	s1,a0
    8000492e:	892e                	mv	s2,a1
    80004930:	89b2                	mv	s3,a2
    return -1;

  if (f->type == FD_PIPE) {
    80004932:	411c                	lw	a5,0(a0)
    80004934:	4705                	li	a4,1
    80004936:	04e78363          	beq	a5,a4,8000497c <fileread+0x6e>
    r = piperead(f->pipe, addr, n);
  } else if (f->type == FD_DEVICE) {
    8000493a:	470d                	li	a4,3
    8000493c:	04e78763          	beq	a5,a4,8000498a <fileread+0x7c>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
      return -1;
    r = devsw[f->major].read(1, addr, n);
  } else if (f->type == FD_INODE) {
    80004940:	4709                	li	a4,2
    80004942:	06e79a63          	bne	a5,a4,800049b6 <fileread+0xa8>
    ilock(f->ip);
    80004946:	6d08                	ld	a0,24(a0)
    80004948:	f77fe0ef          	jal	800038be <ilock>
    if ((r = readi(f->ip, 1, addr, f->off, n)) > 0)
    8000494c:	874e                	mv	a4,s3
    8000494e:	5094                	lw	a3,32(s1)
    80004950:	864a                	mv	a2,s2
    80004952:	4585                	li	a1,1
    80004954:	6c88                	ld	a0,24(s1)
    80004956:	b42ff0ef          	jal	80003c98 <readi>
    8000495a:	892a                	mv	s2,a0
    8000495c:	00a05563          	blez	a0,80004966 <fileread+0x58>
      f->off += r;
    80004960:	509c                	lw	a5,32(s1)
    80004962:	9fa9                	addw	a5,a5,a0
    80004964:	d09c                	sw	a5,32(s1)
    iunlock(f->ip);
    80004966:	6c88                	ld	a0,24(s1)
    80004968:	804ff0ef          	jal	8000396c <iunlock>
    8000496c:	64e2                	ld	s1,24(sp)
    8000496e:	69a2                	ld	s3,8(sp)
  } else {
    panic("fileread");
  }

  return r;
}
    80004970:	854a                	mv	a0,s2
    80004972:	70a2                	ld	ra,40(sp)
    80004974:	7402                	ld	s0,32(sp)
    80004976:	6942                	ld	s2,16(sp)
    80004978:	6145                	addi	sp,sp,48
    8000497a:	8082                	ret
    r = piperead(f->pipe, addr, n);
    8000497c:	6908                	ld	a0,16(a0)
    8000497e:	416000ef          	jal	80004d94 <piperead>
    80004982:	892a                	mv	s2,a0
    80004984:	64e2                	ld	s1,24(sp)
    80004986:	69a2                	ld	s3,8(sp)
    80004988:	b7e5                	j	80004970 <fileread+0x62>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].read)
    8000498a:	02451783          	lh	a5,36(a0)
    8000498e:	03079693          	slli	a3,a5,0x30
    80004992:	92c1                	srli	a3,a3,0x30
    80004994:	4725                	li	a4,9
    80004996:	02d76663          	bltu	a4,a3,800049c2 <fileread+0xb4>
    8000499a:	0792                	slli	a5,a5,0x4
    8000499c:	0001d717          	auipc	a4,0x1d
    800049a0:	8d470713          	addi	a4,a4,-1836 # 80021270 <devsw>
    800049a4:	97ba                	add	a5,a5,a4
    800049a6:	639c                	ld	a5,0(a5)
    800049a8:	c395                	beqz	a5,800049cc <fileread+0xbe>
    r = devsw[f->major].read(1, addr, n);
    800049aa:	4505                	li	a0,1
    800049ac:	9782                	jalr	a5
    800049ae:	892a                	mv	s2,a0
    800049b0:	64e2                	ld	s1,24(sp)
    800049b2:	69a2                	ld	s3,8(sp)
    800049b4:	bf75                	j	80004970 <fileread+0x62>
    panic("fileread");
    800049b6:	00004517          	auipc	a0,0x4
    800049ba:	d2250513          	addi	a0,a0,-734 # 800086d8 <etext+0x6d8>
    800049be:	e8bfb0ef          	jal	80000848 <panic>
    800049c2:	64e2                	ld	s1,24(sp)
    800049c4:	69a2                	ld	s3,8(sp)
    return -1;
    800049c6:	57fd                	li	a5,-1
    800049c8:	893e                	mv	s2,a5
    800049ca:	b75d                	j	80004970 <fileread+0x62>
    800049cc:	64e2                	ld	s1,24(sp)
    800049ce:	69a2                	ld	s3,8(sp)
    800049d0:	bfdd                	j	800049c6 <fileread+0xb8>

00000000800049d2 <filewrite>:
int
filewrite(struct file *f, uint64 addr, int n)
{
  int r, ret = 0;

  if (f->writable == 0 || n < 0)
    800049d2:	00954783          	lbu	a5,9(a0)
    800049d6:	0017b793          	seqz	a5,a5
    800049da:	01f6571b          	srliw	a4,a2,0x1f
    800049de:	8fd9                	or	a5,a5,a4
    800049e0:	12079363          	bnez	a5,80004b06 <filewrite+0x134>
{
    800049e4:	711d                	addi	sp,sp,-96
    800049e6:	ec86                	sd	ra,88(sp)
    800049e8:	e8a2                	sd	s0,80(sp)
    800049ea:	e0ca                	sd	s2,64(sp)
    800049ec:	f456                	sd	s5,40(sp)
    800049ee:	f05a                	sd	s6,32(sp)
    800049f0:	1080                	addi	s0,sp,96
    800049f2:	892a                	mv	s2,a0
    800049f4:	8b2e                	mv	s6,a1
    800049f6:	8ab2                	mv	s5,a2
    return -1;

  if (f->type == FD_PIPE) {
    800049f8:	411c                	lw	a5,0(a0)
    800049fa:	4705                	li	a4,1
    800049fc:	02e78a63          	beq	a5,a4,80004a30 <filewrite+0x5e>
    ret = pipewrite(f->pipe, addr, n);
  } else if (f->type == FD_DEVICE) {
    80004a00:	470d                	li	a4,3
    80004a02:	02e78b63          	beq	a5,a4,80004a38 <filewrite+0x66>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
      return -1;
    ret = devsw[f->major].write(1, addr, n);
  } else if (f->type == FD_INODE) {
    80004a06:	4709                	li	a4,2
    80004a08:	0ce79763          	bne	a5,a4,80004ad6 <filewrite+0x104>
    // the maximum log transaction size, including
    // i-node, indirect block, allocation blocks,
    // and 2 blocks of slop for non-aligned writes.
    int max = ((MAXOPBLOCKS - 1 - 1 - 2) / 2) * BSIZE;
    int i = 0;
    while (i < n) {
    80004a0c:	0ec05363          	blez	a2,80004af2 <filewrite+0x120>
    80004a10:	e4a6                	sd	s1,72(sp)
    80004a12:	fc4e                	sd	s3,56(sp)
    80004a14:	f852                	sd	s4,48(sp)
    80004a16:	ec5e                	sd	s7,24(sp)
    80004a18:	e862                	sd	s8,16(sp)
    80004a1a:	e466                	sd	s9,8(sp)
    int i = 0;
    80004a1c:	4a01                	li	s4,0
      int n1 = n - i;
      if (n1 > max)
    80004a1e:	6b85                	lui	s7,0x1
    80004a20:	c00b8b93          	addi	s7,s7,-1024 # c00 <_entry-0x7ffff400>
    80004a24:	6785                	lui	a5,0x1
    80004a26:	c007879b          	addiw	a5,a5,-1024 # c00 <_entry-0x7ffff400>
    80004a2a:	8cbe                	mv	s9,a5
        n1 = max;

      begin_op();
      ilock(f->ip);
      if ((r = writei(f->ip, 1, addr + i, f->off, n1)) > 0)
    80004a2c:	4c05                	li	s8,1
    80004a2e:	a8ad                	j	80004aa8 <filewrite+0xd6>
    ret = pipewrite(f->pipe, addr, n);
    80004a30:	6908                	ld	a0,16(a0)
    80004a32:	246000ef          	jal	80004c78 <pipewrite>
    80004a36:	a849                	j	80004ac8 <filewrite+0xf6>
    if (f->major < 0 || f->major >= NDEV || !devsw[f->major].write)
    80004a38:	02451783          	lh	a5,36(a0)
    80004a3c:	03079693          	slli	a3,a5,0x30
    80004a40:	92c1                	srli	a3,a3,0x30
    80004a42:	4725                	li	a4,9
    80004a44:	0ad76563          	bltu	a4,a3,80004aee <filewrite+0x11c>
    80004a48:	0792                	slli	a5,a5,0x4
    80004a4a:	0001d717          	auipc	a4,0x1d
    80004a4e:	82670713          	addi	a4,a4,-2010 # 80021270 <devsw>
    80004a52:	97ba                	add	a5,a5,a4
    80004a54:	679c                	ld	a5,8(a5)
    80004a56:	cfc1                	beqz	a5,80004aee <filewrite+0x11c>
    ret = devsw[f->major].write(1, addr, n);
    80004a58:	4505                	li	a0,1
    80004a5a:	9782                	jalr	a5
    80004a5c:	a0b5                	j	80004ac8 <filewrite+0xf6>
      if (n1 > max)
    80004a5e:	2981                	sext.w	s3,s3
      begin_op();
    80004a60:	8d1ff0ef          	jal	80004330 <begin_op>
      ilock(f->ip);
    80004a64:	01893503          	ld	a0,24(s2)
    80004a68:	e57fe0ef          	jal	800038be <ilock>
      if ((r = writei(f->ip, 1, addr + i, f->off, n1)) > 0)
    80004a6c:	874e                	mv	a4,s3
    80004a6e:	02092683          	lw	a3,32(s2)
    80004a72:	016a0633          	add	a2,s4,s6
    80004a76:	85e2                	mv	a1,s8
    80004a78:	01893503          	ld	a0,24(s2)
    80004a7c:	b0eff0ef          	jal	80003d8a <writei>
    80004a80:	84aa                	mv	s1,a0
    80004a82:	00a05763          	blez	a0,80004a90 <filewrite+0xbe>
        f->off += r;
    80004a86:	02092783          	lw	a5,32(s2)
    80004a8a:	9fa9                	addw	a5,a5,a0
    80004a8c:	02f92023          	sw	a5,32(s2)
      iunlock(f->ip);
    80004a90:	01893503          	ld	a0,24(s2)
    80004a94:	ed9fe0ef          	jal	8000396c <iunlock>
      end_op();
    80004a98:	925ff0ef          	jal	800043bc <end_op>

      if (r != n1) {
    80004a9c:	00999d63          	bne	s3,s1,80004ab6 <filewrite+0xe4>
        // error from writei
        break;
      }
      i += r;
    80004aa0:	01448a3b          	addw	s4,s1,s4
    while (i < n) {
    80004aa4:	015a5963          	bge	s4,s5,80004ab6 <filewrite+0xe4>
      int n1 = n - i;
    80004aa8:	414a87bb          	subw	a5,s5,s4
    80004aac:	89be                	mv	s3,a5
      if (n1 > max)
    80004aae:	fafbd8e3          	bge	s7,a5,80004a5e <filewrite+0x8c>
    80004ab2:	89e6                	mv	s3,s9
    80004ab4:	b76d                	j	80004a5e <filewrite+0x8c>
    }
    ret = (i == n ? n : -1);
    80004ab6:	054a9063          	bne	s5,s4,80004af6 <filewrite+0x124>
    80004aba:	8556                	mv	a0,s5
    80004abc:	64a6                	ld	s1,72(sp)
    80004abe:	79e2                	ld	s3,56(sp)
    80004ac0:	7a42                	ld	s4,48(sp)
    80004ac2:	6be2                	ld	s7,24(sp)
    80004ac4:	6c42                	ld	s8,16(sp)
    80004ac6:	6ca2                	ld	s9,8(sp)
  } else {
    panic("filewrite");
  }

  return ret;
}
    80004ac8:	60e6                	ld	ra,88(sp)
    80004aca:	6446                	ld	s0,80(sp)
    80004acc:	6906                	ld	s2,64(sp)
    80004ace:	7aa2                	ld	s5,40(sp)
    80004ad0:	7b02                	ld	s6,32(sp)
    80004ad2:	6125                	addi	sp,sp,96
    80004ad4:	8082                	ret
    80004ad6:	e4a6                	sd	s1,72(sp)
    80004ad8:	fc4e                	sd	s3,56(sp)
    80004ada:	f852                	sd	s4,48(sp)
    80004adc:	ec5e                	sd	s7,24(sp)
    80004ade:	e862                	sd	s8,16(sp)
    80004ae0:	e466                	sd	s9,8(sp)
    panic("filewrite");
    80004ae2:	00004517          	auipc	a0,0x4
    80004ae6:	c0650513          	addi	a0,a0,-1018 # 800086e8 <etext+0x6e8>
    80004aea:	d5ffb0ef          	jal	80000848 <panic>
    return -1;
    80004aee:	557d                	li	a0,-1
    80004af0:	bfe1                	j	80004ac8 <filewrite+0xf6>
    ret = (i == n ? n : -1);
    80004af2:	8532                	mv	a0,a2
    80004af4:	bfd1                	j	80004ac8 <filewrite+0xf6>
    80004af6:	557d                	li	a0,-1
    80004af8:	64a6                	ld	s1,72(sp)
    80004afa:	79e2                	ld	s3,56(sp)
    80004afc:	7a42                	ld	s4,48(sp)
    80004afe:	6be2                	ld	s7,24(sp)
    80004b00:	6c42                	ld	s8,16(sp)
    80004b02:	6ca2                	ld	s9,8(sp)
    80004b04:	b7d1                	j	80004ac8 <filewrite+0xf6>
    return -1;
    80004b06:	557d                	li	a0,-1
}
    80004b08:	8082                	ret

0000000080004b0a <nopenfile>:


uint64
nopenfile(void)
{
    80004b0a:	1101                	addi	sp,sp,-32
    80004b0c:	ec06                	sd	ra,24(sp)
    80004b0e:	e822                	sd	s0,16(sp)
    80004b10:	e426                	sd	s1,8(sp)
    80004b12:	1000                	addi	s0,sp,32
  struct file *f;
  uint64 count = 0;

  acquire(&ftable.lock);
    80004b14:	0001c517          	auipc	a0,0x1c
    80004b18:	7fc50513          	addi	a0,a0,2044 # 80021310 <ftable>
    80004b1c:	922fc0ef          	jal	80000c3e <acquire>
  uint64 count = 0;
    80004b20:	4481                	li	s1,0
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80004b22:	0001d797          	auipc	a5,0x1d
    80004b26:	80678793          	addi	a5,a5,-2042 # 80021328 <ftable+0x18>
    80004b2a:	0001d697          	auipc	a3,0x1d
    80004b2e:	79e68693          	addi	a3,a3,1950 # 800222c8 <disk>
    if(f->ref > 0)
    80004b32:	43d8                	lw	a4,4(a5)
      count++;
    80004b34:	00e02733          	sgtz	a4,a4
    80004b38:	94ba                	add	s1,s1,a4
  for(f = ftable.file; f < ftable.file + NFILE; f++){
    80004b3a:	02878793          	addi	a5,a5,40
    80004b3e:	fed79ae3          	bne	a5,a3,80004b32 <nopenfile+0x28>
  }
  release(&ftable.lock);
    80004b42:	0001c517          	auipc	a0,0x1c
    80004b46:	7ce50513          	addi	a0,a0,1998 # 80021310 <ftable>
    80004b4a:	978fc0ef          	jal	80000cc2 <release>

  return count;
}
    80004b4e:	8526                	mv	a0,s1
    80004b50:	60e2                	ld	ra,24(sp)
    80004b52:	6442                	ld	s0,16(sp)
    80004b54:	64a2                	ld	s1,8(sp)
    80004b56:	6105                	addi	sp,sp,32
    80004b58:	8082                	ret

0000000080004b5a <pipealloc>:
  int writeopen; // write fd is still open
};

int
pipealloc(struct file **f0, struct file **f1)
{
    80004b5a:	7179                	addi	sp,sp,-48
    80004b5c:	f406                	sd	ra,40(sp)
    80004b5e:	f022                	sd	s0,32(sp)
    80004b60:	ec26                	sd	s1,24(sp)
    80004b62:	e052                	sd	s4,0(sp)
    80004b64:	1800                	addi	s0,sp,48
    80004b66:	84aa                	mv	s1,a0
    80004b68:	8a2e                	mv	s4,a1
  struct pipe *pi;

  pi = 0;
  *f0 = *f1 = 0;
    80004b6a:	0005b023          	sd	zero,0(a1)
    80004b6e:	00053023          	sd	zero,0(a0)
  if ((*f0 = filealloc()) == 0 || (*f1 = filealloc()) == 0)
    80004b72:	bd1ff0ef          	jal	80004742 <filealloc>
    80004b76:	e088                	sd	a0,0(s1)
    80004b78:	c549                	beqz	a0,80004c02 <pipealloc+0xa8>
    80004b7a:	bc9ff0ef          	jal	80004742 <filealloc>
    80004b7e:	00aa3023          	sd	a0,0(s4)
    80004b82:	cd25                	beqz	a0,80004bfa <pipealloc+0xa0>
    80004b84:	e84a                	sd	s2,16(sp)
    goto bad;
  if ((pi = (struct pipe *)kalloc()) == 0)
    80004b86:	f99fb0ef          	jal	80000b1e <kalloc>
    80004b8a:	892a                	mv	s2,a0
    80004b8c:	c12d                	beqz	a0,80004bee <pipealloc+0x94>
    80004b8e:	e44e                	sd	s3,8(sp)
    goto bad;
  pi->readopen = 1;
    80004b90:	4985                	li	s3,1
    80004b92:	23352023          	sw	s3,544(a0)
  pi->writeopen = 1;
    80004b96:	23352223          	sw	s3,548(a0)
  pi->nwrite = 0;
    80004b9a:	20052e23          	sw	zero,540(a0)
  pi->nread = 0;
    80004b9e:	20052c23          	sw	zero,536(a0)
  initlock(&pi->lock, "pipe");
    80004ba2:	00004597          	auipc	a1,0x4
    80004ba6:	89658593          	addi	a1,a1,-1898 # 80008438 <etext+0x438>
    80004baa:	814fc0ef          	jal	80000bbe <initlock>
  (*f0)->type = FD_PIPE;
    80004bae:	609c                	ld	a5,0(s1)
    80004bb0:	0137a023          	sw	s3,0(a5)
  (*f0)->readable = 1;
    80004bb4:	609c                	ld	a5,0(s1)
    80004bb6:	01378423          	sb	s3,8(a5)
  (*f0)->writable = 0;
    80004bba:	609c                	ld	a5,0(s1)
    80004bbc:	000784a3          	sb	zero,9(a5)
  (*f0)->pipe = pi;
    80004bc0:	609c                	ld	a5,0(s1)
    80004bc2:	0127b823          	sd	s2,16(a5)
  (*f1)->type = FD_PIPE;
    80004bc6:	000a3783          	ld	a5,0(s4)
    80004bca:	0137a023          	sw	s3,0(a5)
  (*f1)->readable = 0;
    80004bce:	000a3783          	ld	a5,0(s4)
    80004bd2:	00078423          	sb	zero,8(a5)
  (*f1)->writable = 1;
    80004bd6:	000a3783          	ld	a5,0(s4)
    80004bda:	013784a3          	sb	s3,9(a5)
  (*f1)->pipe = pi;
    80004bde:	000a3783          	ld	a5,0(s4)
    80004be2:	0127b823          	sd	s2,16(a5)
  return 0;
    80004be6:	4501                	li	a0,0
    80004be8:	6942                	ld	s2,16(sp)
    80004bea:	69a2                	ld	s3,8(sp)
    80004bec:	a00d                	j	80004c0e <pipealloc+0xb4>

bad:
  if (pi)
    kfree((char *)pi);
  if (*f0)
    80004bee:	6088                	ld	a0,0(s1)
    80004bf0:	c119                	beqz	a0,80004bf6 <pipealloc+0x9c>
    80004bf2:	6942                	ld	s2,16(sp)
    80004bf4:	a029                	j	80004bfe <pipealloc+0xa4>
    80004bf6:	6942                	ld	s2,16(sp)
    80004bf8:	a029                	j	80004c02 <pipealloc+0xa8>
    80004bfa:	6088                	ld	a0,0(s1)
    80004bfc:	c901                	beqz	a0,80004c0c <pipealloc+0xb2>
    fileclose(*f0);
    80004bfe:	be9ff0ef          	jal	800047e6 <fileclose>
  if (*f1)
    80004c02:	000a3503          	ld	a0,0(s4)
    80004c06:	c119                	beqz	a0,80004c0c <pipealloc+0xb2>
    fileclose(*f1);
    80004c08:	bdfff0ef          	jal	800047e6 <fileclose>
  return -1;
    80004c0c:	557d                	li	a0,-1
}
    80004c0e:	70a2                	ld	ra,40(sp)
    80004c10:	7402                	ld	s0,32(sp)
    80004c12:	64e2                	ld	s1,24(sp)
    80004c14:	6a02                	ld	s4,0(sp)
    80004c16:	6145                	addi	sp,sp,48
    80004c18:	8082                	ret

0000000080004c1a <pipeclose>:

void
pipeclose(struct pipe *pi, int writable)
{
    80004c1a:	1101                	addi	sp,sp,-32
    80004c1c:	ec06                	sd	ra,24(sp)
    80004c1e:	e822                	sd	s0,16(sp)
    80004c20:	e426                	sd	s1,8(sp)
    80004c22:	e04a                	sd	s2,0(sp)
    80004c24:	1000                	addi	s0,sp,32
    80004c26:	84aa                	mv	s1,a0
    80004c28:	892e                	mv	s2,a1
  acquire(&pi->lock);
    80004c2a:	814fc0ef          	jal	80000c3e <acquire>
  if (writable) {
    80004c2e:	02090763          	beqz	s2,80004c5c <pipeclose+0x42>
    pi->writeopen = 0;
    80004c32:	2204a223          	sw	zero,548(s1)
    wakeup(&pi->nread);
    80004c36:	21848513          	addi	a0,s1,536
    80004c3a:	c0efd0ef          	jal	80002048 <wakeup>
  } else {
    pi->readopen = 0;
    wakeup(&pi->nwrite);
  }
  if (pi->readopen == 0 && pi->writeopen == 0) {
    80004c3e:	2204a783          	lw	a5,544(s1)
    80004c42:	e781                	bnez	a5,80004c4a <pipeclose+0x30>
    80004c44:	2244a783          	lw	a5,548(s1)
    80004c48:	c38d                	beqz	a5,80004c6a <pipeclose+0x50>
    release(&pi->lock);
    kfree((char *)pi);
  } else
    release(&pi->lock);
    80004c4a:	8526                	mv	a0,s1
    80004c4c:	876fc0ef          	jal	80000cc2 <release>
}
    80004c50:	60e2                	ld	ra,24(sp)
    80004c52:	6442                	ld	s0,16(sp)
    80004c54:	64a2                	ld	s1,8(sp)
    80004c56:	6902                	ld	s2,0(sp)
    80004c58:	6105                	addi	sp,sp,32
    80004c5a:	8082                	ret
    pi->readopen = 0;
    80004c5c:	2204a023          	sw	zero,544(s1)
    wakeup(&pi->nwrite);
    80004c60:	21c48513          	addi	a0,s1,540
    80004c64:	be4fd0ef          	jal	80002048 <wakeup>
    80004c68:	bfd9                	j	80004c3e <pipeclose+0x24>
    release(&pi->lock);
    80004c6a:	8526                	mv	a0,s1
    80004c6c:	856fc0ef          	jal	80000cc2 <release>
    kfree((char *)pi);
    80004c70:	8526                	mv	a0,s1
    80004c72:	dc5fb0ef          	jal	80000a36 <kfree>
    80004c76:	bfe9                	j	80004c50 <pipeclose+0x36>

0000000080004c78 <pipewrite>:

int
pipewrite(struct pipe *pi, uint64 addr, int n)
{
    80004c78:	7159                	addi	sp,sp,-112
    80004c7a:	f486                	sd	ra,104(sp)
    80004c7c:	f0a2                	sd	s0,96(sp)
    80004c7e:	eca6                	sd	s1,88(sp)
    80004c80:	e8ca                	sd	s2,80(sp)
    80004c82:	e4ce                	sd	s3,72(sp)
    80004c84:	e0d2                	sd	s4,64(sp)
    80004c86:	fc56                	sd	s5,56(sp)
    80004c88:	1880                	addi	s0,sp,112
    80004c8a:	84aa                	mv	s1,a0
    80004c8c:	8aae                	mv	s5,a1
    80004c8e:	8a32                	mv	s4,a2
  int i = 0;
  struct proc *pr = myproc();
    80004c90:	c91fc0ef          	jal	80001920 <myproc>
    80004c94:	89aa                	mv	s3,a0

  acquire(&pi->lock);
    80004c96:	8526                	mv	a0,s1
    80004c98:	fa7fb0ef          	jal	80000c3e <acquire>
  while (i < n) {
    80004c9c:	0f405a63          	blez	s4,80004d90 <pipewrite+0x118>
    80004ca0:	f85a                	sd	s6,48(sp)
    80004ca2:	f45e                	sd	s7,40(sp)
    80004ca4:	f062                	sd	s8,32(sp)
    80004ca6:	ec66                	sd	s9,24(sp)
    80004ca8:	e86a                	sd	s10,16(sp)
  int i = 0;
    80004caa:	4901                	li	s2,0
      release(&pi->lock);
      sleep();
      acquire(&pi->lock);
    } else {
      char ch;
      if (copyin(pr->pagetable, pr->sz, &ch, addr + i, 1) == -1) {
    80004cac:	f9f40c13          	addi	s8,s0,-97
    80004cb0:	4b85                	li	s7,1
    80004cb2:	5b7d                	li	s6,-1
      wakeup(&pi->nread);
    80004cb4:	21848d13          	addi	s10,s1,536
      sleep_prepare(&pi->nwrite);
    80004cb8:	21c48c93          	addi	s9,s1,540
    80004cbc:	a0a1                	j	80004d04 <pipewrite+0x8c>
      release(&pi->lock);
    80004cbe:	8526                	mv	a0,s1
    80004cc0:	802fc0ef          	jal	80000cc2 <release>
      return -1;
    80004cc4:	597d                	li	s2,-1
    80004cc6:	7b42                	ld	s6,48(sp)
    80004cc8:	7ba2                	ld	s7,40(sp)
    80004cca:	7c02                	ld	s8,32(sp)
    80004ccc:	6ce2                	ld	s9,24(sp)
    80004cce:	6d42                	ld	s10,16(sp)
  }
  wakeup(&pi->nread);
  release(&pi->lock);

  return i;
}
    80004cd0:	854a                	mv	a0,s2
    80004cd2:	70a6                	ld	ra,104(sp)
    80004cd4:	7406                	ld	s0,96(sp)
    80004cd6:	64e6                	ld	s1,88(sp)
    80004cd8:	6946                	ld	s2,80(sp)
    80004cda:	69a6                	ld	s3,72(sp)
    80004cdc:	6a06                	ld	s4,64(sp)
    80004cde:	7ae2                	ld	s5,56(sp)
    80004ce0:	6165                	addi	sp,sp,112
    80004ce2:	8082                	ret
      wakeup(&pi->nread);
    80004ce4:	856a                	mv	a0,s10
    80004ce6:	b62fd0ef          	jal	80002048 <wakeup>
      sleep_prepare(&pi->nwrite);
    80004cea:	8566                	mv	a0,s9
    80004cec:	af0fd0ef          	jal	80001fdc <sleep_prepare>
      release(&pi->lock);
    80004cf0:	8526                	mv	a0,s1
    80004cf2:	fd1fb0ef          	jal	80000cc2 <release>
      sleep();
    80004cf6:	b22fd0ef          	jal	80002018 <sleep>
      acquire(&pi->lock);
    80004cfa:	8526                	mv	a0,s1
    80004cfc:	f43fb0ef          	jal	80000c3e <acquire>
  while (i < n) {
    80004d00:	07495b63          	bge	s2,s4,80004d76 <pipewrite+0xfe>
    if (pi->readopen == 0 || killed(pr)) {
    80004d04:	2204a783          	lw	a5,544(s1)
    80004d08:	dbdd                	beqz	a5,80004cbe <pipewrite+0x46>
    80004d0a:	854e                	mv	a0,s3
    80004d0c:	d2afd0ef          	jal	80002236 <killed>
    80004d10:	f55d                	bnez	a0,80004cbe <pipewrite+0x46>
    if (pi->nwrite == pi->nread + PIPESIZE) { //DOC: pipewrite-full
    80004d12:	2184a783          	lw	a5,536(s1)
    80004d16:	21c4a703          	lw	a4,540(s1)
    80004d1a:	2007879b          	addiw	a5,a5,512
    80004d1e:	fcf703e3          	beq	a4,a5,80004ce4 <pipewrite+0x6c>
      if (copyin(pr->pagetable, pr->sz, &ch, addr + i, 1) == -1) {
    80004d22:	875e                	mv	a4,s7
    80004d24:	015906b3          	add	a3,s2,s5
    80004d28:	8662                	mv	a2,s8
    80004d2a:	0489b583          	ld	a1,72(s3)
    80004d2e:	0509b503          	ld	a0,80(s3)
    80004d32:	901fc0ef          	jal	80001632 <copyin>
    80004d36:	03650163          	beq	a0,s6,80004d58 <pipewrite+0xe0>
      pi->data[pi->nwrite++ % PIPESIZE] = ch;
    80004d3a:	21c4a783          	lw	a5,540(s1)
    80004d3e:	0017871b          	addiw	a4,a5,1
    80004d42:	20e4ae23          	sw	a4,540(s1)
    80004d46:	1ff7f793          	andi	a5,a5,511
    80004d4a:	97a6                	add	a5,a5,s1
    80004d4c:	f9f44703          	lbu	a4,-97(s0)
    80004d50:	00e78c23          	sb	a4,24(a5)
      i++;
    80004d54:	2905                	addiw	s2,s2,1
    80004d56:	b76d                	j	80004d00 <pipewrite+0x88>
        if (i == 0)
    80004d58:	00090863          	beqz	s2,80004d68 <pipewrite+0xf0>
    80004d5c:	7b42                	ld	s6,48(sp)
    80004d5e:	7ba2                	ld	s7,40(sp)
    80004d60:	7c02                	ld	s8,32(sp)
    80004d62:	6ce2                	ld	s9,24(sp)
    80004d64:	6d42                	ld	s10,16(sp)
    80004d66:	a829                	j	80004d80 <pipewrite+0x108>
          i = -1;
    80004d68:	892a                	mv	s2,a0
        break;
    80004d6a:	7b42                	ld	s6,48(sp)
    80004d6c:	7ba2                	ld	s7,40(sp)
    80004d6e:	7c02                	ld	s8,32(sp)
    80004d70:	6ce2                	ld	s9,24(sp)
    80004d72:	6d42                	ld	s10,16(sp)
    80004d74:	a031                	j	80004d80 <pipewrite+0x108>
    80004d76:	7b42                	ld	s6,48(sp)
    80004d78:	7ba2                	ld	s7,40(sp)
    80004d7a:	7c02                	ld	s8,32(sp)
    80004d7c:	6ce2                	ld	s9,24(sp)
    80004d7e:	6d42                	ld	s10,16(sp)
  wakeup(&pi->nread);
    80004d80:	21848513          	addi	a0,s1,536
    80004d84:	ac4fd0ef          	jal	80002048 <wakeup>
  release(&pi->lock);
    80004d88:	8526                	mv	a0,s1
    80004d8a:	f39fb0ef          	jal	80000cc2 <release>
  return i;
    80004d8e:	b789                	j	80004cd0 <pipewrite+0x58>
  int i = 0;
    80004d90:	4901                	li	s2,0
    80004d92:	b7fd                	j	80004d80 <pipewrite+0x108>

0000000080004d94 <piperead>:

int
piperead(struct pipe *pi, uint64 addr, int n)
{
    80004d94:	711d                	addi	sp,sp,-96
    80004d96:	ec86                	sd	ra,88(sp)
    80004d98:	e8a2                	sd	s0,80(sp)
    80004d9a:	e4a6                	sd	s1,72(sp)
    80004d9c:	e0ca                	sd	s2,64(sp)
    80004d9e:	fc4e                	sd	s3,56(sp)
    80004da0:	f852                	sd	s4,48(sp)
    80004da2:	f456                	sd	s5,40(sp)
    80004da4:	1080                	addi	s0,sp,96
    80004da6:	84aa                	mv	s1,a0
    80004da8:	89ae                	mv	s3,a1
    80004daa:	8ab2                	mv	s5,a2
  int i;
  struct proc *pr = myproc();
    80004dac:	b75fc0ef          	jal	80001920 <myproc>
    80004db0:	892a                	mv	s2,a0
  char ch;

  acquire(&pi->lock);
    80004db2:	8526                	mv	a0,s1
    80004db4:	e8bfb0ef          	jal	80000c3e <acquire>
  while (pi->nread == pi->nwrite && pi->writeopen) { //DOC: pipe-empty
    80004db8:	2184a703          	lw	a4,536(s1)
    80004dbc:	21c4a783          	lw	a5,540(s1)
    if (killed(pr)) {
      release(&pi->lock);
      return -1;
    }
    sleep_prepare(&pi->nread); //DOC: piperead-sleep
    80004dc0:	21848a13          	addi	s4,s1,536
  while (pi->nread == pi->nwrite && pi->writeopen) { //DOC: pipe-empty
    80004dc4:	02f71a63          	bne	a4,a5,80004df8 <piperead+0x64>
    80004dc8:	2244a783          	lw	a5,548(s1)
    80004dcc:	c795                	beqz	a5,80004df8 <piperead+0x64>
    if (killed(pr)) {
    80004dce:	854a                	mv	a0,s2
    80004dd0:	c66fd0ef          	jal	80002236 <killed>
    80004dd4:	e149                	bnez	a0,80004e56 <piperead+0xc2>
    sleep_prepare(&pi->nread); //DOC: piperead-sleep
    80004dd6:	8552                	mv	a0,s4
    80004dd8:	a04fd0ef          	jal	80001fdc <sleep_prepare>
    release(&pi->lock);
    80004ddc:	8526                	mv	a0,s1
    80004dde:	ee5fb0ef          	jal	80000cc2 <release>
    sleep();
    80004de2:	a36fd0ef          	jal	80002018 <sleep>
    acquire(&pi->lock);
    80004de6:	8526                	mv	a0,s1
    80004de8:	e57fb0ef          	jal	80000c3e <acquire>
  while (pi->nread == pi->nwrite && pi->writeopen) { //DOC: pipe-empty
    80004dec:	2184a703          	lw	a4,536(s1)
    80004df0:	21c4a783          	lw	a5,540(s1)
    80004df4:	fcf70ae3          	beq	a4,a5,80004dc8 <piperead+0x34>
  }
  for (i = 0; i < n; i++) { //DOC: piperead-copy
    80004df8:	07505a63          	blez	s5,80004e6c <piperead+0xd8>
    80004dfc:	f05a                	sd	s6,32(sp)
    80004dfe:	ec5e                	sd	s7,24(sp)
    80004e00:	e862                	sd	s8,16(sp)
    80004e02:	4a01                	li	s4,0
    if (pi->nread == pi->nwrite)
      break;
    ch = pi->data[pi->nread % PIPESIZE];
    if (copyout(pr->pagetable, pr->sz, addr + i, &ch, 1) == -1) {
    80004e04:	faf40c13          	addi	s8,s0,-81
    80004e08:	4b85                	li	s7,1
    80004e0a:	5b7d                	li	s6,-1
    if (pi->nread == pi->nwrite)
    80004e0c:	2184a783          	lw	a5,536(s1)
    80004e10:	21c4a703          	lw	a4,540(s1)
    80004e14:	06f70363          	beq	a4,a5,80004e7a <piperead+0xe6>
    ch = pi->data[pi->nread % PIPESIZE];
    80004e18:	1ff7f793          	andi	a5,a5,511
    80004e1c:	97a6                	add	a5,a5,s1
    80004e1e:	0187c783          	lbu	a5,24(a5)
    80004e22:	faf407a3          	sb	a5,-81(s0)
    if (copyout(pr->pagetable, pr->sz, addr + i, &ch, 1) == -1) {
    80004e26:	875e                	mv	a4,s7
    80004e28:	86e2                	mv	a3,s8
    80004e2a:	864e                	mv	a2,s3
    80004e2c:	04893583          	ld	a1,72(s2)
    80004e30:	05093503          	ld	a0,80(s2)
    80004e34:	f3efc0ef          	jal	80001572 <copyout>
    80004e38:	03650463          	beq	a0,s6,80004e60 <piperead+0xcc>
      if (i == 0)
        i = -1;
      break;
    }
    pi->nread++;
    80004e3c:	2184a783          	lw	a5,536(s1)
    80004e40:	2785                	addiw	a5,a5,1
    80004e42:	20f4ac23          	sw	a5,536(s1)
  for (i = 0; i < n; i++) { //DOC: piperead-copy
    80004e46:	2a05                	addiw	s4,s4,1
    80004e48:	0985                	addi	s3,s3,1
    80004e4a:	fd4a91e3          	bne	s5,s4,80004e0c <piperead+0x78>
    80004e4e:	7b02                	ld	s6,32(sp)
    80004e50:	6be2                	ld	s7,24(sp)
    80004e52:	6c42                	ld	s8,16(sp)
    80004e54:	a035                	j	80004e80 <piperead+0xec>
      release(&pi->lock);
    80004e56:	8526                	mv	a0,s1
    80004e58:	e6bfb0ef          	jal	80000cc2 <release>
      return -1;
    80004e5c:	5a7d                	li	s4,-1
    80004e5e:	a805                	j	80004e8e <piperead+0xfa>
      if (i == 0)
    80004e60:	000a0863          	beqz	s4,80004e70 <piperead+0xdc>
    80004e64:	7b02                	ld	s6,32(sp)
    80004e66:	6be2                	ld	s7,24(sp)
    80004e68:	6c42                	ld	s8,16(sp)
    80004e6a:	a819                	j	80004e80 <piperead+0xec>
  for (i = 0; i < n; i++) { //DOC: piperead-copy
    80004e6c:	4a01                	li	s4,0
    80004e6e:	a809                	j	80004e80 <piperead+0xec>
        i = -1;
    80004e70:	8a2a                	mv	s4,a0
    80004e72:	7b02                	ld	s6,32(sp)
    80004e74:	6be2                	ld	s7,24(sp)
    80004e76:	6c42                	ld	s8,16(sp)
    80004e78:	a021                	j	80004e80 <piperead+0xec>
    80004e7a:	7b02                	ld	s6,32(sp)
    80004e7c:	6be2                	ld	s7,24(sp)
    80004e7e:	6c42                	ld	s8,16(sp)
  }
  wakeup(&pi->nwrite); //DOC: piperead-wakeup
    80004e80:	21c48513          	addi	a0,s1,540
    80004e84:	9c4fd0ef          	jal	80002048 <wakeup>
  release(&pi->lock);
    80004e88:	8526                	mv	a0,s1
    80004e8a:	e39fb0ef          	jal	80000cc2 <release>
  return i;
}
    80004e8e:	8552                	mv	a0,s4
    80004e90:	60e6                	ld	ra,88(sp)
    80004e92:	6446                	ld	s0,80(sp)
    80004e94:	64a6                	ld	s1,72(sp)
    80004e96:	6906                	ld	s2,64(sp)
    80004e98:	79e2                	ld	s3,56(sp)
    80004e9a:	7a42                	ld	s4,48(sp)
    80004e9c:	7aa2                	ld	s5,40(sp)
    80004e9e:	6125                	addi	sp,sp,96
    80004ea0:	8082                	ret

0000000080004ea2 <flags2perm>:
static int loadseg(pde_t *, uint64, struct inode *, uint, uint);

// map ELF permissions to PTE permission bits.
int
flags2perm(int flags)
{
    80004ea2:	1141                	addi	sp,sp,-16
    80004ea4:	e406                	sd	ra,8(sp)
    80004ea6:	e022                	sd	s0,0(sp)
    80004ea8:	0800                	addi	s0,sp,16
    80004eaa:	87aa                	mv	a5,a0
  int perm = 0;
  if (flags & 0x1)
    80004eac:	0035151b          	slliw	a0,a0,0x3
    80004eb0:	8921                	andi	a0,a0,8
    perm = PTE_X;
  if (flags & 0x2)
    80004eb2:	8b89                	andi	a5,a5,2
    80004eb4:	c399                	beqz	a5,80004eba <flags2perm+0x18>
    perm |= PTE_W;
    80004eb6:	00456513          	ori	a0,a0,4
  return perm;
}
    80004eba:	60a2                	ld	ra,8(sp)
    80004ebc:	6402                	ld	s0,0(sp)
    80004ebe:	0141                	addi	sp,sp,16
    80004ec0:	8082                	ret

0000000080004ec2 <kexec>:
//
// the implementation of the exec() system call
//
int
kexec(char *path, char **argv)
{
    80004ec2:	df010113          	addi	sp,sp,-528
    80004ec6:	20113423          	sd	ra,520(sp)
    80004eca:	20813023          	sd	s0,512(sp)
    80004ece:	ffa6                	sd	s1,504(sp)
    80004ed0:	fbca                	sd	s2,496(sp)
    80004ed2:	0c00                	addi	s0,sp,528
    80004ed4:	892a                	mv	s2,a0
    80004ed6:	e0a43023          	sd	a0,-512(s0)
    80004eda:	deb43c23          	sd	a1,-520(s0)
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
  struct elfhdr elf;
  struct inode *ip;
  struct proghdr ph;
  pagetable_t pagetable = 0, oldpagetable;
  struct proc *p = myproc();
    80004ede:	a43fc0ef          	jal	80001920 <myproc>
    80004ee2:	84aa                	mv	s1,a0

  begin_op();
    80004ee4:	c4cff0ef          	jal	80004330 <begin_op>

  // Open the executable file.
  if ((ip = namei(path)) == 0) {
    80004ee8:	854a                	mv	a0,s2
    80004eea:	a68ff0ef          	jal	80004152 <namei>
    80004eee:	c931                	beqz	a0,80004f42 <kexec+0x80>
    80004ef0:	f3d2                	sd	s4,480(sp)
    80004ef2:	8a2a                	mv	s4,a0
    end_op();
    return -1;
  }
  ilock(ip);
    80004ef4:	9cbfe0ef          	jal	800038be <ilock>

  // Read the ELF header.
  if (readi(ip, 0, (uint64)&elf, 0, sizeof(elf)) != sizeof(elf))
    80004ef8:	04000713          	li	a4,64
    80004efc:	4681                	li	a3,0
    80004efe:	e5040613          	addi	a2,s0,-432
    80004f02:	4581                	li	a1,0
    80004f04:	8552                	mv	a0,s4
    80004f06:	d93fe0ef          	jal	80003c98 <readi>
    80004f0a:	04000793          	li	a5,64
    80004f0e:	00f51a63          	bne	a0,a5,80004f22 <kexec+0x60>
    goto bad;

  // Is this really an ELF file?
  if (elf.magic != ELF_MAGIC)
    80004f12:	e5042703          	lw	a4,-432(s0)
    80004f16:	464c47b7          	lui	a5,0x464c4
    80004f1a:	57f78793          	addi	a5,a5,1407 # 464c457f <_entry-0x39b3ba81>
    80004f1e:	02f70563          	beq	a4,a5,80004f48 <kexec+0x86>

bad:
  if (pagetable)
    proc_freepagetable(pagetable, sz);
  if (ip) {
    iunlockput(ip);
    80004f22:	8552                	mv	a0,s4
    80004f24:	beffe0ef          	jal	80003b12 <iunlockput>
    end_op();
    80004f28:	c94ff0ef          	jal	800043bc <end_op>
    80004f2c:	7a1e                	ld	s4,480(sp)
    return -1;
    80004f2e:	557d                	li	a0,-1
  }
  return -1;
}
    80004f30:	20813083          	ld	ra,520(sp)
    80004f34:	20013403          	ld	s0,512(sp)
    80004f38:	74fe                	ld	s1,504(sp)
    80004f3a:	795e                	ld	s2,496(sp)
    80004f3c:	21010113          	addi	sp,sp,528
    80004f40:	8082                	ret
    end_op();
    80004f42:	c7aff0ef          	jal	800043bc <end_op>
    return -1;
    80004f46:	b7e5                	j	80004f2e <kexec+0x6c>
    80004f48:	ebda                	sd	s6,464(sp)
  if ((pagetable = proc_pagetable(p)) == 0)
    80004f4a:	8526                	mv	a0,s1
    80004f4c:	adbfc0ef          	jal	80001a26 <proc_pagetable>
    80004f50:	8b2a                	mv	s6,a0
    80004f52:	26050263          	beqz	a0,800051b6 <kexec+0x2f4>
    80004f56:	f7ce                	sd	s3,488(sp)
    80004f58:	efd6                	sd	s5,472(sp)
    80004f5a:	e7de                	sd	s7,456(sp)
    80004f5c:	e3e2                	sd	s8,448(sp)
    80004f5e:	ff66                	sd	s9,440(sp)
    80004f60:	fb6a                	sd	s10,432(sp)
  for (i = 0, off = elf.phoff; i < elf.phnum; i++, off += sizeof(ph)) {
    80004f62:	e8845783          	lhu	a5,-376(s0)
    80004f66:	12078763          	beqz	a5,80005094 <kexec+0x1d2>
    80004f6a:	f76e                	sd	s11,424(sp)
    80004f6c:	e7042683          	lw	a3,-400(s0)
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
    80004f70:	4901                	li	s2,0
  for (i = 0, off = elf.phoff; i < elf.phnum; i++, off += sizeof(ph)) {
    80004f72:	4d01                	li	s10,0
    if (readi(ip, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80004f74:	03800d93          	li	s11,56

  for (i = 0; i < sz; i += PGSIZE) {
    pa = walkaddr(pagetable, va + i);
    if (pa == 0)
      panic("loadseg: address should exist");
    if (sz - i < PGSIZE)
    80004f78:	6c85                	lui	s9,0x1
    80004f7a:	6a85                	lui	s5,0x1
    80004f7c:	a085                	j	80004fdc <kexec+0x11a>
      panic("loadseg: address should exist");
    80004f7e:	00003517          	auipc	a0,0x3
    80004f82:	77a50513          	addi	a0,a0,1914 # 800086f8 <etext+0x6f8>
    80004f86:	8c3fb0ef          	jal	80000848 <panic>
    if (sz - i < PGSIZE)
    80004f8a:	2901                	sext.w	s2,s2
      n = sz - i;
    else
      n = PGSIZE;
    if (readi(ip, 0, (uint64)pa, offset + i, n) != n)
    80004f8c:	874a                	mv	a4,s2
    80004f8e:	009b86bb          	addw	a3,s7,s1
    80004f92:	4581                	li	a1,0
    80004f94:	8552                	mv	a0,s4
    80004f96:	d03fe0ef          	jal	80003c98 <readi>
    80004f9a:	22a91263          	bne	s2,a0,800051be <kexec+0x2fc>
  for (i = 0; i < sz; i += PGSIZE) {
    80004f9e:	009a84bb          	addw	s1,s5,s1
    80004fa2:	0334f263          	bgeu	s1,s3,80004fc6 <kexec+0x104>
    pa = walkaddr(pagetable, va + i);
    80004fa6:	02049593          	slli	a1,s1,0x20
    80004faa:	9181                	srli	a1,a1,0x20
    80004fac:	95e2                	add	a1,a1,s8
    80004fae:	855a                	mv	a0,s6
    80004fb0:	86efc0ef          	jal	8000101e <walkaddr>
    80004fb4:	862a                	mv	a2,a0
    if (pa == 0)
    80004fb6:	d561                	beqz	a0,80004f7e <kexec+0xbc>
    if (sz - i < PGSIZE)
    80004fb8:	409987bb          	subw	a5,s3,s1
    80004fbc:	893e                	mv	s2,a5
    80004fbe:	fcfcf6e3          	bgeu	s9,a5,80004f8a <kexec+0xc8>
    80004fc2:	8956                	mv	s2,s5
    80004fc4:	b7d9                	j	80004f8a <kexec+0xc8>
    sz = sz1;
    80004fc6:	df043903          	ld	s2,-528(s0)
  for (i = 0, off = elf.phoff; i < elf.phnum; i++, off += sizeof(ph)) {
    80004fca:	2d05                	addiw	s10,s10,1
    80004fcc:	e0843783          	ld	a5,-504(s0)
    80004fd0:	0387869b          	addiw	a3,a5,56
    80004fd4:	e8845783          	lhu	a5,-376(s0)
    80004fd8:	06fd5863          	bge	s10,a5,80005048 <kexec+0x186>
    if (readi(ip, 0, (uint64)&ph, off, sizeof(ph)) != sizeof(ph))
    80004fdc:	e0d43423          	sd	a3,-504(s0)
    80004fe0:	876e                	mv	a4,s11
    80004fe2:	e1840613          	addi	a2,s0,-488
    80004fe6:	4581                	li	a1,0
    80004fe8:	8552                	mv	a0,s4
    80004fea:	caffe0ef          	jal	80003c98 <readi>
    80004fee:	1db51663          	bne	a0,s11,800051ba <kexec+0x2f8>
    if (ph.type != ELF_PROG_LOAD)
    80004ff2:	e1842783          	lw	a5,-488(s0)
    80004ff6:	4705                	li	a4,1
    80004ff8:	fce799e3          	bne	a5,a4,80004fca <kexec+0x108>
    if (ph.memsz < ph.filesz)
    80004ffc:	e4043483          	ld	s1,-448(s0)
    80005000:	e3843783          	ld	a5,-456(s0)
    80005004:	1af4eb63          	bltu	s1,a5,800051ba <kexec+0x2f8>
    if (ph.vaddr + ph.memsz < ph.vaddr)
    80005008:	e2843783          	ld	a5,-472(s0)
    8000500c:	94be                	add	s1,s1,a5
    8000500e:	1af4e663          	bltu	s1,a5,800051ba <kexec+0x2f8>
    if (ph.vaddr % PGSIZE != 0)
    80005012:	17d2                	slli	a5,a5,0x34
    80005014:	1a079363          	bnez	a5,800051ba <kexec+0x2f8>
    if ((sz1 = uvmalloc(pagetable, sz, ph.vaddr + ph.memsz,
    80005018:	e1c42503          	lw	a0,-484(s0)
    8000501c:	e87ff0ef          	jal	80004ea2 <flags2perm>
    80005020:	86aa                	mv	a3,a0
    80005022:	8626                	mv	a2,s1
    80005024:	85ca                	mv	a1,s2
    80005026:	855a                	mv	a0,s6
    80005028:	ac4fc0ef          	jal	800012ec <uvmalloc>
    8000502c:	dea43823          	sd	a0,-528(s0)
    80005030:	18050563          	beqz	a0,800051ba <kexec+0x2f8>
    if (loadseg(pagetable, ph.vaddr, ip, ph.off, ph.filesz) < 0)
    80005034:	e3842983          	lw	s3,-456(s0)
  for (i = 0; i < sz; i += PGSIZE) {
    80005038:	f80987e3          	beqz	s3,80004fc6 <kexec+0x104>
    if (loadseg(pagetable, ph.vaddr, ip, ph.off, ph.filesz) < 0)
    8000503c:	e2843c03          	ld	s8,-472(s0)
    80005040:	e2042b83          	lw	s7,-480(s0)
  for (i = 0; i < sz; i += PGSIZE) {
    80005044:	4481                	li	s1,0
    80005046:	b785                	j	80004fa6 <kexec+0xe4>
    80005048:	7dba                	ld	s11,424(sp)
  iunlockput(ip);
    8000504a:	8552                	mv	a0,s4
    8000504c:	ac7fe0ef          	jal	80003b12 <iunlockput>
  end_op();
    80005050:	b6cff0ef          	jal	800043bc <end_op>
  p = myproc();
    80005054:	8cdfc0ef          	jal	80001920 <myproc>
    80005058:	89aa                	mv	s3,a0
  uint64 oldsz = p->sz;
    8000505a:	04853a03          	ld	s4,72(a0)
  sz = PGROUNDUP(sz);
    8000505e:	6485                	lui	s1,0x1
    80005060:	14fd                	addi	s1,s1,-1 # fff <_entry-0x7ffff001>
    80005062:	94ca                	add	s1,s1,s2
    80005064:	77fd                	lui	a5,0xfffff
    80005066:	8cfd                	and	s1,s1,a5
  if ((sz1 = uvmalloc(pagetable, sz, sz + (USERSTACK + 1) * PGSIZE, PTE_W)) ==
    80005068:	4691                	li	a3,4
    8000506a:	6609                	lui	a2,0x2
    8000506c:	9626                	add	a2,a2,s1
    8000506e:	85a6                	mv	a1,s1
    80005070:	855a                	mv	a0,s6
    80005072:	a7afc0ef          	jal	800012ec <uvmalloc>
    80005076:	8aaa                	mv	s5,a0
    80005078:	e105                	bnez	a0,80005098 <kexec+0x1d6>
    proc_freepagetable(pagetable, sz);
    8000507a:	85a6                	mv	a1,s1
    8000507c:	855a                	mv	a0,s6
    8000507e:	a2bfc0ef          	jal	80001aa8 <proc_freepagetable>
  if (ip) {
    80005082:	79be                	ld	s3,488(sp)
    80005084:	7a1e                	ld	s4,480(sp)
    80005086:	6afe                	ld	s5,472(sp)
    80005088:	6b5e                	ld	s6,464(sp)
    8000508a:	6bbe                	ld	s7,456(sp)
    8000508c:	6c1e                	ld	s8,448(sp)
    8000508e:	7cfa                	ld	s9,440(sp)
    80005090:	7d5a                	ld	s10,432(sp)
    80005092:	bd71                	j	80004f2e <kexec+0x6c>
  uint64 argc, sz = 0, sp, ustack[MAXARG], stackbase;
    80005094:	4901                	li	s2,0
    80005096:	bf55                	j	8000504a <kexec+0x188>
  uvmclear(pagetable, sz - (USERSTACK + 1) * PGSIZE);
    80005098:	75f9                	lui	a1,0xffffe
    8000509a:	95aa                	add	a1,a1,a0
    8000509c:	855a                	mv	a0,s6
    8000509e:	c16fc0ef          	jal	800014b4 <uvmclear>
  stackbase = sp - USERSTACK * PGSIZE;
    800050a2:	7bfd                	lui	s7,0xfffff
    800050a4:	9bd6                	add	s7,s7,s5
  for (argc = 0; argv[argc]; argc++) {
    800050a6:	df843783          	ld	a5,-520(s0)
    800050aa:	6388                	ld	a0,0(a5)
    800050ac:	cd3d                	beqz	a0,8000512a <kexec+0x268>
  sp = sz;
    800050ae:	8c56                	mv	s8,s5
  for (argc = 0; argv[argc]; argc++) {
    800050b0:	4481                	li	s1,0
    ustack[argc] = sp;
    800050b2:	e9040913          	addi	s2,s0,-368
    sp -= strlen(argv[argc]) + 1;
    800050b6:	dc5fb0ef          	jal	80000e7a <strlen>
    800050ba:	0015079b          	addiw	a5,a0,1
    800050be:	40fc07b3          	sub	a5,s8,a5
    sp -= sp % 16; // riscv sp must be 16-byte aligned
    800050c2:	ff07fc13          	andi	s8,a5,-16
    if (sp < stackbase)
    800050c6:	077c6063          	bltu	s8,s7,80005126 <kexec+0x264>
    if (copyout(pagetable, sz, sp, argv[argc], strlen(argv[argc]) + 1) < 0)
    800050ca:	df843d03          	ld	s10,-520(s0)
    800050ce:	000d3c83          	ld	s9,0(s10)
    800050d2:	8566                	mv	a0,s9
    800050d4:	da7fb0ef          	jal	80000e7a <strlen>
    800050d8:	0015071b          	addiw	a4,a0,1
    800050dc:	86e6                	mv	a3,s9
    800050de:	8662                	mv	a2,s8
    800050e0:	85d6                	mv	a1,s5
    800050e2:	855a                	mv	a0,s6
    800050e4:	c8efc0ef          	jal	80001572 <copyout>
    800050e8:	02054f63          	bltz	a0,80005126 <kexec+0x264>
    ustack[argc] = sp;
    800050ec:	00349793          	slli	a5,s1,0x3
    800050f0:	97ca                	add	a5,a5,s2
    800050f2:	0187b023          	sd	s8,0(a5) # fffffffffffff000 <end+0xffffffff7ffdcbf8>
  for (argc = 0; argv[argc]; argc++) {
    800050f6:	0485                	addi	s1,s1,1
    800050f8:	008d0793          	addi	a5,s10,8
    800050fc:	def43c23          	sd	a5,-520(s0)
    80005100:	008d3503          	ld	a0,8(s10)
    80005104:	f94d                	bnez	a0,800050b6 <kexec+0x1f4>
  ustack[argc] = 0;
    80005106:	00349793          	slli	a5,s1,0x3
    8000510a:	f9040713          	addi	a4,s0,-112
    8000510e:	97ba                	add	a5,a5,a4
    80005110:	f007b023          	sd	zero,-256(a5)
  sp -= (argc + 1) * sizeof(uint64);
    80005114:	00148713          	addi	a4,s1,1
    80005118:	070e                	slli	a4,a4,0x3
    8000511a:	40ec0933          	sub	s2,s8,a4
  sp -= sp % 16;
    8000511e:	ff097913          	andi	s2,s2,-16
  if (sp < stackbase)
    80005122:	01797763          	bgeu	s2,s7,80005130 <kexec+0x26e>
  sz = sz1;
    80005126:	84d6                	mv	s1,s5
    80005128:	bf89                	j	8000507a <kexec+0x1b8>
  sp = sz;
    8000512a:	8c56                	mv	s8,s5
  for (argc = 0; argv[argc]; argc++) {
    8000512c:	4481                	li	s1,0
    8000512e:	bfe1                	j	80005106 <kexec+0x244>
  if (copyout(pagetable, sz, sp, (char *)ustack, (argc + 1) * sizeof(uint64)) <
    80005130:	e9040693          	addi	a3,s0,-368
    80005134:	864a                	mv	a2,s2
    80005136:	85d6                	mv	a1,s5
    80005138:	855a                	mv	a0,s6
    8000513a:	c38fc0ef          	jal	80001572 <copyout>
    8000513e:	fe0544e3          	bltz	a0,80005126 <kexec+0x264>
  p->trapframe->a1 = sp;
    80005142:	0589b783          	ld	a5,88(s3)
    80005146:	0727bc23          	sd	s2,120(a5)
  for (last = s = path; *s; s++)
    8000514a:	e0043783          	ld	a5,-512(s0)
    8000514e:	0007c703          	lbu	a4,0(a5)
    80005152:	cf11                	beqz	a4,8000516e <kexec+0x2ac>
    80005154:	0785                	addi	a5,a5,1
    if (*s == '/')
    80005156:	02f00693          	li	a3,47
    8000515a:	a029                	j	80005164 <kexec+0x2a2>
  for (last = s = path; *s; s++)
    8000515c:	0785                	addi	a5,a5,1
    8000515e:	fff7c703          	lbu	a4,-1(a5)
    80005162:	c711                	beqz	a4,8000516e <kexec+0x2ac>
    if (*s == '/')
    80005164:	fed71ce3          	bne	a4,a3,8000515c <kexec+0x29a>
      last = s + 1;
    80005168:	e0f43023          	sd	a5,-512(s0)
    8000516c:	bfc5                	j	8000515c <kexec+0x29a>
  safestrcpy(p->name, last, sizeof(p->name));
    8000516e:	4641                	li	a2,16
    80005170:	e0043583          	ld	a1,-512(s0)
    80005174:	15898513          	addi	a0,s3,344
    80005178:	ccdfb0ef          	jal	80000e44 <safestrcpy>
  oldpagetable = p->pagetable;
    8000517c:	0509b503          	ld	a0,80(s3)
  p->pagetable = pagetable;
    80005180:	0569b823          	sd	s6,80(s3)
  p->sz = sz;
    80005184:	0559b423          	sd	s5,72(s3)
  p->trapframe->epc = elf.entry; // initial program counter = ulib.c:start()
    80005188:	0589b783          	ld	a5,88(s3)
    8000518c:	e6843703          	ld	a4,-408(s0)
    80005190:	ef98                	sd	a4,24(a5)
  p->trapframe->sp = sp;         // initial stack pointer
    80005192:	0589b783          	ld	a5,88(s3)
    80005196:	0327b823          	sd	s2,48(a5)
  proc_freepagetable(oldpagetable, oldsz);
    8000519a:	85d2                	mv	a1,s4
    8000519c:	90dfc0ef          	jal	80001aa8 <proc_freepagetable>
  return argc; // this ends up in a0, the first argument to main(argc, argv)
    800051a0:	0004851b          	sext.w	a0,s1
    800051a4:	79be                	ld	s3,488(sp)
    800051a6:	7a1e                	ld	s4,480(sp)
    800051a8:	6afe                	ld	s5,472(sp)
    800051aa:	6b5e                	ld	s6,464(sp)
    800051ac:	6bbe                	ld	s7,456(sp)
    800051ae:	6c1e                	ld	s8,448(sp)
    800051b0:	7cfa                	ld	s9,440(sp)
    800051b2:	7d5a                	ld	s10,432(sp)
    800051b4:	bbb5                	j	80004f30 <kexec+0x6e>
    800051b6:	6b5e                	ld	s6,464(sp)
    800051b8:	b3ad                	j	80004f22 <kexec+0x60>
    return -1;
    800051ba:	df243823          	sd	s2,-528(s0)
    proc_freepagetable(pagetable, sz);
    800051be:	df043583          	ld	a1,-528(s0)
    800051c2:	855a                	mv	a0,s6
    800051c4:	8e5fc0ef          	jal	80001aa8 <proc_freepagetable>
  if (ip) {
    800051c8:	79be                	ld	s3,488(sp)
    800051ca:	6afe                	ld	s5,472(sp)
    800051cc:	6b5e                	ld	s6,464(sp)
    800051ce:	6bbe                	ld	s7,456(sp)
    800051d0:	6c1e                	ld	s8,448(sp)
    800051d2:	7cfa                	ld	s9,440(sp)
    800051d4:	7d5a                	ld	s10,432(sp)
    800051d6:	7dba                	ld	s11,424(sp)
    800051d8:	b3a9                	j	80004f22 <kexec+0x60>

00000000800051da <argfd>:

// Fetch the nth word-sized system call argument as a file descriptor
// and return both the descriptor and the corresponding struct file.
static int
argfd(int n, int *pfd, struct file **pf)
{
    800051da:	7179                	addi	sp,sp,-48
    800051dc:	f406                	sd	ra,40(sp)
    800051de:	f022                	sd	s0,32(sp)
    800051e0:	ec26                	sd	s1,24(sp)
    800051e2:	e84a                	sd	s2,16(sp)
    800051e4:	1800                	addi	s0,sp,48
    800051e6:	892e                	mv	s2,a1
    800051e8:	84b2                	mv	s1,a2
  int fd;
  struct file *f;

  argint(n, &fd);
    800051ea:	fdc40593          	addi	a1,s0,-36
    800051ee:	aabfd0ef          	jal	80002c98 <argint>
  if (fd < 0 || fd >= NOFILE || (f = myproc()->ofile[fd]) == 0)
    800051f2:	fdc42703          	lw	a4,-36(s0)
    800051f6:	47bd                	li	a5,15
    800051f8:	02e7e963          	bltu	a5,a4,8000522a <argfd+0x50>
    800051fc:	f24fc0ef          	jal	80001920 <myproc>
    80005200:	fdc42703          	lw	a4,-36(s0)
    80005204:	01a70793          	addi	a5,a4,26
    80005208:	078e                	slli	a5,a5,0x3
    8000520a:	953e                	add	a0,a0,a5
    8000520c:	611c                	ld	a5,0(a0)
    8000520e:	cf91                	beqz	a5,8000522a <argfd+0x50>
    return -1;
  if (pfd)
    80005210:	00090463          	beqz	s2,80005218 <argfd+0x3e>
    *pfd = fd;
    80005214:	00e92023          	sw	a4,0(s2)
  if (pf)
    80005218:	c091                	beqz	s1,8000521c <argfd+0x42>
    *pf = f;
    8000521a:	e09c                	sd	a5,0(s1)
  return 0;
    8000521c:	4501                	li	a0,0
}
    8000521e:	70a2                	ld	ra,40(sp)
    80005220:	7402                	ld	s0,32(sp)
    80005222:	64e2                	ld	s1,24(sp)
    80005224:	6942                	ld	s2,16(sp)
    80005226:	6145                	addi	sp,sp,48
    80005228:	8082                	ret
    return -1;
    8000522a:	557d                	li	a0,-1
    8000522c:	bfcd                	j	8000521e <argfd+0x44>

000000008000522e <fdalloc>:

// Allocate a file descriptor for the given file.
// Takes over file reference from caller on success.
static int
fdalloc(struct file *f)
{
    8000522e:	1101                	addi	sp,sp,-32
    80005230:	ec06                	sd	ra,24(sp)
    80005232:	e822                	sd	s0,16(sp)
    80005234:	e426                	sd	s1,8(sp)
    80005236:	1000                	addi	s0,sp,32
    80005238:	84aa                	mv	s1,a0
  int fd;
  struct proc *p = myproc();
    8000523a:	ee6fc0ef          	jal	80001920 <myproc>
    8000523e:	862a                	mv	a2,a0

  for (fd = 0; fd < NOFILE; fd++) {
    80005240:	0d050793          	addi	a5,a0,208
    80005244:	4501                	li	a0,0
    80005246:	46c1                	li	a3,16
    if (p->ofile[fd] == 0) {
    80005248:	6398                	ld	a4,0(a5)
    8000524a:	cb19                	beqz	a4,80005260 <fdalloc+0x32>
  for (fd = 0; fd < NOFILE; fd++) {
    8000524c:	2505                	addiw	a0,a0,1
    8000524e:	07a1                	addi	a5,a5,8
    80005250:	fed51ce3          	bne	a0,a3,80005248 <fdalloc+0x1a>
      p->ofile[fd] = f;
      return fd;
    }
  }
  return -1;
    80005254:	557d                	li	a0,-1
}
    80005256:	60e2                	ld	ra,24(sp)
    80005258:	6442                	ld	s0,16(sp)
    8000525a:	64a2                	ld	s1,8(sp)
    8000525c:	6105                	addi	sp,sp,32
    8000525e:	8082                	ret
      p->ofile[fd] = f;
    80005260:	01a50793          	addi	a5,a0,26
    80005264:	078e                	slli	a5,a5,0x3
    80005266:	963e                	add	a2,a2,a5
    80005268:	e204                	sd	s1,0(a2)
      return fd;
    8000526a:	b7f5                	j	80005256 <fdalloc+0x28>

000000008000526c <create>:
  return -1;
}

static struct inode *
create(char *path, short type, short major, short minor)
{
    8000526c:	715d                	addi	sp,sp,-80
    8000526e:	e486                	sd	ra,72(sp)
    80005270:	e0a2                	sd	s0,64(sp)
    80005272:	fc26                	sd	s1,56(sp)
    80005274:	f84a                	sd	s2,48(sp)
    80005276:	f44e                	sd	s3,40(sp)
    80005278:	ec56                	sd	s5,24(sp)
    8000527a:	e85a                	sd	s6,16(sp)
    8000527c:	0880                	addi	s0,sp,80
    8000527e:	89ae                	mv	s3,a1
    80005280:	8ab2                	mv	s5,a2
    80005282:	8b36                	mv	s6,a3
  struct inode *ip, *dp;
  char name[DIRSIZ];

  if ((dp = nameiparent(path, name)) == 0)
    80005284:	fb040593          	addi	a1,s0,-80
    80005288:	ee5fe0ef          	jal	8000416c <nameiparent>
    8000528c:	84aa                	mv	s1,a0
    return 0;
    8000528e:	892a                	mv	s2,a0
  if ((dp = nameiparent(path, name)) == 0)
    80005290:	cd31                	beqz	a0,800052ec <create+0x80>

  ilock(dp);
    80005292:	e2cfe0ef          	jal	800038be <ilock>

  if (dp->nlink == 0) {
    80005296:	04a49783          	lh	a5,74(s1)
    8000529a:	c3bd                	beqz	a5,80005300 <create+0x94>
    iunlockput(dp);
    return 0;
  }

  // a new directory's ".." would push dp->nlink past its maximum
  if (type == T_DIR && dp->nlink >= NLINK_MAX) {
    8000529c:	7761                	lui	a4,0xffff8
    8000529e:	0705                	addi	a4,a4,1 # ffffffffffff8001 <end+0xffffffff7ffd5bf9>
    800052a0:	97ba                	add	a5,a5,a4
    800052a2:	0017b793          	seqz	a5,a5
    800052a6:	fff98713          	addi	a4,s3,-1
    800052aa:	00173713          	seqz	a4,a4
    800052ae:	8ff9                	and	a5,a5,a4
    800052b0:	efa1                	bnez	a5,80005308 <create+0x9c>
    iunlockput(dp);
    return 0;
  }

  if ((ip = dirlookup(dp, name, 0)) != 0) {
    800052b2:	4601                	li	a2,0
    800052b4:	fb040593          	addi	a1,s0,-80
    800052b8:	8526                	mv	a0,s1
    800052ba:	beffe0ef          	jal	80003ea8 <dirlookup>
    800052be:	892a                	mv	s2,a0
    800052c0:	c921                	beqz	a0,80005310 <create+0xa4>
    iunlockput(dp);
    800052c2:	8526                	mv	a0,s1
    800052c4:	84ffe0ef          	jal	80003b12 <iunlockput>
    ilock(ip);
    800052c8:	854a                	mv	a0,s2
    800052ca:	df4fe0ef          	jal	800038be <ilock>
    if (type == T_FILE && (ip->type == T_FILE || ip->type == T_DEVICE))
    800052ce:	4789                	li	a5,2
    800052d0:	00f99a63          	bne	s3,a5,800052e4 <create+0x78>
    800052d4:	04495783          	lhu	a5,68(s2)
    800052d8:	37f9                	addiw	a5,a5,-2
    800052da:	17c2                	slli	a5,a5,0x30
    800052dc:	93c1                	srli	a5,a5,0x30
    800052de:	4705                	li	a4,1
    800052e0:	00f77663          	bgeu	a4,a5,800052ec <create+0x80>
      return ip;
    iunlockput(ip);
    800052e4:	854a                	mv	a0,s2
    800052e6:	82dfe0ef          	jal	80003b12 <iunlockput>
    return 0;
    800052ea:	4901                	li	s2,0
  ip->nlink = 0;
  iupdate(ip);
  iunlockput(ip);
  iunlockput(dp);
  return 0;
}
    800052ec:	854a                	mv	a0,s2
    800052ee:	60a6                	ld	ra,72(sp)
    800052f0:	6406                	ld	s0,64(sp)
    800052f2:	74e2                	ld	s1,56(sp)
    800052f4:	7942                	ld	s2,48(sp)
    800052f6:	79a2                	ld	s3,40(sp)
    800052f8:	6ae2                	ld	s5,24(sp)
    800052fa:	6b42                	ld	s6,16(sp)
    800052fc:	6161                	addi	sp,sp,80
    800052fe:	8082                	ret
    iunlockput(dp);
    80005300:	8526                	mv	a0,s1
    80005302:	811fe0ef          	jal	80003b12 <iunlockput>
    return 0;
    80005306:	b7d5                	j	800052ea <create+0x7e>
    iunlockput(dp);
    80005308:	8526                	mv	a0,s1
    8000530a:	809fe0ef          	jal	80003b12 <iunlockput>
    return 0;
    8000530e:	bff1                	j	800052ea <create+0x7e>
    80005310:	f052                	sd	s4,32(sp)
  if ((ip = ialloc(dp->dev, type)) == 0) {
    80005312:	85ce                	mv	a1,s3
    80005314:	4088                	lw	a0,0(s1)
    80005316:	c38fe0ef          	jal	8000374e <ialloc>
    8000531a:	8a2a                	mv	s4,a0
    8000531c:	cd1d                	beqz	a0,8000535a <create+0xee>
  ilock(ip);
    8000531e:	da0fe0ef          	jal	800038be <ilock>
  ip->major = major;
    80005322:	055a1323          	sh	s5,70(s4)
  ip->minor = minor;
    80005326:	056a1423          	sh	s6,72(s4)
  ip->nlink = 1;
    8000532a:	4705                	li	a4,1
    8000532c:	04ea1523          	sh	a4,74(s4)
  iupdate(ip);
    80005330:	8552                	mv	a0,s4
    80005332:	cd8fe0ef          	jal	8000380a <iupdate>
  if (type == T_DIR) { // Create . and .. entries.
    80005336:	4785                	li	a5,1
    80005338:	02f98563          	beq	s3,a5,80005362 <create+0xf6>
  if (dirlink(dp, name, ip->inum) < 0)
    8000533c:	004a2603          	lw	a2,4(s4)
    80005340:	fb040593          	addi	a1,s0,-80
    80005344:	8526                	mv	a0,s1
    80005346:	d63fe0ef          	jal	800040a8 <dirlink>
    8000534a:	06054363          	bltz	a0,800053b0 <create+0x144>
  iunlockput(dp);
    8000534e:	8526                	mv	a0,s1
    80005350:	fc2fe0ef          	jal	80003b12 <iunlockput>
    return 0;
    80005354:	8952                	mv	s2,s4
    80005356:	7a02                	ld	s4,32(sp)
    80005358:	bf51                	j	800052ec <create+0x80>
    iunlockput(dp);
    8000535a:	8526                	mv	a0,s1
    8000535c:	fb6fe0ef          	jal	80003b12 <iunlockput>
    return 0;
    80005360:	bfd5                	j	80005354 <create+0xe8>
    if (dirlink(ip, ".", ip->inum) < 0 || dirlink(ip, "..", dp->inum) < 0)
    80005362:	004a2603          	lw	a2,4(s4)
    80005366:	00003597          	auipc	a1,0x3
    8000536a:	3b258593          	addi	a1,a1,946 # 80008718 <etext+0x718>
    8000536e:	8552                	mv	a0,s4
    80005370:	d39fe0ef          	jal	800040a8 <dirlink>
    80005374:	02054e63          	bltz	a0,800053b0 <create+0x144>
    80005378:	40d0                	lw	a2,4(s1)
    8000537a:	00003597          	auipc	a1,0x3
    8000537e:	3a658593          	addi	a1,a1,934 # 80008720 <etext+0x720>
    80005382:	8552                	mv	a0,s4
    80005384:	d25fe0ef          	jal	800040a8 <dirlink>
    80005388:	02054463          	bltz	a0,800053b0 <create+0x144>
  if (dirlink(dp, name, ip->inum) < 0)
    8000538c:	004a2603          	lw	a2,4(s4)
    80005390:	fb040593          	addi	a1,s0,-80
    80005394:	8526                	mv	a0,s1
    80005396:	d13fe0ef          	jal	800040a8 <dirlink>
    8000539a:	00054b63          	bltz	a0,800053b0 <create+0x144>
    dp->nlink++; // for ".."
    8000539e:	04a4d783          	lhu	a5,74(s1)
    800053a2:	2785                	addiw	a5,a5,1
    800053a4:	04f49523          	sh	a5,74(s1)
    iupdate(dp);
    800053a8:	8526                	mv	a0,s1
    800053aa:	c60fe0ef          	jal	8000380a <iupdate>
    800053ae:	b745                	j	8000534e <create+0xe2>
  ip->nlink = 0;
    800053b0:	040a1523          	sh	zero,74(s4)
  iupdate(ip);
    800053b4:	8552                	mv	a0,s4
    800053b6:	c54fe0ef          	jal	8000380a <iupdate>
  iunlockput(ip);
    800053ba:	8552                	mv	a0,s4
    800053bc:	f56fe0ef          	jal	80003b12 <iunlockput>
  iunlockput(dp);
    800053c0:	8526                	mv	a0,s1
    800053c2:	f50fe0ef          	jal	80003b12 <iunlockput>
  return 0;
    800053c6:	7a02                	ld	s4,32(sp)
    800053c8:	b715                	j	800052ec <create+0x80>

00000000800053ca <sys_dup>:
{
    800053ca:	7179                	addi	sp,sp,-48
    800053cc:	f406                	sd	ra,40(sp)
    800053ce:	f022                	sd	s0,32(sp)
    800053d0:	1800                	addi	s0,sp,48
  if (argfd(0, 0, &f) < 0)
    800053d2:	fd840613          	addi	a2,s0,-40
    800053d6:	4581                	li	a1,0
    800053d8:	4501                	li	a0,0
    800053da:	e01ff0ef          	jal	800051da <argfd>
    800053de:	02054863          	bltz	a0,8000540e <sys_dup+0x44>
    800053e2:	ec26                	sd	s1,24(sp)
    800053e4:	e84a                	sd	s2,16(sp)
  if ((fd = fdalloc(f)) < 0)
    800053e6:	fd843483          	ld	s1,-40(s0)
    800053ea:	8526                	mv	a0,s1
    800053ec:	e43ff0ef          	jal	8000522e <fdalloc>
    800053f0:	892a                	mv	s2,a0
    800053f2:	00054c63          	bltz	a0,8000540a <sys_dup+0x40>
  filedup(f);
    800053f6:	8526                	mv	a0,s1
    800053f8:	ba8ff0ef          	jal	800047a0 <filedup>
  return fd;
    800053fc:	854a                	mv	a0,s2
    800053fe:	64e2                	ld	s1,24(sp)
    80005400:	6942                	ld	s2,16(sp)
}
    80005402:	70a2                	ld	ra,40(sp)
    80005404:	7402                	ld	s0,32(sp)
    80005406:	6145                	addi	sp,sp,48
    80005408:	8082                	ret
    8000540a:	64e2                	ld	s1,24(sp)
    8000540c:	6942                	ld	s2,16(sp)
    return -1;
    8000540e:	557d                	li	a0,-1
    80005410:	bfcd                	j	80005402 <sys_dup+0x38>

0000000080005412 <sys_read>:
{
    80005412:	7179                	addi	sp,sp,-48
    80005414:	f406                	sd	ra,40(sp)
    80005416:	f022                	sd	s0,32(sp)
    80005418:	1800                	addi	s0,sp,48
  argaddr(1, &p);
    8000541a:	fd840593          	addi	a1,s0,-40
    8000541e:	4505                	li	a0,1
    80005420:	895fd0ef          	jal	80002cb4 <argaddr>
  argint(2, &n);
    80005424:	fe440593          	addi	a1,s0,-28
    80005428:	4509                	li	a0,2
    8000542a:	86ffd0ef          	jal	80002c98 <argint>
  if (argfd(0, 0, &f) < 0)
    8000542e:	fe840613          	addi	a2,s0,-24
    80005432:	4581                	li	a1,0
    80005434:	4501                	li	a0,0
    80005436:	da5ff0ef          	jal	800051da <argfd>
    8000543a:	87aa                	mv	a5,a0
    return -1;
    8000543c:	557d                	li	a0,-1
  if (argfd(0, 0, &f) < 0)
    8000543e:	0007ca63          	bltz	a5,80005452 <sys_read+0x40>
  return fileread(f, p, n);
    80005442:	fe442603          	lw	a2,-28(s0)
    80005446:	fd843583          	ld	a1,-40(s0)
    8000544a:	fe843503          	ld	a0,-24(s0)
    8000544e:	cc0ff0ef          	jal	8000490e <fileread>
}
    80005452:	70a2                	ld	ra,40(sp)
    80005454:	7402                	ld	s0,32(sp)
    80005456:	6145                	addi	sp,sp,48
    80005458:	8082                	ret

000000008000545a <sys_write>:
{
    8000545a:	7179                	addi	sp,sp,-48
    8000545c:	f406                	sd	ra,40(sp)
    8000545e:	f022                	sd	s0,32(sp)
    80005460:	1800                	addi	s0,sp,48
  argaddr(1, &p);
    80005462:	fd840593          	addi	a1,s0,-40
    80005466:	4505                	li	a0,1
    80005468:	84dfd0ef          	jal	80002cb4 <argaddr>
  argint(2, &n);
    8000546c:	fe440593          	addi	a1,s0,-28
    80005470:	4509                	li	a0,2
    80005472:	827fd0ef          	jal	80002c98 <argint>
  if (argfd(0, 0, &f) < 0)
    80005476:	fe840613          	addi	a2,s0,-24
    8000547a:	4581                	li	a1,0
    8000547c:	4501                	li	a0,0
    8000547e:	d5dff0ef          	jal	800051da <argfd>
    80005482:	87aa                	mv	a5,a0
    return -1;
    80005484:	557d                	li	a0,-1
  if (argfd(0, 0, &f) < 0)
    80005486:	0007ca63          	bltz	a5,8000549a <sys_write+0x40>
  return filewrite(f, p, n);
    8000548a:	fe442603          	lw	a2,-28(s0)
    8000548e:	fd843583          	ld	a1,-40(s0)
    80005492:	fe843503          	ld	a0,-24(s0)
    80005496:	d3cff0ef          	jal	800049d2 <filewrite>
}
    8000549a:	70a2                	ld	ra,40(sp)
    8000549c:	7402                	ld	s0,32(sp)
    8000549e:	6145                	addi	sp,sp,48
    800054a0:	8082                	ret

00000000800054a2 <sys_close>:
{
    800054a2:	1101                	addi	sp,sp,-32
    800054a4:	ec06                	sd	ra,24(sp)
    800054a6:	e822                	sd	s0,16(sp)
    800054a8:	1000                	addi	s0,sp,32
  if (argfd(0, &fd, &f) < 0)
    800054aa:	fe040613          	addi	a2,s0,-32
    800054ae:	fec40593          	addi	a1,s0,-20
    800054b2:	4501                	li	a0,0
    800054b4:	d27ff0ef          	jal	800051da <argfd>
    return -1;
    800054b8:	57fd                	li	a5,-1
  if (argfd(0, &fd, &f) < 0)
    800054ba:	02054063          	bltz	a0,800054da <sys_close+0x38>
  myproc()->ofile[fd] = 0;
    800054be:	c62fc0ef          	jal	80001920 <myproc>
    800054c2:	fec42783          	lw	a5,-20(s0)
    800054c6:	07e9                	addi	a5,a5,26
    800054c8:	078e                	slli	a5,a5,0x3
    800054ca:	953e                	add	a0,a0,a5
    800054cc:	00053023          	sd	zero,0(a0)
  fileclose(f);
    800054d0:	fe043503          	ld	a0,-32(s0)
    800054d4:	b12ff0ef          	jal	800047e6 <fileclose>
  return 0;
    800054d8:	4781                	li	a5,0
}
    800054da:	853e                	mv	a0,a5
    800054dc:	60e2                	ld	ra,24(sp)
    800054de:	6442                	ld	s0,16(sp)
    800054e0:	6105                	addi	sp,sp,32
    800054e2:	8082                	ret

00000000800054e4 <sys_fstat>:
{
    800054e4:	1101                	addi	sp,sp,-32
    800054e6:	ec06                	sd	ra,24(sp)
    800054e8:	e822                	sd	s0,16(sp)
    800054ea:	1000                	addi	s0,sp,32
  argaddr(1, &st);
    800054ec:	fe040593          	addi	a1,s0,-32
    800054f0:	4505                	li	a0,1
    800054f2:	fc2fd0ef          	jal	80002cb4 <argaddr>
  if (argfd(0, 0, &f) < 0)
    800054f6:	fe840613          	addi	a2,s0,-24
    800054fa:	4581                	li	a1,0
    800054fc:	4501                	li	a0,0
    800054fe:	cddff0ef          	jal	800051da <argfd>
    80005502:	87aa                	mv	a5,a0
    return -1;
    80005504:	557d                	li	a0,-1
  if (argfd(0, 0, &f) < 0)
    80005506:	0007c863          	bltz	a5,80005516 <sys_fstat+0x32>
  return filestat(f, st);
    8000550a:	fe043583          	ld	a1,-32(s0)
    8000550e:	fe843503          	ld	a0,-24(s0)
    80005512:	b96ff0ef          	jal	800048a8 <filestat>
}
    80005516:	60e2                	ld	ra,24(sp)
    80005518:	6442                	ld	s0,16(sp)
    8000551a:	6105                	addi	sp,sp,32
    8000551c:	8082                	ret

000000008000551e <sys_link>:
{
    8000551e:	7169                	addi	sp,sp,-304
    80005520:	f606                	sd	ra,296(sp)
    80005522:	f222                	sd	s0,288(sp)
    80005524:	1a00                	addi	s0,sp,304
  if (argstr(0, old, MAXPATH) < 0 || argstr(1, new, MAXPATH) < 0)
    80005526:	08000613          	li	a2,128
    8000552a:	ed040593          	addi	a1,s0,-304
    8000552e:	4501                	li	a0,0
    80005530:	fa0fd0ef          	jal	80002cd0 <argstr>
    80005534:	0e054c63          	bltz	a0,8000562c <sys_link+0x10e>
    80005538:	08000613          	li	a2,128
    8000553c:	f5040593          	addi	a1,s0,-176
    80005540:	4505                	li	a0,1
    80005542:	f8efd0ef          	jal	80002cd0 <argstr>
    80005546:	0e054363          	bltz	a0,8000562c <sys_link+0x10e>
    8000554a:	ee26                	sd	s1,280(sp)
  begin_op();
    8000554c:	de5fe0ef          	jal	80004330 <begin_op>
  if ((ip = namei(old)) == 0) {
    80005550:	ed040513          	addi	a0,s0,-304
    80005554:	bfffe0ef          	jal	80004152 <namei>
    80005558:	84aa                	mv	s1,a0
    8000555a:	cd35                	beqz	a0,800055d6 <sys_link+0xb8>
  ilock(ip);
    8000555c:	b62fe0ef          	jal	800038be <ilock>
  if (ip->type == T_DIR) {
    80005560:	04449703          	lh	a4,68(s1)
    80005564:	4785                	li	a5,1
    80005566:	06f70c63          	beq	a4,a5,800055de <sys_link+0xc0>
  if (ip->nlink >= NLINK_MAX) {
    8000556a:	04a49783          	lh	a5,74(s1)
    8000556e:	6721                	lui	a4,0x8
    80005570:	177d                	addi	a4,a4,-1 # 7fff <_entry-0x7fff8001>
    80005572:	06e78d63          	beq	a5,a4,800055ec <sys_link+0xce>
    80005576:	ea4a                	sd	s2,272(sp)
  ip->nlink++;
    80005578:	2785                	addiw	a5,a5,1
    8000557a:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    8000557e:	8526                	mv	a0,s1
    80005580:	a8afe0ef          	jal	8000380a <iupdate>
  iunlock(ip);
    80005584:	8526                	mv	a0,s1
    80005586:	be6fe0ef          	jal	8000396c <iunlock>
  if ((dp = nameiparent(new, name)) == 0)
    8000558a:	fd040593          	addi	a1,s0,-48
    8000558e:	f5040513          	addi	a0,s0,-176
    80005592:	bdbfe0ef          	jal	8000416c <nameiparent>
    80005596:	892a                	mv	s2,a0
    80005598:	c925                	beqz	a0,80005608 <sys_link+0xea>
  ilock(dp);
    8000559a:	b24fe0ef          	jal	800038be <ilock>
  if (dp->nlink == 0) {
    8000559e:	04a91783          	lh	a5,74(s2)
    800055a2:	cfa1                	beqz	a5,800055fa <sys_link+0xdc>
  if (dp->dev != ip->dev || dirlink(dp, name, ip->inum) < 0) {
    800055a4:	854a                	mv	a0,s2
    800055a6:	00092703          	lw	a4,0(s2)
    800055aa:	409c                	lw	a5,0(s1)
    800055ac:	04f71b63          	bne	a4,a5,80005602 <sys_link+0xe4>
    800055b0:	40d0                	lw	a2,4(s1)
    800055b2:	fd040593          	addi	a1,s0,-48
    800055b6:	af3fe0ef          	jal	800040a8 <dirlink>
    800055ba:	04054463          	bltz	a0,80005602 <sys_link+0xe4>
  iunlockput(dp);
    800055be:	854a                	mv	a0,s2
    800055c0:	d52fe0ef          	jal	80003b12 <iunlockput>
  iput(ip);
    800055c4:	8526                	mv	a0,s1
    800055c6:	c7afe0ef          	jal	80003a40 <iput>
  end_op();
    800055ca:	df3fe0ef          	jal	800043bc <end_op>
  return 0;
    800055ce:	4501                	li	a0,0
    800055d0:	64f2                	ld	s1,280(sp)
    800055d2:	6952                	ld	s2,272(sp)
    800055d4:	a8a9                	j	8000562e <sys_link+0x110>
    end_op();
    800055d6:	de7fe0ef          	jal	800043bc <end_op>
    return -1;
    800055da:	64f2                	ld	s1,280(sp)
    800055dc:	a881                	j	8000562c <sys_link+0x10e>
    iunlockput(ip);
    800055de:	8526                	mv	a0,s1
    800055e0:	d32fe0ef          	jal	80003b12 <iunlockput>
    end_op();
    800055e4:	dd9fe0ef          	jal	800043bc <end_op>
    return -1;
    800055e8:	64f2                	ld	s1,280(sp)
    800055ea:	a089                	j	8000562c <sys_link+0x10e>
    iunlockput(ip);
    800055ec:	8526                	mv	a0,s1
    800055ee:	d24fe0ef          	jal	80003b12 <iunlockput>
    end_op();
    800055f2:	dcbfe0ef          	jal	800043bc <end_op>
    return -1;
    800055f6:	64f2                	ld	s1,280(sp)
    800055f8:	a815                	j	8000562c <sys_link+0x10e>
    iunlockput(dp);
    800055fa:	854a                	mv	a0,s2
    800055fc:	d16fe0ef          	jal	80003b12 <iunlockput>
    goto bad;
    80005600:	a021                	j	80005608 <sys_link+0xea>
    iunlockput(dp);
    80005602:	854a                	mv	a0,s2
    80005604:	d0efe0ef          	jal	80003b12 <iunlockput>
  ilock(ip);
    80005608:	8526                	mv	a0,s1
    8000560a:	ab4fe0ef          	jal	800038be <ilock>
  ip->nlink--;
    8000560e:	04a4d783          	lhu	a5,74(s1)
    80005612:	37fd                	addiw	a5,a5,-1
    80005614:	04f49523          	sh	a5,74(s1)
  iupdate(ip);
    80005618:	8526                	mv	a0,s1
    8000561a:	9f0fe0ef          	jal	8000380a <iupdate>
  iunlockput(ip);
    8000561e:	8526                	mv	a0,s1
    80005620:	cf2fe0ef          	jal	80003b12 <iunlockput>
  end_op();
    80005624:	d99fe0ef          	jal	800043bc <end_op>
  return -1;
    80005628:	64f2                	ld	s1,280(sp)
    8000562a:	6952                	ld	s2,272(sp)
    return -1;
    8000562c:	557d                	li	a0,-1
}
    8000562e:	70b2                	ld	ra,296(sp)
    80005630:	7412                	ld	s0,288(sp)
    80005632:	6155                	addi	sp,sp,304
    80005634:	8082                	ret

0000000080005636 <sys_unlink>:
{
    80005636:	7151                	addi	sp,sp,-240
    80005638:	f586                	sd	ra,232(sp)
    8000563a:	f1a2                	sd	s0,224(sp)
    8000563c:	1980                	addi	s0,sp,240
  if (argstr(0, path, MAXPATH) < 0)
    8000563e:	08000613          	li	a2,128
    80005642:	f3040593          	addi	a1,s0,-208
    80005646:	4501                	li	a0,0
    80005648:	e88fd0ef          	jal	80002cd0 <argstr>
    8000564c:	14054763          	bltz	a0,8000579a <sys_unlink+0x164>
    80005650:	eda6                	sd	s1,216(sp)
  begin_op();
    80005652:	cdffe0ef          	jal	80004330 <begin_op>
  if ((dp = nameiparent(path, name)) == 0) {
    80005656:	fb040593          	addi	a1,s0,-80
    8000565a:	f3040513          	addi	a0,s0,-208
    8000565e:	b0ffe0ef          	jal	8000416c <nameiparent>
    80005662:	84aa                	mv	s1,a0
    80005664:	c955                	beqz	a0,80005718 <sys_unlink+0xe2>
  ilock(dp);
    80005666:	a58fe0ef          	jal	800038be <ilock>
  if (namecmp(name, ".") == 0 || namecmp(name, "..") == 0)
    8000566a:	00003597          	auipc	a1,0x3
    8000566e:	0ae58593          	addi	a1,a1,174 # 80008718 <etext+0x718>
    80005672:	fb040513          	addi	a0,s0,-80
    80005676:	81dfe0ef          	jal	80003e92 <namecmp>
    8000567a:	10050a63          	beqz	a0,8000578e <sys_unlink+0x158>
    8000567e:	00003597          	auipc	a1,0x3
    80005682:	0a258593          	addi	a1,a1,162 # 80008720 <etext+0x720>
    80005686:	fb040513          	addi	a0,s0,-80
    8000568a:	809fe0ef          	jal	80003e92 <namecmp>
    8000568e:	10050063          	beqz	a0,8000578e <sys_unlink+0x158>
    80005692:	e9ca                	sd	s2,208(sp)
  if ((ip = dirlookup(dp, name, &off)) == 0)
    80005694:	f2c40613          	addi	a2,s0,-212
    80005698:	fb040593          	addi	a1,s0,-80
    8000569c:	8526                	mv	a0,s1
    8000569e:	80bfe0ef          	jal	80003ea8 <dirlookup>
    800056a2:	892a                	mv	s2,a0
    800056a4:	0e050463          	beqz	a0,8000578c <sys_unlink+0x156>
    800056a8:	e5ce                	sd	s3,200(sp)
  ilock(ip);
    800056aa:	a14fe0ef          	jal	800038be <ilock>
  if (ip->nlink < 1)
    800056ae:	04a91783          	lh	a5,74(s2)
    800056b2:	06f05763          	blez	a5,80005720 <sys_unlink+0xea>
  if (ip->type == T_DIR && !isdirempty(ip)) {
    800056b6:	04491703          	lh	a4,68(s2)
    800056ba:	4785                	li	a5,1
    800056bc:	06f70863          	beq	a4,a5,8000572c <sys_unlink+0xf6>
  memset(&de, 0, sizeof(de));
    800056c0:	fc040993          	addi	s3,s0,-64
    800056c4:	4641                	li	a2,16
    800056c6:	4581                	li	a1,0
    800056c8:	854e                	mv	a0,s3
    800056ca:	e30fb0ef          	jal	80000cfa <memset>
  if (writei(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    800056ce:	4741                	li	a4,16
    800056d0:	f2c42683          	lw	a3,-212(s0)
    800056d4:	864e                	mv	a2,s3
    800056d6:	4581                	li	a1,0
    800056d8:	8526                	mv	a0,s1
    800056da:	eb0fe0ef          	jal	80003d8a <writei>
    800056de:	47c1                	li	a5,16
    800056e0:	08f51763          	bne	a0,a5,8000576e <sys_unlink+0x138>
  if (ip->type == T_DIR) {
    800056e4:	04491703          	lh	a4,68(s2)
    800056e8:	4785                	li	a5,1
    800056ea:	08f70863          	beq	a4,a5,8000577a <sys_unlink+0x144>
  iunlockput(dp);
    800056ee:	8526                	mv	a0,s1
    800056f0:	c22fe0ef          	jal	80003b12 <iunlockput>
  ip->nlink--;
    800056f4:	04a95783          	lhu	a5,74(s2)
    800056f8:	37fd                	addiw	a5,a5,-1
    800056fa:	04f91523          	sh	a5,74(s2)
  iupdate(ip);
    800056fe:	854a                	mv	a0,s2
    80005700:	90afe0ef          	jal	8000380a <iupdate>
  iunlockput(ip);
    80005704:	854a                	mv	a0,s2
    80005706:	c0cfe0ef          	jal	80003b12 <iunlockput>
  end_op();
    8000570a:	cb3fe0ef          	jal	800043bc <end_op>
  return 0;
    8000570e:	4501                	li	a0,0
    80005710:	64ee                	ld	s1,216(sp)
    80005712:	694e                	ld	s2,208(sp)
    80005714:	69ae                	ld	s3,200(sp)
    80005716:	a059                	j	8000579c <sys_unlink+0x166>
    end_op();
    80005718:	ca5fe0ef          	jal	800043bc <end_op>
    return -1;
    8000571c:	64ee                	ld	s1,216(sp)
    8000571e:	a8b5                	j	8000579a <sys_unlink+0x164>
    panic("unlink: nlink < 1");
    80005720:	00003517          	auipc	a0,0x3
    80005724:	00850513          	addi	a0,a0,8 # 80008728 <etext+0x728>
    80005728:	920fb0ef          	jal	80000848 <panic>
  for (off = 2 * sizeof(de); off < dp->size; off += sizeof(de)) {
    8000572c:	04c92703          	lw	a4,76(s2)
    80005730:	02000793          	li	a5,32
    80005734:	f8e7f6e3          	bgeu	a5,a4,800056c0 <sys_unlink+0x8a>
    80005738:	89be                	mv	s3,a5
    if (readi(dp, 0, (uint64)&de, off, sizeof(de)) != sizeof(de))
    8000573a:	4741                	li	a4,16
    8000573c:	86ce                	mv	a3,s3
    8000573e:	f1840613          	addi	a2,s0,-232
    80005742:	4581                	li	a1,0
    80005744:	854a                	mv	a0,s2
    80005746:	d52fe0ef          	jal	80003c98 <readi>
    8000574a:	47c1                	li	a5,16
    8000574c:	00f51b63          	bne	a0,a5,80005762 <sys_unlink+0x12c>
    if (de.inum != 0)
    80005750:	f1845783          	lhu	a5,-232(s0)
    80005754:	eba1                	bnez	a5,800057a4 <sys_unlink+0x16e>
  for (off = 2 * sizeof(de); off < dp->size; off += sizeof(de)) {
    80005756:	29c1                	addiw	s3,s3,16
    80005758:	04c92783          	lw	a5,76(s2)
    8000575c:	fcf9efe3          	bltu	s3,a5,8000573a <sys_unlink+0x104>
    80005760:	b785                	j	800056c0 <sys_unlink+0x8a>
      panic("isdirempty: readi");
    80005762:	00003517          	auipc	a0,0x3
    80005766:	fde50513          	addi	a0,a0,-34 # 80008740 <etext+0x740>
    8000576a:	8defb0ef          	jal	80000848 <panic>
    panic("unlink: writei");
    8000576e:	00003517          	auipc	a0,0x3
    80005772:	fea50513          	addi	a0,a0,-22 # 80008758 <etext+0x758>
    80005776:	8d2fb0ef          	jal	80000848 <panic>
    dp->nlink--;
    8000577a:	04a4d783          	lhu	a5,74(s1)
    8000577e:	37fd                	addiw	a5,a5,-1
    80005780:	04f49523          	sh	a5,74(s1)
    iupdate(dp);
    80005784:	8526                	mv	a0,s1
    80005786:	884fe0ef          	jal	8000380a <iupdate>
    8000578a:	b795                	j	800056ee <sys_unlink+0xb8>
    8000578c:	694e                	ld	s2,208(sp)
  iunlockput(dp);
    8000578e:	8526                	mv	a0,s1
    80005790:	b82fe0ef          	jal	80003b12 <iunlockput>
  end_op();
    80005794:	c29fe0ef          	jal	800043bc <end_op>
  return -1;
    80005798:	64ee                	ld	s1,216(sp)
    return -1;
    8000579a:	557d                	li	a0,-1
}
    8000579c:	70ae                	ld	ra,232(sp)
    8000579e:	740e                	ld	s0,224(sp)
    800057a0:	616d                	addi	sp,sp,240
    800057a2:	8082                	ret
    iunlockput(ip);
    800057a4:	854a                	mv	a0,s2
    800057a6:	b6cfe0ef          	jal	80003b12 <iunlockput>
    goto bad;
    800057aa:	694e                	ld	s2,208(sp)
    800057ac:	69ae                	ld	s3,200(sp)
    800057ae:	b7c5                	j	8000578e <sys_unlink+0x158>

00000000800057b0 <sys_open>:

uint64
sys_open(void)
{
    800057b0:	7131                	addi	sp,sp,-192
    800057b2:	fd06                	sd	ra,184(sp)
    800057b4:	f922                	sd	s0,176(sp)
    800057b6:	0180                	addi	s0,sp,192
  int fd, omode;
  struct file *f;
  struct inode *ip;
  int n;

  argint(1, &omode);
    800057b8:	f4c40593          	addi	a1,s0,-180
    800057bc:	4505                	li	a0,1
    800057be:	cdafd0ef          	jal	80002c98 <argint>
  if ((n = argstr(0, path, MAXPATH)) < 0)
    800057c2:	08000613          	li	a2,128
    800057c6:	f5040593          	addi	a1,s0,-176
    800057ca:	4501                	li	a0,0
    800057cc:	d04fd0ef          	jal	80002cd0 <argstr>
    800057d0:	10054563          	bltz	a0,800058da <sys_open+0x12a>
    800057d4:	f526                	sd	s1,168(sp)
    return -1;

  begin_op();
    800057d6:	b5bfe0ef          	jal	80004330 <begin_op>

  if (omode & O_CREATE) {
    800057da:	f4c42783          	lw	a5,-180(s0)
    800057de:	2007f793          	andi	a5,a5,512
    800057e2:	cfd9                	beqz	a5,80005880 <sys_open+0xd0>
    ip = create(path, T_FILE, 0, 0);
    800057e4:	4681                	li	a3,0
    800057e6:	4601                	li	a2,0
    800057e8:	4589                	li	a1,2
    800057ea:	f5040513          	addi	a0,s0,-176
    800057ee:	a7fff0ef          	jal	8000526c <create>
    800057f2:	84aa                	mv	s1,a0
    if (ip == 0) {
    800057f4:	c151                	beqz	a0,80005878 <sys_open+0xc8>
      end_op();
      return -1;
    }
  }

  if (ip->type == T_DEVICE && (ip->major < 0 || ip->major >= NDEV)) {
    800057f6:	04449703          	lh	a4,68(s1)
    800057fa:	478d                	li	a5,3
    800057fc:	00f71763          	bne	a4,a5,8000580a <sys_open+0x5a>
    80005800:	0464d703          	lhu	a4,70(s1)
    80005804:	47a5                	li	a5,9
    80005806:	0ae7e863          	bltu	a5,a4,800058b6 <sys_open+0x106>
    8000580a:	f14a                	sd	s2,160(sp)
    iunlockput(ip);
    end_op();
    return -1;
  }

  if ((f = filealloc()) == 0 || (fd = fdalloc(f)) < 0) {
    8000580c:	f37fe0ef          	jal	80004742 <filealloc>
    80005810:	892a                	mv	s2,a0
    80005812:	cd4d                	beqz	a0,800058cc <sys_open+0x11c>
    80005814:	ed4e                	sd	s3,152(sp)
    80005816:	a19ff0ef          	jal	8000522e <fdalloc>
    8000581a:	89aa                	mv	s3,a0
    8000581c:	0a054463          	bltz	a0,800058c4 <sys_open+0x114>
    iunlockput(ip);
    end_op();
    return -1;
  }

  if (ip->type == T_DEVICE) {
    80005820:	04449703          	lh	a4,68(s1)
    80005824:	478d                	li	a5,3
    80005826:	0af70f63          	beq	a4,a5,800058e4 <sys_open+0x134>
    f->type = FD_DEVICE;
    f->major = ip->major;
  } else {
    f->type = FD_INODE;
    8000582a:	4789                	li	a5,2
    8000582c:	00f92023          	sw	a5,0(s2)
    f->off = 0;
    80005830:	02092023          	sw	zero,32(s2)
  }
  f->ip = ip;
    80005834:	00993c23          	sd	s1,24(s2)
  f->readable = !(omode & O_WRONLY);
    80005838:	f4c42783          	lw	a5,-180(s0)
    8000583c:	0017f713          	andi	a4,a5,1
    80005840:	00174713          	xori	a4,a4,1
    80005844:	00e90423          	sb	a4,8(s2)
  f->writable = (omode & O_WRONLY) || (omode & O_RDWR);
    80005848:	0037f713          	andi	a4,a5,3
    8000584c:	00e03733          	snez	a4,a4
    80005850:	00e904a3          	sb	a4,9(s2)

  if ((omode & O_TRUNC) && ip->type == T_FILE) {
    80005854:	4007f793          	andi	a5,a5,1024
    80005858:	c791                	beqz	a5,80005864 <sys_open+0xb4>
    8000585a:	04449703          	lh	a4,68(s1)
    8000585e:	4789                	li	a5,2
    80005860:	08f70963          	beq	a4,a5,800058f2 <sys_open+0x142>
    itrunc(ip);
  }

  iunlock(ip);
    80005864:	8526                	mv	a0,s1
    80005866:	906fe0ef          	jal	8000396c <iunlock>
  end_op();
    8000586a:	b53fe0ef          	jal	800043bc <end_op>

  return fd;
    8000586e:	854e                	mv	a0,s3
    80005870:	74aa                	ld	s1,168(sp)
    80005872:	790a                	ld	s2,160(sp)
    80005874:	69ea                	ld	s3,152(sp)
    80005876:	a09d                	j	800058dc <sys_open+0x12c>
      end_op();
    80005878:	b45fe0ef          	jal	800043bc <end_op>
      return -1;
    8000587c:	74aa                	ld	s1,168(sp)
    8000587e:	a8b1                	j	800058da <sys_open+0x12a>
    if ((ip = namei(path)) == 0) {
    80005880:	f5040513          	addi	a0,s0,-176
    80005884:	8cffe0ef          	jal	80004152 <namei>
    80005888:	84aa                	mv	s1,a0
    8000588a:	c115                	beqz	a0,800058ae <sys_open+0xfe>
    ilock(ip);
    8000588c:	832fe0ef          	jal	800038be <ilock>
    if (ip->type == T_DIR && omode != O_RDONLY) {
    80005890:	04449703          	lh	a4,68(s1)
    80005894:	4785                	li	a5,1
    80005896:	f6f710e3          	bne	a4,a5,800057f6 <sys_open+0x46>
    8000589a:	f4c42783          	lw	a5,-180(s0)
    8000589e:	d7b5                	beqz	a5,8000580a <sys_open+0x5a>
      iunlockput(ip);
    800058a0:	8526                	mv	a0,s1
    800058a2:	a70fe0ef          	jal	80003b12 <iunlockput>
      end_op();
    800058a6:	b17fe0ef          	jal	800043bc <end_op>
      return -1;
    800058aa:	74aa                	ld	s1,168(sp)
    800058ac:	a03d                	j	800058da <sys_open+0x12a>
      end_op();
    800058ae:	b0ffe0ef          	jal	800043bc <end_op>
      return -1;
    800058b2:	74aa                	ld	s1,168(sp)
    800058b4:	a01d                	j	800058da <sys_open+0x12a>
    iunlockput(ip);
    800058b6:	8526                	mv	a0,s1
    800058b8:	a5afe0ef          	jal	80003b12 <iunlockput>
    end_op();
    800058bc:	b01fe0ef          	jal	800043bc <end_op>
    return -1;
    800058c0:	74aa                	ld	s1,168(sp)
    800058c2:	a821                	j	800058da <sys_open+0x12a>
      fileclose(f);
    800058c4:	854a                	mv	a0,s2
    800058c6:	f21fe0ef          	jal	800047e6 <fileclose>
    800058ca:	69ea                	ld	s3,152(sp)
    iunlockput(ip);
    800058cc:	8526                	mv	a0,s1
    800058ce:	a44fe0ef          	jal	80003b12 <iunlockput>
    end_op();
    800058d2:	aebfe0ef          	jal	800043bc <end_op>
    return -1;
    800058d6:	74aa                	ld	s1,168(sp)
    800058d8:	790a                	ld	s2,160(sp)
    return -1;
    800058da:	557d                	li	a0,-1
}
    800058dc:	70ea                	ld	ra,184(sp)
    800058de:	744a                	ld	s0,176(sp)
    800058e0:	6129                	addi	sp,sp,192
    800058e2:	8082                	ret
    f->type = FD_DEVICE;
    800058e4:	00e92023          	sw	a4,0(s2)
    f->major = ip->major;
    800058e8:	04649783          	lh	a5,70(s1)
    800058ec:	02f91223          	sh	a5,36(s2)
    800058f0:	b791                	j	80005834 <sys_open+0x84>
    itrunc(ip);
    800058f2:	8526                	mv	a0,s1
    800058f4:	8b8fe0ef          	jal	800039ac <itrunc>
    800058f8:	b7b5                	j	80005864 <sys_open+0xb4>

00000000800058fa <sys_mkdir>:

uint64
sys_mkdir(void)
{
    800058fa:	7175                	addi	sp,sp,-144
    800058fc:	e506                	sd	ra,136(sp)
    800058fe:	e122                	sd	s0,128(sp)
    80005900:	0900                	addi	s0,sp,144
  char path[MAXPATH];
  struct inode *ip;

  begin_op();
    80005902:	a2ffe0ef          	jal	80004330 <begin_op>
  if (argstr(0, path, MAXPATH) < 0 || (ip = create(path, T_DIR, 0, 0)) == 0) {
    80005906:	08000613          	li	a2,128
    8000590a:	f7040593          	addi	a1,s0,-144
    8000590e:	4501                	li	a0,0
    80005910:	bc0fd0ef          	jal	80002cd0 <argstr>
    80005914:	02054363          	bltz	a0,8000593a <sys_mkdir+0x40>
    80005918:	4681                	li	a3,0
    8000591a:	4601                	li	a2,0
    8000591c:	4585                	li	a1,1
    8000591e:	f7040513          	addi	a0,s0,-144
    80005922:	94bff0ef          	jal	8000526c <create>
    80005926:	c911                	beqz	a0,8000593a <sys_mkdir+0x40>
    end_op();
    return -1;
  }
  iunlockput(ip);
    80005928:	9eafe0ef          	jal	80003b12 <iunlockput>
  end_op();
    8000592c:	a91fe0ef          	jal	800043bc <end_op>
  return 0;
    80005930:	4501                	li	a0,0
}
    80005932:	60aa                	ld	ra,136(sp)
    80005934:	640a                	ld	s0,128(sp)
    80005936:	6149                	addi	sp,sp,144
    80005938:	8082                	ret
    end_op();
    8000593a:	a83fe0ef          	jal	800043bc <end_op>
    return -1;
    8000593e:	557d                	li	a0,-1
    80005940:	bfcd                	j	80005932 <sys_mkdir+0x38>

0000000080005942 <sys_mknod>:

uint64
sys_mknod(void)
{
    80005942:	7135                	addi	sp,sp,-160
    80005944:	ed06                	sd	ra,152(sp)
    80005946:	e922                	sd	s0,144(sp)
    80005948:	1100                	addi	s0,sp,160
  struct inode *ip;
  char path[MAXPATH];
  int major, minor;

  begin_op();
    8000594a:	9e7fe0ef          	jal	80004330 <begin_op>
  argint(1, &major);
    8000594e:	f6c40593          	addi	a1,s0,-148
    80005952:	4505                	li	a0,1
    80005954:	b44fd0ef          	jal	80002c98 <argint>
  argint(2, &minor);
    80005958:	f6840593          	addi	a1,s0,-152
    8000595c:	4509                	li	a0,2
    8000595e:	b3afd0ef          	jal	80002c98 <argint>
  if ((argstr(0, path, MAXPATH)) < 0 ||
    80005962:	08000613          	li	a2,128
    80005966:	f7040593          	addi	a1,s0,-144
    8000596a:	4501                	li	a0,0
    8000596c:	b64fd0ef          	jal	80002cd0 <argstr>
    80005970:	02054563          	bltz	a0,8000599a <sys_mknod+0x58>
      (ip = create(path, T_DEVICE, major, minor)) == 0) {
    80005974:	f6841683          	lh	a3,-152(s0)
    80005978:	f6c41603          	lh	a2,-148(s0)
    8000597c:	458d                	li	a1,3
    8000597e:	f7040513          	addi	a0,s0,-144
    80005982:	8ebff0ef          	jal	8000526c <create>
  if ((argstr(0, path, MAXPATH)) < 0 ||
    80005986:	c911                	beqz	a0,8000599a <sys_mknod+0x58>
    end_op();
    return -1;
  }
  iunlockput(ip);
    80005988:	98afe0ef          	jal	80003b12 <iunlockput>
  end_op();
    8000598c:	a31fe0ef          	jal	800043bc <end_op>
  return 0;
    80005990:	4501                	li	a0,0
}
    80005992:	60ea                	ld	ra,152(sp)
    80005994:	644a                	ld	s0,144(sp)
    80005996:	610d                	addi	sp,sp,160
    80005998:	8082                	ret
    end_op();
    8000599a:	a23fe0ef          	jal	800043bc <end_op>
    return -1;
    8000599e:	557d                	li	a0,-1
    800059a0:	bfcd                	j	80005992 <sys_mknod+0x50>

00000000800059a2 <sys_chdir>:

uint64
sys_chdir(void)
{
    800059a2:	7135                	addi	sp,sp,-160
    800059a4:	ed06                	sd	ra,152(sp)
    800059a6:	e922                	sd	s0,144(sp)
    800059a8:	e14a                	sd	s2,128(sp)
    800059aa:	1100                	addi	s0,sp,160
  char path[MAXPATH];
  struct inode *ip;
  struct proc *p = myproc();
    800059ac:	f75fb0ef          	jal	80001920 <myproc>
    800059b0:	892a                	mv	s2,a0

  begin_op();
    800059b2:	97ffe0ef          	jal	80004330 <begin_op>
  if (argstr(0, path, MAXPATH) < 0 || (ip = namei(path)) == 0) {
    800059b6:	08000613          	li	a2,128
    800059ba:	f6040593          	addi	a1,s0,-160
    800059be:	4501                	li	a0,0
    800059c0:	b10fd0ef          	jal	80002cd0 <argstr>
    800059c4:	02054f63          	bltz	a0,80005a02 <sys_chdir+0x60>
    800059c8:	e526                	sd	s1,136(sp)
    800059ca:	f6040513          	addi	a0,s0,-160
    800059ce:	f84fe0ef          	jal	80004152 <namei>
    800059d2:	84aa                	mv	s1,a0
    800059d4:	c515                	beqz	a0,80005a00 <sys_chdir+0x5e>
    end_op();
    return -1;
  }
  ilock(ip);
    800059d6:	ee9fd0ef          	jal	800038be <ilock>
  if (ip->type != T_DIR) {
    800059da:	04449703          	lh	a4,68(s1)
    800059de:	4785                	li	a5,1
    800059e0:	02f71963          	bne	a4,a5,80005a12 <sys_chdir+0x70>
    iunlockput(ip);
    end_op();
    return -1;
  }
  iunlock(ip);
    800059e4:	8526                	mv	a0,s1
    800059e6:	f87fd0ef          	jal	8000396c <iunlock>
  iput(p->cwd);
    800059ea:	15093503          	ld	a0,336(s2)
    800059ee:	852fe0ef          	jal	80003a40 <iput>
  end_op();
    800059f2:	9cbfe0ef          	jal	800043bc <end_op>
  p->cwd = ip;
    800059f6:	14993823          	sd	s1,336(s2)
  return 0;
    800059fa:	4501                	li	a0,0
    800059fc:	64aa                	ld	s1,136(sp)
    800059fe:	a029                	j	80005a08 <sys_chdir+0x66>
    80005a00:	64aa                	ld	s1,136(sp)
    end_op();
    80005a02:	9bbfe0ef          	jal	800043bc <end_op>
    return -1;
    80005a06:	557d                	li	a0,-1
}
    80005a08:	60ea                	ld	ra,152(sp)
    80005a0a:	644a                	ld	s0,144(sp)
    80005a0c:	690a                	ld	s2,128(sp)
    80005a0e:	610d                	addi	sp,sp,160
    80005a10:	8082                	ret
    iunlockput(ip);
    80005a12:	8526                	mv	a0,s1
    80005a14:	8fefe0ef          	jal	80003b12 <iunlockput>
    end_op();
    80005a18:	9a5fe0ef          	jal	800043bc <end_op>
    return -1;
    80005a1c:	64aa                	ld	s1,136(sp)
    80005a1e:	b7e5                	j	80005a06 <sys_chdir+0x64>

0000000080005a20 <sys_exec>:

uint64
sys_exec(void)
{
    80005a20:	7105                	addi	sp,sp,-480
    80005a22:	ef86                	sd	ra,472(sp)
    80005a24:	eba2                	sd	s0,464(sp)
    80005a26:	1380                	addi	s0,sp,480
  char path[MAXPATH], *argv[MAXARG];
  int i;
  uint64 uargv, uarg;

  argaddr(1, &uargv);
    80005a28:	e2840593          	addi	a1,s0,-472
    80005a2c:	4505                	li	a0,1
    80005a2e:	a86fd0ef          	jal	80002cb4 <argaddr>
  if (argstr(0, path, MAXPATH) < 0) {
    80005a32:	08000613          	li	a2,128
    80005a36:	f3040593          	addi	a1,s0,-208
    80005a3a:	4501                	li	a0,0
    80005a3c:	a94fd0ef          	jal	80002cd0 <argstr>
    80005a40:	0c054e63          	bltz	a0,80005b1c <sys_exec+0xfc>
    80005a44:	e7a6                	sd	s1,456(sp)
    80005a46:	e3ca                	sd	s2,448(sp)
    80005a48:	ff4e                	sd	s3,440(sp)
    80005a4a:	fb52                	sd	s4,432(sp)
    80005a4c:	f756                	sd	s5,424(sp)
    80005a4e:	f35a                	sd	s6,416(sp)
    80005a50:	ef5e                	sd	s7,408(sp)
    return -1;
  }
  memset(argv, 0, sizeof(argv));
    80005a52:	e3040a13          	addi	s4,s0,-464
    80005a56:	10000613          	li	a2,256
    80005a5a:	4581                	li	a1,0
    80005a5c:	8552                	mv	a0,s4
    80005a5e:	a9cfb0ef          	jal	80000cfa <memset>
  for (i = 0;; i++) {
    if (i >= NELEM(argv)) {
    80005a62:	84d2                	mv	s1,s4
  memset(argv, 0, sizeof(argv));
    80005a64:	89d2                	mv	s3,s4
    80005a66:	4901                	li	s2,0
      goto bad;
    }
    if (fetchaddr(uargv + sizeof(uint64) * i, (uint64 *)&uarg) < 0) {
    80005a68:	e2040a93          	addi	s5,s0,-480
      break;
    }
    argv[i] = kalloc();
    if (argv[i] == 0)
      goto bad;
    if (fetchstr(uarg, argv[i], PGSIZE) < 0)
    80005a6c:	6b05                	lui	s6,0x1
    if (i >= NELEM(argv)) {
    80005a6e:	02000b93          	li	s7,32
    if (fetchaddr(uargv + sizeof(uint64) * i, (uint64 *)&uarg) < 0) {
    80005a72:	00391513          	slli	a0,s2,0x3
    80005a76:	85d6                	mv	a1,s5
    80005a78:	e2843783          	ld	a5,-472(s0)
    80005a7c:	953e                	add	a0,a0,a5
    80005a7e:	992fd0ef          	jal	80002c10 <fetchaddr>
    80005a82:	02054663          	bltz	a0,80005aae <sys_exec+0x8e>
    if (uarg == 0) {
    80005a86:	e2043783          	ld	a5,-480(s0)
    80005a8a:	c3b9                	beqz	a5,80005ad0 <sys_exec+0xb0>
    argv[i] = kalloc();
    80005a8c:	892fb0ef          	jal	80000b1e <kalloc>
    80005a90:	85aa                	mv	a1,a0
    80005a92:	00a9b023          	sd	a0,0(s3)
    if (argv[i] == 0)
    80005a96:	cd01                	beqz	a0,80005aae <sys_exec+0x8e>
    if (fetchstr(uarg, argv[i], PGSIZE) < 0)
    80005a98:	865a                	mv	a2,s6
    80005a9a:	e2043503          	ld	a0,-480(s0)
    80005a9e:	9b8fd0ef          	jal	80002c56 <fetchstr>
    80005aa2:	00054663          	bltz	a0,80005aae <sys_exec+0x8e>
    if (i >= NELEM(argv)) {
    80005aa6:	0905                	addi	s2,s2,1
    80005aa8:	09a1                	addi	s3,s3,8
    80005aaa:	fd7914e3          	bne	s2,s7,80005a72 <sys_exec+0x52>
    kfree(argv[i]);

  return ret;

bad:
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80005aae:	100a0a13          	addi	s4,s4,256
    80005ab2:	6088                	ld	a0,0(s1)
    80005ab4:	cd29                	beqz	a0,80005b0e <sys_exec+0xee>
    kfree(argv[i]);
    80005ab6:	f81fa0ef          	jal	80000a36 <kfree>
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80005aba:	04a1                	addi	s1,s1,8
    80005abc:	ff449be3          	bne	s1,s4,80005ab2 <sys_exec+0x92>
    80005ac0:	64be                	ld	s1,456(sp)
    80005ac2:	691e                	ld	s2,448(sp)
    80005ac4:	79fa                	ld	s3,440(sp)
    80005ac6:	7a5a                	ld	s4,432(sp)
    80005ac8:	7aba                	ld	s5,424(sp)
    80005aca:	7b1a                	ld	s6,416(sp)
    80005acc:	6bfa                	ld	s7,408(sp)
    80005ace:	a0b9                	j	80005b1c <sys_exec+0xfc>
      argv[i] = 0;
    80005ad0:	0009079b          	sext.w	a5,s2
    80005ad4:	e3040593          	addi	a1,s0,-464
    80005ad8:	078e                	slli	a5,a5,0x3
    80005ada:	97ae                	add	a5,a5,a1
    80005adc:	0007b023          	sd	zero,0(a5)
  int ret = kexec(path, argv);
    80005ae0:	f3040513          	addi	a0,s0,-208
    80005ae4:	bdeff0ef          	jal	80004ec2 <kexec>
    80005ae8:	892a                	mv	s2,a0
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80005aea:	100a0a13          	addi	s4,s4,256
    80005aee:	6088                	ld	a0,0(s1)
    80005af0:	c511                	beqz	a0,80005afc <sys_exec+0xdc>
    kfree(argv[i]);
    80005af2:	f45fa0ef          	jal	80000a36 <kfree>
  for (i = 0; i < NELEM(argv) && argv[i] != 0; i++)
    80005af6:	04a1                	addi	s1,s1,8
    80005af8:	ff449be3          	bne	s1,s4,80005aee <sys_exec+0xce>
  return ret;
    80005afc:	854a                	mv	a0,s2
    80005afe:	64be                	ld	s1,456(sp)
    80005b00:	691e                	ld	s2,448(sp)
    80005b02:	79fa                	ld	s3,440(sp)
    80005b04:	7a5a                	ld	s4,432(sp)
    80005b06:	7aba                	ld	s5,424(sp)
    80005b08:	7b1a                	ld	s6,416(sp)
    80005b0a:	6bfa                	ld	s7,408(sp)
    80005b0c:	a809                	j	80005b1e <sys_exec+0xfe>
    80005b0e:	64be                	ld	s1,456(sp)
    80005b10:	691e                	ld	s2,448(sp)
    80005b12:	79fa                	ld	s3,440(sp)
    80005b14:	7a5a                	ld	s4,432(sp)
    80005b16:	7aba                	ld	s5,424(sp)
    80005b18:	7b1a                	ld	s6,416(sp)
    80005b1a:	6bfa                	ld	s7,408(sp)
    return -1;
    80005b1c:	557d                	li	a0,-1
  return -1;
}
    80005b1e:	60fe                	ld	ra,472(sp)
    80005b20:	645e                	ld	s0,464(sp)
    80005b22:	613d                	addi	sp,sp,480
    80005b24:	8082                	ret

0000000080005b26 <sys_pipe>:

uint64
sys_pipe(void)
{
    80005b26:	7139                	addi	sp,sp,-64
    80005b28:	fc06                	sd	ra,56(sp)
    80005b2a:	f822                	sd	s0,48(sp)
    80005b2c:	f426                	sd	s1,40(sp)
    80005b2e:	0080                	addi	s0,sp,64
  uint64 fdarray; // user pointer to array of two integers
  struct file *rf, *wf;
  int fd0, fd1;
  struct proc *p = myproc();
    80005b30:	df1fb0ef          	jal	80001920 <myproc>
    80005b34:	84aa                	mv	s1,a0

  argaddr(0, &fdarray);
    80005b36:	fd840593          	addi	a1,s0,-40
    80005b3a:	4501                	li	a0,0
    80005b3c:	978fd0ef          	jal	80002cb4 <argaddr>
  if (pipealloc(&rf, &wf) < 0)
    80005b40:	fc840593          	addi	a1,s0,-56
    80005b44:	fd040513          	addi	a0,s0,-48
    80005b48:	812ff0ef          	jal	80004b5a <pipealloc>
    80005b4c:	0a054663          	bltz	a0,80005bf8 <sys_pipe+0xd2>
    return -1;
  fd0 = -1;
    80005b50:	57fd                	li	a5,-1
    80005b52:	fcf42223          	sw	a5,-60(s0)
  if ((fd0 = fdalloc(rf)) < 0 || (fd1 = fdalloc(wf)) < 0) {
    80005b56:	fd043503          	ld	a0,-48(s0)
    80005b5a:	ed4ff0ef          	jal	8000522e <fdalloc>
    80005b5e:	fca42223          	sw	a0,-60(s0)
    80005b62:	08054363          	bltz	a0,80005be8 <sys_pipe+0xc2>
    80005b66:	fc843503          	ld	a0,-56(s0)
    80005b6a:	ec4ff0ef          	jal	8000522e <fdalloc>
    80005b6e:	fca42023          	sw	a0,-64(s0)
    80005b72:	06054263          	bltz	a0,80005bd6 <sys_pipe+0xb0>
      p->ofile[fd0] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  if (copyout(p->pagetable, p->sz, fdarray, (char *)&fd0, sizeof(fd0)) < 0 ||
    80005b76:	4711                	li	a4,4
    80005b78:	fc440693          	addi	a3,s0,-60
    80005b7c:	fd843603          	ld	a2,-40(s0)
    80005b80:	64ac                	ld	a1,72(s1)
    80005b82:	68a8                	ld	a0,80(s1)
    80005b84:	9effb0ef          	jal	80001572 <copyout>
    80005b88:	02054063          	bltz	a0,80005ba8 <sys_pipe+0x82>
      copyout(p->pagetable, p->sz, fdarray + sizeof(fd0), (char *)&fd1,
    80005b8c:	4711                	li	a4,4
    80005b8e:	fc040693          	addi	a3,s0,-64
    80005b92:	fd843603          	ld	a2,-40(s0)
    80005b96:	963a                	add	a2,a2,a4
    80005b98:	64ac                	ld	a1,72(s1)
    80005b9a:	68a8                	ld	a0,80(s1)
    80005b9c:	9d7fb0ef          	jal	80001572 <copyout>
    80005ba0:	87aa                	mv	a5,a0
    p->ofile[fd1] = 0;
    fileclose(rf);
    fileclose(wf);
    return -1;
  }
  return 0;
    80005ba2:	4501                	li	a0,0
  if (copyout(p->pagetable, p->sz, fdarray, (char *)&fd0, sizeof(fd0)) < 0 ||
    80005ba4:	0407db63          	bgez	a5,80005bfa <sys_pipe+0xd4>
    p->ofile[fd0] = 0;
    80005ba8:	fc442783          	lw	a5,-60(s0)
    80005bac:	07e9                	addi	a5,a5,26
    80005bae:	078e                	slli	a5,a5,0x3
    80005bb0:	97a6                	add	a5,a5,s1
    80005bb2:	0007b023          	sd	zero,0(a5)
    p->ofile[fd1] = 0;
    80005bb6:	fc042783          	lw	a5,-64(s0)
    80005bba:	07e9                	addi	a5,a5,26
    80005bbc:	078e                	slli	a5,a5,0x3
    80005bbe:	94be                	add	s1,s1,a5
    80005bc0:	0004b023          	sd	zero,0(s1)
    fileclose(rf);
    80005bc4:	fd043503          	ld	a0,-48(s0)
    80005bc8:	c1ffe0ef          	jal	800047e6 <fileclose>
    fileclose(wf);
    80005bcc:	fc843503          	ld	a0,-56(s0)
    80005bd0:	c17fe0ef          	jal	800047e6 <fileclose>
    return -1;
    80005bd4:	a015                	j	80005bf8 <sys_pipe+0xd2>
    if (fd0 >= 0)
    80005bd6:	fc442783          	lw	a5,-60(s0)
    80005bda:	0007c763          	bltz	a5,80005be8 <sys_pipe+0xc2>
      p->ofile[fd0] = 0;
    80005bde:	07e9                	addi	a5,a5,26
    80005be0:	078e                	slli	a5,a5,0x3
    80005be2:	97a6                	add	a5,a5,s1
    80005be4:	0007b023          	sd	zero,0(a5)
    fileclose(rf);
    80005be8:	fd043503          	ld	a0,-48(s0)
    80005bec:	bfbfe0ef          	jal	800047e6 <fileclose>
    fileclose(wf);
    80005bf0:	fc843503          	ld	a0,-56(s0)
    80005bf4:	bf3fe0ef          	jal	800047e6 <fileclose>
    return -1;
    80005bf8:	557d                	li	a0,-1
}
    80005bfa:	70e2                	ld	ra,56(sp)
    80005bfc:	7442                	ld	s0,48(sp)
    80005bfe:	74a2                	ld	s1,40(sp)
    80005c00:	6121                	addi	sp,sp,64
    80005c02:	8082                	ret
	...

0000000080005c10 <kernelvec>:
.globl kerneltrap
.globl kernelvec
.align 4
kernelvec:
        # make room to save registers.
        addi sp, sp, -256
    80005c10:	7111                	addi	sp,sp,-256

        # save caller-saved registers.
        sd ra, 0(sp)
    80005c12:	e006                	sd	ra,0(sp)
        # sd sp, 8(sp)
        sd gp, 16(sp)
    80005c14:	e80e                	sd	gp,16(sp)
        # sd tp, 24(sp)
        sd t0, 32(sp)
    80005c16:	f016                	sd	t0,32(sp)
        sd t1, 40(sp)
    80005c18:	f41a                	sd	t1,40(sp)
        sd t2, 48(sp)
    80005c1a:	f81e                	sd	t2,48(sp)
        sd a0, 72(sp)
    80005c1c:	e4aa                	sd	a0,72(sp)
        sd a1, 80(sp)
    80005c1e:	e8ae                	sd	a1,80(sp)
        sd a2, 88(sp)
    80005c20:	ecb2                	sd	a2,88(sp)
        sd a3, 96(sp)
    80005c22:	f0b6                	sd	a3,96(sp)
        sd a4, 104(sp)
    80005c24:	f4ba                	sd	a4,104(sp)
        sd a5, 112(sp)
    80005c26:	f8be                	sd	a5,112(sp)
        sd a6, 120(sp)
    80005c28:	fcc2                	sd	a6,120(sp)
        sd a7, 128(sp)
    80005c2a:	e146                	sd	a7,128(sp)
        sd t3, 216(sp)
    80005c2c:	edf2                	sd	t3,216(sp)
        sd t4, 224(sp)
    80005c2e:	f1f6                	sd	t4,224(sp)
        sd t5, 232(sp)
    80005c30:	f5fa                	sd	t5,232(sp)
        sd t6, 240(sp)
    80005c32:	f9fe                	sd	t6,240(sp)

        # call the C trap handler in trap.c
        call kerneltrap
    80005c34:	ed9fc0ef          	jal	80002b0c <kerneltrap>

        # restore registers.
        ld ra, 0(sp)
    80005c38:	6082                	ld	ra,0(sp)
        # ld sp, 8(sp)
        ld gp, 16(sp)
    80005c3a:	61c2                	ld	gp,16(sp)
        # not tp (contains hartid), in case we moved CPUs
        ld t0, 32(sp)
    80005c3c:	7282                	ld	t0,32(sp)
        ld t1, 40(sp)
    80005c3e:	7322                	ld	t1,40(sp)
        ld t2, 48(sp)
    80005c40:	73c2                	ld	t2,48(sp)
        ld a0, 72(sp)
    80005c42:	6526                	ld	a0,72(sp)
        ld a1, 80(sp)
    80005c44:	65c6                	ld	a1,80(sp)
        ld a2, 88(sp)
    80005c46:	6666                	ld	a2,88(sp)
        ld a3, 96(sp)
    80005c48:	7686                	ld	a3,96(sp)
        ld a4, 104(sp)
    80005c4a:	7726                	ld	a4,104(sp)
        ld a5, 112(sp)
    80005c4c:	77c6                	ld	a5,112(sp)
        ld a6, 120(sp)
    80005c4e:	7866                	ld	a6,120(sp)
        ld a7, 128(sp)
    80005c50:	688a                	ld	a7,128(sp)
        ld t3, 216(sp)
    80005c52:	6e6e                	ld	t3,216(sp)
        ld t4, 224(sp)
    80005c54:	7e8e                	ld	t4,224(sp)
        ld t5, 232(sp)
    80005c56:	7f2e                	ld	t5,232(sp)
        ld t6, 240(sp)
    80005c58:	7fce                	ld	t6,240(sp)

        addi sp, sp, 256
    80005c5a:	6111                	addi	sp,sp,256

        # return to whatever we were doing in the kernel.
        sret
    80005c5c:	10200073          	sret
    80005c60:	0001                	nop
    80005c62:	00000013          	nop
    80005c66:	00000013          	nop
    80005c6a:	00000013          	nop

0000000080005c6e <plicinit>:
// the riscv Platform Level Interrupt Controller (PLIC).
//

void
plicinit(void)
{
    80005c6e:	1141                	addi	sp,sp,-16
    80005c70:	e406                	sd	ra,8(sp)
    80005c72:	e022                	sd	s0,0(sp)
    80005c74:	0800                	addi	s0,sp,16
  // set desired IRQ priorities non-zero (otherwise disabled).
  *(uint32 *)(PLIC + UART0_IRQ * 4) = 1;
    80005c76:	0c000737          	lui	a4,0xc000
    80005c7a:	4785                	li	a5,1
    80005c7c:	d71c                	sw	a5,40(a4)
  *(uint32 *)(PLIC + VIRTIO0_IRQ * 4) = 1;
    80005c7e:	c35c                	sw	a5,4(a4)
}
    80005c80:	60a2                	ld	ra,8(sp)
    80005c82:	6402                	ld	s0,0(sp)
    80005c84:	0141                	addi	sp,sp,16
    80005c86:	8082                	ret

0000000080005c88 <plicinithart>:

void
plicinithart(void)
{
    80005c88:	1141                	addi	sp,sp,-16
    80005c8a:	e406                	sd	ra,8(sp)
    80005c8c:	e022                	sd	s0,0(sp)
    80005c8e:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80005c90:	c5dfb0ef          	jal	800018ec <cpuid>

  // set enable bits for this hart's S-mode
  // for the uart and virtio disk.
  *(uint32 *)PLIC_SENABLE(hart) = (1 << UART0_IRQ) | (1 << VIRTIO0_IRQ);
    80005c94:	0085171b          	slliw	a4,a0,0x8
    80005c98:	0c0027b7          	lui	a5,0xc002
    80005c9c:	97ba                	add	a5,a5,a4
    80005c9e:	40200713          	li	a4,1026
    80005ca2:	08e7a023          	sw	a4,128(a5) # c002080 <_entry-0x73ffdf80>

  // set this hart's S-mode priority threshold to 0.
  *(uint32 *)PLIC_SPRIORITY(hart) = 0;
    80005ca6:	00d5151b          	slliw	a0,a0,0xd
    80005caa:	0c2017b7          	lui	a5,0xc201
    80005cae:	97aa                	add	a5,a5,a0
    80005cb0:	0007a023          	sw	zero,0(a5) # c201000 <_entry-0x73dff000>
}
    80005cb4:	60a2                	ld	ra,8(sp)
    80005cb6:	6402                	ld	s0,0(sp)
    80005cb8:	0141                	addi	sp,sp,16
    80005cba:	8082                	ret

0000000080005cbc <plic_claim>:

// ask the PLIC what interrupt we should serve.
int
plic_claim(void)
{
    80005cbc:	1141                	addi	sp,sp,-16
    80005cbe:	e406                	sd	ra,8(sp)
    80005cc0:	e022                	sd	s0,0(sp)
    80005cc2:	0800                	addi	s0,sp,16
  int hart = cpuid();
    80005cc4:	c29fb0ef          	jal	800018ec <cpuid>
  int irq = *(uint32 *)PLIC_SCLAIM(hart);
    80005cc8:	00d5151b          	slliw	a0,a0,0xd
    80005ccc:	0c2017b7          	lui	a5,0xc201
    80005cd0:	97aa                	add	a5,a5,a0
  return irq;
}
    80005cd2:	43c8                	lw	a0,4(a5)
    80005cd4:	60a2                	ld	ra,8(sp)
    80005cd6:	6402                	ld	s0,0(sp)
    80005cd8:	0141                	addi	sp,sp,16
    80005cda:	8082                	ret

0000000080005cdc <plic_complete>:

// tell the PLIC we've served this IRQ.
void
plic_complete(int irq)
{
    80005cdc:	1101                	addi	sp,sp,-32
    80005cde:	ec06                	sd	ra,24(sp)
    80005ce0:	e822                	sd	s0,16(sp)
    80005ce2:	e426                	sd	s1,8(sp)
    80005ce4:	1000                	addi	s0,sp,32
    80005ce6:	84aa                	mv	s1,a0
  int hart = cpuid();
    80005ce8:	c05fb0ef          	jal	800018ec <cpuid>
  *(uint32 *)PLIC_SCLAIM(hart) = irq;
    80005cec:	00d5179b          	slliw	a5,a0,0xd
    80005cf0:	0c201737          	lui	a4,0xc201
    80005cf4:	97ba                	add	a5,a5,a4
    80005cf6:	c3c4                	sw	s1,4(a5)
}
    80005cf8:	60e2                	ld	ra,24(sp)
    80005cfa:	6442                	ld	s0,16(sp)
    80005cfc:	64a2                	ld	s1,8(sp)
    80005cfe:	6105                	addi	sp,sp,32
    80005d00:	8082                	ret

0000000080005d02 <free_desc>:
}

// mark a descriptor as free.
static void
free_desc(int i)
{
    80005d02:	1141                	addi	sp,sp,-16
    80005d04:	e406                	sd	ra,8(sp)
    80005d06:	e022                	sd	s0,0(sp)
    80005d08:	0800                	addi	s0,sp,16
  if (i >= NUM)
    80005d0a:	479d                	li	a5,7
    80005d0c:	04a7ca63          	blt	a5,a0,80005d60 <free_desc+0x5e>
    panic("free_desc 1");
  if (disk.free[i])
    80005d10:	0001c797          	auipc	a5,0x1c
    80005d14:	5b878793          	addi	a5,a5,1464 # 800222c8 <disk>
    80005d18:	97aa                	add	a5,a5,a0
    80005d1a:	0187c783          	lbu	a5,24(a5)
    80005d1e:	e7b9                	bnez	a5,80005d6c <free_desc+0x6a>
    panic("free_desc 2");
  disk.desc[i].addr = 0;
    80005d20:	00451693          	slli	a3,a0,0x4
    80005d24:	0001c797          	auipc	a5,0x1c
    80005d28:	5a478793          	addi	a5,a5,1444 # 800222c8 <disk>
    80005d2c:	6398                	ld	a4,0(a5)
    80005d2e:	9736                	add	a4,a4,a3
    80005d30:	00073023          	sd	zero,0(a4) # c201000 <_entry-0x73dff000>
  disk.desc[i].len = 0;
    80005d34:	6398                	ld	a4,0(a5)
    80005d36:	9736                	add	a4,a4,a3
    80005d38:	00072423          	sw	zero,8(a4)
  disk.desc[i].flags = 0;
    80005d3c:	00071623          	sh	zero,12(a4)
  disk.desc[i].next = 0;
    80005d40:	00071723          	sh	zero,14(a4)
  disk.free[i] = 1;
    80005d44:	97aa                	add	a5,a5,a0
    80005d46:	4705                	li	a4,1
    80005d48:	00e78c23          	sb	a4,24(a5)
  wakeup(&disk.free[0]);
    80005d4c:	0001c517          	auipc	a0,0x1c
    80005d50:	59450513          	addi	a0,a0,1428 # 800222e0 <disk+0x18>
    80005d54:	af4fc0ef          	jal	80002048 <wakeup>
}
    80005d58:	60a2                	ld	ra,8(sp)
    80005d5a:	6402                	ld	s0,0(sp)
    80005d5c:	0141                	addi	sp,sp,16
    80005d5e:	8082                	ret
    panic("free_desc 1");
    80005d60:	00003517          	auipc	a0,0x3
    80005d64:	a0850513          	addi	a0,a0,-1528 # 80008768 <etext+0x768>
    80005d68:	ae1fa0ef          	jal	80000848 <panic>
    panic("free_desc 2");
    80005d6c:	00003517          	auipc	a0,0x3
    80005d70:	a0c50513          	addi	a0,a0,-1524 # 80008778 <etext+0x778>
    80005d74:	ad5fa0ef          	jal	80000848 <panic>

0000000080005d78 <virtio_disk_init>:
{
    80005d78:	1101                	addi	sp,sp,-32
    80005d7a:	ec06                	sd	ra,24(sp)
    80005d7c:	e822                	sd	s0,16(sp)
    80005d7e:	e426                	sd	s1,8(sp)
    80005d80:	e04a                	sd	s2,0(sp)
    80005d82:	1000                	addi	s0,sp,32
  initlock(&disk.vdisk_lock, "virtio_disk");
    80005d84:	00003597          	auipc	a1,0x3
    80005d88:	a0458593          	addi	a1,a1,-1532 # 80008788 <etext+0x788>
    80005d8c:	0001c517          	auipc	a0,0x1c
    80005d90:	66450513          	addi	a0,a0,1636 # 800223f0 <disk+0x128>
    80005d94:	e2bfa0ef          	jal	80000bbe <initlock>
  if (*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80005d98:	100017b7          	lui	a5,0x10001
    80005d9c:	4398                	lw	a4,0(a5)
    80005d9e:	747277b7          	lui	a5,0x74727
    80005da2:	97678793          	addi	a5,a5,-1674 # 74726976 <_entry-0xb8d968a>
    80005da6:	14f71263          	bne	a4,a5,80005eea <virtio_disk_init+0x172>
      *R(VIRTIO_MMIO_VERSION) != 2 || *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80005daa:	100017b7          	lui	a5,0x10001
    80005dae:	43d8                	lw	a4,4(a5)
  if (*R(VIRTIO_MMIO_MAGIC_VALUE) != 0x74726976 ||
    80005db0:	4789                	li	a5,2
    80005db2:	12f71c63          	bne	a4,a5,80005eea <virtio_disk_init+0x172>
      *R(VIRTIO_MMIO_VERSION) != 2 || *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80005db6:	100017b7          	lui	a5,0x10001
    80005dba:	4798                	lw	a4,8(a5)
    80005dbc:	4789                	li	a5,2
    80005dbe:	12f71663          	bne	a4,a5,80005eea <virtio_disk_init+0x172>
      *R(VIRTIO_MMIO_VENDOR_ID) != 0x554d4551) {
    80005dc2:	100017b7          	lui	a5,0x10001
    80005dc6:	47d8                	lw	a4,12(a5)
      *R(VIRTIO_MMIO_VERSION) != 2 || *R(VIRTIO_MMIO_DEVICE_ID) != 2 ||
    80005dc8:	554d47b7          	lui	a5,0x554d4
    80005dcc:	55178793          	addi	a5,a5,1361 # 554d4551 <_entry-0x2ab2baaf>
    80005dd0:	10f71d63          	bne	a4,a5,80005eea <virtio_disk_init+0x172>
  *R(VIRTIO_MMIO_STATUS) = status;
    80005dd4:	100017b7          	lui	a5,0x10001
    80005dd8:	0607a823          	sw	zero,112(a5) # 10001070 <_entry-0x6fffef90>
  *R(VIRTIO_MMIO_STATUS) = status;
    80005ddc:	4705                	li	a4,1
    80005dde:	dbb8                	sw	a4,112(a5)
  *R(VIRTIO_MMIO_STATUS) = status;
    80005de0:	470d                	li	a4,3
    80005de2:	dbb8                	sw	a4,112(a5)
  uint64 features = *R(VIRTIO_MMIO_DEVICE_FEATURES);
    80005de4:	10001737          	lui	a4,0x10001
    80005de8:	4b18                	lw	a4,16(a4)
  *R(VIRTIO_MMIO_DRIVER_FEATURES) = features;
    80005dea:	c7ffe6b7          	lui	a3,0xc7ffe
    80005dee:	55f68693          	addi	a3,a3,1375 # ffffffffc7ffe55f <end+0xffffffff47fdc157>
    80005df2:	8f75                	and	a4,a4,a3
    80005df4:	100016b7          	lui	a3,0x10001
    80005df8:	d298                	sw	a4,32(a3)
  *R(VIRTIO_MMIO_STATUS) = status;
    80005dfa:	472d                	li	a4,11
    80005dfc:	dbb8                	sw	a4,112(a5)
  status = *R(VIRTIO_MMIO_STATUS);
    80005dfe:	0707a903          	lw	s2,112(a5)
  if (!(status & VIRTIO_CONFIG_S_FEATURES_OK))
    80005e02:	00897793          	andi	a5,s2,8
    80005e06:	0e078863          	beqz	a5,80005ef6 <virtio_disk_init+0x17e>
  *R(VIRTIO_MMIO_QUEUE_SEL) = 0;
    80005e0a:	100017b7          	lui	a5,0x10001
    80005e0e:	0207a823          	sw	zero,48(a5) # 10001030 <_entry-0x6fffefd0>
  if (*R(VIRTIO_MMIO_QUEUE_READY))
    80005e12:	43fc                	lw	a5,68(a5)
    80005e14:	0e079763          	bnez	a5,80005f02 <virtio_disk_init+0x18a>
  uint32 max = *R(VIRTIO_MMIO_QUEUE_NUM_MAX);
    80005e18:	100017b7          	lui	a5,0x10001
    80005e1c:	5bdc                	lw	a5,52(a5)
  if (max == 0)
    80005e1e:	0e078863          	beqz	a5,80005f0e <virtio_disk_init+0x196>
  if (max < NUM)
    80005e22:	471d                	li	a4,7
    80005e24:	0ef77b63          	bgeu	a4,a5,80005f1a <virtio_disk_init+0x1a2>
  disk.desc = kalloc();
    80005e28:	cf7fa0ef          	jal	80000b1e <kalloc>
    80005e2c:	0001c497          	auipc	s1,0x1c
    80005e30:	49c48493          	addi	s1,s1,1180 # 800222c8 <disk>
    80005e34:	e088                	sd	a0,0(s1)
  disk.avail = kalloc();
    80005e36:	ce9fa0ef          	jal	80000b1e <kalloc>
    80005e3a:	e488                	sd	a0,8(s1)
  disk.used = kalloc();
    80005e3c:	ce3fa0ef          	jal	80000b1e <kalloc>
    80005e40:	87aa                	mv	a5,a0
    80005e42:	e888                	sd	a0,16(s1)
  if (!disk.desc || !disk.avail || !disk.used)
    80005e44:	6088                	ld	a0,0(s1)
    80005e46:	0e050063          	beqz	a0,80005f26 <virtio_disk_init+0x1ae>
    80005e4a:	0001c717          	auipc	a4,0x1c
    80005e4e:	48673703          	ld	a4,1158(a4) # 800222d0 <disk+0x8>
    80005e52:	00173713          	seqz	a4,a4
    80005e56:	0017b793          	seqz	a5,a5
    80005e5a:	8fd9                	or	a5,a5,a4
    80005e5c:	e7e9                	bnez	a5,80005f26 <virtio_disk_init+0x1ae>
  memset(disk.desc, 0, PGSIZE);
    80005e5e:	6605                	lui	a2,0x1
    80005e60:	4581                	li	a1,0
    80005e62:	e99fa0ef          	jal	80000cfa <memset>
  memset(disk.avail, 0, PGSIZE);
    80005e66:	0001c497          	auipc	s1,0x1c
    80005e6a:	46248493          	addi	s1,s1,1122 # 800222c8 <disk>
    80005e6e:	6605                	lui	a2,0x1
    80005e70:	4581                	li	a1,0
    80005e72:	6488                	ld	a0,8(s1)
    80005e74:	e87fa0ef          	jal	80000cfa <memset>
  memset(disk.used, 0, PGSIZE);
    80005e78:	6605                	lui	a2,0x1
    80005e7a:	4581                	li	a1,0
    80005e7c:	6888                	ld	a0,16(s1)
    80005e7e:	e7dfa0ef          	jal	80000cfa <memset>
  *R(VIRTIO_MMIO_QUEUE_NUM) = NUM;
    80005e82:	100017b7          	lui	a5,0x10001
    80005e86:	4721                	li	a4,8
    80005e88:	df98                	sw	a4,56(a5)
  *R(VIRTIO_MMIO_QUEUE_DESC_LOW) = (uint64)disk.desc;
    80005e8a:	4098                	lw	a4,0(s1)
    80005e8c:	08e7a023          	sw	a4,128(a5) # 10001080 <_entry-0x6fffef80>
  *R(VIRTIO_MMIO_QUEUE_DESC_HIGH) = (uint64)disk.desc >> 32;
    80005e90:	40d8                	lw	a4,4(s1)
    80005e92:	08e7a223          	sw	a4,132(a5)
  *R(VIRTIO_MMIO_DRIVER_DESC_LOW) = (uint64)disk.avail;
    80005e96:	649c                	ld	a5,8(s1)
    80005e98:	10001737          	lui	a4,0x10001
    80005e9c:	08f72823          	sw	a5,144(a4) # 10001090 <_entry-0x6fffef70>
  *R(VIRTIO_MMIO_DRIVER_DESC_HIGH) = (uint64)disk.avail >> 32;
    80005ea0:	9781                	srai	a5,a5,0x20
    80005ea2:	08f72a23          	sw	a5,148(a4)
  *R(VIRTIO_MMIO_DEVICE_DESC_LOW) = (uint64)disk.used;
    80005ea6:	689c                	ld	a5,16(s1)
    80005ea8:	0af72023          	sw	a5,160(a4)
  *R(VIRTIO_MMIO_DEVICE_DESC_HIGH) = (uint64)disk.used >> 32;
    80005eac:	9781                	srai	a5,a5,0x20
    80005eae:	0af72223          	sw	a5,164(a4)
  *R(VIRTIO_MMIO_QUEUE_READY) = 0x1;
    80005eb2:	4785                	li	a5,1
    80005eb4:	c37c                	sw	a5,68(a4)
    disk.free[i] = 1;
    80005eb6:	00f48c23          	sb	a5,24(s1)
    80005eba:	00f48ca3          	sb	a5,25(s1)
    80005ebe:	00f48d23          	sb	a5,26(s1)
    80005ec2:	00f48da3          	sb	a5,27(s1)
    80005ec6:	00f48e23          	sb	a5,28(s1)
    80005eca:	00f48ea3          	sb	a5,29(s1)
    80005ece:	00f48f23          	sb	a5,30(s1)
    80005ed2:	00f48fa3          	sb	a5,31(s1)
  status |= VIRTIO_CONFIG_S_DRIVER_OK;
    80005ed6:	00496913          	ori	s2,s2,4
  *R(VIRTIO_MMIO_STATUS) = status;
    80005eda:	07272823          	sw	s2,112(a4)
}
    80005ede:	60e2                	ld	ra,24(sp)
    80005ee0:	6442                	ld	s0,16(sp)
    80005ee2:	64a2                	ld	s1,8(sp)
    80005ee4:	6902                	ld	s2,0(sp)
    80005ee6:	6105                	addi	sp,sp,32
    80005ee8:	8082                	ret
    panic("could not find virtio disk");
    80005eea:	00003517          	auipc	a0,0x3
    80005eee:	8ae50513          	addi	a0,a0,-1874 # 80008798 <etext+0x798>
    80005ef2:	957fa0ef          	jal	80000848 <panic>
    panic("virtio disk FEATURES_OK unset");
    80005ef6:	00003517          	auipc	a0,0x3
    80005efa:	8c250513          	addi	a0,a0,-1854 # 800087b8 <etext+0x7b8>
    80005efe:	94bfa0ef          	jal	80000848 <panic>
    panic("virtio disk should not be ready");
    80005f02:	00003517          	auipc	a0,0x3
    80005f06:	8d650513          	addi	a0,a0,-1834 # 800087d8 <etext+0x7d8>
    80005f0a:	93ffa0ef          	jal	80000848 <panic>
    panic("virtio disk has no queue 0");
    80005f0e:	00003517          	auipc	a0,0x3
    80005f12:	8ea50513          	addi	a0,a0,-1814 # 800087f8 <etext+0x7f8>
    80005f16:	933fa0ef          	jal	80000848 <panic>
    panic("virtio disk max queue too short");
    80005f1a:	00003517          	auipc	a0,0x3
    80005f1e:	8fe50513          	addi	a0,a0,-1794 # 80008818 <etext+0x818>
    80005f22:	927fa0ef          	jal	80000848 <panic>
    panic("virtio disk kalloc");
    80005f26:	00003517          	auipc	a0,0x3
    80005f2a:	91250513          	addi	a0,a0,-1774 # 80008838 <etext+0x838>
    80005f2e:	91bfa0ef          	jal	80000848 <panic>

0000000080005f32 <virtio_disk_rw>:
  return 0;
}

void
virtio_disk_rw(struct buf *b, int write)
{
    80005f32:	711d                	addi	sp,sp,-96
    80005f34:	ec86                	sd	ra,88(sp)
    80005f36:	e8a2                	sd	s0,80(sp)
    80005f38:	e4a6                	sd	s1,72(sp)
    80005f3a:	e0ca                	sd	s2,64(sp)
    80005f3c:	fc4e                	sd	s3,56(sp)
    80005f3e:	f852                	sd	s4,48(sp)
    80005f40:	f456                	sd	s5,40(sp)
    80005f42:	f05a                	sd	s6,32(sp)
    80005f44:	ec5e                	sd	s7,24(sp)
    80005f46:	e862                	sd	s8,16(sp)
    80005f48:	1080                	addi	s0,sp,96
    80005f4a:	89aa                	mv	s3,a0
    80005f4c:	8b2e                	mv	s6,a1
  uint64 sector = b->blockno * (BSIZE / 512);
    80005f4e:	00c52b83          	lw	s7,12(a0)
    80005f52:	001b9b9b          	slliw	s7,s7,0x1
    80005f56:	1b82                	slli	s7,s7,0x20
    80005f58:	020bdb93          	srli	s7,s7,0x20

  acquire(&disk.vdisk_lock);
    80005f5c:	0001c517          	auipc	a0,0x1c
    80005f60:	49450513          	addi	a0,a0,1172 # 800223f0 <disk+0x128>
    80005f64:	cdbfa0ef          	jal	80000c3e <acquire>
  for (int i = 0; i < NUM; i++) {
    80005f68:	44a1                	li	s1,8
      disk.free[i] = 0;
    80005f6a:	0001ca97          	auipc	s5,0x1c
    80005f6e:	35ea8a93          	addi	s5,s5,862 # 800222c8 <disk>
  for (int i = 0; i < 3; i++) {
    80005f72:	4a0d                	li	s4,3
    idx[i] = alloc_desc();
    80005f74:	5c7d                	li	s8,-1
    80005f76:	a8a5                	j	80005fee <virtio_disk_rw+0xbc>
      disk.free[i] = 0;
    80005f78:	00fa8733          	add	a4,s5,a5
    80005f7c:	00070c23          	sb	zero,24(a4)
    idx[i] = alloc_desc();
    80005f80:	c19c                	sw	a5,0(a1)
    if (idx[i] < 0) {
    80005f82:	0207c563          	bltz	a5,80005fac <virtio_disk_rw+0x7a>
  for (int i = 0; i < 3; i++) {
    80005f86:	2905                	addiw	s2,s2,1
    80005f88:	0611                	addi	a2,a2,4 # 1004 <_entry-0x7fffeffc>
    80005f8a:	07490663          	beq	s2,s4,80005ff6 <virtio_disk_rw+0xc4>
    idx[i] = alloc_desc();
    80005f8e:	85b2                	mv	a1,a2
  for (int i = 0; i < NUM; i++) {
    80005f90:	0001c717          	auipc	a4,0x1c
    80005f94:	33870713          	addi	a4,a4,824 # 800222c8 <disk>
    80005f98:	4781                	li	a5,0
    if (disk.free[i]) {
    80005f9a:	01874683          	lbu	a3,24(a4)
    80005f9e:	fee9                	bnez	a3,80005f78 <virtio_disk_rw+0x46>
  for (int i = 0; i < NUM; i++) {
    80005fa0:	2785                	addiw	a5,a5,1
    80005fa2:	0705                	addi	a4,a4,1
    80005fa4:	fe979be3          	bne	a5,s1,80005f9a <virtio_disk_rw+0x68>
    idx[i] = alloc_desc();
    80005fa8:	0185a023          	sw	s8,0(a1)
      for (int j = 0; j < i; j++)
    80005fac:	01205d63          	blez	s2,80005fc6 <virtio_disk_rw+0x94>
        free_desc(idx[j]);
    80005fb0:	fa042503          	lw	a0,-96(s0)
    80005fb4:	d4fff0ef          	jal	80005d02 <free_desc>
      for (int j = 0; j < i; j++)
    80005fb8:	4785                	li	a5,1
    80005fba:	0127d663          	bge	a5,s2,80005fc6 <virtio_disk_rw+0x94>
        free_desc(idx[j]);
    80005fbe:	fa442503          	lw	a0,-92(s0)
    80005fc2:	d41ff0ef          	jal	80005d02 <free_desc>
  int idx[3];
  while (1) {
    if (alloc3_desc(idx) == 0) {
      break;
    }
    sleep_prepare(&disk.free[0]);
    80005fc6:	0001c517          	auipc	a0,0x1c
    80005fca:	31a50513          	addi	a0,a0,794 # 800222e0 <disk+0x18>
    80005fce:	80efc0ef          	jal	80001fdc <sleep_prepare>
    release(&disk.vdisk_lock);
    80005fd2:	0001c517          	auipc	a0,0x1c
    80005fd6:	41e50513          	addi	a0,a0,1054 # 800223f0 <disk+0x128>
    80005fda:	ce9fa0ef          	jal	80000cc2 <release>
    sleep();
    80005fde:	83afc0ef          	jal	80002018 <sleep>
    acquire(&disk.vdisk_lock);
    80005fe2:	0001c517          	auipc	a0,0x1c
    80005fe6:	40e50513          	addi	a0,a0,1038 # 800223f0 <disk+0x128>
    80005fea:	c55fa0ef          	jal	80000c3e <acquire>
  for (int i = 0; i < 3; i++) {
    80005fee:	fa040613          	addi	a2,s0,-96
    80005ff2:	4901                	li	s2,0
    80005ff4:	bf69                	j	80005f8e <virtio_disk_rw+0x5c>
  }

  // format the three descriptors.
  // qemu's virtio-blk.c reads them.

  struct virtio_blk_req *buf0 = &disk.ops[idx[0]];
    80005ff6:	fa042503          	lw	a0,-96(s0)
    80005ffa:	00451693          	slli	a3,a0,0x4

  if (write)
    80005ffe:	0001c797          	auipc	a5,0x1c
    80006002:	2ca78793          	addi	a5,a5,714 # 800222c8 <disk>
    80006006:	00451713          	slli	a4,a0,0x4
    8000600a:	0a070713          	addi	a4,a4,160
    8000600e:	973e                	add	a4,a4,a5
    80006010:	01603633          	snez	a2,s6
    80006014:	c710                	sw	a2,8(a4)
    buf0->type = VIRTIO_BLK_T_OUT; // write the disk
  else
    buf0->type = VIRTIO_BLK_T_IN; // read the disk
  buf0->reserved = 0;
    80006016:	00072623          	sw	zero,12(a4)
  buf0->sector = sector;
    8000601a:	01773823          	sd	s7,16(a4)

  disk.desc[idx[0]].addr = (uint64)buf0;
    8000601e:	6398                	ld	a4,0(a5)
    80006020:	9736                	add	a4,a4,a3
  struct virtio_blk_req *buf0 = &disk.ops[idx[0]];
    80006022:	0a868613          	addi	a2,a3,168 # 100010a8 <_entry-0x6fffef58>
    80006026:	963e                	add	a2,a2,a5
  disk.desc[idx[0]].addr = (uint64)buf0;
    80006028:	e310                	sd	a2,0(a4)
  disk.desc[idx[0]].len = sizeof(struct virtio_blk_req);
    8000602a:	6390                	ld	a2,0(a5)
    8000602c:	00d605b3          	add	a1,a2,a3
    80006030:	4741                	li	a4,16
    80006032:	c598                	sw	a4,8(a1)
  disk.desc[idx[0]].flags = VRING_DESC_F_NEXT;
    80006034:	4805                	li	a6,1
    80006036:	01059623          	sh	a6,12(a1)
  disk.desc[idx[0]].next = idx[1];
    8000603a:	fa442703          	lw	a4,-92(s0)
    8000603e:	00e59723          	sh	a4,14(a1)

  disk.desc[idx[1]].addr = (uint64)b->data;
    80006042:	0712                	slli	a4,a4,0x4
    80006044:	963a                	add	a2,a2,a4
    80006046:	05898593          	addi	a1,s3,88
    8000604a:	e20c                	sd	a1,0(a2)
  disk.desc[idx[1]].len = BSIZE;
    8000604c:	0007b883          	ld	a7,0(a5)
    80006050:	9746                	add	a4,a4,a7
    80006052:	40000613          	li	a2,1024
    80006056:	c710                	sw	a2,8(a4)
  if (write)
    80006058:	001b3613          	seqz	a2,s6
    8000605c:	0016161b          	slliw	a2,a2,0x1
    disk.desc[idx[1]].flags = 0; // device reads b->data
  else
    disk.desc[idx[1]].flags = VRING_DESC_F_WRITE; // device writes b->data
  disk.desc[idx[1]].flags |= VRING_DESC_F_NEXT;
    80006060:	01066633          	or	a2,a2,a6
    80006064:	00c71623          	sh	a2,12(a4)
  disk.desc[idx[1]].next = idx[2];
    80006068:	fa842583          	lw	a1,-88(s0)
    8000606c:	00b71723          	sh	a1,14(a4)

  disk.info[idx[0]].status = 0xff; // device writes 0 on success
    80006070:	00250613          	addi	a2,a0,2
    80006074:	0612                	slli	a2,a2,0x4
    80006076:	963e                	add	a2,a2,a5
    80006078:	577d                	li	a4,-1
    8000607a:	00e60823          	sb	a4,16(a2)
  disk.desc[idx[2]].addr = (uint64)&disk.info[idx[0]].status;
    8000607e:	0592                	slli	a1,a1,0x4
    80006080:	98ae                	add	a7,a7,a1
    80006082:	03068713          	addi	a4,a3,48
    80006086:	973e                	add	a4,a4,a5
    80006088:	00e8b023          	sd	a4,0(a7)
  disk.desc[idx[2]].len = 1;
    8000608c:	6398                	ld	a4,0(a5)
    8000608e:	972e                	add	a4,a4,a1
    80006090:	01072423          	sw	a6,8(a4)
  disk.desc[idx[2]].flags = VRING_DESC_F_WRITE; // device writes the status
    80006094:	4689                	li	a3,2
    80006096:	00d71623          	sh	a3,12(a4)
  disk.desc[idx[2]].next = 0;
    8000609a:	00071723          	sh	zero,14(a4)

  // record struct buf for virtio_disk_intr().
  b->disk = 1;
    8000609e:	0109a223          	sw	a6,4(s3)
  disk.info[idx[0]].b = b;
    800060a2:	01363423          	sd	s3,8(a2)

  // tell the device the first index in our chain of descriptors.
  disk.avail->ring[disk.avail->idx % NUM] = idx[0];
    800060a6:	6794                	ld	a3,8(a5)
    800060a8:	0026d703          	lhu	a4,2(a3)
    800060ac:	8b1d                	andi	a4,a4,7
    800060ae:	0706                	slli	a4,a4,0x1
    800060b0:	96ba                	add	a3,a3,a4
    800060b2:	00a69223          	sh	a0,4(a3)

// fence for memory-mapped IO
static inline void
io_fence()
{
  asm volatile("fence iorw, iorw" ::: "memory");
    800060b6:	0ff0000f          	fence

  io_fence();

  // tell the device another avail ring entry is available.
  disk.avail->idx += 1; // not % NUM ...
    800060ba:	6798                	ld	a4,8(a5)
    800060bc:	00275783          	lhu	a5,2(a4)
    800060c0:	2785                	addiw	a5,a5,1
    800060c2:	00f71123          	sh	a5,2(a4)
    800060c6:	0ff0000f          	fence

  io_fence();

  *R(VIRTIO_MMIO_QUEUE_NOTIFY) = 0; // value is queue number
    800060ca:	100017b7          	lui	a5,0x10001
    800060ce:	0407a823          	sw	zero,80(a5) # 10001050 <_entry-0x6fffefb0>

  // Wait for virtio_disk_intr() to say request has finished.
  while (b->disk == 1) {
    800060d2:	0049a783          	lw	a5,4(s3)
    800060d6:	03079663          	bne	a5,a6,80006102 <virtio_disk_rw+0x1d0>
    sleep_prepare(b);
    release(&disk.vdisk_lock);
    800060da:	0001c497          	auipc	s1,0x1c
    800060de:	31648493          	addi	s1,s1,790 # 800223f0 <disk+0x128>
  while (b->disk == 1) {
    800060e2:	893e                	mv	s2,a5
    sleep_prepare(b);
    800060e4:	854e                	mv	a0,s3
    800060e6:	ef7fb0ef          	jal	80001fdc <sleep_prepare>
    release(&disk.vdisk_lock);
    800060ea:	8526                	mv	a0,s1
    800060ec:	bd7fa0ef          	jal	80000cc2 <release>
    sleep();
    800060f0:	f29fb0ef          	jal	80002018 <sleep>
    acquire(&disk.vdisk_lock);
    800060f4:	8526                	mv	a0,s1
    800060f6:	b49fa0ef          	jal	80000c3e <acquire>
  while (b->disk == 1) {
    800060fa:	0049a783          	lw	a5,4(s3)
    800060fe:	ff2783e3          	beq	a5,s2,800060e4 <virtio_disk_rw+0x1b2>
  }

  disk.info[idx[0]].b = 0;
    80006102:	fa042903          	lw	s2,-96(s0)
    80006106:	00290713          	addi	a4,s2,2
    8000610a:	0712                	slli	a4,a4,0x4
    8000610c:	0001c797          	auipc	a5,0x1c
    80006110:	1bc78793          	addi	a5,a5,444 # 800222c8 <disk>
    80006114:	97ba                	add	a5,a5,a4
    80006116:	0007b423          	sd	zero,8(a5)
    int flag = disk.desc[i].flags;
    8000611a:	0001c997          	auipc	s3,0x1c
    8000611e:	1ae98993          	addi	s3,s3,430 # 800222c8 <disk>
    80006122:	00491713          	slli	a4,s2,0x4
    80006126:	0009b783          	ld	a5,0(s3)
    8000612a:	97ba                	add	a5,a5,a4
    8000612c:	00c7d483          	lhu	s1,12(a5)
    int nxt = disk.desc[i].next;
    80006130:	854a                	mv	a0,s2
    80006132:	00e7d903          	lhu	s2,14(a5)
    free_desc(i);
    80006136:	bcdff0ef          	jal	80005d02 <free_desc>
    if (flag & VRING_DESC_F_NEXT)
    8000613a:	8885                	andi	s1,s1,1
    8000613c:	f0fd                	bnez	s1,80006122 <virtio_disk_rw+0x1f0>
  free_chain(idx[0]);

  release(&disk.vdisk_lock);
    8000613e:	0001c517          	auipc	a0,0x1c
    80006142:	2b250513          	addi	a0,a0,690 # 800223f0 <disk+0x128>
    80006146:	b7dfa0ef          	jal	80000cc2 <release>
}
    8000614a:	60e6                	ld	ra,88(sp)
    8000614c:	6446                	ld	s0,80(sp)
    8000614e:	64a6                	ld	s1,72(sp)
    80006150:	6906                	ld	s2,64(sp)
    80006152:	79e2                	ld	s3,56(sp)
    80006154:	7a42                	ld	s4,48(sp)
    80006156:	7aa2                	ld	s5,40(sp)
    80006158:	7b02                	ld	s6,32(sp)
    8000615a:	6be2                	ld	s7,24(sp)
    8000615c:	6c42                	ld	s8,16(sp)
    8000615e:	6125                	addi	sp,sp,96
    80006160:	8082                	ret

0000000080006162 <virtio_disk_intr>:

void
virtio_disk_intr()
{
    80006162:	1101                	addi	sp,sp,-32
    80006164:	ec06                	sd	ra,24(sp)
    80006166:	e822                	sd	s0,16(sp)
    80006168:	e426                	sd	s1,8(sp)
    8000616a:	1000                	addi	s0,sp,32
  acquire(&disk.vdisk_lock);
    8000616c:	0001c497          	auipc	s1,0x1c
    80006170:	15c48493          	addi	s1,s1,348 # 800222c8 <disk>
    80006174:	0001c517          	auipc	a0,0x1c
    80006178:	27c50513          	addi	a0,a0,636 # 800223f0 <disk+0x128>
    8000617c:	ac3fa0ef          	jal	80000c3e <acquire>
  // we've seen this interrupt, which the following line does.
  // this may race with the device writing new entries to
  // the "used" ring, in which case we may process the new
  // completion entries in this interrupt, and have nothing to do
  // in the next interrupt, which is harmless.
  *R(VIRTIO_MMIO_INTERRUPT_ACK) = *R(VIRTIO_MMIO_INTERRUPT_STATUS) & 0x3;
    80006180:	100017b7          	lui	a5,0x10001
    80006184:	53bc                	lw	a5,96(a5)
    80006186:	8b8d                	andi	a5,a5,3
    80006188:	10001737          	lui	a4,0x10001
    8000618c:	d37c                	sw	a5,100(a4)
    8000618e:	0ff0000f          	fence
  io_fence();

  // the device increments disk.used->idx when it
  // adds an entry to the used ring.

  while (disk.used_idx != disk.used->idx) {
    80006192:	689c                	ld	a5,16(s1)
    80006194:	0204d703          	lhu	a4,32(s1)
    80006198:	0027d783          	lhu	a5,2(a5) # 10001002 <_entry-0x6fffeffe>
    8000619c:	04f70663          	beq	a4,a5,800061e8 <virtio_disk_intr+0x86>
    800061a0:	0ff0000f          	fence
    io_fence();
    int id = disk.used->ring[disk.used_idx % NUM].id;
    800061a4:	6898                	ld	a4,16(s1)
    800061a6:	0204d783          	lhu	a5,32(s1)
    800061aa:	8b9d                	andi	a5,a5,7
    800061ac:	078e                	slli	a5,a5,0x3
    800061ae:	97ba                	add	a5,a5,a4
    800061b0:	43dc                	lw	a5,4(a5)

    if (disk.info[id].status != 0)
    800061b2:	00278713          	addi	a4,a5,2
    800061b6:	0712                	slli	a4,a4,0x4
    800061b8:	9726                	add	a4,a4,s1
    800061ba:	01074703          	lbu	a4,16(a4) # 10001010 <_entry-0x6fffeff0>
    800061be:	e321                	bnez	a4,800061fe <virtio_disk_intr+0x9c>
      panic("virtio_disk_intr status");

    struct buf *b = disk.info[id].b;
    800061c0:	0789                	addi	a5,a5,2
    800061c2:	0792                	slli	a5,a5,0x4
    800061c4:	97a6                	add	a5,a5,s1
    800061c6:	6788                	ld	a0,8(a5)
    b->disk = 0; // disk is done with buf
    800061c8:	00052223          	sw	zero,4(a0)
    wakeup(b);
    800061cc:	e7dfb0ef          	jal	80002048 <wakeup>

    disk.used_idx += 1;
    800061d0:	0204d783          	lhu	a5,32(s1)
    800061d4:	2785                	addiw	a5,a5,1
    800061d6:	17c2                	slli	a5,a5,0x30
    800061d8:	93c1                	srli	a5,a5,0x30
    800061da:	02f49023          	sh	a5,32(s1)
  while (disk.used_idx != disk.used->idx) {
    800061de:	6898                	ld	a4,16(s1)
    800061e0:	00275703          	lhu	a4,2(a4)
    800061e4:	faf71ee3          	bne	a4,a5,800061a0 <virtio_disk_intr+0x3e>
  }

  release(&disk.vdisk_lock);
    800061e8:	0001c517          	auipc	a0,0x1c
    800061ec:	20850513          	addi	a0,a0,520 # 800223f0 <disk+0x128>
    800061f0:	ad3fa0ef          	jal	80000cc2 <release>
}
    800061f4:	60e2                	ld	ra,24(sp)
    800061f6:	6442                	ld	s0,16(sp)
    800061f8:	64a2                	ld	s1,8(sp)
    800061fa:	6105                	addi	sp,sp,32
    800061fc:	8082                	ret
      panic("virtio_disk_intr status");
    800061fe:	00002517          	auipc	a0,0x2
    80006202:	65250513          	addi	a0,a0,1618 # 80008850 <etext+0x850>
    80006206:	e42fa0ef          	jal	80000848 <panic>
	...

0000000080007000 <_trampoline>:
    80007000:	14051073          	csrw	sscratch,a0
    80007004:	02000537          	lui	a0,0x2000
    80007008:	357d                	addiw	a0,a0,-1 # 1ffffff <_entry-0x7e000001>
    8000700a:	0536                	slli	a0,a0,0xd
    8000700c:	02153423          	sd	ra,40(a0)
    80007010:	02253823          	sd	sp,48(a0)
    80007014:	02353c23          	sd	gp,56(a0)
    80007018:	04453023          	sd	tp,64(a0)
    8000701c:	04553423          	sd	t0,72(a0)
    80007020:	04653823          	sd	t1,80(a0)
    80007024:	04753c23          	sd	t2,88(a0)
    80007028:	f120                	sd	s0,96(a0)
    8000702a:	f524                	sd	s1,104(a0)
    8000702c:	fd2c                	sd	a1,120(a0)
    8000702e:	e150                	sd	a2,128(a0)
    80007030:	e554                	sd	a3,136(a0)
    80007032:	e958                	sd	a4,144(a0)
    80007034:	ed5c                	sd	a5,152(a0)
    80007036:	0b053023          	sd	a6,160(a0)
    8000703a:	0b153423          	sd	a7,168(a0)
    8000703e:	0b253823          	sd	s2,176(a0)
    80007042:	0b353c23          	sd	s3,184(a0)
    80007046:	0d453023          	sd	s4,192(a0)
    8000704a:	0d553423          	sd	s5,200(a0)
    8000704e:	0d653823          	sd	s6,208(a0)
    80007052:	0d753c23          	sd	s7,216(a0)
    80007056:	0f853023          	sd	s8,224(a0)
    8000705a:	0f953423          	sd	s9,232(a0)
    8000705e:	0fa53823          	sd	s10,240(a0)
    80007062:	0fb53c23          	sd	s11,248(a0)
    80007066:	11c53023          	sd	t3,256(a0)
    8000706a:	11d53423          	sd	t4,264(a0)
    8000706e:	11e53823          	sd	t5,272(a0)
    80007072:	11f53c23          	sd	t6,280(a0)
    80007076:	140022f3          	csrr	t0,sscratch
    8000707a:	06553823          	sd	t0,112(a0)
    8000707e:	00853103          	ld	sp,8(a0)
    80007082:	02053203          	ld	tp,32(a0)
    80007086:	01053283          	ld	t0,16(a0)
    8000708a:	00053303          	ld	t1,0(a0)
    8000708e:	12000073          	sfence.vma
    80007092:	18031073          	csrw	satp,t1
    80007096:	12000073          	sfence.vma
    8000709a:	9282                	jalr	t0

000000008000709c <userret>:
    8000709c:	0000100f          	fence.i
    800070a0:	12000073          	sfence.vma
    800070a4:	18051073          	csrw	satp,a0
    800070a8:	12000073          	sfence.vma
    800070ac:	02000537          	lui	a0,0x2000
    800070b0:	357d                	addiw	a0,a0,-1 # 1ffffff <_entry-0x7e000001>
    800070b2:	0536                	slli	a0,a0,0xd
    800070b4:	02853083          	ld	ra,40(a0)
    800070b8:	03053103          	ld	sp,48(a0)
    800070bc:	03853183          	ld	gp,56(a0)
    800070c0:	04053203          	ld	tp,64(a0)
    800070c4:	04853283          	ld	t0,72(a0)
    800070c8:	05053303          	ld	t1,80(a0)
    800070cc:	05853383          	ld	t2,88(a0)
    800070d0:	7120                	ld	s0,96(a0)
    800070d2:	7524                	ld	s1,104(a0)
    800070d4:	7d2c                	ld	a1,120(a0)
    800070d6:	6150                	ld	a2,128(a0)
    800070d8:	6554                	ld	a3,136(a0)
    800070da:	6958                	ld	a4,144(a0)
    800070dc:	6d5c                	ld	a5,152(a0)
    800070de:	0a053803          	ld	a6,160(a0)
    800070e2:	0a853883          	ld	a7,168(a0)
    800070e6:	0b053903          	ld	s2,176(a0)
    800070ea:	0b853983          	ld	s3,184(a0)
    800070ee:	0c053a03          	ld	s4,192(a0)
    800070f2:	0c853a83          	ld	s5,200(a0)
    800070f6:	0d053b03          	ld	s6,208(a0)
    800070fa:	0d853b83          	ld	s7,216(a0)
    800070fe:	0e053c03          	ld	s8,224(a0)
    80007102:	0e853c83          	ld	s9,232(a0)
    80007106:	0f053d03          	ld	s10,240(a0)
    8000710a:	0f853d83          	ld	s11,248(a0)
    8000710e:	10053e03          	ld	t3,256(a0)
    80007112:	10853e83          	ld	t4,264(a0)
    80007116:	11053f03          	ld	t5,272(a0)
    8000711a:	11853f83          	ld	t6,280(a0)
    8000711e:	7928                	ld	a0,112(a0)
    80007120:	10200073          	sret
	...
