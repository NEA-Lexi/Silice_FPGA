
code.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00010137          	lui	sp,0x10
   4:	00000097          	auipc	ra,0x0
   8:	018080e7          	jalr	24(ra) # 1c <main>
   c:	00000317          	auipc	t1,0x0
  10:	00830067          	jr	8(t1) # 14 <exit>

00000014 <exit>:
  14:	00000000          	.word	0x00000000
  18:	00008067          	ret

0000001c <main>:
  1c:	000007b7          	lui	a5,0x0
  20:	fe010113          	addi	sp,sp,-32 # ffe0 <f_putchar+0xf550>
  24:	00001737          	lui	a4,0x1
  28:	45078793          	addi	a5,a5,1104 # 450 <display_putchar>
  2c:	00112e23          	sw	ra,28(sp)
  30:	a8f72823          	sw	a5,-1392(a4) # a90 <f_putchar>
  34:	00812c23          	sw	s0,24(sp)
  38:	01312623          	sw	s3,12(sp)
  3c:	01512223          	sw	s5,4(sp)
  40:	00912a23          	sw	s1,20(sp)
  44:	01212823          	sw	s2,16(sp)
  48:	01412423          	sw	s4,8(sp)
  4c:	00000097          	auipc	ra,0x0
  50:	2b0080e7          	jalr	688(ra) # 2fc <oled_init>
  54:	00000097          	auipc	ra,0x0
  58:	2b4080e7          	jalr	692(ra) # 308 <oled_fullscreen>
  5c:	00000513          	li	a0,0
  60:	00000097          	auipc	ra,0x0
  64:	340080e7          	jalr	832(ra) # 3a0 <oled_clear>
  68:	00000593          	li	a1,0
  6c:	00000513          	li	a0,0
  70:	00000097          	auipc	ra,0x0
  74:	3b8080e7          	jalr	952(ra) # 428 <display_set_cursor>
  78:	00000593          	li	a1,0
  7c:	0ff00513          	li	a0,255
  80:	00000097          	auipc	ra,0x0
  84:	3bc080e7          	jalr	956(ra) # 43c <display_set_front_back_color>
  88:	00000413          	li	s0,0
  8c:	000049b7          	lui	s3,0x4
  90:	08000a93          	li	s5,128
  94:	00040493          	mv	s1,s0
  98:	00040a13          	mv	s4,s0
  9c:	01340933          	add	s2,s0,s3
  a0:	00000097          	auipc	ra,0x0
  a4:	37c080e7          	jalr	892(ra) # 41c <display_framebuffer>
  a8:	00950533          	add	a0,a0,s1
  ac:	01450023          	sb	s4,0(a0)
  b0:	08048493          	addi	s1,s1,128
  b4:	ff2496e3          	bne	s1,s2,a0 <main+0x84>
  b8:	00140413          	addi	s0,s0,1
  bc:	fd541ce3          	bne	s0,s5,94 <main+0x78>
  c0:	000017b7          	lui	a5,0x1
  c4:	00000a93          	li	s5,0
  c8:	00000413          	li	s0,0
  cc:	00300493          	li	s1,3
  d0:	88078a13          	addi	s4,a5,-1920 # 880 <OLED+0x4>
  d4:	04000913          	li	s2,64
  d8:	06d00993          	li	s3,109
  dc:	0080006f          	j	e4 <main+0xc8>
  e0:	fff00a93          	li	s5,-1
  e4:	00040513          	mv	a0,s0
  e8:	000a8593          	mv	a1,s5
  ec:	00000097          	auipc	ra,0x0
  f0:	33c080e7          	jalr	828(ra) # 428 <display_set_cursor>
  f4:	000a0513          	mv	a0,s4
  f8:	00940433          	add	s0,s0,s1
  fc:	00000097          	auipc	ra,0x0
 100:	604080e7          	jalr	1540(ra) # 700 <printf>
 104:	00895c63          	bge	s2,s0,11c <main+0x100>
 108:	409004b3          	neg	s1,s1
 10c:	04000413          	li	s0,64
 110:	001a8a93          	addi	s5,s5,1
 114:	fd3a98e3          	bne	s5,s3,e4 <main+0xc8>
 118:	fc9ff06f          	j	e0 <main+0xc4>
 11c:	fe045ae3          	bgez	s0,110 <main+0xf4>
 120:	409004b3          	neg	s1,s1
 124:	00000413          	li	s0,0
 128:	fe9ff06f          	j	110 <main+0xf4>

0000012c <__divsi3>:
 12c:	06054063          	bltz	a0,18c <__umodsi3+0x10>
 130:	0605c663          	bltz	a1,19c <__umodsi3+0x20>

00000134 <__udivsi3>:
 134:	00058613          	mv	a2,a1
 138:	00050593          	mv	a1,a0
 13c:	fff00513          	li	a0,-1
 140:	02060c63          	beqz	a2,178 <__udivsi3+0x44>
 144:	00100693          	li	a3,1
 148:	00b67a63          	bgeu	a2,a1,15c <__udivsi3+0x28>
 14c:	00c05863          	blez	a2,15c <__udivsi3+0x28>
 150:	00161613          	slli	a2,a2,0x1
 154:	00169693          	slli	a3,a3,0x1
 158:	feb66ae3          	bltu	a2,a1,14c <__udivsi3+0x18>
 15c:	00000513          	li	a0,0
 160:	00c5e663          	bltu	a1,a2,16c <__udivsi3+0x38>
 164:	40c585b3          	sub	a1,a1,a2
 168:	00d56533          	or	a0,a0,a3
 16c:	0016d693          	srli	a3,a3,0x1
 170:	00165613          	srli	a2,a2,0x1
 174:	fe0696e3          	bnez	a3,160 <__udivsi3+0x2c>
 178:	00008067          	ret

0000017c <__umodsi3>:
 17c:	00008293          	mv	t0,ra
 180:	fb5ff0ef          	jal	134 <__udivsi3>
 184:	00058513          	mv	a0,a1
 188:	00028067          	jr	t0
 18c:	40a00533          	neg	a0,a0
 190:	0005d863          	bgez	a1,1a0 <__umodsi3+0x24>
 194:	40b005b3          	neg	a1,a1
 198:	f95ff06f          	j	12c <__divsi3>
 19c:	40b005b3          	neg	a1,a1
 1a0:	00008293          	mv	t0,ra
 1a4:	f89ff0ef          	jal	12c <__divsi3>
 1a8:	40a00533          	neg	a0,a0
 1ac:	00028067          	jr	t0

000001b0 <__modsi3>:
 1b0:	00008293          	mv	t0,ra
 1b4:	0005ca63          	bltz	a1,1c8 <__modsi3+0x18>
 1b8:	00054c63          	bltz	a0,1d0 <__modsi3+0x20>
 1bc:	f79ff0ef          	jal	134 <__udivsi3>
 1c0:	00058513          	mv	a0,a1
 1c4:	00028067          	jr	t0
 1c8:	40b005b3          	neg	a1,a1
 1cc:	fe0558e3          	bgez	a0,1bc <__modsi3+0xc>
 1d0:	40a00533          	neg	a0,a0
 1d4:	f61ff0ef          	jal	134 <__udivsi3>
 1d8:	40b00533          	neg	a0,a1
 1dc:	00028067          	jr	t0

000001e0 <oled_wait>:
 1e0:	00000013          	nop
 1e4:	00000013          	nop
 1e8:	00000013          	nop
 1ec:	00000013          	nop
 1f0:	00000013          	nop
 1f4:	00000013          	nop
 1f8:	00000013          	nop
 1fc:	00008067          	ret

00000200 <oled_init_mode>:
 200:	000017b7          	lui	a5,0x1
 204:	8787a703          	lw	a4,-1928(a5) # 878 <OLED_RST>
 208:	fe010113          	addi	sp,sp,-32
 20c:	00112e23          	sw	ra,28(sp)
 210:	00812c23          	sw	s0,24(sp)
 214:	00072023          	sw	zero,0(a4)
 218:	00040737          	lui	a4,0x40
 21c:	00000013          	nop
 220:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 224:	fe071ce3          	bnez	a4,21c <oled_init_mode+0x1c>
 228:	8787a703          	lw	a4,-1928(a5)
 22c:	00100693          	li	a3,1
 230:	00d72023          	sw	a3,0(a4)
 234:	00040737          	lui	a4,0x40
 238:	00000013          	nop
 23c:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 240:	fe071ce3          	bnez	a4,238 <oled_init_mode+0x38>
 244:	8787a783          	lw	a5,-1928(a5)
 248:	0007a023          	sw	zero,0(a5)
 24c:	000407b7          	lui	a5,0x40
 250:	00000013          	nop
 254:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 258:	fe079ce3          	bnez	a5,250 <oled_init_mode+0x50>
 25c:	00001737          	lui	a4,0x1
 260:	87c72783          	lw	a5,-1924(a4) # 87c <OLED>
 264:	2af00693          	li	a3,687
 268:	00d7a023          	sw	a3,0(a5)
 26c:	000407b7          	lui	a5,0x40
 270:	00000013          	nop
 274:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 278:	fe079ce3          	bnez	a5,270 <oled_init_mode+0x70>
 27c:	87c72403          	lw	s0,-1924(a4)
 280:	2a000793          	li	a5,672
 284:	00a12623          	sw	a0,12(sp)
 288:	00f42023          	sw	a5,0(s0)
 28c:	00000097          	auipc	ra,0x0
 290:	f54080e7          	jalr	-172(ra) # 1e0 <oled_wait>
 294:	00c12503          	lw	a0,12(sp)
 298:	4a000793          	li	a5,1184
 29c:	00050463          	beqz	a0,2a4 <oled_init_mode+0xa4>
 2a0:	42000793          	li	a5,1056
 2a4:	00f42023          	sw	a5,0(s0)
 2a8:	00000097          	auipc	ra,0x0
 2ac:	f38080e7          	jalr	-200(ra) # 1e0 <oled_wait>
 2b0:	2fd00793          	li	a5,765
 2b4:	00f42023          	sw	a5,0(s0)
 2b8:	00000097          	auipc	ra,0x0
 2bc:	f28080e7          	jalr	-216(ra) # 1e0 <oled_wait>
 2c0:	4b100793          	li	a5,1201
 2c4:	00f42023          	sw	a5,0(s0)
 2c8:	00000097          	auipc	ra,0x0
 2cc:	f18080e7          	jalr	-232(ra) # 1e0 <oled_wait>
 2d0:	2a200793          	li	a5,674
 2d4:	00f42023          	sw	a5,0(s0)
 2d8:	00000097          	auipc	ra,0x0
 2dc:	f08080e7          	jalr	-248(ra) # 1e0 <oled_wait>
 2e0:	40000793          	li	a5,1024
 2e4:	00f42023          	sw	a5,0(s0)
 2e8:	01812403          	lw	s0,24(sp)
 2ec:	01c12083          	lw	ra,28(sp)
 2f0:	02010113          	addi	sp,sp,32
 2f4:	00000317          	auipc	t1,0x0
 2f8:	eec30067          	jr	-276(t1) # 1e0 <oled_wait>

000002fc <oled_init>:
 2fc:	00000513          	li	a0,0
 300:	00000317          	auipc	t1,0x0
 304:	f0030067          	jr	-256(t1) # 200 <oled_init_mode>

00000308 <oled_fullscreen>:
 308:	ff010113          	addi	sp,sp,-16
 30c:	000017b7          	lui	a5,0x1
 310:	00812423          	sw	s0,8(sp)
 314:	87c7a403          	lw	s0,-1924(a5) # 87c <OLED>
 318:	00112623          	sw	ra,12(sp)
 31c:	00912223          	sw	s1,4(sp)
 320:	01212023          	sw	s2,0(sp)
 324:	21500793          	li	a5,533
 328:	00f42023          	sw	a5,0(s0)
 32c:	40000913          	li	s2,1024
 330:	00000097          	auipc	ra,0x0
 334:	eb0080e7          	jalr	-336(ra) # 1e0 <oled_wait>
 338:	47f00493          	li	s1,1151
 33c:	01242023          	sw	s2,0(s0)
 340:	00000097          	auipc	ra,0x0
 344:	ea0080e7          	jalr	-352(ra) # 1e0 <oled_wait>
 348:	00942023          	sw	s1,0(s0)
 34c:	00000097          	auipc	ra,0x0
 350:	e94080e7          	jalr	-364(ra) # 1e0 <oled_wait>
 354:	27500793          	li	a5,629
 358:	00f42023          	sw	a5,0(s0)
 35c:	00000097          	auipc	ra,0x0
 360:	e84080e7          	jalr	-380(ra) # 1e0 <oled_wait>
 364:	01242023          	sw	s2,0(s0)
 368:	00000097          	auipc	ra,0x0
 36c:	e78080e7          	jalr	-392(ra) # 1e0 <oled_wait>
 370:	00942023          	sw	s1,0(s0)
 374:	00000097          	auipc	ra,0x0
 378:	e6c080e7          	jalr	-404(ra) # 1e0 <oled_wait>
 37c:	25c00793          	li	a5,604
 380:	00f42023          	sw	a5,0(s0)
 384:	00812403          	lw	s0,8(sp)
 388:	00c12083          	lw	ra,12(sp)
 38c:	00412483          	lw	s1,4(sp)
 390:	00012903          	lw	s2,0(sp)
 394:	01010113          	addi	sp,sp,16
 398:	00000317          	auipc	t1,0x0
 39c:	e4830067          	jr	-440(t1) # 1e0 <oled_wait>

000003a0 <oled_clear>:
 3a0:	fe010113          	addi	sp,sp,-32
 3a4:	000017b7          	lui	a5,0x1
 3a8:	01312623          	sw	s3,12(sp)
 3ac:	87c7a983          	lw	s3,-1924(a5) # 87c <OLED>
 3b0:	00812c23          	sw	s0,24(sp)
 3b4:	01212823          	sw	s2,16(sp)
 3b8:	00112e23          	sw	ra,28(sp)
 3bc:	00912a23          	sw	s1,20(sp)
 3c0:	08000913          	li	s2,128
 3c4:	40056413          	ori	s0,a0,1024
 3c8:	08000493          	li	s1,128
 3cc:	0089a023          	sw	s0,0(s3) # 4000 <f_putchar+0x3570>
 3d0:	00000097          	auipc	ra,0x0
 3d4:	e10080e7          	jalr	-496(ra) # 1e0 <oled_wait>
 3d8:	0089a023          	sw	s0,0(s3)
 3dc:	00000097          	auipc	ra,0x0
 3e0:	e04080e7          	jalr	-508(ra) # 1e0 <oled_wait>
 3e4:	fff48493          	addi	s1,s1,-1
 3e8:	0089a023          	sw	s0,0(s3)
 3ec:	00000097          	auipc	ra,0x0
 3f0:	df4080e7          	jalr	-524(ra) # 1e0 <oled_wait>
 3f4:	fc049ce3          	bnez	s1,3cc <oled_clear+0x2c>
 3f8:	fff90913          	addi	s2,s2,-1
 3fc:	fc0916e3          	bnez	s2,3c8 <oled_clear+0x28>
 400:	01c12083          	lw	ra,28(sp)
 404:	01812403          	lw	s0,24(sp)
 408:	01412483          	lw	s1,20(sp)
 40c:	01012903          	lw	s2,16(sp)
 410:	00c12983          	lw	s3,12(sp)
 414:	02010113          	addi	sp,sp,32
 418:	00008067          	ret

0000041c <display_framebuffer>:
 41c:	000017b7          	lui	a5,0x1
 420:	8747a503          	lw	a0,-1932(a5) # 874 <DISPLAY>
 424:	00008067          	ret

00000428 <display_set_cursor>:
 428:	000017b7          	lui	a5,0x1
 42c:	a8a7a623          	sw	a0,-1396(a5) # a8c <cursor_x>
 430:	000017b7          	lui	a5,0x1
 434:	a8b7a423          	sw	a1,-1400(a5) # a88 <cursor_y>
 438:	00008067          	ret

0000043c <display_set_front_back_color>:
 43c:	000017b7          	lui	a5,0x1
 440:	a8a782a3          	sb	a0,-1403(a5) # a85 <front_color>
 444:	000017b7          	lui	a5,0x1
 448:	a8b78223          	sb	a1,-1404(a5) # a84 <back_color>
 44c:	00008067          	ret

00000450 <display_putchar>:
 450:	00a00793          	li	a5,10
 454:	00001737          	lui	a4,0x1
 458:	02f51663          	bne	a0,a5,484 <display_putchar+0x34>
 45c:	a8072623          	sw	zero,-1396(a4) # a8c <cursor_x>
 460:	00001737          	lui	a4,0x1
 464:	a8872783          	lw	a5,-1400(a4) # a88 <cursor_y>
 468:	00878793          	addi	a5,a5,8
 46c:	a8f72423          	sw	a5,-1400(a4)
 470:	07f00713          	li	a4,127
 474:	00f75663          	bge	a4,a5,480 <display_putchar+0x30>
 478:	000017b7          	lui	a5,0x1
 47c:	a807a423          	sw	zero,-1400(a5) # a88 <cursor_y>
 480:	00008067          	ret
 484:	ff010113          	addi	sp,sp,-16
 488:	00812623          	sw	s0,12(sp)
 48c:	01f00793          	li	a5,31
 490:	0ca7d263          	bge	a5,a0,554 <display_putchar+0x104>
 494:	00001e37          	lui	t3,0x1
 498:	a88e2783          	lw	a5,-1400(t3) # a88 <cursor_y>
 49c:	07800693          	li	a3,120
 4a0:	00800593          	li	a1,8
 4a4:	00f6d663          	bge	a3,a5,4b0 <display_putchar+0x60>
 4a8:	08000593          	li	a1,128
 4ac:	40f585b3          	sub	a1,a1,a5
 4b0:	a8c72783          	lw	a5,-1396(a4)
 4b4:	07b00693          	li	a3,123
 4b8:	00500813          	li	a6,5
 4bc:	00f6d663          	bge	a3,a5,4c8 <display_putchar+0x78>
 4c0:	08000813          	li	a6,128
 4c4:	40f80833          	sub	a6,a6,a5
 4c8:	000017b7          	lui	a5,0x1
 4cc:	8747a283          	lw	t0,-1932(a5) # 874 <DISPLAY>
 4d0:	000016b7          	lui	a3,0x1
 4d4:	00251793          	slli	a5,a0,0x2
 4d8:	8a468693          	addi	a3,a3,-1884 # 8a4 <font>
 4dc:	00a787b3          	add	a5,a5,a0
 4e0:	00d78533          	add	a0,a5,a3
 4e4:	00100f93          	li	t6,1
 4e8:	00000693          	li	a3,0
 4ec:	000013b7          	lui	t2,0x1
 4f0:	00001437          	lui	s0,0x1
 4f4:	06b6d063          	bge	a3,a1,554 <display_putchar+0x104>
 4f8:	00df9f33          	sll	t5,t6,a3
 4fc:	00050893          	mv	a7,a0
 500:	00000613          	li	a2,0
 504:	03c0006f          	j	540 <display_putchar+0xf0>
 508:	f608c783          	lbu	a5,-160(a7)
 50c:	01e7f7b3          	and	a5,a5,t5
 510:	02078e63          	beqz	a5,54c <display_putchar+0xfc>
 514:	a8544e83          	lbu	t4,-1403(s0) # a85 <front_color>
 518:	a8c72783          	lw	a5,-1396(a4)
 51c:	a88e2303          	lw	t1,-1400(t3)
 520:	00188893          	addi	a7,a7,1
 524:	00f607b3          	add	a5,a2,a5
 528:	00779793          	slli	a5,a5,0x7
 52c:	00668333          	add	t1,a3,t1
 530:	006787b3          	add	a5,a5,t1
 534:	00f287b3          	add	a5,t0,a5
 538:	01d78023          	sb	t4,0(a5)
 53c:	00160613          	addi	a2,a2,1
 540:	fd0644e3          	blt	a2,a6,508 <display_putchar+0xb8>
 544:	00168693          	addi	a3,a3,1
 548:	fadff06f          	j	4f4 <display_putchar+0xa4>
 54c:	a843ce83          	lbu	t4,-1404(t2) # a84 <back_color>
 550:	fc9ff06f          	j	518 <display_putchar+0xc8>
 554:	a8c72783          	lw	a5,-1396(a4)
 558:	07f00693          	li	a3,127
 55c:	00578793          	addi	a5,a5,5
 560:	00f6c663          	blt	a3,a5,56c <display_putchar+0x11c>
 564:	a8f72623          	sw	a5,-1396(a4)
 568:	0240006f          	j	58c <display_putchar+0x13c>
 56c:	a8072623          	sw	zero,-1396(a4)
 570:	00001737          	lui	a4,0x1
 574:	a8872783          	lw	a5,-1400(a4) # a88 <cursor_y>
 578:	00878793          	addi	a5,a5,8
 57c:	a8f72423          	sw	a5,-1400(a4)
 580:	00f6d663          	bge	a3,a5,58c <display_putchar+0x13c>
 584:	000017b7          	lui	a5,0x1
 588:	a807a423          	sw	zero,-1400(a5) # a88 <cursor_y>
 58c:	00c12403          	lw	s0,12(sp)
 590:	01010113          	addi	sp,sp,16
 594:	00008067          	ret

00000598 <print_string>:
 598:	ff010113          	addi	sp,sp,-16
 59c:	00812423          	sw	s0,8(sp)
 5a0:	00912223          	sw	s1,4(sp)
 5a4:	00112623          	sw	ra,12(sp)
 5a8:	00050413          	mv	s0,a0
 5ac:	000014b7          	lui	s1,0x1
 5b0:	00044503          	lbu	a0,0(s0)
 5b4:	00051c63          	bnez	a0,5cc <print_string+0x34>
 5b8:	00c12083          	lw	ra,12(sp)
 5bc:	00812403          	lw	s0,8(sp)
 5c0:	00412483          	lw	s1,4(sp)
 5c4:	01010113          	addi	sp,sp,16
 5c8:	00008067          	ret
 5cc:	a904a783          	lw	a5,-1392(s1) # a90 <f_putchar>
 5d0:	00140413          	addi	s0,s0,1
 5d4:	000780e7          	jalr	a5
 5d8:	fd9ff06f          	j	5b0 <print_string+0x18>

000005dc <print_dec>:
 5dc:	ef010113          	addi	sp,sp,-272
 5e0:	10812423          	sw	s0,264(sp)
 5e4:	10912223          	sw	s1,260(sp)
 5e8:	10112623          	sw	ra,268(sp)
 5ec:	11212023          	sw	s2,256(sp)
 5f0:	00050413          	mv	s0,a0
 5f4:	000014b7          	lui	s1,0x1
 5f8:	08045063          	bgez	s0,678 <print_dec+0x9c>
 5fc:	a904a783          	lw	a5,-1392(s1) # a90 <f_putchar>
 600:	02d00513          	li	a0,45
 604:	40800433          	neg	s0,s0
 608:	000780e7          	jalr	a5
 60c:	fedff06f          	j	5f8 <print_dec+0x1c>
 610:	00040513          	mv	a0,s0
 614:	00a00593          	li	a1,10
 618:	00000097          	auipc	ra,0x0
 61c:	b14080e7          	jalr	-1260(ra) # 12c <__divsi3>
 620:	00251793          	slli	a5,a0,0x2
 624:	00f507b3          	add	a5,a0,a5
 628:	00179793          	slli	a5,a5,0x1
 62c:	40f40433          	sub	s0,s0,a5
 630:	00148493          	addi	s1,s1,1
 634:	fe848fa3          	sb	s0,-1(s1)
 638:	00050413          	mv	s0,a0
 63c:	fc041ae3          	bnez	s0,610 <print_dec+0x34>
 640:	fd2488e3          	beq	s1,s2,610 <print_dec+0x34>
 644:	00001437          	lui	s0,0x1
 648:	fff4c503          	lbu	a0,-1(s1)
 64c:	a9042783          	lw	a5,-1392(s0) # a90 <f_putchar>
 650:	fff48493          	addi	s1,s1,-1
 654:	03050513          	addi	a0,a0,48
 658:	000780e7          	jalr	a5
 65c:	ff2496e3          	bne	s1,s2,648 <print_dec+0x6c>
 660:	10c12083          	lw	ra,268(sp)
 664:	10812403          	lw	s0,264(sp)
 668:	10412483          	lw	s1,260(sp)
 66c:	10012903          	lw	s2,256(sp)
 670:	11010113          	addi	sp,sp,272
 674:	00008067          	ret
 678:	00010493          	mv	s1,sp
 67c:	00010913          	mv	s2,sp
 680:	fbdff06f          	j	63c <print_dec+0x60>

00000684 <print_hex_digits>:
 684:	fe010113          	addi	sp,sp,-32
 688:	00812c23          	sw	s0,24(sp)
 68c:	00912a23          	sw	s1,20(sp)
 690:	fff58413          	addi	s0,a1,-1
 694:	000014b7          	lui	s1,0x1
 698:	01212823          	sw	s2,16(sp)
 69c:	01312623          	sw	s3,12(sp)
 6a0:	00112e23          	sw	ra,28(sp)
 6a4:	00050993          	mv	s3,a0
 6a8:	00241413          	slli	s0,s0,0x2
 6ac:	89048493          	addi	s1,s1,-1904 # 890 <OLED+0x14>
 6b0:	00001937          	lui	s2,0x1
 6b4:	02045063          	bgez	s0,6d4 <print_hex_digits+0x50>
 6b8:	01c12083          	lw	ra,28(sp)
 6bc:	01812403          	lw	s0,24(sp)
 6c0:	01412483          	lw	s1,20(sp)
 6c4:	01012903          	lw	s2,16(sp)
 6c8:	00c12983          	lw	s3,12(sp)
 6cc:	02010113          	addi	sp,sp,32
 6d0:	00008067          	ret
 6d4:	0089d7b3          	srl	a5,s3,s0
 6d8:	00f7f793          	andi	a5,a5,15
 6dc:	00f487b3          	add	a5,s1,a5
 6e0:	a9092703          	lw	a4,-1392(s2) # a90 <f_putchar>
 6e4:	0007c503          	lbu	a0,0(a5)
 6e8:	ffc40413          	addi	s0,s0,-4
 6ec:	000700e7          	jalr	a4
 6f0:	fc5ff06f          	j	6b4 <print_hex_digits+0x30>

000006f4 <print_hex>:
 6f4:	00800593          	li	a1,8
 6f8:	00000317          	auipc	t1,0x0
 6fc:	f8c30067          	jr	-116(t1) # 684 <print_hex_digits>

00000700 <printf>:
 700:	fb010113          	addi	sp,sp,-80
 704:	04f12223          	sw	a5,68(sp)
 708:	03410793          	addi	a5,sp,52
 70c:	02812423          	sw	s0,40(sp)
 710:	02912223          	sw	s1,36(sp)
 714:	03212023          	sw	s2,32(sp)
 718:	01312e23          	sw	s3,28(sp)
 71c:	01412c23          	sw	s4,24(sp)
 720:	01512a23          	sw	s5,20(sp)
 724:	02112623          	sw	ra,44(sp)
 728:	01612823          	sw	s6,16(sp)
 72c:	00050413          	mv	s0,a0
 730:	02b12a23          	sw	a1,52(sp)
 734:	02c12c23          	sw	a2,56(sp)
 738:	02d12e23          	sw	a3,60(sp)
 73c:	04e12023          	sw	a4,64(sp)
 740:	05012423          	sw	a6,72(sp)
 744:	05112623          	sw	a7,76(sp)
 748:	00f12623          	sw	a5,12(sp)
 74c:	02500913          	li	s2,37
 750:	000019b7          	lui	s3,0x1
 754:	06400493          	li	s1,100
 758:	07300a13          	li	s4,115
 75c:	06200a93          	li	s5,98
 760:	00044503          	lbu	a0,0(s0)
 764:	02051663          	bnez	a0,790 <printf+0x90>
 768:	02c12083          	lw	ra,44(sp)
 76c:	02812403          	lw	s0,40(sp)
 770:	02412483          	lw	s1,36(sp)
 774:	02012903          	lw	s2,32(sp)
 778:	01c12983          	lw	s3,28(sp)
 77c:	01812a03          	lw	s4,24(sp)
 780:	01412a83          	lw	s5,20(sp)
 784:	01012b03          	lw	s6,16(sp)
 788:	05010113          	addi	sp,sp,80
 78c:	00008067          	ret
 790:	0d251c63          	bne	a0,s2,868 <printf+0x168>
 794:	00144503          	lbu	a0,1(s0)
 798:	00140b13          	addi	s6,s0,1
 79c:	08950863          	beq	a0,s1,82c <printf+0x12c>
 7a0:	02a4e063          	bltu	s1,a0,7c0 <printf+0xc0>
 7a4:	07550463          	beq	a0,s5,80c <printf+0x10c>
 7a8:	06300793          	li	a5,99
 7ac:	08f50e63          	beq	a0,a5,848 <printf+0x148>
 7b0:	000017b7          	lui	a5,0x1
 7b4:	a907a783          	lw	a5,-1392(a5) # a90 <f_putchar>
 7b8:	000780e7          	jalr	a5
 7bc:	0440006f          	j	800 <printf+0x100>
 7c0:	03450463          	beq	a0,s4,7e8 <printf+0xe8>
 7c4:	07800793          	li	a5,120
 7c8:	fef514e3          	bne	a0,a5,7b0 <printf+0xb0>
 7cc:	00c12783          	lw	a5,12(sp)
 7d0:	0007a503          	lw	a0,0(a5)
 7d4:	00478713          	addi	a4,a5,4
 7d8:	00e12623          	sw	a4,12(sp)
 7dc:	00000097          	auipc	ra,0x0
 7e0:	f18080e7          	jalr	-232(ra) # 6f4 <print_hex>
 7e4:	01c0006f          	j	800 <printf+0x100>
 7e8:	00c12783          	lw	a5,12(sp)
 7ec:	0007a503          	lw	a0,0(a5)
 7f0:	00478713          	addi	a4,a5,4
 7f4:	00e12623          	sw	a4,12(sp)
 7f8:	00000097          	auipc	ra,0x0
 7fc:	da0080e7          	jalr	-608(ra) # 598 <print_string>
 800:	000b0413          	mv	s0,s6
 804:	00140413          	addi	s0,s0,1
 808:	f59ff06f          	j	760 <printf+0x60>
 80c:	00c12783          	lw	a5,12(sp)
 810:	00200593          	li	a1,2
 814:	0007a503          	lw	a0,0(a5)
 818:	00478713          	addi	a4,a5,4
 81c:	00e12623          	sw	a4,12(sp)
 820:	00000097          	auipc	ra,0x0
 824:	e64080e7          	jalr	-412(ra) # 684 <print_hex_digits>
 828:	fd9ff06f          	j	800 <printf+0x100>
 82c:	00c12783          	lw	a5,12(sp)
 830:	0007a503          	lw	a0,0(a5)
 834:	00478713          	addi	a4,a5,4
 838:	00e12623          	sw	a4,12(sp)
 83c:	00000097          	auipc	ra,0x0
 840:	da0080e7          	jalr	-608(ra) # 5dc <print_dec>
 844:	fbdff06f          	j	800 <printf+0x100>
 848:	000017b7          	lui	a5,0x1
 84c:	a907a703          	lw	a4,-1392(a5) # a90 <f_putchar>
 850:	00c12783          	lw	a5,12(sp)
 854:	0007a503          	lw	a0,0(a5)
 858:	00478693          	addi	a3,a5,4
 85c:	00d12623          	sw	a3,12(sp)
 860:	000700e7          	jalr	a4
 864:	f9dff06f          	j	800 <printf+0x100>
 868:	a909a783          	lw	a5,-1392(s3) # a90 <f_putchar>
 86c:	000780e7          	jalr	a5
 870:	f95ff06f          	j	804 <printf+0x104>

00000874 <DISPLAY>:
 874:	00014000                                .@..

00000878 <OLED_RST>:
 878:	00010010                                ....

0000087c <OLED>:
 87c:	00010008 6c6c6548 6f77206f 21646c72     ....Hello world!
 88c:	00000000 33323130 37363534 42413938     ....0123456789AB
 89c:	46454443 00000000                       CDEF....

000008a4 <font>:
 8a4:	00000000 00002f00 00030000 14000003     ...../..........
 8b4:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
 8c4:	03003415 00000000 0000211e 001e2100     .4.......!...!..
 8d4:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
 8e4:	00080800 00200000 20000000 02040810     ...... .... ....
 8f4:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
 904:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
 914:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
 924:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
 934:	00141400 0a110000 01000004 0007052d     ............-...
 944:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
 954:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
 964:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
 974:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
 984:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
 994:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
 9a4:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
 9b4:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
 9c4:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
 9d4:	003f2102 01020000 20000201 00000020     .!?........  ...
 9e4:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
 9f4:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
 a04:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
 a14:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
 a24:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
 a34:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
 a44:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
 a54:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
 a64:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
 a74:	043f2100 02010000 00000102 00000000     .!?.............

00000a84 <back_color>:
	...

00000a85 <front_color>:
 a85:	                                         ...

00000a88 <cursor_y>:
 a88:	00000000                                ....

00000a8c <cursor_x>:
 a8c:	00000000                                ....

00000a90 <f_putchar>:
 a90:	00000000                                ....
