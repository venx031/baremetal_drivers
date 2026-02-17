
instruction_trace_macrocell.o:     file format elf32-littlearm


Disassembly of section .text:

00000000 <init_itm>:
   0:	b480      	push	{r7}
   2:	af00      	add	r7, sp, #0
   4:	4b08      	ldr	r3, [pc, #32]	@ (28 <init_itm+0x28>)
   6:	681b      	ldr	r3, [r3, #0]
   8:	4a07      	ldr	r2, [pc, #28]	@ (28 <init_itm+0x28>)
   a:	f043 0301 	orr.w	r3, r3, #1
   e:	6013      	str	r3, [r2, #0]
  10:	4b06      	ldr	r3, [pc, #24]	@ (2c <init_itm+0x2c>)
  12:	681b      	ldr	r3, [r3, #0]
  14:	4a05      	ldr	r2, [pc, #20]	@ (2c <init_itm+0x2c>)
  16:	f043 0301 	orr.w	r3, r3, #1
  1a:	6013      	str	r3, [r2, #0]
  1c:	bf00      	nop
  1e:	46bd      	mov	sp, r7
  20:	f85d 7b04 	ldr.w	r7, [sp], #4
  24:	4770      	bx	lr
  26:	bf00      	nop
  28:	e0000e80 	.word	0xe0000e80
  2c:	e0000e00 	.word	0xe0000e00

00000030 <send_char>:
  30:	b480      	push	{r7}
  32:	b083      	sub	sp, #12
  34:	af00      	add	r7, sp, #0
  36:	2363      	movs	r3, #99	@ 0x63
  38:	71fb      	strb	r3, [r7, #7]
  3a:	4b0c      	ldr	r3, [pc, #48]	@ (6c <send_char+0x3c>)
  3c:	681b      	ldr	r3, [r3, #0]
  3e:	f003 0301 	and.w	r3, r3, #1
  42:	2b00      	cmp	r3, #0
  44:	d00b      	beq.n	5e <send_char+0x2e>
  46:	bf00      	nop
  48:	f04f 4360 	mov.w	r3, #3758096384	@ 0xe0000000
  4c:	681b      	ldr	r3, [r3, #0]
  4e:	f003 0301 	and.w	r3, r3, #1
  52:	2b00      	cmp	r3, #0
  54:	d0f8      	beq.n	48 <send_char+0x18>
  56:	f04f 4260 	mov.w	r2, #3758096384	@ 0xe0000000
  5a:	79fb      	ldrb	r3, [r7, #7]
  5c:	6013      	str	r3, [r2, #0]
  5e:	bf00      	nop
  60:	370c      	adds	r7, #12
  62:	46bd      	mov	sp, r7
  64:	f85d 7b04 	ldr.w	r7, [sp], #4
  68:	4770      	bx	lr
  6a:	bf00      	nop
  6c:	e000edf0 	.word	0xe000edf0

00000070 <main>:
  70:	b580      	push	{r7, lr}
  72:	af00      	add	r7, sp, #0
  74:	f7ff fffe 	bl	0 <init_itm>
  78:	2041      	movs	r0, #65	@ 0x41
  7a:	f7ff fffe 	bl	30 <send_char>
  7e:	bf00      	nop
  80:	e7fd      	b.n	7e <main+0xe>
  82:	bf00      	nop
