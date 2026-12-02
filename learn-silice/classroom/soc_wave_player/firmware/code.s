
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
      1c:	000017b7          	lui	a5,0x1
      20:	fe010113          	addi	sp,sp,-32 # ffe0 <_files+0x72ac>
      24:	00005737          	lui	a4,0x5
      28:	1c478793          	addi	a5,a5,452 # 11c4 <display_putchar>
      2c:	00112e23          	sw	ra,28(sp)
      30:	8af72823          	sw	a5,-1872(a4) # 48b0 <f_putchar>
      34:	00812c23          	sw	s0,24(sp)
      38:	01212823          	sw	s2,16(sp)
      3c:	00912a23          	sw	s1,20(sp)
      40:	01312623          	sw	s3,12(sp)
      44:	01412423          	sw	s4,8(sp)
      48:	01512223          	sw	s5,4(sp)
      4c:	01612023          	sw	s6,0(sp)
      50:	00001097          	auipc	ra,0x1
      54:	07c080e7          	jalr	124(ra) # 10cc <oled_init>
      58:	00001097          	auipc	ra,0x1
      5c:	080080e7          	jalr	128(ra) # 10d8 <oled_fullscreen>
      60:	00001097          	auipc	ra,0x1
      64:	130080e7          	jalr	304(ra) # 1190 <display_framebuffer>
      68:	00004637          	lui	a2,0x4
      6c:	00000593          	li	a1,0
      70:	00001097          	auipc	ra,0x1
      74:	ea0080e7          	jalr	-352(ra) # f10 <memset>
      78:	00001097          	auipc	ra,0x1
      7c:	278080e7          	jalr	632(ra) # 12f0 <display_refresh>
      80:	00000593          	li	a1,0
      84:	00000513          	li	a0,0
      88:	00001097          	auipc	ra,0x1
      8c:	114080e7          	jalr	276(ra) # 119c <display_set_cursor>
      90:	00000593          	li	a1,0
      94:	0ff00513          	li	a0,255
      98:	00001097          	auipc	ra,0x1
      9c:	118080e7          	jalr	280(ra) # 11b0 <display_set_front_back_color>
      a0:	00004537          	lui	a0,0x4
      a4:	5e850513          	addi	a0,a0,1512 # 45e8 <LEDS+0x4>
      a8:	00001097          	auipc	ra,0x1
      ac:	440080e7          	jalr	1088(ra) # 14e8 <printf>
      b0:	00001097          	auipc	ra,0x1
      b4:	240080e7          	jalr	576(ra) # 12f0 <display_refresh>
      b8:	00001097          	auipc	ra,0x1
      bc:	b80080e7          	jalr	-1152(ra) # c38 <sdcard_init>
      c0:	00002097          	auipc	ra,0x2
      c4:	a30080e7          	jalr	-1488(ra) # 1af0 <fl_init>
      c8:	000015b7          	lui	a1,0x1
      cc:	00001437          	lui	s0,0x1
      d0:	e5458913          	addi	s2,a1,-428 # e54 <sdcard_writesector>
      d4:	e0040413          	addi	s0,s0,-512 # e00 <sdcard_readsector>
      d8:	00090593          	mv	a1,s2
      dc:	00040513          	mv	a0,s0
      e0:	00003097          	auipc	ra,0x3
      e4:	80c080e7          	jalr	-2036(ra) # 28ec <fl_attach_media>
      e8:	00050493          	mv	s1,a0
      ec:	fe0516e3          	bnez	a0,d8 <main+0xbc>
      f0:	00004537          	lui	a0,0x4
      f4:	5f450513          	addi	a0,a0,1524 # 45f4 <LEDS+0x10>
      f8:	00001097          	auipc	ra,0x1
      fc:	3f0080e7          	jalr	1008(ra) # 14e8 <printf>
     100:	00001097          	auipc	ra,0x1
     104:	1f0080e7          	jalr	496(ra) # 12f0 <display_refresh>
     108:	000045b7          	lui	a1,0x4
     10c:	00004537          	lui	a0,0x4
     110:	5fc58593          	addi	a1,a1,1532 # 45fc <LEDS+0x18>
     114:	60050513          	addi	a0,a0,1536 # 4600 <LEDS+0x1c>
     118:	00004097          	auipc	ra,0x4
     11c:	0ac080e7          	jalr	172(ra) # 41c4 <fl_fopen>
     120:	00050a13          	mv	s4,a0
     124:	04051063          	bnez	a0,164 <main+0x148>
     128:	00004537          	lui	a0,0x4
     12c:	60c50513          	addi	a0,a0,1548 # 460c <LEDS+0x28>
     130:	00001097          	auipc	ra,0x1
     134:	3b8080e7          	jalr	952(ra) # 14e8 <printf>
     138:	01812403          	lw	s0,24(sp)
     13c:	01c12083          	lw	ra,28(sp)
     140:	01412483          	lw	s1,20(sp)
     144:	01012903          	lw	s2,16(sp)
     148:	00c12983          	lw	s3,12(sp)
     14c:	00812a03          	lw	s4,8(sp)
     150:	00412a83          	lw	s5,4(sp)
     154:	00012b03          	lw	s6,0(sp)
     158:	02010113          	addi	sp,sp,32
     15c:	00001317          	auipc	t1,0x1
     160:	19430067          	jr	404(t1) # 12f0 <display_refresh>
     164:	0ff00593          	li	a1,255
     168:	00000513          	li	a0,0
     16c:	00001097          	auipc	ra,0x1
     170:	044080e7          	jalr	68(ra) # 11b0 <display_set_front_back_color>
     174:	00004537          	lui	a0,0x4
     178:	62050513          	addi	a0,a0,1568 # 4620 <LEDS+0x3c>
     17c:	00001097          	auipc	ra,0x1
     180:	36c080e7          	jalr	876(ra) # 14e8 <printf>
     184:	00001097          	auipc	ra,0x1
     188:	16c080e7          	jalr	364(ra) # 12f0 <display_refresh>
     18c:	00000593          	li	a1,0
     190:	0ff00513          	li	a0,255
     194:	00001097          	auipc	ra,0x1
     198:	01c080e7          	jalr	28(ra) # 11b0 <display_set_front_back_color>
     19c:	00004537          	lui	a0,0x4
     1a0:	63450513          	addi	a0,a0,1588 # 4634 <LEDS+0x50>
     1a4:	00001097          	auipc	ra,0x1
     1a8:	344080e7          	jalr	836(ra) # 14e8 <printf>
     1ac:	00001097          	auipc	ra,0x1
     1b0:	144080e7          	jalr	324(ra) # 12f0 <display_refresh>
     1b4:	000047b7          	lui	a5,0x4
     1b8:	5d47aa83          	lw	s5,1492(a5) # 45d4 <AUDIO>
     1bc:	000047b7          	lui	a5,0x4
     1c0:	5e47ab03          	lw	s6,1508(a5) # 45e4 <LEDS>
     1c4:	00100413          	li	s0,1
     1c8:	1ff00993          	li	s3,511
     1cc:	000aa903          	lw	s2,0(s5)
     1d0:	000a0693          	mv	a3,s4
     1d4:	20000613          	li	a2,512
     1d8:	00100593          	li	a1,1
     1dc:	00090513          	mv	a0,s2
     1e0:	00004097          	auipc	ra,0x4
     1e4:	9e0080e7          	jalr	-1568(ra) # 3bc0 <fl_fread>
     1e8:	04a9d063          	bge	s3,a0,228 <main+0x20c>
     1ec:	000aa783          	lw	a5,0(s5)
     1f0:	fef90ee3          	beq	s2,a5,1ec <main+0x1d0>
     1f4:	fff40793          	addi	a5,s0,-1
     1f8:	f8040713          	addi	a4,s0,-128
     1fc:	00173713          	seqz	a4,a4
     200:	0017b793          	seqz	a5,a5
     204:	00e7e7b3          	or	a5,a5,a4
     208:	00f4c733          	xor	a4,s1,a5
     20c:	00f48a63          	beq	s1,a5,220 <main+0x204>
     210:	00141413          	slli	s0,s0,0x1
     214:	008b2023          	sw	s0,0(s6)
     218:	00070493          	mv	s1,a4
     21c:	fb1ff06f          	j	1cc <main+0x1b0>
     220:	40145413          	srai	s0,s0,0x1
     224:	ff1ff06f          	j	214 <main+0x1f8>
     228:	01812403          	lw	s0,24(sp)
     22c:	01c12083          	lw	ra,28(sp)
     230:	01412483          	lw	s1,20(sp)
     234:	01012903          	lw	s2,16(sp)
     238:	00c12983          	lw	s3,12(sp)
     23c:	00412a83          	lw	s5,4(sp)
     240:	00012b03          	lw	s6,0(sp)
     244:	000a0513          	mv	a0,s4
     248:	00812a03          	lw	s4,8(sp)
     24c:	02010113          	addi	sp,sp,32
     250:	00004317          	auipc	t1,0x4
     254:	89430067          	jr	-1900(t1) # 3ae4 <fl_fclose>

00000258 <sdcard_ponder>:
     258:	fe010113          	addi	sp,sp,-32
     25c:	00112e23          	sw	ra,28(sp)
     260:	00812c23          	sw	s0,24(sp)
     264:	02010413          	addi	s0,sp,32
     268:	fe042623          	sw	zero,-20(s0)
     26c:	fe042423          	sw	zero,-24(s0)
     270:	0380006f          	j	2a8 <sdcard_ponder+0x50>
     274:	000047b7          	lui	a5,0x4
     278:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     27c:	fec42703          	lw	a4,-20(s0)
     280:	00676713          	ori	a4,a4,6
     284:	00e7a023          	sw	a4,0(a5)
     288:	00100713          	li	a4,1
     28c:	fec42783          	lw	a5,-20(s0)
     290:	40f707b3          	sub	a5,a4,a5
     294:	fef42623          	sw	a5,-20(s0)
     298:	00000013          	nop
     29c:	fe842783          	lw	a5,-24(s0)
     2a0:	00178793          	addi	a5,a5,1
     2a4:	fef42423          	sw	a5,-24(s0)
     2a8:	fe842703          	lw	a4,-24(s0)
     2ac:	00f00793          	li	a5,15
     2b0:	fce7d2e3          	bge	a5,a4,274 <sdcard_ponder+0x1c>
     2b4:	00000013          	nop
     2b8:	00000013          	nop
     2bc:	01c12083          	lw	ra,28(sp)
     2c0:	01812403          	lw	s0,24(sp)
     2c4:	02010113          	addi	sp,sp,32
     2c8:	00008067          	ret

000002cc <sdcard_send>:
     2cc:	fd010113          	addi	sp,sp,-48
     2d0:	02112623          	sw	ra,44(sp)
     2d4:	02812423          	sw	s0,40(sp)
     2d8:	03010413          	addi	s0,sp,48
     2dc:	fca42e23          	sw	a0,-36(s0)
     2e0:	fe042623          	sw	zero,-20(s0)
     2e4:	fe042423          	sw	zero,-24(s0)
     2e8:	fdc42783          	lw	a5,-36(s0)
     2ec:	fef42223          	sw	a5,-28(s0)
     2f0:	fe442783          	lw	a5,-28(s0)
     2f4:	4077d793          	srai	a5,a5,0x7
     2f8:	0017f793          	andi	a5,a5,1
     2fc:	fef42423          	sw	a5,-24(s0)
     300:	fec42783          	lw	a5,-20(s0)
     304:	fe442703          	lw	a4,-28(s0)
     308:	00f717b3          	sll	a5,a4,a5
     30c:	fef42223          	sw	a5,-28(s0)
     310:	fe842783          	lw	a5,-24(s0)
     314:	00179693          	slli	a3,a5,0x1
     318:	000047b7          	lui	a5,0x4
     31c:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     320:	fec42703          	lw	a4,-20(s0)
     324:	00e6e733          	or	a4,a3,a4
     328:	00e7a023          	sw	a4,0(a5)
     32c:	00100713          	li	a4,1
     330:	fec42783          	lw	a5,-20(s0)
     334:	40f707b3          	sub	a5,a4,a5
     338:	fef42623          	sw	a5,-20(s0)
     33c:	fe442783          	lw	a5,-28(s0)
     340:	4077d793          	srai	a5,a5,0x7
     344:	0017f793          	andi	a5,a5,1
     348:	fef42423          	sw	a5,-24(s0)
     34c:	fec42783          	lw	a5,-20(s0)
     350:	fe442703          	lw	a4,-28(s0)
     354:	00f717b3          	sll	a5,a4,a5
     358:	fef42223          	sw	a5,-28(s0)
     35c:	fe842783          	lw	a5,-24(s0)
     360:	00179693          	slli	a3,a5,0x1
     364:	000047b7          	lui	a5,0x4
     368:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     36c:	fec42703          	lw	a4,-20(s0)
     370:	00e6e733          	or	a4,a3,a4
     374:	00e7a023          	sw	a4,0(a5)
     378:	00100713          	li	a4,1
     37c:	fec42783          	lw	a5,-20(s0)
     380:	40f707b3          	sub	a5,a4,a5
     384:	fef42623          	sw	a5,-20(s0)
     388:	fe442783          	lw	a5,-28(s0)
     38c:	4077d793          	srai	a5,a5,0x7
     390:	0017f793          	andi	a5,a5,1
     394:	fef42423          	sw	a5,-24(s0)
     398:	fec42783          	lw	a5,-20(s0)
     39c:	fe442703          	lw	a4,-28(s0)
     3a0:	00f717b3          	sll	a5,a4,a5
     3a4:	fef42223          	sw	a5,-28(s0)
     3a8:	fe842783          	lw	a5,-24(s0)
     3ac:	00179693          	slli	a3,a5,0x1
     3b0:	000047b7          	lui	a5,0x4
     3b4:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     3b8:	fec42703          	lw	a4,-20(s0)
     3bc:	00e6e733          	or	a4,a3,a4
     3c0:	00e7a023          	sw	a4,0(a5)
     3c4:	00100713          	li	a4,1
     3c8:	fec42783          	lw	a5,-20(s0)
     3cc:	40f707b3          	sub	a5,a4,a5
     3d0:	fef42623          	sw	a5,-20(s0)
     3d4:	fe442783          	lw	a5,-28(s0)
     3d8:	4077d793          	srai	a5,a5,0x7
     3dc:	0017f793          	andi	a5,a5,1
     3e0:	fef42423          	sw	a5,-24(s0)
     3e4:	fec42783          	lw	a5,-20(s0)
     3e8:	fe442703          	lw	a4,-28(s0)
     3ec:	00f717b3          	sll	a5,a4,a5
     3f0:	fef42223          	sw	a5,-28(s0)
     3f4:	fe842783          	lw	a5,-24(s0)
     3f8:	00179693          	slli	a3,a5,0x1
     3fc:	000047b7          	lui	a5,0x4
     400:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     404:	fec42703          	lw	a4,-20(s0)
     408:	00e6e733          	or	a4,a3,a4
     40c:	00e7a023          	sw	a4,0(a5)
     410:	00100713          	li	a4,1
     414:	fec42783          	lw	a5,-20(s0)
     418:	40f707b3          	sub	a5,a4,a5
     41c:	fef42623          	sw	a5,-20(s0)
     420:	fe442783          	lw	a5,-28(s0)
     424:	4077d793          	srai	a5,a5,0x7
     428:	0017f793          	andi	a5,a5,1
     42c:	fef42423          	sw	a5,-24(s0)
     430:	fec42783          	lw	a5,-20(s0)
     434:	fe442703          	lw	a4,-28(s0)
     438:	00f717b3          	sll	a5,a4,a5
     43c:	fef42223          	sw	a5,-28(s0)
     440:	fe842783          	lw	a5,-24(s0)
     444:	00179693          	slli	a3,a5,0x1
     448:	000047b7          	lui	a5,0x4
     44c:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     450:	fec42703          	lw	a4,-20(s0)
     454:	00e6e733          	or	a4,a3,a4
     458:	00e7a023          	sw	a4,0(a5)
     45c:	00100713          	li	a4,1
     460:	fec42783          	lw	a5,-20(s0)
     464:	40f707b3          	sub	a5,a4,a5
     468:	fef42623          	sw	a5,-20(s0)
     46c:	fe442783          	lw	a5,-28(s0)
     470:	4077d793          	srai	a5,a5,0x7
     474:	0017f793          	andi	a5,a5,1
     478:	fef42423          	sw	a5,-24(s0)
     47c:	fec42783          	lw	a5,-20(s0)
     480:	fe442703          	lw	a4,-28(s0)
     484:	00f717b3          	sll	a5,a4,a5
     488:	fef42223          	sw	a5,-28(s0)
     48c:	fe842783          	lw	a5,-24(s0)
     490:	00179693          	slli	a3,a5,0x1
     494:	000047b7          	lui	a5,0x4
     498:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     49c:	fec42703          	lw	a4,-20(s0)
     4a0:	00e6e733          	or	a4,a3,a4
     4a4:	00e7a023          	sw	a4,0(a5)
     4a8:	00100713          	li	a4,1
     4ac:	fec42783          	lw	a5,-20(s0)
     4b0:	40f707b3          	sub	a5,a4,a5
     4b4:	fef42623          	sw	a5,-20(s0)
     4b8:	fe442783          	lw	a5,-28(s0)
     4bc:	4077d793          	srai	a5,a5,0x7
     4c0:	0017f793          	andi	a5,a5,1
     4c4:	fef42423          	sw	a5,-24(s0)
     4c8:	fec42783          	lw	a5,-20(s0)
     4cc:	fe442703          	lw	a4,-28(s0)
     4d0:	00f717b3          	sll	a5,a4,a5
     4d4:	fef42223          	sw	a5,-28(s0)
     4d8:	fe842783          	lw	a5,-24(s0)
     4dc:	00179693          	slli	a3,a5,0x1
     4e0:	000047b7          	lui	a5,0x4
     4e4:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     4e8:	fec42703          	lw	a4,-20(s0)
     4ec:	00e6e733          	or	a4,a3,a4
     4f0:	00e7a023          	sw	a4,0(a5)
     4f4:	00100713          	li	a4,1
     4f8:	fec42783          	lw	a5,-20(s0)
     4fc:	40f707b3          	sub	a5,a4,a5
     500:	fef42623          	sw	a5,-20(s0)
     504:	fe442783          	lw	a5,-28(s0)
     508:	4077d793          	srai	a5,a5,0x7
     50c:	0017f793          	andi	a5,a5,1
     510:	fef42423          	sw	a5,-24(s0)
     514:	fec42783          	lw	a5,-20(s0)
     518:	fe442703          	lw	a4,-28(s0)
     51c:	00f717b3          	sll	a5,a4,a5
     520:	fef42223          	sw	a5,-28(s0)
     524:	fe842783          	lw	a5,-24(s0)
     528:	00179693          	slli	a3,a5,0x1
     52c:	000047b7          	lui	a5,0x4
     530:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     534:	fec42703          	lw	a4,-20(s0)
     538:	00e6e733          	or	a4,a3,a4
     53c:	00e7a023          	sw	a4,0(a5)
     540:	00100713          	li	a4,1
     544:	fec42783          	lw	a5,-20(s0)
     548:	40f707b3          	sub	a5,a4,a5
     54c:	fef42623          	sw	a5,-20(s0)
     550:	fe442783          	lw	a5,-28(s0)
     554:	4077d793          	srai	a5,a5,0x7
     558:	0017f793          	andi	a5,a5,1
     55c:	fef42423          	sw	a5,-24(s0)
     560:	fec42783          	lw	a5,-20(s0)
     564:	fe442703          	lw	a4,-28(s0)
     568:	00f717b3          	sll	a5,a4,a5
     56c:	fef42223          	sw	a5,-28(s0)
     570:	fe842783          	lw	a5,-24(s0)
     574:	00179693          	slli	a3,a5,0x1
     578:	000047b7          	lui	a5,0x4
     57c:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     580:	fec42703          	lw	a4,-20(s0)
     584:	00e6e733          	or	a4,a3,a4
     588:	00e7a023          	sw	a4,0(a5)
     58c:	00100713          	li	a4,1
     590:	fec42783          	lw	a5,-20(s0)
     594:	40f707b3          	sub	a5,a4,a5
     598:	fef42623          	sw	a5,-20(s0)
     59c:	fe442783          	lw	a5,-28(s0)
     5a0:	4077d793          	srai	a5,a5,0x7
     5a4:	0017f793          	andi	a5,a5,1
     5a8:	fef42423          	sw	a5,-24(s0)
     5ac:	fec42783          	lw	a5,-20(s0)
     5b0:	fe442703          	lw	a4,-28(s0)
     5b4:	00f717b3          	sll	a5,a4,a5
     5b8:	fef42223          	sw	a5,-28(s0)
     5bc:	fe842783          	lw	a5,-24(s0)
     5c0:	00179693          	slli	a3,a5,0x1
     5c4:	000047b7          	lui	a5,0x4
     5c8:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     5cc:	fec42703          	lw	a4,-20(s0)
     5d0:	00e6e733          	or	a4,a3,a4
     5d4:	00e7a023          	sw	a4,0(a5)
     5d8:	00100713          	li	a4,1
     5dc:	fec42783          	lw	a5,-20(s0)
     5e0:	40f707b3          	sub	a5,a4,a5
     5e4:	fef42623          	sw	a5,-20(s0)
     5e8:	fe442783          	lw	a5,-28(s0)
     5ec:	4077d793          	srai	a5,a5,0x7
     5f0:	0017f793          	andi	a5,a5,1
     5f4:	fef42423          	sw	a5,-24(s0)
     5f8:	fec42783          	lw	a5,-20(s0)
     5fc:	fe442703          	lw	a4,-28(s0)
     600:	00f717b3          	sll	a5,a4,a5
     604:	fef42223          	sw	a5,-28(s0)
     608:	fe842783          	lw	a5,-24(s0)
     60c:	00179693          	slli	a3,a5,0x1
     610:	000047b7          	lui	a5,0x4
     614:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     618:	fec42703          	lw	a4,-20(s0)
     61c:	00e6e733          	or	a4,a3,a4
     620:	00e7a023          	sw	a4,0(a5)
     624:	00100713          	li	a4,1
     628:	fec42783          	lw	a5,-20(s0)
     62c:	40f707b3          	sub	a5,a4,a5
     630:	fef42623          	sw	a5,-20(s0)
     634:	fe442783          	lw	a5,-28(s0)
     638:	4077d793          	srai	a5,a5,0x7
     63c:	0017f793          	andi	a5,a5,1
     640:	fef42423          	sw	a5,-24(s0)
     644:	fec42783          	lw	a5,-20(s0)
     648:	fe442703          	lw	a4,-28(s0)
     64c:	00f717b3          	sll	a5,a4,a5
     650:	fef42223          	sw	a5,-28(s0)
     654:	fe842783          	lw	a5,-24(s0)
     658:	00179693          	slli	a3,a5,0x1
     65c:	000047b7          	lui	a5,0x4
     660:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     664:	fec42703          	lw	a4,-20(s0)
     668:	00e6e733          	or	a4,a3,a4
     66c:	00e7a023          	sw	a4,0(a5)
     670:	00100713          	li	a4,1
     674:	fec42783          	lw	a5,-20(s0)
     678:	40f707b3          	sub	a5,a4,a5
     67c:	fef42623          	sw	a5,-20(s0)
     680:	fe442783          	lw	a5,-28(s0)
     684:	4077d793          	srai	a5,a5,0x7
     688:	0017f793          	andi	a5,a5,1
     68c:	fef42423          	sw	a5,-24(s0)
     690:	fec42783          	lw	a5,-20(s0)
     694:	fe442703          	lw	a4,-28(s0)
     698:	00f717b3          	sll	a5,a4,a5
     69c:	fef42223          	sw	a5,-28(s0)
     6a0:	fe842783          	lw	a5,-24(s0)
     6a4:	00179693          	slli	a3,a5,0x1
     6a8:	000047b7          	lui	a5,0x4
     6ac:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     6b0:	fec42703          	lw	a4,-20(s0)
     6b4:	00e6e733          	or	a4,a3,a4
     6b8:	00e7a023          	sw	a4,0(a5)
     6bc:	00100713          	li	a4,1
     6c0:	fec42783          	lw	a5,-20(s0)
     6c4:	40f707b3          	sub	a5,a4,a5
     6c8:	fef42623          	sw	a5,-20(s0)
     6cc:	fe442783          	lw	a5,-28(s0)
     6d0:	4077d793          	srai	a5,a5,0x7
     6d4:	0017f793          	andi	a5,a5,1
     6d8:	fef42423          	sw	a5,-24(s0)
     6dc:	fec42783          	lw	a5,-20(s0)
     6e0:	fe442703          	lw	a4,-28(s0)
     6e4:	00f717b3          	sll	a5,a4,a5
     6e8:	fef42223          	sw	a5,-28(s0)
     6ec:	fe842783          	lw	a5,-24(s0)
     6f0:	00179693          	slli	a3,a5,0x1
     6f4:	000047b7          	lui	a5,0x4
     6f8:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     6fc:	fec42703          	lw	a4,-20(s0)
     700:	00e6e733          	or	a4,a3,a4
     704:	00e7a023          	sw	a4,0(a5)
     708:	00100713          	li	a4,1
     70c:	fec42783          	lw	a5,-20(s0)
     710:	40f707b3          	sub	a5,a4,a5
     714:	fef42623          	sw	a5,-20(s0)
     718:	fe442783          	lw	a5,-28(s0)
     71c:	4077d793          	srai	a5,a5,0x7
     720:	0017f793          	andi	a5,a5,1
     724:	fef42423          	sw	a5,-24(s0)
     728:	fec42783          	lw	a5,-20(s0)
     72c:	fe442703          	lw	a4,-28(s0)
     730:	00f717b3          	sll	a5,a4,a5
     734:	fef42223          	sw	a5,-28(s0)
     738:	fe842783          	lw	a5,-24(s0)
     73c:	00179693          	slli	a3,a5,0x1
     740:	000047b7          	lui	a5,0x4
     744:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     748:	fec42703          	lw	a4,-20(s0)
     74c:	00e6e733          	or	a4,a3,a4
     750:	00e7a023          	sw	a4,0(a5)
     754:	00100713          	li	a4,1
     758:	fec42783          	lw	a5,-20(s0)
     75c:	40f707b3          	sub	a5,a4,a5
     760:	fef42623          	sw	a5,-20(s0)
     764:	fe442783          	lw	a5,-28(s0)
     768:	4077d793          	srai	a5,a5,0x7
     76c:	0017f793          	andi	a5,a5,1
     770:	fef42423          	sw	a5,-24(s0)
     774:	fec42783          	lw	a5,-20(s0)
     778:	fe442703          	lw	a4,-28(s0)
     77c:	00f717b3          	sll	a5,a4,a5
     780:	fef42223          	sw	a5,-28(s0)
     784:	fe842783          	lw	a5,-24(s0)
     788:	00179693          	slli	a3,a5,0x1
     78c:	000047b7          	lui	a5,0x4
     790:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     794:	fec42703          	lw	a4,-20(s0)
     798:	00e6e733          	or	a4,a3,a4
     79c:	00e7a023          	sw	a4,0(a5)
     7a0:	00100713          	li	a4,1
     7a4:	fec42783          	lw	a5,-20(s0)
     7a8:	40f707b3          	sub	a5,a4,a5
     7ac:	fef42623          	sw	a5,-20(s0)
     7b0:	000047b7          	lui	a5,0x4
     7b4:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     7b8:	00200713          	li	a4,2
     7bc:	00e7a023          	sw	a4,0(a5)
     7c0:	000057b7          	lui	a5,0x5
     7c4:	8a07a783          	lw	a5,-1888(a5) # 48a0 <sdcard_while_loading_callback>
     7c8:	000780e7          	jalr	a5
     7cc:	00000013          	nop
     7d0:	02c12083          	lw	ra,44(sp)
     7d4:	02812403          	lw	s0,40(sp)
     7d8:	03010113          	addi	sp,sp,48
     7dc:	00008067          	ret

000007e0 <sdcard_read>:
     7e0:	fc010113          	addi	sp,sp,-64
     7e4:	02112e23          	sw	ra,60(sp)
     7e8:	02812c23          	sw	s0,56(sp)
     7ec:	04010413          	addi	s0,sp,64
     7f0:	00050793          	mv	a5,a0
     7f4:	00058713          	mv	a4,a1
     7f8:	fcf407a3          	sb	a5,-49(s0)
     7fc:	00070793          	mv	a5,a4
     800:	fcf40723          	sb	a5,-50(s0)
     804:	fce44783          	lbu	a5,-50(s0)
     808:	fef42223          	sw	a5,-28(s0)
     80c:	fcf44783          	lbu	a5,-49(s0)
     810:	fef42023          	sw	a5,-32(s0)
     814:	fe042623          	sw	zero,-20(s0)
     818:	0ff00793          	li	a5,255
     81c:	fef42423          	sw	a5,-24(s0)
     820:	0600006f          	j	880 <sdcard_read+0xa0>
     824:	000047b7          	lui	a5,0x4
     828:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     82c:	00300713          	li	a4,3
     830:	00e7a023          	sw	a4,0(a5)
     834:	fec42783          	lw	a5,-20(s0)
     838:	00178793          	addi	a5,a5,1
     83c:	fef42623          	sw	a5,-20(s0)
     840:	000047b7          	lui	a5,0x4
     844:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     848:	00200713          	li	a4,2
     84c:	00e7a023          	sw	a4,0(a5)
     850:	000047b7          	lui	a5,0x4
     854:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     858:	0007a783          	lw	a5,0(a5)
     85c:	fcf42e23          	sw	a5,-36(s0)
     860:	fe842783          	lw	a5,-24(s0)
     864:	00179793          	slli	a5,a5,0x1
     868:	fdc42703          	lw	a4,-36(s0)
     86c:	00f767b3          	or	a5,a4,a5
     870:	fef42423          	sw	a5,-24(s0)
     874:	000057b7          	lui	a5,0x5
     878:	8a07a783          	lw	a5,-1888(a5) # 48a0 <sdcard_while_loading_callback>
     87c:	000780e7          	jalr	a5
     880:	fe442783          	lw	a5,-28(s0)
     884:	00078e63          	beqz	a5,8a0 <sdcard_read+0xc0>
     888:	fe042783          	lw	a5,-32(s0)
     88c:	fff78793          	addi	a5,a5,-1
     890:	fe842703          	lw	a4,-24(s0)
     894:	40f757b3          	sra	a5,a4,a5
     898:	0017f793          	andi	a5,a5,1
     89c:	f80794e3          	bnez	a5,824 <sdcard_read+0x44>
     8a0:	fe442783          	lw	a5,-28(s0)
     8a4:	00079863          	bnez	a5,8b4 <sdcard_read+0xd4>
     8a8:	fec42703          	lw	a4,-20(s0)
     8ac:	fe042783          	lw	a5,-32(s0)
     8b0:	f6f74ae3          	blt	a4,a5,824 <sdcard_read+0x44>
     8b4:	fe842783          	lw	a5,-24(s0)
     8b8:	0ff7f793          	zext.b	a5,a5
     8bc:	00078513          	mv	a0,a5
     8c0:	03c12083          	lw	ra,60(sp)
     8c4:	03812403          	lw	s0,56(sp)
     8c8:	04010113          	addi	sp,sp,64
     8cc:	00008067          	ret

000008d0 <sdcard_get>:
     8d0:	fd010113          	addi	sp,sp,-48
     8d4:	02112623          	sw	ra,44(sp)
     8d8:	02812423          	sw	s0,40(sp)
     8dc:	03010413          	addi	s0,sp,48
     8e0:	00050793          	mv	a5,a0
     8e4:	00058713          	mv	a4,a1
     8e8:	fcf40fa3          	sb	a5,-33(s0)
     8ec:	00070793          	mv	a5,a4
     8f0:	fcf40f23          	sb	a5,-34(s0)
     8f4:	00000097          	auipc	ra,0x0
     8f8:	4e4080e7          	jalr	1252(ra) # dd8 <sdcard_select>
     8fc:	fde44703          	lbu	a4,-34(s0)
     900:	fdf44783          	lbu	a5,-33(s0)
     904:	00070593          	mv	a1,a4
     908:	00078513          	mv	a0,a5
     90c:	00000097          	auipc	ra,0x0
     910:	ed4080e7          	jalr	-300(ra) # 7e0 <sdcard_read>
     914:	00050793          	mv	a5,a0
     918:	fef407a3          	sb	a5,-17(s0)
     91c:	00100793          	li	a5,1
     920:	fef42423          	sw	a5,-24(s0)
     924:	0280006f          	j	94c <sdcard_get+0x7c>
     928:	00000593          	li	a1,0
     92c:	00800513          	li	a0,8
     930:	00000097          	auipc	ra,0x0
     934:	eb0080e7          	jalr	-336(ra) # 7e0 <sdcard_read>
     938:	00050793          	mv	a5,a0
     93c:	fef407a3          	sb	a5,-17(s0)
     940:	fe842783          	lw	a5,-24(s0)
     944:	00178793          	addi	a5,a5,1
     948:	fef42423          	sw	a5,-24(s0)
     94c:	fdf44783          	lbu	a5,-33(s0)
     950:	0037d793          	srli	a5,a5,0x3
     954:	0ff7f793          	zext.b	a5,a5
     958:	00078713          	mv	a4,a5
     95c:	fe842783          	lw	a5,-24(s0)
     960:	fce7c4e3          	blt	a5,a4,928 <sdcard_get+0x58>
     964:	00000097          	auipc	ra,0x0
     968:	488080e7          	jalr	1160(ra) # dec <sdcard_unselect>
     96c:	fef44783          	lbu	a5,-17(s0)
     970:	00078513          	mv	a0,a5
     974:	02c12083          	lw	ra,44(sp)
     978:	02812403          	lw	s0,40(sp)
     97c:	03010113          	addi	sp,sp,48
     980:	00008067          	ret

00000984 <sdcard_cmd>:
     984:	fd010113          	addi	sp,sp,-48
     988:	02112623          	sw	ra,44(sp)
     98c:	02812423          	sw	s0,40(sp)
     990:	03010413          	addi	s0,sp,48
     994:	fca42e23          	sw	a0,-36(s0)
     998:	00000097          	auipc	ra,0x0
     99c:	440080e7          	jalr	1088(ra) # dd8 <sdcard_select>
     9a0:	fe042623          	sw	zero,-20(s0)
     9a4:	02c0006f          	j	9d0 <sdcard_cmd+0x4c>
     9a8:	fec42783          	lw	a5,-20(s0)
     9ac:	fdc42703          	lw	a4,-36(s0)
     9b0:	00f707b3          	add	a5,a4,a5
     9b4:	0007c783          	lbu	a5,0(a5)
     9b8:	00078513          	mv	a0,a5
     9bc:	00000097          	auipc	ra,0x0
     9c0:	910080e7          	jalr	-1776(ra) # 2cc <sdcard_send>
     9c4:	fec42783          	lw	a5,-20(s0)
     9c8:	00178793          	addi	a5,a5,1
     9cc:	fef42623          	sw	a5,-20(s0)
     9d0:	fec42703          	lw	a4,-20(s0)
     9d4:	00500793          	li	a5,5
     9d8:	fce7d8e3          	bge	a5,a4,9a8 <sdcard_cmd+0x24>
     9dc:	00000097          	auipc	ra,0x0
     9e0:	410080e7          	jalr	1040(ra) # dec <sdcard_unselect>
     9e4:	00000013          	nop
     9e8:	02c12083          	lw	ra,44(sp)
     9ec:	02812403          	lw	s0,40(sp)
     9f0:	03010113          	addi	sp,sp,48
     9f4:	00008067          	ret

000009f8 <sdcard_start_sector>:
     9f8:	fe010113          	addi	sp,sp,-32
     9fc:	00112e23          	sw	ra,28(sp)
     a00:	00812c23          	sw	s0,24(sp)
     a04:	02010413          	addi	s0,sp,32
     a08:	fea42623          	sw	a0,-20(s0)
     a0c:	00000097          	auipc	ra,0x0
     a10:	3cc080e7          	jalr	972(ra) # dd8 <sdcard_select>
     a14:	05100793          	li	a5,81
     a18:	00078513          	mv	a0,a5
     a1c:	00000097          	auipc	ra,0x0
     a20:	8b0080e7          	jalr	-1872(ra) # 2cc <sdcard_send>
     a24:	fec42783          	lw	a5,-20(s0)
     a28:	0187d793          	srli	a5,a5,0x18
     a2c:	00078513          	mv	a0,a5
     a30:	00000097          	auipc	ra,0x0
     a34:	89c080e7          	jalr	-1892(ra) # 2cc <sdcard_send>
     a38:	fec42783          	lw	a5,-20(s0)
     a3c:	4107d793          	srai	a5,a5,0x10
     a40:	0ff7f793          	zext.b	a5,a5
     a44:	00078513          	mv	a0,a5
     a48:	00000097          	auipc	ra,0x0
     a4c:	884080e7          	jalr	-1916(ra) # 2cc <sdcard_send>
     a50:	fec42783          	lw	a5,-20(s0)
     a54:	4087d793          	srai	a5,a5,0x8
     a58:	0ff7f793          	zext.b	a5,a5
     a5c:	00078513          	mv	a0,a5
     a60:	00000097          	auipc	ra,0x0
     a64:	86c080e7          	jalr	-1940(ra) # 2cc <sdcard_send>
     a68:	fec42783          	lw	a5,-20(s0)
     a6c:	0ff7f793          	zext.b	a5,a5
     a70:	00078513          	mv	a0,a5
     a74:	00000097          	auipc	ra,0x0
     a78:	858080e7          	jalr	-1960(ra) # 2cc <sdcard_send>
     a7c:	05500793          	li	a5,85
     a80:	00078513          	mv	a0,a5
     a84:	00000097          	auipc	ra,0x0
     a88:	848080e7          	jalr	-1976(ra) # 2cc <sdcard_send>
     a8c:	00000097          	auipc	ra,0x0
     a90:	360080e7          	jalr	864(ra) # dec <sdcard_unselect>
     a94:	fffff097          	auipc	ra,0xfffff
     a98:	7c4080e7          	jalr	1988(ra) # 258 <sdcard_ponder>
     a9c:	00100593          	li	a1,1
     aa0:	00800513          	li	a0,8
     aa4:	00000097          	auipc	ra,0x0
     aa8:	e2c080e7          	jalr	-468(ra) # 8d0 <sdcard_get>
     aac:	00050793          	mv	a5,a0
     ab0:	00078513          	mv	a0,a5
     ab4:	01c12083          	lw	ra,28(sp)
     ab8:	01812403          	lw	s0,24(sp)
     abc:	02010113          	addi	sp,sp,32
     ac0:	00008067          	ret

00000ac4 <sdcard_read_sector>:
     ac4:	fd010113          	addi	sp,sp,-48
     ac8:	02112623          	sw	ra,44(sp)
     acc:	02812423          	sw	s0,40(sp)
     ad0:	03010413          	addi	s0,sp,48
     ad4:	fca42e23          	sw	a0,-36(s0)
     ad8:	fcb42c23          	sw	a1,-40(s0)
     adc:	fdc42503          	lw	a0,-36(s0)
     ae0:	00000097          	auipc	ra,0x0
     ae4:	f18080e7          	jalr	-232(ra) # 9f8 <sdcard_start_sector>
     ae8:	00050793          	mv	a5,a0
     aec:	fef405a3          	sb	a5,-21(s0)
     af0:	feb44783          	lbu	a5,-21(s0)
     af4:	00078663          	beqz	a5,b00 <sdcard_read_sector+0x3c>
     af8:	fd842783          	lw	a5,-40(s0)
     afc:	08c0006f          	j	b88 <sdcard_read_sector+0xc4>
     b00:	00100593          	li	a1,1
     b04:	00100513          	li	a0,1
     b08:	00000097          	auipc	ra,0x0
     b0c:	dc8080e7          	jalr	-568(ra) # 8d0 <sdcard_get>
     b10:	fe042623          	sw	zero,-20(s0)
     b14:	03c0006f          	j	b50 <sdcard_read_sector+0x8c>
     b18:	00000593          	li	a1,0
     b1c:	00800513          	li	a0,8
     b20:	00000097          	auipc	ra,0x0
     b24:	db0080e7          	jalr	-592(ra) # 8d0 <sdcard_get>
     b28:	00050793          	mv	a5,a0
     b2c:	fef401a3          	sb	a5,-29(s0)
     b30:	fd842783          	lw	a5,-40(s0)
     b34:	00178713          	addi	a4,a5,1
     b38:	fce42c23          	sw	a4,-40(s0)
     b3c:	fe344703          	lbu	a4,-29(s0)
     b40:	00e78023          	sb	a4,0(a5)
     b44:	fec42783          	lw	a5,-20(s0)
     b48:	00178793          	addi	a5,a5,1
     b4c:	fef42623          	sw	a5,-20(s0)
     b50:	fec42703          	lw	a4,-20(s0)
     b54:	1ff00793          	li	a5,511
     b58:	fce7d0e3          	bge	a5,a4,b18 <sdcard_read_sector+0x54>
     b5c:	00000593          	li	a1,0
     b60:	01000513          	li	a0,16
     b64:	00000097          	auipc	ra,0x0
     b68:	d6c080e7          	jalr	-660(ra) # 8d0 <sdcard_get>
     b6c:	00050793          	mv	a5,a0
     b70:	fef42223          	sw	a5,-28(s0)
     b74:	00000097          	auipc	ra,0x0
     b78:	278080e7          	jalr	632(ra) # dec <sdcard_unselect>
     b7c:	fffff097          	auipc	ra,0xfffff
     b80:	6dc080e7          	jalr	1756(ra) # 258 <sdcard_ponder>
     b84:	fd842783          	lw	a5,-40(s0)
     b88:	00078513          	mv	a0,a5
     b8c:	02c12083          	lw	ra,44(sp)
     b90:	02812403          	lw	s0,40(sp)
     b94:	03010113          	addi	sp,sp,48
     b98:	00008067          	ret

00000b9c <sdcard_preinit>:
     b9c:	fe010113          	addi	sp,sp,-32
     ba0:	00112e23          	sw	ra,28(sp)
     ba4:	00812c23          	sw	s0,24(sp)
     ba8:	02010413          	addi	s0,sp,32
     bac:	000047b7          	lui	a5,0x4
     bb0:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     bb4:	00600713          	li	a4,6
     bb8:	00e7a023          	sw	a4,0(a5)
     bbc:	013137b7          	lui	a5,0x1313
     bc0:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
     bc4:	00000097          	auipc	ra,0x0
     bc8:	1fc080e7          	jalr	508(ra) # dc0 <pause>
     bcc:	fe042623          	sw	zero,-20(s0)
     bd0:	fe042423          	sw	zero,-24(s0)
     bd4:	0340006f          	j	c08 <sdcard_preinit+0x6c>
     bd8:	000047b7          	lui	a5,0x4
     bdc:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     be0:	fec42703          	lw	a4,-20(s0)
     be4:	00676713          	ori	a4,a4,6
     be8:	00e7a023          	sw	a4,0(a5)
     bec:	00100713          	li	a4,1
     bf0:	fec42783          	lw	a5,-20(s0)
     bf4:	40f707b3          	sub	a5,a4,a5
     bf8:	fef42623          	sw	a5,-20(s0)
     bfc:	fe842783          	lw	a5,-24(s0)
     c00:	00178793          	addi	a5,a5,1
     c04:	fef42423          	sw	a5,-24(s0)
     c08:	fe842703          	lw	a4,-24(s0)
     c0c:	09f00793          	li	a5,159
     c10:	fce7d4e3          	bge	a5,a4,bd8 <sdcard_preinit+0x3c>
     c14:	000047b7          	lui	a5,0x4
     c18:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     c1c:	00600713          	li	a4,6
     c20:	00e7a023          	sw	a4,0(a5)
     c24:	00000013          	nop
     c28:	01c12083          	lw	ra,28(sp)
     c2c:	01812403          	lw	s0,24(sp)
     c30:	02010113          	addi	sp,sp,32
     c34:	00008067          	ret

00000c38 <sdcard_init>:
     c38:	fe010113          	addi	sp,sp,-32
     c3c:	00112e23          	sw	ra,28(sp)
     c40:	00812c23          	sw	s0,24(sp)
     c44:	02010413          	addi	s0,sp,32
     c48:	000057b7          	lui	a5,0x5
     c4c:	00001737          	lui	a4,0x1
     c50:	dd470713          	addi	a4,a4,-556 # dd4 <sdcard_idle>
     c54:	8ae7a023          	sw	a4,-1888(a5) # 48a0 <sdcard_while_loading_callback>
     c58:	00000097          	auipc	ra,0x0
     c5c:	f44080e7          	jalr	-188(ra) # b9c <sdcard_preinit>
     c60:	000047b7          	lui	a5,0x4
     c64:	5cc78513          	addi	a0,a5,1484 # 45cc <cmd0>
     c68:	00000097          	auipc	ra,0x0
     c6c:	d1c080e7          	jalr	-740(ra) # 984 <sdcard_cmd>
     c70:	00100593          	li	a1,1
     c74:	00800513          	li	a0,8
     c78:	00000097          	auipc	ra,0x0
     c7c:	c58080e7          	jalr	-936(ra) # 8d0 <sdcard_get>
     c80:	00050793          	mv	a5,a0
     c84:	fef407a3          	sb	a5,-17(s0)
     c88:	fffff097          	auipc	ra,0xfffff
     c8c:	5d0080e7          	jalr	1488(ra) # 258 <sdcard_ponder>
     c90:	fef44703          	lbu	a4,-17(s0)
     c94:	0ff00793          	li	a5,255
     c98:	00f71c63          	bne	a4,a5,cb0 <sdcard_init+0x78>
     c9c:	013137b7          	lui	a5,0x1313
     ca0:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
     ca4:	00000097          	auipc	ra,0x0
     ca8:	11c080e7          	jalr	284(ra) # dc0 <pause>
     cac:	fadff06f          	j	c58 <sdcard_init+0x20>
     cb0:	00000013          	nop
     cb4:	000047b7          	lui	a5,0x4
     cb8:	5c478513          	addi	a0,a5,1476 # 45c4 <cmd8>
     cbc:	00000097          	auipc	ra,0x0
     cc0:	cc8080e7          	jalr	-824(ra) # 984 <sdcard_cmd>
     cc4:	00100593          	li	a1,1
     cc8:	02800513          	li	a0,40
     ccc:	00000097          	auipc	ra,0x0
     cd0:	c04080e7          	jalr	-1020(ra) # 8d0 <sdcard_get>
     cd4:	00050793          	mv	a5,a0
     cd8:	fef407a3          	sb	a5,-17(s0)
     cdc:	fffff097          	auipc	ra,0xfffff
     ce0:	57c080e7          	jalr	1404(ra) # 258 <sdcard_ponder>
     ce4:	000047b7          	lui	a5,0x4
     ce8:	5bc78513          	addi	a0,a5,1468 # 45bc <cmd55>
     cec:	00000097          	auipc	ra,0x0
     cf0:	c98080e7          	jalr	-872(ra) # 984 <sdcard_cmd>
     cf4:	00100593          	li	a1,1
     cf8:	00800513          	li	a0,8
     cfc:	00000097          	auipc	ra,0x0
     d00:	bd4080e7          	jalr	-1068(ra) # 8d0 <sdcard_get>
     d04:	00050793          	mv	a5,a0
     d08:	fef407a3          	sb	a5,-17(s0)
     d0c:	fffff097          	auipc	ra,0xfffff
     d10:	54c080e7          	jalr	1356(ra) # 258 <sdcard_ponder>
     d14:	000047b7          	lui	a5,0x4
     d18:	5b478513          	addi	a0,a5,1460 # 45b4 <acmd41>
     d1c:	00000097          	auipc	ra,0x0
     d20:	c68080e7          	jalr	-920(ra) # 984 <sdcard_cmd>
     d24:	00100593          	li	a1,1
     d28:	00800513          	li	a0,8
     d2c:	00000097          	auipc	ra,0x0
     d30:	ba4080e7          	jalr	-1116(ra) # 8d0 <sdcard_get>
     d34:	00050793          	mv	a5,a0
     d38:	fef407a3          	sb	a5,-17(s0)
     d3c:	fffff097          	auipc	ra,0xfffff
     d40:	51c080e7          	jalr	1308(ra) # 258 <sdcard_ponder>
     d44:	fef44783          	lbu	a5,-17(s0)
     d48:	02078863          	beqz	a5,d78 <sdcard_init+0x140>
     d4c:	00000097          	auipc	ra,0x0
     d50:	0a0080e7          	jalr	160(ra) # dec <sdcard_unselect>
     d54:	fffff097          	auipc	ra,0xfffff
     d58:	504080e7          	jalr	1284(ra) # 258 <sdcard_ponder>
     d5c:	001e87b7          	lui	a5,0x1e8
     d60:	48078513          	addi	a0,a5,1152 # 1e8480 <__stacktop+0x1d8480>
     d64:	00000097          	auipc	ra,0x0
     d68:	05c080e7          	jalr	92(ra) # dc0 <pause>
     d6c:	00000097          	auipc	ra,0x0
     d70:	06c080e7          	jalr	108(ra) # dd8 <sdcard_select>
     d74:	f71ff06f          	j	ce4 <sdcard_init+0xac>
     d78:	00000013          	nop
     d7c:	000047b7          	lui	a5,0x4
     d80:	5ac78513          	addi	a0,a5,1452 # 45ac <cmd16>
     d84:	00000097          	auipc	ra,0x0
     d88:	c00080e7          	jalr	-1024(ra) # 984 <sdcard_cmd>
     d8c:	00100593          	li	a1,1
     d90:	00800513          	li	a0,8
     d94:	00000097          	auipc	ra,0x0
     d98:	b3c080e7          	jalr	-1220(ra) # 8d0 <sdcard_get>
     d9c:	00050793          	mv	a5,a0
     da0:	fef407a3          	sb	a5,-17(s0)
     da4:	fffff097          	auipc	ra,0xfffff
     da8:	4b4080e7          	jalr	1204(ra) # 258 <sdcard_ponder>
     dac:	00000013          	nop
     db0:	01c12083          	lw	ra,28(sp)
     db4:	01812403          	lw	s0,24(sp)
     db8:	02010113          	addi	sp,sp,32
     dbc:	00008067          	ret

00000dc0 <pause>:
     dc0:	c0002773          	rdcycle	a4
     dc4:	c00027f3          	rdcycle	a5
     dc8:	40e787b3          	sub	a5,a5,a4
     dcc:	fea7ece3          	bltu	a5,a0,dc4 <pause+0x4>
     dd0:	00008067          	ret

00000dd4 <sdcard_idle>:
     dd4:	00008067          	ret

00000dd8 <sdcard_select>:
     dd8:	000047b7          	lui	a5,0x4
     ddc:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     de0:	00200713          	li	a4,2
     de4:	00e7a023          	sw	a4,0(a5)
     de8:	00008067          	ret

00000dec <sdcard_unselect>:
     dec:	000047b7          	lui	a5,0x4
     df0:	5d87a783          	lw	a5,1496(a5) # 45d8 <SDCARD>
     df4:	00600713          	li	a4,6
     df8:	00e7a023          	sw	a4,0(a5)
     dfc:	00008067          	ret

00000e00 <sdcard_readsector>:
     e00:	04060663          	beqz	a2,e4c <sdcard_readsector+0x4c>
     e04:	ff010113          	addi	sp,sp,-16
     e08:	00912423          	sw	s1,8(sp)
     e0c:	01212223          	sw	s2,4(sp)
     e10:	00112623          	sw	ra,12(sp)
     e14:	00050493          	mv	s1,a0
     e18:	00a60933          	add	s2,a2,a0
     e1c:	00048513          	mv	a0,s1
     e20:	00000097          	auipc	ra,0x0
     e24:	ca4080e7          	jalr	-860(ra) # ac4 <sdcard_read_sector>
     e28:	00148493          	addi	s1,s1,1
     e2c:	00050593          	mv	a1,a0
     e30:	ff2496e3          	bne	s1,s2,e1c <sdcard_readsector+0x1c>
     e34:	00c12083          	lw	ra,12(sp)
     e38:	00812483          	lw	s1,8(sp)
     e3c:	00412903          	lw	s2,4(sp)
     e40:	00100513          	li	a0,1
     e44:	01010113          	addi	sp,sp,16
     e48:	00008067          	ret
     e4c:	00000513          	li	a0,0
     e50:	00008067          	ret

00000e54 <sdcard_writesector>:
     e54:	00000513          	li	a0,0
     e58:	00008067          	ret

00000e5c <__divsi3>:
     e5c:	06054063          	bltz	a0,ebc <__umodsi3+0x10>
     e60:	0605c663          	bltz	a1,ecc <__umodsi3+0x20>

00000e64 <__udivsi3>:
     e64:	00058613          	mv	a2,a1
     e68:	00050593          	mv	a1,a0
     e6c:	fff00513          	li	a0,-1
     e70:	02060c63          	beqz	a2,ea8 <__udivsi3+0x44>
     e74:	00100693          	li	a3,1
     e78:	00b67a63          	bgeu	a2,a1,e8c <__udivsi3+0x28>
     e7c:	00c05863          	blez	a2,e8c <__udivsi3+0x28>
     e80:	00161613          	slli	a2,a2,0x1
     e84:	00169693          	slli	a3,a3,0x1
     e88:	feb66ae3          	bltu	a2,a1,e7c <__udivsi3+0x18>
     e8c:	00000513          	li	a0,0
     e90:	00c5e663          	bltu	a1,a2,e9c <__udivsi3+0x38>
     e94:	40c585b3          	sub	a1,a1,a2
     e98:	00d56533          	or	a0,a0,a3
     e9c:	0016d693          	srli	a3,a3,0x1
     ea0:	00165613          	srli	a2,a2,0x1
     ea4:	fe0696e3          	bnez	a3,e90 <__udivsi3+0x2c>
     ea8:	00008067          	ret

00000eac <__umodsi3>:
     eac:	00008293          	mv	t0,ra
     eb0:	fb5ff0ef          	jal	e64 <__udivsi3>
     eb4:	00058513          	mv	a0,a1
     eb8:	00028067          	jr	t0
     ebc:	40a00533          	neg	a0,a0
     ec0:	0005d863          	bgez	a1,ed0 <__umodsi3+0x24>
     ec4:	40b005b3          	neg	a1,a1
     ec8:	f95ff06f          	j	e5c <__divsi3>
     ecc:	40b005b3          	neg	a1,a1
     ed0:	00008293          	mv	t0,ra
     ed4:	f89ff0ef          	jal	e5c <__divsi3>
     ed8:	40a00533          	neg	a0,a0
     edc:	00028067          	jr	t0

00000ee0 <__modsi3>:
     ee0:	00008293          	mv	t0,ra
     ee4:	0005ca63          	bltz	a1,ef8 <__modsi3+0x18>
     ee8:	00054c63          	bltz	a0,f00 <__modsi3+0x20>
     eec:	f79ff0ef          	jal	e64 <__udivsi3>
     ef0:	00058513          	mv	a0,a1
     ef4:	00028067          	jr	t0
     ef8:	40b005b3          	neg	a1,a1
     efc:	fe0558e3          	bgez	a0,eec <__modsi3+0xc>
     f00:	40a00533          	neg	a0,a0
     f04:	f61ff0ef          	jal	e64 <__udivsi3>
     f08:	40b00533          	neg	a0,a1
     f0c:	00028067          	jr	t0

00000f10 <memset>:
     f10:	00c50633          	add	a2,a0,a2
     f14:	00050793          	mv	a5,a0
     f18:	00c79463          	bne	a5,a2,f20 <memset+0x10>
     f1c:	00008067          	ret
     f20:	00178793          	addi	a5,a5,1
     f24:	feb78fa3          	sb	a1,-1(a5)
     f28:	ff1ff06f          	j	f18 <memset+0x8>

00000f2c <memcpy>:
     f2c:	00000793          	li	a5,0
     f30:	00c79463          	bne	a5,a2,f38 <memcpy+0xc>
     f34:	00008067          	ret
     f38:	00f58733          	add	a4,a1,a5
     f3c:	00074683          	lbu	a3,0(a4)
     f40:	00f50733          	add	a4,a0,a5
     f44:	00178793          	addi	a5,a5,1
     f48:	00d70023          	sb	a3,0(a4)
     f4c:	fe5ff06f          	j	f30 <memcpy+0x4>

00000f50 <strlen>:
     f50:	00000793          	li	a5,0
     f54:	00f50733          	add	a4,a0,a5
     f58:	00074703          	lbu	a4,0(a4)
     f5c:	00071663          	bnez	a4,f68 <strlen+0x18>
     f60:	00078513          	mv	a0,a5
     f64:	00008067          	ret
     f68:	00178793          	addi	a5,a5,1
     f6c:	fe9ff06f          	j	f54 <strlen+0x4>

00000f70 <strncmp>:
     f70:	00000793          	li	a5,0
     f74:	00c79663          	bne	a5,a2,f80 <strncmp+0x10>
     f78:	00000513          	li	a0,0
     f7c:	00008067          	ret
     f80:	00f50733          	add	a4,a0,a5
     f84:	00074683          	lbu	a3,0(a4)
     f88:	00f58733          	add	a4,a1,a5
     f8c:	00074703          	lbu	a4,0(a4)
     f90:	00e6e863          	bltu	a3,a4,fa0 <strncmp+0x30>
     f94:	00d76a63          	bltu	a4,a3,fa8 <strncmp+0x38>
     f98:	00178793          	addi	a5,a5,1
     f9c:	fd9ff06f          	j	f74 <strncmp+0x4>
     fa0:	fff00513          	li	a0,-1
     fa4:	00008067          	ret
     fa8:	00100513          	li	a0,1
     fac:	00008067          	ret

00000fb0 <oled_wait>:
     fb0:	00000013          	nop
     fb4:	00000013          	nop
     fb8:	00000013          	nop
     fbc:	00000013          	nop
     fc0:	00000013          	nop
     fc4:	00000013          	nop
     fc8:	00000013          	nop
     fcc:	00008067          	ret

00000fd0 <oled_init_mode>:
     fd0:	000047b7          	lui	a5,0x4
     fd4:	5dc7a703          	lw	a4,1500(a5) # 45dc <OLED_RST>
     fd8:	fe010113          	addi	sp,sp,-32
     fdc:	00112e23          	sw	ra,28(sp)
     fe0:	00812c23          	sw	s0,24(sp)
     fe4:	00072023          	sw	zero,0(a4)
     fe8:	00040737          	lui	a4,0x40
     fec:	00000013          	nop
     ff0:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
     ff4:	fe071ce3          	bnez	a4,fec <oled_init_mode+0x1c>
     ff8:	5dc7a703          	lw	a4,1500(a5)
     ffc:	00100693          	li	a3,1
    1000:	00d72023          	sw	a3,0(a4)
    1004:	00040737          	lui	a4,0x40
    1008:	00000013          	nop
    100c:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
    1010:	fe071ce3          	bnez	a4,1008 <oled_init_mode+0x38>
    1014:	5dc7a783          	lw	a5,1500(a5)
    1018:	0007a023          	sw	zero,0(a5)
    101c:	000407b7          	lui	a5,0x40
    1020:	00000013          	nop
    1024:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
    1028:	fe079ce3          	bnez	a5,1020 <oled_init_mode+0x50>
    102c:	00004737          	lui	a4,0x4
    1030:	5e072783          	lw	a5,1504(a4) # 45e0 <OLED>
    1034:	2af00693          	li	a3,687
    1038:	00d7a023          	sw	a3,0(a5)
    103c:	000407b7          	lui	a5,0x40
    1040:	00000013          	nop
    1044:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
    1048:	fe079ce3          	bnez	a5,1040 <oled_init_mode+0x70>
    104c:	5e072403          	lw	s0,1504(a4)
    1050:	2a000793          	li	a5,672
    1054:	00a12623          	sw	a0,12(sp)
    1058:	00f42023          	sw	a5,0(s0)
    105c:	00000097          	auipc	ra,0x0
    1060:	f54080e7          	jalr	-172(ra) # fb0 <oled_wait>
    1064:	00c12503          	lw	a0,12(sp)
    1068:	4a000793          	li	a5,1184
    106c:	00050463          	beqz	a0,1074 <oled_init_mode+0xa4>
    1070:	42000793          	li	a5,1056
    1074:	00f42023          	sw	a5,0(s0)
    1078:	00000097          	auipc	ra,0x0
    107c:	f38080e7          	jalr	-200(ra) # fb0 <oled_wait>
    1080:	2fd00793          	li	a5,765
    1084:	00f42023          	sw	a5,0(s0)
    1088:	00000097          	auipc	ra,0x0
    108c:	f28080e7          	jalr	-216(ra) # fb0 <oled_wait>
    1090:	4b100793          	li	a5,1201
    1094:	00f42023          	sw	a5,0(s0)
    1098:	00000097          	auipc	ra,0x0
    109c:	f18080e7          	jalr	-232(ra) # fb0 <oled_wait>
    10a0:	2a200793          	li	a5,674
    10a4:	00f42023          	sw	a5,0(s0)
    10a8:	00000097          	auipc	ra,0x0
    10ac:	f08080e7          	jalr	-248(ra) # fb0 <oled_wait>
    10b0:	40000793          	li	a5,1024
    10b4:	00f42023          	sw	a5,0(s0)
    10b8:	01812403          	lw	s0,24(sp)
    10bc:	01c12083          	lw	ra,28(sp)
    10c0:	02010113          	addi	sp,sp,32
    10c4:	00000317          	auipc	t1,0x0
    10c8:	eec30067          	jr	-276(t1) # fb0 <oled_wait>

000010cc <oled_init>:
    10cc:	00000513          	li	a0,0
    10d0:	00000317          	auipc	t1,0x0
    10d4:	f0030067          	jr	-256(t1) # fd0 <oled_init_mode>

000010d8 <oled_fullscreen>:
    10d8:	ff010113          	addi	sp,sp,-16
    10dc:	000047b7          	lui	a5,0x4
    10e0:	00812423          	sw	s0,8(sp)
    10e4:	5e07a403          	lw	s0,1504(a5) # 45e0 <OLED>
    10e8:	00112623          	sw	ra,12(sp)
    10ec:	00912223          	sw	s1,4(sp)
    10f0:	01212023          	sw	s2,0(sp)
    10f4:	21500793          	li	a5,533
    10f8:	00f42023          	sw	a5,0(s0)
    10fc:	40000913          	li	s2,1024
    1100:	00000097          	auipc	ra,0x0
    1104:	eb0080e7          	jalr	-336(ra) # fb0 <oled_wait>
    1108:	47f00493          	li	s1,1151
    110c:	01242023          	sw	s2,0(s0)
    1110:	00000097          	auipc	ra,0x0
    1114:	ea0080e7          	jalr	-352(ra) # fb0 <oled_wait>
    1118:	00942023          	sw	s1,0(s0)
    111c:	00000097          	auipc	ra,0x0
    1120:	e94080e7          	jalr	-364(ra) # fb0 <oled_wait>
    1124:	27500793          	li	a5,629
    1128:	00f42023          	sw	a5,0(s0)
    112c:	00000097          	auipc	ra,0x0
    1130:	e84080e7          	jalr	-380(ra) # fb0 <oled_wait>
    1134:	01242023          	sw	s2,0(s0)
    1138:	00000097          	auipc	ra,0x0
    113c:	e78080e7          	jalr	-392(ra) # fb0 <oled_wait>
    1140:	00942023          	sw	s1,0(s0)
    1144:	00000097          	auipc	ra,0x0
    1148:	e6c080e7          	jalr	-404(ra) # fb0 <oled_wait>
    114c:	25c00793          	li	a5,604
    1150:	00f42023          	sw	a5,0(s0)
    1154:	00812403          	lw	s0,8(sp)
    1158:	00c12083          	lw	ra,12(sp)
    115c:	00412483          	lw	s1,4(sp)
    1160:	00012903          	lw	s2,0(sp)
    1164:	01010113          	addi	sp,sp,16
    1168:	00000317          	auipc	t1,0x0
    116c:	e4830067          	jr	-440(t1) # fb0 <oled_wait>

00001170 <oled_wait>:
    1170:	00000013          	nop
    1174:	00000013          	nop
    1178:	00000013          	nop
    117c:	00000013          	nop
    1180:	00000013          	nop
    1184:	00000013          	nop
    1188:	00000013          	nop
    118c:	00008067          	ret

00001190 <display_framebuffer>:
    1190:	00005537          	lui	a0,0x5
    1194:	8cc50513          	addi	a0,a0,-1844 # 48cc <framebuffer>
    1198:	00008067          	ret

0000119c <display_set_cursor>:
    119c:	000057b7          	lui	a5,0x5
    11a0:	8aa7a623          	sw	a0,-1876(a5) # 48ac <cursor_x>
    11a4:	000057b7          	lui	a5,0x5
    11a8:	8ab7a423          	sw	a1,-1880(a5) # 48a8 <cursor_y>
    11ac:	00008067          	ret

000011b0 <display_set_front_back_color>:
    11b0:	000057b7          	lui	a5,0x5
    11b4:	8aa782a3          	sb	a0,-1883(a5) # 48a5 <front_color>
    11b8:	000057b7          	lui	a5,0x5
    11bc:	8ab78223          	sb	a1,-1884(a5) # 48a4 <back_color>
    11c0:	00008067          	ret

000011c4 <display_putchar>:
    11c4:	00a00793          	li	a5,10
    11c8:	00005737          	lui	a4,0x5
    11cc:	02f51663          	bne	a0,a5,11f8 <display_putchar+0x34>
    11d0:	8a072623          	sw	zero,-1876(a4) # 48ac <cursor_x>
    11d4:	00005737          	lui	a4,0x5
    11d8:	8a872783          	lw	a5,-1880(a4) # 48a8 <cursor_y>
    11dc:	00878793          	addi	a5,a5,8
    11e0:	8af72423          	sw	a5,-1880(a4)
    11e4:	07f00713          	li	a4,127
    11e8:	10f75263          	bge	a4,a5,12ec <display_putchar+0x128>
    11ec:	000057b7          	lui	a5,0x5
    11f0:	8a07a423          	sw	zero,-1880(a5) # 48a8 <cursor_y>
    11f4:	00008067          	ret
    11f8:	01f00793          	li	a5,31
    11fc:	0ca7d063          	bge	a5,a0,12bc <display_putchar+0xf8>
    1200:	000057b7          	lui	a5,0x5
    1204:	8a87a783          	lw	a5,-1880(a5) # 48a8 <cursor_y>
    1208:	07800693          	li	a3,120
    120c:	00800593          	li	a1,8
    1210:	00f6d663          	bge	a3,a5,121c <display_putchar+0x58>
    1214:	08000593          	li	a1,128
    1218:	40f585b3          	sub	a1,a1,a5
    121c:	8ac72683          	lw	a3,-1876(a4)
    1220:	07b00613          	li	a2,123
    1224:	00500813          	li	a6,5
    1228:	00d65663          	bge	a2,a3,1234 <display_putchar+0x70>
    122c:	08000813          	li	a6,128
    1230:	40d80833          	sub	a6,a6,a3
    1234:	00005637          	lui	a2,0x5
    1238:	8a464283          	lbu	t0,-1884(a2) # 48a4 <back_color>
    123c:	00005637          	lui	a2,0x5
    1240:	8a564383          	lbu	t2,-1883(a2) # 48a5 <front_color>
    1244:	00005637          	lui	a2,0x5
    1248:	8cc60613          	addi	a2,a2,-1844 # 48cc <framebuffer>
    124c:	00c787b3          	add	a5,a5,a2
    1250:	00769693          	slli	a3,a3,0x7
    1254:	00d787b3          	add	a5,a5,a3
    1258:	00004637          	lui	a2,0x4
    125c:	00251693          	slli	a3,a0,0x2
    1260:	68c60613          	addi	a2,a2,1676 # 468c <font>
    1264:	00a686b3          	add	a3,a3,a0
    1268:	00c686b3          	add	a3,a3,a2
    126c:	00100f93          	li	t6,1
    1270:	00000613          	li	a2,0
    1274:	04b65463          	bge	a2,a1,12bc <display_putchar+0xf8>
    1278:	00cf9f33          	sll	t5,t6,a2
    127c:	00f60333          	add	t1,a2,a5
    1280:	00068893          	mv	a7,a3
    1284:	00000513          	li	a0,0
    1288:	0280006f          	j	12b0 <display_putchar+0xec>
    128c:	f608ce03          	lbu	t3,-160(a7)
    1290:	00038e93          	mv	t4,t2
    1294:	01ee7e33          	and	t3,t3,t5
    1298:	000e1463          	bnez	t3,12a0 <display_putchar+0xdc>
    129c:	00028e93          	mv	t4,t0
    12a0:	01d30023          	sb	t4,0(t1)
    12a4:	00150513          	addi	a0,a0,1
    12a8:	08030313          	addi	t1,t1,128
    12ac:	00188893          	addi	a7,a7,1
    12b0:	fd054ee3          	blt	a0,a6,128c <display_putchar+0xc8>
    12b4:	00160613          	addi	a2,a2,1
    12b8:	fbdff06f          	j	1274 <display_putchar+0xb0>
    12bc:	8ac72783          	lw	a5,-1876(a4)
    12c0:	07f00693          	li	a3,127
    12c4:	00578793          	addi	a5,a5,5
    12c8:	00f6c663          	blt	a3,a5,12d4 <display_putchar+0x110>
    12cc:	8af72623          	sw	a5,-1876(a4)
    12d0:	00008067          	ret
    12d4:	8a072623          	sw	zero,-1876(a4)
    12d8:	00005737          	lui	a4,0x5
    12dc:	8a872783          	lw	a5,-1880(a4) # 48a8 <cursor_y>
    12e0:	00878793          	addi	a5,a5,8
    12e4:	8af72423          	sw	a5,-1880(a4)
    12e8:	f0f6c2e3          	blt	a3,a5,11ec <display_putchar+0x28>
    12ec:	00008067          	ret

000012f0 <display_refresh>:
    12f0:	fe010113          	addi	sp,sp,-32
    12f4:	000047b7          	lui	a5,0x4
    12f8:	01212823          	sw	s2,16(sp)
    12fc:	5e07a903          	lw	s2,1504(a5) # 45e0 <OLED>
    1300:	01312623          	sw	s3,12(sp)
    1304:	000059b7          	lui	s3,0x5
    1308:	00912a23          	sw	s1,20(sp)
    130c:	01412423          	sw	s4,8(sp)
    1310:	00112e23          	sw	ra,28(sp)
    1314:	00812c23          	sw	s0,24(sp)
    1318:	00000493          	li	s1,0
    131c:	8cc98993          	addi	s3,s3,-1844 # 48cc <framebuffer>
    1320:	00004a37          	lui	s4,0x4
    1324:	013487b3          	add	a5,s1,s3
    1328:	0007c403          	lbu	s0,0(a5)
    132c:	00148493          	addi	s1,s1,1
    1330:	00245413          	srli	s0,s0,0x2
    1334:	40046413          	ori	s0,s0,1024
    1338:	00892023          	sw	s0,0(s2)
    133c:	00000097          	auipc	ra,0x0
    1340:	e34080e7          	jalr	-460(ra) # 1170 <oled_wait>
    1344:	00892023          	sw	s0,0(s2)
    1348:	00000097          	auipc	ra,0x0
    134c:	e28080e7          	jalr	-472(ra) # 1170 <oled_wait>
    1350:	00892023          	sw	s0,0(s2)
    1354:	00000097          	auipc	ra,0x0
    1358:	e1c080e7          	jalr	-484(ra) # 1170 <oled_wait>
    135c:	fd4494e3          	bne	s1,s4,1324 <display_refresh+0x34>
    1360:	01c12083          	lw	ra,28(sp)
    1364:	01812403          	lw	s0,24(sp)
    1368:	01412483          	lw	s1,20(sp)
    136c:	01012903          	lw	s2,16(sp)
    1370:	00c12983          	lw	s3,12(sp)
    1374:	00812a03          	lw	s4,8(sp)
    1378:	02010113          	addi	sp,sp,32
    137c:	00008067          	ret

00001380 <print_string>:
    1380:	ff010113          	addi	sp,sp,-16
    1384:	00812423          	sw	s0,8(sp)
    1388:	00912223          	sw	s1,4(sp)
    138c:	00112623          	sw	ra,12(sp)
    1390:	00050413          	mv	s0,a0
    1394:	000054b7          	lui	s1,0x5
    1398:	00044503          	lbu	a0,0(s0)
    139c:	00051c63          	bnez	a0,13b4 <print_string+0x34>
    13a0:	00c12083          	lw	ra,12(sp)
    13a4:	00812403          	lw	s0,8(sp)
    13a8:	00412483          	lw	s1,4(sp)
    13ac:	01010113          	addi	sp,sp,16
    13b0:	00008067          	ret
    13b4:	8b04a783          	lw	a5,-1872(s1) # 48b0 <f_putchar>
    13b8:	00140413          	addi	s0,s0,1
    13bc:	000780e7          	jalr	a5
    13c0:	fd9ff06f          	j	1398 <print_string+0x18>

000013c4 <print_dec>:
    13c4:	ef010113          	addi	sp,sp,-272
    13c8:	10812423          	sw	s0,264(sp)
    13cc:	10912223          	sw	s1,260(sp)
    13d0:	10112623          	sw	ra,268(sp)
    13d4:	11212023          	sw	s2,256(sp)
    13d8:	00050413          	mv	s0,a0
    13dc:	000054b7          	lui	s1,0x5
    13e0:	08045063          	bgez	s0,1460 <print_dec+0x9c>
    13e4:	8b04a783          	lw	a5,-1872(s1) # 48b0 <f_putchar>
    13e8:	02d00513          	li	a0,45
    13ec:	40800433          	neg	s0,s0
    13f0:	000780e7          	jalr	a5
    13f4:	fedff06f          	j	13e0 <print_dec+0x1c>
    13f8:	00040513          	mv	a0,s0
    13fc:	00a00593          	li	a1,10
    1400:	00000097          	auipc	ra,0x0
    1404:	a5c080e7          	jalr	-1444(ra) # e5c <__divsi3>
    1408:	00251793          	slli	a5,a0,0x2
    140c:	00f507b3          	add	a5,a0,a5
    1410:	00179793          	slli	a5,a5,0x1
    1414:	40f40433          	sub	s0,s0,a5
    1418:	00148493          	addi	s1,s1,1
    141c:	fe848fa3          	sb	s0,-1(s1)
    1420:	00050413          	mv	s0,a0
    1424:	fc041ae3          	bnez	s0,13f8 <print_dec+0x34>
    1428:	fd2488e3          	beq	s1,s2,13f8 <print_dec+0x34>
    142c:	00005437          	lui	s0,0x5
    1430:	fff4c503          	lbu	a0,-1(s1)
    1434:	8b042783          	lw	a5,-1872(s0) # 48b0 <f_putchar>
    1438:	fff48493          	addi	s1,s1,-1
    143c:	03050513          	addi	a0,a0,48
    1440:	000780e7          	jalr	a5
    1444:	ff2496e3          	bne	s1,s2,1430 <print_dec+0x6c>
    1448:	10c12083          	lw	ra,268(sp)
    144c:	10812403          	lw	s0,264(sp)
    1450:	10412483          	lw	s1,260(sp)
    1454:	10012903          	lw	s2,256(sp)
    1458:	11010113          	addi	sp,sp,272
    145c:	00008067          	ret
    1460:	00010493          	mv	s1,sp
    1464:	00010913          	mv	s2,sp
    1468:	fbdff06f          	j	1424 <print_dec+0x60>

0000146c <print_hex_digits>:
    146c:	fe010113          	addi	sp,sp,-32
    1470:	00812c23          	sw	s0,24(sp)
    1474:	00912a23          	sw	s1,20(sp)
    1478:	fff58413          	addi	s0,a1,-1
    147c:	000044b7          	lui	s1,0x4
    1480:	01212823          	sw	s2,16(sp)
    1484:	01312623          	sw	s3,12(sp)
    1488:	00112e23          	sw	ra,28(sp)
    148c:	00050993          	mv	s3,a0
    1490:	00241413          	slli	s0,s0,0x2
    1494:	64448493          	addi	s1,s1,1604 # 4644 <LEDS+0x60>
    1498:	00005937          	lui	s2,0x5
    149c:	02045063          	bgez	s0,14bc <print_hex_digits+0x50>
    14a0:	01c12083          	lw	ra,28(sp)
    14a4:	01812403          	lw	s0,24(sp)
    14a8:	01412483          	lw	s1,20(sp)
    14ac:	01012903          	lw	s2,16(sp)
    14b0:	00c12983          	lw	s3,12(sp)
    14b4:	02010113          	addi	sp,sp,32
    14b8:	00008067          	ret
    14bc:	0089d7b3          	srl	a5,s3,s0
    14c0:	00f7f793          	andi	a5,a5,15
    14c4:	00f487b3          	add	a5,s1,a5
    14c8:	8b092703          	lw	a4,-1872(s2) # 48b0 <f_putchar>
    14cc:	0007c503          	lbu	a0,0(a5)
    14d0:	ffc40413          	addi	s0,s0,-4
    14d4:	000700e7          	jalr	a4
    14d8:	fc5ff06f          	j	149c <print_hex_digits+0x30>

000014dc <print_hex>:
    14dc:	00800593          	li	a1,8
    14e0:	00000317          	auipc	t1,0x0
    14e4:	f8c30067          	jr	-116(t1) # 146c <print_hex_digits>

000014e8 <printf>:
    14e8:	fb010113          	addi	sp,sp,-80
    14ec:	04f12223          	sw	a5,68(sp)
    14f0:	03410793          	addi	a5,sp,52
    14f4:	02812423          	sw	s0,40(sp)
    14f8:	02912223          	sw	s1,36(sp)
    14fc:	03212023          	sw	s2,32(sp)
    1500:	01312e23          	sw	s3,28(sp)
    1504:	01412c23          	sw	s4,24(sp)
    1508:	01512a23          	sw	s5,20(sp)
    150c:	02112623          	sw	ra,44(sp)
    1510:	01612823          	sw	s6,16(sp)
    1514:	00050413          	mv	s0,a0
    1518:	02b12a23          	sw	a1,52(sp)
    151c:	02c12c23          	sw	a2,56(sp)
    1520:	02d12e23          	sw	a3,60(sp)
    1524:	04e12023          	sw	a4,64(sp)
    1528:	05012423          	sw	a6,72(sp)
    152c:	05112623          	sw	a7,76(sp)
    1530:	00f12623          	sw	a5,12(sp)
    1534:	02500913          	li	s2,37
    1538:	000059b7          	lui	s3,0x5
    153c:	06400493          	li	s1,100
    1540:	07300a13          	li	s4,115
    1544:	06200a93          	li	s5,98
    1548:	00044503          	lbu	a0,0(s0)
    154c:	02051663          	bnez	a0,1578 <printf+0x90>
    1550:	02c12083          	lw	ra,44(sp)
    1554:	02812403          	lw	s0,40(sp)
    1558:	02412483          	lw	s1,36(sp)
    155c:	02012903          	lw	s2,32(sp)
    1560:	01c12983          	lw	s3,28(sp)
    1564:	01812a03          	lw	s4,24(sp)
    1568:	01412a83          	lw	s5,20(sp)
    156c:	01012b03          	lw	s6,16(sp)
    1570:	05010113          	addi	sp,sp,80
    1574:	00008067          	ret
    1578:	0d251c63          	bne	a0,s2,1650 <printf+0x168>
    157c:	00144503          	lbu	a0,1(s0)
    1580:	00140b13          	addi	s6,s0,1
    1584:	08950863          	beq	a0,s1,1614 <printf+0x12c>
    1588:	02a4e063          	bltu	s1,a0,15a8 <printf+0xc0>
    158c:	07550463          	beq	a0,s5,15f4 <printf+0x10c>
    1590:	06300793          	li	a5,99
    1594:	08f50e63          	beq	a0,a5,1630 <printf+0x148>
    1598:	000057b7          	lui	a5,0x5
    159c:	8b07a783          	lw	a5,-1872(a5) # 48b0 <f_putchar>
    15a0:	000780e7          	jalr	a5
    15a4:	0440006f          	j	15e8 <printf+0x100>
    15a8:	03450463          	beq	a0,s4,15d0 <printf+0xe8>
    15ac:	07800793          	li	a5,120
    15b0:	fef514e3          	bne	a0,a5,1598 <printf+0xb0>
    15b4:	00c12783          	lw	a5,12(sp)
    15b8:	0007a503          	lw	a0,0(a5)
    15bc:	00478713          	addi	a4,a5,4
    15c0:	00e12623          	sw	a4,12(sp)
    15c4:	00000097          	auipc	ra,0x0
    15c8:	f18080e7          	jalr	-232(ra) # 14dc <print_hex>
    15cc:	01c0006f          	j	15e8 <printf+0x100>
    15d0:	00c12783          	lw	a5,12(sp)
    15d4:	0007a503          	lw	a0,0(a5)
    15d8:	00478713          	addi	a4,a5,4
    15dc:	00e12623          	sw	a4,12(sp)
    15e0:	00000097          	auipc	ra,0x0
    15e4:	da0080e7          	jalr	-608(ra) # 1380 <print_string>
    15e8:	000b0413          	mv	s0,s6
    15ec:	00140413          	addi	s0,s0,1
    15f0:	f59ff06f          	j	1548 <printf+0x60>
    15f4:	00c12783          	lw	a5,12(sp)
    15f8:	00200593          	li	a1,2
    15fc:	0007a503          	lw	a0,0(a5)
    1600:	00478713          	addi	a4,a5,4
    1604:	00e12623          	sw	a4,12(sp)
    1608:	00000097          	auipc	ra,0x0
    160c:	e64080e7          	jalr	-412(ra) # 146c <print_hex_digits>
    1610:	fd9ff06f          	j	15e8 <printf+0x100>
    1614:	00c12783          	lw	a5,12(sp)
    1618:	0007a503          	lw	a0,0(a5)
    161c:	00478713          	addi	a4,a5,4
    1620:	00e12623          	sw	a4,12(sp)
    1624:	00000097          	auipc	ra,0x0
    1628:	da0080e7          	jalr	-608(ra) # 13c4 <print_dec>
    162c:	fbdff06f          	j	15e8 <printf+0x100>
    1630:	000057b7          	lui	a5,0x5
    1634:	8b07a703          	lw	a4,-1872(a5) # 48b0 <f_putchar>
    1638:	00c12783          	lw	a5,12(sp)
    163c:	0007a503          	lw	a0,0(a5)
    1640:	00478693          	addi	a3,a5,4
    1644:	00d12623          	sw	a3,12(sp)
    1648:	000700e7          	jalr	a4
    164c:	f9dff06f          	j	15e8 <printf+0x100>
    1650:	8b09a783          	lw	a5,-1872(s3) # 48b0 <f_putchar>
    1654:	000780e7          	jalr	a5
    1658:	f95ff06f          	j	15ec <printf+0x104>

0000165c <__mulsi3>:
    165c:	00050793          	mv	a5,a0
    1660:	00000513          	li	a0,0
    1664:	00079463          	bnez	a5,166c <__mulsi3+0x10>
    1668:	00008067          	ret
    166c:	01f79693          	slli	a3,a5,0x1f
    1670:	41f6d713          	srai	a4,a3,0x1f
    1674:	00b77733          	and	a4,a4,a1
    1678:	00e50533          	add	a0,a0,a4
    167c:	0017d793          	srli	a5,a5,0x1
    1680:	00159593          	slli	a1,a1,0x1
    1684:	fe1ff06f          	j	1664 <__mulsi3+0x8>

00001688 <fat_list_insert_last>:
    1688:	00452783          	lw	a5,4(a0)
    168c:	04079263          	bnez	a5,16d0 <fat_list_insert_last+0x48>
    1690:	00052783          	lw	a5,0(a0)
    1694:	00079c63          	bnez	a5,16ac <fat_list_insert_last+0x24>
    1698:	00b52023          	sw	a1,0(a0)
    169c:	00b52223          	sw	a1,4(a0)
    16a0:	0005a023          	sw	zero,0(a1)
    16a4:	0005a223          	sw	zero,4(a1)
    16a8:	00008067          	ret
    16ac:	0007a703          	lw	a4,0(a5)
    16b0:	00f5a223          	sw	a5,4(a1)
    16b4:	00e5a023          	sw	a4,0(a1)
    16b8:	00071863          	bnez	a4,16c8 <fat_list_insert_last+0x40>
    16bc:	00b52023          	sw	a1,0(a0)
    16c0:	00b7a023          	sw	a1,0(a5)
    16c4:	00008067          	ret
    16c8:	00b72223          	sw	a1,4(a4)
    16cc:	ff5ff06f          	j	16c0 <fat_list_insert_last+0x38>
    16d0:	0047a703          	lw	a4,4(a5)
    16d4:	00f5a023          	sw	a5,0(a1)
    16d8:	00e5a223          	sw	a4,4(a1)
    16dc:	00071863          	bnez	a4,16ec <fat_list_insert_last+0x64>
    16e0:	00b52223          	sw	a1,4(a0)
    16e4:	00b7a223          	sw	a1,4(a5)
    16e8:	00008067          	ret
    16ec:	00b72023          	sw	a1,0(a4)
    16f0:	ff5ff06f          	j	16e4 <fat_list_insert_last+0x5c>

000016f4 <FileString_StrCmpNoCase>:
    16f4:	00050e93          	mv	t4,a0
    16f8:	00000793          	li	a5,0
    16fc:	01900e13          	li	t3,25
    1700:	00c79663          	bne	a5,a2,170c <FileString_StrCmpNoCase+0x18>
    1704:	00000513          	li	a0,0
    1708:	00008067          	ret
    170c:	00fe8733          	add	a4,t4,a5
    1710:	00074803          	lbu	a6,0(a4)
    1714:	00f58733          	add	a4,a1,a5
    1718:	00074883          	lbu	a7,0(a4)
    171c:	fbf80713          	addi	a4,a6,-65
    1720:	0ff77713          	zext.b	a4,a4
    1724:	00080693          	mv	a3,a6
    1728:	00ee6663          	bltu	t3,a4,1734 <FileString_StrCmpNoCase+0x40>
    172c:	02080693          	addi	a3,a6,32
    1730:	0ff6f693          	zext.b	a3,a3
    1734:	fbf88313          	addi	t1,a7,-65
    1738:	0ff37313          	zext.b	t1,t1
    173c:	00088713          	mv	a4,a7
    1740:	006e6663          	bltu	t3,t1,174c <FileString_StrCmpNoCase+0x58>
    1744:	02088713          	addi	a4,a7,32
    1748:	0ff77713          	zext.b	a4,a4
    174c:	40e68533          	sub	a0,a3,a4
    1750:	00e69863          	bne	a3,a4,1760 <FileString_StrCmpNoCase+0x6c>
    1754:	00178793          	addi	a5,a5,1
    1758:	00088463          	beqz	a7,1760 <FileString_StrCmpNoCase+0x6c>
    175c:	fa0812e3          	bnez	a6,1700 <FileString_StrCmpNoCase+0xc>
    1760:	00008067          	ret

00001764 <FileString_GetExtension>:
    1764:	00050793          	mv	a5,a0
    1768:	fff00713          	li	a4,-1
    176c:	02e00613          	li	a2,46
    1770:	0007c683          	lbu	a3,0(a5)
    1774:	00069663          	bnez	a3,1780 <FileString_GetExtension+0x1c>
    1778:	00070513          	mv	a0,a4
    177c:	00008067          	ret
    1780:	00c69463          	bne	a3,a2,1788 <FileString_GetExtension+0x24>
    1784:	40a78733          	sub	a4,a5,a0
    1788:	00178793          	addi	a5,a5,1
    178c:	fe5ff06f          	j	1770 <FileString_GetExtension+0xc>

00001790 <fatfs_fat_writeback>:
    1790:	00059e63          	bnez	a1,17ac <fatfs_fat_writeback+0x1c>
    1794:	00000513          	li	a0,0
    1798:	00008067          	ret
    179c:	00000513          	li	a0,0
    17a0:	01c12083          	lw	ra,28(sp)
    17a4:	02010113          	addi	sp,sp,32
    17a8:	00008067          	ret
    17ac:	2045a783          	lw	a5,516(a1)
    17b0:	04078e63          	beqz	a5,180c <fatfs_fat_writeback+0x7c>
    17b4:	03852683          	lw	a3,56(a0)
    17b8:	00050793          	mv	a5,a0
    17bc:	04068663          	beqz	a3,1808 <fatfs_fat_writeback+0x78>
    17c0:	0147a703          	lw	a4,20(a5)
    17c4:	2005a503          	lw	a0,512(a1)
    17c8:	0207a803          	lw	a6,32(a5)
    17cc:	00100613          	li	a2,1
    17d0:	fe010113          	addi	sp,sp,-32
    17d4:	40e607b3          	sub	a5,a2,a4
    17d8:	00112e23          	sw	ra,28(sp)
    17dc:	00a787b3          	add	a5,a5,a0
    17e0:	00f87663          	bgeu	a6,a5,17ec <fatfs_fat_writeback+0x5c>
    17e4:	01070733          	add	a4,a4,a6
    17e8:	40a70633          	sub	a2,a4,a0
    17ec:	00b12623          	sw	a1,12(sp)
    17f0:	000680e7          	jalr	a3
    17f4:	fa0504e3          	beqz	a0,179c <fatfs_fat_writeback+0xc>
    17f8:	00c12583          	lw	a1,12(sp)
    17fc:	00100513          	li	a0,1
    1800:	2005a223          	sw	zero,516(a1)
    1804:	f9dff06f          	j	17a0 <fatfs_fat_writeback+0x10>
    1808:	2005a223          	sw	zero,516(a1)
    180c:	00100513          	li	a0,1
    1810:	00008067          	ret

00001814 <fatfs_fat_read_sector>:
    1814:	fe010113          	addi	sp,sp,-32
    1818:	01212823          	sw	s2,16(sp)
    181c:	25452903          	lw	s2,596(a0)
    1820:	00812c23          	sw	s0,24(sp)
    1824:	00112e23          	sw	ra,28(sp)
    1828:	00912a23          	sw	s1,20(sp)
    182c:	01312623          	sw	s3,12(sp)
    1830:	00000413          	li	s0,0
    1834:	04091463          	bnez	s2,187c <fatfs_fat_read_sector+0x68>
    1838:	25452783          	lw	a5,596(a0)
    183c:	00058493          	mv	s1,a1
    1840:	00050993          	mv	s3,a0
    1844:	20f42623          	sw	a5,524(s0)
    1848:	20442783          	lw	a5,516(s0)
    184c:	24852a23          	sw	s0,596(a0)
    1850:	08079863          	bnez	a5,18e0 <fatfs_fat_read_sector+0xcc>
    1854:	0349a783          	lw	a5,52(s3)
    1858:	20942023          	sw	s1,512(s0)
    185c:	00100613          	li	a2,1
    1860:	00040593          	mv	a1,s0
    1864:	00048513          	mv	a0,s1
    1868:	000780e7          	jalr	a5
    186c:	08051463          	bnez	a0,18f4 <fatfs_fat_read_sector+0xe0>
    1870:	fff00793          	li	a5,-1
    1874:	20f42023          	sw	a5,512(s0)
    1878:	0480006f          	j	18c0 <fatfs_fat_read_sector+0xac>
    187c:	20092783          	lw	a5,512(s2)
    1880:	00f5e663          	bltu	a1,a5,188c <fatfs_fat_read_sector+0x78>
    1884:	00178713          	addi	a4,a5,1
    1888:	02e5e463          	bltu	a1,a4,18b0 <fatfs_fat_read_sector+0x9c>
    188c:	20c92783          	lw	a5,524(s2)
    1890:	00079663          	bnez	a5,189c <fatfs_fat_read_sector+0x88>
    1894:	00040a63          	beqz	s0,18a8 <fatfs_fat_read_sector+0x94>
    1898:	20042623          	sw	zero,524(s0)
    189c:	00090413          	mv	s0,s2
    18a0:	20c92903          	lw	s2,524(s2)
    18a4:	f91ff06f          	j	1834 <fatfs_fat_read_sector+0x20>
    18a8:	24052a23          	sw	zero,596(a0)
    18ac:	ff1ff06f          	j	189c <fatfs_fat_read_sector+0x88>
    18b0:	40f585b3          	sub	a1,a1,a5
    18b4:	00959593          	slli	a1,a1,0x9
    18b8:	00b905b3          	add	a1,s2,a1
    18bc:	20b92423          	sw	a1,520(s2)
    18c0:	01c12083          	lw	ra,28(sp)
    18c4:	01812403          	lw	s0,24(sp)
    18c8:	01412483          	lw	s1,20(sp)
    18cc:	00c12983          	lw	s3,12(sp)
    18d0:	00090513          	mv	a0,s2
    18d4:	01012903          	lw	s2,16(sp)
    18d8:	02010113          	addi	sp,sp,32
    18dc:	00008067          	ret
    18e0:	00040593          	mv	a1,s0
    18e4:	00000097          	auipc	ra,0x0
    18e8:	eac080e7          	jalr	-340(ra) # 1790 <fatfs_fat_writeback>
    18ec:	f60514e3          	bnez	a0,1854 <fatfs_fat_read_sector+0x40>
    18f0:	fd1ff06f          	j	18c0 <fatfs_fat_read_sector+0xac>
    18f4:	20842423          	sw	s0,520(s0)
    18f8:	00040913          	mv	s2,s0
    18fc:	fc5ff06f          	j	18c0 <fatfs_fat_read_sector+0xac>

00001900 <_allocate_file>:
    1900:	000057b7          	lui	a5,0x5
    1904:	8b478793          	addi	a5,a5,-1868 # 48b4 <_free_file_list>
    1908:	0007a583          	lw	a1,0(a5)
    190c:	06058263          	beqz	a1,1970 <_allocate_file+0x70>
    1910:	0005a703          	lw	a4,0(a1)
    1914:	fe010113          	addi	sp,sp,-32
    1918:	00112e23          	sw	ra,28(sp)
    191c:	0045a683          	lw	a3,4(a1)
    1920:	04071063          	bnez	a4,1960 <_allocate_file+0x60>
    1924:	00d7a023          	sw	a3,0(a5)
    1928:	0045a683          	lw	a3,4(a1)
    192c:	02069e63          	bnez	a3,1968 <_allocate_file+0x68>
    1930:	00e7a223          	sw	a4,4(a5)
    1934:	00005537          	lui	a0,0x5
    1938:	8bc50513          	addi	a0,a0,-1860 # 48bc <_open_file_list>
    193c:	00b12623          	sw	a1,12(sp)
    1940:	00000097          	auipc	ra,0x0
    1944:	d48080e7          	jalr	-696(ra) # 1688 <fat_list_insert_last>
    1948:	00c12583          	lw	a1,12(sp)
    194c:	01c12083          	lw	ra,28(sp)
    1950:	bc458593          	addi	a1,a1,-1084
    1954:	00058513          	mv	a0,a1
    1958:	02010113          	addi	sp,sp,32
    195c:	00008067          	ret
    1960:	00d72223          	sw	a3,4(a4)
    1964:	fc5ff06f          	j	1928 <_allocate_file+0x28>
    1968:	00e6a023          	sw	a4,0(a3)
    196c:	fc9ff06f          	j	1934 <_allocate_file+0x34>
    1970:	00058513          	mv	a0,a1
    1974:	00008067          	ret

00001978 <_free_file>:
    1978:	43c52783          	lw	a5,1084(a0)
    197c:	44052703          	lw	a4,1088(a0)
    1980:	43c50593          	addi	a1,a0,1084
    1984:	02079663          	bnez	a5,19b0 <_free_file+0x38>
    1988:	000056b7          	lui	a3,0x5
    198c:	8ae6ae23          	sw	a4,-1860(a3) # 48bc <_open_file_list>
    1990:	44052703          	lw	a4,1088(a0)
    1994:	02071263          	bnez	a4,19b8 <_free_file+0x40>
    1998:	00005737          	lui	a4,0x5
    199c:	8cf72023          	sw	a5,-1856(a4) # 48c0 <_open_file_list+0x4>
    19a0:	00005537          	lui	a0,0x5
    19a4:	8b450513          	addi	a0,a0,-1868 # 48b4 <_free_file_list>
    19a8:	00000317          	auipc	t1,0x0
    19ac:	ce030067          	jr	-800(t1) # 1688 <fat_list_insert_last>
    19b0:	00e7a223          	sw	a4,4(a5)
    19b4:	fddff06f          	j	1990 <_free_file+0x18>
    19b8:	00f72023          	sw	a5,0(a4)
    19bc:	fe5ff06f          	j	19a0 <_free_file+0x28>

000019c0 <fatfs_lba_of_cluster>:
    19c0:	ff010113          	addi	sp,sp,-16
    19c4:	00812423          	sw	s0,8(sp)
    19c8:	00112623          	sw	ra,12(sp)
    19cc:	00050413          	mv	s0,a0
    19d0:	ffe58513          	addi	a0,a1,-2
    19d4:	00044583          	lbu	a1,0(s0)
    19d8:	00000097          	auipc	ra,0x0
    19dc:	c84080e7          	jalr	-892(ra) # 165c <__mulsi3>
    19e0:	00442783          	lw	a5,4(s0)
    19e4:	00f50533          	add	a0,a0,a5
    19e8:	03042783          	lw	a5,48(s0)
    19ec:	00079863          	bnez	a5,19fc <fatfs_lba_of_cluster+0x3c>
    19f0:	02845783          	lhu	a5,40(s0)
    19f4:	4047d793          	srai	a5,a5,0x4
    19f8:	00f50533          	add	a0,a0,a5
    19fc:	00c12083          	lw	ra,12(sp)
    1a00:	00812403          	lw	s0,8(sp)
    1a04:	01010113          	addi	sp,sp,16
    1a08:	00008067          	ret

00001a0c <fatfs_sector_read>:
    1a0c:	03452783          	lw	a5,52(a0)
    1a10:	00058713          	mv	a4,a1
    1a14:	00070513          	mv	a0,a4
    1a18:	00060593          	mv	a1,a2
    1a1c:	00068613          	mv	a2,a3
    1a20:	00078067          	jr	a5

00001a24 <fatfs_sector_write>:
    1a24:	03852783          	lw	a5,56(a0)
    1a28:	00058713          	mv	a4,a1
    1a2c:	00070513          	mv	a0,a4
    1a30:	00060593          	mv	a1,a2
    1a34:	00068613          	mv	a2,a3
    1a38:	00078067          	jr	a5

00001a3c <fatfs_write_sector>:
    1a3c:	03852703          	lw	a4,56(a0)
    1a40:	0a070463          	beqz	a4,1ae8 <fatfs_write_sector+0xac>
    1a44:	03052883          	lw	a7,48(a0)
    1a48:	00050793          	mv	a5,a0
    1a4c:	0115e833          	or	a6,a1,a7
    1a50:	02081e63          	bnez	a6,1a8c <fatfs_write_sector+0x50>
    1a54:	01052583          	lw	a1,16(a0)
    1a58:	08b67863          	bgeu	a2,a1,1ae8 <fatfs_write_sector+0xac>
    1a5c:	01c52503          	lw	a0,28(a0)
    1a60:	00c7a583          	lw	a1,12(a5)
    1a64:	00b50533          	add	a0,a0,a1
    1a68:	00c50533          	add	a0,a0,a2
    1a6c:	00068863          	beqz	a3,1a7c <fatfs_write_sector+0x40>
    1a70:	00100613          	li	a2,1
    1a74:	00068593          	mv	a1,a3
    1a78:	00070067          	jr	a4
    1a7c:	24a7a223          	sw	a0,580(a5)
    1a80:	00100613          	li	a2,1
    1a84:	04478593          	addi	a1,a5,68
    1a88:	ff1ff06f          	j	1a78 <fatfs_write_sector+0x3c>
    1a8c:	fe010113          	addi	sp,sp,-32
    1a90:	00e12623          	sw	a4,12(sp)
    1a94:	00d12423          	sw	a3,8(sp)
    1a98:	00c12223          	sw	a2,4(sp)
    1a9c:	00112e23          	sw	ra,28(sp)
    1aa0:	00a12023          	sw	a0,0(sp)
    1aa4:	00000097          	auipc	ra,0x0
    1aa8:	f1c080e7          	jalr	-228(ra) # 19c0 <fatfs_lba_of_cluster>
    1aac:	00412603          	lw	a2,4(sp)
    1ab0:	00812683          	lw	a3,8(sp)
    1ab4:	00012783          	lw	a5,0(sp)
    1ab8:	00c12703          	lw	a4,12(sp)
    1abc:	00a60533          	add	a0,a2,a0
    1ac0:	00068c63          	beqz	a3,1ad8 <fatfs_write_sector+0x9c>
    1ac4:	00100613          	li	a2,1
    1ac8:	00068593          	mv	a1,a3
    1acc:	01c12083          	lw	ra,28(sp)
    1ad0:	02010113          	addi	sp,sp,32
    1ad4:	fa5ff06f          	j	1a78 <fatfs_write_sector+0x3c>
    1ad8:	24a7a223          	sw	a0,580(a5)
    1adc:	00100613          	li	a2,1
    1ae0:	04478593          	addi	a1,a5,68
    1ae4:	fe9ff06f          	j	1acc <fatfs_write_sector+0x90>
    1ae8:	00000513          	li	a0,0
    1aec:	00008067          	ret

00001af0 <fl_init>:
    1af0:	ff010113          	addi	sp,sp,-16
    1af4:	00005537          	lui	a0,0x5
    1af8:	000057b7          	lui	a5,0x5
    1afc:	000095b7          	lui	a1,0x9
    1b00:	00112623          	sw	ra,12(sp)
    1b04:	8b450513          	addi	a0,a0,-1868 # 48b4 <_free_file_list>
    1b08:	8bc78793          	addi	a5,a5,-1860 # 48bc <_open_file_list>
    1b0c:	17058593          	addi	a1,a1,368 # 9170 <_files+0x43c>
    1b10:	00052223          	sw	zero,4(a0)
    1b14:	00052023          	sw	zero,0(a0)
    1b18:	0007a223          	sw	zero,4(a5)
    1b1c:	0007a023          	sw	zero,0(a5)
    1b20:	00000097          	auipc	ra,0x0
    1b24:	b68080e7          	jalr	-1176(ra) # 1688 <fat_list_insert_last>
    1b28:	000057b7          	lui	a5,0x5
    1b2c:	000095b7          	lui	a1,0x9
    1b30:	8b478513          	addi	a0,a5,-1868 # 48b4 <_free_file_list>
    1b34:	5b458593          	addi	a1,a1,1460 # 95b4 <_files+0x880>
    1b38:	00000097          	auipc	ra,0x0
    1b3c:	b50080e7          	jalr	-1200(ra) # 1688 <fat_list_insert_last>
    1b40:	00c12083          	lw	ra,12(sp)
    1b44:	000057b7          	lui	a5,0x5
    1b48:	00100713          	li	a4,1
    1b4c:	8ce7a423          	sw	a4,-1848(a5) # 48c8 <_filelib_init>
    1b50:	01010113          	addi	sp,sp,16
    1b54:	00008067          	ret

00001b58 <fatfs_lfn_cache_entry>:
    1b58:	0005c783          	lbu	a5,0(a1)
    1b5c:	01300693          	li	a3,19
    1b60:	01f7f793          	andi	a5,a5,31
    1b64:	fff78713          	addi	a4,a5,-1
    1b68:	0ff77613          	zext.b	a2,a4
    1b6c:	0ac6ea63          	bltu	a3,a2,1c20 <fatfs_lfn_cache_entry+0xc8>
    1b70:	10554683          	lbu	a3,261(a0)
    1b74:	00069463          	bnez	a3,1b7c <fatfs_lfn_cache_entry+0x24>
    1b78:	10f502a3          	sb	a5,261(a0)
    1b7c:	00171793          	slli	a5,a4,0x1
    1b80:	00e787b3          	add	a5,a5,a4
    1b84:	0015c683          	lbu	a3,1(a1)
    1b88:	00279793          	slli	a5,a5,0x2
    1b8c:	00e787b3          	add	a5,a5,a4
    1b90:	00f50533          	add	a0,a0,a5
    1b94:	00d50023          	sb	a3,0(a0)
    1b98:	0035c783          	lbu	a5,3(a1)
    1b9c:	0ff00713          	li	a4,255
    1ba0:	02000693          	li	a3,32
    1ba4:	00f500a3          	sb	a5,1(a0)
    1ba8:	0055c783          	lbu	a5,5(a1)
    1bac:	00f50123          	sb	a5,2(a0)
    1bb0:	0075c783          	lbu	a5,7(a1)
    1bb4:	00f501a3          	sb	a5,3(a0)
    1bb8:	0095c783          	lbu	a5,9(a1)
    1bbc:	00f50223          	sb	a5,4(a0)
    1bc0:	00e5c783          	lbu	a5,14(a1)
    1bc4:	00f502a3          	sb	a5,5(a0)
    1bc8:	0105c783          	lbu	a5,16(a1)
    1bcc:	00f50323          	sb	a5,6(a0)
    1bd0:	0125c783          	lbu	a5,18(a1)
    1bd4:	00f503a3          	sb	a5,7(a0)
    1bd8:	0145c783          	lbu	a5,20(a1)
    1bdc:	00f50423          	sb	a5,8(a0)
    1be0:	0165c783          	lbu	a5,22(a1)
    1be4:	00f504a3          	sb	a5,9(a0)
    1be8:	0185c783          	lbu	a5,24(a1)
    1bec:	00f50523          	sb	a5,10(a0)
    1bf0:	01c5c783          	lbu	a5,28(a1)
    1bf4:	00f505a3          	sb	a5,11(a0)
    1bf8:	01e5c783          	lbu	a5,30(a1)
    1bfc:	00f50623          	sb	a5,12(a0)
    1c00:	00d00793          	li	a5,13
    1c04:	00054603          	lbu	a2,0(a0)
    1c08:	00e61463          	bne	a2,a4,1c10 <fatfs_lfn_cache_entry+0xb8>
    1c0c:	00d50023          	sb	a3,0(a0)
    1c10:	fff78793          	addi	a5,a5,-1
    1c14:	0ff7f793          	zext.b	a5,a5
    1c18:	00150513          	addi	a0,a0,1
    1c1c:	fe0794e3          	bnez	a5,1c04 <fatfs_lfn_cache_entry+0xac>
    1c20:	00008067          	ret

00001c24 <fatfs_lfn_cache_get>:
    1c24:	10554703          	lbu	a4,261(a0)
    1c28:	01400793          	li	a5,20
    1c2c:	00f71663          	bne	a4,a5,1c38 <fatfs_lfn_cache_get+0x14>
    1c30:	10050223          	sb	zero,260(a0)
    1c34:	00008067          	ret
    1c38:	02070063          	beqz	a4,1c58 <fatfs_lfn_cache_get+0x34>
    1c3c:	00171793          	slli	a5,a4,0x1
    1c40:	00e787b3          	add	a5,a5,a4
    1c44:	00279793          	slli	a5,a5,0x2
    1c48:	00e787b3          	add	a5,a5,a4
    1c4c:	00f507b3          	add	a5,a0,a5
    1c50:	00078023          	sb	zero,0(a5)
    1c54:	00008067          	ret
    1c58:	00050023          	sb	zero,0(a0)
    1c5c:	00008067          	ret

00001c60 <fatfs_entry_lfn_text>:
    1c60:	00b54503          	lbu	a0,11(a0)
    1c64:	00f57513          	andi	a0,a0,15
    1c68:	ff150513          	addi	a0,a0,-15
    1c6c:	00153513          	seqz	a0,a0
    1c70:	00008067          	ret

00001c74 <fatfs_entry_lfn_invalid>:
    1c74:	00054783          	lbu	a5,0(a0)
    1c78:	f1b78713          	addi	a4,a5,-229
    1c7c:	02070263          	beqz	a4,1ca0 <fatfs_entry_lfn_invalid+0x2c>
    1c80:	02078063          	beqz	a5,1ca0 <fatfs_entry_lfn_invalid+0x2c>
    1c84:	00b54783          	lbu	a5,11(a0)
    1c88:	00800713          	li	a4,8
    1c8c:	00100513          	li	a0,1
    1c90:	00e78a63          	beq	a5,a4,1ca4 <fatfs_entry_lfn_invalid+0x30>
    1c94:	0067f793          	andi	a5,a5,6
    1c98:	00f03533          	snez	a0,a5
    1c9c:	00008067          	ret
    1ca0:	00100513          	li	a0,1
    1ca4:	00008067          	ret

00001ca8 <fatfs_entry_lfn_exists>:
    1ca8:	00b5c783          	lbu	a5,11(a1)
    1cac:	00f00713          	li	a4,15
    1cb0:	04e78063          	beq	a5,a4,1cf0 <fatfs_entry_lfn_exists+0x48>
    1cb4:	0005c683          	lbu	a3,0(a1)
    1cb8:	f1b68713          	addi	a4,a3,-229
    1cbc:	00e03733          	snez	a4,a4
    1cc0:	00d036b3          	snez	a3,a3
    1cc4:	00d77733          	and	a4,a4,a3
    1cc8:	02070463          	beqz	a4,1cf0 <fatfs_entry_lfn_exists+0x48>
    1ccc:	ff878713          	addi	a4,a5,-8
    1cd0:	02070063          	beqz	a4,1cf0 <fatfs_entry_lfn_exists+0x48>
    1cd4:	0067f713          	andi	a4,a5,6
    1cd8:	00000793          	li	a5,0
    1cdc:	00071663          	bnez	a4,1ce8 <fatfs_entry_lfn_exists+0x40>
    1ce0:	10554783          	lbu	a5,261(a0)
    1ce4:	00f037b3          	snez	a5,a5
    1ce8:	00078513          	mv	a0,a5
    1cec:	00008067          	ret
    1cf0:	00000793          	li	a5,0
    1cf4:	ff5ff06f          	j	1ce8 <fatfs_entry_lfn_exists+0x40>

00001cf8 <fatfs_entry_sfn_only>:
    1cf8:	00b54783          	lbu	a5,11(a0)
    1cfc:	00f00713          	li	a4,15
    1d00:	02e78863          	beq	a5,a4,1d30 <fatfs_entry_sfn_only+0x38>
    1d04:	00054683          	lbu	a3,0(a0)
    1d08:	f1b68713          	addi	a4,a3,-229
    1d0c:	00e03733          	snez	a4,a4
    1d10:	00d036b3          	snez	a3,a3
    1d14:	00d77733          	and	a4,a4,a3
    1d18:	00070c63          	beqz	a4,1d30 <fatfs_entry_sfn_only+0x38>
    1d1c:	ff878713          	addi	a4,a5,-8
    1d20:	00070863          	beqz	a4,1d30 <fatfs_entry_sfn_only+0x38>
    1d24:	0067f513          	andi	a0,a5,6
    1d28:	00153513          	seqz	a0,a0
    1d2c:	00008067          	ret
    1d30:	00000513          	li	a0,0
    1d34:	00008067          	ret

00001d38 <fatfs_lfn_entries_required>:
    1d38:	ff010113          	addi	sp,sp,-16
    1d3c:	00112623          	sw	ra,12(sp)
    1d40:	fffff097          	auipc	ra,0xfffff
    1d44:	210080e7          	jalr	528(ra) # f50 <strlen>
    1d48:	00050a63          	beqz	a0,1d5c <fatfs_lfn_entries_required+0x24>
    1d4c:	00d00593          	li	a1,13
    1d50:	00c50513          	addi	a0,a0,12
    1d54:	fffff097          	auipc	ra,0xfffff
    1d58:	108080e7          	jalr	264(ra) # e5c <__divsi3>
    1d5c:	00c12083          	lw	ra,12(sp)
    1d60:	01010113          	addi	sp,sp,16
    1d64:	00008067          	ret

00001d68 <fatfs_filename_to_lfn>:
    1d68:	f9010113          	addi	sp,sp,-112
    1d6c:	06812423          	sw	s0,104(sp)
    1d70:	00058413          	mv	s0,a1
    1d74:	000055b7          	lui	a1,0x5
    1d78:	86c58593          	addi	a1,a1,-1940 # 486c <font+0x1e0>
    1d7c:	06912223          	sw	s1,100(sp)
    1d80:	05312e23          	sw	s3,92(sp)
    1d84:	00060493          	mv	s1,a2
    1d88:	00050993          	mv	s3,a0
    1d8c:	03400613          	li	a2,52
    1d90:	01c10513          	addi	a0,sp,28
    1d94:	00d12623          	sw	a3,12(sp)
    1d98:	06112623          	sw	ra,108(sp)
    1d9c:	07212023          	sw	s2,96(sp)
    1da0:	05412c23          	sw	s4,88(sp)
    1da4:	fffff097          	auipc	ra,0xfffff
    1da8:	188080e7          	jalr	392(ra) # f2c <memcpy>
    1dac:	00098513          	mv	a0,s3
    1db0:	fffff097          	auipc	ra,0xfffff
    1db4:	1a0080e7          	jalr	416(ra) # f50 <strlen>
    1db8:	00050913          	mv	s2,a0
    1dbc:	00098513          	mv	a0,s3
    1dc0:	00000097          	auipc	ra,0x0
    1dc4:	f78080e7          	jalr	-136(ra) # 1d38 <fatfs_lfn_entries_required>
    1dc8:	00050a13          	mv	s4,a0
    1dcc:	02000613          	li	a2,32
    1dd0:	00000593          	li	a1,0
    1dd4:	00040513          	mv	a0,s0
    1dd8:	fffff097          	auipc	ra,0xfffff
    1ddc:	138080e7          	jalr	312(ra) # f10 <memset>
    1de0:	fffa0713          	addi	a4,s4,-1 # 3fff <fatfs_add_file_entry+0x163>
    1de4:	00c12683          	lw	a3,12(sp)
    1de8:	00148793          	addi	a5,s1,1
    1dec:	00971463          	bne	a4,s1,1df4 <fatfs_filename_to_lfn+0x8c>
    1df0:	0407e793          	ori	a5,a5,64
    1df4:	00149613          	slli	a2,s1,0x1
    1df8:	00960633          	add	a2,a2,s1
    1dfc:	00f40023          	sb	a5,0(s0)
    1e00:	00261613          	slli	a2,a2,0x2
    1e04:	00f00793          	li	a5,15
    1e08:	00f405a3          	sb	a5,11(s0)
    1e0c:	00d406a3          	sb	a3,13(s0)
    1e10:	01c10793          	addi	a5,sp,28
    1e14:	00960633          	add	a2,a2,s1
    1e18:	fff00693          	li	a3,-1
    1e1c:	0007a703          	lw	a4,0(a5)
    1e20:	00e40733          	add	a4,s0,a4
    1e24:	05265063          	bge	a2,s2,1e64 <fatfs_filename_to_lfn+0xfc>
    1e28:	00c985b3          	add	a1,s3,a2
    1e2c:	0005c583          	lbu	a1,0(a1)
    1e30:	00b70023          	sb	a1,0(a4)
    1e34:	00478793          	addi	a5,a5,4
    1e38:	05010713          	addi	a4,sp,80
    1e3c:	00160613          	addi	a2,a2,1
    1e40:	fce79ee3          	bne	a5,a4,1e1c <fatfs_filename_to_lfn+0xb4>
    1e44:	06c12083          	lw	ra,108(sp)
    1e48:	06812403          	lw	s0,104(sp)
    1e4c:	06412483          	lw	s1,100(sp)
    1e50:	06012903          	lw	s2,96(sp)
    1e54:	05c12983          	lw	s3,92(sp)
    1e58:	05812a03          	lw	s4,88(sp)
    1e5c:	07010113          	addi	sp,sp,112
    1e60:	00008067          	ret
    1e64:	01261663          	bne	a2,s2,1e70 <fatfs_filename_to_lfn+0x108>
    1e68:	00070023          	sb	zero,0(a4)
    1e6c:	fc9ff06f          	j	1e34 <fatfs_filename_to_lfn+0xcc>
    1e70:	00d70023          	sb	a3,0(a4)
    1e74:	00d700a3          	sb	a3,1(a4)
    1e78:	fbdff06f          	j	1e34 <fatfs_filename_to_lfn+0xcc>

00001e7c <fatfs_sfn_create_entry>:
    1e7c:	00000793          	li	a5,0
    1e80:	00b00813          	li	a6,11
    1e84:	00f508b3          	add	a7,a0,a5
    1e88:	0008c303          	lbu	t1,0(a7)
    1e8c:	00f688b3          	add	a7,a3,a5
    1e90:	00178793          	addi	a5,a5,1
    1e94:	00688023          	sb	t1,0(a7)
    1e98:	ff0796e3          	bne	a5,a6,1e84 <fatfs_sfn_create_entry+0x8>
    1e9c:	00e03733          	snez	a4,a4
    1ea0:	40e00733          	neg	a4,a4
    1ea4:	02000793          	li	a5,32
    1ea8:	ff077713          	andi	a4,a4,-16
    1eac:	00f70733          	add	a4,a4,a5
    1eb0:	00f68823          	sb	a5,16(a3)
    1eb4:	00f68923          	sb	a5,18(a3)
    1eb8:	00f68c23          	sb	a5,24(a3)
    1ebc:	01065793          	srli	a5,a2,0x10
    1ec0:	00f68a23          	sb	a5,20(a3)
    1ec4:	01865793          	srli	a5,a2,0x18
    1ec8:	00f68aa3          	sb	a5,21(a3)
    1ecc:	0085d793          	srli	a5,a1,0x8
    1ed0:	00c68d23          	sb	a2,26(a3)
    1ed4:	00b68e23          	sb	a1,28(a3)
    1ed8:	00865613          	srli	a2,a2,0x8
    1edc:	00f68ea3          	sb	a5,29(a3)
    1ee0:	0105d793          	srli	a5,a1,0x10
    1ee4:	0185d593          	srli	a1,a1,0x18
    1ee8:	000686a3          	sb	zero,13(a3)
    1eec:	00068723          	sb	zero,14(a3)
    1ef0:	000687a3          	sb	zero,15(a3)
    1ef4:	000688a3          	sb	zero,17(a3)
    1ef8:	000689a3          	sb	zero,19(a3)
    1efc:	00068b23          	sb	zero,22(a3)
    1f00:	00068ba3          	sb	zero,23(a3)
    1f04:	00068ca3          	sb	zero,25(a3)
    1f08:	00e685a3          	sb	a4,11(a3)
    1f0c:	00068623          	sb	zero,12(a3)
    1f10:	00c68da3          	sb	a2,27(a3)
    1f14:	00f68f23          	sb	a5,30(a3)
    1f18:	00b68fa3          	sb	a1,31(a3)
    1f1c:	00008067          	ret

00001f20 <fatfs_lfn_create_sfn>:
    1f20:	fd010113          	addi	sp,sp,-48
    1f24:	02912223          	sw	s1,36(sp)
    1f28:	00050493          	mv	s1,a0
    1f2c:	00058513          	mv	a0,a1
    1f30:	02812423          	sw	s0,40(sp)
    1f34:	01312e23          	sw	s3,28(sp)
    1f38:	00058413          	mv	s0,a1
    1f3c:	02112623          	sw	ra,44(sp)
    1f40:	03212023          	sw	s2,32(sp)
    1f44:	fffff097          	auipc	ra,0xfffff
    1f48:	00c080e7          	jalr	12(ra) # f50 <strlen>
    1f4c:	00044783          	lbu	a5,0(s0)
    1f50:	02e00993          	li	s3,46
    1f54:	15378063          	beq	a5,s3,2094 <fatfs_lfn_create_sfn+0x174>
    1f58:	00b00613          	li	a2,11
    1f5c:	02000593          	li	a1,32
    1f60:	00050913          	mv	s2,a0
    1f64:	00048513          	mv	a0,s1
    1f68:	fffff097          	auipc	ra,0xfffff
    1f6c:	fa8080e7          	jalr	-88(ra) # f10 <memset>
    1f70:	00300613          	li	a2,3
    1f74:	02000593          	li	a1,32
    1f78:	00c10513          	addi	a0,sp,12
    1f7c:	fffff097          	auipc	ra,0xfffff
    1f80:	f94080e7          	jalr	-108(ra) # f10 <memset>
    1f84:	fff00793          	li	a5,-1
    1f88:	00000713          	li	a4,0
    1f8c:	0d274263          	blt	a4,s2,2050 <fatfs_lfn_create_sfn+0x130>
    1f90:	fff00713          	li	a4,-1
    1f94:	0ee78863          	beq	a5,a4,2084 <fatfs_lfn_create_sfn+0x164>
    1f98:	00178713          	addi	a4,a5,1
    1f9c:	00c10693          	addi	a3,sp,12
    1fa0:	00478613          	addi	a2,a5,4
    1fa4:	0ce61263          	bne	a2,a4,2068 <fatfs_lfn_create_sfn+0x148>
    1fa8:	00000613          	li	a2,0
    1fac:	00000693          	li	a3,0
    1fb0:	01900813          	li	a6,25
    1fb4:	00800893          	li	a7,8
    1fb8:	02f6de63          	bge	a3,a5,1ff4 <fatfs_lfn_create_sfn+0xd4>
    1fbc:	00d40733          	add	a4,s0,a3
    1fc0:	00074703          	lbu	a4,0(a4)
    1fc4:	fe070513          	addi	a0,a4,-32
    1fc8:	0c050263          	beqz	a0,208c <fatfs_lfn_create_sfn+0x16c>
    1fcc:	fd270593          	addi	a1,a4,-46
    1fd0:	0a058e63          	beqz	a1,208c <fatfs_lfn_create_sfn+0x16c>
    1fd4:	f9f70593          	addi	a1,a4,-97
    1fd8:	0ff5f593          	zext.b	a1,a1
    1fdc:	00c48333          	add	t1,s1,a2
    1fe0:	00160613          	addi	a2,a2,1
    1fe4:	00b86463          	bltu	a6,a1,1fec <fatfs_lfn_create_sfn+0xcc>
    1fe8:	0ff57713          	zext.b	a4,a0
    1fec:	00e30023          	sb	a4,0(t1)
    1ff0:	09161e63          	bne	a2,a7,208c <fatfs_lfn_create_sfn+0x16c>
    1ff4:	00c10793          	addi	a5,sp,12
    1ff8:	00800693          	li	a3,8
    1ffc:	01900513          	li	a0,25
    2000:	00b00593          	li	a1,11
    2004:	0007c703          	lbu	a4,0(a5)
    2008:	f9f70613          	addi	a2,a4,-97
    200c:	0ff67613          	zext.b	a2,a2
    2010:	00c56663          	bltu	a0,a2,201c <fatfs_lfn_create_sfn+0xfc>
    2014:	fe070713          	addi	a4,a4,-32
    2018:	0ff77713          	zext.b	a4,a4
    201c:	00d48633          	add	a2,s1,a3
    2020:	00e60023          	sb	a4,0(a2)
    2024:	00168693          	addi	a3,a3,1
    2028:	00178793          	addi	a5,a5,1
    202c:	fcb69ce3          	bne	a3,a1,2004 <fatfs_lfn_create_sfn+0xe4>
    2030:	00100513          	li	a0,1
    2034:	02c12083          	lw	ra,44(sp)
    2038:	02812403          	lw	s0,40(sp)
    203c:	02412483          	lw	s1,36(sp)
    2040:	02012903          	lw	s2,32(sp)
    2044:	01c12983          	lw	s3,28(sp)
    2048:	03010113          	addi	sp,sp,48
    204c:	00008067          	ret
    2050:	00e406b3          	add	a3,s0,a4
    2054:	0006c683          	lbu	a3,0(a3)
    2058:	01369463          	bne	a3,s3,2060 <fatfs_lfn_create_sfn+0x140>
    205c:	00070793          	mv	a5,a4
    2060:	00170713          	addi	a4,a4,1
    2064:	f29ff06f          	j	1f8c <fatfs_lfn_create_sfn+0x6c>
    2068:	01275863          	bge	a4,s2,2078 <fatfs_lfn_create_sfn+0x158>
    206c:	00e405b3          	add	a1,s0,a4
    2070:	0005c583          	lbu	a1,0(a1)
    2074:	00b68023          	sb	a1,0(a3)
    2078:	00170713          	addi	a4,a4,1
    207c:	00168693          	addi	a3,a3,1
    2080:	f25ff06f          	j	1fa4 <fatfs_lfn_create_sfn+0x84>
    2084:	00090793          	mv	a5,s2
    2088:	f21ff06f          	j	1fa8 <fatfs_lfn_create_sfn+0x88>
    208c:	00168693          	addi	a3,a3,1
    2090:	f29ff06f          	j	1fb8 <fatfs_lfn_create_sfn+0x98>
    2094:	00000513          	li	a0,0
    2098:	f9dff06f          	j	2034 <fatfs_lfn_create_sfn+0x114>

0000209c <fatfs_lfn_generate_tail>:
    209c:	000187b7          	lui	a5,0x18
    20a0:	69f78793          	addi	a5,a5,1695 # 1869f <__stacktop+0x869f>
    20a4:	16c7e463          	bltu	a5,a2,220c <fatfs_lfn_generate_tail+0x170>
    20a8:	fa010113          	addi	sp,sp,-96
    20ac:	04812c23          	sw	s0,88(sp)
    20b0:	04912a23          	sw	s1,84(sp)
    20b4:	03712e23          	sw	s7,60(sp)
    20b8:	00060413          	mv	s0,a2
    20bc:	00058b93          	mv	s7,a1
    20c0:	00c00613          	li	a2,12
    20c4:	00000593          	li	a1,0
    20c8:	00050493          	mv	s1,a0
    20cc:	00410513          	addi	a0,sp,4
    20d0:	04112e23          	sw	ra,92(sp)
    20d4:	05312623          	sw	s3,76(sp)
    20d8:	05412423          	sw	s4,72(sp)
    20dc:	05612023          	sw	s6,64(sp)
    20e0:	05212823          	sw	s2,80(sp)
    20e4:	05512223          	sw	s5,68(sp)
    20e8:	fffff097          	auipc	ra,0xfffff
    20ec:	e28080e7          	jalr	-472(ra) # f10 <memset>
    20f0:	000045b7          	lui	a1,0x4
    20f4:	07e00793          	li	a5,126
    20f8:	01100613          	li	a2,17
    20fc:	64458593          	addi	a1,a1,1604 # 4644 <LEDS+0x60>
    2100:	01c10513          	addi	a0,sp,28
    2104:	01010993          	addi	s3,sp,16
    2108:	00f10223          	sb	a5,4(sp)
    210c:	00098a13          	mv	s4,s3
    2110:	fffff097          	auipc	ra,0xfffff
    2114:	e1c080e7          	jalr	-484(ra) # f2c <memcpy>
    2118:	00900b13          	li	s6,9
    211c:	00a00593          	li	a1,10
    2120:	00040513          	mv	a0,s0
    2124:	fffff097          	auipc	ra,0xfffff
    2128:	d88080e7          	jalr	-632(ra) # eac <__umodsi3>
    212c:	03050793          	addi	a5,a0,48
    2130:	00278533          	add	a0,a5,sp
    2134:	fec54783          	lbu	a5,-20(a0)
    2138:	00098913          	mv	s2,s3
    213c:	00040513          	mv	a0,s0
    2140:	00a00593          	li	a1,10
    2144:	00f98023          	sb	a5,0(s3)
    2148:	00040a93          	mv	s5,s0
    214c:	fffff097          	auipc	ra,0xfffff
    2150:	d18080e7          	jalr	-744(ra) # e64 <__udivsi3>
    2154:	00198993          	addi	s3,s3,1
    2158:	00050413          	mv	s0,a0
    215c:	fd5b60e3          	bltu	s6,s5,211c <fatfs_lfn_generate_tail+0x80>
    2160:	00098023          	sb	zero,0(s3)
    2164:	00410713          	addi	a4,sp,4
    2168:	00090793          	mv	a5,s2
    216c:	0947f663          	bgeu	a5,s4,21f8 <fatfs_lfn_generate_tail+0x15c>
    2170:	00f10713          	addi	a4,sp,15
    2174:	00000793          	li	a5,0
    2178:	00e96663          	bltu	s2,a4,2184 <fatfs_lfn_generate_tail+0xe8>
    217c:	41490933          	sub	s2,s2,s4
    2180:	00190793          	addi	a5,s2,1
    2184:	03078793          	addi	a5,a5,48
    2188:	002787b3          	add	a5,a5,sp
    218c:	000b8593          	mv	a1,s7
    2190:	fc078aa3          	sb	zero,-43(a5)
    2194:	00b00613          	li	a2,11
    2198:	00048513          	mv	a0,s1
    219c:	fffff097          	auipc	ra,0xfffff
    21a0:	d90080e7          	jalr	-624(ra) # f2c <memcpy>
    21a4:	00410513          	addi	a0,sp,4
    21a8:	fffff097          	auipc	ra,0xfffff
    21ac:	da8080e7          	jalr	-600(ra) # f50 <strlen>
    21b0:	40a484b3          	sub	s1,s1,a0
    21b4:	00050613          	mv	a2,a0
    21b8:	00410593          	addi	a1,sp,4
    21bc:	00848513          	addi	a0,s1,8
    21c0:	fffff097          	auipc	ra,0xfffff
    21c4:	d6c080e7          	jalr	-660(ra) # f2c <memcpy>
    21c8:	05c12083          	lw	ra,92(sp)
    21cc:	05812403          	lw	s0,88(sp)
    21d0:	05412483          	lw	s1,84(sp)
    21d4:	05012903          	lw	s2,80(sp)
    21d8:	04c12983          	lw	s3,76(sp)
    21dc:	04812a03          	lw	s4,72(sp)
    21e0:	04412a83          	lw	s5,68(sp)
    21e4:	04012b03          	lw	s6,64(sp)
    21e8:	03c12b83          	lw	s7,60(sp)
    21ec:	00100513          	li	a0,1
    21f0:	06010113          	addi	sp,sp,96
    21f4:	00008067          	ret
    21f8:	0007c683          	lbu	a3,0(a5)
    21fc:	00170713          	addi	a4,a4,1
    2200:	fff78793          	addi	a5,a5,-1
    2204:	00d70023          	sb	a3,0(a4)
    2208:	f65ff06f          	j	216c <fatfs_lfn_generate_tail+0xd0>
    220c:	00000513          	li	a0,0
    2210:	00008067          	ret

00002214 <fatfs_total_path_levels>:
    2214:	fff00793          	li	a5,-1
    2218:	06050263          	beqz	a0,227c <fatfs_total_path_levels+0x68>
    221c:	00054703          	lbu	a4,0(a0)
    2220:	02f00793          	li	a5,47
    2224:	00f71863          	bne	a4,a5,2234 <fatfs_total_path_levels+0x20>
    2228:	00150513          	addi	a0,a0,1
    222c:	00000793          	li	a5,0
    2230:	0400006f          	j	2270 <fatfs_total_path_levels+0x5c>
    2234:	00154703          	lbu	a4,1(a0)
    2238:	03a00793          	li	a5,58
    223c:	00f70a63          	beq	a4,a5,2250 <fatfs_total_path_levels+0x3c>
    2240:	00254683          	lbu	a3,2(a0)
    2244:	05c00713          	li	a4,92
    2248:	fff00793          	li	a5,-1
    224c:	02e69863          	bne	a3,a4,227c <fatfs_total_path_levels+0x68>
    2250:	00350513          	addi	a0,a0,3
    2254:	05c00713          	li	a4,92
    2258:	fd5ff06f          	j	222c <fatfs_total_path_levels+0x18>
    225c:	00150513          	addi	a0,a0,1
    2260:	00e68663          	beq	a3,a4,226c <fatfs_total_path_levels+0x58>
    2264:	00054683          	lbu	a3,0(a0)
    2268:	fe069ae3          	bnez	a3,225c <fatfs_total_path_levels+0x48>
    226c:	00178793          	addi	a5,a5,1
    2270:	00054683          	lbu	a3,0(a0)
    2274:	fe0698e3          	bnez	a3,2264 <fatfs_total_path_levels+0x50>
    2278:	fff78793          	addi	a5,a5,-1
    227c:	00078513          	mv	a0,a5
    2280:	00008067          	ret

00002284 <fatfs_get_substring>:
    2284:	0cd05e63          	blez	a3,2360 <fatfs_get_substring+0xdc>
    2288:	0c050c63          	beqz	a0,2360 <fatfs_get_substring+0xdc>
    228c:	fe010113          	addi	sp,sp,-32
    2290:	00812c23          	sw	s0,24(sp)
    2294:	00112e23          	sw	ra,28(sp)
    2298:	00912a23          	sw	s1,20(sp)
    229c:	00054483          	lbu	s1,0(a0)
    22a0:	02f00793          	li	a5,47
    22a4:	00150413          	addi	s0,a0,1
    22a8:	02f48463          	beq	s1,a5,22d0 <fatfs_get_substring+0x4c>
    22ac:	00154703          	lbu	a4,1(a0)
    22b0:	03a00793          	li	a5,58
    22b4:	00f70a63          	beq	a4,a5,22c8 <fatfs_get_substring+0x44>
    22b8:	00254803          	lbu	a6,2(a0)
    22bc:	05c00713          	li	a4,92
    22c0:	fff00793          	li	a5,-1
    22c4:	04e81c63          	bne	a6,a4,231c <fatfs_get_substring+0x98>
    22c8:	00350413          	addi	s0,a0,3
    22cc:	05c00493          	li	s1,92
    22d0:	00040513          	mv	a0,s0
    22d4:	00d12623          	sw	a3,12(sp)
    22d8:	00c12423          	sw	a2,8(sp)
    22dc:	00b12223          	sw	a1,4(sp)
    22e0:	fffff097          	auipc	ra,0xfffff
    22e4:	c70080e7          	jalr	-912(ra) # f50 <strlen>
    22e8:	00c12683          	lw	a3,12(sp)
    22ec:	00412583          	lw	a1,4(sp)
    22f0:	00812603          	lw	a2,8(sp)
    22f4:	00000713          	li	a4,0
    22f8:	00000813          	li	a6,0
    22fc:	00000793          	li	a5,0
    2300:	fff68693          	addi	a3,a3,-1
    2304:	00e608b3          	add	a7,a2,a4
    2308:	02a7c663          	blt	a5,a0,2334 <fatfs_get_substring+0xb0>
    230c:	00088023          	sb	zero,0(a7)
    2310:	00064783          	lbu	a5,0(a2)
    2314:	0017b793          	seqz	a5,a5
    2318:	40f007b3          	neg	a5,a5
    231c:	01c12083          	lw	ra,28(sp)
    2320:	01812403          	lw	s0,24(sp)
    2324:	01412483          	lw	s1,20(sp)
    2328:	00078513          	mv	a0,a5
    232c:	02010113          	addi	sp,sp,32
    2330:	00008067          	ret
    2334:	00f40333          	add	t1,s0,a5
    2338:	00034303          	lbu	t1,0(t1)
    233c:	00931863          	bne	t1,s1,234c <fatfs_get_substring+0xc8>
    2340:	00180813          	addi	a6,a6,1
    2344:	00178793          	addi	a5,a5,1
    2348:	fbdff06f          	j	2304 <fatfs_get_substring+0x80>
    234c:	feb81ce3          	bne	a6,a1,2344 <fatfs_get_substring+0xc0>
    2350:	fed75ae3          	bge	a4,a3,2344 <fatfs_get_substring+0xc0>
    2354:	00170713          	addi	a4,a4,1
    2358:	00688023          	sb	t1,0(a7)
    235c:	fe9ff06f          	j	2344 <fatfs_get_substring+0xc0>
    2360:	fff00793          	li	a5,-1
    2364:	00078513          	mv	a0,a5
    2368:	00008067          	ret

0000236c <fatfs_split_path>:
    236c:	fd010113          	addi	sp,sp,-48
    2370:	02912223          	sw	s1,36(sp)
    2374:	03212023          	sw	s2,32(sp)
    2378:	01312e23          	sw	s3,28(sp)
    237c:	01412c23          	sw	s4,24(sp)
    2380:	02112623          	sw	ra,44(sp)
    2384:	02812423          	sw	s0,40(sp)
    2388:	01512a23          	sw	s5,20(sp)
    238c:	00050993          	mv	s3,a0
    2390:	00058493          	mv	s1,a1
    2394:	00060913          	mv	s2,a2
    2398:	00068a13          	mv	s4,a3
    239c:	00e12623          	sw	a4,12(sp)
    23a0:	00000097          	auipc	ra,0x0
    23a4:	e74080e7          	jalr	-396(ra) # 2214 <fatfs_total_path_levels>
    23a8:	fff00793          	li	a5,-1
    23ac:	02f51863          	bne	a0,a5,23dc <fatfs_split_path+0x70>
    23b0:	fff00413          	li	s0,-1
    23b4:	02c12083          	lw	ra,44(sp)
    23b8:	00040513          	mv	a0,s0
    23bc:	02812403          	lw	s0,40(sp)
    23c0:	02412483          	lw	s1,36(sp)
    23c4:	02012903          	lw	s2,32(sp)
    23c8:	01c12983          	lw	s3,28(sp)
    23cc:	01812a03          	lw	s4,24(sp)
    23d0:	01412a83          	lw	s5,20(sp)
    23d4:	03010113          	addi	sp,sp,48
    23d8:	00008067          	ret
    23dc:	00c12683          	lw	a3,12(sp)
    23e0:	00050593          	mv	a1,a0
    23e4:	00a12623          	sw	a0,12(sp)
    23e8:	000a0613          	mv	a2,s4
    23ec:	00098513          	mv	a0,s3
    23f0:	00000097          	auipc	ra,0x0
    23f4:	e94080e7          	jalr	-364(ra) # 2284 <fatfs_get_substring>
    23f8:	00050413          	mv	s0,a0
    23fc:	fa051ae3          	bnez	a0,23b0 <fatfs_split_path+0x44>
    2400:	00c12583          	lw	a1,12(sp)
    2404:	00059663          	bnez	a1,2410 <fatfs_split_path+0xa4>
    2408:	00048023          	sb	zero,0(s1)
    240c:	fa9ff06f          	j	23b4 <fatfs_split_path+0x48>
    2410:	00098513          	mv	a0,s3
    2414:	fffff097          	auipc	ra,0xfffff
    2418:	b3c080e7          	jalr	-1220(ra) # f50 <strlen>
    241c:	00050a93          	mv	s5,a0
    2420:	000a0513          	mv	a0,s4
    2424:	fffff097          	auipc	ra,0xfffff
    2428:	b2c080e7          	jalr	-1236(ra) # f50 <strlen>
    242c:	40aa8633          	sub	a2,s5,a0
    2430:	00c95463          	bge	s2,a2,2438 <fatfs_split_path+0xcc>
    2434:	00090613          	mv	a2,s2
    2438:	00048513          	mv	a0,s1
    243c:	00098593          	mv	a1,s3
    2440:	00c12623          	sw	a2,12(sp)
    2444:	fffff097          	auipc	ra,0xfffff
    2448:	ae8080e7          	jalr	-1304(ra) # f2c <memcpy>
    244c:	00c12603          	lw	a2,12(sp)
    2450:	00c484b3          	add	s1,s1,a2
    2454:	fe048fa3          	sb	zero,-1(s1)
    2458:	f5dff06f          	j	23b4 <fatfs_split_path+0x48>

0000245c <fatfs_compare_names>:
    245c:	fd010113          	addi	sp,sp,-48
    2460:	02112623          	sw	ra,44(sp)
    2464:	03212023          	sw	s2,32(sp)
    2468:	01312e23          	sw	s3,28(sp)
    246c:	01412c23          	sw	s4,24(sp)
    2470:	01512a23          	sw	s5,20(sp)
    2474:	00058a13          	mv	s4,a1
    2478:	02812423          	sw	s0,40(sp)
    247c:	02912223          	sw	s1,36(sp)
    2480:	01612823          	sw	s6,16(sp)
    2484:	01712623          	sw	s7,12(sp)
    2488:	01812423          	sw	s8,8(sp)
    248c:	00050a93          	mv	s5,a0
    2490:	fffff097          	auipc	ra,0xfffff
    2494:	2d4080e7          	jalr	724(ra) # 1764 <FileString_GetExtension>
    2498:	00050993          	mv	s3,a0
    249c:	000a0513          	mv	a0,s4
    24a0:	fffff097          	auipc	ra,0xfffff
    24a4:	2c4080e7          	jalr	708(ra) # 1764 <FileString_GetExtension>
    24a8:	fff00793          	li	a5,-1
    24ac:	00050913          	mv	s2,a0
    24b0:	02f99e63          	bne	s3,a5,24ec <fatfs_compare_names+0x90>
    24b4:	0f350063          	beq	a0,s3,2594 <fatfs_compare_names+0x138>
    24b8:	00000513          	li	a0,0
    24bc:	02c12083          	lw	ra,44(sp)
    24c0:	02812403          	lw	s0,40(sp)
    24c4:	02412483          	lw	s1,36(sp)
    24c8:	02012903          	lw	s2,32(sp)
    24cc:	01c12983          	lw	s3,28(sp)
    24d0:	01812a03          	lw	s4,24(sp)
    24d4:	01412a83          	lw	s5,20(sp)
    24d8:	01012b03          	lw	s6,16(sp)
    24dc:	00c12b83          	lw	s7,12(sp)
    24e0:	00812c03          	lw	s8,8(sp)
    24e4:	03010113          	addi	sp,sp,48
    24e8:	00008067          	ret
    24ec:	fcf506e3          	beq	a0,a5,24b8 <fatfs_compare_names+0x5c>
    24f0:	00198793          	addi	a5,s3,1
    24f4:	00fa8b33          	add	s6,s5,a5
    24f8:	00050413          	mv	s0,a0
    24fc:	00150793          	addi	a5,a0,1
    2500:	000b0513          	mv	a0,s6
    2504:	00fa0bb3          	add	s7,s4,a5
    2508:	fffff097          	auipc	ra,0xfffff
    250c:	a48080e7          	jalr	-1464(ra) # f50 <strlen>
    2510:	00050c13          	mv	s8,a0
    2514:	000b8513          	mv	a0,s7
    2518:	00098493          	mv	s1,s3
    251c:	fffff097          	auipc	ra,0xfffff
    2520:	a34080e7          	jalr	-1484(ra) # f50 <strlen>
    2524:	f8ac1ae3          	bne	s8,a0,24b8 <fatfs_compare_names+0x5c>
    2528:	000b0513          	mv	a0,s6
    252c:	fffff097          	auipc	ra,0xfffff
    2530:	a24080e7          	jalr	-1500(ra) # f50 <strlen>
    2534:	00050613          	mv	a2,a0
    2538:	000b8593          	mv	a1,s7
    253c:	000b0513          	mv	a0,s6
    2540:	fffff097          	auipc	ra,0xfffff
    2544:	1b4080e7          	jalr	436(ra) # 16f4 <FileString_StrCmpNoCase>
    2548:	f60518e3          	bnez	a0,24b8 <fatfs_compare_names+0x5c>
    254c:	fff48793          	addi	a5,s1,-1
    2550:	00fa87b3          	add	a5,s5,a5
    2554:	41378733          	sub	a4,a5,s3
    2558:	02000693          	li	a3,32
    255c:	06e79263          	bne	a5,a4,25c0 <fatfs_compare_names+0x164>
    2560:	fff40793          	addi	a5,s0,-1
    2564:	00fa07b3          	add	a5,s4,a5
    2568:	41278733          	sub	a4,a5,s2
    256c:	02000693          	li	a3,32
    2570:	06e79263          	bne	a5,a4,25d4 <fatfs_compare_names+0x178>
    2574:	f53912e3          	bne	s2,s3,24b8 <fatfs_compare_names+0x5c>
    2578:	00090613          	mv	a2,s2
    257c:	000a0593          	mv	a1,s4
    2580:	000a8513          	mv	a0,s5
    2584:	fffff097          	auipc	ra,0xfffff
    2588:	170080e7          	jalr	368(ra) # 16f4 <FileString_StrCmpNoCase>
    258c:	00153513          	seqz	a0,a0
    2590:	f2dff06f          	j	24bc <fatfs_compare_names+0x60>
    2594:	000a8513          	mv	a0,s5
    2598:	fffff097          	auipc	ra,0xfffff
    259c:	9b8080e7          	jalr	-1608(ra) # f50 <strlen>
    25a0:	00050493          	mv	s1,a0
    25a4:	00050993          	mv	s3,a0
    25a8:	000a0513          	mv	a0,s4
    25ac:	fffff097          	auipc	ra,0xfffff
    25b0:	9a4080e7          	jalr	-1628(ra) # f50 <strlen>
    25b4:	00050413          	mv	s0,a0
    25b8:	00050913          	mv	s2,a0
    25bc:	f91ff06f          	j	254c <fatfs_compare_names+0xf0>
    25c0:	0007c603          	lbu	a2,0(a5)
    25c4:	f8d61ee3          	bne	a2,a3,2560 <fatfs_compare_names+0x104>
    25c8:	415789b3          	sub	s3,a5,s5
    25cc:	fff78793          	addi	a5,a5,-1
    25d0:	f8dff06f          	j	255c <fatfs_compare_names+0x100>
    25d4:	0007c603          	lbu	a2,0(a5)
    25d8:	f8d61ee3          	bne	a2,a3,2574 <fatfs_compare_names+0x118>
    25dc:	41478933          	sub	s2,a5,s4
    25e0:	fff78793          	addi	a5,a5,-1
    25e4:	f8dff06f          	j	2570 <fatfs_compare_names+0x114>

000025e8 <_check_file_open>:
    25e8:	fe010113          	addi	sp,sp,-32
    25ec:	000057b7          	lui	a5,0x5
    25f0:	00812c23          	sw	s0,24(sp)
    25f4:	8bc7a403          	lw	s0,-1860(a5) # 48bc <_open_file_list>
    25f8:	00912a23          	sw	s1,20(sp)
    25fc:	00112e23          	sw	ra,28(sp)
    2600:	01212823          	sw	s2,16(sp)
    2604:	01312623          	sw	s3,12(sp)
    2608:	00050493          	mv	s1,a0
    260c:	00041663          	bnez	s0,2618 <_check_file_open+0x30>
    2610:	00000513          	li	a0,0
    2614:	03c0006f          	j	2650 <_check_file_open+0x68>
    2618:	bc440793          	addi	a5,s0,-1084
    261c:	00f49663          	bne	s1,a5,2628 <_check_file_open+0x40>
    2620:	00442403          	lw	s0,4(s0)
    2624:	fe9ff06f          	j	260c <_check_file_open+0x24>
    2628:	01448593          	addi	a1,s1,20
    262c:	bd840513          	addi	a0,s0,-1064
    2630:	00000097          	auipc	ra,0x0
    2634:	e2c080e7          	jalr	-468(ra) # 245c <fatfs_compare_names>
    2638:	fe0504e3          	beqz	a0,2620 <_check_file_open+0x38>
    263c:	11848593          	addi	a1,s1,280
    2640:	cdc40513          	addi	a0,s0,-804
    2644:	00000097          	auipc	ra,0x0
    2648:	e18080e7          	jalr	-488(ra) # 245c <fatfs_compare_names>
    264c:	fc050ae3          	beqz	a0,2620 <_check_file_open+0x38>
    2650:	01c12083          	lw	ra,28(sp)
    2654:	01812403          	lw	s0,24(sp)
    2658:	01412483          	lw	s1,20(sp)
    265c:	01012903          	lw	s2,16(sp)
    2660:	00c12983          	lw	s3,12(sp)
    2664:	02010113          	addi	sp,sp,32
    2668:	00008067          	ret

0000266c <fatfs_fat_init>:
    266c:	ff010113          	addi	sp,sp,-16
    2670:	00812423          	sw	s0,8(sp)
    2674:	00912223          	sw	s1,4(sp)
    2678:	00112623          	sw	ra,12(sp)
    267c:	fff00793          	li	a5,-1
    2680:	25850493          	addi	s1,a0,600
    2684:	00050413          	mv	s0,a0
    2688:	44f52c23          	sw	a5,1112(a0)
    268c:	24052a23          	sw	zero,596(a0)
    2690:	44052e23          	sw	zero,1116(a0)
    2694:	20000613          	li	a2,512
    2698:	00048513          	mv	a0,s1
    269c:	00000593          	li	a1,0
    26a0:	fffff097          	auipc	ra,0xfffff
    26a4:	870080e7          	jalr	-1936(ra) # f10 <memset>
    26a8:	25442783          	lw	a5,596(s0)
    26ac:	00c12083          	lw	ra,12(sp)
    26b0:	24942a23          	sw	s1,596(s0)
    26b4:	46042023          	sw	zero,1120(s0)
    26b8:	46f42223          	sw	a5,1124(s0)
    26bc:	00812403          	lw	s0,8(sp)
    26c0:	00412483          	lw	s1,4(sp)
    26c4:	01010113          	addi	sp,sp,16
    26c8:	00008067          	ret

000026cc <fatfs_init>:
    26cc:	fd010113          	addi	sp,sp,-48
    26d0:	02812423          	sw	s0,40(sp)
    26d4:	02112623          	sw	ra,44(sp)
    26d8:	02912223          	sw	s1,36(sp)
    26dc:	03212023          	sw	s2,32(sp)
    26e0:	01312e23          	sw	s3,28(sp)
    26e4:	fff00793          	li	a5,-1
    26e8:	24f52223          	sw	a5,580(a0)
    26ec:	24052423          	sw	zero,584(a0)
    26f0:	02052223          	sw	zero,36(a0)
    26f4:	00050413          	mv	s0,a0
    26f8:	00000097          	auipc	ra,0x0
    26fc:	f74080e7          	jalr	-140(ra) # 266c <fatfs_fat_init>
    2700:	03442783          	lw	a5,52(s0)
    2704:	02079463          	bnez	a5,272c <fatfs_init+0x60>
    2708:	fff00713          	li	a4,-1
    270c:	02c12083          	lw	ra,44(sp)
    2710:	02812403          	lw	s0,40(sp)
    2714:	02412483          	lw	s1,36(sp)
    2718:	02012903          	lw	s2,32(sp)
    271c:	01c12983          	lw	s3,28(sp)
    2720:	00070513          	mv	a0,a4
    2724:	03010113          	addi	sp,sp,48
    2728:	00008067          	ret
    272c:	04440593          	addi	a1,s0,68
    2730:	00100613          	li	a2,1
    2734:	00000513          	li	a0,0
    2738:	00b12623          	sw	a1,12(sp)
    273c:	000780e7          	jalr	a5
    2740:	fc0504e3          	beqz	a0,2708 <fatfs_init+0x3c>
    2744:	24244703          	lbu	a4,578(s0)
    2748:	05500793          	li	a5,85
    274c:	00c12583          	lw	a1,12(sp)
    2750:	00f70663          	beq	a4,a5,275c <fatfs_init+0x90>
    2754:	ffd00713          	li	a4,-3
    2758:	fb5ff06f          	j	270c <fatfs_init+0x40>
    275c:	24344703          	lbu	a4,579(s0)
    2760:	0aa00793          	li	a5,170
    2764:	fef718e3          	bne	a4,a5,2754 <fatfs_init+0x88>
    2768:	20644783          	lbu	a5,518(s0)
    276c:	00600713          	li	a4,6
    2770:	02f76463          	bltu	a4,a5,2798 <fatfs_init+0xcc>
    2774:	00400713          	li	a4,4
    2778:	00f76663          	bltu	a4,a5,2784 <fatfs_init+0xb8>
    277c:	00000513          	li	a0,0
    2780:	02078663          	beqz	a5,27ac <fatfs_init+0xe0>
    2784:	20c45503          	lhu	a0,524(s0)
    2788:	20a45783          	lhu	a5,522(s0)
    278c:	01051513          	slli	a0,a0,0x10
    2790:	00f56533          	or	a0,a0,a5
    2794:	0180006f          	j	27ac <fatfs_init+0xe0>
    2798:	00c00713          	li	a4,12
    279c:	12f76663          	bltu	a4,a5,28c8 <fatfs_init+0x1fc>
    27a0:	00a00713          	li	a4,10
    27a4:	00000513          	li	a0,0
    27a8:	fcf76ee3          	bltu	a4,a5,2784 <fatfs_init+0xb8>
    27ac:	03442783          	lw	a5,52(s0)
    27b0:	00a42e23          	sw	a0,28(s0)
    27b4:	00100613          	li	a2,1
    27b8:	000780e7          	jalr	a5
    27bc:	f40506e3          	beqz	a0,2708 <fatfs_init+0x3c>
    27c0:	05044783          	lbu	a5,80(s0)
    27c4:	04f44703          	lbu	a4,79(s0)
    27c8:	20000693          	li	a3,512
    27cc:	00879793          	slli	a5,a5,0x8
    27d0:	00e7e7b3          	or	a5,a5,a4
    27d4:	ffe00713          	li	a4,-2
    27d8:	f2d79ae3          	bne	a5,a3,270c <fatfs_init+0x40>
    27dc:	05644483          	lbu	s1,86(s0)
    27e0:	05544783          	lbu	a5,85(s0)
    27e4:	05144983          	lbu	s3,81(s0)
    27e8:	00849493          	slli	s1,s1,0x8
    27ec:	05a45583          	lhu	a1,90(s0)
    27f0:	00f4e4b3          	or	s1,s1,a5
    27f4:	01340023          	sb	s3,0(s0)
    27f8:	02941423          	sh	s1,40(s0)
    27fc:	05245903          	lhu	s2,82(s0)
    2800:	05444503          	lbu	a0,84(s0)
    2804:	00059463          	bnez	a1,280c <fatfs_init+0x140>
    2808:	06842583          	lw	a1,104(s0)
    280c:	07042783          	lw	a5,112(s0)
    2810:	02b42023          	sw	a1,32(s0)
    2814:	00549493          	slli	s1,s1,0x5
    2818:	00f42423          	sw	a5,8(s0)
    281c:	07445783          	lhu	a5,116(s0)
    2820:	1ff48493          	addi	s1,s1,511
    2824:	4094d493          	srai	s1,s1,0x9
    2828:	00f41c23          	sh	a5,24(s0)
    282c:	fffff097          	auipc	ra,0xfffff
    2830:	e30080e7          	jalr	-464(ra) # 165c <__mulsi3>
    2834:	00a907b3          	add	a5,s2,a0
    2838:	00f42623          	sw	a5,12(s0)
    283c:	01c42783          	lw	a5,28(s0)
    2840:	24245703          	lhu	a4,578(s0)
    2844:	00942823          	sw	s1,16(s0)
    2848:	00f907b3          	add	a5,s2,a5
    284c:	00f42a23          	sw	a5,20(s0)
    2850:	00f507b3          	add	a5,a0,a5
    2854:	00f42223          	sw	a5,4(s0)
    2858:	0000b7b7          	lui	a5,0xb
    285c:	a5578793          	addi	a5,a5,-1451 # aa55 <_files+0x1d21>
    2860:	eef71ae3          	bne	a4,a5,2754 <fatfs_init+0x88>
    2864:	05844783          	lbu	a5,88(s0)
    2868:	05744703          	lbu	a4,87(s0)
    286c:	00879793          	slli	a5,a5,0x8
    2870:	00e7e7b3          	or	a5,a5,a4
    2874:	00079463          	bnez	a5,287c <fatfs_init+0x1b0>
    2878:	06442783          	lw	a5,100(s0)
    287c:	ffb00713          	li	a4,-5
    2880:	e80986e3          	beqz	s3,270c <fatfs_init+0x40>
    2884:	00990933          	add	s2,s2,s1
    2888:	00a90533          	add	a0,s2,a0
    288c:	40a78533          	sub	a0,a5,a0
    2890:	00098593          	mv	a1,s3
    2894:	ffffe097          	auipc	ra,0xffffe
    2898:	5d0080e7          	jalr	1488(ra) # e64 <__udivsi3>
    289c:	000017b7          	lui	a5,0x1
    28a0:	ff478793          	addi	a5,a5,-12 # ff4 <oled_init_mode+0x24>
    28a4:	ffb00713          	li	a4,-5
    28a8:	e6a7f2e3          	bgeu	a5,a0,270c <fatfs_init+0x40>
    28ac:	000107b7          	lui	a5,0x10
    28b0:	ff478793          	addi	a5,a5,-12 # fff4 <_files+0x72c0>
    28b4:	02a7e663          	bltu	a5,a0,28e0 <fatfs_init+0x214>
    28b8:	00042423          	sw	zero,8(s0)
    28bc:	02042823          	sw	zero,48(s0)
    28c0:	00000713          	li	a4,0
    28c4:	e49ff06f          	j	270c <fatfs_init+0x40>
    28c8:	ff278793          	addi	a5,a5,-14
    28cc:	0ff7f793          	zext.b	a5,a5
    28d0:	00100713          	li	a4,1
    28d4:	00000513          	li	a0,0
    28d8:	eaf776e3          	bgeu	a4,a5,2784 <fatfs_init+0xb8>
    28dc:	ed1ff06f          	j	27ac <fatfs_init+0xe0>
    28e0:	00100793          	li	a5,1
    28e4:	02f42823          	sw	a5,48(s0)
    28e8:	fd9ff06f          	j	28c0 <fatfs_init+0x1f4>

000028ec <fl_attach_media>:
    28ec:	000057b7          	lui	a5,0x5
    28f0:	8c87a783          	lw	a5,-1848(a5) # 48c8 <_filelib_init>
    28f4:	fe010113          	addi	sp,sp,-32
    28f8:	00812c23          	sw	s0,24(sp)
    28fc:	00112e23          	sw	ra,28(sp)
    2900:	00050413          	mv	s0,a0
    2904:	00079a63          	bnez	a5,2918 <fl_attach_media+0x2c>
    2908:	00b12623          	sw	a1,12(sp)
    290c:	fffff097          	auipc	ra,0xfffff
    2910:	1e4080e7          	jalr	484(ra) # 1af0 <fl_init>
    2914:	00c12583          	lw	a1,12(sp)
    2918:	000097b7          	lui	a5,0x9
    291c:	8cc78513          	addi	a0,a5,-1844 # 88cc <_fs>
    2920:	02b52c23          	sw	a1,56(a0)
    2924:	02852a23          	sw	s0,52(a0)
    2928:	00000097          	auipc	ra,0x0
    292c:	da4080e7          	jalr	-604(ra) # 26cc <fatfs_init>
    2930:	00050593          	mv	a1,a0
    2934:	02050863          	beqz	a0,2964 <fl_attach_media+0x78>
    2938:	00a12623          	sw	a0,12(sp)
    293c:	00004537          	lui	a0,0x4
    2940:	65850513          	addi	a0,a0,1624 # 4658 <LEDS+0x74>
    2944:	fffff097          	auipc	ra,0xfffff
    2948:	ba4080e7          	jalr	-1116(ra) # 14e8 <printf>
    294c:	00c12583          	lw	a1,12(sp)
    2950:	01c12083          	lw	ra,28(sp)
    2954:	01812403          	lw	s0,24(sp)
    2958:	00058513          	mv	a0,a1
    295c:	02010113          	addi	sp,sp,32
    2960:	00008067          	ret
    2964:	000057b7          	lui	a5,0x5
    2968:	00100713          	li	a4,1
    296c:	8ce7a223          	sw	a4,-1852(a5) # 48c4 <_filelib_valid>
    2970:	fe1ff06f          	j	2950 <fl_attach_media+0x64>

00002974 <fatfs_fat_purge>:
    2974:	25452583          	lw	a1,596(a0)
    2978:	fe010113          	addi	sp,sp,-32
    297c:	00812c23          	sw	s0,24(sp)
    2980:	00112e23          	sw	ra,28(sp)
    2984:	00050413          	mv	s0,a0
    2988:	00059663          	bnez	a1,2994 <fatfs_fat_purge+0x20>
    298c:	00100513          	li	a0,1
    2990:	02c0006f          	j	29bc <fatfs_fat_purge+0x48>
    2994:	2045a783          	lw	a5,516(a1)
    2998:	00079663          	bnez	a5,29a4 <fatfs_fat_purge+0x30>
    299c:	20c5a583          	lw	a1,524(a1)
    29a0:	fe9ff06f          	j	2988 <fatfs_fat_purge+0x14>
    29a4:	00040513          	mv	a0,s0
    29a8:	00b12623          	sw	a1,12(sp)
    29ac:	fffff097          	auipc	ra,0xfffff
    29b0:	de4080e7          	jalr	-540(ra) # 1790 <fatfs_fat_writeback>
    29b4:	00c12583          	lw	a1,12(sp)
    29b8:	fe0512e3          	bnez	a0,299c <fatfs_fat_purge+0x28>
    29bc:	01c12083          	lw	ra,28(sp)
    29c0:	01812403          	lw	s0,24(sp)
    29c4:	02010113          	addi	sp,sp,32
    29c8:	00008067          	ret

000029cc <fatfs_find_next_cluster>:
    29cc:	ff010113          	addi	sp,sp,-16
    29d0:	00812423          	sw	s0,8(sp)
    29d4:	01212023          	sw	s2,0(sp)
    29d8:	00112623          	sw	ra,12(sp)
    29dc:	00912223          	sw	s1,4(sp)
    29e0:	00050913          	mv	s2,a0
    29e4:	00200413          	li	s0,2
    29e8:	00058463          	beqz	a1,29f0 <fatfs_find_next_cluster+0x24>
    29ec:	00058413          	mv	s0,a1
    29f0:	03092783          	lw	a5,48(s2)
    29f4:	00745493          	srli	s1,s0,0x7
    29f8:	00079463          	bnez	a5,2a00 <fatfs_find_next_cluster+0x34>
    29fc:	00845493          	srli	s1,s0,0x8
    2a00:	01492583          	lw	a1,20(s2)
    2a04:	00090513          	mv	a0,s2
    2a08:	00b485b3          	add	a1,s1,a1
    2a0c:	fffff097          	auipc	ra,0xfffff
    2a10:	e08080e7          	jalr	-504(ra) # 1814 <fatfs_fat_read_sector>
    2a14:	00050793          	mv	a5,a0
    2a18:	fff00513          	li	a0,-1
    2a1c:	04078863          	beqz	a5,2a6c <fatfs_find_next_cluster+0xa0>
    2a20:	03092703          	lw	a4,48(s2)
    2a24:	2087a783          	lw	a5,520(a5)
    2a28:	04071e63          	bnez	a4,2a84 <fatfs_find_next_cluster+0xb8>
    2a2c:	00849493          	slli	s1,s1,0x8
    2a30:	40940433          	sub	s0,s0,s1
    2a34:	00141413          	slli	s0,s0,0x1
    2a38:	01041413          	slli	s0,s0,0x10
    2a3c:	01045413          	srli	s0,s0,0x10
    2a40:	008787b3          	add	a5,a5,s0
    2a44:	0017c503          	lbu	a0,1(a5)
    2a48:	0007c783          	lbu	a5,0(a5)
    2a4c:	00851513          	slli	a0,a0,0x8
    2a50:	00f50533          	add	a0,a0,a5
    2a54:	ffff07b7          	lui	a5,0xffff0
    2a58:	00878793          	addi	a5,a5,8 # ffff0008 <__stacktop+0xfffe0008>
    2a5c:	00f507b3          	add	a5,a0,a5
    2a60:	00700713          	li	a4,7
    2a64:	00f76463          	bltu	a4,a5,2a6c <fatfs_find_next_cluster+0xa0>
    2a68:	fff00513          	li	a0,-1
    2a6c:	00c12083          	lw	ra,12(sp)
    2a70:	00812403          	lw	s0,8(sp)
    2a74:	00412483          	lw	s1,4(sp)
    2a78:	00012903          	lw	s2,0(sp)
    2a7c:	01010113          	addi	sp,sp,16
    2a80:	00008067          	ret
    2a84:	00749493          	slli	s1,s1,0x7
    2a88:	40940433          	sub	s0,s0,s1
    2a8c:	00241413          	slli	s0,s0,0x2
    2a90:	01041413          	slli	s0,s0,0x10
    2a94:	01045413          	srli	s0,s0,0x10
    2a98:	008787b3          	add	a5,a5,s0
    2a9c:	0037c503          	lbu	a0,3(a5)
    2aa0:	0027c703          	lbu	a4,2(a5)
    2aa4:	01851513          	slli	a0,a0,0x18
    2aa8:	01071713          	slli	a4,a4,0x10
    2aac:	00e50533          	add	a0,a0,a4
    2ab0:	0007c703          	lbu	a4,0(a5)
    2ab4:	0017c783          	lbu	a5,1(a5)
    2ab8:	00e50533          	add	a0,a0,a4
    2abc:	00879793          	slli	a5,a5,0x8
    2ac0:	00f50533          	add	a0,a0,a5
    2ac4:	00451513          	slli	a0,a0,0x4
    2ac8:	00455513          	srli	a0,a0,0x4
    2acc:	f00007b7          	lui	a5,0xf0000
    2ad0:	f89ff06f          	j	2a58 <fatfs_find_next_cluster+0x8c>

00002ad4 <fatfs_sector_reader>:
    2ad4:	03052783          	lw	a5,48(a0)
    2ad8:	fe010113          	addi	sp,sp,-32
    2adc:	00812c23          	sw	s0,24(sp)
    2ae0:	01212823          	sw	s2,16(sp)
    2ae4:	01512223          	sw	s5,4(sp)
    2ae8:	00112e23          	sw	ra,28(sp)
    2aec:	00912a23          	sw	s1,20(sp)
    2af0:	01312623          	sw	s3,12(sp)
    2af4:	01412423          	sw	s4,8(sp)
    2af8:	01612023          	sw	s6,0(sp)
    2afc:	00f5e7b3          	or	a5,a1,a5
    2b00:	00050413          	mv	s0,a0
    2b04:	00060913          	mv	s2,a2
    2b08:	00068a93          	mv	s5,a3
    2b0c:	08079063          	bnez	a5,2b8c <fatfs_sector_reader+0xb8>
    2b10:	01052783          	lw	a5,16(a0)
    2b14:	02f66863          	bltu	a2,a5,2b44 <fatfs_sector_reader+0x70>
    2b18:	00000513          	li	a0,0
    2b1c:	01c12083          	lw	ra,28(sp)
    2b20:	01812403          	lw	s0,24(sp)
    2b24:	01412483          	lw	s1,20(sp)
    2b28:	01012903          	lw	s2,16(sp)
    2b2c:	00c12983          	lw	s3,12(sp)
    2b30:	00812a03          	lw	s4,8(sp)
    2b34:	00412a83          	lw	s5,4(sp)
    2b38:	00012b03          	lw	s6,0(sp)
    2b3c:	02010113          	addi	sp,sp,32
    2b40:	00008067          	ret
    2b44:	01c52503          	lw	a0,28(a0)
    2b48:	00c42783          	lw	a5,12(s0)
    2b4c:	00f50533          	add	a0,a0,a5
    2b50:	01250533          	add	a0,a0,s2
    2b54:	0a0a8663          	beqz	s5,2c00 <fatfs_sector_reader+0x12c>
    2b58:	03442783          	lw	a5,52(s0)
    2b5c:	00100613          	li	a2,1
    2b60:	000a8593          	mv	a1,s5
    2b64:	01812403          	lw	s0,24(sp)
    2b68:	01c12083          	lw	ra,28(sp)
    2b6c:	01412483          	lw	s1,20(sp)
    2b70:	01012903          	lw	s2,16(sp)
    2b74:	00c12983          	lw	s3,12(sp)
    2b78:	00812a03          	lw	s4,8(sp)
    2b7c:	00412a83          	lw	s5,4(sp)
    2b80:	00012b03          	lw	s6,0(sp)
    2b84:	02010113          	addi	sp,sp,32
    2b88:	00078067          	jr	a5 # f0000000 <__stacktop+0xefff0000>
    2b8c:	00054783          	lbu	a5,0(a0)
    2b90:	00058493          	mv	s1,a1
    2b94:	00060513          	mv	a0,a2
    2b98:	00078593          	mv	a1,a5
    2b9c:	00078a13          	mv	s4,a5
    2ba0:	ffffe097          	auipc	ra,0xffffe
    2ba4:	2c4080e7          	jalr	708(ra) # e64 <__udivsi3>
    2ba8:	00050b13          	mv	s6,a0
    2bac:	00000993          	li	s3,0
    2bb0:	03699a63          	bne	s3,s6,2be4 <fatfs_sector_reader+0x110>
    2bb4:	fff00793          	li	a5,-1
    2bb8:	f6f480e3          	beq	s1,a5,2b18 <fatfs_sector_reader+0x44>
    2bbc:	000a0593          	mv	a1,s4
    2bc0:	00090513          	mv	a0,s2
    2bc4:	ffffe097          	auipc	ra,0xffffe
    2bc8:	2e8080e7          	jalr	744(ra) # eac <__umodsi3>
    2bcc:	00050913          	mv	s2,a0
    2bd0:	00048593          	mv	a1,s1
    2bd4:	00040513          	mv	a0,s0
    2bd8:	fffff097          	auipc	ra,0xfffff
    2bdc:	de8080e7          	jalr	-536(ra) # 19c0 <fatfs_lba_of_cluster>
    2be0:	f71ff06f          	j	2b50 <fatfs_sector_reader+0x7c>
    2be4:	00048593          	mv	a1,s1
    2be8:	00040513          	mv	a0,s0
    2bec:	00000097          	auipc	ra,0x0
    2bf0:	de0080e7          	jalr	-544(ra) # 29cc <fatfs_find_next_cluster>
    2bf4:	00050493          	mv	s1,a0
    2bf8:	00198993          	addi	s3,s3,1
    2bfc:	fb5ff06f          	j	2bb0 <fatfs_sector_reader+0xdc>
    2c00:	24442783          	lw	a5,580(s0)
    2c04:	00a78c63          	beq	a5,a0,2c1c <fatfs_sector_reader+0x148>
    2c08:	03442783          	lw	a5,52(s0)
    2c0c:	24a42223          	sw	a0,580(s0)
    2c10:	00100613          	li	a2,1
    2c14:	04440593          	addi	a1,s0,68
    2c18:	f4dff06f          	j	2b64 <fatfs_sector_reader+0x90>
    2c1c:	00100513          	li	a0,1
    2c20:	efdff06f          	j	2b1c <fatfs_sector_reader+0x48>

00002c24 <fatfs_get_file_entry>:
    2c24:	eb010113          	addi	sp,sp,-336
    2c28:	14812423          	sw	s0,328(sp)
    2c2c:	14912223          	sw	s1,324(sp)
    2c30:	13312e23          	sw	s3,316(sp)
    2c34:	13712623          	sw	s7,300(sp)
    2c38:	13812423          	sw	s8,296(sp)
    2c3c:	13912223          	sw	s9,292(sp)
    2c40:	14112623          	sw	ra,332(sp)
    2c44:	15212023          	sw	s2,320(sp)
    2c48:	13412c23          	sw	s4,312(sp)
    2c4c:	13512a23          	sw	s5,308(sp)
    2c50:	13612823          	sw	s6,304(sp)
    2c54:	00050993          	mv	s3,a0
    2c58:	00058c93          	mv	s9,a1
    2c5c:	00060b93          	mv	s7,a2
    2c60:	00068c13          	mv	s8,a3
    2c64:	10010ea3          	sb	zero,285(sp)
    2c68:	01810413          	addi	s0,sp,24
    2c6c:	11c10493          	addi	s1,sp,284
    2c70:	00040513          	mv	a0,s0
    2c74:	00d00613          	li	a2,13
    2c78:	00000593          	li	a1,0
    2c7c:	00d40413          	addi	s0,s0,13
    2c80:	ffffe097          	auipc	ra,0xffffe
    2c84:	290080e7          	jalr	656(ra) # f10 <memset>
    2c88:	fe9414e3          	bne	s0,s1,2c70 <fatfs_get_file_entry+0x4c>
    2c8c:	00000493          	li	s1,0
    2c90:	24498a13          	addi	s4,s3,580
    2c94:	00810913          	addi	s2,sp,8
    2c98:	00800a93          	li	s5,8
    2c9c:	02e00b13          	li	s6,46
    2ca0:	00000693          	li	a3,0
    2ca4:	00048613          	mv	a2,s1
    2ca8:	000c8593          	mv	a1,s9
    2cac:	00098513          	mv	a0,s3
    2cb0:	00000097          	auipc	ra,0x0
    2cb4:	e24080e7          	jalr	-476(ra) # 2ad4 <fatfs_sector_reader>
    2cb8:	08050c63          	beqz	a0,2d50 <fatfs_get_file_entry+0x12c>
    2cbc:	00148493          	addi	s1,s1,1
    2cc0:	04498413          	addi	s0,s3,68
    2cc4:	00040513          	mv	a0,s0
    2cc8:	fffff097          	auipc	ra,0xfffff
    2ccc:	f98080e7          	jalr	-104(ra) # 1c60 <fatfs_entry_lfn_text>
    2cd0:	02050063          	beqz	a0,2cf0 <fatfs_get_file_entry+0xcc>
    2cd4:	00040593          	mv	a1,s0
    2cd8:	01810513          	addi	a0,sp,24
    2cdc:	fffff097          	auipc	ra,0xfffff
    2ce0:	e7c080e7          	jalr	-388(ra) # 1b58 <fatfs_lfn_cache_entry>
    2ce4:	02040413          	addi	s0,s0,32
    2ce8:	fd441ee3          	bne	s0,s4,2cc4 <fatfs_get_file_entry+0xa0>
    2cec:	fb5ff06f          	j	2ca0 <fatfs_get_file_entry+0x7c>
    2cf0:	00040513          	mv	a0,s0
    2cf4:	fffff097          	auipc	ra,0xfffff
    2cf8:	f80080e7          	jalr	-128(ra) # 1c74 <fatfs_entry_lfn_invalid>
    2cfc:	00050663          	beqz	a0,2d08 <fatfs_get_file_entry+0xe4>
    2d00:	10010ea3          	sb	zero,285(sp)
    2d04:	fe1ff06f          	j	2ce4 <fatfs_get_file_entry+0xc0>
    2d08:	00040593          	mv	a1,s0
    2d0c:	01810513          	addi	a0,sp,24
    2d10:	fffff097          	auipc	ra,0xfffff
    2d14:	f98080e7          	jalr	-104(ra) # 1ca8 <fatfs_entry_lfn_exists>
    2d18:	06050663          	beqz	a0,2d84 <fatfs_get_file_entry+0x160>
    2d1c:	01810513          	addi	a0,sp,24
    2d20:	fffff097          	auipc	ra,0xfffff
    2d24:	f04080e7          	jalr	-252(ra) # 1c24 <fatfs_lfn_cache_get>
    2d28:	000b8593          	mv	a1,s7
    2d2c:	fffff097          	auipc	ra,0xfffff
    2d30:	730080e7          	jalr	1840(ra) # 245c <fatfs_compare_names>
    2d34:	fc0506e3          	beqz	a0,2d00 <fatfs_get_file_entry+0xdc>
    2d38:	02000613          	li	a2,32
    2d3c:	00040593          	mv	a1,s0
    2d40:	000c0513          	mv	a0,s8
    2d44:	ffffe097          	auipc	ra,0xffffe
    2d48:	1e8080e7          	jalr	488(ra) # f2c <memcpy>
    2d4c:	00100513          	li	a0,1
    2d50:	14c12083          	lw	ra,332(sp)
    2d54:	14812403          	lw	s0,328(sp)
    2d58:	14412483          	lw	s1,324(sp)
    2d5c:	14012903          	lw	s2,320(sp)
    2d60:	13c12983          	lw	s3,316(sp)
    2d64:	13812a03          	lw	s4,312(sp)
    2d68:	13412a83          	lw	s5,308(sp)
    2d6c:	13012b03          	lw	s6,304(sp)
    2d70:	12c12b83          	lw	s7,300(sp)
    2d74:	12812c03          	lw	s8,296(sp)
    2d78:	12412c83          	lw	s9,292(sp)
    2d7c:	15010113          	addi	sp,sp,336
    2d80:	00008067          	ret
    2d84:	00040513          	mv	a0,s0
    2d88:	fffff097          	auipc	ra,0xfffff
    2d8c:	f70080e7          	jalr	-144(ra) # 1cf8 <fatfs_entry_sfn_only>
    2d90:	f4050ae3          	beqz	a0,2ce4 <fatfs_get_file_entry+0xc0>
    2d94:	00d00613          	li	a2,13
    2d98:	00000593          	li	a1,0
    2d9c:	00090513          	mv	a0,s2
    2da0:	ffffe097          	auipc	ra,0xffffe
    2da4:	170080e7          	jalr	368(ra) # f10 <memset>
    2da8:	00000793          	li	a5,0
    2dac:	00f406b3          	add	a3,s0,a5
    2db0:	0006c683          	lbu	a3,0(a3)
    2db4:	00f90733          	add	a4,s2,a5
    2db8:	00178793          	addi	a5,a5,1
    2dbc:	00d70023          	sb	a3,0(a4)
    2dc0:	ff5796e3          	bne	a5,s5,2dac <fatfs_get_file_entry+0x188>
    2dc4:	00844703          	lbu	a4,8(s0)
    2dc8:	00944783          	lbu	a5,9(s0)
    2dcc:	00a44683          	lbu	a3,10(s0)
    2dd0:	00e108a3          	sb	a4,17(sp)
    2dd4:	00f10923          	sb	a5,18(sp)
    2dd8:	fe070713          	addi	a4,a4,-32
    2ddc:	fe078793          	addi	a5,a5,-32
    2de0:	00f037b3          	snez	a5,a5
    2de4:	00e03733          	snez	a4,a4
    2de8:	00d109a3          	sb	a3,19(sp)
    2dec:	00e7e7b3          	or	a5,a5,a4
    2df0:	00079863          	bnez	a5,2e00 <fatfs_get_file_entry+0x1dc>
    2df4:	fe068693          	addi	a3,a3,-32
    2df8:	02000793          	li	a5,32
    2dfc:	00068a63          	beqz	a3,2e10 <fatfs_get_file_entry+0x1ec>
    2e00:	00814703          	lbu	a4,8(sp)
    2e04:	02e00793          	li	a5,46
    2e08:	01671463          	bne	a4,s6,2e10 <fatfs_get_file_entry+0x1ec>
    2e0c:	02000793          	li	a5,32
    2e10:	00f10823          	sb	a5,16(sp)
    2e14:	000b8593          	mv	a1,s7
    2e18:	00090513          	mv	a0,s2
    2e1c:	f11ff06f          	j	2d2c <fatfs_get_file_entry+0x108>

00002e20 <_open_directory>:
    2e20:	eb010113          	addi	sp,sp,-336
    2e24:	15212023          	sw	s2,320(sp)
    2e28:	00009937          	lui	s2,0x9
    2e2c:	8cc90913          	addi	s2,s2,-1844 # 88cc <_fs>
    2e30:	14812423          	sw	s0,328(sp)
    2e34:	00892403          	lw	s0,8(s2)
    2e38:	14912223          	sw	s1,324(sp)
    2e3c:	13312e23          	sw	s3,316(sp)
    2e40:	13412c23          	sw	s4,312(sp)
    2e44:	13512a23          	sw	s5,308(sp)
    2e48:	13612823          	sw	s6,304(sp)
    2e4c:	14112623          	sw	ra,332(sp)
    2e50:	00050a13          	mv	s4,a0
    2e54:	00058a93          	mv	s5,a1
    2e58:	fffff097          	auipc	ra,0xfffff
    2e5c:	3bc080e7          	jalr	956(ra) # 2214 <fatfs_total_path_levels>
    2e60:	00050b13          	mv	s6,a0
    2e64:	00000493          	li	s1,0
    2e68:	fff00993          	li	s3,-1
    2e6c:	009b5863          	bge	s6,s1,2e7c <_open_directory+0x5c>
    2e70:	008aa023          	sw	s0,0(s5)
    2e74:	00100513          	li	a0,1
    2e78:	0240006f          	j	2e9c <_open_directory+0x7c>
    2e7c:	10400693          	li	a3,260
    2e80:	02c10613          	addi	a2,sp,44
    2e84:	00048593          	mv	a1,s1
    2e88:	000a0513          	mv	a0,s4
    2e8c:	fffff097          	auipc	ra,0xfffff
    2e90:	3f8080e7          	jalr	1016(ra) # 2284 <fatfs_get_substring>
    2e94:	03351863          	bne	a0,s3,2ec4 <_open_directory+0xa4>
    2e98:	00000513          	li	a0,0
    2e9c:	14c12083          	lw	ra,332(sp)
    2ea0:	14812403          	lw	s0,328(sp)
    2ea4:	14412483          	lw	s1,324(sp)
    2ea8:	14012903          	lw	s2,320(sp)
    2eac:	13c12983          	lw	s3,316(sp)
    2eb0:	13812a03          	lw	s4,312(sp)
    2eb4:	13412a83          	lw	s5,308(sp)
    2eb8:	13012b03          	lw	s6,304(sp)
    2ebc:	15010113          	addi	sp,sp,336
    2ec0:	00008067          	ret
    2ec4:	00c10693          	addi	a3,sp,12
    2ec8:	02c10613          	addi	a2,sp,44
    2ecc:	00040593          	mv	a1,s0
    2ed0:	00090513          	mv	a0,s2
    2ed4:	00000097          	auipc	ra,0x0
    2ed8:	d50080e7          	jalr	-688(ra) # 2c24 <fatfs_get_file_entry>
    2edc:	fa050ee3          	beqz	a0,2e98 <_open_directory+0x78>
    2ee0:	01714783          	lbu	a5,23(sp)
    2ee4:	0107f793          	andi	a5,a5,16
    2ee8:	fa0788e3          	beqz	a5,2e98 <_open_directory+0x78>
    2eec:	02015403          	lhu	s0,32(sp)
    2ef0:	02615783          	lhu	a5,38(sp)
    2ef4:	00148493          	addi	s1,s1,1
    2ef8:	01041413          	slli	s0,s0,0x10
    2efc:	00f40433          	add	s0,s0,a5
    2f00:	f6dff06f          	j	2e6c <_open_directory+0x4c>

00002f04 <_open_file>:
    2f04:	fc010113          	addi	sp,sp,-64
    2f08:	03312623          	sw	s3,44(sp)
    2f0c:	02112e23          	sw	ra,60(sp)
    2f10:	02812c23          	sw	s0,56(sp)
    2f14:	02912a23          	sw	s1,52(sp)
    2f18:	03212823          	sw	s2,48(sp)
    2f1c:	00050993          	mv	s3,a0
    2f20:	fffff097          	auipc	ra,0xfffff
    2f24:	9e0080e7          	jalr	-1568(ra) # 1900 <_allocate_file>
    2f28:	06050463          	beqz	a0,2f90 <_open_file+0x8c>
    2f2c:	01450913          	addi	s2,a0,20
    2f30:	00050413          	mv	s0,a0
    2f34:	10400613          	li	a2,260
    2f38:	00000593          	li	a1,0
    2f3c:	00090513          	mv	a0,s2
    2f40:	ffffe097          	auipc	ra,0xffffe
    2f44:	fd0080e7          	jalr	-48(ra) # f10 <memset>
    2f48:	11840493          	addi	s1,s0,280
    2f4c:	10400613          	li	a2,260
    2f50:	00000593          	li	a1,0
    2f54:	00048513          	mv	a0,s1
    2f58:	ffffe097          	auipc	ra,0xffffe
    2f5c:	fb8080e7          	jalr	-72(ra) # f10 <memset>
    2f60:	10400713          	li	a4,260
    2f64:	00048693          	mv	a3,s1
    2f68:	00070613          	mv	a2,a4
    2f6c:	00090593          	mv	a1,s2
    2f70:	00098513          	mv	a0,s3
    2f74:	fffff097          	auipc	ra,0xfffff
    2f78:	3f8080e7          	jalr	1016(ra) # 236c <fatfs_split_path>
    2f7c:	fff00793          	li	a5,-1
    2f80:	02f51a63          	bne	a0,a5,2fb4 <_open_file+0xb0>
    2f84:	00040513          	mv	a0,s0
    2f88:	fffff097          	auipc	ra,0xfffff
    2f8c:	9f0080e7          	jalr	-1552(ra) # 1978 <_free_file>
    2f90:	00000413          	li	s0,0
    2f94:	03c12083          	lw	ra,60(sp)
    2f98:	00040513          	mv	a0,s0
    2f9c:	03812403          	lw	s0,56(sp)
    2fa0:	03412483          	lw	s1,52(sp)
    2fa4:	03012903          	lw	s2,48(sp)
    2fa8:	02c12983          	lw	s3,44(sp)
    2fac:	04010113          	addi	sp,sp,64
    2fb0:	00008067          	ret
    2fb4:	00040513          	mv	a0,s0
    2fb8:	fffff097          	auipc	ra,0xfffff
    2fbc:	630080e7          	jalr	1584(ra) # 25e8 <_check_file_open>
    2fc0:	fc0512e3          	bnez	a0,2f84 <_open_file+0x80>
    2fc4:	01444783          	lbu	a5,20(s0)
    2fc8:	08079c63          	bnez	a5,3060 <_open_file+0x15c>
    2fcc:	000097b7          	lui	a5,0x9
    2fd0:	8d47a783          	lw	a5,-1836(a5) # 88d4 <_fs+0x8>
    2fd4:	00f42023          	sw	a5,0(s0)
    2fd8:	00042583          	lw	a1,0(s0)
    2fdc:	00048613          	mv	a2,s1
    2fe0:	000094b7          	lui	s1,0x9
    2fe4:	00010693          	mv	a3,sp
    2fe8:	8cc48513          	addi	a0,s1,-1844 # 88cc <_fs>
    2fec:	00000097          	auipc	ra,0x0
    2ff0:	c38080e7          	jalr	-968(ra) # 2c24 <fatfs_get_file_entry>
    2ff4:	f80508e3          	beqz	a0,2f84 <_open_file+0x80>
    2ff8:	00b14783          	lbu	a5,11(sp)
    2ffc:	0207f793          	andi	a5,a5,32
    3000:	f80782e3          	beqz	a5,2f84 <_open_file+0x80>
    3004:	00b00613          	li	a2,11
    3008:	00010593          	mv	a1,sp
    300c:	21c40513          	addi	a0,s0,540
    3010:	ffffe097          	auipc	ra,0xffffe
    3014:	f1c080e7          	jalr	-228(ra) # f2c <memcpy>
    3018:	01c12783          	lw	a5,28(sp)
    301c:	01a15703          	lhu	a4,26(sp)
    3020:	00042423          	sw	zero,8(s0)
    3024:	00f42623          	sw	a5,12(s0)
    3028:	01415783          	lhu	a5,20(sp)
    302c:	42042a23          	sw	zero,1076(s0)
    3030:	00042823          	sw	zero,16(s0)
    3034:	01079793          	slli	a5,a5,0x10
    3038:	00e787b3          	add	a5,a5,a4
    303c:	00f42223          	sw	a5,4(s0)
    3040:	fff00793          	li	a5,-1
    3044:	42f42823          	sw	a5,1072(s0)
    3048:	22f42423          	sw	a5,552(s0)
    304c:	22f42623          	sw	a5,556(s0)
    3050:	8cc48513          	addi	a0,s1,-1844
    3054:	00000097          	auipc	ra,0x0
    3058:	920080e7          	jalr	-1760(ra) # 2974 <fatfs_fat_purge>
    305c:	f39ff06f          	j	2f94 <_open_file+0x90>
    3060:	00040593          	mv	a1,s0
    3064:	00090513          	mv	a0,s2
    3068:	00000097          	auipc	ra,0x0
    306c:	db8080e7          	jalr	-584(ra) # 2e20 <_open_directory>
    3070:	f60514e3          	bnez	a0,2fd8 <_open_file+0xd4>
    3074:	f11ff06f          	j	2f84 <_open_file+0x80>

00003078 <fatfs_sfn_exists>:
    3078:	fe010113          	addi	sp,sp,-32
    307c:	01212823          	sw	s2,16(sp)
    3080:	01312623          	sw	s3,12(sp)
    3084:	01412423          	sw	s4,8(sp)
    3088:	01512223          	sw	s5,4(sp)
    308c:	01612023          	sw	s6,0(sp)
    3090:	00112e23          	sw	ra,28(sp)
    3094:	00812c23          	sw	s0,24(sp)
    3098:	00912a23          	sw	s1,20(sp)
    309c:	00050993          	mv	s3,a0
    30a0:	00058a93          	mv	s5,a1
    30a4:	00060b13          	mv	s6,a2
    30a8:	00000913          	li	s2,0
    30ac:	24450a13          	addi	s4,a0,580
    30b0:	00000693          	li	a3,0
    30b4:	00090613          	mv	a2,s2
    30b8:	000a8593          	mv	a1,s5
    30bc:	00098513          	mv	a0,s3
    30c0:	00000097          	auipc	ra,0x0
    30c4:	a14080e7          	jalr	-1516(ra) # 2ad4 <fatfs_sector_reader>
    30c8:	00050413          	mv	s0,a0
    30cc:	06050263          	beqz	a0,3130 <fatfs_sfn_exists+0xb8>
    30d0:	00190913          	addi	s2,s2,1
    30d4:	04498493          	addi	s1,s3,68
    30d8:	00048513          	mv	a0,s1
    30dc:	fffff097          	auipc	ra,0xfffff
    30e0:	b84080e7          	jalr	-1148(ra) # 1c60 <fatfs_entry_lfn_text>
    30e4:	00050863          	beqz	a0,30f4 <fatfs_sfn_exists+0x7c>
    30e8:	02048493          	addi	s1,s1,32
    30ec:	ff4496e3          	bne	s1,s4,30d8 <fatfs_sfn_exists+0x60>
    30f0:	fc1ff06f          	j	30b0 <fatfs_sfn_exists+0x38>
    30f4:	00048513          	mv	a0,s1
    30f8:	fffff097          	auipc	ra,0xfffff
    30fc:	b7c080e7          	jalr	-1156(ra) # 1c74 <fatfs_entry_lfn_invalid>
    3100:	fe0514e3          	bnez	a0,30e8 <fatfs_sfn_exists+0x70>
    3104:	00048513          	mv	a0,s1
    3108:	fffff097          	auipc	ra,0xfffff
    310c:	bf0080e7          	jalr	-1040(ra) # 1cf8 <fatfs_entry_sfn_only>
    3110:	00050413          	mv	s0,a0
    3114:	fc050ae3          	beqz	a0,30e8 <fatfs_sfn_exists+0x70>
    3118:	00b00613          	li	a2,11
    311c:	000b0593          	mv	a1,s6
    3120:	00048513          	mv	a0,s1
    3124:	ffffe097          	auipc	ra,0xffffe
    3128:	e4c080e7          	jalr	-436(ra) # f70 <strncmp>
    312c:	fa051ee3          	bnez	a0,30e8 <fatfs_sfn_exists+0x70>
    3130:	01c12083          	lw	ra,28(sp)
    3134:	00040513          	mv	a0,s0
    3138:	01812403          	lw	s0,24(sp)
    313c:	01412483          	lw	s1,20(sp)
    3140:	01012903          	lw	s2,16(sp)
    3144:	00c12983          	lw	s3,12(sp)
    3148:	00812a03          	lw	s4,8(sp)
    314c:	00412a83          	lw	s5,4(sp)
    3150:	00012b03          	lw	s6,0(sp)
    3154:	02010113          	addi	sp,sp,32
    3158:	00008067          	ret

0000315c <fatfs_update_file_length>:
    315c:	03852783          	lw	a5,56(a0)
    3160:	14078e63          	beqz	a5,32bc <fatfs_update_file_length+0x160>
    3164:	fd010113          	addi	sp,sp,-48
    3168:	02912223          	sw	s1,36(sp)
    316c:	03212023          	sw	s2,32(sp)
    3170:	01312e23          	sw	s3,28(sp)
    3174:	01412c23          	sw	s4,24(sp)
    3178:	01612823          	sw	s6,16(sp)
    317c:	01712623          	sw	s7,12(sp)
    3180:	02112623          	sw	ra,44(sp)
    3184:	02812423          	sw	s0,40(sp)
    3188:	01512a23          	sw	s5,20(sp)
    318c:	00068913          	mv	s2,a3
    3190:	00060b93          	mv	s7,a2
    3194:	00058b13          	mv	s6,a1
    3198:	00050493          	mv	s1,a0
    319c:	00000993          	li	s3,0
    31a0:	24450a13          	addi	s4,a0,580
    31a4:	00000693          	li	a3,0
    31a8:	00098613          	mv	a2,s3
    31ac:	000b0593          	mv	a1,s6
    31b0:	00048513          	mv	a0,s1
    31b4:	00000097          	auipc	ra,0x0
    31b8:	920080e7          	jalr	-1760(ra) # 2ad4 <fatfs_sector_reader>
    31bc:	0c050863          	beqz	a0,328c <fatfs_update_file_length+0x130>
    31c0:	04448413          	addi	s0,s1,68
    31c4:	00198993          	addi	s3,s3,1
    31c8:	00040a93          	mv	s5,s0
    31cc:	00040513          	mv	a0,s0
    31d0:	fffff097          	auipc	ra,0xfffff
    31d4:	a90080e7          	jalr	-1392(ra) # 1c60 <fatfs_entry_lfn_text>
    31d8:	0a051463          	bnez	a0,3280 <fatfs_update_file_length+0x124>
    31dc:	00040513          	mv	a0,s0
    31e0:	fffff097          	auipc	ra,0xfffff
    31e4:	a94080e7          	jalr	-1388(ra) # 1c74 <fatfs_entry_lfn_invalid>
    31e8:	08051c63          	bnez	a0,3280 <fatfs_update_file_length+0x124>
    31ec:	00040513          	mv	a0,s0
    31f0:	fffff097          	auipc	ra,0xfffff
    31f4:	b08080e7          	jalr	-1272(ra) # 1cf8 <fatfs_entry_sfn_only>
    31f8:	08050463          	beqz	a0,3280 <fatfs_update_file_length+0x124>
    31fc:	00b00613          	li	a2,11
    3200:	000b8593          	mv	a1,s7
    3204:	00040513          	mv	a0,s0
    3208:	ffffe097          	auipc	ra,0xffffe
    320c:	d68080e7          	jalr	-664(ra) # f70 <strncmp>
    3210:	06051863          	bnez	a0,3280 <fatfs_update_file_length+0x124>
    3214:	00895793          	srli	a5,s2,0x8
    3218:	01240e23          	sb	s2,28(s0)
    321c:	00f40ea3          	sb	a5,29(s0)
    3220:	01095793          	srli	a5,s2,0x10
    3224:	01895913          	srli	s2,s2,0x18
    3228:	00f40f23          	sb	a5,30(s0)
    322c:	01240fa3          	sb	s2,31(s0)
    3230:	00040593          	mv	a1,s0
    3234:	02000613          	li	a2,32
    3238:	00040513          	mv	a0,s0
    323c:	ffffe097          	auipc	ra,0xffffe
    3240:	cf0080e7          	jalr	-784(ra) # f2c <memcpy>
    3244:	02812403          	lw	s0,40(sp)
    3248:	0384a783          	lw	a5,56(s1)
    324c:	2444a503          	lw	a0,580(s1)
    3250:	02c12083          	lw	ra,44(sp)
    3254:	02412483          	lw	s1,36(sp)
    3258:	02012903          	lw	s2,32(sp)
    325c:	01c12983          	lw	s3,28(sp)
    3260:	01812a03          	lw	s4,24(sp)
    3264:	01012b03          	lw	s6,16(sp)
    3268:	00c12b83          	lw	s7,12(sp)
    326c:	000a8593          	mv	a1,s5
    3270:	01412a83          	lw	s5,20(sp)
    3274:	00100613          	li	a2,1
    3278:	03010113          	addi	sp,sp,48
    327c:	00078067          	jr	a5
    3280:	02040413          	addi	s0,s0,32
    3284:	f54414e3          	bne	s0,s4,31cc <fatfs_update_file_length+0x70>
    3288:	f1dff06f          	j	31a4 <fatfs_update_file_length+0x48>
    328c:	02c12083          	lw	ra,44(sp)
    3290:	02812403          	lw	s0,40(sp)
    3294:	02412483          	lw	s1,36(sp)
    3298:	02012903          	lw	s2,32(sp)
    329c:	01c12983          	lw	s3,28(sp)
    32a0:	01812a03          	lw	s4,24(sp)
    32a4:	01412a83          	lw	s5,20(sp)
    32a8:	01012b03          	lw	s6,16(sp)
    32ac:	00c12b83          	lw	s7,12(sp)
    32b0:	00000513          	li	a0,0
    32b4:	03010113          	addi	sp,sp,48
    32b8:	00008067          	ret
    32bc:	00000513          	li	a0,0
    32c0:	00008067          	ret

000032c4 <_read_sectors>:
    32c4:	fd010113          	addi	sp,sp,-48
    32c8:	01512a23          	sw	s5,20(sp)
    32cc:	00009ab7          	lui	s5,0x9
    32d0:	01312e23          	sw	s3,28(sp)
    32d4:	8ccac983          	lbu	s3,-1844(s5) # 88cc <_fs>
    32d8:	01612823          	sw	s6,16(sp)
    32dc:	00058b13          	mv	s6,a1
    32e0:	02912223          	sw	s1,36(sp)
    32e4:	00098593          	mv	a1,s3
    32e8:	00050493          	mv	s1,a0
    32ec:	000b0513          	mv	a0,s6
    32f0:	02112623          	sw	ra,44(sp)
    32f4:	02812423          	sw	s0,40(sp)
    32f8:	01412c23          	sw	s4,24(sp)
    32fc:	00068413          	mv	s0,a3
    3300:	01712623          	sw	s7,12(sp)
    3304:	01812423          	sw	s8,8(sp)
    3308:	03212023          	sw	s2,32(sp)
    330c:	00060c13          	mv	s8,a2
    3310:	ffffe097          	auipc	ra,0xffffe
    3314:	b54080e7          	jalr	-1196(ra) # e64 <__udivsi3>
    3318:	00050a13          	mv	s4,a0
    331c:	00098593          	mv	a1,s3
    3320:	000b0513          	mv	a0,s6
    3324:	ffffe097          	auipc	ra,0xffffe
    3328:	b88080e7          	jalr	-1144(ra) # eac <__umodsi3>
    332c:	00a407b3          	add	a5,s0,a0
    3330:	00050b93          	mv	s7,a0
    3334:	00f9fe63          	bgeu	s3,a5,3350 <_read_sectors+0x8c>
    3338:	000a0593          	mv	a1,s4
    333c:	00098513          	mv	a0,s3
    3340:	ffffe097          	auipc	ra,0xffffe
    3344:	31c080e7          	jalr	796(ra) # 165c <__mulsi3>
    3348:	416987b3          	sub	a5,s3,s6
    334c:	00f50433          	add	s0,a0,a5
    3350:	2284a903          	lw	s2,552(s1)
    3354:	07491863          	bne	s2,s4,33c4 <_read_sectors+0x100>
    3358:	22c4a583          	lw	a1,556(s1)
    335c:	fff00793          	li	a5,-1
    3360:	02f58663          	beq	a1,a5,338c <_read_sectors+0xc8>
    3364:	8cca8513          	addi	a0,s5,-1844
    3368:	ffffe097          	auipc	ra,0xffffe
    336c:	658080e7          	jalr	1624(ra) # 19c0 <fatfs_lba_of_cluster>
    3370:	017505b3          	add	a1,a0,s7
    3374:	00040693          	mv	a3,s0
    3378:	000c0613          	mv	a2,s8
    337c:	8cca8513          	addi	a0,s5,-1844
    3380:	ffffe097          	auipc	ra,0xffffe
    3384:	68c080e7          	jalr	1676(ra) # 1a0c <fatfs_sector_read>
    3388:	00051463          	bnez	a0,3390 <_read_sectors+0xcc>
    338c:	00000413          	li	s0,0
    3390:	02c12083          	lw	ra,44(sp)
    3394:	00040513          	mv	a0,s0
    3398:	02812403          	lw	s0,40(sp)
    339c:	02412483          	lw	s1,36(sp)
    33a0:	02012903          	lw	s2,32(sp)
    33a4:	01c12983          	lw	s3,28(sp)
    33a8:	01812a03          	lw	s4,24(sp)
    33ac:	01412a83          	lw	s5,20(sp)
    33b0:	01012b03          	lw	s6,16(sp)
    33b4:	00c12b83          	lw	s7,12(sp)
    33b8:	00812c03          	lw	s8,8(sp)
    33bc:	03010113          	addi	sp,sp,48
    33c0:	00008067          	ret
    33c4:	033b6463          	bltu	s6,s3,33ec <_read_sectors+0x128>
    33c8:	00190793          	addi	a5,s2,1
    33cc:	03479063          	bne	a5,s4,33ec <_read_sectors+0x128>
    33d0:	22c4a583          	lw	a1,556(s1)
    33d4:	03496263          	bltu	s2,s4,33f8 <_read_sectors+0x134>
    33d8:	fff00793          	li	a5,-1
    33dc:	faf588e3          	beq	a1,a5,338c <_read_sectors+0xc8>
    33e0:	22b4a623          	sw	a1,556(s1)
    33e4:	2344a423          	sw	s4,552(s1)
    33e8:	f7dff06f          	j	3364 <_read_sectors+0xa0>
    33ec:	0044a583          	lw	a1,4(s1)
    33f0:	00000913          	li	s2,0
    33f4:	fe1ff06f          	j	33d4 <_read_sectors+0x110>
    33f8:	8cca8513          	addi	a0,s5,-1844
    33fc:	fffff097          	auipc	ra,0xfffff
    3400:	5d0080e7          	jalr	1488(ra) # 29cc <fatfs_find_next_cluster>
    3404:	00050593          	mv	a1,a0
    3408:	00190913          	addi	s2,s2,1
    340c:	fc9ff06f          	j	33d4 <_read_sectors+0x110>

00003410 <fatfs_set_fs_info_next_free_cluster>:
    3410:	03052783          	lw	a5,48(a0)
    3414:	0a078463          	beqz	a5,34bc <fatfs_set_fs_info_next_free_cluster+0xac>
    3418:	fe010113          	addi	sp,sp,-32
    341c:	01c52783          	lw	a5,28(a0)
    3420:	00912a23          	sw	s1,20(sp)
    3424:	00058493          	mv	s1,a1
    3428:	01855583          	lhu	a1,24(a0)
    342c:	00812c23          	sw	s0,24(sp)
    3430:	00112e23          	sw	ra,28(sp)
    3434:	00f585b3          	add	a1,a1,a5
    3438:	00050413          	mv	s0,a0
    343c:	ffffe097          	auipc	ra,0xffffe
    3440:	3d8080e7          	jalr	984(ra) # 1814 <fatfs_fat_read_sector>
    3444:	00050593          	mv	a1,a0
    3448:	06050063          	beqz	a0,34a8 <fatfs_set_fs_info_next_free_cluster+0x98>
    344c:	20852783          	lw	a5,520(a0)
    3450:	0084d713          	srli	a4,s1,0x8
    3454:	00100613          	li	a2,1
    3458:	1e978623          	sb	s1,492(a5)
    345c:	20852783          	lw	a5,520(a0)
    3460:	1ee786a3          	sb	a4,493(a5)
    3464:	20852783          	lw	a5,520(a0)
    3468:	0104d713          	srli	a4,s1,0x10
    346c:	1ee78723          	sb	a4,494(a5)
    3470:	20852783          	lw	a5,520(a0)
    3474:	0184d713          	srli	a4,s1,0x18
    3478:	1ee787a3          	sb	a4,495(a5)
    347c:	03842783          	lw	a5,56(s0)
    3480:	20c52223          	sw	a2,516(a0)
    3484:	02942223          	sw	s1,36(s0)
    3488:	00078a63          	beqz	a5,349c <fatfs_set_fs_info_next_free_cluster+0x8c>
    348c:	20052503          	lw	a0,512(a0)
    3490:	00b12623          	sw	a1,12(sp)
    3494:	000780e7          	jalr	a5
    3498:	00c12583          	lw	a1,12(sp)
    349c:	fff00793          	li	a5,-1
    34a0:	20f5a023          	sw	a5,512(a1)
    34a4:	2005a223          	sw	zero,516(a1)
    34a8:	01c12083          	lw	ra,28(sp)
    34ac:	01812403          	lw	s0,24(sp)
    34b0:	01412483          	lw	s1,20(sp)
    34b4:	02010113          	addi	sp,sp,32
    34b8:	00008067          	ret
    34bc:	00008067          	ret

000034c0 <fatfs_find_blank_cluster>:
    34c0:	fd010113          	addi	sp,sp,-48
    34c4:	01312e23          	sw	s3,28(sp)
    34c8:	100009b7          	lui	s3,0x10000
    34cc:	02912223          	sw	s1,36(sp)
    34d0:	03212023          	sw	s2,32(sp)
    34d4:	02112623          	sw	ra,44(sp)
    34d8:	02812423          	sw	s0,40(sp)
    34dc:	00050913          	mv	s2,a0
    34e0:	00058493          	mv	s1,a1
    34e4:	fff98993          	addi	s3,s3,-1 # fffffff <__stacktop+0xffeffff>
    34e8:	03092783          	lw	a5,48(s2)
    34ec:	0074d413          	srli	s0,s1,0x7
    34f0:	00079463          	bnez	a5,34f8 <fatfs_find_blank_cluster+0x38>
    34f4:	0084d413          	srli	s0,s1,0x8
    34f8:	02092783          	lw	a5,32(s2)
    34fc:	0cf47863          	bgeu	s0,a5,35cc <fatfs_find_blank_cluster+0x10c>
    3500:	01492583          	lw	a1,20(s2)
    3504:	00090513          	mv	a0,s2
    3508:	00c12623          	sw	a2,12(sp)
    350c:	00b405b3          	add	a1,s0,a1
    3510:	ffffe097          	auipc	ra,0xffffe
    3514:	304080e7          	jalr	772(ra) # 1814 <fatfs_fat_read_sector>
    3518:	0a050a63          	beqz	a0,35cc <fatfs_find_blank_cluster+0x10c>
    351c:	03092783          	lw	a5,48(s2)
    3520:	20852703          	lw	a4,520(a0)
    3524:	00c12603          	lw	a2,12(sp)
    3528:	04079a63          	bnez	a5,357c <fatfs_find_blank_cluster+0xbc>
    352c:	00841413          	slli	s0,s0,0x8
    3530:	40848433          	sub	s0,s1,s0
    3534:	00141413          	slli	s0,s0,0x1
    3538:	01041413          	slli	s0,s0,0x10
    353c:	01045413          	srli	s0,s0,0x10
    3540:	00870733          	add	a4,a4,s0
    3544:	00174783          	lbu	a5,1(a4)
    3548:	00074703          	lbu	a4,0(a4)
    354c:	00879793          	slli	a5,a5,0x8
    3550:	00e787b3          	add	a5,a5,a4
    3554:	06079863          	bnez	a5,35c4 <fatfs_find_blank_cluster+0x104>
    3558:	00962023          	sw	s1,0(a2)
    355c:	00100513          	li	a0,1
    3560:	02c12083          	lw	ra,44(sp)
    3564:	02812403          	lw	s0,40(sp)
    3568:	02412483          	lw	s1,36(sp)
    356c:	02012903          	lw	s2,32(sp)
    3570:	01c12983          	lw	s3,28(sp)
    3574:	03010113          	addi	sp,sp,48
    3578:	00008067          	ret
    357c:	00741413          	slli	s0,s0,0x7
    3580:	40848433          	sub	s0,s1,s0
    3584:	00241413          	slli	s0,s0,0x2
    3588:	01041413          	slli	s0,s0,0x10
    358c:	01045413          	srli	s0,s0,0x10
    3590:	00870733          	add	a4,a4,s0
    3594:	00374783          	lbu	a5,3(a4)
    3598:	00274683          	lbu	a3,2(a4)
    359c:	01879793          	slli	a5,a5,0x18
    35a0:	01069693          	slli	a3,a3,0x10
    35a4:	00d787b3          	add	a5,a5,a3
    35a8:	00074683          	lbu	a3,0(a4)
    35ac:	00174703          	lbu	a4,1(a4)
    35b0:	00d787b3          	add	a5,a5,a3
    35b4:	00871713          	slli	a4,a4,0x8
    35b8:	00e787b3          	add	a5,a5,a4
    35bc:	0137f7b3          	and	a5,a5,s3
    35c0:	f95ff06f          	j	3554 <fatfs_find_blank_cluster+0x94>
    35c4:	00148493          	addi	s1,s1,1
    35c8:	f21ff06f          	j	34e8 <fatfs_find_blank_cluster+0x28>
    35cc:	00000513          	li	a0,0
    35d0:	f91ff06f          	j	3560 <fatfs_find_blank_cluster+0xa0>

000035d4 <fatfs_fat_set_cluster>:
    35d4:	03052783          	lw	a5,48(a0)
    35d8:	fe010113          	addi	sp,sp,-32
    35dc:	00812c23          	sw	s0,24(sp)
    35e0:	00912a23          	sw	s1,20(sp)
    35e4:	01212823          	sw	s2,16(sp)
    35e8:	00112e23          	sw	ra,28(sp)
    35ec:	00050913          	mv	s2,a0
    35f0:	00058413          	mv	s0,a1
    35f4:	0085d493          	srli	s1,a1,0x8
    35f8:	00078463          	beqz	a5,3600 <fatfs_fat_set_cluster+0x2c>
    35fc:	0075d493          	srli	s1,a1,0x7
    3600:	01492583          	lw	a1,20(s2)
    3604:	00090513          	mv	a0,s2
    3608:	00c12623          	sw	a2,12(sp)
    360c:	00b485b3          	add	a1,s1,a1
    3610:	ffffe097          	auipc	ra,0xffffe
    3614:	204080e7          	jalr	516(ra) # 1814 <fatfs_fat_read_sector>
    3618:	00050793          	mv	a5,a0
    361c:	00000513          	li	a0,0
    3620:	04078663          	beqz	a5,366c <fatfs_fat_set_cluster+0x98>
    3624:	03092683          	lw	a3,48(s2)
    3628:	2087a703          	lw	a4,520(a5)
    362c:	00c12603          	lw	a2,12(sp)
    3630:	04069a63          	bnez	a3,3684 <fatfs_fat_set_cluster+0xb0>
    3634:	00849493          	slli	s1,s1,0x8
    3638:	40940433          	sub	s0,s0,s1
    363c:	00141413          	slli	s0,s0,0x1
    3640:	01041413          	slli	s0,s0,0x10
    3644:	01045413          	srli	s0,s0,0x10
    3648:	00870733          	add	a4,a4,s0
    364c:	00c70023          	sb	a2,0(a4)
    3650:	2087a703          	lw	a4,520(a5)
    3654:	00865613          	srli	a2,a2,0x8
    3658:	00870733          	add	a4,a4,s0
    365c:	00c700a3          	sb	a2,1(a4)
    3660:	00100713          	li	a4,1
    3664:	20e7a223          	sw	a4,516(a5)
    3668:	00100513          	li	a0,1
    366c:	01c12083          	lw	ra,28(sp)
    3670:	01812403          	lw	s0,24(sp)
    3674:	01412483          	lw	s1,20(sp)
    3678:	01012903          	lw	s2,16(sp)
    367c:	02010113          	addi	sp,sp,32
    3680:	00008067          	ret
    3684:	00749493          	slli	s1,s1,0x7
    3688:	40940433          	sub	s0,s0,s1
    368c:	00241413          	slli	s0,s0,0x2
    3690:	01041413          	slli	s0,s0,0x10
    3694:	01045413          	srli	s0,s0,0x10
    3698:	00870733          	add	a4,a4,s0
    369c:	00c70023          	sb	a2,0(a4)
    36a0:	2087a703          	lw	a4,520(a5)
    36a4:	00865693          	srli	a3,a2,0x8
    36a8:	00870733          	add	a4,a4,s0
    36ac:	00d700a3          	sb	a3,1(a4)
    36b0:	2087a703          	lw	a4,520(a5)
    36b4:	01065693          	srli	a3,a2,0x10
    36b8:	01865613          	srli	a2,a2,0x18
    36bc:	00870733          	add	a4,a4,s0
    36c0:	00d70123          	sb	a3,2(a4)
    36c4:	2087a703          	lw	a4,520(a5)
    36c8:	00870733          	add	a4,a4,s0
    36cc:	00c701a3          	sb	a2,3(a4)
    36d0:	f91ff06f          	j	3660 <fatfs_fat_set_cluster+0x8c>

000036d4 <fatfs_free_cluster_chain>:
    36d4:	fe010113          	addi	sp,sp,-32
    36d8:	00812c23          	sw	s0,24(sp)
    36dc:	00912a23          	sw	s1,20(sp)
    36e0:	00112e23          	sw	ra,28(sp)
    36e4:	01212823          	sw	s2,16(sp)
    36e8:	00050493          	mv	s1,a0
    36ec:	ffd00413          	li	s0,-3
    36f0:	fff58793          	addi	a5,a1,-1
    36f4:	02f47063          	bgeu	s0,a5,3714 <fatfs_free_cluster_chain+0x40>
    36f8:	01c12083          	lw	ra,28(sp)
    36fc:	01812403          	lw	s0,24(sp)
    3700:	01412483          	lw	s1,20(sp)
    3704:	01012903          	lw	s2,16(sp)
    3708:	00100513          	li	a0,1
    370c:	02010113          	addi	sp,sp,32
    3710:	00008067          	ret
    3714:	00048513          	mv	a0,s1
    3718:	00b12623          	sw	a1,12(sp)
    371c:	fffff097          	auipc	ra,0xfffff
    3720:	2b0080e7          	jalr	688(ra) # 29cc <fatfs_find_next_cluster>
    3724:	00c12583          	lw	a1,12(sp)
    3728:	00050913          	mv	s2,a0
    372c:	00000613          	li	a2,0
    3730:	00048513          	mv	a0,s1
    3734:	00000097          	auipc	ra,0x0
    3738:	ea0080e7          	jalr	-352(ra) # 35d4 <fatfs_fat_set_cluster>
    373c:	00090593          	mv	a1,s2
    3740:	fb1ff06f          	j	36f0 <fatfs_free_cluster_chain+0x1c>

00003744 <fatfs_fat_add_cluster_to_chain>:
    3744:	fd010113          	addi	sp,sp,-48
    3748:	02912223          	sw	s1,36(sp)
    374c:	02112623          	sw	ra,44(sp)
    3750:	02812423          	sw	s0,40(sp)
    3754:	03212023          	sw	s2,32(sp)
    3758:	01312e23          	sw	s3,28(sp)
    375c:	fff00493          	li	s1,-1
    3760:	02959263          	bne	a1,s1,3784 <fatfs_fat_add_cluster_to_chain+0x40>
    3764:	00000513          	li	a0,0
    3768:	02c12083          	lw	ra,44(sp)
    376c:	02812403          	lw	s0,40(sp)
    3770:	02412483          	lw	s1,36(sp)
    3774:	02012903          	lw	s2,32(sp)
    3778:	01c12983          	lw	s3,28(sp)
    377c:	03010113          	addi	sp,sp,48
    3780:	00008067          	ret
    3784:	00050913          	mv	s2,a0
    3788:	00058413          	mv	s0,a1
    378c:	00060993          	mv	s3,a2
    3790:	00040593          	mv	a1,s0
    3794:	00090513          	mv	a0,s2
    3798:	00812623          	sw	s0,12(sp)
    379c:	fffff097          	auipc	ra,0xfffff
    37a0:	230080e7          	jalr	560(ra) # 29cc <fatfs_find_next_cluster>
    37a4:	00050413          	mv	s0,a0
    37a8:	fa050ee3          	beqz	a0,3764 <fatfs_fat_add_cluster_to_chain+0x20>
    37ac:	00c12583          	lw	a1,12(sp)
    37b0:	fe9510e3          	bne	a0,s1,3790 <fatfs_fat_add_cluster_to_chain+0x4c>
    37b4:	00098613          	mv	a2,s3
    37b8:	00090513          	mv	a0,s2
    37bc:	00000097          	auipc	ra,0x0
    37c0:	e18080e7          	jalr	-488(ra) # 35d4 <fatfs_fat_set_cluster>
    37c4:	00040613          	mv	a2,s0
    37c8:	00098593          	mv	a1,s3
    37cc:	00090513          	mv	a0,s2
    37d0:	00000097          	auipc	ra,0x0
    37d4:	e04080e7          	jalr	-508(ra) # 35d4 <fatfs_fat_set_cluster>
    37d8:	00100513          	li	a0,1
    37dc:	f8dff06f          	j	3768 <fatfs_fat_add_cluster_to_chain+0x24>

000037e0 <fatfs_add_free_space>:
    37e0:	02452783          	lw	a5,36(a0)
    37e4:	fd010113          	addi	sp,sp,-48
    37e8:	02812423          	sw	s0,40(sp)
    37ec:	01312e23          	sw	s3,28(sp)
    37f0:	01412c23          	sw	s4,24(sp)
    37f4:	0005a983          	lw	s3,0(a1)
    37f8:	01512a23          	sw	s5,20(sp)
    37fc:	00058a13          	mv	s4,a1
    3800:	02112623          	sw	ra,44(sp)
    3804:	02912223          	sw	s1,36(sp)
    3808:	03212023          	sw	s2,32(sp)
    380c:	fff00593          	li	a1,-1
    3810:	00050413          	mv	s0,a0
    3814:	00060a93          	mv	s5,a2
    3818:	00b78663          	beq	a5,a1,3824 <fatfs_add_free_space+0x44>
    381c:	00000097          	auipc	ra,0x0
    3820:	bf4080e7          	jalr	-1036(ra) # 3410 <fatfs_set_fs_info_next_free_cluster>
    3824:	00000493          	li	s1,0
    3828:	03549663          	bne	s1,s5,3854 <fatfs_add_free_space+0x74>
    382c:	00100513          	li	a0,1
    3830:	02c12083          	lw	ra,44(sp)
    3834:	02812403          	lw	s0,40(sp)
    3838:	02412483          	lw	s1,36(sp)
    383c:	02012903          	lw	s2,32(sp)
    3840:	01c12983          	lw	s3,28(sp)
    3844:	01812a03          	lw	s4,24(sp)
    3848:	01412a83          	lw	s5,20(sp)
    384c:	03010113          	addi	sp,sp,48
    3850:	00008067          	ret
    3854:	00842583          	lw	a1,8(s0)
    3858:	00c10613          	addi	a2,sp,12
    385c:	00040513          	mv	a0,s0
    3860:	00000097          	auipc	ra,0x0
    3864:	c60080e7          	jalr	-928(ra) # 34c0 <fatfs_find_blank_cluster>
    3868:	fc0504e3          	beqz	a0,3830 <fatfs_add_free_space+0x50>
    386c:	00c12903          	lw	s2,12(sp)
    3870:	00098593          	mv	a1,s3
    3874:	00040513          	mv	a0,s0
    3878:	00090613          	mv	a2,s2
    387c:	00000097          	auipc	ra,0x0
    3880:	d58080e7          	jalr	-680(ra) # 35d4 <fatfs_fat_set_cluster>
    3884:	fff00613          	li	a2,-1
    3888:	00090593          	mv	a1,s2
    388c:	00040513          	mv	a0,s0
    3890:	00000097          	auipc	ra,0x0
    3894:	d44080e7          	jalr	-700(ra) # 35d4 <fatfs_fat_set_cluster>
    3898:	00049463          	bnez	s1,38a0 <fatfs_add_free_space+0xc0>
    389c:	012a2023          	sw	s2,0(s4)
    38a0:	00148493          	addi	s1,s1,1
    38a4:	00090993          	mv	s3,s2
    38a8:	f81ff06f          	j	3828 <fatfs_add_free_space+0x48>

000038ac <_write_sectors>:
    38ac:	fb010113          	addi	sp,sp,-80
    38b0:	03512a23          	sw	s5,52(sp)
    38b4:	00009ab7          	lui	s5,0x9
    38b8:	04112623          	sw	ra,76(sp)
    38bc:	04812423          	sw	s0,72(sp)
    38c0:	04912223          	sw	s1,68(sp)
    38c4:	03412c23          	sw	s4,56(sp)
    38c8:	03612823          	sw	s6,48(sp)
    38cc:	03712623          	sw	s7,44(sp)
    38d0:	03812423          	sw	s8,40(sp)
    38d4:	03912223          	sw	s9,36(sp)
    38d8:	03a12023          	sw	s10,32(sp)
    38dc:	05212023          	sw	s2,64(sp)
    38e0:	03312e23          	sw	s3,60(sp)
    38e4:	8cca8b93          	addi	s7,s5,-1844 # 88cc <_fs>
    38e8:	000bc983          	lbu	s3,0(s7)
    38ec:	00058b13          	mv	s6,a1
    38f0:	fff00793          	li	a5,-1
    38f4:	00098593          	mv	a1,s3
    38f8:	00050493          	mv	s1,a0
    38fc:	000b0513          	mv	a0,s6
    3900:	00068c13          	mv	s8,a3
    3904:	00f12e23          	sw	a5,28(sp)
    3908:	00060d13          	mv	s10,a2
    390c:	ffffd097          	auipc	ra,0xffffd
    3910:	558080e7          	jalr	1368(ra) # e64 <__udivsi3>
    3914:	00050a13          	mv	s4,a0
    3918:	00098593          	mv	a1,s3
    391c:	000b0513          	mv	a0,s6
    3920:	ffffd097          	auipc	ra,0xffffd
    3924:	58c080e7          	jalr	1420(ra) # eac <__umodsi3>
    3928:	00ac07b3          	add	a5,s8,a0
    392c:	00050c93          	mv	s9,a0
    3930:	000c0413          	mv	s0,s8
    3934:	00f9fe63          	bgeu	s3,a5,3950 <_write_sectors+0xa4>
    3938:	000a0593          	mv	a1,s4
    393c:	00098513          	mv	a0,s3
    3940:	ffffe097          	auipc	ra,0xffffe
    3944:	d1c080e7          	jalr	-740(ra) # 165c <__mulsi3>
    3948:	416987b3          	sub	a5,s3,s6
    394c:	00f50433          	add	s0,a0,a5
    3950:	2284a903          	lw	s2,552(s1)
    3954:	03491a63          	bne	s2,s4,3988 <_write_sectors+0xdc>
    3958:	22c4a583          	lw	a1,556(s1)
    395c:	8cca8513          	addi	a0,s5,-1844
    3960:	ffffe097          	auipc	ra,0xffffe
    3964:	060080e7          	jalr	96(ra) # 19c0 <fatfs_lba_of_cluster>
    3968:	019505b3          	add	a1,a0,s9
    396c:	00040693          	mv	a3,s0
    3970:	000d0613          	mv	a2,s10
    3974:	8cca8513          	addi	a0,s5,-1844
    3978:	ffffe097          	auipc	ra,0xffffe
    397c:	0ac080e7          	jalr	172(ra) # 1a24 <fatfs_sector_write>
    3980:	04050a63          	beqz	a0,39d4 <_write_sectors+0x128>
    3984:	0540006f          	j	39d8 <_write_sectors+0x12c>
    3988:	093b6663          	bltu	s6,s3,3a14 <_write_sectors+0x168>
    398c:	00190793          	addi	a5,s2,1
    3990:	09479263          	bne	a5,s4,3a14 <_write_sectors+0x168>
    3994:	22c4a583          	lw	a1,556(s1)
    3998:	fff00b13          	li	s6,-1
    399c:	09496263          	bltu	s2,s4,3a20 <_write_sectors+0x174>
    39a0:	fff00793          	li	a5,-1
    39a4:	0af59463          	bne	a1,a5,3a4c <_write_sectors+0x1a0>
    39a8:	000bc583          	lbu	a1,0(s7)
    39ac:	fff58513          	addi	a0,a1,-1
    39b0:	01850533          	add	a0,a0,s8
    39b4:	ffffd097          	auipc	ra,0xffffd
    39b8:	4b0080e7          	jalr	1200(ra) # e64 <__udivsi3>
    39bc:	00050613          	mv	a2,a0
    39c0:	01c10593          	addi	a1,sp,28
    39c4:	000b8513          	mv	a0,s7
    39c8:	00000097          	auipc	ra,0x0
    39cc:	e18080e7          	jalr	-488(ra) # 37e0 <fatfs_add_free_space>
    39d0:	06051c63          	bnez	a0,3a48 <_write_sectors+0x19c>
    39d4:	00000413          	li	s0,0
    39d8:	04c12083          	lw	ra,76(sp)
    39dc:	00040513          	mv	a0,s0
    39e0:	04812403          	lw	s0,72(sp)
    39e4:	04412483          	lw	s1,68(sp)
    39e8:	04012903          	lw	s2,64(sp)
    39ec:	03c12983          	lw	s3,60(sp)
    39f0:	03812a03          	lw	s4,56(sp)
    39f4:	03412a83          	lw	s5,52(sp)
    39f8:	03012b03          	lw	s6,48(sp)
    39fc:	02c12b83          	lw	s7,44(sp)
    3a00:	02812c03          	lw	s8,40(sp)
    3a04:	02412c83          	lw	s9,36(sp)
    3a08:	02012d03          	lw	s10,32(sp)
    3a0c:	05010113          	addi	sp,sp,80
    3a10:	00008067          	ret
    3a14:	0044a583          	lw	a1,4(s1)
    3a18:	00000913          	li	s2,0
    3a1c:	f7dff06f          	j	3998 <_write_sectors+0xec>
    3a20:	8cca8513          	addi	a0,s5,-1844
    3a24:	00b12623          	sw	a1,12(sp)
    3a28:	fffff097          	auipc	ra,0xfffff
    3a2c:	fa4080e7          	jalr	-92(ra) # 29cc <fatfs_find_next_cluster>
    3a30:	00c12583          	lw	a1,12(sp)
    3a34:	00b12e23          	sw	a1,28(sp)
    3a38:	f76508e3          	beq	a0,s6,39a8 <_write_sectors+0xfc>
    3a3c:	00190913          	addi	s2,s2,1
    3a40:	00050593          	mv	a1,a0
    3a44:	f59ff06f          	j	399c <_write_sectors+0xf0>
    3a48:	01c12583          	lw	a1,28(sp)
    3a4c:	22b4a623          	sw	a1,556(s1)
    3a50:	2344a423          	sw	s4,552(s1)
    3a54:	f09ff06f          	j	395c <_write_sectors+0xb0>

00003a58 <fl_fflush>:
    3a58:	000057b7          	lui	a5,0x5
    3a5c:	8c87a783          	lw	a5,-1848(a5) # 48c8 <_filelib_init>
    3a60:	ff010113          	addi	sp,sp,-16
    3a64:	00812423          	sw	s0,8(sp)
    3a68:	00112623          	sw	ra,12(sp)
    3a6c:	00912223          	sw	s1,4(sp)
    3a70:	00050413          	mv	s0,a0
    3a74:	00079663          	bnez	a5,3a80 <fl_fflush+0x28>
    3a78:	ffffe097          	auipc	ra,0xffffe
    3a7c:	078080e7          	jalr	120(ra) # 1af0 <fl_init>
    3a80:	04040663          	beqz	s0,3acc <fl_fflush+0x74>
    3a84:	000094b7          	lui	s1,0x9
    3a88:	8cc48493          	addi	s1,s1,-1844 # 88cc <_fs>
    3a8c:	03c4a783          	lw	a5,60(s1)
    3a90:	00078463          	beqz	a5,3a98 <fl_fflush+0x40>
    3a94:	000780e7          	jalr	a5
    3a98:	43442783          	lw	a5,1076(s0)
    3a9c:	02078263          	beqz	a5,3ac0 <fl_fflush+0x68>
    3aa0:	43042583          	lw	a1,1072(s0)
    3aa4:	00100693          	li	a3,1
    3aa8:	23040613          	addi	a2,s0,560
    3aac:	00040513          	mv	a0,s0
    3ab0:	00000097          	auipc	ra,0x0
    3ab4:	dfc080e7          	jalr	-516(ra) # 38ac <_write_sectors>
    3ab8:	00050463          	beqz	a0,3ac0 <fl_fflush+0x68>
    3abc:	42042a23          	sw	zero,1076(s0)
    3ac0:	0404a783          	lw	a5,64(s1)
    3ac4:	00078463          	beqz	a5,3acc <fl_fflush+0x74>
    3ac8:	000780e7          	jalr	a5
    3acc:	00c12083          	lw	ra,12(sp)
    3ad0:	00812403          	lw	s0,8(sp)
    3ad4:	00412483          	lw	s1,4(sp)
    3ad8:	00000513          	li	a0,0
    3adc:	01010113          	addi	sp,sp,16
    3ae0:	00008067          	ret

00003ae4 <fl_fclose>:
    3ae4:	000057b7          	lui	a5,0x5
    3ae8:	8c87a783          	lw	a5,-1848(a5) # 48c8 <_filelib_init>
    3aec:	ff010113          	addi	sp,sp,-16
    3af0:	00812423          	sw	s0,8(sp)
    3af4:	00112623          	sw	ra,12(sp)
    3af8:	00912223          	sw	s1,4(sp)
    3afc:	01212023          	sw	s2,0(sp)
    3b00:	00050413          	mv	s0,a0
    3b04:	00079663          	bnez	a5,3b10 <fl_fclose+0x2c>
    3b08:	ffffe097          	auipc	ra,0xffffe
    3b0c:	fe8080e7          	jalr	-24(ra) # 1af0 <fl_init>
    3b10:	08040c63          	beqz	s0,3ba8 <fl_fclose+0xc4>
    3b14:	000094b7          	lui	s1,0x9
    3b18:	8cc48913          	addi	s2,s1,-1844 # 88cc <_fs>
    3b1c:	03c92783          	lw	a5,60(s2)
    3b20:	00078463          	beqz	a5,3b28 <fl_fclose+0x44>
    3b24:	000780e7          	jalr	a5
    3b28:	00040513          	mv	a0,s0
    3b2c:	00000097          	auipc	ra,0x0
    3b30:	f2c080e7          	jalr	-212(ra) # 3a58 <fl_fflush>
    3b34:	01042783          	lw	a5,16(s0)
    3b38:	00078e63          	beqz	a5,3b54 <fl_fclose+0x70>
    3b3c:	00c42683          	lw	a3,12(s0)
    3b40:	00042583          	lw	a1,0(s0)
    3b44:	21c40613          	addi	a2,s0,540
    3b48:	8cc48513          	addi	a0,s1,-1844
    3b4c:	fffff097          	auipc	ra,0xfffff
    3b50:	610080e7          	jalr	1552(ra) # 315c <fatfs_update_file_length>
    3b54:	fff00793          	li	a5,-1
    3b58:	42f42823          	sw	a5,1072(s0)
    3b5c:	00040513          	mv	a0,s0
    3b60:	00042423          	sw	zero,8(s0)
    3b64:	00042623          	sw	zero,12(s0)
    3b68:	00042223          	sw	zero,4(s0)
    3b6c:	42042a23          	sw	zero,1076(s0)
    3b70:	00042823          	sw	zero,16(s0)
    3b74:	ffffe097          	auipc	ra,0xffffe
    3b78:	e04080e7          	jalr	-508(ra) # 1978 <_free_file>
    3b7c:	8cc48513          	addi	a0,s1,-1844
    3b80:	fffff097          	auipc	ra,0xfffff
    3b84:	df4080e7          	jalr	-524(ra) # 2974 <fatfs_fat_purge>
    3b88:	04092783          	lw	a5,64(s2)
    3b8c:	00078e63          	beqz	a5,3ba8 <fl_fclose+0xc4>
    3b90:	00812403          	lw	s0,8(sp)
    3b94:	00c12083          	lw	ra,12(sp)
    3b98:	00412483          	lw	s1,4(sp)
    3b9c:	00012903          	lw	s2,0(sp)
    3ba0:	01010113          	addi	sp,sp,16
    3ba4:	00078067          	jr	a5
    3ba8:	00c12083          	lw	ra,12(sp)
    3bac:	00812403          	lw	s0,8(sp)
    3bb0:	00412483          	lw	s1,4(sp)
    3bb4:	00012903          	lw	s2,0(sp)
    3bb8:	01010113          	addi	sp,sp,16
    3bbc:	00008067          	ret

00003bc0 <fl_fread>:
    3bc0:	000057b7          	lui	a5,0x5
    3bc4:	8c87a783          	lw	a5,-1848(a5) # 48c8 <_filelib_init>
    3bc8:	fc010113          	addi	sp,sp,-64
    3bcc:	02812c23          	sw	s0,56(sp)
    3bd0:	03512223          	sw	s5,36(sp)
    3bd4:	02112e23          	sw	ra,60(sp)
    3bd8:	02912a23          	sw	s1,52(sp)
    3bdc:	03212823          	sw	s2,48(sp)
    3be0:	03312623          	sw	s3,44(sp)
    3be4:	03412423          	sw	s4,40(sp)
    3be8:	03612023          	sw	s6,32(sp)
    3bec:	01712e23          	sw	s7,28(sp)
    3bf0:	01812c23          	sw	s8,24(sp)
    3bf4:	01912a23          	sw	s9,20(sp)
    3bf8:	00050a93          	mv	s5,a0
    3bfc:	00068413          	mv	s0,a3
    3c00:	00058513          	mv	a0,a1
    3c04:	00079e63          	bnez	a5,3c20 <fl_fread+0x60>
    3c08:	00c12623          	sw	a2,12(sp)
    3c0c:	00b12423          	sw	a1,8(sp)
    3c10:	ffffe097          	auipc	ra,0xffffe
    3c14:	ee0080e7          	jalr	-288(ra) # 1af0 <fl_init>
    3c18:	00c12603          	lw	a2,12(sp)
    3c1c:	00812503          	lw	a0,8(sp)
    3c20:	14040e63          	beqz	s0,3d7c <fl_fread+0x1bc>
    3c24:	140a8c63          	beqz	s5,3d7c <fl_fread+0x1bc>
    3c28:	43844783          	lbu	a5,1080(s0)
    3c2c:	fff00493          	li	s1,-1
    3c30:	0017f793          	andi	a5,a5,1
    3c34:	04078863          	beqz	a5,3c84 <fl_fread+0xc4>
    3c38:	00060593          	mv	a1,a2
    3c3c:	ffffe097          	auipc	ra,0xffffe
    3c40:	a20080e7          	jalr	-1504(ra) # 165c <__mulsi3>
    3c44:	00050493          	mv	s1,a0
    3c48:	02050e63          	beqz	a0,3c84 <fl_fread+0xc4>
    3c4c:	00842583          	lw	a1,8(s0)
    3c50:	00c42783          	lw	a5,12(s0)
    3c54:	12f5f463          	bgeu	a1,a5,3d7c <fl_fread+0x1bc>
    3c58:	00b50733          	add	a4,a0,a1
    3c5c:	00e7f463          	bgeu	a5,a4,3c64 <fl_fread+0xa4>
    3c60:	40b784b3          	sub	s1,a5,a1
    3c64:	0095da13          	srli	s4,a1,0x9
    3c68:	1ff5f913          	andi	s2,a1,511
    3c6c:	00000993          	li	s3,0
    3c70:	23040b13          	addi	s6,s0,560
    3c74:	20000b93          	li	s7,512
    3c78:	1ff00c13          	li	s8,511
    3c7c:	0499c063          	blt	s3,s1,3cbc <fl_fread+0xfc>
    3c80:	00098493          	mv	s1,s3
    3c84:	03c12083          	lw	ra,60(sp)
    3c88:	03812403          	lw	s0,56(sp)
    3c8c:	03012903          	lw	s2,48(sp)
    3c90:	02c12983          	lw	s3,44(sp)
    3c94:	02812a03          	lw	s4,40(sp)
    3c98:	02412a83          	lw	s5,36(sp)
    3c9c:	02012b03          	lw	s6,32(sp)
    3ca0:	01c12b83          	lw	s7,28(sp)
    3ca4:	01812c03          	lw	s8,24(sp)
    3ca8:	01412c83          	lw	s9,20(sp)
    3cac:	00048513          	mv	a0,s1
    3cb0:	03412483          	lw	s1,52(sp)
    3cb4:	04010113          	addi	sp,sp,64
    3cb8:	00008067          	ret
    3cbc:	04091663          	bnez	s2,3d08 <fl_fread+0x148>
    3cc0:	413486b3          	sub	a3,s1,s3
    3cc4:	04dc5263          	bge	s8,a3,3d08 <fl_fread+0x148>
    3cc8:	4096d693          	srai	a3,a3,0x9
    3ccc:	013a8633          	add	a2,s5,s3
    3cd0:	000a0593          	mv	a1,s4
    3cd4:	00040513          	mv	a0,s0
    3cd8:	fffff097          	auipc	ra,0xfffff
    3cdc:	5ec080e7          	jalr	1516(ra) # 32c4 <_read_sectors>
    3ce0:	fa0500e3          	beqz	a0,3c80 <fl_fread+0xc0>
    3ce4:	00951c93          	slli	s9,a0,0x9
    3ce8:	000c8613          	mv	a2,s9
    3cec:	00aa0a33          	add	s4,s4,a0
    3cf0:	00842783          	lw	a5,8(s0)
    3cf4:	00c989b3          	add	s3,s3,a2
    3cf8:	00000913          	li	s2,0
    3cfc:	019787b3          	add	a5,a5,s9
    3d00:	00f42423          	sw	a5,8(s0)
    3d04:	f79ff06f          	j	3c7c <fl_fread+0xbc>
    3d08:	43042783          	lw	a5,1072(s0)
    3d0c:	03478e63          	beq	a5,s4,3d48 <fl_fread+0x188>
    3d10:	43442783          	lw	a5,1076(s0)
    3d14:	00078863          	beqz	a5,3d24 <fl_fread+0x164>
    3d18:	00040513          	mv	a0,s0
    3d1c:	00000097          	auipc	ra,0x0
    3d20:	d3c080e7          	jalr	-708(ra) # 3a58 <fl_fflush>
    3d24:	00100693          	li	a3,1
    3d28:	000b0613          	mv	a2,s6
    3d2c:	000a0593          	mv	a1,s4
    3d30:	00040513          	mv	a0,s0
    3d34:	fffff097          	auipc	ra,0xfffff
    3d38:	590080e7          	jalr	1424(ra) # 32c4 <_read_sectors>
    3d3c:	f40502e3          	beqz	a0,3c80 <fl_fread+0xc0>
    3d40:	43442823          	sw	s4,1072(s0)
    3d44:	42042a23          	sw	zero,1076(s0)
    3d48:	412b87b3          	sub	a5,s7,s2
    3d4c:	41348633          	sub	a2,s1,s3
    3d50:	00c7d463          	bge	a5,a2,3d58 <fl_fread+0x198>
    3d54:	00078613          	mv	a2,a5
    3d58:	012b05b3          	add	a1,s6,s2
    3d5c:	013a8533          	add	a0,s5,s3
    3d60:	00060c93          	mv	s9,a2
    3d64:	00c12423          	sw	a2,8(sp)
    3d68:	ffffd097          	auipc	ra,0xffffd
    3d6c:	1c4080e7          	jalr	452(ra) # f2c <memcpy>
    3d70:	00812603          	lw	a2,8(sp)
    3d74:	001a0a13          	addi	s4,s4,1
    3d78:	f79ff06f          	j	3cf0 <fl_fread+0x130>
    3d7c:	fff00493          	li	s1,-1
    3d80:	f05ff06f          	j	3c84 <fl_fread+0xc4>

00003d84 <fatfs_allocate_free_space>:
    3d84:	fd010113          	addi	sp,sp,-48
    3d88:	02112623          	sw	ra,44(sp)
    3d8c:	02812423          	sw	s0,40(sp)
    3d90:	02912223          	sw	s1,36(sp)
    3d94:	03212023          	sw	s2,32(sp)
    3d98:	01312e23          	sw	s3,28(sp)
    3d9c:	01412c23          	sw	s4,24(sp)
    3da0:	01512a23          	sw	s5,20(sp)
    3da4:	02069863          	bnez	a3,3dd4 <fatfs_allocate_free_space+0x50>
    3da8:	00000413          	li	s0,0
    3dac:	02c12083          	lw	ra,44(sp)
    3db0:	00040513          	mv	a0,s0
    3db4:	02812403          	lw	s0,40(sp)
    3db8:	02412483          	lw	s1,36(sp)
    3dbc:	02012903          	lw	s2,32(sp)
    3dc0:	01c12983          	lw	s3,28(sp)
    3dc4:	01812a03          	lw	s4,24(sp)
    3dc8:	01412a83          	lw	s5,20(sp)
    3dcc:	03010113          	addi	sp,sp,48
    3dd0:	00008067          	ret
    3dd4:	02452783          	lw	a5,36(a0)
    3dd8:	00058a13          	mv	s4,a1
    3ddc:	fff00593          	li	a1,-1
    3de0:	00050493          	mv	s1,a0
    3de4:	00068913          	mv	s2,a3
    3de8:	00060993          	mv	s3,a2
    3dec:	00b78663          	beq	a5,a1,3df8 <fatfs_allocate_free_space+0x74>
    3df0:	fffff097          	auipc	ra,0xfffff
    3df4:	620080e7          	jalr	1568(ra) # 3410 <fatfs_set_fs_info_next_free_cluster>
    3df8:	0004c783          	lbu	a5,0(s1)
    3dfc:	00090513          	mv	a0,s2
    3e00:	00979a93          	slli	s5,a5,0x9
    3e04:	000a8593          	mv	a1,s5
    3e08:	ffffd097          	auipc	ra,0xffffd
    3e0c:	05c080e7          	jalr	92(ra) # e64 <__udivsi3>
    3e10:	00050413          	mv	s0,a0
    3e14:	00050593          	mv	a1,a0
    3e18:	000a8513          	mv	a0,s5
    3e1c:	ffffe097          	auipc	ra,0xffffe
    3e20:	840080e7          	jalr	-1984(ra) # 165c <__mulsi3>
    3e24:	41250533          	sub	a0,a0,s2
    3e28:	00a03533          	snez	a0,a0
    3e2c:	00a40933          	add	s2,s0,a0
    3e30:	040a0463          	beqz	s4,3e78 <fatfs_allocate_free_space+0xf4>
    3e34:	0084a583          	lw	a1,8(s1)
    3e38:	00c10613          	addi	a2,sp,12
    3e3c:	00048513          	mv	a0,s1
    3e40:	fffff097          	auipc	ra,0xfffff
    3e44:	680080e7          	jalr	1664(ra) # 34c0 <fatfs_find_blank_cluster>
    3e48:	00050413          	mv	s0,a0
    3e4c:	f4050ee3          	beqz	a0,3da8 <fatfs_allocate_free_space+0x24>
    3e50:	00100793          	li	a5,1
    3e54:	02f91663          	bne	s2,a5,3e80 <fatfs_allocate_free_space+0xfc>
    3e58:	00c12903          	lw	s2,12(sp)
    3e5c:	fff00613          	li	a2,-1
    3e60:	00048513          	mv	a0,s1
    3e64:	00090593          	mv	a1,s2
    3e68:	fffff097          	auipc	ra,0xfffff
    3e6c:	76c080e7          	jalr	1900(ra) # 35d4 <fatfs_fat_set_cluster>
    3e70:	0129a023          	sw	s2,0(s3)
    3e74:	f39ff06f          	j	3dac <fatfs_allocate_free_space+0x28>
    3e78:	0009a783          	lw	a5,0(s3)
    3e7c:	00f12623          	sw	a5,12(sp)
    3e80:	00090613          	mv	a2,s2
    3e84:	00c10593          	addi	a1,sp,12
    3e88:	00048513          	mv	a0,s1
    3e8c:	00000097          	auipc	ra,0x0
    3e90:	954080e7          	jalr	-1708(ra) # 37e0 <fatfs_add_free_space>
    3e94:	00050413          	mv	s0,a0
    3e98:	f15ff06f          	j	3dac <fatfs_allocate_free_space+0x28>

00003e9c <fatfs_add_file_entry>:
    3e9c:	03852883          	lw	a7,56(a0)
    3ea0:	30088e63          	beqz	a7,41bc <fatfs_add_file_entry+0x320>
    3ea4:	f8010113          	addi	sp,sp,-128
    3ea8:	06812c23          	sw	s0,120(sp)
    3eac:	00050413          	mv	s0,a0
    3eb0:	00060513          	mv	a0,a2
    3eb4:	06912a23          	sw	s1,116(sp)
    3eb8:	07512223          	sw	s5,100(sp)
    3ebc:	00f12c23          	sw	a5,24(sp)
    3ec0:	00e12a23          	sw	a4,20(sp)
    3ec4:	06112e23          	sw	ra,124(sp)
    3ec8:	07212823          	sw	s2,112(sp)
    3ecc:	07312623          	sw	s3,108(sp)
    3ed0:	07412423          	sw	s4,104(sp)
    3ed4:	07612023          	sw	s6,96(sp)
    3ed8:	05712e23          	sw	s7,92(sp)
    3edc:	05812c23          	sw	s8,88(sp)
    3ee0:	05912a23          	sw	s9,84(sp)
    3ee4:	05a12823          	sw	s10,80(sp)
    3ee8:	05b12623          	sw	s11,76(sp)
    3eec:	01012e23          	sw	a6,28(sp)
    3ef0:	00068a93          	mv	s5,a3
    3ef4:	00c12823          	sw	a2,16(sp)
    3ef8:	00b12423          	sw	a1,8(sp)
    3efc:	ffffe097          	auipc	ra,0xffffe
    3f00:	e3c080e7          	jalr	-452(ra) # 1d38 <fatfs_lfn_entries_required>
    3f04:	00150713          	addi	a4,a0,1
    3f08:	00100793          	li	a5,1
    3f0c:	00050493          	mv	s1,a0
    3f10:	2ae7f263          	bgeu	a5,a4,41b4 <fatfs_add_file_entry+0x318>
    3f14:	00000a13          	li	s4,0
    3f18:	00000993          	li	s3,0
    3f1c:	00000913          	li	s2,0
    3f20:	00000c93          	li	s9,0
    3f24:	00000b13          	li	s6,0
    3f28:	01000c13          	li	s8,16
    3f2c:	00812583          	lw	a1,8(sp)
    3f30:	00000693          	li	a3,0
    3f34:	000b0613          	mv	a2,s6
    3f38:	00040513          	mv	a0,s0
    3f3c:	000b0b93          	mv	s7,s6
    3f40:	fffff097          	auipc	ra,0xfffff
    3f44:	b94080e7          	jalr	-1132(ra) # 2ad4 <fatfs_sector_reader>
    3f48:	18050463          	beqz	a0,40d0 <fatfs_add_file_entry+0x234>
    3f4c:	001b0b13          	addi	s6,s6,1
    3f50:	04440793          	addi	a5,s0,68
    3f54:	000c8d13          	mv	s10,s9
    3f58:	00000d93          	li	s11,0
    3f5c:	00078513          	mv	a0,a5
    3f60:	00f12623          	sw	a5,12(sp)
    3f64:	ffffe097          	auipc	ra,0xffffe
    3f68:	cfc080e7          	jalr	-772(ra) # 1c60 <fatfs_entry_lfn_text>
    3f6c:	00c12783          	lw	a5,12(sp)
    3f70:	00050c93          	mv	s9,a0
    3f74:	02050c63          	beqz	a0,3fac <fatfs_add_file_entry+0x110>
    3f78:	020d0463          	beqz	s10,3fa0 <fatfs_add_file_entry+0x104>
    3f7c:	00090c93          	mv	s9,s2
    3f80:	000c8913          	mv	s2,s9
    3f84:	001d0c93          	addi	s9,s10,1
    3f88:	001d8d93          	addi	s11,s11,1
    3f8c:	0ffdfd93          	zext.b	s11,s11
    3f90:	02078793          	addi	a5,a5,32
    3f94:	f98d8ce3          	beq	s11,s8,3f2c <fatfs_add_file_entry+0x90>
    3f98:	000c8d13          	mv	s10,s9
    3f9c:	fc1ff06f          	j	3f5c <fatfs_add_file_entry+0xc0>
    3fa0:	000d8a13          	mv	s4,s11
    3fa4:	000b8993          	mv	s3,s7
    3fa8:	fd9ff06f          	j	3f80 <fatfs_add_file_entry+0xe4>
    3fac:	0007c683          	lbu	a3,0(a5)
    3fb0:	0e500713          	li	a4,229
    3fb4:	10e69863          	bne	a3,a4,40c4 <fatfs_add_file_entry+0x228>
    3fb8:	000d1863          	bnez	s10,3fc8 <fatfs_add_file_entry+0x12c>
    3fbc:	000d8a13          	mv	s4,s11
    3fc0:	000b8993          	mv	s3,s7
    3fc4:	00100913          	li	s2,1
    3fc8:	fa9d4ee3          	blt	s10,s1,3f84 <fatfs_add_file_entry+0xe8>
    3fcc:	00ba8693          	addi	a3,s5,11
    3fd0:	000a8713          	mv	a4,s5
    3fd4:	00000913          	li	s2,0
    3fd8:	00074603          	lbu	a2,0(a4)
    3fdc:	00195793          	srli	a5,s2,0x1
    3fe0:	00791913          	slli	s2,s2,0x7
    3fe4:	012787b3          	add	a5,a5,s2
    3fe8:	00170713          	addi	a4,a4,1
    3fec:	00c787b3          	add	a5,a5,a2
    3ff0:	0ff7f913          	zext.b	s2,a5
    3ff4:	fed712e3          	bne	a4,a3,3fd8 <fatfs_add_file_entry+0x13c>
    3ff8:	00098b13          	mv	s6,s3
    3ffc:	00000d13          	li	s10,0
    4000:	01000b93          	li	s7,16
    4004:	00812583          	lw	a1,8(sp)
    4008:	00000693          	li	a3,0
    400c:	000b0613          	mv	a2,s6
    4010:	00040513          	mv	a0,s0
    4014:	fffff097          	auipc	ra,0xfffff
    4018:	ac0080e7          	jalr	-1344(ra) # 2ad4 <fatfs_sector_reader>
    401c:	18050c63          	beqz	a0,41b4 <fatfs_add_file_entry+0x318>
    4020:	04440c93          	addi	s9,s0,68
    4024:	413b0db3          	sub	s11,s6,s3
    4028:	00000793          	li	a5,0
    402c:	00000c13          	li	s8,0
    4030:	01912623          	sw	s9,12(sp)
    4034:	000d1663          	bnez	s10,4040 <fatfs_add_file_entry+0x1a4>
    4038:	154c1863          	bne	s8,s4,4188 <fatfs_add_file_entry+0x2ec>
    403c:	140d9663          	bnez	s11,4188 <fatfs_add_file_entry+0x2ec>
    4040:	12049263          	bnez	s1,4164 <fatfs_add_file_entry+0x2c8>
    4044:	01c12703          	lw	a4,28(sp)
    4048:	01412603          	lw	a2,20(sp)
    404c:	01812583          	lw	a1,24(sp)
    4050:	02010693          	addi	a3,sp,32
    4054:	000a8513          	mv	a0,s5
    4058:	ffffe097          	auipc	ra,0xffffe
    405c:	e24080e7          	jalr	-476(ra) # 1e7c <fatfs_sfn_create_entry>
    4060:	02000613          	li	a2,32
    4064:	00c105b3          	add	a1,sp,a2
    4068:	000c8513          	mv	a0,s9
    406c:	ffffd097          	auipc	ra,0xffffd
    4070:	ec0080e7          	jalr	-320(ra) # f2c <memcpy>
    4074:	03842783          	lw	a5,56(s0)
    4078:	00c12583          	lw	a1,12(sp)
    407c:	24442503          	lw	a0,580(s0)
    4080:	00100613          	li	a2,1
    4084:	000780e7          	jalr	a5
    4088:	07c12083          	lw	ra,124(sp)
    408c:	07812403          	lw	s0,120(sp)
    4090:	07412483          	lw	s1,116(sp)
    4094:	07012903          	lw	s2,112(sp)
    4098:	06c12983          	lw	s3,108(sp)
    409c:	06812a03          	lw	s4,104(sp)
    40a0:	06412a83          	lw	s5,100(sp)
    40a4:	06012b03          	lw	s6,96(sp)
    40a8:	05c12b83          	lw	s7,92(sp)
    40ac:	05812c03          	lw	s8,88(sp)
    40b0:	05412c83          	lw	s9,84(sp)
    40b4:	05012d03          	lw	s10,80(sp)
    40b8:	04c12d83          	lw	s11,76(sp)
    40bc:	08010113          	addi	sp,sp,128
    40c0:	00008067          	ret
    40c4:	ee068ae3          	beqz	a3,3fb8 <fatfs_add_file_entry+0x11c>
    40c8:	00000913          	li	s2,0
    40cc:	ebdff06f          	j	3f88 <fatfs_add_file_entry+0xec>
    40d0:	00842583          	lw	a1,8(s0)
    40d4:	02010613          	addi	a2,sp,32
    40d8:	00040513          	mv	a0,s0
    40dc:	fffff097          	auipc	ra,0xfffff
    40e0:	3e4080e7          	jalr	996(ra) # 34c0 <fatfs_find_blank_cluster>
    40e4:	0c050863          	beqz	a0,41b4 <fatfs_add_file_entry+0x318>
    40e8:	02012b83          	lw	s7,32(sp)
    40ec:	00812583          	lw	a1,8(sp)
    40f0:	00040513          	mv	a0,s0
    40f4:	000b8613          	mv	a2,s7
    40f8:	fffff097          	auipc	ra,0xfffff
    40fc:	64c080e7          	jalr	1612(ra) # 3744 <fatfs_fat_add_cluster_to_chain>
    4100:	0a050a63          	beqz	a0,41b4 <fatfs_add_file_entry+0x318>
    4104:	20000613          	li	a2,512
    4108:	00000593          	li	a1,0
    410c:	04440513          	addi	a0,s0,68
    4110:	ffffd097          	auipc	ra,0xffffd
    4114:	e00080e7          	jalr	-512(ra) # f10 <memset>
    4118:	00000c13          	li	s8,0
    411c:	00044783          	lbu	a5,0(s0)
    4120:	00fc6a63          	bltu	s8,a5,4134 <fatfs_add_file_entry+0x298>
    4124:	ea0914e3          	bnez	s2,3fcc <fatfs_add_file_entry+0x130>
    4128:	000b0993          	mv	s3,s6
    412c:	00000a13          	li	s4,0
    4130:	e9dff06f          	j	3fcc <fatfs_add_file_entry+0x130>
    4134:	00000693          	li	a3,0
    4138:	000c0613          	mv	a2,s8
    413c:	000b8593          	mv	a1,s7
    4140:	00040513          	mv	a0,s0
    4144:	ffffe097          	auipc	ra,0xffffe
    4148:	8f8080e7          	jalr	-1800(ra) # 1a3c <fatfs_write_sector>
    414c:	06050463          	beqz	a0,41b4 <fatfs_add_file_entry+0x318>
    4150:	001c0c13          	addi	s8,s8,1
    4154:	0ffc7c13          	zext.b	s8,s8
    4158:	fc5ff06f          	j	411c <fatfs_add_file_entry+0x280>
    415c:	001b0b13          	addi	s6,s6,1
    4160:	ea5ff06f          	j	4004 <fatfs_add_file_entry+0x168>
    4164:	01012503          	lw	a0,16(sp)
    4168:	fff48493          	addi	s1,s1,-1
    416c:	00090693          	mv	a3,s2
    4170:	00048613          	mv	a2,s1
    4174:	000c8593          	mv	a1,s9
    4178:	ffffe097          	auipc	ra,0xffffe
    417c:	bf0080e7          	jalr	-1040(ra) # 1d68 <fatfs_filename_to_lfn>
    4180:	00100d13          	li	s10,1
    4184:	000d0793          	mv	a5,s10
    4188:	001c0c13          	addi	s8,s8,1
    418c:	0ffc7c13          	zext.b	s8,s8
    4190:	020c8c93          	addi	s9,s9,32
    4194:	eb7c10e3          	bne	s8,s7,4034 <fatfs_add_file_entry+0x198>
    4198:	fc0782e3          	beqz	a5,415c <fatfs_add_file_entry+0x2c0>
    419c:	03842783          	lw	a5,56(s0)
    41a0:	00c12583          	lw	a1,12(sp)
    41a4:	24442503          	lw	a0,580(s0)
    41a8:	00100613          	li	a2,1
    41ac:	000780e7          	jalr	a5
    41b0:	fa0516e3          	bnez	a0,415c <fatfs_add_file_entry+0x2c0>
    41b4:	00000513          	li	a0,0
    41b8:	ed1ff06f          	j	4088 <fatfs_add_file_entry+0x1ec>
    41bc:	00000513          	li	a0,0
    41c0:	00008067          	ret

000041c4 <fl_fopen>:
    41c4:	000057b7          	lui	a5,0x5
    41c8:	8c87a783          	lw	a5,-1848(a5) # 48c8 <_filelib_init>
    41cc:	fa010113          	addi	sp,sp,-96
    41d0:	05212823          	sw	s2,80(sp)
    41d4:	03a12823          	sw	s10,48(sp)
    41d8:	04112e23          	sw	ra,92(sp)
    41dc:	04812c23          	sw	s0,88(sp)
    41e0:	04912a23          	sw	s1,84(sp)
    41e4:	05312623          	sw	s3,76(sp)
    41e8:	05412423          	sw	s4,72(sp)
    41ec:	05512223          	sw	s5,68(sp)
    41f0:	05612023          	sw	s6,64(sp)
    41f4:	03712e23          	sw	s7,60(sp)
    41f8:	03812c23          	sw	s8,56(sp)
    41fc:	03912a23          	sw	s9,52(sp)
    4200:	00050d13          	mv	s10,a0
    4204:	00058913          	mv	s2,a1
    4208:	00079663          	bnez	a5,4214 <fl_fopen+0x50>
    420c:	ffffe097          	auipc	ra,0xffffe
    4210:	8e4080e7          	jalr	-1820(ra) # 1af0 <fl_init>
    4214:	000057b7          	lui	a5,0x5
    4218:	8c47a783          	lw	a5,-1852(a5) # 48c4 <_filelib_valid>
    421c:	00193713          	seqz	a4,s2
    4220:	0017b793          	seqz	a5,a5
    4224:	00e7e7b3          	or	a5,a5,a4
    4228:	36079e63          	bnez	a5,45a4 <fl_fopen+0x3e0>
    422c:	360d0c63          	beqz	s10,45a4 <fl_fopen+0x3e0>
    4230:	00000493          	li	s1,0
    4234:	00000413          	li	s0,0
    4238:	05700993          	li	s3,87
    423c:	07200a13          	li	s4,114
    4240:	07700b13          	li	s6,119
    4244:	06100b93          	li	s7,97
    4248:	06200c13          	li	s8,98
    424c:	04100a93          	li	s5,65
    4250:	04200c93          	li	s9,66
    4254:	00090513          	mv	a0,s2
    4258:	ffffd097          	auipc	ra,0xffffd
    425c:	cf8080e7          	jalr	-776(ra) # f50 <strlen>
    4260:	10a44a63          	blt	s0,a0,4374 <fl_fopen+0x1b0>
    4264:	000099b7          	lui	s3,0x9
    4268:	8cc98a13          	addi	s4,s3,-1844 # 88cc <_fs>
    426c:	038a2783          	lw	a5,56(s4)
    4270:	00079463          	bnez	a5,4278 <fl_fopen+0xb4>
    4274:	fd94f493          	andi	s1,s1,-39
    4278:	03ca2783          	lw	a5,60(s4)
    427c:	00078463          	beqz	a5,4284 <fl_fopen+0xc0>
    4280:	000780e7          	jalr	a5
    4284:	0014f793          	andi	a5,s1,1
    4288:	18079263          	bnez	a5,440c <fl_fopen+0x248>
    428c:	0204f793          	andi	a5,s1,32
    4290:	08078c63          	beqz	a5,4328 <fl_fopen+0x164>
    4294:	038a2783          	lw	a5,56(s4)
    4298:	06078a63          	beqz	a5,430c <fl_fopen+0x148>
    429c:	ffffd097          	auipc	ra,0xffffd
    42a0:	664080e7          	jalr	1636(ra) # 1900 <_allocate_file>
    42a4:	00050413          	mv	s0,a0
    42a8:	06050263          	beqz	a0,430c <fl_fopen+0x148>
    42ac:	01450a93          	addi	s5,a0,20
    42b0:	10400613          	li	a2,260
    42b4:	00000593          	li	a1,0
    42b8:	000a8513          	mv	a0,s5
    42bc:	ffffd097          	auipc	ra,0xffffd
    42c0:	c54080e7          	jalr	-940(ra) # f10 <memset>
    42c4:	11840b13          	addi	s6,s0,280
    42c8:	10400613          	li	a2,260
    42cc:	00000593          	li	a1,0
    42d0:	000b0513          	mv	a0,s6
    42d4:	ffffd097          	auipc	ra,0xffffd
    42d8:	c3c080e7          	jalr	-964(ra) # f10 <memset>
    42dc:	10400713          	li	a4,260
    42e0:	000b0693          	mv	a3,s6
    42e4:	00070613          	mv	a2,a4
    42e8:	000a8593          	mv	a1,s5
    42ec:	000d0513          	mv	a0,s10
    42f0:	ffffe097          	auipc	ra,0xffffe
    42f4:	07c080e7          	jalr	124(ra) # 236c <fatfs_split_path>
    42f8:	fff00793          	li	a5,-1
    42fc:	12f51663          	bne	a0,a5,4428 <fl_fopen+0x264>
    4300:	00040513          	mv	a0,s0
    4304:	ffffd097          	auipc	ra,0xffffd
    4308:	674080e7          	jalr	1652(ra) # 1978 <_free_file>
    430c:	00000413          	li	s0,0
    4310:	0214f793          	andi	a5,s1,33
    4314:	02000713          	li	a4,32
    4318:	28e79263          	bne	a5,a4,459c <fl_fopen+0x3d8>
    431c:	10041263          	bnez	s0,4420 <fl_fopen+0x25c>
    4320:	0064f793          	andi	a5,s1,6
    4324:	26079463          	bnez	a5,458c <fl_fopen+0x3c8>
    4328:	00000413          	li	s0,0
    432c:	040a2783          	lw	a5,64(s4)
    4330:	00078463          	beqz	a5,4338 <fl_fopen+0x174>
    4334:	000780e7          	jalr	a5
    4338:	05c12083          	lw	ra,92(sp)
    433c:	00040513          	mv	a0,s0
    4340:	05812403          	lw	s0,88(sp)
    4344:	05412483          	lw	s1,84(sp)
    4348:	05012903          	lw	s2,80(sp)
    434c:	04c12983          	lw	s3,76(sp)
    4350:	04812a03          	lw	s4,72(sp)
    4354:	04412a83          	lw	s5,68(sp)
    4358:	04012b03          	lw	s6,64(sp)
    435c:	03c12b83          	lw	s7,60(sp)
    4360:	03812c03          	lw	s8,56(sp)
    4364:	03412c83          	lw	s9,52(sp)
    4368:	03012d03          	lw	s10,48(sp)
    436c:	06010113          	addi	sp,sp,96
    4370:	00008067          	ret
    4374:	008907b3          	add	a5,s2,s0
    4378:	0007c783          	lbu	a5,0(a5)
    437c:	05378863          	beq	a5,s3,43cc <fl_fopen+0x208>
    4380:	02f9e863          	bltu	s3,a5,43b0 <fl_fopen+0x1ec>
    4384:	05578863          	beq	a5,s5,43d4 <fl_fopen+0x210>
    4388:	00faea63          	bltu	s5,a5,439c <fl_fopen+0x1d8>
    438c:	02b00713          	li	a4,43
    4390:	04e78663          	beq	a5,a4,43dc <fl_fopen+0x218>
    4394:	00140413          	addi	s0,s0,1
    4398:	ebdff06f          	j	4254 <fl_fopen+0x90>
    439c:	03978263          	beq	a5,s9,43c0 <fl_fopen+0x1fc>
    43a0:	05200713          	li	a4,82
    43a4:	fee798e3          	bne	a5,a4,4394 <fl_fopen+0x1d0>
    43a8:	0014e493          	ori	s1,s1,1
    43ac:	fe9ff06f          	j	4394 <fl_fopen+0x1d0>
    43b0:	ff478ce3          	beq	a5,s4,43a8 <fl_fopen+0x1e4>
    43b4:	00fa6a63          	bltu	s4,a5,43c8 <fl_fopen+0x204>
    43b8:	01778e63          	beq	a5,s7,43d4 <fl_fopen+0x210>
    43bc:	fd879ce3          	bne	a5,s8,4394 <fl_fopen+0x1d0>
    43c0:	0084e493          	ori	s1,s1,8
    43c4:	fd1ff06f          	j	4394 <fl_fopen+0x1d0>
    43c8:	fd6796e3          	bne	a5,s6,4394 <fl_fopen+0x1d0>
    43cc:	0324e493          	ori	s1,s1,50
    43d0:	fc5ff06f          	j	4394 <fl_fopen+0x1d0>
    43d4:	0264e493          	ori	s1,s1,38
    43d8:	fbdff06f          	j	4394 <fl_fopen+0x1d0>
    43dc:	0014f793          	andi	a5,s1,1
    43e0:	00078663          	beqz	a5,43ec <fl_fopen+0x228>
    43e4:	0024e493          	ori	s1,s1,2
    43e8:	fadff06f          	j	4394 <fl_fopen+0x1d0>
    43ec:	0024f793          	andi	a5,s1,2
    43f0:	00078663          	beqz	a5,43fc <fl_fopen+0x238>
    43f4:	0314e493          	ori	s1,s1,49
    43f8:	f9dff06f          	j	4394 <fl_fopen+0x1d0>
    43fc:	0044f793          	andi	a5,s1,4
    4400:	f8078ae3          	beqz	a5,4394 <fl_fopen+0x1d0>
    4404:	0274e493          	ori	s1,s1,39
    4408:	f8dff06f          	j	4394 <fl_fopen+0x1d0>
    440c:	000d0513          	mv	a0,s10
    4410:	fffff097          	auipc	ra,0xfffff
    4414:	af4080e7          	jalr	-1292(ra) # 2f04 <_open_file>
    4418:	00050413          	mv	s0,a0
    441c:	e60508e3          	beqz	a0,428c <fl_fopen+0xc8>
    4420:	42940c23          	sb	s1,1080(s0)
    4424:	f09ff06f          	j	432c <fl_fopen+0x168>
    4428:	00040513          	mv	a0,s0
    442c:	ffffe097          	auipc	ra,0xffffe
    4430:	1bc080e7          	jalr	444(ra) # 25e8 <_check_file_open>
    4434:	00050913          	mv	s2,a0
    4438:	ec0514e3          	bnez	a0,4300 <fl_fopen+0x13c>
    443c:	01444783          	lbu	a5,20(s0)
    4440:	0e079663          	bnez	a5,452c <fl_fopen+0x368>
    4444:	008a2783          	lw	a5,8(s4)
    4448:	00f42023          	sw	a5,0(s0)
    444c:	00042583          	lw	a1,0(s0)
    4450:	01010693          	addi	a3,sp,16
    4454:	000b0613          	mv	a2,s6
    4458:	8cc98513          	addi	a0,s3,-1844
    445c:	ffffe097          	auipc	ra,0xffffe
    4460:	7c8080e7          	jalr	1992(ra) # 2c24 <fatfs_get_file_entry>
    4464:	00100693          	li	a3,1
    4468:	e8d50ce3          	beq	a0,a3,4300 <fl_fopen+0x13c>
    446c:	00042223          	sw	zero,4(s0)
    4470:	00440613          	addi	a2,s0,4
    4474:	00068593          	mv	a1,a3
    4478:	8cc98513          	addi	a0,s3,-1844
    447c:	00000097          	auipc	ra,0x0
    4480:	908080e7          	jalr	-1784(ra) # 3d84 <fatfs_allocate_free_space>
    4484:	e6050ee3          	beqz	a0,4300 <fl_fopen+0x13c>
    4488:	00002ab7          	lui	s5,0x2
    448c:	21c40b93          	addi	s7,s0,540
    4490:	8cc98c13          	addi	s8,s3,-1844
    4494:	70fa8a93          	addi	s5,s5,1807 # 270f <fatfs_init+0x43>
    4498:	000b0593          	mv	a1,s6
    449c:	00410513          	addi	a0,sp,4
    44a0:	ffffe097          	auipc	ra,0xffffe
    44a4:	a80080e7          	jalr	-1408(ra) # 1f20 <fatfs_lfn_create_sfn>
    44a8:	08090e63          	beqz	s2,4544 <fl_fopen+0x380>
    44ac:	00090613          	mv	a2,s2
    44b0:	00410593          	addi	a1,sp,4
    44b4:	000b8513          	mv	a0,s7
    44b8:	ffffe097          	auipc	ra,0xffffe
    44bc:	be4080e7          	jalr	-1052(ra) # 209c <fatfs_lfn_generate_tail>
    44c0:	00042583          	lw	a1,0(s0)
    44c4:	000b8613          	mv	a2,s7
    44c8:	000c0513          	mv	a0,s8
    44cc:	fffff097          	auipc	ra,0xfffff
    44d0:	bac080e7          	jalr	-1108(ra) # 3078 <fatfs_sfn_exists>
    44d4:	00050663          	beqz	a0,44e0 <fl_fopen+0x31c>
    44d8:	00190913          	addi	s2,s2,1
    44dc:	fb591ee3          	bne	s2,s5,4498 <fl_fopen+0x2d4>
    44e0:	00442703          	lw	a4,4(s0)
    44e4:	000027b7          	lui	a5,0x2
    44e8:	70f78793          	addi	a5,a5,1807 # 270f <fatfs_init+0x43>
    44ec:	00070593          	mv	a1,a4
    44f0:	02f90663          	beq	s2,a5,451c <fl_fopen+0x358>
    44f4:	00042583          	lw	a1,0(s0)
    44f8:	00000813          	li	a6,0
    44fc:	00000793          	li	a5,0
    4500:	000b8693          	mv	a3,s7
    4504:	000b0613          	mv	a2,s6
    4508:	8cc98513          	addi	a0,s3,-1844
    450c:	00000097          	auipc	ra,0x0
    4510:	990080e7          	jalr	-1648(ra) # 3e9c <fatfs_add_file_entry>
    4514:	04051463          	bnez	a0,455c <fl_fopen+0x398>
    4518:	00442583          	lw	a1,4(s0)
    451c:	8cc98513          	addi	a0,s3,-1844
    4520:	fffff097          	auipc	ra,0xfffff
    4524:	1b4080e7          	jalr	436(ra) # 36d4 <fatfs_free_cluster_chain>
    4528:	dd9ff06f          	j	4300 <fl_fopen+0x13c>
    452c:	00040593          	mv	a1,s0
    4530:	000a8513          	mv	a0,s5
    4534:	fffff097          	auipc	ra,0xfffff
    4538:	8ec080e7          	jalr	-1812(ra) # 2e20 <_open_directory>
    453c:	f00518e3          	bnez	a0,444c <fl_fopen+0x288>
    4540:	dc1ff06f          	j	4300 <fl_fopen+0x13c>
    4544:	00b00613          	li	a2,11
    4548:	00410593          	addi	a1,sp,4
    454c:	000b8513          	mv	a0,s7
    4550:	ffffd097          	auipc	ra,0xffffd
    4554:	9dc080e7          	jalr	-1572(ra) # f2c <memcpy>
    4558:	f69ff06f          	j	44c0 <fl_fopen+0x2fc>
    455c:	fff00793          	li	a5,-1
    4560:	00042623          	sw	zero,12(s0)
    4564:	00042423          	sw	zero,8(s0)
    4568:	42f42823          	sw	a5,1072(s0)
    456c:	42042a23          	sw	zero,1076(s0)
    4570:	00042823          	sw	zero,16(s0)
    4574:	22f42423          	sw	a5,552(s0)
    4578:	22f42623          	sw	a5,556(s0)
    457c:	8cc98513          	addi	a0,s3,-1844
    4580:	ffffe097          	auipc	ra,0xffffe
    4584:	3f4080e7          	jalr	1012(ra) # 2974 <fatfs_fat_purge>
    4588:	d89ff06f          	j	4310 <fl_fopen+0x14c>
    458c:	000d0513          	mv	a0,s10
    4590:	fffff097          	auipc	ra,0xfffff
    4594:	974080e7          	jalr	-1676(ra) # 2f04 <_open_file>
    4598:	00050413          	mv	s0,a0
    459c:	e80412e3          	bnez	s0,4420 <fl_fopen+0x25c>
    45a0:	d89ff06f          	j	4328 <fl_fopen+0x164>
    45a4:	00000413          	li	s0,0
    45a8:	d91ff06f          	j	4338 <fl_fopen+0x174>

000045ac <cmd16>:
    45ac:	02000050 00001500                       P.......

000045b4 <acmd41>:
    45b4:	00004069 00000100                       i@......

000045bc <cmd55>:
    45bc:	00000077 00000100                       w.......

000045c4 <cmd8>:
    45c4:	01000048 000087aa                       H.......

000045cc <cmd0>:
    45cc:	00000040 00009500                       @.......

000045d4 <AUDIO>:
    45d4:	00018000                                ....

000045d8 <SDCARD>:
    45d8:	00010080                                ....

000045dc <OLED_RST>:
    45dc:	00010010                                ....

000045e0 <OLED>:
    45e0:	00010008                                ....

000045e4 <LEDS>:
    45e4:	00010004 74696e69 2e2e2e20 00000020     ....init ... ...
    45f4:	656e6f64 00000a2e 00006272 73756d2f     done....rb../mus
    4604:	722e6369 00007761 656c6966 746f6e20     ic.raw..file not
    4614:	756f6620 0a2e646e 00000000 6973756d      found......musi
    4624:	69662063 6620656c 646e756f 00000a2e     c file found....
    4634:	79616c70 20676e69 202e2e2e 00000000     playing ... ....
    4644:	33323130 37363534 42413938 46454443     0123456789ABCDEF
    4654:	00000000 5f544146 203a5346 6f727245     ....FAT_FS: Erro
    4664:	6f632072 20646c75 20746f6e 64616f6c     r could not load
    4674:	54414620 74656420 736c6961 64252820      FAT details (%d
    4684:	0a0d2129 00000000                       )!......

0000468c <font>:
    468c:	00000000 00002f00 00030000 14000003     ...../..........
    469c:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
    46ac:	03003415 00000000 0000211e 001e2100     .4.......!...!..
    46bc:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
    46cc:	00080800 00200000 20000000 02040810     ...... .... ....
    46dc:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
    46ec:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
    46fc:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
    470c:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
    471c:	00141400 0a110000 01000004 0007052d     ............-...
    472c:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
    473c:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
    474c:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
    475c:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
    476c:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
    477c:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
    478c:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
    479c:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
    47ac:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
    47bc:	003f2102 01020000 20000201 00000020     .!?........  ...
    47cc:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
    47dc:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
    47ec:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
    47fc:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
    480c:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
    481c:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
    482c:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
    483c:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
    484c:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
    485c:	043f2100 02010000 00000102 00000000     .!?.............
    486c:	00000001 00000003 00000005 00000007     ................
    487c:	00000009 0000000e 00000010 00000012     ................
    488c:	00000014 00000016 00000018 0000001c     ................
    489c:	0000001e                                ....

000048a0 <sdcard_while_loading_callback>:
    48a0:	00000000                                ....

000048a4 <back_color>:
	...

000048a5 <front_color>:
    48a5:	                                         ...

000048a8 <cursor_y>:
    48a8:	00000000                                ....

000048ac <cursor_x>:
    48ac:	00000000                                ....

000048b0 <f_putchar>:
    48b0:	00000000                                ....

000048b4 <_free_file_list>:
	...

000048bc <_open_file_list>:
	...

000048c4 <_filelib_valid>:
    48c4:	00000000                                ....

000048c8 <_filelib_init>:
    48c8:	00000000                                ....
