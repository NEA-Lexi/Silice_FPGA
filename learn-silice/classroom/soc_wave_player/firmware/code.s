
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
  1c:	c0002573          	rdcycle	a0
  20:	000007b7          	lui	a5,0x0
  24:	07c7a803          	lw	a6,124(a5) # 7c <AUDIO>
  28:	000017b7          	lui	a5,0x1
  2c:	c3578793          	addi	a5,a5,-971 # c35 <AUDIO+0xbb9>
  30:	00005637          	lui	a2,0x5
  34:	00100713          	li	a4,1
  38:	00000693          	li	a3,0
  3c:	93d60613          	addi	a2,a2,-1731 # 493d <AUDIO+0x48c1>
  40:	00078893          	mv	a7,a5
  44:	00d82023          	sw	a3,0(a6)
  48:	c00025f3          	rdcycle	a1
  4c:	40a585b3          	sub	a1,a1,a0
  50:	feb7dae3          	bge	a5,a1,44 <main+0x28>
  54:	00f64c63          	blt	a2,a5,6c <main+0x50>
  58:	00f8de63          	bge	a7,a5,74 <main+0x58>
  5c:	00168693          	addi	a3,a3,1
  60:	00e787b3          	add	a5,a5,a4
  64:	c0002573          	rdcycle	a0
  68:	fddff06f          	j	44 <main+0x28>
  6c:	fff00713          	li	a4,-1
  70:	fedff06f          	j	5c <main+0x40>
  74:	00100713          	li	a4,1
  78:	fe5ff06f          	j	5c <main+0x40>

0000007c <AUDIO>:
  7c:	00018000                                ....
