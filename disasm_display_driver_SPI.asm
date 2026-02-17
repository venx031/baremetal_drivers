
display_driver_SPI.o:     file format elf32-littlearm


Disassembly of section .text:

00000000 <init_SPI1>:
   0:	b480      	push	{r7}
   2:	af00      	add	r7, sp, #0
   4:	4b25      	ldr	r3, [pc, #148]	@ (9c <init_SPI1+0x9c>)
   6:	681b      	ldr	r3, [r3, #0]
   8:	f103 0230 	add.w	r2, r3, #48	@ 0x30
   c:	6812      	ldr	r2, [r2, #0]
   e:	3330      	adds	r3, #48	@ 0x30
  10:	4619      	mov	r1, r3
  12:	f042 0301 	orr.w	r3, r2, #1
  16:	600b      	str	r3, [r1, #0]
  18:	4b20      	ldr	r3, [pc, #128]	@ (9c <init_SPI1+0x9c>)
  1a:	681b      	ldr	r3, [r3, #0]
  1c:	f103 0244 	add.w	r2, r3, #68	@ 0x44
  20:	6812      	ldr	r2, [r2, #0]
  22:	3344      	adds	r3, #68	@ 0x44
  24:	4619      	mov	r1, r3
  26:	f442 5380 	orr.w	r3, r2, #4096	@ 0x1000
  2a:	600b      	str	r3, [r1, #0]
  2c:	4b1c      	ldr	r3, [pc, #112]	@ (a0 <init_SPI1+0xa0>)
  2e:	681a      	ldr	r2, [r3, #0]
  30:	4613      	mov	r3, r2
  32:	681b      	ldr	r3, [r3, #0]
  34:	f423 5370 	bic.w	r3, r3, #15360	@ 0x3c00
  38:	6013      	str	r3, [r2, #0]
  3a:	4b19      	ldr	r3, [pc, #100]	@ (a0 <init_SPI1+0xa0>)
  3c:	681a      	ldr	r2, [r3, #0]
  3e:	4613      	mov	r3, r2
  40:	681b      	ldr	r3, [r3, #0]
  42:	f443 5320 	orr.w	r3, r3, #10240	@ 0x2800
  46:	6013      	str	r3, [r2, #0]
  48:	4b15      	ldr	r3, [pc, #84]	@ (a0 <init_SPI1+0xa0>)
  4a:	681b      	ldr	r3, [r3, #0]
  4c:	f103 0224 	add.w	r2, r3, #36	@ 0x24
  50:	6812      	ldr	r2, [r2, #0]
  52:	3324      	adds	r3, #36	@ 0x24
  54:	4619      	mov	r1, r3
  56:	f022 4370 	bic.w	r3, r2, #4026531840	@ 0xf0000000
  5a:	f423 0370 	bic.w	r3, r3, #15728640	@ 0xf00000
  5e:	600b      	str	r3, [r1, #0]
  60:	4b0f      	ldr	r3, [pc, #60]	@ (a0 <init_SPI1+0xa0>)
  62:	681b      	ldr	r3, [r3, #0]
  64:	f103 0224 	add.w	r2, r3, #36	@ 0x24
  68:	6812      	ldr	r2, [r2, #0]
  6a:	3324      	adds	r3, #36	@ 0x24
  6c:	4619      	mov	r1, r3
  6e:	f042 43a0 	orr.w	r3, r2, #1342177280	@ 0x50000000
  72:	f443 03a0 	orr.w	r3, r3, #5242880	@ 0x500000
  76:	600b      	str	r3, [r1, #0]
  78:	4b0a      	ldr	r3, [pc, #40]	@ (a4 <init_SPI1+0xa4>)
  7a:	681b      	ldr	r3, [r3, #0]
  7c:	461a      	mov	r2, r3
  7e:	f44f 7341 	mov.w	r3, #772	@ 0x304
  82:	6013      	str	r3, [r2, #0]
  84:	4b07      	ldr	r3, [pc, #28]	@ (a4 <init_SPI1+0xa4>)
  86:	681a      	ldr	r2, [r3, #0]
  88:	4613      	mov	r3, r2
  8a:	681b      	ldr	r3, [r3, #0]
  8c:	f043 0340 	orr.w	r3, r3, #64	@ 0x40
  90:	6013      	str	r3, [r2, #0]
  92:	bf00      	nop
  94:	46bd      	mov	sp, r7
  96:	f85d 7b04 	ldr.w	r7, [sp], #4
  9a:	4770      	bx	lr
  9c:	40023800 	.word	0x40023800
  a0:	40020000 	.word	0x40020000
  a4:	40013000 	.word	0x40013000

000000a8 <DrawPixel>:
  a8:	b480      	push	{r7}
  aa:	b085      	sub	sp, #20
  ac:	af00      	add	r7, sp, #0
  ae:	4603      	mov	r3, r0
  b0:	71fb      	strb	r3, [r7, #7]
  b2:	460b      	mov	r3, r1
  b4:	71bb      	strb	r3, [r7, #6]
  b6:	4613      	mov	r3, r2
  b8:	717b      	strb	r3, [r7, #5]
  ba:	232a      	movs	r3, #42	@ 0x2a
  bc:	72fb      	strb	r3, [r7, #11]
  be:	232b      	movs	r3, #43	@ 0x2b
  c0:	733b      	strb	r3, [r7, #12]
  c2:	232c      	movs	r3, #44	@ 0x2c
  c4:	737b      	strb	r3, [r7, #13]
  c6:	2300      	movs	r3, #0
  c8:	73bb      	strb	r3, [r7, #14]
  ca:	797b      	ldrb	r3, [r7, #5]
  cc:	73fb      	strb	r3, [r7, #15]
  ce:	4b4e      	ldr	r3, [pc, #312]	@ (208 <DrawPixel+0x160>)
  d0:	681b      	ldr	r3, [r3, #0]
  d2:	3318      	adds	r3, #24
  d4:	461a      	mov	r2, r3
  d6:	f44f 3380 	mov.w	r3, #65536	@ 0x10000
  da:	6013      	str	r3, [r2, #0]
  dc:	4b4a      	ldr	r3, [pc, #296]	@ (208 <DrawPixel+0x160>)
  de:	681b      	ldr	r3, [r3, #0]
  e0:	3318      	adds	r3, #24
  e2:	461a      	mov	r2, r3
  e4:	f44f 2300 	mov.w	r3, #524288	@ 0x80000
  e8:	6013      	str	r3, [r2, #0]
  ea:	4b48      	ldr	r3, [pc, #288]	@ (20c <DrawPixel+0x164>)
  ec:	681b      	ldr	r3, [r3, #0]
  ee:	330c      	adds	r3, #12
  f0:	7afa      	ldrb	r2, [r7, #11]
  f2:	b2d2      	uxtb	r2, r2
  f4:	701a      	strb	r2, [r3, #0]
  f6:	4b44      	ldr	r3, [pc, #272]	@ (208 <DrawPixel+0x160>)
  f8:	681b      	ldr	r3, [r3, #0]
  fa:	3318      	adds	r3, #24
  fc:	461a      	mov	r2, r3
  fe:	2308      	movs	r3, #8
 100:	6013      	str	r3, [r2, #0]
 102:	79fb      	ldrb	r3, [r7, #7]
 104:	121a      	asrs	r2, r3, #8
 106:	4b41      	ldr	r3, [pc, #260]	@ (20c <DrawPixel+0x164>)
 108:	681b      	ldr	r3, [r3, #0]
 10a:	330c      	adds	r3, #12
 10c:	b2d2      	uxtb	r2, r2
 10e:	701a      	strb	r2, [r3, #0]
 110:	4b3e      	ldr	r3, [pc, #248]	@ (20c <DrawPixel+0x164>)
 112:	681b      	ldr	r3, [r3, #0]
 114:	330c      	adds	r3, #12
 116:	461a      	mov	r2, r3
 118:	79fb      	ldrb	r3, [r7, #7]
 11a:	7013      	strb	r3, [r2, #0]
 11c:	79fb      	ldrb	r3, [r7, #7]
 11e:	121a      	asrs	r2, r3, #8
 120:	4b3a      	ldr	r3, [pc, #232]	@ (20c <DrawPixel+0x164>)
 122:	681b      	ldr	r3, [r3, #0]
 124:	330c      	adds	r3, #12
 126:	b2d2      	uxtb	r2, r2
 128:	701a      	strb	r2, [r3, #0]
 12a:	4b38      	ldr	r3, [pc, #224]	@ (20c <DrawPixel+0x164>)
 12c:	681b      	ldr	r3, [r3, #0]
 12e:	330c      	adds	r3, #12
 130:	461a      	mov	r2, r3
 132:	79fb      	ldrb	r3, [r7, #7]
 134:	7013      	strb	r3, [r2, #0]
 136:	4b35      	ldr	r3, [pc, #212]	@ (20c <DrawPixel+0x164>)
 138:	681b      	ldr	r3, [r3, #0]
 13a:	3308      	adds	r3, #8
 13c:	681b      	ldr	r3, [r3, #0]
 13e:	f003 0380 	and.w	r3, r3, #128	@ 0x80
 142:	2b00      	cmp	r3, #0
 144:	d1f7      	bne.n	136 <DrawPixel+0x8e>
 146:	4b30      	ldr	r3, [pc, #192]	@ (208 <DrawPixel+0x160>)
 148:	681b      	ldr	r3, [r3, #0]
 14a:	3318      	adds	r3, #24
 14c:	461a      	mov	r2, r3
 14e:	f44f 2300 	mov.w	r3, #524288	@ 0x80000
 152:	6013      	str	r3, [r2, #0]
 154:	4b2d      	ldr	r3, [pc, #180]	@ (20c <DrawPixel+0x164>)
 156:	681b      	ldr	r3, [r3, #0]
 158:	330c      	adds	r3, #12
 15a:	7b3a      	ldrb	r2, [r7, #12]
 15c:	b2d2      	uxtb	r2, r2
 15e:	701a      	strb	r2, [r3, #0]
 160:	4b29      	ldr	r3, [pc, #164]	@ (208 <DrawPixel+0x160>)
 162:	681b      	ldr	r3, [r3, #0]
 164:	3318      	adds	r3, #24
 166:	461a      	mov	r2, r3
 168:	2308      	movs	r3, #8
 16a:	6013      	str	r3, [r2, #0]
 16c:	79bb      	ldrb	r3, [r7, #6]
 16e:	121a      	asrs	r2, r3, #8
 170:	4b26      	ldr	r3, [pc, #152]	@ (20c <DrawPixel+0x164>)
 172:	681b      	ldr	r3, [r3, #0]
 174:	330c      	adds	r3, #12
 176:	b2d2      	uxtb	r2, r2
 178:	701a      	strb	r2, [r3, #0]
 17a:	4b24      	ldr	r3, [pc, #144]	@ (20c <DrawPixel+0x164>)
 17c:	681b      	ldr	r3, [r3, #0]
 17e:	330c      	adds	r3, #12
 180:	461a      	mov	r2, r3
 182:	79bb      	ldrb	r3, [r7, #6]
 184:	7013      	strb	r3, [r2, #0]
 186:	79bb      	ldrb	r3, [r7, #6]
 188:	121a      	asrs	r2, r3, #8
 18a:	4b20      	ldr	r3, [pc, #128]	@ (20c <DrawPixel+0x164>)
 18c:	681b      	ldr	r3, [r3, #0]
 18e:	330c      	adds	r3, #12
 190:	b2d2      	uxtb	r2, r2
 192:	701a      	strb	r2, [r3, #0]
 194:	4b1d      	ldr	r3, [pc, #116]	@ (20c <DrawPixel+0x164>)
 196:	681b      	ldr	r3, [r3, #0]
 198:	330c      	adds	r3, #12
 19a:	461a      	mov	r2, r3
 19c:	79bb      	ldrb	r3, [r7, #6]
 19e:	7013      	strb	r3, [r2, #0]
 1a0:	4b1a      	ldr	r3, [pc, #104]	@ (20c <DrawPixel+0x164>)
 1a2:	681b      	ldr	r3, [r3, #0]
 1a4:	3308      	adds	r3, #8
 1a6:	681b      	ldr	r3, [r3, #0]
 1a8:	f003 0380 	and.w	r3, r3, #128	@ 0x80
 1ac:	2b00      	cmp	r3, #0
 1ae:	d1f7      	bne.n	1a0 <DrawPixel+0xf8>
 1b0:	4b15      	ldr	r3, [pc, #84]	@ (208 <DrawPixel+0x160>)
 1b2:	681b      	ldr	r3, [r3, #0]
 1b4:	3318      	adds	r3, #24
 1b6:	461a      	mov	r2, r3
 1b8:	f44f 2300 	mov.w	r3, #524288	@ 0x80000
 1bc:	6013      	str	r3, [r2, #0]
 1be:	4b13      	ldr	r3, [pc, #76]	@ (20c <DrawPixel+0x164>)
 1c0:	681b      	ldr	r3, [r3, #0]
 1c2:	330c      	adds	r3, #12
 1c4:	7b7a      	ldrb	r2, [r7, #13]
 1c6:	b2d2      	uxtb	r2, r2
 1c8:	701a      	strb	r2, [r3, #0]
 1ca:	4b0f      	ldr	r3, [pc, #60]	@ (208 <DrawPixel+0x160>)
 1cc:	681b      	ldr	r3, [r3, #0]
 1ce:	3318      	adds	r3, #24
 1d0:	461a      	mov	r2, r3
 1d2:	2308      	movs	r3, #8
 1d4:	6013      	str	r3, [r2, #0]
 1d6:	4b0d      	ldr	r3, [pc, #52]	@ (20c <DrawPixel+0x164>)
 1d8:	681b      	ldr	r3, [r3, #0]
 1da:	330c      	adds	r3, #12
 1dc:	7bba      	ldrb	r2, [r7, #14]
 1de:	b2d2      	uxtb	r2, r2
 1e0:	701a      	strb	r2, [r3, #0]
 1e2:	4b0a      	ldr	r3, [pc, #40]	@ (20c <DrawPixel+0x164>)
 1e4:	681b      	ldr	r3, [r3, #0]
 1e6:	330c      	adds	r3, #12
 1e8:	7bfa      	ldrb	r2, [r7, #15]
 1ea:	b2d2      	uxtb	r2, r2
 1ec:	701a      	strb	r2, [r3, #0]
 1ee:	4b06      	ldr	r3, [pc, #24]	@ (208 <DrawPixel+0x160>)
 1f0:	681b      	ldr	r3, [r3, #0]
 1f2:	3318      	adds	r3, #24
 1f4:	461a      	mov	r2, r3
 1f6:	2301      	movs	r3, #1
 1f8:	6013      	str	r3, [r2, #0]
 1fa:	bf00      	nop
 1fc:	3714      	adds	r7, #20
 1fe:	46bd      	mov	sp, r7
 200:	f85d 7b04 	ldr.w	r7, [sp], #4
 204:	4770      	bx	lr
 206:	bf00      	nop
 208:	40020000 	.word	0x40020000
 20c:	40013000 	.word	0x40013000

00000210 <main>:
 210:	b580      	push	{r7, lr}
 212:	af00      	add	r7, sp, #0
 214:	f7ff fffe 	bl	0 <init_SPI1>
 218:	22ff      	movs	r2, #255	@ 0xff
 21a:	210a      	movs	r1, #10
 21c:	200a      	movs	r0, #10
 21e:	f7ff fffe 	bl	a8 <DrawPixel>
 222:	22ff      	movs	r2, #255	@ 0xff
 224:	210a      	movs	r1, #10
 226:	200b      	movs	r0, #11
 228:	f7ff fffe 	bl	a8 <DrawPixel>
 22c:	22ff      	movs	r2, #255	@ 0xff
 22e:	210b      	movs	r1, #11
 230:	200a      	movs	r0, #10
 232:	f7ff fffe 	bl	a8 <DrawPixel>
 236:	22ff      	movs	r2, #255	@ 0xff
 238:	210b      	movs	r1, #11
 23a:	200b      	movs	r0, #11
 23c:	f7ff fffe 	bl	a8 <DrawPixel>
 240:	bf00      	nop
 242:	e7fd      	b.n	240 <main+0x30>
