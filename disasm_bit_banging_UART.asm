
bit_banging_UART.o:     file format elf32-littlearm


Disassembly of section .text:

00000000 <uart_tx_byte>:
   0:	b480      	push	{r7}
   2:	b087      	sub	sp, #28
   4:	af00      	add	r7, sp, #0
   6:	4603      	mov	r3, r0
   8:	71fb      	strb	r3, [r7, #7]
   a:	4b22      	ldr	r3, [pc, #136]	@ (94 <uart_tx_byte+0x94>)
   c:	f44f 3280 	mov.w	r2, #65536	@ 0x10000
  10:	601a      	str	r2, [r3, #0]
  12:	f44f 73c8 	mov.w	r3, #400	@ 0x190
  16:	60bb      	str	r3, [r7, #8]
  18:	e002      	b.n	20 <uart_tx_byte+0x20>
  1a:	68bb      	ldr	r3, [r7, #8]
  1c:	3b01      	subs	r3, #1
  1e:	60bb      	str	r3, [r7, #8]
  20:	68bb      	ldr	r3, [r7, #8]
  22:	2b00      	cmp	r3, #0
  24:	dcf9      	bgt.n	1a <uart_tx_byte+0x1a>
  26:	2300      	movs	r3, #0
  28:	617b      	str	r3, [r7, #20]
  2a:	e01c      	b.n	66 <uart_tx_byte+0x66>
  2c:	79fa      	ldrb	r2, [r7, #7]
  2e:	697b      	ldr	r3, [r7, #20]
  30:	fa42 f303 	asr.w	r3, r2, r3
  34:	f003 0301 	and.w	r3, r3, #1
  38:	2b00      	cmp	r3, #0
  3a:	d003      	beq.n	44 <uart_tx_byte+0x44>
  3c:	4b15      	ldr	r3, [pc, #84]	@ (94 <uart_tx_byte+0x94>)
  3e:	2201      	movs	r2, #1
  40:	601a      	str	r2, [r3, #0]
  42:	e003      	b.n	4c <uart_tx_byte+0x4c>
  44:	4b13      	ldr	r3, [pc, #76]	@ (94 <uart_tx_byte+0x94>)
  46:	f44f 3280 	mov.w	r2, #65536	@ 0x10000
  4a:	601a      	str	r2, [r3, #0]
  4c:	f44f 73c8 	mov.w	r3, #400	@ 0x190
  50:	60fb      	str	r3, [r7, #12]
  52:	e002      	b.n	5a <uart_tx_byte+0x5a>
  54:	68fb      	ldr	r3, [r7, #12]
  56:	3b01      	subs	r3, #1
  58:	60fb      	str	r3, [r7, #12]
  5a:	68fb      	ldr	r3, [r7, #12]
  5c:	2b00      	cmp	r3, #0
  5e:	dcf9      	bgt.n	54 <uart_tx_byte+0x54>
  60:	697b      	ldr	r3, [r7, #20]
  62:	3301      	adds	r3, #1
  64:	617b      	str	r3, [r7, #20]
  66:	697b      	ldr	r3, [r7, #20]
  68:	2b07      	cmp	r3, #7
  6a:	dddf      	ble.n	2c <uart_tx_byte+0x2c>
  6c:	4b09      	ldr	r3, [pc, #36]	@ (94 <uart_tx_byte+0x94>)
  6e:	2201      	movs	r2, #1
  70:	601a      	str	r2, [r3, #0]
  72:	f44f 73c8 	mov.w	r3, #400	@ 0x190
  76:	613b      	str	r3, [r7, #16]
  78:	e002      	b.n	80 <uart_tx_byte+0x80>
  7a:	693b      	ldr	r3, [r7, #16]
  7c:	3b01      	subs	r3, #1
  7e:	613b      	str	r3, [r7, #16]
  80:	693b      	ldr	r3, [r7, #16]
  82:	2b00      	cmp	r3, #0
  84:	dcf9      	bgt.n	7a <uart_tx_byte+0x7a>
  86:	bf00      	nop
  88:	bf00      	nop
  8a:	371c      	adds	r7, #28
  8c:	46bd      	mov	sp, r7
  8e:	f85d 7b04 	ldr.w	r7, [sp], #4
  92:	4770      	bx	lr
  94:	40020018 	.word	0x40020018

00000098 <main>:
  98:	b580      	push	{r7, lr}
  9a:	b082      	sub	sp, #8
  9c:	af00      	add	r7, sp, #0
  9e:	4b08      	ldr	r3, [pc, #32]	@ (c0 <main+0x28>)
  a0:	2201      	movs	r2, #1
  a2:	601a      	str	r2, [r3, #0]
  a4:	2041      	movs	r0, #65	@ 0x41
  a6:	f7ff fffe 	bl	0 <uart_tx_byte>
  aa:	2300      	movs	r3, #0
  ac:	607b      	str	r3, [r7, #4]
  ae:	e002      	b.n	b6 <main+0x1e>
  b0:	687b      	ldr	r3, [r7, #4]
  b2:	3301      	adds	r3, #1
  b4:	607b      	str	r3, [r7, #4]
  b6:	687b      	ldr	r3, [r7, #4]
  b8:	4a02      	ldr	r2, [pc, #8]	@ (c4 <main+0x2c>)
  ba:	4293      	cmp	r3, r2
  bc:	ddf8      	ble.n	b0 <main+0x18>
  be:	e7f1      	b.n	a4 <main+0xc>
  c0:	40020000 	.word	0x40020000
  c4:	000f423f 	.word	0x000f423f
