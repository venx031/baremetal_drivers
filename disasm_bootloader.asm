
bootloader.o:     file format elf32-littlearm


Disassembly of section .text:

00000000 <Reset_Handler>:
   0:	b480      	push	{r7}
   2:	af00      	add	r7, sp, #0
   4:	4b23      	ldr	r3, [pc, #140]	@ (94 <Reset_Handler+0x94>)
   6:	681b      	ldr	r3, [r3, #0]
   8:	4a22      	ldr	r2, [pc, #136]	@ (94 <Reset_Handler+0x94>)
   a:	f043 0301 	orr.w	r3, r3, #1
   e:	6013      	str	r3, [r2, #0]
  10:	4b21      	ldr	r3, [pc, #132]	@ (98 <Reset_Handler+0x98>)
  12:	681b      	ldr	r3, [r3, #0]
  14:	4a20      	ldr	r2, [pc, #128]	@ (98 <Reset_Handler+0x98>)
  16:	f423 1370 	bic.w	r3, r3, #3932160	@ 0x3c0000
  1a:	6013      	str	r3, [r2, #0]
  1c:	4b1e      	ldr	r3, [pc, #120]	@ (98 <Reset_Handler+0x98>)
  1e:	681b      	ldr	r3, [r3, #0]
  20:	4a1d      	ldr	r2, [pc, #116]	@ (98 <Reset_Handler+0x98>)
  22:	f443 1320 	orr.w	r3, r3, #2621440	@ 0x280000
  26:	6013      	str	r3, [r2, #0]
  28:	4b1c      	ldr	r3, [pc, #112]	@ (9c <Reset_Handler+0x9c>)
  2a:	681b      	ldr	r3, [r3, #0]
  2c:	4a1b      	ldr	r2, [pc, #108]	@ (9c <Reset_Handler+0x9c>)
  2e:	f423 637f 	bic.w	r3, r3, #4080	@ 0xff0
  32:	6013      	str	r3, [r2, #0]
  34:	4b19      	ldr	r3, [pc, #100]	@ (9c <Reset_Handler+0x9c>)
  36:	681b      	ldr	r3, [r3, #0]
  38:	4a18      	ldr	r2, [pc, #96]	@ (9c <Reset_Handler+0x9c>)
  3a:	f443 63ee 	orr.w	r3, r3, #1904	@ 0x770
  3e:	6013      	str	r3, [r2, #0]
  40:	4b17      	ldr	r3, [pc, #92]	@ (a0 <Reset_Handler+0xa0>)
  42:	681b      	ldr	r3, [r3, #0]
  44:	4a16      	ldr	r2, [pc, #88]	@ (a0 <Reset_Handler+0xa0>)
  46:	f043 0310 	orr.w	r3, r3, #16
  4a:	6013      	str	r3, [r2, #0]
  4c:	4b15      	ldr	r3, [pc, #84]	@ (a4 <Reset_Handler+0xa4>)
  4e:	228b      	movs	r2, #139	@ 0x8b
  50:	601a      	str	r2, [r3, #0]
  52:	4b15      	ldr	r3, [pc, #84]	@ (a8 <Reset_Handler+0xa8>)
  54:	4a15      	ldr	r2, [pc, #84]	@ (ac <Reset_Handler+0xac>)
  56:	601a      	str	r2, [r3, #0]
  58:	4b13      	ldr	r3, [pc, #76]	@ (a8 <Reset_Handler+0xa8>)
  5a:	4a15      	ldr	r2, [pc, #84]	@ (b0 <Reset_Handler+0xb0>)
  5c:	601a      	str	r2, [r3, #0]
  5e:	bf00      	nop
  60:	4b14      	ldr	r3, [pc, #80]	@ (b4 <Reset_Handler+0xb4>)
  62:	681b      	ldr	r3, [r3, #0]
  64:	f403 3380 	and.w	r3, r3, #65536	@ 0x10000
  68:	2b00      	cmp	r3, #0
  6a:	d1f9      	bne.n	60 <Reset_Handler+0x60>
  6c:	4b12      	ldr	r3, [pc, #72]	@ (b8 <Reset_Handler+0xb8>)
  6e:	681b      	ldr	r3, [r3, #0]
  70:	4a11      	ldr	r2, [pc, #68]	@ (b8 <Reset_Handler+0xb8>)
  72:	f043 0301 	orr.w	r3, r3, #1
  76:	6013      	str	r3, [r2, #0]
  78:	4b10      	ldr	r3, [pc, #64]	@ (bc <Reset_Handler+0xbc>)
  7a:	681b      	ldr	r3, [r3, #0]
  7c:	4a0f      	ldr	r2, [pc, #60]	@ (bc <Reset_Handler+0xbc>)
  7e:	f443 5300 	orr.w	r3, r3, #8192	@ 0x2000
  82:	f043 030c 	orr.w	r3, r3, #12
  86:	6013      	str	r3, [r2, #0]
  88:	bf00      	nop
  8a:	46bd      	mov	sp, r7
  8c:	f85d 7b04 	ldr.w	r7, [sp], #4
  90:	4770      	bx	lr
  92:	bf00      	nop
  94:	40023830 	.word	0x40023830
  98:	40020000 	.word	0x40020000
  9c:	40020024 	.word	0x40020024
  a0:	40023844 	.word	0x40023844
  a4:	40011008 	.word	0x40011008
  a8:	40023c04 	.word	0x40023c04
  ac:	45670123 	.word	0x45670123
  b0:	cdef89ab 	.word	0xcdef89ab
  b4:	40023c0c 	.word	0x40023c0c
  b8:	40023c10 	.word	0x40023c10
  bc:	4001100c 	.word	0x4001100c

000000c0 <main>:
  c0:	b580      	push	{r7, lr}
  c2:	b084      	sub	sp, #16
  c4:	af00      	add	r7, sp, #0
  c6:	f7ff fffe 	bl	0 <Reset_Handler>
  ca:	4b09      	ldr	r3, [pc, #36]	@ (f0 <main+0x30>)
  cc:	681b      	ldr	r3, [r3, #0]
  ce:	607b      	str	r3, [r7, #4]
  d0:	4b08      	ldr	r3, [pc, #32]	@ (f4 <main+0x34>)
  d2:	681b      	ldr	r3, [r3, #0]
  d4:	60bb      	str	r3, [r7, #8]
  d6:	687b      	ldr	r3, [r7, #4]
  d8:	f383 8808 	msr	MSP, r3
  dc:	68bb      	ldr	r3, [r7, #8]
  de:	60fb      	str	r3, [r7, #12]
  e0:	68fb      	ldr	r3, [r7, #12]
  e2:	4798      	blx	r3
  e4:	2300      	movs	r3, #0
  e6:	4618      	mov	r0, r3
  e8:	3710      	adds	r7, #16
  ea:	46bd      	mov	sp, r7
  ec:	bd80      	pop	{r7, pc}
  ee:	bf00      	nop
  f0:	08004000 	.word	0x08004000
  f4:	08004004 	.word	0x08004004
