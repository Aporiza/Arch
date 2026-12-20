
perf.elf:     file format elf32-loongarch


Disassembly of section .text.start:

1c000000 <_start>:
1c000000:	1c00000c 	pcaddu12i	$r12,0
1c000004:	0285018c 	addi.w	$r12,$r12,320(0x140)
1c000008:	0400302c 	csrwr	$r12,0xc
1c00000c:	1c00000c 	pcaddu12i	$r12,0
1c000010:	0284d18c 	addi.w	$r12,$r12,308(0x134)
1c000014:	0402202c 	csrwr	$r12,0x88
1c000018:	0380440c 	ori	$r12,$r0,0x11
1c00001c:	0406002c 	csrwr	$r12,0x180
1c000020:	1540000c 	lu12i.w	$r12,-393216(0xa0000)
1c000024:	0380058c 	ori	$r12,$r12,0x1
1c000028:	0406042c 	csrwr	$r12,0x181
1c00002c:	0380400c 	ori	$r12,$r0,0x10
1c000030:	0400002c 	csrwr	$r12,0x0
1c000034:	1c002003 	pcaddu12i	$r3,256(0x100)
1c000038:	02bf3063 	addi.w	$r3,$r3,-52(0xfcc)
1c00003c:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c000040:	02bf118c 	addi.w	$r12,$r12,-60(0xfc4)
1c000044:	1c00080d 	pcaddu12i	$r13,64(0x40)
1c000048:	028091ad 	addi.w	$r13,$r13,36(0x24)
1c00004c:	1c00010e 	pcaddu12i	$r14,8(0x8)
1c000050:	02b691ce 	addi.w	$r14,$r14,-604(0xda4)

1c000054 <copy_data>:
1c000054:	5800198d 	beq	$r12,$r13,24(0x18) # 1c00006c <clear_bss_init>
1c000058:	288001cf 	ld.w	$r15,$r14,0
1c00005c:	2980018f 	st.w	$r15,$r12,0
1c000060:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c000064:	028011ce 	addi.w	$r14,$r14,4(0x4)
1c000068:	53ffefff 	b	-20(0xfffffec) # 1c000054 <copy_data>

1c00006c <clear_bss_init>:
1c00006c:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c000070:	02bff18c 	addi.w	$r12,$r12,-4(0xffc)
1c000074:	1c00086d 	pcaddu12i	$r13,67(0x43)
1c000078:	02a6e1ad 	addi.w	$r13,$r13,-1608(0x9b8)

1c00007c <clear_bss>:
1c00007c:	5800118d 	beq	$r12,$r13,16(0x10) # 1c00008c <enter_c>
1c000080:	29800180 	st.w	$r0,$r12,0
1c000084:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c000088:	53fff7ff 	b	-12(0xffffff4) # 1c00007c <clear_bss>

1c00008c <enter_c>:
1c00008c:	54032400 	bl	804(0x324) # 1c0003b0 <perf_run>
1c000090:	50007000 	b	112(0x70) # 1c000100 <test_finish>

Disassembly of section .text.finish:

1c000100 <test_finish>:
1c000100:	00150084 	move	$r4,$r4

1c000104 <halt>:
1c000104:	50000000 	b	0 # 1c000104 <halt>

Disassembly of section .text:

1c000140 <exception>:
1c000140:	0400180c 	csrrd	$r12,0x6
1c000144:	157f5f0d 	lu12i.w	$r13,-263432(0xbfaf8)
1c000148:	038041ad 	ori	$r13,$r13,0x10
1c00014c:	298001ac 	st.w	$r12,$r13,0
1c000150:	0400140c 	csrrd	$r12,0x5
1c000154:	298041ac 	st.w	$r12,$r13,16(0x10)
1c000158:	0380140c 	ori	$r12,$r0,0x5
1c00015c:	29bfc1ac 	st.w	$r12,$r13,-16(0xff0)
1c000160:	157f5fed 	lu12i.w	$r13,-263425(0xbfaff)
1c000164:	038141ad 	ori	$r13,$r13,0x50
1c000168:	298001a0 	st.w	$r0,$r13,0
1c00016c:	157f5fed 	lu12i.w	$r13,-263425(0xbfaff)
1c000170:	038081ad 	ori	$r13,$r13,0x20
1c000174:	140001ec 	lu12i.w	$r12,15(0xf)
1c000178:	03bfed8c 	ori	$r12,$r12,0xffb
1c00017c:	298001ac 	st.w	$r12,$r13,0
1c000180:	03801404 	ori	$r4,$r0,0x5
1c000184:	53ff7fff 	b	-132(0xfffff7c) # 1c000100 <test_finish>
1c000188:	03400000 	andi	$r0,$r0,0x0
1c00018c:	03400000 	andi	$r0,$r0,0x0
1c000190:	03400000 	andi	$r0,$r0,0x0
1c000194:	03400000 	andi	$r0,$r0,0x0
1c000198:	03400000 	andi	$r0,$r0,0x0
1c00019c:	03400000 	andi	$r0,$r0,0x0
1c0001a0:	03400000 	andi	$r0,$r0,0x0
1c0001a4:	03400000 	andi	$r0,$r0,0x0
1c0001a8:	03400000 	andi	$r0,$r0,0x0
1c0001ac:	03400000 	andi	$r0,$r0,0x0
1c0001b0:	03400000 	andi	$r0,$r0,0x0
1c0001b4:	03400000 	andi	$r0,$r0,0x0
1c0001b8:	03400000 	andi	$r0,$r0,0x0
1c0001bc:	03400000 	andi	$r0,$r0,0x0

1c0001c0 <perf_set_trace>:
1c0001c0:	157f5fec 	lu12i.w	$r12,-263425(0xbfaff)
1c0001c4:	03bcc18c 	ori	$r12,$r12,0xf30
1c0001c8:	157f5f0d 	lu12i.w	$r13,-263432(0xbfaf8)
1c0001cc:	03bff1ad 	ori	$r13,$r13,0xffc
1c0001d0:	298001a0 	st.w	$r0,$r13,0
1c0001d4:	298001a0 	st.w	$r0,$r13,0
1c0001d8:	29800184 	st.w	$r4,$r12,0
1c0001dc:	298001a0 	st.w	$r0,$r13,0
1c0001e0:	298001a0 	st.w	$r0,$r13,0
1c0001e4:	288001a0 	ld.w	$r0,$r13,0
1c0001e8:	2880018c 	ld.w	$r12,$r12,0
1c0001ec:	4c000020 	jirl	$r0,$r1,0

1c0001f0 <perf_call_bench>:
1c0001f0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0001f4:	29800061 	st.w	$r1,$r3,0
1c0001f8:	29801076 	st.w	$r22,$r3,4(0x4)
1c0001fc:	29802077 	st.w	$r23,$r3,8(0x8)
1c000200:	29803078 	st.w	$r24,$r3,12(0xc)
1c000204:	29804079 	st.w	$r25,$r3,16(0x10)
1c000208:	2980507a 	st.w	$r26,$r3,20(0x14)
1c00020c:	2980607b 	st.w	$r27,$r3,24(0x18)
1c000210:	2980707c 	st.w	$r28,$r3,28(0x1c)
1c000214:	2980807d 	st.w	$r29,$r3,32(0x20)
1c000218:	2980907e 	st.w	$r30,$r3,36(0x24)
1c00021c:	2980a07f 	st.w	$r31,$r3,40(0x28)
1c000220:	00150016 	move	$r22,$r0
1c000224:	00150017 	move	$r23,$r0
1c000228:	00150018 	move	$r24,$r0
1c00022c:	00150019 	move	$r25,$r0
1c000230:	0015001a 	move	$r26,$r0
1c000234:	0015001b 	move	$r27,$r0
1c000238:	0015001c 	move	$r28,$r0
1c00023c:	0015001d 	move	$r29,$r0
1c000240:	0015001e 	move	$r30,$r0
1c000244:	0015001f 	move	$r31,$r0
1c000248:	4c000081 	jirl	$r1,$r4,0
1c00024c:	28800061 	ld.w	$r1,$r3,0
1c000250:	28801076 	ld.w	$r22,$r3,4(0x4)
1c000254:	28802077 	ld.w	$r23,$r3,8(0x8)
1c000258:	28803078 	ld.w	$r24,$r3,12(0xc)
1c00025c:	28804079 	ld.w	$r25,$r3,16(0x10)
1c000260:	2880507a 	ld.w	$r26,$r3,20(0x14)
1c000264:	2880607b 	ld.w	$r27,$r3,24(0x18)
1c000268:	2880707c 	ld.w	$r28,$r3,28(0x1c)
1c00026c:	2880807d 	ld.w	$r29,$r3,32(0x20)
1c000270:	2880907e 	ld.w	$r30,$r3,36(0x24)
1c000274:	2880a07f 	ld.w	$r31,$r3,40(0x28)
1c000278:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00027c:	4c000020 	jirl	$r0,$r1,0

1c000280 <perf_read_cycles>:
1c000280:	0000640c 	rdtimeh.w	$r12,$r0
1c000284:	00006004 	rdtimel.w	$r4,$r0
1c000288:	00006405 	rdtimeh.w	$r5,$r0
1c00028c:	5ffff585 	bne	$r12,$r5,-12(0x3fff4) # 1c000280 <perf_read_cycles>
1c000290:	4c000020 	jirl	$r0,$r1,0
	...

1c0002a0 <perf_decimal_digits>:
1c0002a0:	0015008e 	move	$r14,$r4
1c0002a4:	0015000c 	move	$r12,$r0
1c0002a8:	00150004 	move	$r4,$r0
1c0002ac:	0280280f 	addi.w	$r15,$r0,10(0xa)
1c0002b0:	02808010 	addi.w	$r16,$r0,32(0x20)
1c0002b4:	0021bdcd 	mod.wu	$r13,$r14,$r15
1c0002b8:	5c0009e0 	bne	$r15,$r0,8(0x8) # 1c0002c0 <perf_decimal_digits+0x20>
1c0002bc:	002a0007 	break	0x7
1c0002c0:	001501d1 	move	$r17,$r14
1c0002c4:	001731ad 	sll.w	$r13,$r13,$r12
1c0002c8:	00213e2e 	div.wu	$r14,$r17,$r15
1c0002cc:	5c0009e0 	bne	$r15,$r0,8(0x8) # 1c0002d4 <perf_decimal_digits+0x34>
1c0002d0:	002a0007 	break	0x7
1c0002d4:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c0002d8:	00153484 	or	$r4,$r4,$r13
1c0002dc:	5fffd990 	bne	$r12,$r16,-40(0x3ffd8) # 1c0002b4 <perf_decimal_digits+0x14>
1c0002e0:	4c000020 	jirl	$r0,$r1,0
1c0002e4:	03400000 	andi	$r0,$r0,0x0
1c0002e8:	03400000 	andi	$r0,$r0,0x0
1c0002ec:	03400000 	andi	$r0,$r0,0x0

1c0002f0 <perf_finish_pass>:
1c0002f0:	157f5fec 	lu12i.w	$r12,-263425(0xbfaff)
1c0002f4:	0381818c 	ori	$r12,$r12,0x60
1c0002f8:	2880018d 	ld.w	$r13,$r12,0
1c0002fc:	001500b0 	move	$r16,$r5
1c000300:	0014340d 	nor	$r13,$r0,$r13
1c000304:	00449dad 	srli.w	$r13,$r13,0x7
1c000308:	034005ad 	andi	$r13,$r13,0x1
1c00030c:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c000314 <perf_finish_pass+0x24>
1c000310:	00150090 	move	$r16,$r4
1c000314:	157f5fee 	lu12i.w	$r14,-263425(0xbfaff)
1c000318:	038141cf 	ori	$r15,$r14,0x50
1c00031c:	298001f0 	st.w	$r16,$r15,0
1c000320:	157f5f12 	lu12i.w	$r18,-263432(0xbfaf8)
1c000324:	02800c13 	addi.w	$r19,$r0,3(0x3)
1c000328:	140001ec 	lu12i.w	$r12,15(0xf)
1c00032c:	038081d1 	ori	$r17,$r14,0x20
1c000330:	03bff58c 	ori	$r12,$r12,0xffd
1c000334:	29800253 	st.w	$r19,$r18,0
1c000338:	2980022c 	st.w	$r12,$r17,0
1c00033c:	5c0034c0 	bne	$r6,$r0,52(0x34) # 1c000370 <perf_finish_pass+0x80>
1c000340:	038181ce 	ori	$r14,$r14,0x60
1c000344:	288001cc 	ld.w	$r12,$r14,0
1c000348:	0014300c 	nor	$r12,$r0,$r12
1c00034c:	00449d8c 	srli.w	$r12,$r12,0x7
1c000350:	0340058c 	andi	$r12,$r12,0x1
1c000354:	5bfff18d 	beq	$r12,$r13,-16(0x3fff0) # 1c000344 <perf_finish_pass+0x54>
1c000358:	001500ad 	move	$r13,$r5
1c00035c:	5c000980 	bne	$r12,$r0,8(0x8) # 1c000364 <perf_finish_pass+0x74>
1c000360:	0015008d 	move	$r13,$r4
1c000364:	298001ed 	st.w	$r13,$r15,0
1c000368:	0015018d 	move	$r13,$r12
1c00036c:	53ffdbff 	b	-40(0xfffffd8) # 1c000344 <perf_finish_pass+0x54>
1c000370:	02800c04 	addi.w	$r4,$r0,3(0x3)
1c000374:	4c000020 	jirl	$r0,$r1,0
1c000378:	03400000 	andi	$r0,$r0,0x0
1c00037c:	03400000 	andi	$r0,$r0,0x0

1c000380 <perf_finish_fail>:
1c000380:	157f5fec 	lu12i.w	$r12,-263425(0xbfaff)
1c000384:	03814190 	ori	$r16,$r12,0x50
1c000388:	29800200 	st.w	$r0,$r16,0
1c00038c:	157f5f0e 	lu12i.w	$r14,-263432(0xbfaf8)
1c000390:	0280100f 	addi.w	$r15,$r0,4(0x4)
1c000394:	140001ed 	lu12i.w	$r13,15(0xf)
1c000398:	0380818c 	ori	$r12,$r12,0x20
1c00039c:	03bfedad 	ori	$r13,$r13,0xffb
1c0003a0:	298001cf 	st.w	$r15,$r14,0
1c0003a4:	02801004 	addi.w	$r4,$r0,4(0x4)
1c0003a8:	2980018d 	st.w	$r13,$r12,0
1c0003ac:	4c000020 	jirl	$r0,$r1,0

1c0003b0 <perf_run>:
1c0003b0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0003b4:	00150004 	move	$r4,$r0
1c0003b8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0003bc:	57fe07ff 	bl	-508(0xffffe04) # 1c0001c0 <perf_set_trace>
1c0003c0:	157f5fed 	lu12i.w	$r13,-263425(0xbfaff)
1c0003c4:	03bd01af 	ori	$r15,$r13,0xf40
1c0003c8:	298001e0 	st.w	$r0,$r15,0
1c0003cc:	038141b0 	ori	$r16,$r13,0x50
1c0003d0:	29800200 	st.w	$r0,$r16,0
1c0003d4:	157f5f0c 	lu12i.w	$r12,-263432(0xbfaf8)
1c0003d8:	29800180 	st.w	$r0,$r12,0
1c0003dc:	03804191 	ori	$r17,$r12,0x10
1c0003e0:	29800220 	st.w	$r0,$r17,0
1c0003e4:	03808189 	ori	$r9,$r12,0x20
1c0003e8:	29800120 	st.w	$r0,$r9,0
1c0003ec:	0380c188 	ori	$r8,$r12,0x30
1c0003f0:	29800100 	st.w	$r0,$r8,0
1c0003f4:	03810187 	ori	$r7,$r12,0x40
1c0003f8:	298000e0 	st.w	$r0,$r7,0
1c0003fc:	03814186 	ori	$r6,$r12,0x50
1c000400:	298000c0 	st.w	$r0,$r6,0
1c000404:	03818185 	ori	$r5,$r12,0x60
1c000408:	298000a0 	st.w	$r0,$r5,0
1c00040c:	0381c184 	ori	$r4,$r12,0x70
1c000410:	29800080 	st.w	$r0,$r4,0
1c000414:	03820194 	ori	$r20,$r12,0x80
1c000418:	29800280 	st.w	$r0,$r20,0
1c00041c:	140001ee 	lu12i.w	$r14,15(0xf)
1c000420:	03824193 	ori	$r19,$r12,0x90
1c000424:	29800260 	st.w	$r0,$r19,0
1c000428:	038081af 	ori	$r15,$r13,0x20
1c00042c:	03bff9d2 	ori	$r18,$r14,0xffe
1c000430:	03bc81b1 	ori	$r17,$r13,0xf20
1c000434:	298001f2 	st.w	$r18,$r15,0
1c000438:	038181ad 	ori	$r13,$r13,0x60
1c00043c:	28800224 	ld.w	$r4,$r17,0
1c000440:	288001ad 	ld.w	$r13,$r13,0
1c000444:	03400484 	andi	$r4,$r4,0x1
1c000448:	0014340d 	nor	$r13,$r0,$r13
1c00044c:	0341fdad 	andi	$r13,$r13,0x7f
1c000450:	580031a0 	beq	$r13,$r0,48(0x30) # 1c000480 <perf_run+0xd0>
1c000454:	02800411 	addi.w	$r17,$r0,1(0x1)
1c000458:	580039b1 	beq	$r13,$r17,56(0x38) # 1c000490 <perf_run+0xe0>
1c00045c:	29800200 	st.w	$r0,$r16,0
1c000460:	28803061 	ld.w	$r1,$r3,12(0xc)
1c000464:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c000468:	2980018d 	st.w	$r13,$r12,0
1c00046c:	03bfedce 	ori	$r14,$r14,0xffb
1c000470:	298001ee 	st.w	$r14,$r15,0
1c000474:	02801004 	addi.w	$r4,$r0,4(0x4)
1c000478:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00047c:	4c000020 	jirl	$r0,$r1,0
1c000480:	28803061 	ld.w	$r1,$r3,12(0xc)
1c000484:	02804063 	addi.w	$r3,$r3,16(0x10)
1c000488:	50050800 	b	1288(0x508) # 1c000990 <perf_run_coremark>
1c00048c:	03400000 	andi	$r0,$r0,0x0
1c000490:	28803061 	ld.w	$r1,$r3,12(0xc)
1c000494:	02804063 	addi.w	$r3,$r3,16(0x10)
1c000498:	500ce800 	b	3304(0xce8) # 1c001180 <perf_run_dhrystone>
1c00049c:	03400000 	andi	$r0,$r0,0x0

1c0004a0 <run_group>:
1c0004a0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0004a4:	29801078 	st.w	$r24,$r3,4(0x4)
1c0004a8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0004ac:	29802077 	st.w	$r23,$r3,8(0x8)
1c0004b0:	00150098 	move	$r24,$r4
1c0004b4:	58013480 	beq	$r4,$r0,308(0x134) # 1c0005e8 <run_group+0x148>
1c0004b8:	1400006c 	lu12i.w	$r12,3(0x3)
1c0004bc:	0390558c 	ori	$r12,$r12,0x415
1c0004c0:	1c00080f 	pcaddu12i	$r15,64(0x40)
1c0004c4:	28ae81ef 	ld.w	$r15,$r15,-1120(0xba0)
1c0004c8:	1c00080e 	pcaddu12i	$r14,64(0x40)
1c0004cc:	28ad51ce 	ld.w	$r14,$r14,-1196(0xb54)
1c0004d0:	298001ec 	st.w	$r12,$r15,0
1c0004d4:	0280080d 	addi.w	$r13,$r0,2(0x2)
1c0004d8:	298001cc 	st.w	$r12,$r14,0
1c0004dc:	157f5f17 	lu12i.w	$r23,-263432(0xbfaf8)
1c0004e0:	1c000004 	pcaddu12i	$r4,0
1c0004e4:	02868084 	addi.w	$r4,$r4,416(0x1a0)
1c0004e8:	298002ed 	st.w	$r13,$r23,0
1c0004ec:	57fd07ff 	bl	-764(0xffffd04) # 1c0001f0 <perf_call_bench>
1c0004f0:	1c000810 	pcaddu12i	$r16,64(0x40)
1c0004f4:	02ae6210 	addi.w	$r16,$r16,-1128(0xb98)
1c0004f8:	1c00080f 	pcaddu12i	$r15,64(0x40)
1c0004fc:	02ae21ef 	addi.w	$r15,$r15,-1144(0xb88)
1c000500:	1c000805 	pcaddu12i	$r5,64(0x40)
1c000504:	02ada0a5 	addi.w	$r5,$r5,-1176(0xb68)
1c000508:	288001f1 	ld.w	$r17,$r15,0
1c00050c:	2880020c 	ld.w	$r12,$r16,0
1c000510:	28801204 	ld.w	$r4,$r16,4(0x4)
1c000514:	2a4010ad 	ld.hu	$r13,$r5,4(0x4)
1c000518:	2a4020ae 	ld.hu	$r14,$r5,8(0x8)
1c00051c:	1c000806 	pcaddu12i	$r6,64(0x40)
1c000520:	02add0c6 	addi.w	$r6,$r6,-1164(0xb74)
1c000524:	1c000812 	pcaddu12i	$r18,64(0x40)
1c000528:	02adc252 	addi.w	$r18,$r18,-1168(0xb70)
1c00052c:	288011ef 	ld.w	$r15,$r15,4(0x4)
1c000530:	2a4018b4 	ld.hu	$r20,$r5,6(0x6)
1c000534:	2a4028b3 	ld.hu	$r19,$r5,10(0xa)
1c000538:	288000d0 	ld.w	$r16,$r6,0
1c00053c:	28800252 	ld.w	$r18,$r18,0
1c000540:	0011322c 	sub.w	$r12,$r17,$r12
1c000544:	0040c1ad 	slli.w	$r13,$r13,0x10
1c000548:	0040c1ce 	slli.w	$r14,$r14,0x10
1c00054c:	0012b231 	sltu	$r17,$r17,$r12
1c000550:	001111ef 	sub.w	$r15,$r15,$r4
1c000554:	001551ad 	or	$r13,$r13,$r20
1c000558:	00154dce 	or	$r14,$r14,$r19
1c00055c:	00114a10 	sub.w	$r16,$r16,$r18
1c000560:	001145ef 	sub.w	$r15,$r15,$r17
1c000564:	5800a700 	beq	$r24,$r0,164(0xa4) # 1c000608 <run_group+0x168>
1c000568:	0380c2f2 	ori	$r18,$r23,0x30
1c00056c:	038182f1 	ori	$r17,$r23,0x60
1c000570:	29800250 	st.w	$r16,$r18,0
1c000574:	0381c2f7 	ori	$r23,$r23,0x70
1c000578:	2980022d 	st.w	$r13,$r17,0
1c00057c:	298002ee 	st.w	$r14,$r23,0
1c000580:	00150004 	move	$r4,$r0
1c000584:	58005200 	beq	$r16,$r0,80(0x50) # 1c0005d4 <run_group+0x134>
1c000588:	00153d8c 	or	$r12,$r12,$r15
1c00058c:	58004980 	beq	$r12,$r0,72(0x48) # 1c0005d4 <run_group+0x134>
1c000590:	288000ac 	ld.w	$r12,$r5,0
1c000594:	58004180 	beq	$r12,$r0,64(0x40) # 1c0005d4 <run_group+0x134>
1c000598:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c00059c:	02ab818c 	addi.w	$r12,$r12,-1312(0xae0)
1c0005a0:	2880018c 	ld.w	$r12,$r12,0
1c0005a4:	5c001d80 	bne	$r12,$r0,28(0x1c) # 1c0005c0 <run_group+0x120>
1c0005a8:	288030a4 	ld.w	$r4,$r5,12(0xc)
1c0005ac:	58002880 	beq	$r4,$r0,40(0x28) # 1c0005d4 <run_group+0x134>
1c0005b0:	1477358c 	lu12i.w	$r12,244140(0x3b9ac)
1c0005b4:	03a7fd8c 	ori	$r12,$r12,0x9ff
1c0005b8:	00150004 	move	$r4,$r0
1c0005bc:	6c001990 	bgeu	$r12,$r16,24(0x18) # 1c0005d4 <run_group+0x134>
1c0005c0:	5c008300 	bne	$r24,$r0,128(0x80) # 1c000640 <run_group+0x1a0>
1c0005c4:	15d3ebcc 	lu12i.w	$r12,-90274(0xe9f5e)
1c0005c8:	039c518c 	ori	$r12,$r12,0x714
1c0005cc:	00150004 	move	$r4,$r0
1c0005d0:	580095ac 	beq	$r13,$r12,148(0x94) # 1c000664 <run_group+0x1c4>
1c0005d4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0005d8:	28802077 	ld.w	$r23,$r3,8(0x8)
1c0005dc:	28801078 	ld.w	$r24,$r3,4(0x4)
1c0005e0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0005e4:	4c000020 	jirl	$r0,$r1,0
1c0005e8:	1c00080e 	pcaddu12i	$r14,64(0x40)
1c0005ec:	28a9e1ce 	ld.w	$r14,$r14,-1416(0xa78)
1c0005f0:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c0005f4:	28a8b18c 	ld.w	$r12,$r12,-1492(0xa2c)
1c0005f8:	298001c0 	st.w	$r0,$r14,0
1c0005fc:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c000600:	29800180 	st.w	$r0,$r12,0
1c000604:	53fedbff 	b	-296(0xffffed8) # 1c0004dc <run_group+0x3c>
1c000608:	038042f1 	ori	$r17,$r23,0x10
1c00060c:	29800230 	st.w	$r16,$r17,0
1c000610:	288000a4 	ld.w	$r4,$r5,0
1c000614:	038082f4 	ori	$r20,$r23,0x20
1c000618:	038102f3 	ori	$r19,$r23,0x40
1c00061c:	29800284 	st.w	$r4,$r20,0
1c000620:	2980026d 	st.w	$r13,$r19,0
1c000624:	038142f2 	ori	$r18,$r23,0x50
1c000628:	038202f1 	ori	$r17,$r23,0x80
1c00062c:	2980024e 	st.w	$r14,$r18,0
1c000630:	038242f7 	ori	$r23,$r23,0x90
1c000634:	2980022c 	st.w	$r12,$r17,0
1c000638:	298002ef 	st.w	$r15,$r23,0
1c00063c:	53ff47ff 	b	-188(0xfffff44) # 1c000580 <run_group+0xe0>
1c000640:	1431e5cc 	lu12i.w	$r12,102190(0x18f2e)
1c000644:	038f058c 	ori	$r12,$r12,0x3c1
1c000648:	00150004 	move	$r4,$r0
1c00064c:	5fff89ac 	bne	$r13,$r12,-120(0x3ff88) # 1c0005d4 <run_group+0x134>
1c000650:	15f170e4 	lu12i.w	$r4,-29817(0xf8b87)
1c000654:	0389f084 	ori	$r4,$r4,0x27c
1c000658:	001011ce 	add.w	$r14,$r14,$r4
1c00065c:	024005c4 	sltui	$r4,$r14,1(0x1)
1c000660:	53ff77ff 	b	-140(0xfffff74) # 1c0005d4 <run_group+0x134>
1c000664:	15c050e4 	lu12i.w	$r4,-130425(0xe0287)
1c000668:	03871884 	ori	$r4,$r4,0x1c6
1c00066c:	001011ce 	add.w	$r14,$r14,$r4
1c000670:	024005c4 	sltui	$r4,$r14,1(0x1)
1c000674:	53ff63ff 	b	-160(0xfffff60) # 1c0005d4 <run_group+0x134>
1c000678:	03400000 	andi	$r0,$r0,0x0
1c00067c:	03400000 	andi	$r0,$r0,0x0

1c000680 <call_coremark_main>:
1c000680:	501da000 	b	7584(0x1da0) # 1c002420 <coremark_upstream_main>
1c000684:	03400000 	andi	$r0,$r0,0x0
1c000688:	03400000 	andi	$r0,$r0,0x0
1c00068c:	03400000 	andi	$r0,$r0,0x0

1c000690 <start_time>:
1c000690:	157f5fcd 	lu12i.w	$r13,-263426(0xbfafe)
1c000694:	288001ad 	ld.w	$r13,$r13,0
1c000698:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00069c:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c0006a0:	02a7e18c 	addi.w	$r12,$r12,-1544(0x9f8)
1c0006a4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0006a8:	2980018d 	st.w	$r13,$r12,0
1c0006ac:	57fbd7ff 	bl	-1068(0xffffbd4) # 1c000280 <perf_read_cycles>
1c0006b0:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c0006b4:	02a7218c 	addi.w	$r12,$r12,-1592(0x9c8)
1c0006b8:	2880018c 	ld.w	$r12,$r12,0
1c0006bc:	1c00080d 	pcaddu12i	$r13,64(0x40)
1c0006c0:	02a731ad 	addi.w	$r13,$r13,-1588(0x9cc)
1c0006c4:	298001a4 	st.w	$r4,$r13,0
1c0006c8:	298011a5 	st.w	$r5,$r13,4(0x4)
1c0006cc:	5c001580 	bne	$r12,$r0,20(0x14) # 1c0006e0 <start_time+0x50>
1c0006d0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0006d4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0006d8:	4c000020 	jirl	$r0,$r1,0
1c0006dc:	03400000 	andi	$r0,$r0,0x0
1c0006e0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0006e4:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0006e8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0006ec:	53fad7ff 	b	-1324(0xffffad4) # 1c0001c0 <perf_set_trace>

1c0006f0 <stop_time>:
1c0006f0:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c0006f4:	02a6218c 	addi.w	$r12,$r12,-1656(0x988)
1c0006f8:	2880018c 	ld.w	$r12,$r12,0
1c0006fc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c000700:	29803061 	st.w	$r1,$r3,12(0xc)
1c000704:	5c003d80 	bne	$r12,$r0,60(0x3c) # 1c000740 <stop_time+0x50>
1c000708:	57fb7bff 	bl	-1160(0xffffb78) # 1c000280 <perf_read_cycles>
1c00070c:	157f5fcd 	lu12i.w	$r13,-263426(0xbfafe)
1c000710:	288001ad 	ld.w	$r13,$r13,0
1c000714:	28803061 	ld.w	$r1,$r3,12(0xc)
1c000718:	1c00080e 	pcaddu12i	$r14,64(0x40)
1c00071c:	02a5a1ce 	addi.w	$r14,$r14,-1688(0x968)
1c000720:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c000724:	02a5c18c 	addi.w	$r12,$r12,-1680(0x970)
1c000728:	298001c4 	st.w	$r4,$r14,0
1c00072c:	298011c5 	st.w	$r5,$r14,4(0x4)
1c000730:	2980018d 	st.w	$r13,$r12,0
1c000734:	02804063 	addi.w	$r3,$r3,16(0x10)
1c000738:	4c000020 	jirl	$r0,$r1,0
1c00073c:	03400000 	andi	$r0,$r0,0x0
1c000740:	00150004 	move	$r4,$r0
1c000744:	57fa7fff 	bl	-1412(0xffffa7c) # 1c0001c0 <perf_set_trace>
1c000748:	53ffc3ff 	b	-64(0xfffffc0) # 1c000708 <stop_time+0x18>
1c00074c:	03400000 	andi	$r0,$r0,0x0

1c000750 <get_time>:
1c000750:	1c00080d 	pcaddu12i	$r13,64(0x40)
1c000754:	02a501ad 	addi.w	$r13,$r13,-1728(0x940)
1c000758:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c00075c:	02a4f18c 	addi.w	$r12,$r12,-1732(0x93c)
1c000760:	288001a4 	ld.w	$r4,$r13,0
1c000764:	2880018c 	ld.w	$r12,$r12,0
1c000768:	00113084 	sub.w	$r4,$r4,$r12
1c00076c:	4c000020 	jirl	$r0,$r1,0

1c000770 <time_in_secs>:
1c000770:	140bebcc 	lu12i.w	$r12,24414(0x5f5e)
1c000774:	0384018c 	ori	$r12,$r12,0x100
1c000778:	0015008d 	move	$r13,$r4
1c00077c:	002131a4 	div.wu	$r4,$r13,$r12
1c000780:	5c000980 	bne	$r12,$r0,8(0x8) # 1c000788 <time_in_secs+0x18>
1c000784:	002a0007 	break	0x7
1c000788:	4c000020 	jirl	$r0,$r1,0
1c00078c:	03400000 	andi	$r0,$r0,0x0

1c000790 <portable_init>:
1c000790:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c000794:	02a3618c 	addi.w	$r12,$r12,-1832(0x8d8)
1c000798:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c00079c:	2900008d 	st.b	$r13,$r4,0
1c0007a0:	29800180 	st.w	$r0,$r12,0
1c0007a4:	29801180 	st.w	$r0,$r12,4(0x4)
1c0007a8:	29802180 	st.w	$r0,$r12,8(0x8)
1c0007ac:	29803180 	st.w	$r0,$r12,12(0xc)
1c0007b0:	4c000020 	jirl	$r0,$r1,0
1c0007b4:	03400000 	andi	$r0,$r0,0x0
1c0007b8:	03400000 	andi	$r0,$r0,0x0
1c0007bc:	03400000 	andi	$r0,$r0,0x0

1c0007c0 <portable_fini>:
1c0007c0:	29000080 	st.b	$r0,$r4,0
1c0007c4:	4c000020 	jirl	$r0,$r1,0
1c0007c8:	03400000 	andi	$r0,$r0,0x0
1c0007cc:	03400000 	andi	$r0,$r0,0x0

1c0007d0 <ee_printf>:
1c0007d0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0007d4:	0280506c 	addi.w	$r12,$r3,20(0x14)
1c0007d8:	2980306c 	st.w	$r12,$r3,12(0xc)
1c0007dc:	29805065 	st.w	$r5,$r3,20(0x14)
1c0007e0:	29806066 	st.w	$r6,$r3,24(0x18)
1c0007e4:	29807067 	st.w	$r7,$r3,28(0x1c)
1c0007e8:	29808068 	st.w	$r8,$r3,32(0x20)
1c0007ec:	29809069 	st.w	$r9,$r3,36(0x24)
1c0007f0:	2980a06a 	st.w	$r10,$r3,40(0x28)
1c0007f4:	2980b06b 	st.w	$r11,$r3,44(0x2c)
1c0007f8:	0015008c 	move	$r12,$r4
1c0007fc:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c000800:	029e91ad 	addi.w	$r13,$r13,1956(0x7a4)
1c000804:	0281240e 	addi.w	$r14,$r0,73(0x49)
1c000808:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00080c:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c000810:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c000814:	5c002dee 	bne	$r15,$r14,44(0x2c) # 1c000840 <ee_printf+0x70>
1c000818:	280001ae 	ld.b	$r14,$r13,0
1c00081c:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c000808 <ee_printf+0x38>
1c000820:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c000824:	1c00080c 	pcaddu12i	$r12,64(0x40)
1c000828:	02a1118c 	addi.w	$r12,$r12,-1980(0x844)
1c00082c:	288001ad 	ld.w	$r13,$r13,0
1c000830:	2980018d 	st.w	$r13,$r12,0
1c000834:	00150004 	move	$r4,$r0
1c000838:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00083c:	4c000020 	jirl	$r0,$r1,0
1c000840:	0015008c 	move	$r12,$r4
1c000844:	0281cc0e 	addi.w	$r14,$r0,115(0x73)
1c000848:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c00084c:	029db1ad 	addi.w	$r13,$r13,1900(0x76c)
1c000850:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c000854:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c000858:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c00085c:	5c002dee 	bne	$r15,$r14,44(0x2c) # 1c000888 <ee_printf+0xb8>
1c000860:	280001ae 	ld.b	$r14,$r13,0
1c000864:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c000850 <ee_printf+0x80>
1c000868:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c00086c:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c000870:	029ff18c 	addi.w	$r12,$r12,2044(0x7fc)
1c000874:	00150004 	move	$r4,$r0
1c000878:	288001ad 	ld.w	$r13,$r13,0
1c00087c:	2940118d 	st.h	$r13,$r12,4(0x4)
1c000880:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c000884:	4c000020 	jirl	$r0,$r1,0
1c000888:	0015008c 	move	$r12,$r4
1c00088c:	02816c0e 	addi.w	$r14,$r0,91(0x5b)
1c000890:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c000894:	029cc1ad 	addi.w	$r13,$r13,1840(0x730)
1c000898:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00089c:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c0008a0:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c0008a4:	5c002dee 	bne	$r15,$r14,44(0x2c) # 1c0008d0 <ee_printf+0x100>
1c0008a8:	280001ae 	ld.b	$r14,$r13,0
1c0008ac:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c000898 <ee_printf+0xc8>
1c0008b0:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c0008b4:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c0008b8:	029ed18c 	addi.w	$r12,$r12,1972(0x7b4)
1c0008bc:	00150004 	move	$r4,$r0
1c0008c0:	288011ad 	ld.w	$r13,$r13,4(0x4)
1c0008c4:	2940198d 	st.h	$r13,$r12,6(0x6)
1c0008c8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0008cc:	4c000020 	jirl	$r0,$r1,0
1c0008d0:	0015008c 	move	$r12,$r4
1c0008d4:	02816c0e 	addi.w	$r14,$r0,91(0x5b)
1c0008d8:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c0008dc:	029be1ad 	addi.w	$r13,$r13,1784(0x6f8)
1c0008e0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0008e4:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c0008e8:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c0008ec:	5c0025ee 	bne	$r15,$r14,36(0x24) # 1c000910 <ee_printf+0x140>
1c0008f0:	280001ae 	ld.b	$r14,$r13,0
1c0008f4:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c0008e0 <ee_printf+0x110>
1c0008f8:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c0008fc:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c000900:	029db18c 	addi.w	$r12,$r12,1900(0x76c)
1c000904:	288011ad 	ld.w	$r13,$r13,4(0x4)
1c000908:	2940218d 	st.h	$r13,$r12,8(0x8)
1c00090c:	53ff2bff 	b	-216(0xfffff28) # 1c000834 <ee_printf+0x64>
1c000910:	0015008c 	move	$r12,$r4
1c000914:	02816c0e 	addi.w	$r14,$r0,91(0x5b)
1c000918:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c00091c:	029b21ad 	addi.w	$r13,$r13,1736(0x6c8)
1c000920:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c000924:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c000928:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c00092c:	5c0025ee 	bne	$r15,$r14,36(0x24) # 1c000950 <ee_printf+0x180>
1c000930:	280001ae 	ld.b	$r14,$r13,0
1c000934:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c000920 <ee_printf+0x150>
1c000938:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c00093c:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c000940:	029cb18c 	addi.w	$r12,$r12,1836(0x72c)
1c000944:	288011ad 	ld.w	$r13,$r13,4(0x4)
1c000948:	2940298d 	st.h	$r13,$r12,10(0xa)
1c00094c:	53feebff 	b	-280(0xffffee8) # 1c000834 <ee_printf+0x64>
1c000950:	02810c0d 	addi.w	$r13,$r0,67(0x43)
1c000954:	1c0000cc 	pcaddu12i	$r12,6(0x6)
1c000958:	029a718c 	addi.w	$r12,$r12,1692(0x69c)
1c00095c:	03400000 	andi	$r0,$r0,0x0
1c000960:	02800484 	addi.w	$r4,$r4,1(0x1)
1c000964:	283ffc8e 	ld.b	$r14,$r4,-1(0xfff)
1c000968:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00096c:	5ffec9cd 	bne	$r14,$r13,-312(0x3fec8) # 1c000834 <ee_printf+0x64>
1c000970:	2800018d 	ld.b	$r13,$r12,0
1c000974:	5fffeda0 	bne	$r13,$r0,-20(0x3ffec) # 1c000960 <ee_printf+0x190>
1c000978:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c00097c:	029bc18c 	addi.w	$r12,$r12,1776(0x6f0)
1c000980:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c000984:	2980318d 	st.w	$r13,$r12,12(0xc)
1c000988:	53feafff 	b	-340(0xffffeac) # 1c000834 <ee_printf+0x64>
1c00098c:	03400000 	andi	$r0,$r0,0x0

1c000990 <perf_run_coremark>:
1c000990:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c000994:	2980a077 	st.w	$r23,$r3,40(0x28)
1c000998:	29809078 	st.w	$r24,$r3,36(0x24)
1c00099c:	29808079 	st.w	$r25,$r3,32(0x20)
1c0009a0:	2980707a 	st.w	$r26,$r3,28(0x1c)
1c0009a4:	2980607b 	st.w	$r27,$r3,24(0x18)
1c0009a8:	2980507c 	st.w	$r28,$r3,20(0x14)
1c0009ac:	2980407d 	st.w	$r29,$r3,16(0x10)
1c0009b0:	2980307e 	st.w	$r30,$r3,12(0xc)
1c0009b4:	2980207f 	st.w	$r31,$r3,8(0x8)
1c0009b8:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0009bc:	00150097 	move	$r23,$r4
1c0009c0:	1c0007ed 	pcaddu12i	$r13,63(0x3f)
1c0009c4:	029ae1ad 	addi.w	$r13,$r13,1720(0x6b8)
1c0009c8:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c0009cc:	2899b18c 	ld.w	$r12,$r12,1644(0x66c)
1c0009d0:	00150004 	move	$r4,$r0
1c0009d4:	298001b7 	st.w	$r23,$r13,0
1c0009d8:	29800197 	st.w	$r23,$r12,0
1c0009dc:	57fac7ff 	bl	-1340(0xffffac4) # 1c0004a0 <run_group>
1c0009e0:	00150099 	move	$r25,$r4
1c0009e4:	1c0007ed 	pcaddu12i	$r13,63(0x3f)
1c0009e8:	029a71ad 	addi.w	$r13,$r13,1692(0x69c)
1c0009ec:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c0009f0:	029a718c 	addi.w	$r12,$r12,1692(0x69c)
1c0009f4:	1c0007f0 	pcaddu12i	$r16,63(0x3f)
1c0009f8:	0299d210 	addi.w	$r16,$r16,1652(0x674)
1c0009fc:	1c0007ef 	pcaddu12i	$r15,63(0x3f)
1c000a00:	029a51ef 	addi.w	$r15,$r15,1684(0x694)
1c000a04:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c000a08:	029a41ce 	addi.w	$r14,$r14,1680(0x690)
1c000a0c:	02800404 	addi.w	$r4,$r0,1(0x1)
1c000a10:	28800218 	ld.w	$r24,$r16,0
1c000a14:	288001fa 	ld.w	$r26,$r15,0
1c000a18:	288001dd 	ld.w	$r29,$r14,0
1c000a1c:	288001bc 	ld.w	$r28,$r13,0
1c000a20:	288011bb 	ld.w	$r27,$r13,4(0x4)
1c000a24:	2880019e 	ld.w	$r30,$r12,0
1c000a28:	2880119f 	ld.w	$r31,$r12,4(0x4)
1c000a2c:	57fa77ff 	bl	-1420(0xffffa74) # 1c0004a0 <run_group>
1c000a30:	58005f20 	beq	$r25,$r0,92(0x5c) # 1c000a8c <perf_run_coremark+0xfc>
1c000a34:	58005880 	beq	$r4,$r0,88(0x58) # 1c000a8c <perf_run_coremark+0xfc>
1c000a38:	14dbe6ec 	lu12i.w	$r12,450359(0x6df37)
1c000a3c:	03bd9d8c 	ori	$r12,$r12,0xf67
1c000a40:	68004d98 	bltu	$r12,$r24,76(0x4c) # 1c000a8c <perf_run_coremark+0xfc>
1c000a44:	14a817cd 	lu12i.w	$r13,344254(0x540be)
1c000a48:	039001ac 	ori	$r12,$r13,0x400
1c000a4c:	001c3304 	mul.w	$r4,$r24,$r12
1c000a50:	00117746 	sub.w	$r6,$r26,$r29
1c000a54:	004484cd 	srli.w	$r13,$r6,0x1
1c000a58:	00408705 	slli.w	$r5,$r24,0x1
1c000a5c:	00150007 	move	$r7,$r0
1c000a60:	001d330c 	mulh.wu	$r12,$r24,$r12
1c000a64:	001011a4 	add.w	$r4,$r13,$r4
1c000a68:	001030ac 	add.w	$r12,$r5,$r12
1c000a6c:	0012b485 	sltu	$r5,$r4,$r13
1c000a70:	001030a5 	add.w	$r5,$r5,$r12
1c000a74:	5446bc00 	bl	18108(0x46bc) # 1c005130 <__udivdi3>
1c000a78:	00150099 	move	$r25,$r4
1c000a7c:	5c0010a0 	bne	$r5,$r0,16(0x10) # 1c000a8c <perf_run_coremark+0xfc>
1c000a80:	140bebcc 	lu12i.w	$r12,24414(0x5f5e)
1c000a84:	0383fd9a 	ori	$r26,$r12,0xff
1c000a88:	6c003b44 	bgeu	$r26,$r4,56(0x38) # 1c000ac0 <perf_run_coremark+0x130>
1c000a8c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c000a90:	2880a077 	ld.w	$r23,$r3,40(0x28)
1c000a94:	28809078 	ld.w	$r24,$r3,36(0x24)
1c000a98:	28808079 	ld.w	$r25,$r3,32(0x20)
1c000a9c:	2880707a 	ld.w	$r26,$r3,28(0x1c)
1c000aa0:	2880607b 	ld.w	$r27,$r3,24(0x18)
1c000aa4:	2880507c 	ld.w	$r28,$r3,20(0x14)
1c000aa8:	2880407d 	ld.w	$r29,$r3,16(0x10)
1c000aac:	2880307e 	ld.w	$r30,$r3,12(0xc)
1c000ab0:	2880207f 	ld.w	$r31,$r3,8(0x8)
1c000ab4:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c000ab8:	53f8cbff 	b	-1848(0xffff8c8) # 1c000380 <perf_finish_fail>
1c000abc:	03400000 	andi	$r0,$r0,0x0
1c000ac0:	0384018c 	ori	$r12,$r12,0x100
1c000ac4:	001c3304 	mul.w	$r4,$r24,$r12
1c000ac8:	00117b86 	sub.w	$r6,$r28,$r30
1c000acc:	00129b87 	sltu	$r7,$r28,$r6
1c000ad0:	00117f7b 	sub.w	$r27,$r27,$r31
1c000ad4:	00111f67 	sub.w	$r7,$r27,$r7
1c000ad8:	0040fced 	slli.w	$r13,$r7,0x1f
1c000adc:	004484e5 	srli.w	$r5,$r7,0x1
1c000ae0:	001d3318 	mulh.wu	$r24,$r24,$r12
1c000ae4:	004484cc 	srli.w	$r12,$r6,0x1
1c000ae8:	001531ac 	or	$r12,$r13,$r12
1c000aec:	00101184 	add.w	$r4,$r12,$r4
1c000af0:	0012b08c 	sltu	$r12,$r4,$r12
1c000af4:	001060a5 	add.w	$r5,$r5,$r24
1c000af8:	00101585 	add.w	$r5,$r12,$r5
1c000afc:	54463400 	bl	17972(0x4634) # 1c005130 <__udivdi3>
1c000b00:	00150098 	move	$r24,$r4
1c000b04:	5fff88a0 	bne	$r5,$r0,-120(0x3ff88) # 1c000a8c <perf_run_coremark+0xfc>
1c000b08:	6bff8744 	bltu	$r26,$r4,-124(0x3ff84) # 1c000a8c <perf_run_coremark+0xfc>
1c000b0c:	00150324 	move	$r4,$r25
1c000b10:	57f793ff 	bl	-2160(0xffff790) # 1c0002a0 <perf_decimal_digits>
1c000b14:	00150099 	move	$r25,$r4
1c000b18:	00150304 	move	$r4,$r24
1c000b1c:	57f787ff 	bl	-2172(0xffff784) # 1c0002a0 <perf_decimal_digits>
1c000b20:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c000b24:	28809078 	ld.w	$r24,$r3,36(0x24)
1c000b28:	2880707a 	ld.w	$r26,$r3,28(0x1c)
1c000b2c:	2880607b 	ld.w	$r27,$r3,24(0x18)
1c000b30:	2880507c 	ld.w	$r28,$r3,20(0x14)
1c000b34:	2880407d 	ld.w	$r29,$r3,16(0x10)
1c000b38:	2880307e 	ld.w	$r30,$r3,12(0xc)
1c000b3c:	2880207f 	ld.w	$r31,$r3,8(0x8)
1c000b40:	001502e6 	move	$r6,$r23
1c000b44:	00150085 	move	$r5,$r4
1c000b48:	2880a077 	ld.w	$r23,$r3,40(0x28)
1c000b4c:	00150324 	move	$r4,$r25
1c000b50:	28808079 	ld.w	$r25,$r3,32(0x20)
1c000b54:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c000b58:	53f79bff 	b	-2152(0xffff798) # 1c0002f0 <perf_finish_pass>
1c000b5c:	03400000 	andi	$r0,$r0,0x0

1c000b60 <call_dhry_main>:
1c000b60:	50363000 	b	13872(0x3630) # 1c004190 <dhry_upstream_main>
1c000b64:	03400000 	andi	$r0,$r0,0x0
1c000b68:	03400000 	andi	$r0,$r0,0x0
1c000b6c:	03400000 	andi	$r0,$r0,0x0

1c000b70 <run_dhry_once>:
1c000b70:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c000b74:	2980a077 	st.w	$r23,$r3,40(0x28)
1c000b78:	29809078 	st.w	$r24,$r3,36(0x24)
1c000b7c:	29808079 	st.w	$r25,$r3,32(0x20)
1c000b80:	2980707a 	st.w	$r26,$r3,28(0x1c)
1c000b84:	2980607b 	st.w	$r27,$r3,24(0x18)
1c000b88:	2980507c 	st.w	$r28,$r3,20(0x14)
1c000b8c:	2980407e 	st.w	$r30,$r3,16(0x10)
1c000b90:	2980307f 	st.w	$r31,$r3,12(0xc)
1c000b94:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c000b98:	1c0007ed 	pcaddu12i	$r13,63(0x3f)
1c000b9c:	029621ad 	addi.w	$r13,$r13,1416(0x588)
1c000ba0:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c000ba4:	0294218c 	addi.w	$r12,$r12,1288(0x508)
1c000ba8:	298001a4 	st.w	$r4,$r13,0
1c000bac:	1c0007f9 	pcaddu12i	$r25,63(0x3f)
1c000bb0:	0295b339 	addi.w	$r25,$r25,1388(0x56c)
1c000bb4:	1c0007ed 	pcaddu12i	$r13,63(0x3f)
1c000bb8:	0295a1ad 	addi.w	$r13,$r13,1384(0x568)
1c000bbc:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c000bc0:	0295a1ce 	addi.w	$r14,$r14,1384(0x568)
1c000bc4:	0015001e 	move	$r30,$r0
1c000bc8:	0015001f 	move	$r31,$r0
1c000bcc:	1c0007fb 	pcaddu12i	$r27,63(0x3f)
1c000bd0:	0295237b 	addi.w	$r27,$r27,1352(0x548)
1c000bd4:	1c0007fc 	pcaddu12i	$r28,63(0x3f)
1c000bd8:	0294f39c 	addi.w	$r28,$r28,1340(0x53c)
1c000bdc:	1c0007f7 	pcaddu12i	$r23,63(0x3f)
1c000be0:	0294b2f7 	addi.w	$r23,$r23,1324(0x52c)
1c000be4:	1c0007f8 	pcaddu12i	$r24,63(0x3f)
1c000be8:	02947318 	addi.w	$r24,$r24,1308(0x51c)
1c000bec:	1c000004 	pcaddu12i	$r4,0
1c000bf0:	02bdd084 	addi.w	$r4,$r4,-140(0xf74)
1c000bf4:	298001a5 	st.w	$r5,$r13,0
1c000bf8:	29814180 	st.w	$r0,$r12,80(0x50)
1c000bfc:	29004180 	st.b	$r0,$r12,16(0x10)
1c000c00:	2900c180 	st.b	$r0,$r12,48(0x30)
1c000c04:	001500da 	move	$r26,$r6
1c000c08:	298001c0 	st.w	$r0,$r14,0
1c000c0c:	29800320 	st.w	$r0,$r25,0
1c000c10:	29800360 	st.w	$r0,$r27,0
1c000c14:	29800380 	st.w	$r0,$r28,0
1c000c18:	298002fe 	st.w	$r30,$r23,0
1c000c1c:	298012ff 	st.w	$r31,$r23,4(0x4)
1c000c20:	2980031e 	st.w	$r30,$r24,0
1c000c24:	2980131f 	st.w	$r31,$r24,4(0x4)
1c000c28:	57f5cbff 	bl	-2616(0xffff5c8) # 1c0001f0 <perf_call_bench>
1c000c2c:	2880032d 	ld.w	$r13,$r25,0
1c000c30:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c000c34:	58003dac 	beq	$r13,$r12,60(0x3c) # 1c000c70 <run_dhry_once+0x100>
1c000c38:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c000c3c:	2980035e 	st.w	$r30,$r26,0
1c000c40:	2980135f 	st.w	$r31,$r26,4(0x4)
1c000c44:	2880a077 	ld.w	$r23,$r3,40(0x28)
1c000c48:	28809078 	ld.w	$r24,$r3,36(0x24)
1c000c4c:	28808079 	ld.w	$r25,$r3,32(0x20)
1c000c50:	2880707a 	ld.w	$r26,$r3,28(0x1c)
1c000c54:	2880607b 	ld.w	$r27,$r3,24(0x18)
1c000c58:	2880507c 	ld.w	$r28,$r3,20(0x14)
1c000c5c:	2880407e 	ld.w	$r30,$r3,16(0x10)
1c000c60:	2880307f 	ld.w	$r31,$r3,12(0xc)
1c000c64:	00150004 	move	$r4,$r0
1c000c68:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c000c6c:	4c000020 	jirl	$r0,$r1,0
1c000c70:	2880030d 	ld.w	$r13,$r24,0
1c000c74:	288002ee 	ld.w	$r14,$r23,0
1c000c78:	2880130c 	ld.w	$r12,$r24,4(0x4)
1c000c7c:	288012f0 	ld.w	$r16,$r23,4(0x4)
1c000c80:	001139ae 	sub.w	$r14,$r13,$r14
1c000c84:	28800384 	ld.w	$r4,$r28,0
1c000c88:	2880036f 	ld.w	$r15,$r27,0
1c000c8c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c000c90:	0011418c 	sub.w	$r12,$r12,$r16
1c000c94:	0012b9ad 	sltu	$r13,$r13,$r14
1c000c98:	0011358c 	sub.w	$r12,$r12,$r13
1c000c9c:	2980034e 	st.w	$r14,$r26,0
1c000ca0:	2980134c 	st.w	$r12,$r26,4(0x4)
1c000ca4:	2880a077 	ld.w	$r23,$r3,40(0x28)
1c000ca8:	28809078 	ld.w	$r24,$r3,36(0x24)
1c000cac:	28808079 	ld.w	$r25,$r3,32(0x20)
1c000cb0:	2880707a 	ld.w	$r26,$r3,28(0x1c)
1c000cb4:	2880607b 	ld.w	$r27,$r3,24(0x18)
1c000cb8:	2880507c 	ld.w	$r28,$r3,20(0x14)
1c000cbc:	2880407e 	ld.w	$r30,$r3,16(0x10)
1c000cc0:	2880307f 	ld.w	$r31,$r3,12(0xc)
1c000cc4:	00113c84 	sub.w	$r4,$r4,$r15
1c000cc8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c000ccc:	4c000020 	jirl	$r0,$r1,0

1c000cd0 <strcpy>:
1c000cd0:	0015008c 	move	$r12,$r4
1c000cd4:	028004a5 	addi.w	$r5,$r5,1(0x1)
1c000cd8:	283ffcad 	ld.b	$r13,$r5,-1(0xfff)
1c000cdc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c000ce0:	293ffd8d 	st.b	$r13,$r12,-1(0xfff)
1c000ce4:	5ffff1a0 	bne	$r13,$r0,-16(0x3fff0) # 1c000cd4 <strcpy+0x4>
1c000ce8:	4c000020 	jirl	$r0,$r1,0
1c000cec:	03400000 	andi	$r0,$r0,0x0

1c000cf0 <strcmp>:
1c000cf0:	2800008c 	ld.b	$r12,$r4,0
1c000cf4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c000cf8:	280000ad 	ld.b	$r13,$r5,0
1c000cfc:	5c001d80 	bne	$r12,$r0,28(0x1c) # 1c000d18 <strcmp+0x28>
1c000d00:	50003800 	b	56(0x38) # 1c000d38 <strcmp+0x48>
1c000d04:	02800484 	addi.w	$r4,$r4,1(0x1)
1c000d08:	2800008c 	ld.b	$r12,$r4,0
1c000d0c:	028004a5 	addi.w	$r5,$r5,1(0x1)
1c000d10:	280000ad 	ld.b	$r13,$r5,0
1c000d14:	58002580 	beq	$r12,$r0,36(0x24) # 1c000d38 <strcmp+0x48>
1c000d18:	5bffed8d 	beq	$r12,$r13,-20(0x3ffec) # 1c000d04 <strcmp+0x14>
1c000d1c:	2980306c 	st.w	$r12,$r3,12(0xc)
1c000d20:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c000d24:	2980306d 	st.w	$r13,$r3,12(0xc)
1c000d28:	2a003064 	ld.bu	$r4,$r3,12(0xc)
1c000d2c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c000d30:	00111184 	sub.w	$r4,$r12,$r4
1c000d34:	4c000020 	jirl	$r0,$r1,0
1c000d38:	2980306d 	st.w	$r13,$r3,12(0xc)
1c000d3c:	2a003064 	ld.bu	$r4,$r3,12(0xc)
1c000d40:	0015000c 	move	$r12,$r0
1c000d44:	02804063 	addi.w	$r3,$r3,16(0x10)
1c000d48:	00111184 	sub.w	$r4,$r12,$r4
1c000d4c:	4c000020 	jirl	$r0,$r1,0

1c000d50 <memcpy>:
1c000d50:	580024c0 	beq	$r6,$r0,36(0x24) # 1c000d74 <memcpy+0x24>
1c000d54:	00101886 	add.w	$r6,$r4,$r6
1c000d58:	0015008c 	move	$r12,$r4
1c000d5c:	03400000 	andi	$r0,$r0,0x0
1c000d60:	028004a5 	addi.w	$r5,$r5,1(0x1)
1c000d64:	2a3ffcad 	ld.bu	$r13,$r5,-1(0xfff)
1c000d68:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c000d6c:	293ffd8d 	st.b	$r13,$r12,-1(0xfff)
1c000d70:	5ffff186 	bne	$r12,$r6,-16(0x3fff0) # 1c000d60 <memcpy+0x10>
1c000d74:	4c000020 	jirl	$r0,$r1,0
1c000d78:	03400000 	andi	$r0,$r0,0x0
1c000d7c:	03400000 	andi	$r0,$r0,0x0

1c000d80 <dhry_malloc>:
1c000d80:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c000d84:	028e91ce 	addi.w	$r14,$r14,932(0x3a4)
1c000d88:	288001cd 	ld.w	$r13,$r14,0
1c000d8c:	02801c8c 	addi.w	$r12,$r4,7(0x7)
1c000d90:	02bfe004 	addi.w	$r4,$r0,-8(0xff8)
1c000d94:	0014918c 	and	$r12,$r12,$r4
1c000d98:	0284000f 	addi.w	$r15,$r0,256(0x100)
1c000d9c:	0010358c 	add.w	$r12,$r12,$r13
1c000da0:	680019ec 	bltu	$r15,$r12,24(0x18) # 1c000db8 <dhry_malloc+0x38>
1c000da4:	1c0007e4 	pcaddu12i	$r4,63(0x3f)
1c000da8:	028e1084 	addi.w	$r4,$r4,900(0x384)
1c000dac:	298001cc 	st.w	$r12,$r14,0
1c000db0:	00103484 	add.w	$r4,$r4,$r13
1c000db4:	4c000020 	jirl	$r0,$r1,0
1c000db8:	00150004 	move	$r4,$r0
1c000dbc:	4c000020 	jirl	$r0,$r1,0

1c000dc0 <dhry_scanf>:
1c000dc0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c000dc4:	0280606c 	addi.w	$r12,$r3,24(0x18)
1c000dc8:	29805065 	st.w	$r5,$r3,20(0x14)
1c000dcc:	29806066 	st.w	$r6,$r3,24(0x18)
1c000dd0:	29807067 	st.w	$r7,$r3,28(0x1c)
1c000dd4:	29808068 	st.w	$r8,$r3,32(0x20)
1c000dd8:	29809069 	st.w	$r9,$r3,36(0x24)
1c000ddc:	2980a06a 	st.w	$r10,$r3,40(0x28)
1c000de0:	2980b06b 	st.w	$r11,$r3,44(0x2c)
1c000de4:	2980306c 	st.w	$r12,$r3,12(0xc)
1c000de8:	580014a0 	beq	$r5,$r0,20(0x14) # 1c000dfc <dhry_scanf+0x3c>
1c000dec:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c000df0:	028cd18c 	addi.w	$r12,$r12,820(0x334)
1c000df4:	2880018c 	ld.w	$r12,$r12,0
1c000df8:	298000ac 	st.w	$r12,$r5,0
1c000dfc:	02800404 	addi.w	$r4,$r0,1(0x1)
1c000e00:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c000e04:	4c000020 	jirl	$r0,$r1,0
1c000e08:	03400000 	andi	$r0,$r0,0x0
1c000e0c:	03400000 	andi	$r0,$r0,0x0

1c000e10 <dhry_printf>:
1c000e10:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c000e14:	0280506c 	addi.w	$r12,$r3,20(0x14)
1c000e18:	2980306c 	st.w	$r12,$r3,12(0xc)
1c000e1c:	29805065 	st.w	$r5,$r3,20(0x14)
1c000e20:	29806066 	st.w	$r6,$r3,24(0x18)
1c000e24:	29807067 	st.w	$r7,$r3,28(0x1c)
1c000e28:	29808068 	st.w	$r8,$r3,32(0x20)
1c000e2c:	29809069 	st.w	$r9,$r3,36(0x24)
1c000e30:	2980a06a 	st.w	$r10,$r3,40(0x28)
1c000e34:	2980b06b 	st.w	$r11,$r3,44(0x2c)
1c000e38:	0015008c 	move	$r12,$r4
1c000e3c:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c000e40:	028751ad 	addi.w	$r13,$r13,468(0x1d4)
1c000e44:	0281240e 	addi.w	$r14,$r0,73(0x49)
1c000e48:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c000e4c:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c000e50:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c000e54:	5c003dee 	bne	$r15,$r14,60(0x3c) # 1c000e90 <dhry_printf+0x80>
1c000e58:	280001ae 	ld.b	$r14,$r13,0
1c000e5c:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c000e48 <dhry_printf+0x38>
1c000e60:	2880306e 	ld.w	$r14,$r3,12(0xc)
1c000e64:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c000e68:	0289118c 	addi.w	$r12,$r12,580(0x244)
1c000e6c:	2881418d 	ld.w	$r13,$r12,80(0x50)
1c000e70:	288001ce 	ld.w	$r14,$r14,0
1c000e74:	038005ad 	ori	$r13,$r13,0x1
1c000e78:	2981418d 	st.w	$r13,$r12,80(0x50)
1c000e7c:	2980018e 	st.w	$r14,$r12,0
1c000e80:	00150004 	move	$r4,$r0
1c000e84:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c000e88:	4c000020 	jirl	$r0,$r1,0
1c000e8c:	03400000 	andi	$r0,$r0,0x0
1c000e90:	0015008c 	move	$r12,$r4
1c000e94:	0281240e 	addi.w	$r14,$r0,73(0x49)
1c000e98:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c000e9c:	028611ad 	addi.w	$r13,$r13,388(0x184)
1c000ea0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c000ea4:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c000ea8:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c000eac:	5c0039ee 	bne	$r15,$r14,56(0x38) # 1c000ee4 <dhry_printf+0xd4>
1c000eb0:	280001ae 	ld.b	$r14,$r13,0
1c000eb4:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c000ea0 <dhry_printf+0x90>
1c000eb8:	2880306e 	ld.w	$r14,$r3,12(0xc)
1c000ebc:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c000ec0:	0287b18c 	addi.w	$r12,$r12,492(0x1ec)
1c000ec4:	2881418d 	ld.w	$r13,$r12,80(0x50)
1c000ec8:	288001ce 	ld.w	$r14,$r14,0
1c000ecc:	00150004 	move	$r4,$r0
1c000ed0:	038009ad 	ori	$r13,$r13,0x2
1c000ed4:	2981418d 	st.w	$r13,$r12,80(0x50)
1c000ed8:	2980118e 	st.w	$r14,$r12,4(0x4)
1c000edc:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c000ee0:	4c000020 	jirl	$r0,$r1,0
1c000ee4:	0015008c 	move	$r12,$r4
1c000ee8:	0281240e 	addi.w	$r14,$r0,73(0x49)
1c000eec:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c000ef0:	0284f1ad 	addi.w	$r13,$r13,316(0x13c)
1c000ef4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c000ef8:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c000efc:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c000f00:	5c0039ee 	bne	$r15,$r14,56(0x38) # 1c000f38 <dhry_printf+0x128>
1c000f04:	280001ae 	ld.b	$r14,$r13,0
1c000f08:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c000ef4 <dhry_printf+0xe4>
1c000f0c:	2880306e 	ld.w	$r14,$r3,12(0xc)
1c000f10:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c000f14:	0286618c 	addi.w	$r12,$r12,408(0x198)
1c000f18:	2881418d 	ld.w	$r13,$r12,80(0x50)
1c000f1c:	288001ce 	ld.w	$r14,$r14,0
1c000f20:	00150004 	move	$r4,$r0
1c000f24:	038011ad 	ori	$r13,$r13,0x4
1c000f28:	2981418d 	st.w	$r13,$r12,80(0x50)
1c000f2c:	2980218e 	st.w	$r14,$r12,8(0x8)
1c000f30:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c000f34:	4c000020 	jirl	$r0,$r1,0
1c000f38:	0015008c 	move	$r12,$r4
1c000f3c:	0281140e 	addi.w	$r14,$r0,69(0x45)
1c000f40:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c000f44:	0283d1ad 	addi.w	$r13,$r13,244(0xf4)
1c000f48:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c000f4c:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c000f50:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c000f54:	5c0031ee 	bne	$r15,$r14,48(0x30) # 1c000f84 <dhry_printf+0x174>
1c000f58:	280001ae 	ld.b	$r14,$r13,0
1c000f5c:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c000f48 <dhry_printf+0x138>
1c000f60:	2880306e 	ld.w	$r14,$r3,12(0xc)
1c000f64:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c000f68:	0285118c 	addi.w	$r12,$r12,324(0x144)
1c000f6c:	2881418d 	ld.w	$r13,$r12,80(0x50)
1c000f70:	288001ce 	ld.w	$r14,$r14,0
1c000f74:	038021ad 	ori	$r13,$r13,0x8
1c000f78:	2981418d 	st.w	$r13,$r12,80(0x50)
1c000f7c:	2980318e 	st.w	$r14,$r12,12(0xc)
1c000f80:	53ff03ff 	b	-256(0xfffff00) # 1c000e80 <dhry_printf+0x70>
1c000f84:	0015008c 	move	$r12,$r4
1c000f88:	02814c0e 	addi.w	$r14,$r0,83(0x53)
1c000f8c:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c000f90:	0282d1ad 	addi.w	$r13,$r13,180(0xb4)
1c000f94:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c000f98:	283ffd8f 	ld.b	$r15,$r12,-1(0xfff)
1c000f9c:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c000fa0:	5c0075ee 	bne	$r15,$r14,116(0x74) # 1c001014 <dhry_printf+0x204>
1c000fa4:	280001ae 	ld.b	$r14,$r13,0
1c000fa8:	5fffedc0 	bne	$r14,$r0,-20(0x3ffec) # 1c000f94 <dhry_printf+0x184>
1c000fac:	2880306c 	ld.w	$r12,$r3,12(0xc)
1c000fb0:	1c0007f0 	pcaddu12i	$r16,63(0x3f)
1c000fb4:	0283e210 	addi.w	$r16,$r16,248(0xf8)
1c000fb8:	0280420f 	addi.w	$r15,$r16,16(0x10)
1c000fbc:	2880018d 	ld.w	$r13,$r12,0
1c000fc0:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c000fc4:	2980306c 	st.w	$r12,$r3,12(0xc)
1c000fc8:	280001ac 	ld.b	$r12,$r13,0
1c000fcc:	58003580 	beq	$r12,$r0,52(0x34) # 1c001000 <dhry_printf+0x1f0>
1c000fd0:	2900420c 	st.b	$r12,$r16,16(0x10)
1c000fd4:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c000fd8:	0280460c 	addi.w	$r12,$r16,17(0x11)
1c000fdc:	0280be11 	addi.w	$r17,$r16,47(0x2f)
1c000fe0:	280001ae 	ld.b	$r14,$r13,0
1c000fe4:	0015018f 	move	$r15,$r12
1c000fe8:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c000fec:	580015c0 	beq	$r14,$r0,20(0x14) # 1c001000 <dhry_printf+0x1f0>
1c000ff0:	2900018e 	st.b	$r14,$r12,0
1c000ff4:	028005ec 	addi.w	$r12,$r15,1(0x1)
1c000ff8:	5fffea2c 	bne	$r17,$r12,-24(0x3ffe8) # 1c000fe0 <dhry_printf+0x1d0>
1c000ffc:	0015022f 	move	$r15,$r17
1c001000:	290001e0 	st.b	$r0,$r15,0
1c001004:	2881420c 	ld.w	$r12,$r16,80(0x50)
1c001008:	0380418c 	ori	$r12,$r12,0x10
1c00100c:	2981420c 	st.w	$r12,$r16,80(0x50)
1c001010:	53fe73ff 	b	-400(0xffffe70) # 1c000e80 <dhry_printf+0x70>
1c001014:	02814c0d 	addi.w	$r13,$r0,83(0x53)
1c001018:	1c0000cc 	pcaddu12i	$r12,6(0x6)
1c00101c:	0280d18c 	addi.w	$r12,$r12,52(0x34)
1c001020:	02800484 	addi.w	$r4,$r4,1(0x1)
1c001024:	283ffc8e 	ld.b	$r14,$r4,-1(0xfff)
1c001028:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00102c:	5ffe55cd 	bne	$r14,$r13,-428(0x3fe54) # 1c000e80 <dhry_printf+0x70>
1c001030:	2800018d 	ld.b	$r13,$r12,0
1c001034:	5fffeda0 	bne	$r13,$r0,-20(0x3ffec) # 1c001020 <dhry_printf+0x210>
1c001038:	2880306c 	ld.w	$r12,$r3,12(0xc)
1c00103c:	1c0007f0 	pcaddu12i	$r16,63(0x3f)
1c001040:	0281b210 	addi.w	$r16,$r16,108(0x6c)
1c001044:	0280c20f 	addi.w	$r15,$r16,48(0x30)
1c001048:	2880018d 	ld.w	$r13,$r12,0
1c00104c:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001050:	2980306c 	st.w	$r12,$r3,12(0xc)
1c001054:	280001ac 	ld.b	$r12,$r13,0
1c001058:	58003980 	beq	$r12,$r0,56(0x38) # 1c001090 <dhry_printf+0x280>
1c00105c:	2900c20c 	st.b	$r12,$r16,48(0x30)
1c001060:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c001064:	0280c60c 	addi.w	$r12,$r16,49(0x31)
1c001068:	02813e11 	addi.w	$r17,$r16,79(0x4f)
1c00106c:	03400000 	andi	$r0,$r0,0x0
1c001070:	280001ae 	ld.b	$r14,$r13,0
1c001074:	0015018f 	move	$r15,$r12
1c001078:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c00107c:	580015c0 	beq	$r14,$r0,20(0x14) # 1c001090 <dhry_printf+0x280>
1c001080:	2900018e 	st.b	$r14,$r12,0
1c001084:	028005ec 	addi.w	$r12,$r15,1(0x1)
1c001088:	5fffea2c 	bne	$r17,$r12,-24(0x3ffe8) # 1c001070 <dhry_printf+0x260>
1c00108c:	0015022f 	move	$r15,$r17
1c001090:	290001e0 	st.b	$r0,$r15,0
1c001094:	2881420c 	ld.w	$r12,$r16,80(0x50)
1c001098:	0380818c 	ori	$r12,$r12,0x20
1c00109c:	2981420c 	st.w	$r12,$r16,80(0x50)
1c0010a0:	53fde3ff 	b	-544(0xffffde0) # 1c000e80 <dhry_printf+0x70>
1c0010a4:	03400000 	andi	$r0,$r0,0x0
1c0010a8:	03400000 	andi	$r0,$r0,0x0
1c0010ac:	03400000 	andi	$r0,$r0,0x0

1c0010b0 <dhry_time>:
1c0010b0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0010b4:	29802077 	st.w	$r23,$r3,8(0x8)
1c0010b8:	1c0007f7 	pcaddu12i	$r23,63(0x3f)
1c0010bc:	028182f7 	addi.w	$r23,$r23,96(0x60)
1c0010c0:	288002ec 	ld.w	$r12,$r23,0
1c0010c4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0010c8:	58006980 	beq	$r12,$r0,104(0x68) # 1c001130 <dhry_time+0x80>
1c0010cc:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c0010d0:	0281418c 	addi.w	$r12,$r12,80(0x50)
1c0010d4:	2880018c 	ld.w	$r12,$r12,0
1c0010d8:	5c004d80 	bne	$r12,$r0,76(0x4c) # 1c001124 <dhry_time+0x74>
1c0010dc:	57f1a7ff 	bl	-3676(0xffff1a4) # 1c000280 <perf_read_cycles>
1c0010e0:	157f5fce 	lu12i.w	$r14,-263426(0xbfafe)
1c0010e4:	288001ce 	ld.w	$r14,$r14,0
1c0010e8:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c0010ec:	0280618c 	addi.w	$r12,$r12,24(0x18)
1c0010f0:	1c0007ed 	pcaddu12i	$r13,63(0x3f)
1c0010f4:	028081ad 	addi.w	$r13,$r13,32(0x20)
1c0010f8:	0280080f 	addi.w	$r15,$r0,2(0x2)
1c0010fc:	29800184 	st.w	$r4,$r12,0
1c001100:	29801185 	st.w	$r5,$r12,4(0x4)
1c001104:	298002ef 	st.w	$r15,$r23,0
1c001108:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c00110c:	298001ae 	st.w	$r14,$r13,0
1c001110:	28803061 	ld.w	$r1,$r3,12(0xc)
1c001114:	28802077 	ld.w	$r23,$r3,8(0x8)
1c001118:	00150184 	move	$r4,$r12
1c00111c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c001120:	4c000020 	jirl	$r0,$r1,0
1c001124:	00150004 	move	$r4,$r0
1c001128:	57f09bff 	bl	-3944(0xffff098) # 1c0001c0 <perf_set_trace>
1c00112c:	53ffb3ff 	b	-80(0xfffffb0) # 1c0010dc <dhry_time+0x2c>
1c001130:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c001134:	298002ee 	st.w	$r14,$r23,0
1c001138:	157f5fcd 	lu12i.w	$r13,-263426(0xbfafe)
1c00113c:	288001ad 	ld.w	$r13,$r13,0
1c001140:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c001144:	02bf518c 	addi.w	$r12,$r12,-44(0xfd4)
1c001148:	2980018d 	st.w	$r13,$r12,0
1c00114c:	57f137ff 	bl	-3788(0xffff134) # 1c000280 <perf_read_cycles>
1c001150:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c001154:	02bf318c 	addi.w	$r12,$r12,-52(0xfcc)
1c001158:	2880018c 	ld.w	$r12,$r12,0
1c00115c:	1c0007ed 	pcaddu12i	$r13,63(0x3f)
1c001160:	02beb1ad 	addi.w	$r13,$r13,-84(0xfac)
1c001164:	298001a4 	st.w	$r4,$r13,0
1c001168:	298011a5 	st.w	$r5,$r13,4(0x4)
1c00116c:	5bffa580 	beq	$r12,$r0,-92(0x3ffa4) # 1c001110 <dhry_time+0x60>
1c001170:	02800404 	addi.w	$r4,$r0,1(0x1)
1c001174:	57f04fff 	bl	-4020(0xffff04c) # 1c0001c0 <perf_set_trace>
1c001178:	0015000c 	move	$r12,$r0
1c00117c:	53ff97ff 	b	-108(0xfffff94) # 1c001110 <dhry_time+0x60>

1c001180 <perf_run_dhrystone>:
1c001180:	02bec063 	addi.w	$r3,$r3,-80(0xfb0)
1c001184:	2980e07a 	st.w	$r26,$r3,56(0x38)
1c001188:	29813061 	st.w	$r1,$r3,76(0x4c)
1c00118c:	29812076 	st.w	$r22,$r3,72(0x48)
1c001190:	29811077 	st.w	$r23,$r3,68(0x44)
1c001194:	29810078 	st.w	$r24,$r3,64(0x40)
1c001198:	2980f079 	st.w	$r25,$r3,60(0x3c)
1c00119c:	2980d07b 	st.w	$r27,$r3,52(0x34)
1c0011a0:	2980c07c 	st.w	$r28,$r3,48(0x30)
1c0011a4:	2980b07d 	st.w	$r29,$r3,44(0x2c)
1c0011a8:	2980a07e 	st.w	$r30,$r3,40(0x28)
1c0011ac:	2980907f 	st.w	$r31,$r3,36(0x24)
1c0011b0:	157f5f0c 	lu12i.w	$r12,-263432(0xbfaf8)
1c0011b4:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c0011b8:	2980018d 	st.w	$r13,$r12,0
1c0011bc:	0380c18c 	ori	$r12,$r12,0x30
1c0011c0:	2980018d 	st.w	$r13,$r12,0
1c0011c4:	0015009a 	move	$r26,$r4
1c0011c8:	58082880 	beq	$r4,$r0,2088(0x828) # 1c0019f0 <perf_run_dhrystone+0x870>
1c0011cc:	0015000c 	move	$r12,$r0
1c0011d0:	0015000d 	move	$r13,$r0
1c0011d4:	02806066 	addi.w	$r6,$r3,24(0x18)
1c0011d8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0011dc:	02805004 	addi.w	$r4,$r0,20(0x14)
1c0011e0:	2980606c 	st.w	$r12,$r3,24(0x18)
1c0011e4:	2980706d 	st.w	$r13,$r3,28(0x1c)
1c0011e8:	57f98bff 	bl	-1656(0xffff988) # 1c000b70 <run_dhry_once>
1c0011ec:	28806079 	ld.w	$r25,$r3,24(0x18)
1c0011f0:	28807078 	ld.w	$r24,$r3,28(0x1c)
1c0011f4:	02805017 	addi.w	$r23,$r0,20(0x14)
1c0011f8:	1c0007ed 	pcaddu12i	$r13,63(0x3f)
1c0011fc:	28b961ad 	ld.w	$r13,$r13,-424(0xe58)
1c001200:	288001b1 	ld.w	$r17,$r13,0
1c001204:	0015000c 	move	$r12,$r0
1c001208:	5804b620 	beq	$r17,$r0,1204(0x4b4) # 1c0016bc <perf_run_dhrystone+0x53c>
1c00120c:	1c0007ed 	pcaddu12i	$r13,63(0x3f)
1c001210:	28b8c1ad 	ld.w	$r13,$r13,-464(0xe30)
1c001214:	288001ae 	ld.w	$r14,$r13,0
1c001218:	5804a5c0 	beq	$r14,$r0,1188(0x4a4) # 1c0016bc <perf_run_dhrystone+0x53c>
1c00121c:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c001220:	28b8a18c 	ld.w	$r12,$r12,-472(0xe28)
1c001224:	2880018c 	ld.w	$r12,$r12,0
1c001228:	1502392f 	lu12i.w	$r15,-519735(0x811c9)
1c00122c:	03b715e6 	ori	$r6,$r15,0xdc5
1c001230:	1c0007f2 	pcaddu12i	$r18,63(0x3f)
1c001234:	28b8a252 	ld.w	$r18,$r18,-472(0xe28)
1c001238:	1c0007ef 	pcaddu12i	$r15,63(0x3f)
1c00123c:	28b7e1ef 	ld.w	$r15,$r15,-520(0xdf8)
1c001240:	28808245 	ld.w	$r5,$r18,32(0x20)
1c001244:	1402000d 	lu12i.w	$r13,4096(0x1000)
1c001248:	289971f2 	ld.w	$r18,$r15,1628(0x65c)
1c00124c:	0343fd8f 	andi	$r15,$r12,0xff
1c001250:	03864dad 	ori	$r13,$r13,0x193
1c001254:	001599ef 	xor	$r15,$r15,$r6
1c001258:	001c35ef 	mul.w	$r15,$r15,$r13
1c00125c:	0044a188 	srli.w	$r8,$r12,0x8
1c001260:	0343fd08 	andi	$r8,$r8,0xff
1c001264:	0044c186 	srli.w	$r6,$r12,0x10
1c001268:	0044e18a 	srli.w	$r10,$r12,0x18
1c00126c:	0343fccc 	andi	$r12,$r6,0xff
1c001270:	1c0007f0 	pcaddu12i	$r16,63(0x3f)
1c001274:	28b7b210 	ld.w	$r16,$r16,-532(0xdec)
1c001278:	28800210 	ld.w	$r16,$r16,0
1c00127c:	1c0007eb 	pcaddu12i	$r11,63(0x3f)
1c001280:	28b7416b 	ld.w	$r11,$r11,-560(0xdd0)
1c001284:	2a000176 	ld.bu	$r22,$r11,0
1c001288:	0343fe09 	andi	$r9,$r16,0xff
1c00128c:	0044c206 	srli.w	$r6,$r16,0x10
1c001290:	0343fcc6 	andi	$r6,$r6,0xff
1c001294:	0343fcbf 	andi	$r31,$r5,0xff
1c001298:	0044a0bb 	srli.w	$r27,$r5,0x8
1c00129c:	0343ff7b 	andi	$r27,$r27,0xff
1c0012a0:	0044c0a1 	srli.w	$r1,$r5,0x10
1c0012a4:	0343fc21 	andi	$r1,$r1,0xff
1c0012a8:	0015a1ef 	xor	$r15,$r15,$r8
1c0012ac:	001c35ef 	mul.w	$r15,$r15,$r13
1c0012b0:	0044a208 	srli.w	$r8,$r16,0x8
1c0012b4:	0343fd08 	andi	$r8,$r8,0xff
1c0012b8:	0044e210 	srli.w	$r16,$r16,0x18
1c0012bc:	0044e0a5 	srli.w	$r5,$r5,0x18
1c0012c0:	00115e52 	sub.w	$r18,$r18,$r23
1c0012c4:	0343fe5e 	andi	$r30,$r18,0xff
1c0012c8:	0044a24b 	srli.w	$r11,$r18,0x8
1c0012cc:	0343fd6b 	andi	$r11,$r11,0xff
1c0012d0:	28801227 	ld.w	$r7,$r17,4(0x4)
1c0012d4:	28802234 	ld.w	$r20,$r17,8(0x8)
1c0012d8:	28803233 	ld.w	$r19,$r17,12(0xc)
1c0012dc:	0343fcfd 	andi	$r29,$r7,0xff
1c0012e0:	0015b1ec 	xor	$r12,$r15,$r12
1c0012e4:	001c358c 	mul.w	$r12,$r12,$r13
1c0012e8:	1c0007ef 	pcaddu12i	$r15,63(0x3f)
1c0012ec:	28b581ef 	ld.w	$r15,$r15,-672(0xd60)
1c0012f0:	2a0001ef 	ld.bu	$r15,$r15,0
1c0012f4:	0015a98c 	xor	$r12,$r12,$r10
1c0012f8:	001c358c 	mul.w	$r12,$r12,$r13
1c0012fc:	0044c24a 	srli.w	$r10,$r18,0x10
1c001300:	0343fd4a 	andi	$r10,$r10,0xff
1c001304:	0044e252 	srli.w	$r18,$r18,0x18
1c001308:	0015a58c 	xor	$r12,$r12,$r9
1c00130c:	001c358c 	mul.w	$r12,$r12,$r13
1c001310:	0044a0e9 	srli.w	$r9,$r7,0x8
1c001314:	0343fd29 	andi	$r9,$r9,0xff
1c001318:	0015a18c 	xor	$r12,$r12,$r8
1c00131c:	001c358c 	mul.w	$r12,$r12,$r13
1c001320:	0044c0e8 	srli.w	$r8,$r7,0x10
1c001324:	0343fd08 	andi	$r8,$r8,0xff
1c001328:	29800068 	st.w	$r8,$r3,0
1c00132c:	0044e0e7 	srli.w	$r7,$r7,0x18
1c001330:	29801067 	st.w	$r7,$r3,4(0x4)
1c001334:	0044c288 	srli.w	$r8,$r20,0x10
1c001338:	0343fd08 	andi	$r8,$r8,0xff
1c00133c:	0044a267 	srli.w	$r7,$r19,0x8
1c001340:	0343fce7 	andi	$r7,$r7,0xff
1c001344:	0015998c 	xor	$r12,$r12,$r6
1c001348:	001c358c 	mul.w	$r12,$r12,$r13
1c00134c:	0343fe86 	andi	$r6,$r20,0xff
1c001350:	29802066 	st.w	$r6,$r3,8(0x8)
1c001354:	0044a286 	srli.w	$r6,$r20,0x8
1c001358:	0343fcdc 	andi	$r28,$r6,0xff
1c00135c:	2980307c 	st.w	$r28,$r3,12(0xc)
1c001360:	0044e294 	srli.w	$r20,$r20,0x18
1c001364:	0343fe7c 	andi	$r28,$r19,0xff
1c001368:	0044c266 	srli.w	$r6,$r19,0x10
1c00136c:	0343fcc6 	andi	$r6,$r6,0xff
1c001370:	0044e273 	srli.w	$r19,$r19,0x18
1c001374:	0015c18c 	xor	$r12,$r12,$r16
1c001378:	001c358c 	mul.w	$r12,$r12,$r13
1c00137c:	02804230 	addi.w	$r16,$r17,16(0x10)
1c001380:	0015bd8c 	xor	$r12,$r12,$r15
1c001384:	001c358c 	mul.w	$r12,$r12,$r13
1c001388:	2800422f 	ld.b	$r15,$r17,16(0x10)
1c00138c:	0015d98c 	xor	$r12,$r12,$r22
1c001390:	001c358c 	mul.w	$r12,$r12,$r13
1c001394:	0015fd8c 	xor	$r12,$r12,$r31
1c001398:	001c358c 	mul.w	$r12,$r12,$r13
1c00139c:	0015ed8c 	xor	$r12,$r12,$r27
1c0013a0:	001c358c 	mul.w	$r12,$r12,$r13
1c0013a4:	0015858c 	xor	$r12,$r12,$r1
1c0013a8:	001c358c 	mul.w	$r12,$r12,$r13
1c0013ac:	0015958c 	xor	$r12,$r12,$r5
1c0013b0:	001c358c 	mul.w	$r12,$r12,$r13
1c0013b4:	28800065 	ld.w	$r5,$r3,0
1c0013b8:	0015f98c 	xor	$r12,$r12,$r30
1c0013bc:	001c358c 	mul.w	$r12,$r12,$r13
1c0013c0:	0015ad8c 	xor	$r12,$r12,$r11
1c0013c4:	001c358c 	mul.w	$r12,$r12,$r13
1c0013c8:	0015a98c 	xor	$r12,$r12,$r10
1c0013cc:	001c358c 	mul.w	$r12,$r12,$r13
1c0013d0:	0015c98c 	xor	$r12,$r12,$r18
1c0013d4:	001c358c 	mul.w	$r12,$r12,$r13
1c0013d8:	28801072 	ld.w	$r18,$r3,4(0x4)
1c0013dc:	0015f58c 	xor	$r12,$r12,$r29
1c0013e0:	001c358c 	mul.w	$r12,$r12,$r13
1c0013e4:	0015a58c 	xor	$r12,$r12,$r9
1c0013e8:	001c358c 	mul.w	$r12,$r12,$r13
1c0013ec:	0015958c 	xor	$r12,$r12,$r5
1c0013f0:	001c358c 	mul.w	$r12,$r12,$r13
1c0013f4:	0015c98c 	xor	$r12,$r12,$r18
1c0013f8:	001c358c 	mul.w	$r12,$r12,$r13
1c0013fc:	28802072 	ld.w	$r18,$r3,8(0x8)
1c001400:	0015c98c 	xor	$r12,$r12,$r18
1c001404:	001c358c 	mul.w	$r12,$r12,$r13
1c001408:	28803072 	ld.w	$r18,$r3,12(0xc)
1c00140c:	0015c98c 	xor	$r12,$r12,$r18
1c001410:	001c358c 	mul.w	$r12,$r12,$r13
1c001414:	0015a188 	xor	$r8,$r12,$r8
1c001418:	001c3508 	mul.w	$r8,$r8,$r13
1c00141c:	0015d114 	xor	$r20,$r8,$r20
1c001420:	001c3694 	mul.w	$r20,$r20,$r13
1c001424:	0015f29c 	xor	$r28,$r20,$r28
1c001428:	001c379c 	mul.w	$r28,$r28,$r13
1c00142c:	00159f87 	xor	$r7,$r28,$r7
1c001430:	001c34e7 	mul.w	$r7,$r7,$r13
1c001434:	001598e6 	xor	$r6,$r7,$r6
1c001438:	001c34c6 	mul.w	$r6,$r6,$r13
1c00143c:	0015ccd3 	xor	$r19,$r6,$r19
1c001440:	001c3673 	mul.w	$r19,$r19,$r13
1c001444:	580021e0 	beq	$r15,$r0,32(0x20) # 1c001464 <perf_run_dhrystone+0x2e4>
1c001448:	2980006f 	st.w	$r15,$r3,0
1c00144c:	2a00006c 	ld.bu	$r12,$r3,0
1c001450:	02800610 	addi.w	$r16,$r16,1(0x1)
1c001454:	2800020f 	ld.b	$r15,$r16,0
1c001458:	0015cd93 	xor	$r19,$r12,$r19
1c00145c:	001c3673 	mul.w	$r19,$r19,$r13
1c001460:	5fffe9e0 	bne	$r15,$r0,-24(0x3ffe8) # 1c001448 <perf_run_dhrystone+0x2c8>
1c001464:	14020010 	lu12i.w	$r16,4096(0x1000)
1c001468:	03864e10 	ori	$r16,$r16,0x193
1c00146c:	288011d4 	ld.w	$r20,$r14,4(0x4)
1c001470:	288021c7 	ld.w	$r7,$r14,8(0x8)
1c001474:	288031d2 	ld.w	$r18,$r14,12(0xc)
1c001478:	280041cd 	ld.b	$r13,$r14,16(0x10)
1c00147c:	0044a28c 	srli.w	$r12,$r20,0x8
1c001480:	0343fe9c 	andi	$r28,$r20,0xff
1c001484:	0343fd9b 	andi	$r27,$r12,0xff
1c001488:	0044a0ec 	srli.w	$r12,$r7,0x8
1c00148c:	0343fd89 	andi	$r9,$r12,0xff
1c001490:	0044c281 	srli.w	$r1,$r20,0x10
1c001494:	0343fc21 	andi	$r1,$r1,0xff
1c001498:	0044e28a 	srli.w	$r10,$r20,0x18
1c00149c:	0343fceb 	andi	$r11,$r7,0xff
1c0014a0:	0044c0ef 	srli.w	$r15,$r7,0x10
1c0014a4:	0343fde8 	andi	$r8,$r15,0xff
1c0014a8:	001c4273 	mul.w	$r19,$r19,$r16
1c0014ac:	0044a24f 	srli.w	$r15,$r18,0x8
1c0014b0:	0343fde5 	andi	$r5,$r15,0xff
1c0014b4:	0044c24f 	srli.w	$r15,$r18,0x10
1c0014b8:	0343fdf4 	andi	$r20,$r15,0xff
1c0014bc:	0044e0e7 	srli.w	$r7,$r7,0x18
1c0014c0:	0343fe46 	andi	$r6,$r18,0xff
1c0014c4:	0044e252 	srli.w	$r18,$r18,0x18
1c0014c8:	028041ce 	addi.w	$r14,$r14,16(0x10)
1c0014cc:	0015f26c 	xor	$r12,$r19,$r28
1c0014d0:	001c418c 	mul.w	$r12,$r12,$r16
1c0014d4:	0015ed8c 	xor	$r12,$r12,$r27
1c0014d8:	001c418c 	mul.w	$r12,$r12,$r16
1c0014dc:	0015858c 	xor	$r12,$r12,$r1
1c0014e0:	001c418c 	mul.w	$r12,$r12,$r16
1c0014e4:	0015a98c 	xor	$r12,$r12,$r10
1c0014e8:	001c418c 	mul.w	$r12,$r12,$r16
1c0014ec:	0015ad8c 	xor	$r12,$r12,$r11
1c0014f0:	001c418c 	mul.w	$r12,$r12,$r16
1c0014f4:	0015a58c 	xor	$r12,$r12,$r9
1c0014f8:	001c418c 	mul.w	$r12,$r12,$r16
1c0014fc:	0015a18f 	xor	$r15,$r12,$r8
1c001500:	001c41ef 	mul.w	$r15,$r15,$r16
1c001504:	00159def 	xor	$r15,$r15,$r7
1c001508:	001c41ef 	mul.w	$r15,$r15,$r16
1c00150c:	001599ef 	xor	$r15,$r15,$r6
1c001510:	001c41ef 	mul.w	$r15,$r15,$r16
1c001514:	001595ef 	xor	$r15,$r15,$r5
1c001518:	001c41ef 	mul.w	$r15,$r15,$r16
1c00151c:	0015d1ef 	xor	$r15,$r15,$r20
1c001520:	001c41ef 	mul.w	$r15,$r15,$r16
1c001524:	0015c9ef 	xor	$r15,$r15,$r18
1c001528:	001c41ef 	mul.w	$r15,$r15,$r16
1c00152c:	580021a0 	beq	$r13,$r0,32(0x20) # 1c00154c <perf_run_dhrystone+0x3cc>
1c001530:	2980006d 	st.w	$r13,$r3,0
1c001534:	2a00006c 	ld.bu	$r12,$r3,0
1c001538:	028005ce 	addi.w	$r14,$r14,1(0x1)
1c00153c:	280001cd 	ld.b	$r13,$r14,0
1c001540:	0015bd8f 	xor	$r15,$r12,$r15
1c001544:	001c41ef 	mul.w	$r15,$r15,$r16
1c001548:	5fffe9a0 	bne	$r13,$r0,-24(0x3ffe8) # 1c001530 <perf_run_dhrystone+0x3b0>
1c00154c:	14020010 	lu12i.w	$r16,4096(0x1000)
1c001550:	03864e10 	ori	$r16,$r16,0x193
1c001554:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c001558:	02ad51ce 	addi.w	$r14,$r14,-1196(0xb54)
1c00155c:	288001dd 	ld.w	$r29,$r14,0
1c001560:	288011cb 	ld.w	$r11,$r14,4(0x4)
1c001564:	288021c6 	ld.w	$r6,$r14,8(0x8)
1c001568:	288031d2 	ld.w	$r18,$r14,12(0xc)
1c00156c:	0343ffa7 	andi	$r7,$r29,0xff
1c001570:	0044a3b6 	srli.w	$r22,$r29,0x8
1c001574:	0343fed6 	andi	$r22,$r22,0xff
1c001578:	0044c3bf 	srli.w	$r31,$r29,0x10
1c00157c:	0343ffff 	andi	$r31,$r31,0xff
1c001580:	0044e3bd 	srli.w	$r29,$r29,0x18
1c001584:	0044a16d 	srli.w	$r13,$r11,0x8
1c001588:	0343fdbb 	andi	$r27,$r13,0xff
1c00158c:	0044c16d 	srli.w	$r13,$r11,0x10
1c001590:	0343fd7c 	andi	$r28,$r11,0xff
1c001594:	001c41fe 	mul.w	$r30,$r15,$r16
1c001598:	0343fda1 	andi	$r1,$r13,0xff
1c00159c:	0044a0cd 	srli.w	$r13,$r6,0x8
1c0015a0:	0343fda9 	andi	$r9,$r13,0xff
1c0015a4:	0044e16b 	srli.w	$r11,$r11,0x18
1c0015a8:	0343fcca 	andi	$r10,$r6,0xff
1c0015ac:	0044c0cc 	srli.w	$r12,$r6,0x10
1c0015b0:	0343fd88 	andi	$r8,$r12,0xff
1c0015b4:	0044a24c 	srli.w	$r12,$r18,0x8
1c0015b8:	0343fd94 	andi	$r20,$r12,0xff
1c0015bc:	0044c24c 	srli.w	$r12,$r18,0x10
1c0015c0:	0343fd93 	andi	$r19,$r12,0xff
1c0015c4:	0044e0c6 	srli.w	$r6,$r6,0x18
1c0015c8:	0343fe45 	andi	$r5,$r18,0xff
1c0015cc:	280041cf 	ld.b	$r15,$r14,16(0x10)
1c0015d0:	0044e252 	srli.w	$r18,$r18,0x18
1c0015d4:	00159fc7 	xor	$r7,$r30,$r7
1c0015d8:	001c40e7 	mul.w	$r7,$r7,$r16
1c0015dc:	0015d8e7 	xor	$r7,$r7,$r22
1c0015e0:	001c40e7 	mul.w	$r7,$r7,$r16
1c0015e4:	0015fce7 	xor	$r7,$r7,$r31
1c0015e8:	001c40e7 	mul.w	$r7,$r7,$r16
1c0015ec:	0015f4e7 	xor	$r7,$r7,$r29
1c0015f0:	001c40e7 	mul.w	$r7,$r7,$r16
1c0015f4:	0015f0ed 	xor	$r13,$r7,$r28
1c0015f8:	001c41ad 	mul.w	$r13,$r13,$r16
1c0015fc:	0015edad 	xor	$r13,$r13,$r27
1c001600:	001c41ad 	mul.w	$r13,$r13,$r16
1c001604:	001585ad 	xor	$r13,$r13,$r1
1c001608:	001c41ad 	mul.w	$r13,$r13,$r16
1c00160c:	0015adad 	xor	$r13,$r13,$r11
1c001610:	001c41ad 	mul.w	$r13,$r13,$r16
1c001614:	0015a9ad 	xor	$r13,$r13,$r10
1c001618:	001c41ad 	mul.w	$r13,$r13,$r16
1c00161c:	0015a5ad 	xor	$r13,$r13,$r9
1c001620:	001c41ad 	mul.w	$r13,$r13,$r16
1c001624:	0015a1ac 	xor	$r12,$r13,$r8
1c001628:	001c418c 	mul.w	$r12,$r12,$r16
1c00162c:	0015998c 	xor	$r12,$r12,$r6
1c001630:	001c418c 	mul.w	$r12,$r12,$r16
1c001634:	0015958c 	xor	$r12,$r12,$r5
1c001638:	001c418c 	mul.w	$r12,$r12,$r16
1c00163c:	0015d18c 	xor	$r12,$r12,$r20
1c001640:	001c418c 	mul.w	$r12,$r12,$r16
1c001644:	0015cd8c 	xor	$r12,$r12,$r19
1c001648:	001c418c 	mul.w	$r12,$r12,$r16
1c00164c:	0015c98c 	xor	$r12,$r12,$r18
1c001650:	001c418c 	mul.w	$r12,$r12,$r16
1c001654:	580029e0 	beq	$r15,$r0,40(0x28) # 1c00167c <perf_run_dhrystone+0x4fc>
1c001658:	028041d2 	addi.w	$r18,$r14,16(0x10)
1c00165c:	03400000 	andi	$r0,$r0,0x0
1c001660:	2980006f 	st.w	$r15,$r3,0
1c001664:	2a00006d 	ld.bu	$r13,$r3,0
1c001668:	02800652 	addi.w	$r18,$r18,1(0x1)
1c00166c:	2800024f 	ld.b	$r15,$r18,0
1c001670:	0015b1ac 	xor	$r12,$r13,$r12
1c001674:	001c418c 	mul.w	$r12,$r12,$r16
1c001678:	5fffe9e0 	bne	$r15,$r0,-24(0x3ffe8) # 1c001660 <perf_run_dhrystone+0x4e0>
1c00167c:	2800c1cf 	ld.b	$r15,$r14,48(0x30)
1c001680:	14020010 	lu12i.w	$r16,4096(0x1000)
1c001684:	03864e10 	ori	$r16,$r16,0x193
1c001688:	001c418c 	mul.w	$r12,$r12,$r16
1c00168c:	580025e0 	beq	$r15,$r0,36(0x24) # 1c0016b0 <perf_run_dhrystone+0x530>
1c001690:	0280c1ce 	addi.w	$r14,$r14,48(0x30)
1c001694:	2980006f 	st.w	$r15,$r3,0
1c001698:	2a00006d 	ld.bu	$r13,$r3,0
1c00169c:	028005ce 	addi.w	$r14,$r14,1(0x1)
1c0016a0:	280001cf 	ld.b	$r15,$r14,0
1c0016a4:	0015b1ac 	xor	$r12,$r13,$r12
1c0016a8:	001c418c 	mul.w	$r12,$r12,$r16
1c0016ac:	5fffe9e0 	bne	$r15,$r0,-24(0x3ffe8) # 1c001694 <perf_run_dhrystone+0x514>
1c0016b0:	1402000d 	lu12i.w	$r13,4096(0x1000)
1c0016b4:	03864dad 	ori	$r13,$r13,0x193
1c0016b8:	001c358c 	mul.w	$r12,$r12,$r13
1c0016bc:	157f5f0d 	lu12i.w	$r13,-263432(0xbfaf8)
1c0016c0:	038041b2 	ori	$r18,$r13,0x10
1c0016c4:	29800244 	st.w	$r4,$r18,0
1c0016c8:	038081b0 	ori	$r16,$r13,0x20
1c0016cc:	29800217 	st.w	$r23,$r16,0
1c0016d0:	038101af 	ori	$r15,$r13,0x40
1c0016d4:	038201ae 	ori	$r14,$r13,0x80
1c0016d8:	298001ec 	st.w	$r12,$r15,0
1c0016dc:	038241ad 	ori	$r13,$r13,0x90
1c0016e0:	298001d9 	st.w	$r25,$r14,0
1c0016e4:	298001b8 	st.w	$r24,$r13,0
1c0016e8:	5802d080 	beq	$r4,$r0,720(0x2d0) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0016ec:	0015632c 	or	$r12,$r25,$r24
1c0016f0:	5802c980 	beq	$r12,$r0,712(0x2c8) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0016f4:	5802c620 	beq	$r17,$r0,708(0x2c4) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0016f8:	1c0007ec 	pcaddu12i	$r12,63(0x3f)
1c0016fc:	28a5118c 	ld.w	$r12,$r12,-1724(0x944)
1c001700:	2880018c 	ld.w	$r12,$r12,0
1c001704:	5802b580 	beq	$r12,$r0,692(0x2b4) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001708:	2880022e 	ld.w	$r14,$r17,0
1c00170c:	2880018d 	ld.w	$r13,$r12,0
1c001710:	5c02a9cd 	bne	$r14,$r13,680(0x2a8) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001714:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c001718:	28a4c1ce 	ld.w	$r14,$r14,-1744(0x930)
1c00171c:	288001ce 	ld.w	$r14,$r14,0
1c001720:	0280140d 	addi.w	$r13,$r0,5(0x5)
1c001724:	5c0295cd 	bne	$r14,$r13,660(0x294) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001728:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c00172c:	28a4d1ce 	ld.w	$r14,$r14,-1740(0x934)
1c001730:	288001ce 	ld.w	$r14,$r14,0
1c001734:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c001738:	5c0281cd 	bne	$r14,$r13,640(0x280) # 1c0019b8 <perf_run_dhrystone+0x838>
1c00173c:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c001740:	28a431ce 	ld.w	$r14,$r14,-1780(0x90c)
1c001744:	280001ce 	ld.b	$r14,$r14,0
1c001748:	0281040d 	addi.w	$r13,$r0,65(0x41)
1c00174c:	5c026dcd 	bne	$r14,$r13,620(0x26c) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001750:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c001754:	28a3f1ce 	ld.w	$r14,$r14,-1796(0x8fc)
1c001758:	280001ce 	ld.b	$r14,$r14,0
1c00175c:	0281080d 	addi.w	$r13,$r0,66(0x42)
1c001760:	5c0259cd 	bne	$r14,$r13,600(0x258) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001764:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c001768:	28a3d1ce 	ld.w	$r14,$r14,-1804(0x8f4)
1c00176c:	288081ce 	ld.w	$r14,$r14,32(0x20)
1c001770:	02801c0d 	addi.w	$r13,$r0,7(0x7)
1c001774:	5c0245cd 	bne	$r14,$r13,580(0x244) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001778:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c00177c:	28a2e1ce 	ld.w	$r14,$r14,-1864(0x8b8)
1c001780:	289971ce 	ld.w	$r14,$r14,1628(0x65c)
1c001784:	02802aed 	addi.w	$r13,$r23,10(0xa)
1c001788:	5c0231cd 	bne	$r14,$r13,560(0x230) # 1c0019b8 <perf_run_dhrystone+0x838>
1c00178c:	2880122d 	ld.w	$r13,$r17,4(0x4)
1c001790:	5c0229a0 	bne	$r13,$r0,552(0x228) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001794:	2880222e 	ld.w	$r14,$r17,8(0x8)
1c001798:	0280080d 	addi.w	$r13,$r0,2(0x2)
1c00179c:	5c021dcd 	bne	$r14,$r13,540(0x21c) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0017a0:	2880322e 	ld.w	$r14,$r17,12(0xc)
1c0017a4:	0280440d 	addi.w	$r13,$r0,17(0x11)
1c0017a8:	5c0211cd 	bne	$r14,$r13,528(0x210) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0017ac:	2800422e 	ld.b	$r14,$r17,16(0x10)
1c0017b0:	0281100d 	addi.w	$r13,$r0,68(0x44)
1c0017b4:	02804231 	addi.w	$r17,$r17,16(0x10)
1c0017b8:	5c0201cd 	bne	$r14,$r13,512(0x200) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0017bc:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c0017c0:	02a271ad 	addi.w	$r13,$r13,-1892(0x89c)
1c0017c4:	50000800 	b	8(0x8) # 1c0017cc <perf_run_dhrystone+0x64c>
1c0017c8:	5c01f1ee 	bne	$r15,$r14,496(0x1f0) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0017cc:	02800631 	addi.w	$r17,$r17,1(0x1)
1c0017d0:	2800022f 	ld.b	$r15,$r17,0
1c0017d4:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c0017d8:	280001ae 	ld.b	$r14,$r13,0
1c0017dc:	5fffede0 	bne	$r15,$r0,-20(0x3ffec) # 1c0017c8 <perf_run_dhrystone+0x648>
1c0017e0:	5c01d9c0 	bne	$r14,$r0,472(0x1d8) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0017e4:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c0017e8:	5c01d1a0 	bne	$r13,$r0,464(0x1d0) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0017ec:	2880218e 	ld.w	$r14,$r12,8(0x8)
1c0017f0:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c0017f4:	5c01c5cd 	bne	$r14,$r13,452(0x1c4) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0017f8:	2880318e 	ld.w	$r14,$r12,12(0xc)
1c0017fc:	0280480d 	addi.w	$r13,$r0,18(0x12)
1c001800:	5c01b9cd 	bne	$r14,$r13,440(0x1b8) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001804:	0280418c 	addi.w	$r12,$r12,16(0x10)
1c001808:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c00180c:	02a141ad 	addi.w	$r13,$r13,-1968(0x850)
1c001810:	50000800 	b	8(0x8) # 1c001818 <perf_run_dhrystone+0x698>
1c001814:	5c01a5ee 	bne	$r15,$r14,420(0x1a4) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001818:	2800018f 	ld.b	$r15,$r12,0
1c00181c:	280001ae 	ld.b	$r14,$r13,0
1c001820:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001824:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c001828:	5fffede0 	bne	$r15,$r0,-20(0x3ffec) # 1c001814 <perf_run_dhrystone+0x694>
1c00182c:	5c018dc0 	bne	$r14,$r0,396(0x18c) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001830:	1c0007ee 	pcaddu12i	$r14,63(0x3f)
1c001834:	02a1e1ce 	addi.w	$r14,$r14,-1928(0x878)
1c001838:	288141cd 	ld.w	$r13,$r14,80(0x50)
1c00183c:	0280fc0c 	addi.w	$r12,$r0,63(0x3f)
1c001840:	5c0179ac 	bne	$r13,$r12,376(0x178) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001844:	288001cd 	ld.w	$r13,$r14,0
1c001848:	0280140c 	addi.w	$r12,$r0,5(0x5)
1c00184c:	5c016dac 	bne	$r13,$r12,364(0x16c) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001850:	288011cd 	ld.w	$r13,$r14,4(0x4)
1c001854:	0280340c 	addi.w	$r12,$r0,13(0xd)
1c001858:	5c0161ac 	bne	$r13,$r12,352(0x160) # 1c0019b8 <perf_run_dhrystone+0x838>
1c00185c:	288021cd 	ld.w	$r13,$r14,8(0x8)
1c001860:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c001864:	5c0155ac 	bne	$r13,$r12,340(0x154) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001868:	288031cd 	ld.w	$r13,$r14,12(0xc)
1c00186c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001870:	5c0149ac 	bne	$r13,$r12,328(0x148) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001874:	1c0000cd 	pcaddu12i	$r13,6(0x6)
1c001878:	02a011ad 	addi.w	$r13,$r13,-2044(0x804)
1c00187c:	028041cc 	addi.w	$r12,$r14,16(0x10)
1c001880:	50000800 	b	8(0x8) # 1c001888 <perf_run_dhrystone+0x708>
1c001884:	5c01360f 	bne	$r16,$r15,308(0x134) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001888:	28000190 	ld.b	$r16,$r12,0
1c00188c:	280001af 	ld.b	$r15,$r13,0
1c001890:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001894:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c001898:	5fffee00 	bne	$r16,$r0,-20(0x3ffec) # 1c001884 <perf_run_dhrystone+0x704>
1c00189c:	5c011de0 	bne	$r15,$r0,284(0x11c) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0018a0:	1c0000ac 	pcaddu12i	$r12,5(0x5)
1c0018a4:	029fe18c 	addi.w	$r12,$r12,2040(0x7f8)
1c0018a8:	0280c1ce 	addi.w	$r14,$r14,48(0x30)
1c0018ac:	50000800 	b	8(0x8) # 1c0018b4 <perf_run_dhrystone+0x734>
1c0018b0:	5c0109ed 	bne	$r15,$r13,264(0x108) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0018b4:	280001cf 	ld.b	$r15,$r14,0
1c0018b8:	2800018d 	ld.b	$r13,$r12,0
1c0018bc:	028005ce 	addi.w	$r14,$r14,1(0x1)
1c0018c0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0018c4:	5fffede0 	bne	$r15,$r0,-20(0x3ffec) # 1c0018b0 <perf_run_dhrystone+0x730>
1c0018c8:	5c00f1a0 	bne	$r13,$r0,240(0xf0) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0018cc:	5c001340 	bne	$r26,$r0,16(0x10) # 1c0018dc <perf_run_dhrystone+0x75c>
1c0018d0:	1477358c 	lu12i.w	$r12,244140(0x3b9ac)
1c0018d4:	03a7fd8c 	ori	$r12,$r12,0x9ff
1c0018d8:	6c00e184 	bgeu	$r12,$r4,224(0xe0) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0018dc:	14004a8c 	lu12i.w	$r12,596(0x254)
1c0018e0:	03b3258c 	ori	$r12,$r12,0xcc9
1c0018e4:	6800d598 	bltu	$r12,$r24,212(0xd4) # 1c0019b8 <perf_run_dhrystone+0x838>
1c0018e8:	5800c70c 	beq	$r24,$r12,196(0xc4) # 1c0019ac <perf_run_dhrystone+0x82c>
1c0018ec:	14a817cc 	lu12i.w	$r12,344254(0x540be)
1c0018f0:	0390018c 	ori	$r12,$r12,0x400
1c0018f4:	0044848e 	srli.w	$r14,$r4,0x1
1c0018f8:	00150086 	move	$r6,$r4
1c0018fc:	001c32e4 	mul.w	$r4,$r23,$r12
1c001900:	004086ed 	slli.w	$r13,$r23,0x1
1c001904:	00150007 	move	$r7,$r0
1c001908:	001d32ec 	mulh.wu	$r12,$r23,$r12
1c00190c:	001011c4 	add.w	$r4,$r14,$r4
1c001910:	0012b88e 	sltu	$r14,$r4,$r14
1c001914:	001031ac 	add.w	$r12,$r13,$r12
1c001918:	001031c5 	add.w	$r5,$r14,$r12
1c00191c:	54381400 	bl	14356(0x3814) # 1c005130 <__udivdi3>
1c001920:	0015009b 	move	$r27,$r4
1c001924:	5c0094a0 	bne	$r5,$r0,148(0x94) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001928:	140bebcc 	lu12i.w	$r12,24414(0x5f5e)
1c00192c:	0383fd9c 	ori	$r28,$r12,0xff
1c001930:	68008b84 	bltu	$r28,$r4,136(0x88) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001934:	029b740d 	addi.w	$r13,$r0,1757(0x6dd)
1c001938:	001d372e 	mulh.wu	$r14,$r25,$r13
1c00193c:	0384018c 	ori	$r12,$r12,0x100
1c001940:	001c3707 	mul.w	$r7,$r24,$r13
1c001944:	001c3726 	mul.w	$r6,$r25,$r13
1c001948:	001038e7 	add.w	$r7,$r7,$r14
1c00194c:	0040fcef 	slli.w	$r15,$r7,0x1f
1c001950:	004484ee 	srli.w	$r14,$r7,0x1
1c001954:	001c32e4 	mul.w	$r4,$r23,$r12
1c001958:	004484cd 	srli.w	$r13,$r6,0x1
1c00195c:	001535ed 	or	$r13,$r15,$r13
1c001960:	001d32ec 	mulh.wu	$r12,$r23,$r12
1c001964:	001011a4 	add.w	$r4,$r13,$r4
1c001968:	0012b48d 	sltu	$r13,$r4,$r13
1c00196c:	001031cc 	add.w	$r12,$r14,$r12
1c001970:	001031a5 	add.w	$r5,$r13,$r12
1c001974:	5437bc00 	bl	14268(0x37bc) # 1c005130 <__udivdi3>
1c001978:	00150097 	move	$r23,$r4
1c00197c:	5c003ca0 	bne	$r5,$r0,60(0x3c) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001980:	68003b84 	bltu	$r28,$r4,56(0x38) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001984:	00150364 	move	$r4,$r27
1c001988:	57e91bff 	bl	-5864(0xfffe918) # 1c0002a0 <perf_decimal_digits>
1c00198c:	00150098 	move	$r24,$r4
1c001990:	001502e4 	move	$r4,$r23
1c001994:	57e90fff 	bl	-5876(0xfffe90c) # 1c0002a0 <perf_decimal_digits>
1c001998:	00150085 	move	$r5,$r4
1c00199c:	00150346 	move	$r6,$r26
1c0019a0:	00150304 	move	$r4,$r24
1c0019a4:	57e94fff 	bl	-5812(0xfffe94c) # 1c0002f0 <perf_finish_pass>
1c0019a8:	50001400 	b	20(0x14) # 1c0019bc <perf_run_dhrystone+0x83c>
1c0019ac:	1423d7cc 	lu12i.w	$r12,73406(0x11ebe)
1c0019b0:	03926d8c 	ori	$r12,$r12,0x49b
1c0019b4:	6fff3999 	bgeu	$r12,$r25,-200(0x3ff38) # 1c0018ec <perf_run_dhrystone+0x76c>
1c0019b8:	57e9cbff 	bl	-5688(0xfffe9c8) # 1c000380 <perf_finish_fail>
1c0019bc:	28813061 	ld.w	$r1,$r3,76(0x4c)
1c0019c0:	28812076 	ld.w	$r22,$r3,72(0x48)
1c0019c4:	28811077 	ld.w	$r23,$r3,68(0x44)
1c0019c8:	28810078 	ld.w	$r24,$r3,64(0x40)
1c0019cc:	2880f079 	ld.w	$r25,$r3,60(0x3c)
1c0019d0:	2880e07a 	ld.w	$r26,$r3,56(0x38)
1c0019d4:	2880d07b 	ld.w	$r27,$r3,52(0x34)
1c0019d8:	2880c07c 	ld.w	$r28,$r3,48(0x30)
1c0019dc:	2880b07d 	ld.w	$r29,$r3,44(0x2c)
1c0019e0:	2880a07e 	ld.w	$r30,$r3,40(0x28)
1c0019e4:	2880907f 	ld.w	$r31,$r3,36(0x24)
1c0019e8:	02814063 	addi.w	$r3,$r3,80(0x50)
1c0019ec:	4c000020 	jirl	$r0,$r1,0
1c0019f0:	14000057 	lu12i.w	$r23,2(0x2)
1c0019f4:	140bebdc 	lu12i.w	$r28,24414(0x5f5e)
1c0019f8:	0015000c 	move	$r12,$r0
1c0019fc:	0015000d 	move	$r13,$r0
1c001a00:	2980606c 	st.w	$r12,$r3,24(0x18)
1c001a04:	2980706d 	st.w	$r13,$r3,28(0x1c)
1c001a08:	0280181b 	addi.w	$r27,$r0,6(0x6)
1c001a0c:	039c42f7 	ori	$r23,$r23,0x710
1c001a10:	0383ff9c 	ori	$r28,$r28,0xff
1c001a14:	0280281d 	addi.w	$r29,$r0,10(0xa)
1c001a18:	50002400 	b	36(0x24) # 1c001a3c <perf_run_dhrystone+0x8bc>
1c001a1c:	03400000 	andi	$r0,$r0,0x0
1c001a20:	28806079 	ld.w	$r25,$r3,24(0x18)
1c001a24:	28807078 	ld.w	$r24,$r3,28(0x1c)
1c001a28:	0015632c 	or	$r12,$r25,$r24
1c001a2c:	5bff8d80 	beq	$r12,$r0,-116(0x3ff8c) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001a30:	68002b84 	bltu	$r28,$r4,40(0x28) # 1c001a58 <perf_run_dhrystone+0x8d8>
1c001a34:	58003360 	beq	$r27,$r0,48(0x30) # 1c001a64 <perf_run_dhrystone+0x8e4>
1c001a38:	001c76f7 	mul.w	$r23,$r23,$r29
1c001a3c:	02806066 	addi.w	$r6,$r3,24(0x18)
1c001a40:	00150005 	move	$r5,$r0
1c001a44:	001502e4 	move	$r4,$r23
1c001a48:	02bfff7b 	addi.w	$r27,$r27,-1(0xfff)
1c001a4c:	57f127ff 	bl	-3804(0xffff124) # 1c000b70 <run_dhry_once>
1c001a50:	5fffd080 	bne	$r4,$r0,-48(0x3ffd0) # 1c001a20 <perf_run_dhrystone+0x8a0>
1c001a54:	53ff67ff 	b	-156(0xfffff64) # 1c0019b8 <perf_run_dhrystone+0x838>
1c001a58:	1477358c 	lu12i.w	$r12,244140(0x3b9ac)
1c001a5c:	03a7fd8c 	ori	$r12,$r12,0x9ff
1c001a60:	6bf79984 	bltu	$r12,$r4,-2152(0x3f798) # 1c0011f8 <perf_run_dhrystone+0x78>
1c001a64:	148f0d0c 	lu12i.w	$r12,292968(0x47868)
1c001a68:	03b0018c 	ori	$r12,$r12,0xc00
1c001a6c:	001c32e5 	mul.w	$r5,$r23,$r12
1c001a70:	02bffc8d 	addi.w	$r13,$r4,-1(0xfff)
1c001a74:	00150086 	move	$r6,$r4
1c001a78:	001291a4 	sltu	$r4,$r13,$r4
1c001a7c:	00150007 	move	$r7,$r0
1c001a80:	001d32ec 	mulh.wu	$r12,$r23,$r12
1c001a84:	02bffc97 	addi.w	$r23,$r4,-1(0xfff)
1c001a88:	001034a4 	add.w	$r4,$r5,$r13
1c001a8c:	00129485 	sltu	$r5,$r4,$r5
1c001a90:	00105d8c 	add.w	$r12,$r12,$r23
1c001a94:	001030a5 	add.w	$r5,$r5,$r12
1c001a98:	54369800 	bl	13976(0x3698) # 1c005130 <__udivdi3>
1c001a9c:	00150097 	move	$r23,$r4
1c001aa0:	5c0010a0 	bne	$r5,$r0,16(0x10) # 1c001ab0 <perf_run_dhrystone+0x930>
1c001aa4:	1477358c 	lu12i.w	$r12,244140(0x3b9ac)
1c001aa8:	03a8018c 	ori	$r12,$r12,0xa00
1c001aac:	6c000d84 	bgeu	$r12,$r4,12(0xc) # 1c001ab8 <perf_run_dhrystone+0x938>
1c001ab0:	14773597 	lu12i.w	$r23,244140(0x3b9ac)
1c001ab4:	03a802f7 	ori	$r23,$r23,0xa00
1c001ab8:	02806066 	addi.w	$r6,$r3,24(0x18)
1c001abc:	00150005 	move	$r5,$r0
1c001ac0:	001502e4 	move	$r4,$r23
1c001ac4:	57f0afff 	bl	-3924(0xffff0ac) # 1c000b70 <run_dhry_once>
1c001ac8:	1c0007cd 	pcaddu12i	$r13,62(0x3e)
1c001acc:	289621ad 	ld.w	$r13,$r13,1416(0x588)
1c001ad0:	288001b1 	ld.w	$r17,$r13,0
1c001ad4:	28806079 	ld.w	$r25,$r3,24(0x18)
1c001ad8:	28807078 	ld.w	$r24,$r3,28(0x1c)
1c001adc:	0015000c 	move	$r12,$r0
1c001ae0:	5ff72e20 	bne	$r17,$r0,-2260(0x3f72c) # 1c00120c <perf_run_dhrystone+0x8c>
1c001ae4:	53fbdbff 	b	-1064(0xffffbd8) # 1c0016bc <perf_run_dhrystone+0x53c>
1c001ae8:	03400000 	andi	$r0,$r0,0x0
1c001aec:	03400000 	andi	$r0,$r0,0x0

1c001af0 <cmp_idx>:
1c001af0:	580014c0 	beq	$r6,$r0,20(0x14) # 1c001b04 <cmp_idx+0x14>
1c001af4:	28400884 	ld.h	$r4,$r4,2(0x2)
1c001af8:	284008ac 	ld.h	$r12,$r5,2(0x2)
1c001afc:	00113084 	sub.w	$r4,$r4,$r12
1c001b00:	4c000020 	jirl	$r0,$r1,0
1c001b04:	2840008d 	ld.h	$r13,$r4,0
1c001b08:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c001b0c:	02bc000f 	addi.w	$r15,$r0,-256(0xf00)
1c001b10:	2980306d 	st.w	$r13,$r3,12(0xc)
1c001b14:	2a40306e 	ld.hu	$r14,$r3,12(0xc)
1c001b18:	0014bdad 	and	$r13,$r13,$r15
1c001b1c:	0044a1ce 	srli.w	$r14,$r14,0x8
1c001b20:	001539ad 	or	$r13,$r13,$r14
1c001b24:	2940008d 	st.h	$r13,$r4,0
1c001b28:	284000ac 	ld.h	$r12,$r5,0
1c001b2c:	28400884 	ld.h	$r4,$r4,2(0x2)
1c001b30:	2980306c 	st.w	$r12,$r3,12(0xc)
1c001b34:	2a40306d 	ld.hu	$r13,$r3,12(0xc)
1c001b38:	0014bd8c 	and	$r12,$r12,$r15
1c001b3c:	0044a1ad 	srli.w	$r13,$r13,0x8
1c001b40:	0015358c 	or	$r12,$r12,$r13
1c001b44:	294000ac 	st.h	$r12,$r5,0
1c001b48:	284008ac 	ld.h	$r12,$r5,2(0x2)
1c001b4c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c001b50:	00113084 	sub.w	$r4,$r4,$r12
1c001b54:	4c000020 	jirl	$r0,$r1,0
1c001b58:	03400000 	andi	$r0,$r0,0x0
1c001b5c:	03400000 	andi	$r0,$r0,0x0

1c001b60 <calc_func>:
1c001b60:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001b64:	2980a077 	st.w	$r23,$r3,40(0x28)
1c001b68:	28400097 	ld.h	$r23,$r4,0
1c001b6c:	2980707a 	st.w	$r26,$r3,28(0x1c)
1c001b70:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c001b74:	00489eec 	srai.w	$r12,$r23,0x7
1c001b78:	29809078 	st.w	$r24,$r3,36(0x24)
1c001b7c:	29808079 	st.w	$r25,$r3,32(0x20)
1c001b80:	0340058c 	andi	$r12,$r12,0x1
1c001b84:	0341fefa 	andi	$r26,$r23,0x7f
1c001b88:	5c006180 	bne	$r12,$r0,96(0x60) # 1c001be8 <calc_func+0x88>
1c001b8c:	001500b8 	move	$r24,$r5
1c001b90:	00488ee5 	srai.w	$r5,$r23,0x3
1c001b94:	03403ca5 	andi	$r5,$r5,0xf
1c001b98:	004090ac 	slli.w	$r12,$r5,0x4
1c001b9c:	03401eed 	andi	$r13,$r23,0x7
1c001ba0:	00150099 	move	$r25,$r4
1c001ba4:	2a40e309 	ld.hu	$r9,$r24,56(0x38)
1c001ba8:	00151585 	or	$r5,$r12,$r5
1c001bac:	58005da0 	beq	$r13,$r0,92(0x5c) # 1c001c08 <calc_func+0xa8>
1c001bb0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001bb4:	5800c1ac 	beq	$r13,$r12,192(0xc0) # 1c001c74 <calc_func+0x114>
1c001bb8:	29803077 	st.w	$r23,$r3,12(0xc)
1c001bbc:	2a403064 	ld.hu	$r4,$r3,12(0xc)
1c001bc0:	001502fa 	move	$r26,$r23
1c001bc4:	00150125 	move	$r5,$r9
1c001bc8:	54232800 	bl	9000(0x2328) # 1c003ef0 <crcu16>
1c001bcc:	02bc000d 	addi.w	$r13,$r0,-256(0xf00)
1c001bd0:	0341ff5a 	andi	$r26,$r26,0x7f
1c001bd4:	0014b6f7 	and	$r23,$r23,$r13
1c001bd8:	00155f57 	or	$r23,$r26,$r23
1c001bdc:	2940e304 	st.h	$r4,$r24,56(0x38)
1c001be0:	038202f7 	ori	$r23,$r23,0x80
1c001be4:	29400337 	st.h	$r23,$r25,0
1c001be8:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c001bec:	00150344 	move	$r4,$r26
1c001bf0:	2880a077 	ld.w	$r23,$r3,40(0x28)
1c001bf4:	28809078 	ld.w	$r24,$r3,36(0x24)
1c001bf8:	28808079 	ld.w	$r25,$r3,32(0x20)
1c001bfc:	2880707a 	ld.w	$r26,$r3,28(0x1c)
1c001c00:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001c04:	4c000020 	jirl	$r0,$r1,0
1c001c08:	0280880c 	addi.w	$r12,$r0,34(0x22)
1c001c0c:	001500a8 	move	$r8,$r5
1c001c10:	640008ac 	bge	$r5,$r12,8(0x8) # 1c001c18 <calc_func+0xb8>
1c001c14:	02808808 	addi.w	$r8,$r0,34(0x22)
1c001c18:	29403068 	st.h	$r8,$r3,12(0xc)
1c001c1c:	28403068 	ld.h	$r8,$r3,12(0xc)
1c001c20:	28400b07 	ld.h	$r7,$r24,2(0x2)
1c001c24:	28400306 	ld.h	$r6,$r24,0
1c001c28:	28805305 	ld.w	$r5,$r24,20(0x14)
1c001c2c:	28806304 	ld.w	$r4,$r24,24(0x18)
1c001c30:	54206000 	bl	8288(0x2060) # 1c003c90 <core_bench_state>
1c001c34:	2a40fb0c 	ld.hu	$r12,$r24,62(0x3e)
1c001c38:	29803064 	st.w	$r4,$r3,12(0xc)
1c001c3c:	2840307a 	ld.h	$r26,$r3,12(0xc)
1c001c40:	5c000980 	bne	$r12,$r0,8(0x8) # 1c001c48 <calc_func+0xe8>
1c001c44:	2940fb04 	st.h	$r4,$r24,62(0x3e)
1c001c48:	2a40e309 	ld.hu	$r9,$r24,56(0x38)
1c001c4c:	0341ff5a 	andi	$r26,$r26,0x7f
1c001c50:	00150125 	move	$r5,$r9
1c001c54:	54229c00 	bl	8860(0x229c) # 1c003ef0 <crcu16>
1c001c58:	02bc000d 	addi.w	$r13,$r0,-256(0xf00)
1c001c5c:	0014b6f7 	and	$r23,$r23,$r13
1c001c60:	00155f57 	or	$r23,$r26,$r23
1c001c64:	2940e304 	st.h	$r4,$r24,56(0x38)
1c001c68:	038202f7 	ori	$r23,$r23,0x80
1c001c6c:	29400337 	st.h	$r23,$r25,0
1c001c70:	53ff7bff 	b	-136(0xfffff78) # 1c001be8 <calc_func+0x88>
1c001c74:	00150126 	move	$r6,$r9
1c001c78:	0280a304 	addi.w	$r4,$r24,40(0x28)
1c001c7c:	541b0400 	bl	6916(0x1b04) # 1c003780 <core_bench_matrix>
1c001c80:	2a40f30c 	ld.hu	$r12,$r24,60(0x3c)
1c001c84:	29803064 	st.w	$r4,$r3,12(0xc)
1c001c88:	2840307a 	ld.h	$r26,$r3,12(0xc)
1c001c8c:	2a40e309 	ld.hu	$r9,$r24,56(0x38)
1c001c90:	5fff3580 	bne	$r12,$r0,-204(0x3ff34) # 1c001bc4 <calc_func+0x64>
1c001c94:	2940f304 	st.h	$r4,$r24,60(0x3c)
1c001c98:	53ff2fff 	b	-212(0xfffff2c) # 1c001bc4 <calc_func+0x64>
1c001c9c:	03400000 	andi	$r0,$r0,0x0

1c001ca0 <cmp_complex>:
1c001ca0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c001ca4:	29800079 	st.w	$r25,$r3,0
1c001ca8:	001500b9 	move	$r25,$r5
1c001cac:	001500c5 	move	$r5,$r6
1c001cb0:	29803061 	st.w	$r1,$r3,12(0xc)
1c001cb4:	29802077 	st.w	$r23,$r3,8(0x8)
1c001cb8:	29801078 	st.w	$r24,$r3,4(0x4)
1c001cbc:	001500d7 	move	$r23,$r6
1c001cc0:	57fea3ff 	bl	-352(0xffffea0) # 1c001b60 <calc_func>
1c001cc4:	00150098 	move	$r24,$r4
1c001cc8:	001502e5 	move	$r5,$r23
1c001ccc:	00150324 	move	$r4,$r25
1c001cd0:	57fe93ff 	bl	-368(0xffffe90) # 1c001b60 <calc_func>
1c001cd4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c001cd8:	00111304 	sub.w	$r4,$r24,$r4
1c001cdc:	28802077 	ld.w	$r23,$r3,8(0x8)
1c001ce0:	28801078 	ld.w	$r24,$r3,4(0x4)
1c001ce4:	28800079 	ld.w	$r25,$r3,0
1c001ce8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c001cec:	4c000020 	jirl	$r0,$r1,0

1c001cf0 <copy_info>:
1c001cf0:	284000ad 	ld.h	$r13,$r5,0
1c001cf4:	284008ac 	ld.h	$r12,$r5,2(0x2)
1c001cf8:	2940008d 	st.h	$r13,$r4,0
1c001cfc:	2940088c 	st.h	$r12,$r4,2(0x2)
1c001d00:	4c000020 	jirl	$r0,$r1,0
1c001d04:	03400000 	andi	$r0,$r0,0x0
1c001d08:	03400000 	andi	$r0,$r0,0x0
1c001d0c:	03400000 	andi	$r0,$r0,0x0

1c001d10 <core_list_insert_new>:
1c001d10:	288000cc 	ld.w	$r12,$r6,0
1c001d14:	0280218d 	addi.w	$r13,$r12,8(0x8)
1c001d18:	6c004da8 	bgeu	$r13,$r8,76(0x4c) # 1c001d64 <core_list_insert_new+0x54>
1c001d1c:	288000ee 	ld.w	$r14,$r7,0
1c001d20:	028011cf 	addi.w	$r15,$r14,4(0x4)
1c001d24:	6c0041e9 	bgeu	$r15,$r9,64(0x40) # 1c001d64 <core_list_insert_new+0x54>
1c001d28:	298000cd 	st.w	$r13,$r6,0
1c001d2c:	2880008d 	ld.w	$r13,$r4,0
1c001d30:	284000b0 	ld.h	$r16,$r5,0
1c001d34:	284008af 	ld.h	$r15,$r5,2(0x2)
1c001d38:	2980018d 	st.w	$r13,$r12,0
1c001d3c:	2980008c 	st.w	$r12,$r4,0
1c001d40:	2980118e 	st.w	$r14,$r12,4(0x4)
1c001d44:	288000ed 	ld.w	$r13,$r7,0
1c001d48:	00150184 	move	$r4,$r12
1c001d4c:	028011ad 	addi.w	$r13,$r13,4(0x4)
1c001d50:	298000ed 	st.w	$r13,$r7,0
1c001d54:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c001d58:	294001b0 	st.h	$r16,$r13,0
1c001d5c:	294009af 	st.h	$r15,$r13,2(0x2)
1c001d60:	4c000020 	jirl	$r0,$r1,0
1c001d64:	0015000c 	move	$r12,$r0
1c001d68:	00150184 	move	$r4,$r12
1c001d6c:	4c000020 	jirl	$r0,$r1,0

1c001d70 <core_list_remove>:
1c001d70:	2880008c 	ld.w	$r12,$r4,0
1c001d74:	2880108f 	ld.w	$r15,$r4,4(0x4)
1c001d78:	0015008d 	move	$r13,$r4
1c001d7c:	28801190 	ld.w	$r16,$r12,4(0x4)
1c001d80:	2880018e 	ld.w	$r14,$r12,0
1c001d84:	00150184 	move	$r4,$r12
1c001d88:	298011b0 	st.w	$r16,$r13,4(0x4)
1c001d8c:	2980118f 	st.w	$r15,$r12,4(0x4)
1c001d90:	298001ae 	st.w	$r14,$r13,0
1c001d94:	29800180 	st.w	$r0,$r12,0
1c001d98:	4c000020 	jirl	$r0,$r1,0
1c001d9c:	03400000 	andi	$r0,$r0,0x0

1c001da0 <core_list_undo_remove>:
1c001da0:	288010af 	ld.w	$r15,$r5,4(0x4)
1c001da4:	2880108e 	ld.w	$r14,$r4,4(0x4)
1c001da8:	288000ad 	ld.w	$r13,$r5,0
1c001dac:	2980108f 	st.w	$r15,$r4,4(0x4)
1c001db0:	298010ae 	st.w	$r14,$r5,4(0x4)
1c001db4:	2980008d 	st.w	$r13,$r4,0
1c001db8:	298000a4 	st.w	$r4,$r5,0
1c001dbc:	4c000020 	jirl	$r0,$r1,0

1c001dc0 <core_list_find>:
1c001dc0:	284008ad 	ld.h	$r13,$r5,2(0x2)
1c001dc4:	600035a0 	blt	$r13,$r0,52(0x34) # 1c001df8 <core_list_find+0x38>
1c001dc8:	58002c80 	beq	$r4,$r0,44(0x2c) # 1c001df4 <core_list_find+0x34>
1c001dcc:	2880108c 	ld.w	$r12,$r4,4(0x4)
1c001dd0:	2840098c 	ld.h	$r12,$r12,2(0x2)
1c001dd4:	5c00198d 	bne	$r12,$r13,24(0x18) # 1c001dec <core_list_find+0x2c>
1c001dd8:	50005400 	b	84(0x54) # 1c001e2c <core_list_find+0x6c>
1c001ddc:	03400000 	andi	$r0,$r0,0x0
1c001de0:	2880108c 	ld.w	$r12,$r4,4(0x4)
1c001de4:	2840098c 	ld.h	$r12,$r12,2(0x2)
1c001de8:	58000d8d 	beq	$r12,$r13,12(0xc) # 1c001df4 <core_list_find+0x34>
1c001dec:	28800084 	ld.w	$r4,$r4,0
1c001df0:	5ffff080 	bne	$r4,$r0,-16(0x3fff0) # 1c001de0 <core_list_find+0x20>
1c001df4:	4c000020 	jirl	$r0,$r1,0
1c001df8:	5bfffc80 	beq	$r4,$r0,-4(0x3fffc) # 1c001df4 <core_list_find+0x34>
1c001dfc:	2880108c 	ld.w	$r12,$r4,4(0x4)
1c001e00:	284000ad 	ld.h	$r13,$r5,0
1c001e04:	2a00018c 	ld.bu	$r12,$r12,0
1c001e08:	5c00158d 	bne	$r12,$r13,20(0x14) # 1c001e1c <core_list_find+0x5c>
1c001e0c:	50002400 	b	36(0x24) # 1c001e30 <core_list_find+0x70>
1c001e10:	2880108c 	ld.w	$r12,$r4,4(0x4)
1c001e14:	2a00018c 	ld.bu	$r12,$r12,0
1c001e18:	5800118d 	beq	$r12,$r13,16(0x10) # 1c001e28 <core_list_find+0x68>
1c001e1c:	28800084 	ld.w	$r4,$r4,0
1c001e20:	5ffff080 	bne	$r4,$r0,-16(0x3fff0) # 1c001e10 <core_list_find+0x50>
1c001e24:	53ffd3ff 	b	-48(0xfffffd0) # 1c001df4 <core_list_find+0x34>
1c001e28:	4c000020 	jirl	$r0,$r1,0
1c001e2c:	4c000020 	jirl	$r0,$r1,0
1c001e30:	4c000020 	jirl	$r0,$r1,0
1c001e34:	03400000 	andi	$r0,$r0,0x0
1c001e38:	03400000 	andi	$r0,$r0,0x0
1c001e3c:	03400000 	andi	$r0,$r0,0x0

1c001e40 <core_list_reverse>:
1c001e40:	0015000d 	move	$r13,$r0
1c001e44:	5c001080 	bne	$r4,$r0,16(0x10) # 1c001e54 <core_list_reverse+0x14>
1c001e48:	50001c00 	b	28(0x1c) # 1c001e64 <core_list_reverse+0x24>
1c001e4c:	03400000 	andi	$r0,$r0,0x0
1c001e50:	00150184 	move	$r4,$r12
1c001e54:	2880008c 	ld.w	$r12,$r4,0
1c001e58:	2980008d 	st.w	$r13,$r4,0
1c001e5c:	0015008d 	move	$r13,$r4
1c001e60:	5ffff180 	bne	$r12,$r0,-16(0x3fff0) # 1c001e50 <core_list_reverse+0x10>
1c001e64:	4c000020 	jirl	$r0,$r1,0
1c001e68:	03400000 	andi	$r0,$r0,0x0
1c001e6c:	03400000 	andi	$r0,$r0,0x0

1c001e70 <core_list_mergesort>:
1c001e70:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001e74:	2980a076 	st.w	$r22,$r3,40(0x28)
1c001e78:	2980407c 	st.w	$r28,$r3,16(0x10)
1c001e7c:	2980307d 	st.w	$r29,$r3,12(0xc)
1c001e80:	2980107f 	st.w	$r31,$r3,4(0x4)
1c001e84:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c001e88:	29809077 	st.w	$r23,$r3,36(0x24)
1c001e8c:	29808078 	st.w	$r24,$r3,32(0x20)
1c001e90:	29807079 	st.w	$r25,$r3,28(0x1c)
1c001e94:	2980607a 	st.w	$r26,$r3,24(0x18)
1c001e98:	2980507b 	st.w	$r27,$r3,20(0x14)
1c001e9c:	2980207e 	st.w	$r30,$r3,8(0x8)
1c001ea0:	00150096 	move	$r22,$r4
1c001ea4:	001500bd 	move	$r29,$r5
1c001ea8:	001500dc 	move	$r28,$r6
1c001eac:	0280041f 	addi.w	$r31,$r0,1(0x1)
1c001eb0:	5800cac0 	beq	$r22,$r0,200(0xc8) # 1c001f78 <core_list_mergesort+0x108>
1c001eb4:	0015001e 	move	$r30,$r0
1c001eb8:	00150019 	move	$r25,$r0
1c001ebc:	0015001b 	move	$r27,$r0
1c001ec0:	028007de 	addi.w	$r30,$r30,1(0x1)
1c001ec4:	001502d7 	move	$r23,$r22
1c001ec8:	00150018 	move	$r24,$r0
1c001ecc:	03400000 	andi	$r0,$r0,0x0
1c001ed0:	288002f7 	ld.w	$r23,$r23,0
1c001ed4:	02800718 	addi.w	$r24,$r24,1(0x1)
1c001ed8:	58000ae0 	beq	$r23,$r0,8(0x8) # 1c001ee0 <core_list_mergesort+0x70>
1c001edc:	5ffff7f8 	bne	$r31,$r24,-12(0x3fff4) # 1c001ed0 <core_list_mergesort+0x60>
1c001ee0:	001503fa 	move	$r26,$r31
1c001ee4:	58003f00 	beq	$r24,$r0,60(0x3c) # 1c001f20 <core_list_mergesort+0xb0>
1c001ee8:	58005f40 	beq	$r26,$r0,92(0x5c) # 1c001f44 <core_list_mergesort+0xd4>
1c001eec:	58005ae0 	beq	$r23,$r0,88(0x58) # 1c001f44 <core_list_mergesort+0xd4>
1c001ef0:	288012e5 	ld.w	$r5,$r23,4(0x4)
1c001ef4:	288012c4 	ld.w	$r4,$r22,4(0x4)
1c001ef8:	00150386 	move	$r6,$r28
1c001efc:	4c0003a1 	jirl	$r1,$r29,0
1c001f00:	64004404 	bge	$r0,$r4,68(0x44) # 1c001f44 <core_list_mergesort+0xd4>
1c001f04:	001502ec 	move	$r12,$r23
1c001f08:	288002f7 	ld.w	$r23,$r23,0
1c001f0c:	02bfff5a 	addi.w	$r26,$r26,-1(0xfff)
1c001f10:	58002b20 	beq	$r25,$r0,40(0x28) # 1c001f38 <core_list_mergesort+0xc8>
1c001f14:	2980032c 	st.w	$r12,$r25,0
1c001f18:	00150199 	move	$r25,$r12
1c001f1c:	5fffcf00 	bne	$r24,$r0,-52(0x3ffcc) # 1c001ee8 <core_list_mergesort+0x78>
1c001f20:	58003740 	beq	$r26,$r0,52(0x34) # 1c001f54 <core_list_mergesort+0xe4>
1c001f24:	58003ee0 	beq	$r23,$r0,60(0x3c) # 1c001f60 <core_list_mergesort+0xf0>
1c001f28:	001502ec 	move	$r12,$r23
1c001f2c:	02bfff5a 	addi.w	$r26,$r26,-1(0xfff)
1c001f30:	288002f7 	ld.w	$r23,$r23,0
1c001f34:	5fffe320 	bne	$r25,$r0,-32(0x3ffe0) # 1c001f14 <core_list_mergesort+0xa4>
1c001f38:	0015019b 	move	$r27,$r12
1c001f3c:	00150199 	move	$r25,$r12
1c001f40:	53ffdfff 	b	-36(0xfffffdc) # 1c001f1c <core_list_mergesort+0xac>
1c001f44:	001502cc 	move	$r12,$r22
1c001f48:	02bfff18 	addi.w	$r24,$r24,-1(0xfff)
1c001f4c:	288002d6 	ld.w	$r22,$r22,0
1c001f50:	53ffc3ff 	b	-64(0xfffffc0) # 1c001f10 <core_list_mergesort+0xa0>
1c001f54:	001502f6 	move	$r22,$r23
1c001f58:	5fff6ae0 	bne	$r23,$r0,-152(0x3ff68) # 1c001ec0 <core_list_mergesort+0x50>
1c001f5c:	03400000 	andi	$r0,$r0,0x0
1c001f60:	29800320 	st.w	$r0,$r25,0
1c001f64:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001f68:	58001bcc 	beq	$r30,$r12,24(0x18) # 1c001f80 <core_list_mergesort+0x110>
1c001f6c:	004087ff 	slli.w	$r31,$r31,0x1
1c001f70:	00150376 	move	$r22,$r27
1c001f74:	53ff3fff 	b	-196(0xfffff3c) # 1c001eb0 <core_list_mergesort+0x40>
1c001f78:	298002c0 	st.w	$r0,$r22,0
1c001f7c:	002a0000 	break	0x0
1c001f80:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c001f84:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c001f88:	00150364 	move	$r4,$r27
1c001f8c:	28809077 	ld.w	$r23,$r3,36(0x24)
1c001f90:	28808078 	ld.w	$r24,$r3,32(0x20)
1c001f94:	28807079 	ld.w	$r25,$r3,28(0x1c)
1c001f98:	2880607a 	ld.w	$r26,$r3,24(0x18)
1c001f9c:	2880507b 	ld.w	$r27,$r3,20(0x14)
1c001fa0:	2880407c 	ld.w	$r28,$r3,16(0x10)
1c001fa4:	2880307d 	ld.w	$r29,$r3,12(0xc)
1c001fa8:	2880207e 	ld.w	$r30,$r3,8(0x8)
1c001fac:	2880107f 	ld.w	$r31,$r3,4(0x4)
1c001fb0:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001fb4:	4c000020 	jirl	$r0,$r1,0
1c001fb8:	03400000 	andi	$r0,$r0,0x0
1c001fbc:	03400000 	andi	$r0,$r0,0x0

1c001fc0 <core_bench_list>:
1c001fc0:	28401093 	ld.h	$r19,$r4,4(0x4)
1c001fc4:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c001fc8:	2980e077 	st.w	$r23,$r3,56(0x38)
1c001fcc:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c001fd0:	2980d078 	st.w	$r24,$r3,52(0x34)
1c001fd4:	2980c079 	st.w	$r25,$r3,48(0x30)
1c001fd8:	2980b07a 	st.w	$r26,$r3,44(0x2c)
1c001fdc:	29407060 	st.h	$r0,$r3,28(0x1c)
1c001fe0:	29407865 	st.h	$r5,$r3,30(0x1e)
1c001fe4:	00150086 	move	$r6,$r4
1c001fe8:	001500b1 	move	$r17,$r5
1c001fec:	28809097 	ld.w	$r23,$r4,36(0x24)
1c001ff0:	6401fc13 	bge	$r0,$r19,508(0x1fc) # 1c0021ec <core_bench_list+0x22c>
1c001ff4:	001500af 	move	$r15,$r5
1c001ff8:	0015000e 	move	$r14,$r0
1c001ffc:	00150012 	move	$r18,$r0
1c002000:	00150010 	move	$r16,$r0
1c002004:	00150018 	move	$r24,$r0
1c002008:	02807079 	addi.w	$r25,$r3,28(0x1c)
1c00200c:	03400000 	andi	$r0,$r0,0x0
1c002010:	0343fdcc 	andi	$r12,$r14,0xff
1c002014:	00150325 	move	$r5,$r25
1c002018:	001502e4 	move	$r4,$r23
1c00201c:	2940706c 	st.h	$r12,$r3,28(0x1c)
1c002020:	57fda3ff 	bl	-608(0xffffda0) # 1c001dc0 <core_list_find>
1c002024:	0015000d 	move	$r13,$r0
1c002028:	5c000ee0 	bne	$r23,$r0,12(0xc) # 1c002034 <core_bench_list+0x74>
1c00202c:	50001800 	b	24(0x18) # 1c002044 <core_bench_list+0x84>
1c002030:	00150197 	move	$r23,$r12
1c002034:	288002ec 	ld.w	$r12,$r23,0
1c002038:	298002ed 	st.w	$r13,$r23,0
1c00203c:	001502ed 	move	$r13,$r23
1c002040:	5ffff180 	bne	$r12,$r0,-16(0x3fff0) # 1c002030 <core_bench_list+0x70>
1c002044:	58007480 	beq	$r4,$r0,116(0x74) # 1c0020b8 <core_bench_list+0xf8>
1c002048:	2880108d 	ld.w	$r13,$r4,4(0x4)
1c00204c:	0280060c 	addi.w	$r12,$r16,1(0x1)
1c002050:	2980306c 	st.w	$r12,$r3,12(0xc)
1c002054:	284001ac 	ld.h	$r12,$r13,0
1c002058:	2a403070 	ld.hu	$r16,$r3,12(0xc)
1c00205c:	0340058d 	andi	$r13,$r12,0x1
1c002060:	580019a0 	beq	$r13,$r0,24(0x18) # 1c002078 <core_bench_list+0xb8>
1c002064:	0048a58c 	srai.w	$r12,$r12,0x9
1c002068:	0340058c 	andi	$r12,$r12,0x1
1c00206c:	00103318 	add.w	$r24,$r24,$r12
1c002070:	29803078 	st.w	$r24,$r3,12(0xc)
1c002074:	2a403078 	ld.hu	$r24,$r3,12(0xc)
1c002078:	2880008c 	ld.w	$r12,$r4,0
1c00207c:	58001980 	beq	$r12,$r0,24(0x18) # 1c002094 <core_bench_list+0xd4>
1c002080:	2880018d 	ld.w	$r13,$r12,0
1c002084:	2980008d 	st.w	$r13,$r4,0
1c002088:	288002ed 	ld.w	$r13,$r23,0
1c00208c:	2980018d 	st.w	$r13,$r12,0
1c002090:	298002ec 	st.w	$r12,$r23,0
1c002094:	60000de0 	blt	$r15,$r0,12(0xc) # 1c0020a0 <core_bench_list+0xe0>
1c002098:	028005ef 	addi.w	$r15,$r15,1(0x1)
1c00209c:	2940786f 	st.h	$r15,$r3,30(0x1e)
1c0020a0:	028005ce 	addi.w	$r14,$r14,1(0x1)
1c0020a4:	2980306e 	st.w	$r14,$r3,12(0xc)
1c0020a8:	2840306e 	ld.h	$r14,$r3,12(0xc)
1c0020ac:	58003a6e 	beq	$r19,$r14,56(0x38) # 1c0020e4 <core_bench_list+0x124>
1c0020b0:	2840786f 	ld.h	$r15,$r3,30(0x1e)
1c0020b4:	53ff5fff 	b	-164(0xfffff5c) # 1c002010 <core_bench_list+0x50>
1c0020b8:	288002ed 	ld.w	$r13,$r23,0
1c0020bc:	0280064c 	addi.w	$r12,$r18,1(0x1)
1c0020c0:	2980306c 	st.w	$r12,$r3,12(0xc)
1c0020c4:	288011ac 	ld.w	$r12,$r13,4(0x4)
1c0020c8:	2a403072 	ld.hu	$r18,$r3,12(0xc)
1c0020cc:	2800058c 	ld.b	$r12,$r12,1(0x1)
1c0020d0:	0340058c 	andi	$r12,$r12,0x1
1c0020d4:	00103318 	add.w	$r24,$r24,$r12
1c0020d8:	29803078 	st.w	$r24,$r3,12(0xc)
1c0020dc:	2a403078 	ld.hu	$r24,$r3,12(0xc)
1c0020e0:	53ffb7ff 	b	-76(0xfffffb4) # 1c002094 <core_bench_list+0xd4>
1c0020e4:	00408a0c 	slli.w	$r12,$r16,0x2
1c0020e8:	0011498c 	sub.w	$r12,$r12,$r18
1c0020ec:	00103318 	add.w	$r24,$r24,$r12
1c0020f0:	29803078 	st.w	$r24,$r3,12(0xc)
1c0020f4:	2a403078 	ld.hu	$r24,$r3,12(0xc)
1c0020f8:	64001811 	bge	$r0,$r17,24(0x18) # 1c002110 <core_bench_list+0x150>
1c0020fc:	001502e4 	move	$r4,$r23
1c002100:	1c000005 	pcaddu12i	$r5,0
1c002104:	02ae80a5 	addi.w	$r5,$r5,-1120(0xba0)
1c002108:	57fd6bff 	bl	-664(0xffffd68) # 1c001e70 <core_list_mergesort>
1c00210c:	00150097 	move	$r23,$r4
1c002110:	288002ec 	ld.w	$r12,$r23,0
1c002114:	00150325 	move	$r5,$r25
1c002118:	001502e4 	move	$r4,$r23
1c00211c:	2880019a 	ld.w	$r26,$r12,0
1c002120:	2880118e 	ld.w	$r14,$r12,4(0x4)
1c002124:	2880134f 	ld.w	$r15,$r26,4(0x4)
1c002128:	2880034d 	ld.w	$r13,$r26,0
1c00212c:	2980118f 	st.w	$r15,$r12,4(0x4)
1c002130:	2980134e 	st.w	$r14,$r26,4(0x4)
1c002134:	2980018d 	st.w	$r13,$r12,0
1c002138:	29800340 	st.w	$r0,$r26,0
1c00213c:	57fc87ff 	bl	-892(0xffffc84) # 1c001dc0 <core_list_find>
1c002140:	00150099 	move	$r25,$r4
1c002144:	58009c80 	beq	$r4,$r0,156(0x9c) # 1c0021e0 <core_bench_list+0x220>
1c002148:	288012ec 	ld.w	$r12,$r23,4(0x4)
1c00214c:	00150305 	move	$r5,$r24
1c002150:	28400184 	ld.h	$r4,$r12,0
1c002154:	541e6c00 	bl	7788(0x1e6c) # 1c003fc0 <crc16>
1c002158:	28800339 	ld.w	$r25,$r25,0
1c00215c:	00150098 	move	$r24,$r4
1c002160:	5fffeb20 	bne	$r25,$r0,-24(0x3ffe8) # 1c002148 <core_bench_list+0x188>
1c002164:	288002f9 	ld.w	$r25,$r23,0
1c002168:	2880134e 	ld.w	$r14,$r26,4(0x4)
1c00216c:	2880132d 	ld.w	$r13,$r25,4(0x4)
1c002170:	2880032c 	ld.w	$r12,$r25,0
1c002174:	001502e4 	move	$r4,$r23
1c002178:	00150006 	move	$r6,$r0
1c00217c:	2980134d 	st.w	$r13,$r26,4(0x4)
1c002180:	2980132e 	st.w	$r14,$r25,4(0x4)
1c002184:	2980034c 	st.w	$r12,$r26,0
1c002188:	2980033a 	st.w	$r26,$r25,0
1c00218c:	1c000005 	pcaddu12i	$r5,0
1c002190:	02a590a5 	addi.w	$r5,$r5,-1692(0x964)
1c002194:	57fcdfff 	bl	-804(0xffffcdc) # 1c001e70 <core_list_mergesort>
1c002198:	28800097 	ld.w	$r23,$r4,0
1c00219c:	00150099 	move	$r25,$r4
1c0021a0:	580022e0 	beq	$r23,$r0,32(0x20) # 1c0021c0 <core_bench_list+0x200>
1c0021a4:	2880132c 	ld.w	$r12,$r25,4(0x4)
1c0021a8:	00150305 	move	$r5,$r24
1c0021ac:	28400184 	ld.h	$r4,$r12,0
1c0021b0:	541e1000 	bl	7696(0x1e10) # 1c003fc0 <crc16>
1c0021b4:	288002f7 	ld.w	$r23,$r23,0
1c0021b8:	00150098 	move	$r24,$r4
1c0021bc:	5fffeae0 	bne	$r23,$r0,-24(0x3ffe8) # 1c0021a4 <core_bench_list+0x1e4>
1c0021c0:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c0021c4:	00150304 	move	$r4,$r24
1c0021c8:	2880e077 	ld.w	$r23,$r3,56(0x38)
1c0021cc:	2880d078 	ld.w	$r24,$r3,52(0x34)
1c0021d0:	2880c079 	ld.w	$r25,$r3,48(0x30)
1c0021d4:	2880b07a 	ld.w	$r26,$r3,44(0x2c)
1c0021d8:	02810063 	addi.w	$r3,$r3,64(0x40)
1c0021dc:	4c000020 	jirl	$r0,$r1,0
1c0021e0:	288002f9 	ld.w	$r25,$r23,0
1c0021e4:	5fff6720 	bne	$r25,$r0,-156(0x3ff64) # 1c002148 <core_bench_list+0x188>
1c0021e8:	53ff87ff 	b	-124(0xfffff84) # 1c00216c <core_bench_list+0x1ac>
1c0021ec:	00150018 	move	$r24,$r0
1c0021f0:	02807079 	addi.w	$r25,$r3,28(0x1c)
1c0021f4:	53ff07ff 	b	-252(0xfffff04) # 1c0020f8 <core_bench_list+0x138>
1c0021f8:	03400000 	andi	$r0,$r0,0x0
1c0021fc:	03400000 	andi	$r0,$r0,0x0

1c002200 <core_list_init>:
1c002200:	0280500d 	addi.w	$r13,$r0,20(0x14)
1c002204:	0021348e 	div.wu	$r14,$r4,$r13
1c002208:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002210 <core_list_init+0x10>
1c00220c:	002a0007 	break	0x7
1c002210:	02bff9c4 	addi.w	$r4,$r14,-2(0xffe)
1c002214:	001500a7 	move	$r7,$r5
1c002218:	00408c94 	slli.w	$r20,$r4,0x3
1c00221c:	001050f4 	add.w	$r20,$r7,$r20
1c002220:	298000a0 	st.w	$r0,$r5,0
1c002224:	15ffff0c 	lu12i.w	$r12,-8(0xffff8)
1c002228:	298010f4 	st.w	$r20,$r7,4(0x4)
1c00222c:	0382018c 	ori	$r12,$r12,0x80
1c002230:	00408885 	slli.w	$r5,$r4,0x2
1c002234:	028040ee 	addi.w	$r14,$r7,16(0x10)
1c002238:	29400a80 	st.h	$r0,$r20,2(0x2)
1c00223c:	2940028c 	st.h	$r12,$r20,0
1c002240:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c002244:	028020ed 	addi.w	$r13,$r7,8(0x8)
1c002248:	00101685 	add.w	$r5,$r20,$r5
1c00224c:	0280128f 	addi.w	$r15,$r20,4(0x4)
1c002250:	6c0131d4 	bgeu	$r14,$r20,304(0x130) # 1c002380 <core_list_init+0x180>
1c002254:	02802290 	addi.w	$r16,$r20,8(0x8)
1c002258:	6c012a05 	bgeu	$r16,$r5,296(0x128) # 1c002380 <core_list_init+0x180>
1c00225c:	140000ec 	lu12i.w	$r12,7(0x7)
1c002260:	298030ef 	st.w	$r15,$r7,12(0xc)
1c002264:	298020e0 	st.w	$r0,$r7,8(0x8)
1c002268:	298000ed 	st.w	$r13,$r7,0
1c00226c:	02bffc0f 	addi.w	$r15,$r0,-1(0xfff)
1c002270:	03bffd8c 	ori	$r12,$r12,0xfff
1c002274:	2940128f 	st.h	$r15,$r20,4(0x4)
1c002278:	29401a8c 	st.h	$r12,$r20,6(0x6)
1c00227c:	58007480 	beq	$r4,$r0,116(0x74) # 1c0022f0 <core_list_init+0xf0>
1c002280:	29803066 	st.w	$r6,$r3,12(0xc)
1c002284:	2a403069 	ld.hu	$r9,$r3,12(0xc)
1c002288:	140000e8 	lu12i.w	$r8,7(0x7)
1c00228c:	0015000f 	move	$r15,$r0
1c002290:	03bffd08 	ori	$r8,$r8,0xfff
1c002294:	2980306f 	st.w	$r15,$r3,12(0xc)
1c002298:	028021d2 	addi.w	$r18,$r14,8(0x8)
1c00229c:	2a403071 	ld.hu	$r17,$r3,12(0xc)
1c0022a0:	028005ef 	addi.w	$r15,$r15,1(0x1)
1c0022a4:	02801213 	addi.w	$r19,$r16,4(0x4)
1c0022a8:	6c004654 	bgeu	$r18,$r20,68(0x44) # 1c0022ec <core_list_init+0xec>
1c0022ac:	6c004265 	bgeu	$r19,$r5,64(0x40) # 1c0022ec <core_list_init+0xec>
1c0022b0:	0015a62c 	xor	$r12,$r17,$r9
1c0022b4:	00408d8c 	slli.w	$r12,$r12,0x3
1c0022b8:	03401e31 	andi	$r17,$r17,0x7
1c0022bc:	0341e18c 	andi	$r12,$r12,0x78
1c0022c0:	298001cd 	st.w	$r13,$r14,0
1c0022c4:	0015458c 	or	$r12,$r12,$r17
1c0022c8:	298000ee 	st.w	$r14,$r7,0
1c0022cc:	0040a191 	slli.w	$r17,$r12,0x8
1c0022d0:	298011d0 	st.w	$r16,$r14,4(0x4)
1c0022d4:	0015322c 	or	$r12,$r17,$r12
1c0022d8:	001501cd 	move	$r13,$r14
1c0022dc:	29400a08 	st.h	$r8,$r16,2(0x2)
1c0022e0:	2940020c 	st.h	$r12,$r16,0
1c0022e4:	0015024e 	move	$r14,$r18
1c0022e8:	00150270 	move	$r16,$r19
1c0022ec:	5fffa88f 	bne	$r4,$r15,-88(0x3ffa8) # 1c002294 <core_list_init+0x94>
1c0022f0:	288001ac 	ld.w	$r12,$r13,0
1c0022f4:	58007580 	beq	$r12,$r0,116(0x74) # 1c002368 <core_list_init+0x168>
1c0022f8:	14000072 	lu12i.w	$r18,3(0x3)
1c0022fc:	0280140c 	addi.w	$r12,$r0,5(0x5)
1c002300:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c002304:	00213091 	div.wu	$r17,$r4,$r12
1c002308:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002310 <core_list_init+0x110>
1c00230c:	002a0007 	break	0x7
1c002310:	03bffe52 	ori	$r18,$r18,0xfff
1c002314:	50001800 	b	24(0x18) # 1c00232c <core_list_init+0x12c>
1c002318:	288001ad 	ld.w	$r13,$r13,0
1c00231c:	29400a0e 	st.h	$r14,$r16,2(0x2)
1c002320:	028005ce 	addi.w	$r14,$r14,1(0x1)
1c002324:	288001ac 	ld.w	$r12,$r13,0
1c002328:	58004180 	beq	$r12,$r0,64(0x40) # 1c002368 <core_list_init+0x168>
1c00232c:	2980306e 	st.w	$r14,$r3,12(0xc)
1c002330:	2a40306f 	ld.hu	$r15,$r3,12(0xc)
1c002334:	288011b0 	ld.w	$r16,$r13,4(0x4)
1c002338:	6bffe1d1 	bltu	$r14,$r17,-32(0x3ffe0) # 1c002318 <core_list_init+0x118>
1c00233c:	028005ec 	addi.w	$r12,$r15,1(0x1)
1c002340:	0040a18c 	slli.w	$r12,$r12,0x8
1c002344:	001599ef 	xor	$r15,$r15,$r6
1c002348:	035c018c 	andi	$r12,$r12,0x700
1c00234c:	288001ad 	ld.w	$r13,$r13,0
1c002350:	00153d8c 	or	$r12,$r12,$r15
1c002354:	0014c98c 	and	$r12,$r12,$r18
1c002358:	29400a0c 	st.h	$r12,$r16,2(0x2)
1c00235c:	288001ac 	ld.w	$r12,$r13,0
1c002360:	028005ce 	addi.w	$r14,$r14,1(0x1)
1c002364:	5fffc980 	bne	$r12,$r0,-56(0x3ffc8) # 1c00232c <core_list_init+0x12c>
1c002368:	00150006 	move	$r6,$r0
1c00236c:	1dffffe5 	pcaddu12i	$r5,-1(0xfffff)
1c002370:	029e10a5 	addi.w	$r5,$r5,1924(0x784)
1c002374:	001500e4 	move	$r4,$r7
1c002378:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00237c:	53faf7ff 	b	-1292(0xffffaf4) # 1c001e70 <core_list_mergesort>
1c002380:	001501ae 	move	$r14,$r13
1c002384:	001501f0 	move	$r16,$r15
1c002388:	0015000d 	move	$r13,$r0
1c00238c:	53fef3ff 	b	-272(0xffffef0) # 1c00227c <core_list_init+0x7c>

1c002390 <iterate>:
1c002390:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c002394:	29800079 	st.w	$r25,$r3,0
1c002398:	28807099 	ld.w	$r25,$r4,28(0x1c)
1c00239c:	29803061 	st.w	$r1,$r3,12(0xc)
1c0023a0:	29802077 	st.w	$r23,$r3,8(0x8)
1c0023a4:	29801078 	st.w	$r24,$r3,4(0x4)
1c0023a8:	2980e080 	st.w	$r0,$r4,56(0x38)
1c0023ac:	2980f080 	st.w	$r0,$r4,60(0x3c)
1c0023b0:	58005320 	beq	$r25,$r0,80(0x50) # 1c002400 <iterate+0x70>
1c0023b4:	00150097 	move	$r23,$r4
1c0023b8:	00150018 	move	$r24,$r0
1c0023bc:	03400000 	andi	$r0,$r0,0x0
1c0023c0:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0023c4:	001502e4 	move	$r4,$r23
1c0023c8:	57fbfbff 	bl	-1032(0xffffbf8) # 1c001fc0 <core_bench_list>
1c0023cc:	2a40e2e5 	ld.hu	$r5,$r23,56(0x38)
1c0023d0:	541b2000 	bl	6944(0x1b20) # 1c003ef0 <crcu16>
1c0023d4:	2940e2e4 	st.h	$r4,$r23,56(0x38)
1c0023d8:	02bffc05 	addi.w	$r5,$r0,-1(0xfff)
1c0023dc:	001502e4 	move	$r4,$r23
1c0023e0:	57fbe3ff 	bl	-1056(0xffffbe0) # 1c001fc0 <core_bench_list>
1c0023e4:	2a40e2e5 	ld.hu	$r5,$r23,56(0x38)
1c0023e8:	541b0800 	bl	6920(0x1b08) # 1c003ef0 <crcu16>
1c0023ec:	2940e2e4 	st.h	$r4,$r23,56(0x38)
1c0023f0:	5c000b00 	bne	$r24,$r0,8(0x8) # 1c0023f8 <iterate+0x68>
1c0023f4:	2940eae4 	st.h	$r4,$r23,58(0x3a)
1c0023f8:	02800718 	addi.w	$r24,$r24,1(0x1)
1c0023fc:	5fffc738 	bne	$r25,$r24,-60(0x3ffc4) # 1c0023c0 <iterate+0x30>
1c002400:	28803061 	ld.w	$r1,$r3,12(0xc)
1c002404:	28802077 	ld.w	$r23,$r3,8(0x8)
1c002408:	28801078 	ld.w	$r24,$r3,4(0x4)
1c00240c:	28800079 	ld.w	$r25,$r3,0
1c002410:	00150004 	move	$r4,$r0
1c002414:	02804063 	addi.w	$r3,$r3,16(0x10)
1c002418:	4c000020 	jirl	$r0,$r1,0
1c00241c:	03400000 	andi	$r0,$r0,0x0

1c002420 <coremark_upstream_main>:
1c002420:	02a04063 	addi.w	$r3,$r3,-2032(0x810)
1c002424:	299fb061 	st.w	$r1,$r3,2028(0x7ec)
1c002428:	299fa076 	st.w	$r22,$r3,2024(0x7e8)
1c00242c:	299f9077 	st.w	$r23,$r3,2020(0x7e4)
1c002430:	299f8078 	st.w	$r24,$r3,2016(0x7e0)
1c002434:	299f7079 	st.w	$r25,$r3,2012(0x7dc)
1c002438:	299f607a 	st.w	$r26,$r3,2008(0x7d8)
1c00243c:	299f507b 	st.w	$r27,$r3,2004(0x7d4)
1c002440:	299f407c 	st.w	$r28,$r3,2000(0x7d0)
1c002444:	299f307d 	st.w	$r29,$r3,1996(0x7cc)
1c002448:	299f207e 	st.w	$r30,$r3,1992(0x7c8)
1c00244c:	299f107f 	st.w	$r31,$r3,1988(0x7c4)
1c002450:	02be4063 	addi.w	$r3,$r3,-112(0xf90)
1c002454:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c002458:	03a0800d 	ori	$r13,$r0,0x820
1c00245c:	001039ad 	add.w	$r13,$r13,$r14
1c002460:	15ffffec 	lu12i.w	$r12,-1(0xfffff)
1c002464:	039fa186 	ori	$r6,$r12,0x7e8
1c002468:	039f9185 	ori	$r5,$r12,0x7e4
1c00246c:	001031ac 	add.w	$r12,$r13,$r12
1c002470:	2980306c 	st.w	$r12,$r3,12(0xc)
1c002474:	03a0800c 	ori	$r12,$r0,0x820
1c002478:	0010398c 	add.w	$r12,$r12,$r14
1c00247c:	00101986 	add.w	$r6,$r12,$r6
1c002480:	03a0800c 	ori	$r12,$r0,0x820
1c002484:	0010398c 	add.w	$r12,$r12,$r14
1c002488:	00101585 	add.w	$r5,$r12,$r5
1c00248c:	02817864 	addi.w	$r4,$r3,94(0x5e)
1c002490:	29805060 	st.w	$r0,$r3,20(0x14)
1c002494:	57e2ffff 	bl	-7428(0xfffe2fc) # 1c000790 <portable_init>
1c002498:	02800404 	addi.w	$r4,$r0,1(0x1)
1c00249c:	54198400 	bl	6532(0x1984) # 1c003e20 <get_seed_32>
1c0024a0:	2880306c 	ld.w	$r12,$r3,12(0xc)
1c0024a4:	295fb184 	st.h	$r4,$r12,2028(0x7ec)
1c0024a8:	02800804 	addi.w	$r4,$r0,2(0x2)
1c0024ac:	54197400 	bl	6516(0x1974) # 1c003e20 <get_seed_32>
1c0024b0:	2880306c 	ld.w	$r12,$r3,12(0xc)
1c0024b4:	295fb984 	st.h	$r4,$r12,2030(0x7ee)
1c0024b8:	02800c04 	addi.w	$r4,$r0,3(0x3)
1c0024bc:	54196400 	bl	6500(0x1964) # 1c003e20 <get_seed_32>
1c0024c0:	2880306c 	ld.w	$r12,$r3,12(0xc)
1c0024c4:	295fc184 	st.h	$r4,$r12,2032(0x7f0)
1c0024c8:	02801004 	addi.w	$r4,$r0,4(0x4)
1c0024cc:	54195400 	bl	6484(0x1954) # 1c003e20 <get_seed_32>
1c0024d0:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c0024d4:	03a0200c 	ori	$r12,$r0,0x808
1c0024d8:	0010358c 	add.w	$r12,$r12,$r13
1c0024dc:	29800184 	st.w	$r4,$r12,0
1c0024e0:	02801404 	addi.w	$r4,$r0,5(0x5)
1c0024e4:	54193c00 	bl	6460(0x193c) # 1c003e20 <get_seed_32>
1c0024e8:	58085880 	beq	$r4,$r0,2136(0x858) # 1c002d40 <coremark_upstream_main+0x920>
1c0024ec:	2880306e 	ld.w	$r14,$r3,12(0xc)
1c0024f0:	0340048d 	andi	$r13,$r4,0x1
1c0024f4:	2980206d 	st.w	$r13,$r3,8(0x8)
1c0024f8:	03a0300d 	ori	$r13,$r0,0x80c
1c0024fc:	001039ad 	add.w	$r13,$r13,$r14
1c002500:	0280406f 	addi.w	$r15,$r3,16(0x10)
1c002504:	03a0800e 	ori	$r14,$r0,0x820
1c002508:	298001a4 	st.w	$r4,$r13,0
1c00250c:	00103dce 	add.w	$r14,$r14,$r15
1c002510:	15ffffed 	lu12i.w	$r13,-1(0xfffff)
1c002514:	001035cd 	add.w	$r13,$r14,$r13
1c002518:	2980306d 	st.w	$r13,$r3,12(0xc)
1c00251c:	289fb1ad 	ld.w	$r13,$r13,2028(0x7ec)
1c002520:	0015008c 	move	$r12,$r4
1c002524:	03400486 	andi	$r6,$r4,0x1
1c002528:	5c085da0 	bne	$r13,$r0,2140(0x85c) # 1c002d84 <coremark_upstream_main+0x964>
1c00252c:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c002530:	285fc1ad 	ld.h	$r13,$r13,2032(0x7f0)
1c002534:	5808f1a0 	beq	$r13,$r0,2288(0x8f0) # 1c002e24 <coremark_upstream_main+0xa04>
1c002538:	2a40206d 	ld.hu	$r13,$r3,8(0x8)
1c00253c:	0281806f 	addi.w	$r15,$r3,96(0x60)
1c002540:	0340098e 	andi	$r14,$r12,0x2
1c002544:	0012b810 	sltu	$r16,$r0,$r14
1c002548:	2980906f 	st.w	$r15,$r3,36(0x24)
1c00254c:	29417060 	st.h	$r0,$r3,92(0x5c)
1c002550:	0340118f 	andi	$r15,$r12,0x4
1c002554:	001041ad 	add.w	$r13,$r13,$r16
1c002558:	580011e0 	beq	$r15,$r0,16(0x10) # 1c002568 <coremark_upstream_main+0x148>
1c00255c:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c002560:	2980206d 	st.w	$r13,$r3,8(0x8)
1c002564:	2a40206d 	ld.hu	$r13,$r3,8(0x8)
1c002568:	02804074 	addi.w	$r20,$r3,16(0x10)
1c00256c:	03a08011 	ori	$r17,$r0,0x820
1c002570:	15ffffef 	lu12i.w	$r15,-1(0xfffff)
1c002574:	029f4013 	addi.w	$r19,$r0,2000(0x7d0)
1c002578:	00105231 	add.w	$r17,$r17,$r20
1c00257c:	00213664 	div.wu	$r4,$r19,$r13
1c002580:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002588 <coremark_upstream_main+0x168>
1c002584:	002a0007 	break	0x7
1c002588:	00103e31 	add.w	$r17,$r17,$r15
1c00258c:	03a0100d 	ori	$r13,$r0,0x804
1c002590:	001045ad 	add.w	$r13,$r13,$r17
1c002594:	02804073 	addi.w	$r19,$r3,16(0x10)
1c002598:	298001a4 	st.w	$r4,$r13,0
1c00259c:	03a0800d 	ori	$r13,$r0,0x820
1c0025a0:	00104dad 	add.w	$r13,$r13,$r19
1c0025a4:	039fb1ef 	ori	$r15,$r15,0x7ec
1c0025a8:	00150010 	move	$r16,$r0
1c0025ac:	00150012 	move	$r18,$r0
1c0025b0:	02800414 	addi.w	$r20,$r0,1(0x1)
1c0025b4:	00103daf 	add.w	$r15,$r13,$r15
1c0025b8:	02800c13 	addi.w	$r19,$r0,3(0x3)
1c0025bc:	0017428d 	sll.w	$r13,$r20,$r16
1c0025c0:	0014b1ad 	and	$r13,$r13,$r12
1c0025c4:	5c0725a0 	bne	$r13,$r0,1828(0x724) # 1c002ce8 <coremark_upstream_main+0x8c8>
1c0025c8:	02800610 	addi.w	$r16,$r16,1(0x1)
1c0025cc:	5ffff213 	bne	$r16,$r19,-16(0x3fff0) # 1c0025bc <coremark_upstream_main+0x19c>
1c0025d0:	58004cc0 	beq	$r6,$r0,76(0x4c) # 1c00261c <coremark_upstream_main+0x1fc>
1c0025d4:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c0025d8:	03a0800d 	ori	$r13,$r0,0x820
1c0025dc:	001039ad 	add.w	$r13,$r13,$r14
1c0025e0:	15ffffec 	lu12i.w	$r12,-1(0xfffff)
1c0025e4:	001031ac 	add.w	$r12,$r13,$r12
1c0025e8:	285fb186 	ld.h	$r6,$r12,2028(0x7ec)
1c0025ec:	289fe185 	ld.w	$r5,$r12,2040(0x7f8)
1c0025f0:	2980206c 	st.w	$r12,$r3,8(0x8)
1c0025f4:	57fc0fff 	bl	-1012(0xffffc0c) # 1c002200 <core_list_init>
1c0025f8:	2880206d 	ld.w	$r13,$r3,8(0x8)
1c0025fc:	03a0300c 	ori	$r12,$r0,0x80c
1c002600:	0010358c 	add.w	$r12,$r12,$r13
1c002604:	2880018c 	ld.w	$r12,$r12,0
1c002608:	001501ae 	move	$r14,$r13
1c00260c:	03a0400d 	ori	$r13,$r0,0x810
1c002610:	001039ad 	add.w	$r13,$r13,$r14
1c002614:	298001a4 	st.w	$r4,$r13,0
1c002618:	0340098e 	andi	$r14,$r12,0x2
1c00261c:	5c0645c0 	bne	$r14,$r0,1604(0x644) # 1c002c60 <coremark_upstream_main+0x840>
1c002620:	0340118c 	andi	$r12,$r12,0x4
1c002624:	58004180 	beq	$r12,$r0,64(0x40) # 1c002664 <coremark_upstream_main+0x244>
1c002628:	03a0800d 	ori	$r13,$r0,0x820
1c00262c:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c002630:	001039ad 	add.w	$r13,$r13,$r14
1c002634:	15ffffec 	lu12i.w	$r12,-1(0xfffff)
1c002638:	001031ac 	add.w	$r12,$r13,$r12
1c00263c:	0015018d 	move	$r13,$r12
1c002640:	2980206c 	st.w	$r12,$r3,8(0x8)
1c002644:	285fb185 	ld.h	$r5,$r12,2028(0x7ec)
1c002648:	03a0000c 	ori	$r12,$r0,0x800
1c00264c:	0010358c 	add.w	$r12,$r12,$r13
1c002650:	28800186 	ld.w	$r6,$r12,0
1c002654:	03a0100c 	ori	$r12,$r0,0x804
1c002658:	0010358c 	add.w	$r12,$r12,$r13
1c00265c:	28800184 	ld.w	$r4,$r12,0
1c002660:	54116000 	bl	4448(0x1160) # 1c0037c0 <core_init_state>
1c002664:	03a0800c 	ori	$r12,$r0,0x820
1c002668:	0280406d 	addi.w	$r13,$r3,16(0x10)
1c00266c:	0010358c 	add.w	$r12,$r12,$r13
1c002670:	15fffff8 	lu12i.w	$r24,-1(0xfffff)
1c002674:	00106197 	add.w	$r23,$r12,$r24
1c002678:	03a0200c 	ori	$r12,$r0,0x808
1c00267c:	00105d8c 	add.w	$r12,$r12,$r23
1c002680:	2880018c 	ld.w	$r12,$r12,0
1c002684:	5c008180 	bne	$r12,$r0,128(0x80) # 1c002704 <coremark_upstream_main+0x2e4>
1c002688:	03a0800d 	ori	$r13,$r0,0x820
1c00268c:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c002690:	039fb318 	ori	$r24,$r24,0x7ec
1c002694:	001039ad 	add.w	$r13,$r13,$r14
1c002698:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c00269c:	02802819 	addi.w	$r25,$r0,10(0xa)
1c0026a0:	001061b8 	add.w	$r24,$r13,$r24
1c0026a4:	50000800 	b	8(0x8) # 1c0026ac <coremark_upstream_main+0x28c>
1c0026a8:	2880018c 	ld.w	$r12,$r12,0
1c0026ac:	001c658c 	mul.w	$r12,$r12,$r25
1c0026b0:	03a0200d 	ori	$r13,$r0,0x808
1c0026b4:	00105dad 	add.w	$r13,$r13,$r23
1c0026b8:	298001ac 	st.w	$r12,$r13,0
1c0026bc:	57dfd7ff 	bl	-8236(0xfffdfd4) # 1c000690 <start_time>
1c0026c0:	00150304 	move	$r4,$r24
1c0026c4:	57fccfff 	bl	-820(0xffffccc) # 1c002390 <iterate>
1c0026c8:	57e02bff 	bl	-8152(0xfffe028) # 1c0006f0 <stop_time>
1c0026cc:	57e087ff 	bl	-8060(0xfffe084) # 1c000750 <get_time>
1c0026d0:	57e0a3ff 	bl	-8032(0xfffe0a0) # 1c000770 <time_in_secs>
1c0026d4:	03a0200c 	ori	$r12,$r0,0x808
1c0026d8:	00105d8c 	add.w	$r12,$r12,$r23
1c0026dc:	5bffcc80 	beq	$r4,$r0,-52(0x3ffcc) # 1c0026a8 <coremark_upstream_main+0x288>
1c0026e0:	2880018d 	ld.w	$r13,$r12,0
1c0026e4:	0021132c 	div.wu	$r12,$r25,$r4
1c0026e8:	5c000880 	bne	$r4,$r0,8(0x8) # 1c0026f0 <coremark_upstream_main+0x2d0>
1c0026ec:	002a0007 	break	0x7
1c0026f0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0026f4:	001c358c 	mul.w	$r12,$r12,$r13
1c0026f8:	03a0200d 	ori	$r13,$r0,0x808
1c0026fc:	00105dad 	add.w	$r13,$r13,$r23
1c002700:	298001ac 	st.w	$r12,$r13,0
1c002704:	57df8fff 	bl	-8308(0xfffdf8c) # 1c000690 <start_time>
1c002708:	0280406d 	addi.w	$r13,$r3,16(0x10)
1c00270c:	03a0800c 	ori	$r12,$r0,0x820
1c002710:	0010358c 	add.w	$r12,$r12,$r13
1c002714:	15fffff7 	lu12i.w	$r23,-1(0xfffff)
1c002718:	00105d8c 	add.w	$r12,$r12,$r23
1c00271c:	2980206c 	st.w	$r12,$r3,8(0x8)
1c002720:	03a0800c 	ori	$r12,$r0,0x820
1c002724:	0010358c 	add.w	$r12,$r12,$r13
1c002728:	039fb2e4 	ori	$r4,$r23,0x7ec
1c00272c:	00101184 	add.w	$r4,$r12,$r4
1c002730:	57fc63ff 	bl	-928(0xffffc60) # 1c002390 <iterate>
1c002734:	57dfbfff 	bl	-8260(0xfffdfbc) # 1c0006f0 <stop_time>
1c002738:	57e01bff 	bl	-8168(0xfffe018) # 1c000750 <get_time>
1c00273c:	2880206c 	ld.w	$r12,$r3,8(0x8)
1c002740:	0015009e 	move	$r30,$r4
1c002744:	00150005 	move	$r5,$r0
1c002748:	285fb184 	ld.h	$r4,$r12,2028(0x7ec)
1c00274c:	54187400 	bl	6260(0x1874) # 1c003fc0 <crc16>
1c002750:	2880206c 	ld.w	$r12,$r3,8(0x8)
1c002754:	00150085 	move	$r5,$r4
1c002758:	285fb984 	ld.h	$r4,$r12,2030(0x7ee)
1c00275c:	54186400 	bl	6244(0x1864) # 1c003fc0 <crc16>
1c002760:	2880206c 	ld.w	$r12,$r3,8(0x8)
1c002764:	00150085 	move	$r5,$r4
1c002768:	285fc184 	ld.h	$r4,$r12,2032(0x7f0)
1c00276c:	54185400 	bl	6228(0x1854) # 1c003fc0 <crc16>
1c002770:	2880206d 	ld.w	$r13,$r3,8(0x8)
1c002774:	03a0100c 	ori	$r12,$r0,0x804
1c002778:	00150085 	move	$r5,$r4
1c00277c:	0010358c 	add.w	$r12,$r12,$r13
1c002780:	2880018c 	ld.w	$r12,$r12,0
1c002784:	2980206c 	st.w	$r12,$r3,8(0x8)
1c002788:	28402064 	ld.h	$r4,$r3,8(0x8)
1c00278c:	54183400 	bl	6196(0x1834) # 1c003fc0 <crc16>
1c002790:	140000ec 	lu12i.w	$r12,7(0x7)
1c002794:	03ac158c 	ori	$r12,$r12,0xb05
1c002798:	0015009a 	move	$r26,$r4
1c00279c:	5807008c 	beq	$r4,$r12,1792(0x700) # 1c002e9c <coremark_upstream_main+0xa7c>
1c0027a0:	6c049184 	bgeu	$r12,$r4,1168(0x490) # 1c002c30 <coremark_upstream_main+0x810>
1c0027a4:	1400010c 	lu12i.w	$r12,8(0x8)
1c0027a8:	03a8098c 	ori	$r12,$r12,0xa02
1c0027ac:	5807048c 	beq	$r4,$r12,1796(0x704) # 1c002eb0 <coremark_upstream_main+0xa90>
1c0027b0:	140001cc 	lu12i.w	$r12,14(0xe)
1c0027b4:	03a7d58c 	ori	$r12,$r12,0x9f5
1c0027b8:	5c05588c 	bne	$r4,$r12,1368(0x558) # 1c002d10 <coremark_upstream_main+0x8f0>
1c0027bc:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c0027c0:	02a63084 	addi.w	$r4,$r4,-1652(0x98c)
1c0027c4:	57e00fff 	bl	-8180(0xfffe00c) # 1c0007d0 <ee_printf>
1c0027c8:	02800c1b 	addi.w	$r27,$r0,3(0x3)
1c0027cc:	1c0007d9 	pcaddu12i	$r25,62(0x3e)
1c0027d0:	28a26339 	ld.w	$r25,$r25,-1896(0x898)
1c0027d4:	2880032c 	ld.w	$r12,$r25,0
1c0027d8:	00150016 	move	$r22,$r0
1c0027dc:	00150017 	move	$r23,$r0
1c0027e0:	00150018 	move	$r24,$r0
1c0027e4:	58018180 	beq	$r12,$r0,384(0x180) # 1c002964 <coremark_upstream_main+0x544>
1c0027e8:	03a0800d 	ori	$r13,$r0,0x820
1c0027ec:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c0027f0:	15ffffec 	lu12i.w	$r12,-1(0xfffff)
1c0027f4:	001039ad 	add.w	$r13,$r13,$r14
1c0027f8:	0040877b 	slli.w	$r27,$r27,0x1
1c0027fc:	1c0000bd 	pcaddu12i	$r29,5(0x5)
1c002800:	02b473bd 	addi.w	$r29,$r29,-740(0xd1c)
1c002804:	1c0000bc 	pcaddu12i	$r28,5(0x5)
1c002808:	02b4239c 	addi.w	$r28,$r28,-760(0xd08)
1c00280c:	001031ac 	add.w	$r12,$r13,$r12
1c002810:	2980206c 	st.w	$r12,$r3,8(0x8)
1c002814:	00106fbd 	add.w	$r29,$r29,$r27
1c002818:	00106f9c 	add.w	$r28,$r28,$r27
1c00281c:	50004400 	b	68(0x44) # 1c002860 <coremark_upstream_main+0x440>
1c002820:	001c32ec 	mul.w	$r12,$r23,$r12
1c002824:	2880206e 	ld.w	$r14,$r3,8(0x8)
1c002828:	1400002d 	lu12i.w	$r13,1(0x1)
1c00282c:	001031cc 	add.w	$r12,$r14,$r12
1c002830:	001031ac 	add.w	$r12,$r13,$r12
1c002834:	2a60b198 	ld.hu	$r24,$r12,-2004(0x82c)
1c002838:	00105b18 	add.w	$r24,$r24,$r22
1c00283c:	29803078 	st.w	$r24,$r3,12(0xc)
1c002840:	028006f7 	addi.w	$r23,$r23,1(0x1)
1c002844:	2a403078 	ld.hu	$r24,$r3,12(0xc)
1c002848:	29803077 	st.w	$r23,$r3,12(0xc)
1c00284c:	2a403077 	ld.hu	$r23,$r3,12(0xc)
1c002850:	2880032c 	ld.w	$r12,$r25,0
1c002854:	29803078 	st.w	$r24,$r3,12(0xc)
1c002858:	28403076 	ld.h	$r22,$r3,12(0xc)
1c00285c:	6c010aec 	bgeu	$r23,$r12,264(0x108) # 1c002964 <coremark_upstream_main+0x544>
1c002860:	0281100c 	addi.w	$r12,$r0,68(0x44)
1c002864:	001c32ec 	mul.w	$r12,$r23,$r12
1c002868:	2880206d 	ld.w	$r13,$r3,8(0x8)
1c00286c:	1400003f 	lu12i.w	$r31,1(0x1)
1c002870:	001031ac 	add.w	$r12,$r13,$r12
1c002874:	001033ff 	add.w	$r31,$r31,$r12
1c002878:	28a033ec 	ld.w	$r12,$r31,-2036(0x80c)
1c00287c:	2960b3e0 	st.h	$r0,$r31,-2004(0x82c)
1c002880:	0340058c 	andi	$r12,$r12,0x1
1c002884:	58002d80 	beq	$r12,$r0,44(0x2c) # 1c0028b0 <coremark_upstream_main+0x490>
1c002888:	2a609be6 	ld.hu	$r6,$r31,-2010(0x826)
1c00288c:	2a4003a7 	ld.hu	$r7,$r29,0
1c002890:	580020c7 	beq	$r6,$r7,32(0x20) # 1c0028b0 <coremark_upstream_main+0x490>
1c002894:	001502e5 	move	$r5,$r23
1c002898:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c00289c:	02a43084 	addi.w	$r4,$r4,-1780(0x90c)
1c0028a0:	57df33ff 	bl	-8400(0xfffdf30) # 1c0007d0 <ee_printf>
1c0028a4:	2a60b3ec 	ld.hu	$r12,$r31,-2004(0x82c)
1c0028a8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0028ac:	2960b3ec 	st.h	$r12,$r31,-2004(0x82c)
1c0028b0:	0281100c 	addi.w	$r12,$r0,68(0x44)
1c0028b4:	001c32ec 	mul.w	$r12,$r23,$r12
1c0028b8:	2880206d 	ld.w	$r13,$r3,8(0x8)
1c0028bc:	1400003f 	lu12i.w	$r31,1(0x1)
1c0028c0:	001031ac 	add.w	$r12,$r13,$r12
1c0028c4:	001033ff 	add.w	$r31,$r31,$r12
1c0028c8:	28a033ed 	ld.w	$r13,$r31,-2036(0x80c)
1c0028cc:	034009ac 	andi	$r12,$r13,0x2
1c0028d0:	58003180 	beq	$r12,$r0,48(0x30) # 1c002900 <coremark_upstream_main+0x4e0>
1c0028d4:	2a60a3e6 	ld.hu	$r6,$r31,-2008(0x828)
1c0028d8:	2a400387 	ld.hu	$r7,$r28,0
1c0028dc:	580024c7 	beq	$r6,$r7,36(0x24) # 1c002900 <coremark_upstream_main+0x4e0>
1c0028e0:	001502e5 	move	$r5,$r23
1c0028e4:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c0028e8:	02a3c084 	addi.w	$r4,$r4,-1808(0x8f0)
1c0028ec:	57dee7ff 	bl	-8476(0xfffdee4) # 1c0007d0 <ee_printf>
1c0028f0:	2a60b3ec 	ld.hu	$r12,$r31,-2004(0x82c)
1c0028f4:	28a033ed 	ld.w	$r13,$r31,-2036(0x80c)
1c0028f8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0028fc:	2960b3ec 	st.h	$r12,$r31,-2004(0x82c)
1c002900:	034011ad 	andi	$r13,$r13,0x4
1c002904:	0281100c 	addi.w	$r12,$r0,68(0x44)
1c002908:	5bff19a0 	beq	$r13,$r0,-232(0x3ff18) # 1c002820 <coremark_upstream_main+0x400>
1c00290c:	001c32ec 	mul.w	$r12,$r23,$r12
1c002910:	1c0000ad 	pcaddu12i	$r13,5(0x5)
1c002914:	02afc1ad 	addi.w	$r13,$r13,-1040(0xbf0)
1c002918:	00106dad 	add.w	$r13,$r13,$r27
1c00291c:	2a4001a7 	ld.hu	$r7,$r13,0
1c002920:	2880206d 	ld.w	$r13,$r3,8(0x8)
1c002924:	1400003f 	lu12i.w	$r31,1(0x1)
1c002928:	001031ac 	add.w	$r12,$r13,$r12
1c00292c:	001033ff 	add.w	$r31,$r31,$r12
1c002930:	2a60abe6 	ld.hu	$r6,$r31,-2006(0x82a)
1c002934:	5c038cc7 	bne	$r6,$r7,908(0x38c) # 1c002cc0 <coremark_upstream_main+0x8a0>
1c002938:	2a60b3f8 	ld.hu	$r24,$r31,-2004(0x82c)
1c00293c:	028006f7 	addi.w	$r23,$r23,1(0x1)
1c002940:	2880032c 	ld.w	$r12,$r25,0
1c002944:	00105b18 	add.w	$r24,$r24,$r22
1c002948:	29803078 	st.w	$r24,$r3,12(0xc)
1c00294c:	2a403078 	ld.hu	$r24,$r3,12(0xc)
1c002950:	29803077 	st.w	$r23,$r3,12(0xc)
1c002954:	2a403077 	ld.hu	$r23,$r3,12(0xc)
1c002958:	29803078 	st.w	$r24,$r3,12(0xc)
1c00295c:	28403076 	ld.h	$r22,$r3,12(0xc)
1c002960:	6bff02ec 	bltu	$r23,$r12,-256(0x3ff00) # 1c002860 <coremark_upstream_main+0x440>
1c002964:	54167c00 	bl	5756(0x167c) # 1c003fe0 <check_data_types>
1c002968:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c00296c:	03a0800d 	ori	$r13,$r0,0x820
1c002970:	001039ad 	add.w	$r13,$r13,$r14
1c002974:	15ffffec 	lu12i.w	$r12,-1(0xfffff)
1c002978:	001031ac 	add.w	$r12,$r13,$r12
1c00297c:	0015018d 	move	$r13,$r12
1c002980:	2980206c 	st.w	$r12,$r3,8(0x8)
1c002984:	03a0100c 	ori	$r12,$r0,0x804
1c002988:	0010358c 	add.w	$r12,$r12,$r13
1c00298c:	28800185 	ld.w	$r5,$r12,0
1c002990:	00101318 	add.w	$r24,$r24,$r4
1c002994:	29803078 	st.w	$r24,$r3,12(0xc)
1c002998:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c00299c:	02a28084 	addi.w	$r4,$r4,-1888(0x8a0)
1c0029a0:	2a403078 	ld.hu	$r24,$r3,12(0xc)
1c0029a4:	57de2fff 	bl	-8660(0xfffde2c) # 1c0007d0 <ee_printf>
1c0029a8:	001503c5 	move	$r5,$r30
1c0029ac:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c0029b0:	02a29084 	addi.w	$r4,$r4,-1884(0x8a4)
1c0029b4:	57de1fff 	bl	-8676(0xfffde1c) # 1c0007d0 <ee_printf>
1c0029b8:	001503c4 	move	$r4,$r30
1c0029bc:	57ddb7ff 	bl	-8780(0xfffddb4) # 1c000770 <time_in_secs>
1c0029c0:	00150085 	move	$r5,$r4
1c0029c4:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c0029c8:	02a29084 	addi.w	$r4,$r4,-1884(0x8a4)
1c0029cc:	57de07ff 	bl	-8700(0xfffde04) # 1c0007d0 <ee_printf>
1c0029d0:	001503c4 	move	$r4,$r30
1c0029d4:	57dd9fff 	bl	-8804(0xfffdd9c) # 1c000770 <time_in_secs>
1c0029d8:	5c048880 	bne	$r4,$r0,1160(0x488) # 1c002e60 <coremark_upstream_main+0xa40>
1c0029dc:	001503c4 	move	$r4,$r30
1c0029e0:	57dd93ff 	bl	-8816(0xfffdd90) # 1c000770 <time_in_secs>
1c0029e4:	0280240c 	addi.w	$r12,$r0,9(0x9)
1c0029e8:	6c046184 	bgeu	$r12,$r4,1120(0x460) # 1c002e48 <coremark_upstream_main+0xa28>
1c0029ec:	0280406f 	addi.w	$r15,$r3,16(0x10)
1c0029f0:	03a0800e 	ori	$r14,$r0,0x820
1c0029f4:	00103dce 	add.w	$r14,$r14,$r15
1c0029f8:	15ffffed 	lu12i.w	$r13,-1(0xfffff)
1c0029fc:	29802078 	st.w	$r24,$r3,8(0x8)
1c002a00:	001035cd 	add.w	$r13,$r14,$r13
1c002a04:	001501ae 	move	$r14,$r13
1c002a08:	28402078 	ld.h	$r24,$r3,8(0x8)
1c002a0c:	2980206d 	st.w	$r13,$r3,8(0x8)
1c002a10:	03a0200d 	ori	$r13,$r0,0x808
1c002a14:	001039ad 	add.w	$r13,$r13,$r14
1c002a18:	2880032c 	ld.w	$r12,$r25,0
1c002a1c:	288001a5 	ld.w	$r5,$r13,0
1c002a20:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c002a24:	02a2e084 	addi.w	$r4,$r4,-1864(0x8b8)
1c002a28:	001c30a5 	mul.w	$r5,$r5,$r12
1c002a2c:	57dda7ff 	bl	-8796(0xfffdda4) # 1c0007d0 <ee_printf>
1c002a30:	1c0000a5 	pcaddu12i	$r5,5(0x5)
1c002a34:	02a300a5 	addi.w	$r5,$r5,-1856(0x8c0)
1c002a38:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c002a3c:	02a31084 	addi.w	$r4,$r4,-1852(0x8c4)
1c002a40:	57dd93ff 	bl	-8816(0xfffdd90) # 1c0007d0 <ee_printf>
1c002a44:	1c0000a5 	pcaddu12i	$r5,5(0x5)
1c002a48:	02a340a5 	addi.w	$r5,$r5,-1840(0x8d0)
1c002a4c:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c002a50:	02a41084 	addi.w	$r4,$r4,-1788(0x904)
1c002a54:	57dd7fff 	bl	-8836(0xfffdd7c) # 1c0007d0 <ee_printf>
1c002a58:	1c0000a5 	pcaddu12i	$r5,5(0x5)
1c002a5c:	02a440a5 	addi.w	$r5,$r5,-1776(0x910)
1c002a60:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c002a64:	02a48084 	addi.w	$r4,$r4,-1760(0x920)
1c002a68:	57dd6bff 	bl	-8856(0xfffdd68) # 1c0007d0 <ee_printf>
1c002a6c:	00150345 	move	$r5,$r26
1c002a70:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c002a74:	02a4a084 	addi.w	$r4,$r4,-1752(0x928)
1c002a78:	57dd5bff 	bl	-8872(0xfffdd58) # 1c0007d0 <ee_printf>
1c002a7c:	2880206d 	ld.w	$r13,$r3,8(0x8)
1c002a80:	03a0300c 	ori	$r12,$r0,0x80c
1c002a84:	0010358c 	add.w	$r12,$r12,$r13
1c002a88:	2880018d 	ld.w	$r13,$r12,0
1c002a8c:	034005ac 	andi	$r12,$r13,0x1
1c002a90:	58029580 	beq	$r12,$r0,660(0x294) # 1c002d24 <coremark_upstream_main+0x904>
1c002a94:	2880032c 	ld.w	$r12,$r25,0
1c002a98:	00150017 	move	$r23,$r0
1c002a9c:	2880207a 	ld.w	$r26,$r3,8(0x8)
1c002aa0:	0281101d 	addi.w	$r29,$r0,68(0x44)
1c002aa4:	1400003c 	lu12i.w	$r28,1(0x1)
1c002aa8:	1c0000bb 	pcaddu12i	$r27,5(0x5)
1c002aac:	02a4337b 	addi.w	$r27,$r27,-1780(0x90c)
1c002ab0:	58012980 	beq	$r12,$r0,296(0x128) # 1c002bd8 <coremark_upstream_main+0x7b8>
1c002ab4:	001c76ec 	mul.w	$r12,$r23,$r29
1c002ab8:	001502e5 	move	$r5,$r23
1c002abc:	00150364 	move	$r4,$r27
1c002ac0:	028006f7 	addi.w	$r23,$r23,1(0x1)
1c002ac4:	0010334c 	add.w	$r12,$r26,$r12
1c002ac8:	0010338c 	add.w	$r12,$r28,$r12
1c002acc:	2a609986 	ld.hu	$r6,$r12,-2010(0x826)
1c002ad0:	57dd03ff 	bl	-8960(0xfffdd00) # 1c0007d0 <ee_printf>
1c002ad4:	29802077 	st.w	$r23,$r3,8(0x8)
1c002ad8:	2880032c 	ld.w	$r12,$r25,0
1c002adc:	2a402077 	ld.hu	$r23,$r3,8(0x8)
1c002ae0:	6bffd6ec 	bltu	$r23,$r12,-44(0x3ffd4) # 1c002ab4 <coremark_upstream_main+0x694>
1c002ae4:	03a0300d 	ori	$r13,$r0,0x80c
1c002ae8:	001069ad 	add.w	$r13,$r13,$r26
1c002aec:	288001ad 	ld.w	$r13,$r13,0
1c002af0:	034009ae 	andi	$r14,$r13,0x2
1c002af4:	580079c0 	beq	$r14,$r0,120(0x78) # 1c002b6c <coremark_upstream_main+0x74c>
1c002af8:	5800e180 	beq	$r12,$r0,224(0xe0) # 1c002bd8 <coremark_upstream_main+0x7b8>
1c002afc:	03a0800d 	ori	$r13,$r0,0x820
1c002b00:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c002b04:	15ffffec 	lu12i.w	$r12,-1(0xfffff)
1c002b08:	001039ad 	add.w	$r13,$r13,$r14
1c002b0c:	001031ac 	add.w	$r12,$r13,$r12
1c002b10:	00150017 	move	$r23,$r0
1c002b14:	0281101c 	addi.w	$r28,$r0,68(0x44)
1c002b18:	1400003b 	lu12i.w	$r27,1(0x1)
1c002b1c:	2980306c 	st.w	$r12,$r3,12(0xc)
1c002b20:	1c0000ba 	pcaddu12i	$r26,5(0x5)
1c002b24:	02a2c35a 	addi.w	$r26,$r26,-1872(0x8b0)
1c002b28:	001c72ec 	mul.w	$r12,$r23,$r28
1c002b2c:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c002b30:	001502e5 	move	$r5,$r23
1c002b34:	00150344 	move	$r4,$r26
1c002b38:	028006f7 	addi.w	$r23,$r23,1(0x1)
1c002b3c:	001031ac 	add.w	$r12,$r13,$r12
1c002b40:	0010336c 	add.w	$r12,$r27,$r12
1c002b44:	2a60a186 	ld.hu	$r6,$r12,-2008(0x828)
1c002b48:	57dc8bff 	bl	-9080(0xfffdc88) # 1c0007d0 <ee_printf>
1c002b4c:	29802077 	st.w	$r23,$r3,8(0x8)
1c002b50:	2880032c 	ld.w	$r12,$r25,0
1c002b54:	2a402077 	ld.hu	$r23,$r3,8(0x8)
1c002b58:	6bffd2ec 	bltu	$r23,$r12,-48(0x3ffd0) # 1c002b28 <coremark_upstream_main+0x708>
1c002b5c:	2880306e 	ld.w	$r14,$r3,12(0xc)
1c002b60:	03a0300d 	ori	$r13,$r0,0x80c
1c002b64:	001039ad 	add.w	$r13,$r13,$r14
1c002b68:	288001ad 	ld.w	$r13,$r13,0
1c002b6c:	034011ad 	andi	$r13,$r13,0x4
1c002b70:	5c0245a0 	bne	$r13,$r0,580(0x244) # 1c002db4 <coremark_upstream_main+0x994>
1c002b74:	58006580 	beq	$r12,$r0,100(0x64) # 1c002bd8 <coremark_upstream_main+0x7b8>
1c002b78:	03a0800d 	ori	$r13,$r0,0x820
1c002b7c:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c002b80:	15ffffec 	lu12i.w	$r12,-1(0xfffff)
1c002b84:	001039ad 	add.w	$r13,$r13,$r14
1c002b88:	001031ac 	add.w	$r12,$r13,$r12
1c002b8c:	00150017 	move	$r23,$r0
1c002b90:	0281101c 	addi.w	$r28,$r0,68(0x44)
1c002b94:	1400003b 	lu12i.w	$r27,1(0x1)
1c002b98:	2980306c 	st.w	$r12,$r3,12(0xc)
1c002b9c:	1c0000ba 	pcaddu12i	$r26,5(0x5)
1c002ba0:	02a1b35a 	addi.w	$r26,$r26,-1940(0x86c)
1c002ba4:	001c72ec 	mul.w	$r12,$r23,$r28
1c002ba8:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c002bac:	001502e5 	move	$r5,$r23
1c002bb0:	00150344 	move	$r4,$r26
1c002bb4:	028006f7 	addi.w	$r23,$r23,1(0x1)
1c002bb8:	001031ac 	add.w	$r12,$r13,$r12
1c002bbc:	0010336c 	add.w	$r12,$r27,$r12
1c002bc0:	2a609186 	ld.hu	$r6,$r12,-2012(0x824)
1c002bc4:	57dc0fff 	bl	-9204(0xfffdc0c) # 1c0007d0 <ee_printf>
1c002bc8:	29802077 	st.w	$r23,$r3,8(0x8)
1c002bcc:	2880032c 	ld.w	$r12,$r25,0
1c002bd0:	2a402077 	ld.hu	$r23,$r3,8(0x8)
1c002bd4:	6bffd2ec 	bltu	$r23,$r12,-48(0x3ffd0) # 1c002ba4 <coremark_upstream_main+0x784>
1c002bd8:	58026300 	beq	$r24,$r0,608(0x260) # 1c002e38 <coremark_upstream_main+0xa18>
1c002bdc:	64023818 	bge	$r0,$r24,568(0x238) # 1c002e14 <coremark_upstream_main+0x9f4>
1c002be0:	1c0000a4 	pcaddu12i	$r4,5(0x5)
1c002be4:	02a24084 	addi.w	$r4,$r4,-1904(0x890)
1c002be8:	57dbebff 	bl	-9240(0xfffdbe8) # 1c0007d0 <ee_printf>
1c002bec:	02817864 	addi.w	$r4,$r3,94(0x5e)
1c002bf0:	57dbd3ff 	bl	-9264(0xfffdbd0) # 1c0007c0 <portable_fini>
1c002bf4:	0281c063 	addi.w	$r3,$r3,112(0x70)
1c002bf8:	289fb061 	ld.w	$r1,$r3,2028(0x7ec)
1c002bfc:	00150004 	move	$r4,$r0
1c002c00:	289fa076 	ld.w	$r22,$r3,2024(0x7e8)
1c002c04:	289f9077 	ld.w	$r23,$r3,2020(0x7e4)
1c002c08:	289f8078 	ld.w	$r24,$r3,2016(0x7e0)
1c002c0c:	289f7079 	ld.w	$r25,$r3,2012(0x7dc)
1c002c10:	289f607a 	ld.w	$r26,$r3,2008(0x7d8)
1c002c14:	289f507b 	ld.w	$r27,$r3,2004(0x7d4)
1c002c18:	289f407c 	ld.w	$r28,$r3,2000(0x7d0)
1c002c1c:	289f307d 	ld.w	$r29,$r3,1996(0x7cc)
1c002c20:	289f207e 	ld.w	$r30,$r3,1992(0x7c8)
1c002c24:	289f107f 	ld.w	$r31,$r3,1988(0x7c4)
1c002c28:	029fc063 	addi.w	$r3,$r3,2032(0x7f0)
1c002c2c:	4c000020 	jirl	$r0,$r1,0
1c002c30:	1400002c 	lu12i.w	$r12,1(0x1)
1c002c34:	03a3c98c 	ori	$r12,$r12,0x8f2
1c002c38:	58028c8c 	beq	$r4,$r12,652(0x28c) # 1c002ec4 <coremark_upstream_main+0xaa4>
1c002c3c:	1400008c 	lu12i.w	$r12,4(0x4)
1c002c40:	03babd8c 	ori	$r12,$r12,0xeaf
1c002c44:	5c00cc8c 	bne	$r4,$r12,204(0xcc) # 1c002d10 <coremark_upstream_main+0x8f0>
1c002c48:	1c000084 	pcaddu12i	$r4,4(0x4)
1c002c4c:	02933084 	addi.w	$r4,$r4,1228(0x4cc)
1c002c50:	57db83ff 	bl	-9344(0xfffdb80) # 1c0007d0 <ee_printf>
1c002c54:	0280081b 	addi.w	$r27,$r0,2(0x2)
1c002c58:	53fb77ff 	b	-1164(0xffffb74) # 1c0027cc <coremark_upstream_main+0x3ac>
1c002c5c:	03400000 	andi	$r0,$r0,0x0
1c002c60:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c002c64:	03a0800d 	ori	$r13,$r0,0x820
1c002c68:	001039ad 	add.w	$r13,$r13,$r14
1c002c6c:	15ffffec 	lu12i.w	$r12,-1(0xfffff)
1c002c70:	001031ac 	add.w	$r12,$r13,$r12
1c002c74:	2980206c 	st.w	$r12,$r3,8(0x8)
1c002c78:	2880206d 	ld.w	$r13,$r3,8(0x8)
1c002c7c:	285fb98c 	ld.h	$r12,$r12,2030(0x7ee)
1c002c80:	02811067 	addi.w	$r7,$r3,68(0x44)
1c002c84:	285fb1a6 	ld.h	$r6,$r13,2028(0x7ec)
1c002c88:	001501ae 	move	$r14,$r13
1c002c8c:	289ff1a5 	ld.w	$r5,$r13,2044(0x7fc)
1c002c90:	03a0100d 	ori	$r13,$r0,0x804
1c002c94:	001039ad 	add.w	$r13,$r13,$r14
1c002c98:	288001a4 	ld.w	$r4,$r13,0
1c002c9c:	0040c18c 	slli.w	$r12,$r12,0x10
1c002ca0:	00151986 	or	$r6,$r12,$r6
1c002ca4:	54023c00 	bl	572(0x23c) # 1c002ee0 <core_init_matrix>
1c002ca8:	2880206d 	ld.w	$r13,$r3,8(0x8)
1c002cac:	03a0300c 	ori	$r12,$r0,0x80c
1c002cb0:	0010358c 	add.w	$r12,$r12,$r13
1c002cb4:	2880018c 	ld.w	$r12,$r12,0
1c002cb8:	53f96bff 	b	-1688(0xffff968) # 1c002620 <coremark_upstream_main+0x200>
1c002cbc:	03400000 	andi	$r0,$r0,0x0
1c002cc0:	001502e5 	move	$r5,$r23
1c002cc4:	1c000084 	pcaddu12i	$r4,4(0x4)
1c002cc8:	02951084 	addi.w	$r4,$r4,1348(0x544)
1c002ccc:	57db07ff 	bl	-9468(0xfffdb04) # 1c0007d0 <ee_printf>
1c002cd0:	2a60b3ec 	ld.hu	$r12,$r31,-2004(0x82c)
1c002cd4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002cd8:	2980306c 	st.w	$r12,$r3,12(0xc)
1c002cdc:	2a403078 	ld.hu	$r24,$r3,12(0xc)
1c002ce0:	2960b3f8 	st.h	$r24,$r31,-2004(0x82c)
1c002ce4:	53fb57ff 	b	-1196(0xffffb54) # 1c002838 <coremark_upstream_main+0x418>
1c002ce8:	001c1247 	mul.w	$r7,$r18,$r4
1c002cec:	289fd225 	ld.w	$r5,$r17,2036(0x7f4)
1c002cf0:	02800652 	addi.w	$r18,$r18,1(0x1)
1c002cf4:	00408a0d 	slli.w	$r13,$r16,0x2
1c002cf8:	29802072 	st.w	$r18,$r3,8(0x8)
1c002cfc:	001035ed 	add.w	$r13,$r15,$r13
1c002d00:	2a402072 	ld.hu	$r18,$r3,8(0x8)
1c002d04:	00101ca5 	add.w	$r5,$r5,$r7
1c002d08:	298031a5 	st.w	$r5,$r13,12(0xc)
1c002d0c:	53f8bfff 	b	-1860(0xffff8bc) # 1c0025c8 <coremark_upstream_main+0x1a8>
1c002d10:	140001f8 	lu12i.w	$r24,15(0xf)
1c002d14:	1c0007b9 	pcaddu12i	$r25,61(0x3d)
1c002d18:	288d4339 	ld.w	$r25,$r25,848(0x350)
1c002d1c:	03bfff18 	ori	$r24,$r24,0xfff
1c002d20:	53fc47ff 	b	-956(0xffffc44) # 1c002964 <coremark_upstream_main+0x544>
1c002d24:	034009ae 	andi	$r14,$r13,0x2
1c002d28:	2880032c 	ld.w	$r12,$r25,0
1c002d2c:	5ffdcdc0 	bne	$r14,$r0,-564(0x3fdcc) # 1c002af8 <coremark_upstream_main+0x6d8>
1c002d30:	034011ad 	andi	$r13,$r13,0x4
1c002d34:	5bfe41a0 	beq	$r13,$r0,-448(0x3fe40) # 1c002b74 <coremark_upstream_main+0x754>
1c002d38:	50007c00 	b	124(0x7c) # 1c002db4 <coremark_upstream_main+0x994>
1c002d3c:	03400000 	andi	$r0,$r0,0x0
1c002d40:	2880306f 	ld.w	$r15,$r3,12(0xc)
1c002d44:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c002d48:	2980206e 	st.w	$r14,$r3,8(0x8)
1c002d4c:	03a0300e 	ori	$r14,$r0,0x80c
1c002d50:	00103dce 	add.w	$r14,$r14,$r15
1c002d54:	02801c0d 	addi.w	$r13,$r0,7(0x7)
1c002d58:	298001cd 	st.w	$r13,$r14,0
1c002d5c:	0280406f 	addi.w	$r15,$r3,16(0x10)
1c002d60:	03a0800e 	ori	$r14,$r0,0x820
1c002d64:	15ffffed 	lu12i.w	$r13,-1(0xfffff)
1c002d68:	00103dce 	add.w	$r14,$r14,$r15
1c002d6c:	001035cd 	add.w	$r13,$r14,$r13
1c002d70:	2980306d 	st.w	$r13,$r3,12(0xc)
1c002d74:	289fb1ad 	ld.w	$r13,$r13,2028(0x7ec)
1c002d78:	02800406 	addi.w	$r6,$r0,1(0x1)
1c002d7c:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c002d80:	5bf7ada0 	beq	$r13,$r0,-2132(0x3f7ac) # 1c00252c <coremark_upstream_main+0x10c>
1c002d84:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c002d88:	5ff7b1ae 	bne	$r13,$r14,-2128(0x3f7b0) # 1c002538 <coremark_upstream_main+0x118>
1c002d8c:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c002d90:	285fc1ad 	ld.h	$r13,$r13,2032(0x7f0)
1c002d94:	5ff7a5a0 	bne	$r13,$r0,-2140(0x3f7a4) # 1c002538 <coremark_upstream_main+0x118>
1c002d98:	2880306f 	ld.w	$r15,$r3,12(0xc)
1c002d9c:	14682a6d 	lu12i.w	$r13,213331(0x34153)
1c002da0:	0281980e 	addi.w	$r14,$r0,102(0x66)
1c002da4:	039055ad 	ori	$r13,$r13,0x415
1c002da8:	295fc1ee 	st.h	$r14,$r15,2032(0x7f0)
1c002dac:	2980706d 	st.w	$r13,$r3,28(0x1c)
1c002db0:	53f78bff 	b	-2168(0xffff788) # 1c002538 <coremark_upstream_main+0x118>
1c002db4:	03a0800d 	ori	$r13,$r0,0x820
1c002db8:	0280406e 	addi.w	$r14,$r3,16(0x10)
1c002dbc:	15fffffa 	lu12i.w	$r26,-1(0xfffff)
1c002dc0:	001039ad 	add.w	$r13,$r13,$r14
1c002dc4:	00150017 	move	$r23,$r0
1c002dc8:	0281101d 	addi.w	$r29,$r0,68(0x44)
1c002dcc:	1400003c 	lu12i.w	$r28,1(0x1)
1c002dd0:	001069ba 	add.w	$r26,$r13,$r26
1c002dd4:	1c00009b 	pcaddu12i	$r27,4(0x4)
1c002dd8:	0298637b 	addi.w	$r27,$r27,1560(0x618)
1c002ddc:	5bfdfd80 	beq	$r12,$r0,-516(0x3fdfc) # 1c002bd8 <coremark_upstream_main+0x7b8>
1c002de0:	001c76ec 	mul.w	$r12,$r23,$r29
1c002de4:	001502e5 	move	$r5,$r23
1c002de8:	00150364 	move	$r4,$r27
1c002dec:	028006f7 	addi.w	$r23,$r23,1(0x1)
1c002df0:	0010334c 	add.w	$r12,$r26,$r12
1c002df4:	0010338c 	add.w	$r12,$r28,$r12
1c002df8:	2a60a986 	ld.hu	$r6,$r12,-2006(0x82a)
1c002dfc:	57d9d7ff 	bl	-9772(0xfffd9d4) # 1c0007d0 <ee_printf>
1c002e00:	29802077 	st.w	$r23,$r3,8(0x8)
1c002e04:	2880032c 	ld.w	$r12,$r25,0
1c002e08:	2a402077 	ld.hu	$r23,$r3,8(0x8)
1c002e0c:	6bffd6ec 	bltu	$r23,$r12,-44(0x3ffd4) # 1c002de0 <coremark_upstream_main+0x9c0>
1c002e10:	53fd67ff 	b	-668(0xffffd64) # 1c002b74 <coremark_upstream_main+0x754>
1c002e14:	1c000084 	pcaddu12i	$r4,4(0x4)
1c002e18:	0299c084 	addi.w	$r4,$r4,1648(0x670)
1c002e1c:	57d9b7ff 	bl	-9804(0xfffd9b4) # 1c0007d0 <ee_printf>
1c002e20:	53fdcfff 	b	-564(0xffffdcc) # 1c002bec <coremark_upstream_main+0x7cc>
1c002e24:	2880306e 	ld.w	$r14,$r3,12(0xc)
1c002e28:	0281980d 	addi.w	$r13,$r0,102(0x66)
1c002e2c:	29807060 	st.w	$r0,$r3,28(0x1c)
1c002e30:	295fc1cd 	st.h	$r13,$r14,2032(0x7f0)
1c002e34:	53f707ff 	b	-2300(0xffff704) # 1c002538 <coremark_upstream_main+0x118>
1c002e38:	1c000084 	pcaddu12i	$r4,4(0x4)
1c002e3c:	0297b084 	addi.w	$r4,$r4,1516(0x5ec)
1c002e40:	57d993ff 	bl	-9840(0xfffd990) # 1c0007d0 <ee_printf>
1c002e44:	53fdabff 	b	-600(0xffffda8) # 1c002bec <coremark_upstream_main+0x7cc>
1c002e48:	1c000084 	pcaddu12i	$r4,4(0x4)
1c002e4c:	02914084 	addi.w	$r4,$r4,1104(0x450)
1c002e50:	57d983ff 	bl	-9856(0xfffd980) # 1c0007d0 <ee_printf>
1c002e54:	02800718 	addi.w	$r24,$r24,1(0x1)
1c002e58:	53fb97ff 	b	-1132(0xffffb94) # 1c0029ec <coremark_upstream_main+0x5cc>
1c002e5c:	03400000 	andi	$r0,$r0,0x0
1c002e60:	2880206d 	ld.w	$r13,$r3,8(0x8)
1c002e64:	03a0200c 	ori	$r12,$r0,0x808
1c002e68:	28800325 	ld.w	$r5,$r25,0
1c002e6c:	0010358c 	add.w	$r12,$r12,$r13
1c002e70:	28800197 	ld.w	$r23,$r12,0
1c002e74:	001503c4 	move	$r4,$r30
1c002e78:	001c16f7 	mul.w	$r23,$r23,$r5
1c002e7c:	57d8f7ff 	bl	-9996(0xfffd8f4) # 1c000770 <time_in_secs>
1c002e80:	002112e5 	div.wu	$r5,$r23,$r4
1c002e84:	5c000880 	bne	$r4,$r0,8(0x8) # 1c002e8c <coremark_upstream_main+0xa6c>
1c002e88:	002a0007 	break	0x7
1c002e8c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c002e90:	028fd084 	addi.w	$r4,$r4,1012(0x3f4)
1c002e94:	57d93fff 	bl	-9924(0xfffd93c) # 1c0007d0 <ee_printf>
1c002e98:	53fb47ff 	b	-1212(0xffffb44) # 1c0029dc <coremark_upstream_main+0x5bc>
1c002e9c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c002ea0:	02893084 	addi.w	$r4,$r4,588(0x24c)
1c002ea4:	57d92fff 	bl	-9940(0xfffd92c) # 1c0007d0 <ee_printf>
1c002ea8:	0280041b 	addi.w	$r27,$r0,1(0x1)
1c002eac:	53f923ff 	b	-1760(0xffff920) # 1c0027cc <coremark_upstream_main+0x3ac>
1c002eb0:	1c000084 	pcaddu12i	$r4,4(0x4)
1c002eb4:	02882084 	addi.w	$r4,$r4,520(0x208)
1c002eb8:	57d91bff 	bl	-9960(0xfffd918) # 1c0007d0 <ee_printf>
1c002ebc:	0015001b 	move	$r27,$r0
1c002ec0:	53f90fff 	b	-1780(0xffff90c) # 1c0027cc <coremark_upstream_main+0x3ac>
1c002ec4:	1c000084 	pcaddu12i	$r4,4(0x4)
1c002ec8:	028ad084 	addi.w	$r4,$r4,692(0x2b4)
1c002ecc:	57d907ff 	bl	-9980(0xfffd904) # 1c0007d0 <ee_printf>
1c002ed0:	0280101b 	addi.w	$r27,$r0,4(0x4)
1c002ed4:	53f8fbff 	b	-1800(0xffff8f8) # 1c0027cc <coremark_upstream_main+0x3ac>
1c002ed8:	03400000 	andi	$r0,$r0,0x0
1c002edc:	03400000 	andi	$r0,$r0,0x0

1c002ee0 <core_init_matrix>:
1c002ee0:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002ee4:	29807077 	st.w	$r23,$r3,28(0x1c)
1c002ee8:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c002ef0 <core_init_matrix+0x10>
1c002eec:	02800406 	addi.w	$r6,$r0,1(0x1)
1c002ef0:	02bffca9 	addi.w	$r9,$r5,-1(0xfff)
1c002ef4:	02bff00c 	addi.w	$r12,$r0,-4(0xffc)
1c002ef8:	0014b129 	and	$r9,$r9,$r12
1c002efc:	00150012 	move	$r18,$r0
1c002f00:	0280112a 	addi.w	$r10,$r9,4(0x4)
1c002f04:	5c001080 	bne	$r4,$r0,16(0x10) # 1c002f14 <core_init_matrix+0x34>
1c002f08:	5000dc00 	b	220(0xdc) # 1c002fe4 <core_init_matrix+0x104>
1c002f0c:	03400000 	andi	$r0,$r0,0x0
1c002f10:	001501b2 	move	$r18,$r13
1c002f14:	0280064d 	addi.w	$r13,$r18,1(0x1)
1c002f18:	001c35ac 	mul.w	$r12,$r13,$r13
1c002f1c:	00408d8c 	slli.w	$r12,$r12,0x3
1c002f20:	6bfff184 	bltu	$r12,$r4,-16(0x3fff0) # 1c002f10 <core_init_matrix+0x30>
1c002f24:	001c4a48 	mul.w	$r8,$r18,$r18
1c002f28:	00150257 	move	$r23,$r18
1c002f2c:	00408508 	slli.w	$r8,$r8,0x1
1c002f30:	00102149 	add.w	$r9,$r10,$r8
1c002f34:	58007e40 	beq	$r18,$r0,124(0x7c) # 1c002fb0 <core_init_matrix+0xd0>
1c002f38:	0040864b 	slli.w	$r11,$r18,0x1
1c002f3c:	00150125 	move	$r5,$r9
1c002f40:	00150004 	move	$r4,$r0
1c002f44:	0280040f 	addi.w	$r15,$r0,1(0x1)
1c002f48:	00112554 	sub.w	$r20,$r10,$r9
1c002f4c:	14000213 	lu12i.w	$r19,16(0x10)
1c002f50:	001500ae 	move	$r14,$r5
1c002f54:	00150010 	move	$r16,$r0
1c002f58:	001c3ccc 	mul.w	$r12,$r6,$r15
1c002f5c:	2980306f 	st.w	$r15,$r3,12(0xc)
1c002f60:	00103a91 	add.w	$r17,$r20,$r14
1c002f64:	028009ce 	addi.w	$r14,$r14,2(0x2)
1c002f68:	02800610 	addi.w	$r16,$r16,1(0x1)
1c002f6c:	028005ef 	addi.w	$r15,$r15,1(0x1)
1c002f70:	0020cd86 	mod.w	$r6,$r12,$r19
1c002f74:	5c000a60 	bne	$r19,$r0,8(0x8) # 1c002f7c <core_init_matrix+0x9c>
1c002f78:	002a0007 	break	0x7
1c002f7c:	2a40306c 	ld.hu	$r12,$r3,12(0xc)
1c002f80:	0010198d 	add.w	$r13,$r12,$r6
1c002f84:	2980306d 	st.w	$r13,$r3,12(0xc)
1c002f88:	2a40306d 	ld.hu	$r13,$r3,12(0xc)
1c002f8c:	001031ac 	add.w	$r12,$r13,$r12
1c002f90:	2980306c 	st.w	$r12,$r3,12(0xc)
1c002f94:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c002f98:	297ff9cd 	st.h	$r13,$r14,-2(0xffe)
1c002f9c:	2940022c 	st.h	$r12,$r17,0
1c002fa0:	6bffba12 	bltu	$r16,$r18,-72(0x3ffb8) # 1c002f58 <core_init_matrix+0x78>
1c002fa4:	02800484 	addi.w	$r4,$r4,1(0x1)
1c002fa8:	00102ca5 	add.w	$r5,$r5,$r11
1c002fac:	6bffa492 	bltu	$r4,$r18,-92(0x3ffa4) # 1c002f50 <core_init_matrix+0x70>
1c002fb0:	0010212c 	add.w	$r12,$r9,$r8
1c002fb4:	02bff00d 	addi.w	$r13,$r0,-4(0xffc)
1c002fb8:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c002fbc:	0014b58c 	and	$r12,$r12,$r13
1c002fc0:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c002fc4:	298000f7 	st.w	$r23,$r7,0
1c002fc8:	298010ea 	st.w	$r10,$r7,4(0x4)
1c002fcc:	298020e9 	st.w	$r9,$r7,8(0x8)
1c002fd0:	298030ec 	st.w	$r12,$r7,12(0xc)
1c002fd4:	28807077 	ld.w	$r23,$r3,28(0x1c)
1c002fd8:	00150244 	move	$r4,$r18
1c002fdc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002fe0:	4c000020 	jirl	$r0,$r1,0
1c002fe4:	02801929 	addi.w	$r9,$r9,6(0x6)
1c002fe8:	02bffc17 	addi.w	$r23,$r0,-1(0xfff)
1c002fec:	02bffc12 	addi.w	$r18,$r0,-1(0xfff)
1c002ff0:	02800808 	addi.w	$r8,$r0,2(0x2)
1c002ff4:	53ff47ff 	b	-188(0xfffff44) # 1c002f38 <core_init_matrix+0x58>
1c002ff8:	03400000 	andi	$r0,$r0,0x0
1c002ffc:	03400000 	andi	$r0,$r0,0x0

1c003000 <matrix_sum>:
1c003000:	58009480 	beq	$r4,$r0,148(0x94) # 1c003094 <matrix_sum+0x94>
1c003004:	00150087 	move	$r7,$r4
1c003008:	00408892 	slli.w	$r18,$r4,0x2
1c00300c:	02bfe00c 	addi.w	$r12,$r0,-8(0xff8)
1c003010:	001048b2 	add.w	$r18,$r5,$r18
1c003014:	001c30e5 	mul.w	$r5,$r7,$r12
1c003018:	02bff008 	addi.w	$r8,$r0,-4(0xffc)
1c00301c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003020:	00150013 	move	$r19,$r0
1c003024:	0015000f 	move	$r15,$r0
1c003028:	0015000e 	move	$r14,$r0
1c00302c:	001c2088 	mul.w	$r8,$r4,$r8
1c003030:	00150004 	move	$r4,$r0
1c003034:	00104914 	add.w	$r20,$r8,$r18
1c003038:	0015028c 	move	$r12,$r20
1c00303c:	03400000 	andi	$r0,$r0,0x0
1c003040:	2880018d 	ld.w	$r13,$r12,0
1c003044:	29803064 	st.w	$r4,$r3,12(0xc)
1c003048:	2a403064 	ld.hu	$r4,$r3,12(0xc)
1c00304c:	001235f0 	slt	$r16,$r15,$r13
1c003050:	001035ce 	add.w	$r14,$r14,$r13
1c003054:	02802891 	addi.w	$r17,$r4,10(0xa)
1c003058:	00104084 	add.w	$r4,$r4,$r16
1c00305c:	29803064 	st.w	$r4,$r3,12(0xc)
1c003060:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c003064:	001501af 	move	$r15,$r13
1c003068:	28403064 	ld.h	$r4,$r3,12(0xc)
1c00306c:	640010ce 	bge	$r6,$r14,16(0x10) # 1c00307c <matrix_sum+0x7c>
1c003070:	29803071 	st.w	$r17,$r3,12(0xc)
1c003074:	28403064 	ld.h	$r4,$r3,12(0xc)
1c003078:	0015000e 	move	$r14,$r0
1c00307c:	5fffc64c 	bne	$r18,$r12,-60(0x3ffc4) # 1c003040 <matrix_sum+0x40>
1c003080:	02800673 	addi.w	$r19,$r19,1(0x1)
1c003084:	00111692 	sub.w	$r18,$r20,$r5
1c003088:	5fffacf3 	bne	$r7,$r19,-84(0x3ffac) # 1c003034 <matrix_sum+0x34>
1c00308c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003090:	4c000020 	jirl	$r0,$r1,0
1c003094:	00150004 	move	$r4,$r0
1c003098:	4c000020 	jirl	$r0,$r1,0
1c00309c:	03400000 	andi	$r0,$r0,0x0

1c0030a0 <matrix_mul_const>:
1c0030a0:	58005880 	beq	$r4,$r0,88(0x58) # 1c0030f8 <matrix_mul_const+0x58>
1c0030a4:	02bff813 	addi.w	$r19,$r0,-2(0xffe)
1c0030a8:	02bff012 	addi.w	$r18,$r0,-4(0xffc)
1c0030ac:	001c4c93 	mul.w	$r19,$r4,$r19
1c0030b0:	0040848f 	slli.w	$r15,$r4,0x1
1c0030b4:	00408894 	slli.w	$r20,$r4,0x2
1c0030b8:	00103ccf 	add.w	$r15,$r6,$r15
1c0030bc:	00150010 	move	$r16,$r0
1c0030c0:	001c4892 	mul.w	$r18,$r4,$r18
1c0030c4:	00103e71 	add.w	$r17,$r19,$r15
1c0030c8:	001500ae 	move	$r14,$r5
1c0030cc:	0015022c 	move	$r12,$r17
1c0030d0:	2840018d 	ld.h	$r13,$r12,0
1c0030d4:	028011ce 	addi.w	$r14,$r14,4(0x4)
1c0030d8:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c0030dc:	001c1dad 	mul.w	$r13,$r13,$r7
1c0030e0:	29bff1cd 	st.w	$r13,$r14,-4(0xffc)
1c0030e4:	5fffed8f 	bne	$r12,$r15,-20(0x3ffec) # 1c0030d0 <matrix_mul_const+0x30>
1c0030e8:	02800610 	addi.w	$r16,$r16,1(0x1)
1c0030ec:	001050a5 	add.w	$r5,$r5,$r20
1c0030f0:	00114a2f 	sub.w	$r15,$r17,$r18
1c0030f4:	5fffd090 	bne	$r4,$r16,-48(0x3ffd0) # 1c0030c4 <matrix_mul_const+0x24>
1c0030f8:	4c000020 	jirl	$r0,$r1,0
1c0030fc:	03400000 	andi	$r0,$r0,0x0

1c003100 <matrix_add_const>:
1c003100:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003104:	29803066 	st.w	$r6,$r3,12(0xc)
1c003108:	58005080 	beq	$r4,$r0,80(0x50) # 1c003158 <matrix_add_const+0x58>
1c00310c:	02bff813 	addi.w	$r19,$r0,-2(0xffe)
1c003110:	02bff012 	addi.w	$r18,$r0,-4(0xffc)
1c003114:	001c4c93 	mul.w	$r19,$r4,$r19
1c003118:	2a40306f 	ld.hu	$r15,$r3,12(0xc)
1c00311c:	0040848e 	slli.w	$r14,$r4,0x1
1c003120:	001038ae 	add.w	$r14,$r5,$r14
1c003124:	00150010 	move	$r16,$r0
1c003128:	001c4892 	mul.w	$r18,$r4,$r18
1c00312c:	03400000 	andi	$r0,$r0,0x0
1c003130:	00103a71 	add.w	$r17,$r19,$r14
1c003134:	0015022c 	move	$r12,$r17
1c003138:	2a40018d 	ld.hu	$r13,$r12,0
1c00313c:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c003140:	001035ed 	add.w	$r13,$r15,$r13
1c003144:	297ff98d 	st.h	$r13,$r12,-2(0xffe)
1c003148:	5ffff1cc 	bne	$r14,$r12,-16(0x3fff0) # 1c003138 <matrix_add_const+0x38>
1c00314c:	02800610 	addi.w	$r16,$r16,1(0x1)
1c003150:	00114a2e 	sub.w	$r14,$r17,$r18
1c003154:	5fffdc90 	bne	$r4,$r16,-36(0x3ffdc) # 1c003130 <matrix_add_const+0x30>
1c003158:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00315c:	4c000020 	jirl	$r0,$r1,0

1c003160 <matrix_mul_vect>:
1c003160:	58006080 	beq	$r4,$r0,96(0x60) # 1c0031c0 <matrix_mul_vect+0x60>
1c003164:	02bff808 	addi.w	$r8,$r0,-2(0xffe)
1c003168:	02bff014 	addi.w	$r20,$r0,-4(0xffc)
1c00316c:	001c2088 	mul.w	$r8,$r4,$r8
1c003170:	00408491 	slli.w	$r17,$r4,0x1
1c003174:	00408893 	slli.w	$r19,$r4,0x2
1c003178:	001044d1 	add.w	$r17,$r6,$r17
1c00317c:	00104cb3 	add.w	$r19,$r5,$r19
1c003180:	001c5094 	mul.w	$r20,$r4,$r20
1c003184:	00102232 	add.w	$r18,$r17,$r8
1c003188:	001500ee 	move	$r14,$r7
1c00318c:	0015000f 	move	$r15,$r0
1c003190:	0015024c 	move	$r12,$r18
1c003194:	2840018d 	ld.h	$r13,$r12,0
1c003198:	284001d0 	ld.h	$r16,$r14,0
1c00319c:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c0031a0:	028009ce 	addi.w	$r14,$r14,2(0x2)
1c0031a4:	001c41ad 	mul.w	$r13,$r13,$r16
1c0031a8:	001035ef 	add.w	$r15,$r15,$r13
1c0031ac:	5fffea2c 	bne	$r17,$r12,-24(0x3ffe8) # 1c003194 <matrix_mul_vect+0x34>
1c0031b0:	298000af 	st.w	$r15,$r5,0
1c0031b4:	028010a5 	addi.w	$r5,$r5,4(0x4)
1c0031b8:	00115251 	sub.w	$r17,$r18,$r20
1c0031bc:	5fffc8b3 	bne	$r5,$r19,-56(0x3ffc8) # 1c003184 <matrix_mul_vect+0x24>
1c0031c0:	4c000020 	jirl	$r0,$r1,0
1c0031c4:	03400000 	andi	$r0,$r0,0x0
1c0031c8:	03400000 	andi	$r0,$r0,0x0
1c0031cc:	03400000 	andi	$r0,$r0,0x0

1c0031d0 <matrix_mul_matrix>:
1c0031d0:	58008080 	beq	$r4,$r0,128(0x80) # 1c003250 <matrix_mul_matrix+0x80>
1c0031d4:	02bff00b 	addi.w	$r11,$r0,-4(0xffc)
1c0031d8:	02bfe00a 	addi.w	$r10,$r0,-8(0xff8)
1c0031dc:	001c2c8b 	mul.w	$r11,$r4,$r11
1c0031e0:	0040888c 	slli.w	$r12,$r4,0x2
1c0031e4:	00408491 	slli.w	$r17,$r4,0x1
1c0031e8:	001030a5 	add.w	$r5,$r5,$r12
1c0031ec:	001044d2 	add.w	$r18,$r6,$r17
1c0031f0:	00150008 	move	$r8,$r0
1c0031f4:	001c288a 	mul.w	$r10,$r4,$r10
1c0031f8:	00102ca9 	add.w	$r9,$r5,$r11
1c0031fc:	001500f4 	move	$r20,$r7
1c003200:	00150133 	move	$r19,$r9
1c003204:	0015028e 	move	$r14,$r20
1c003208:	001500cc 	move	$r12,$r6
1c00320c:	0015000f 	move	$r15,$r0
1c003210:	2840018d 	ld.h	$r13,$r12,0
1c003214:	284001d0 	ld.h	$r16,$r14,0
1c003218:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c00321c:	001045ce 	add.w	$r14,$r14,$r17
1c003220:	001c41ad 	mul.w	$r13,$r13,$r16
1c003224:	001035ef 	add.w	$r15,$r15,$r13
1c003228:	5fffe992 	bne	$r12,$r18,-24(0x3ffe8) # 1c003210 <matrix_mul_matrix+0x40>
1c00322c:	2980026f 	st.w	$r15,$r19,0
1c003230:	02801273 	addi.w	$r19,$r19,4(0x4)
1c003234:	02800a94 	addi.w	$r20,$r20,2(0x2)
1c003238:	5fffccb3 	bne	$r5,$r19,-52(0x3ffcc) # 1c003204 <matrix_mul_matrix+0x34>
1c00323c:	02800508 	addi.w	$r8,$r8,1(0x1)
1c003240:	00112925 	sub.w	$r5,$r9,$r10
1c003244:	001044c6 	add.w	$r6,$r6,$r17
1c003248:	00104652 	add.w	$r18,$r18,$r17
1c00324c:	5fffac88 	bne	$r4,$r8,-84(0x3ffac) # 1c0031f8 <matrix_mul_matrix+0x28>
1c003250:	4c000020 	jirl	$r0,$r1,0
1c003254:	03400000 	andi	$r0,$r0,0x0
1c003258:	03400000 	andi	$r0,$r0,0x0
1c00325c:	03400000 	andi	$r0,$r0,0x0

1c003260 <matrix_mul_matrix_bitextract>:
1c003260:	58009480 	beq	$r4,$r0,148(0x94) # 1c0032f4 <matrix_mul_matrix_bitextract+0x94>
1c003264:	02bff00b 	addi.w	$r11,$r0,-4(0xffc)
1c003268:	02bfe00a 	addi.w	$r10,$r0,-8(0xff8)
1c00326c:	001c2c8b 	mul.w	$r11,$r4,$r11
1c003270:	0040888c 	slli.w	$r12,$r4,0x2
1c003274:	00408491 	slli.w	$r17,$r4,0x1
1c003278:	001030a5 	add.w	$r5,$r5,$r12
1c00327c:	001044d2 	add.w	$r18,$r6,$r17
1c003280:	00150008 	move	$r8,$r0
1c003284:	001c288a 	mul.w	$r10,$r4,$r10
1c003288:	00101569 	add.w	$r9,$r11,$r5
1c00328c:	001500f4 	move	$r20,$r7
1c003290:	00150133 	move	$r19,$r9
1c003294:	0015028f 	move	$r15,$r20
1c003298:	001500ce 	move	$r14,$r6
1c00329c:	00150010 	move	$r16,$r0
1c0032a0:	284001ed 	ld.h	$r13,$r15,0
1c0032a4:	284001cc 	ld.h	$r12,$r14,0
1c0032a8:	028009ce 	addi.w	$r14,$r14,2(0x2)
1c0032ac:	001045ef 	add.w	$r15,$r15,$r17
1c0032b0:	001c358c 	mul.w	$r12,$r12,$r13
1c0032b4:	0048898d 	srai.w	$r13,$r12,0x2
1c0032b8:	0048958c 	srai.w	$r12,$r12,0x5
1c0032bc:	03403dad 	andi	$r13,$r13,0xf
1c0032c0:	0341fd8c 	andi	$r12,$r12,0x7f
1c0032c4:	001c31ac 	mul.w	$r12,$r13,$r12
1c0032c8:	00103210 	add.w	$r16,$r16,$r12
1c0032cc:	5fffd64e 	bne	$r18,$r14,-44(0x3ffd4) # 1c0032a0 <matrix_mul_matrix_bitextract+0x40>
1c0032d0:	29800270 	st.w	$r16,$r19,0
1c0032d4:	02801273 	addi.w	$r19,$r19,4(0x4)
1c0032d8:	02800a94 	addi.w	$r20,$r20,2(0x2)
1c0032dc:	5fffb8b3 	bne	$r5,$r19,-72(0x3ffb8) # 1c003294 <matrix_mul_matrix_bitextract+0x34>
1c0032e0:	02800508 	addi.w	$r8,$r8,1(0x1)
1c0032e4:	00112925 	sub.w	$r5,$r9,$r10
1c0032e8:	001044c6 	add.w	$r6,$r6,$r17
1c0032ec:	00104652 	add.w	$r18,$r18,$r17
1c0032f0:	5fff9888 	bne	$r4,$r8,-104(0x3ff98) # 1c003288 <matrix_mul_matrix_bitextract+0x28>
1c0032f4:	4c000020 	jirl	$r0,$r1,0
1c0032f8:	03400000 	andi	$r0,$r0,0x0
1c0032fc:	03400000 	andi	$r0,$r0,0x0

1c003300 <matrix_test>:
1c003300:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c003304:	2980d077 	st.w	$r23,$r3,52(0x34)
1c003308:	2980c078 	st.w	$r24,$r3,48(0x30)
1c00330c:	2980b079 	st.w	$r25,$r3,44(0x2c)
1c003310:	2980a07a 	st.w	$r26,$r3,40(0x28)
1c003314:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c003318:	15fffffa 	lu12i.w	$r26,-1(0xfffff)
1c00331c:	2980e076 	st.w	$r22,$r3,56(0x38)
1c003320:	2980907b 	st.w	$r27,$r3,36(0x24)
1c003324:	2980807c 	st.w	$r28,$r3,32(0x20)
1c003328:	2980707d 	st.w	$r29,$r3,28(0x1c)
1c00332c:	2980607e 	st.w	$r30,$r3,24(0x18)
1c003330:	2980507f 	st.w	$r31,$r3,20(0x14)
1c003334:	001500b7 	move	$r23,$r5
1c003338:	001500d8 	move	$r24,$r6
1c00333c:	001500f9 	move	$r25,$r7
1c003340:	0015691a 	or	$r26,$r8,$r26
1c003344:	58038880 	beq	$r4,$r0,904(0x388) # 1c0036cc <matrix_test+0x3cc>
1c003348:	00150092 	move	$r18,$r4
1c00334c:	0040849e 	slli.w	$r30,$r4,0x1
1c003350:	02bff013 	addi.w	$r19,$r0,-4(0xffc)
1c003354:	02bff804 	addi.w	$r4,$r0,-2(0xffe)
1c003358:	001c4e53 	mul.w	$r19,$r18,$r19
1c00335c:	29800068 	st.w	$r8,$r3,0
1c003360:	2a40007c 	ld.hu	$r28,$r3,0
1c003364:	001078d1 	add.w	$r17,$r6,$r30
1c003368:	001500dd 	move	$r29,$r6
1c00336c:	0015000f 	move	$r15,$r0
1c003370:	0015022e 	move	$r14,$r17
1c003374:	001c1244 	mul.w	$r4,$r18,$r4
1c003378:	00103890 	add.w	$r16,$r4,$r14
1c00337c:	0015020c 	move	$r12,$r16
1c003380:	2a40018d 	ld.hu	$r13,$r12,0
1c003384:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c003388:	0010378d 	add.w	$r13,$r28,$r13
1c00338c:	297ff98d 	st.h	$r13,$r12,-2(0xffe)
1c003390:	5ffff1cc 	bne	$r14,$r12,-16(0x3fff0) # 1c003380 <matrix_test+0x80>
1c003394:	028005fb 	addi.w	$r27,$r15,1(0x1)
1c003398:	00114e0e 	sub.w	$r14,$r16,$r19
1c00339c:	58000e5b 	beq	$r18,$r27,12(0xc) # 1c0033a8 <matrix_test+0xa8>
1c0033a0:	0015036f 	move	$r15,$r27
1c0033a4:	53ffd7ff 	b	-44(0xfffffd4) # 1c003378 <matrix_test+0x78>
1c0033a8:	02bff010 	addi.w	$r16,$r0,-4(0xffc)
1c0033ac:	001c4370 	mul.w	$r16,$r27,$r16
1c0033b0:	00408b7f 	slli.w	$r31,$r27,0x2
1c0033b4:	001502f6 	move	$r22,$r23
1c0033b8:	001502f2 	move	$r18,$r23
1c0033bc:	00150014 	move	$r20,$r0
1c0033c0:	00101233 	add.w	$r19,$r17,$r4
1c0033c4:	0015024e 	move	$r14,$r18
1c0033c8:	0015026c 	move	$r12,$r19
1c0033cc:	03400000 	andi	$r0,$r0,0x0
1c0033d0:	2840018d 	ld.h	$r13,$r12,0
1c0033d4:	028011ce 	addi.w	$r14,$r14,4(0x4)
1c0033d8:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c0033dc:	001c21ad 	mul.w	$r13,$r13,$r8
1c0033e0:	29bff1cd 	st.w	$r13,$r14,-4(0xffc)
1c0033e4:	5fffee2c 	bne	$r17,$r12,-20(0x3ffec) # 1c0033d0 <matrix_test+0xd0>
1c0033e8:	0280068c 	addi.w	$r12,$r20,1(0x1)
1c0033ec:	00107e52 	add.w	$r18,$r18,$r31
1c0033f0:	00114271 	sub.w	$r17,$r19,$r16
1c0033f4:	58000e8f 	beq	$r20,$r15,12(0xc) # 1c003400 <matrix_test+0x100>
1c0033f8:	00150194 	move	$r20,$r12
1c0033fc:	53ffc7ff 	b	-60(0xfffffc4) # 1c0033c0 <matrix_test+0xc0>
1c003400:	02bfe011 	addi.w	$r17,$r0,-8(0xff8)
1c003404:	001c4771 	mul.w	$r17,$r27,$r17
1c003408:	00107eee 	add.w	$r14,$r23,$r31
1c00340c:	00150004 	move	$r4,$r0
1c003410:	00150013 	move	$r19,$r0
1c003414:	00150012 	move	$r18,$r0
1c003418:	001501c6 	move	$r6,$r14
1c00341c:	00150008 	move	$r8,$r0
1c003420:	001040c7 	add.w	$r7,$r6,$r16
1c003424:	001500ec 	move	$r12,$r7
1c003428:	2880018d 	ld.w	$r13,$r12,0
1c00342c:	29800064 	st.w	$r4,$r3,0
1c003430:	2a400064 	ld.hu	$r4,$r3,0
1c003434:	00123674 	slt	$r20,$r19,$r13
1c003438:	00103652 	add.w	$r18,$r18,$r13
1c00343c:	02802885 	addi.w	$r5,$r4,10(0xa)
1c003440:	00105084 	add.w	$r4,$r4,$r20
1c003444:	29800064 	st.w	$r4,$r3,0
1c003448:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c00344c:	001501b3 	move	$r19,$r13
1c003450:	28400064 	ld.h	$r4,$r3,0
1c003454:	64001352 	bge	$r26,$r18,16(0x10) # 1c003464 <matrix_test+0x164>
1c003458:	29800065 	st.w	$r5,$r3,0
1c00345c:	28400064 	ld.h	$r4,$r3,0
1c003460:	00150012 	move	$r18,$r0
1c003464:	5fffc4cc 	bne	$r6,$r12,-60(0x3ffc4) # 1c003428 <matrix_test+0x128>
1c003468:	0280050c 	addi.w	$r12,$r8,1(0x1)
1c00346c:	001144e6 	sub.w	$r6,$r7,$r17
1c003470:	5800110f 	beq	$r8,$r15,16(0x10) # 1c003480 <matrix_test+0x180>
1c003474:	00150188 	move	$r8,$r12
1c003478:	53ffabff 	b	-88(0xfffffa8) # 1c003420 <matrix_test+0x120>
1c00347c:	03400000 	andi	$r0,$r0,0x0
1c003480:	00150005 	move	$r5,$r0
1c003484:	29803070 	st.w	$r16,$r3,12(0xc)
1c003488:	29802071 	st.w	$r17,$r3,8(0x8)
1c00348c:	2980106f 	st.w	$r15,$r3,4(0x4)
1c003490:	2980006e 	st.w	$r14,$r3,0
1c003494:	540b2c00 	bl	2860(0xb2c) # 1c003fc0 <crc16>
1c003498:	00150089 	move	$r9,$r4
1c00349c:	00150327 	move	$r7,$r25
1c0034a0:	00150364 	move	$r4,$r27
1c0034a4:	00150306 	move	$r6,$r24
1c0034a8:	001502e5 	move	$r5,$r23
1c0034ac:	57fcb7ff 	bl	-844(0xffffcb4) # 1c003160 <matrix_mul_vect>
1c0034b0:	2880006e 	ld.w	$r14,$r3,0
1c0034b4:	2880106f 	ld.w	$r15,$r3,4(0x4)
1c0034b8:	28802071 	ld.w	$r17,$r3,8(0x8)
1c0034bc:	28803070 	ld.w	$r16,$r3,12(0xc)
1c0034c0:	00150004 	move	$r4,$r0
1c0034c4:	00150013 	move	$r19,$r0
1c0034c8:	00150012 	move	$r18,$r0
1c0034cc:	00150007 	move	$r7,$r0
1c0034d0:	001041c6 	add.w	$r6,$r14,$r16
1c0034d4:	001500cc 	move	$r12,$r6
1c0034d8:	2880018d 	ld.w	$r13,$r12,0
1c0034dc:	29800064 	st.w	$r4,$r3,0
1c0034e0:	2a400064 	ld.hu	$r4,$r3,0
1c0034e4:	00123674 	slt	$r20,$r19,$r13
1c0034e8:	00103652 	add.w	$r18,$r18,$r13
1c0034ec:	02802885 	addi.w	$r5,$r4,10(0xa)
1c0034f0:	00105084 	add.w	$r4,$r4,$r20
1c0034f4:	29800064 	st.w	$r4,$r3,0
1c0034f8:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c0034fc:	001501b3 	move	$r19,$r13
1c003500:	28400064 	ld.h	$r4,$r3,0
1c003504:	64001352 	bge	$r26,$r18,16(0x10) # 1c003514 <matrix_test+0x214>
1c003508:	29800065 	st.w	$r5,$r3,0
1c00350c:	28400064 	ld.h	$r4,$r3,0
1c003510:	00150012 	move	$r18,$r0
1c003514:	5fffc5cc 	bne	$r14,$r12,-60(0x3ffc4) # 1c0034d8 <matrix_test+0x1d8>
1c003518:	028004ec 	addi.w	$r12,$r7,1(0x1)
1c00351c:	001144ce 	sub.w	$r14,$r6,$r17
1c003520:	580010ef 	beq	$r7,$r15,16(0x10) # 1c003530 <matrix_test+0x230>
1c003524:	00150187 	move	$r7,$r12
1c003528:	53ffabff 	b	-88(0xfffffa8) # 1c0034d0 <matrix_test+0x1d0>
1c00352c:	03400000 	andi	$r0,$r0,0x0
1c003530:	00150125 	move	$r5,$r9
1c003534:	540a8c00 	bl	2700(0xa8c) # 1c003fc0 <crc16>
1c003538:	29800064 	st.w	$r4,$r3,0
1c00353c:	00150327 	move	$r7,$r25
1c003540:	00150364 	move	$r4,$r27
1c003544:	00150306 	move	$r6,$r24
1c003548:	001502e5 	move	$r5,$r23
1c00354c:	57fc87ff 	bl	-892(0xffffc84) # 1c0031d0 <matrix_mul_matrix>
1c003550:	28800068 	ld.w	$r8,$r3,0
1c003554:	001502f4 	move	$r20,$r23
1c003558:	00150004 	move	$r4,$r0
1c00355c:	00150010 	move	$r16,$r0
1c003560:	0015000d 	move	$r13,$r0
1c003564:	00150013 	move	$r19,$r0
1c003568:	0015028f 	move	$r15,$r20
1c00356c:	0015000e 	move	$r14,$r0
1c003570:	288001ec 	ld.w	$r12,$r15,0
1c003574:	29800064 	st.w	$r4,$r3,0
1c003578:	2a400064 	ld.hu	$r4,$r3,0
1c00357c:	00123211 	slt	$r17,$r16,$r12
1c003580:	001031ad 	add.w	$r13,$r13,$r12
1c003584:	02802892 	addi.w	$r18,$r4,10(0xa)
1c003588:	00104484 	add.w	$r4,$r4,$r17
1c00358c:	29800064 	st.w	$r4,$r3,0
1c003590:	028005ce 	addi.w	$r14,$r14,1(0x1)
1c003594:	028011ef 	addi.w	$r15,$r15,4(0x4)
1c003598:	00150190 	move	$r16,$r12
1c00359c:	28400064 	ld.h	$r4,$r3,0
1c0035a0:	6400134d 	bge	$r26,$r13,16(0x10) # 1c0035b0 <matrix_test+0x2b0>
1c0035a4:	29800072 	st.w	$r18,$r3,0
1c0035a8:	28400064 	ld.h	$r4,$r3,0
1c0035ac:	0015000d 	move	$r13,$r0
1c0035b0:	6bffc1db 	bltu	$r14,$r27,-64(0x3ffc0) # 1c003570 <matrix_test+0x270>
1c0035b4:	02800673 	addi.w	$r19,$r19,1(0x1)
1c0035b8:	00107e94 	add.w	$r20,$r20,$r31
1c0035bc:	00150190 	move	$r16,$r12
1c0035c0:	6bffaa7b 	bltu	$r19,$r27,-88(0x3ffa8) # 1c003568 <matrix_test+0x268>
1c0035c4:	00150105 	move	$r5,$r8
1c0035c8:	5409f800 	bl	2552(0x9f8) # 1c003fc0 <crc16>
1c0035cc:	29800064 	st.w	$r4,$r3,0
1c0035d0:	00150327 	move	$r7,$r25
1c0035d4:	00150364 	move	$r4,$r27
1c0035d8:	00150306 	move	$r6,$r24
1c0035dc:	001502e5 	move	$r5,$r23
1c0035e0:	57fc83ff 	bl	-896(0xffffc80) # 1c003260 <matrix_mul_matrix_bitextract>
1c0035e4:	28800074 	ld.w	$r20,$r3,0
1c0035e8:	00150004 	move	$r4,$r0
1c0035ec:	00150010 	move	$r16,$r0
1c0035f0:	0015000d 	move	$r13,$r0
1c0035f4:	00150013 	move	$r19,$r0
1c0035f8:	001502cf 	move	$r15,$r22
1c0035fc:	0015000e 	move	$r14,$r0
1c003600:	288001ec 	ld.w	$r12,$r15,0
1c003604:	29800064 	st.w	$r4,$r3,0
1c003608:	2a400064 	ld.hu	$r4,$r3,0
1c00360c:	00123211 	slt	$r17,$r16,$r12
1c003610:	001031ad 	add.w	$r13,$r13,$r12
1c003614:	02802892 	addi.w	$r18,$r4,10(0xa)
1c003618:	00104484 	add.w	$r4,$r4,$r17
1c00361c:	29800064 	st.w	$r4,$r3,0
1c003620:	028005ce 	addi.w	$r14,$r14,1(0x1)
1c003624:	028011ef 	addi.w	$r15,$r15,4(0x4)
1c003628:	00150190 	move	$r16,$r12
1c00362c:	28400064 	ld.h	$r4,$r3,0
1c003630:	6400134d 	bge	$r26,$r13,16(0x10) # 1c003640 <matrix_test+0x340>
1c003634:	29800072 	st.w	$r18,$r3,0
1c003638:	28400064 	ld.h	$r4,$r3,0
1c00363c:	0015000d 	move	$r13,$r0
1c003640:	6bffc1db 	bltu	$r14,$r27,-64(0x3ffc0) # 1c003600 <matrix_test+0x300>
1c003644:	02800673 	addi.w	$r19,$r19,1(0x1)
1c003648:	00107ed6 	add.w	$r22,$r22,$r31
1c00364c:	00150190 	move	$r16,$r12
1c003650:	6bffaa7b 	bltu	$r19,$r27,-88(0x3ffa8) # 1c0035f8 <matrix_test+0x2f8>
1c003654:	00150285 	move	$r5,$r20
1c003658:	54096800 	bl	2408(0x968) # 1c003fc0 <crc16>
1c00365c:	29800064 	st.w	$r4,$r3,0
1c003660:	0015000f 	move	$r15,$r0
1c003664:	001503ac 	move	$r12,$r29
1c003668:	0015000e 	move	$r14,$r0
1c00366c:	03400000 	andi	$r0,$r0,0x0
1c003670:	2a40018d 	ld.hu	$r13,$r12,0
1c003674:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c003678:	028005ce 	addi.w	$r14,$r14,1(0x1)
1c00367c:	001171ad 	sub.w	$r13,$r13,$r28
1c003680:	297ff98d 	st.h	$r13,$r12,-2(0xffe)
1c003684:	6bffeddb 	bltu	$r14,$r27,-20(0x3ffec) # 1c003670 <matrix_test+0x370>
1c003688:	028005ef 	addi.w	$r15,$r15,1(0x1)
1c00368c:	00107bbd 	add.w	$r29,$r29,$r30
1c003690:	6bffd5fb 	bltu	$r15,$r27,-44(0x3ffd4) # 1c003664 <matrix_test+0x364>
1c003694:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c003698:	2880e076 	ld.w	$r22,$r3,56(0x38)
1c00369c:	28400064 	ld.h	$r4,$r3,0
1c0036a0:	2880d077 	ld.w	$r23,$r3,52(0x34)
1c0036a4:	2880c078 	ld.w	$r24,$r3,48(0x30)
1c0036a8:	2880b079 	ld.w	$r25,$r3,44(0x2c)
1c0036ac:	2880a07a 	ld.w	$r26,$r3,40(0x28)
1c0036b0:	2880907b 	ld.w	$r27,$r3,36(0x24)
1c0036b4:	2880807c 	ld.w	$r28,$r3,32(0x20)
1c0036b8:	2880707d 	ld.w	$r29,$r3,28(0x1c)
1c0036bc:	2880607e 	ld.w	$r30,$r3,24(0x18)
1c0036c0:	2880507f 	ld.w	$r31,$r3,20(0x14)
1c0036c4:	02810063 	addi.w	$r3,$r3,64(0x40)
1c0036c8:	4c000020 	jirl	$r0,$r1,0
1c0036cc:	00150005 	move	$r5,$r0
1c0036d0:	5408f000 	bl	2288(0x8f0) # 1c003fc0 <crc16>
1c0036d4:	00150089 	move	$r9,$r4
1c0036d8:	00150327 	move	$r7,$r25
1c0036dc:	00150306 	move	$r6,$r24
1c0036e0:	001502e5 	move	$r5,$r23
1c0036e4:	00150004 	move	$r4,$r0
1c0036e8:	57fa7bff 	bl	-1416(0xffffa78) # 1c003160 <matrix_mul_vect>
1c0036ec:	00150125 	move	$r5,$r9
1c0036f0:	00150004 	move	$r4,$r0
1c0036f4:	5408cc00 	bl	2252(0x8cc) # 1c003fc0 <crc16>
1c0036f8:	00150327 	move	$r7,$r25
1c0036fc:	00150306 	move	$r6,$r24
1c003700:	0015009a 	move	$r26,$r4
1c003704:	001502e5 	move	$r5,$r23
1c003708:	00150004 	move	$r4,$r0
1c00370c:	57fac7ff 	bl	-1340(0xffffac4) # 1c0031d0 <matrix_mul_matrix>
1c003710:	00150345 	move	$r5,$r26
1c003714:	00150004 	move	$r4,$r0
1c003718:	5408a800 	bl	2216(0x8a8) # 1c003fc0 <crc16>
1c00371c:	0015009a 	move	$r26,$r4
1c003720:	00150327 	move	$r7,$r25
1c003724:	00150306 	move	$r6,$r24
1c003728:	001502e5 	move	$r5,$r23
1c00372c:	00150004 	move	$r4,$r0
1c003730:	57fb33ff 	bl	-1232(0xffffb30) # 1c003260 <matrix_mul_matrix_bitextract>
1c003734:	00150345 	move	$r5,$r26
1c003738:	00150004 	move	$r4,$r0
1c00373c:	54088400 	bl	2180(0x884) # 1c003fc0 <crc16>
1c003740:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c003744:	2880e076 	ld.w	$r22,$r3,56(0x38)
1c003748:	29800064 	st.w	$r4,$r3,0
1c00374c:	28400064 	ld.h	$r4,$r3,0
1c003750:	2880d077 	ld.w	$r23,$r3,52(0x34)
1c003754:	2880c078 	ld.w	$r24,$r3,48(0x30)
1c003758:	2880b079 	ld.w	$r25,$r3,44(0x2c)
1c00375c:	2880a07a 	ld.w	$r26,$r3,40(0x28)
1c003760:	2880907b 	ld.w	$r27,$r3,36(0x24)
1c003764:	2880807c 	ld.w	$r28,$r3,32(0x20)
1c003768:	2880707d 	ld.w	$r29,$r3,28(0x1c)
1c00376c:	2880607e 	ld.w	$r30,$r3,24(0x18)
1c003770:	2880507f 	ld.w	$r31,$r3,20(0x14)
1c003774:	02810063 	addi.w	$r3,$r3,64(0x40)
1c003778:	4c000020 	jirl	$r0,$r1,0
1c00377c:	03400000 	andi	$r0,$r0,0x0

1c003780 <core_bench_matrix>:
1c003780:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003784:	29802077 	st.w	$r23,$r3,8(0x8)
1c003788:	001500a8 	move	$r8,$r5
1c00378c:	001500d7 	move	$r23,$r6
1c003790:	28803085 	ld.w	$r5,$r4,12(0xc)
1c003794:	28802087 	ld.w	$r7,$r4,8(0x8)
1c003798:	28801086 	ld.w	$r6,$r4,4(0x4)
1c00379c:	28800084 	ld.w	$r4,$r4,0
1c0037a0:	29803061 	st.w	$r1,$r3,12(0xc)
1c0037a4:	57fb5fff 	bl	-1188(0xffffb5c) # 1c003300 <matrix_test>
1c0037a8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0037ac:	001502e5 	move	$r5,$r23
1c0037b0:	28802077 	ld.w	$r23,$r3,8(0x8)
1c0037b4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0037b8:	50080800 	b	2056(0x808) # 1c003fc0 <crc16>
1c0037bc:	03400000 	andi	$r0,$r0,0x0

1c0037c0 <core_init_state>:
1c0037c0:	00150009 	move	$r9,$r0
1c0037c4:	0015000d 	move	$r13,$r0
1c0037c8:	001025aa 	add.w	$r10,$r13,$r9
1c0037cc:	02bffc8f 	addi.w	$r15,$r4,-1(0xfff)
1c0037d0:	0280054b 	addi.w	$r11,$r10,1(0x1)
1c0037d4:	0015000c 	move	$r12,$r0
1c0037d8:	0280b012 	addi.w	$r18,$r0,44(0x2c)
1c0037dc:	02801010 	addi.w	$r16,$r0,4(0x4)
1c0037e0:	1c000088 	pcaddu12i	$r8,4(0x4)
1c0037e4:	02b62108 	addi.w	$r8,$r8,-632(0xd88)
1c0037e8:	1c000091 	pcaddu12i	$r17,4(0x4)
1c0037ec:	02b4f231 	addi.w	$r17,$r17,-708(0xd3c)
1c0037f0:	1c000087 	pcaddu12i	$r7,4(0x4)
1c0037f4:	02b520e7 	addi.w	$r7,$r7,-696(0xd48)
1c0037f8:	1c000094 	pcaddu12i	$r20,4(0x4)
1c0037fc:	02b54294 	addi.w	$r20,$r20,-688(0xd50)
1c003800:	1c000093 	pcaddu12i	$r19,4(0x4)
1c003804:	02b56273 	addi.w	$r19,$r19,-680(0xd58)
1c003808:	6c00fd6f 	bgeu	$r11,$r15,252(0xfc) # 1c003904 <core_init_state+0x144>
1c00380c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003810:	5c009120 	bne	$r9,$r0,144(0x90) # 1c0038a0 <core_init_state+0xe0>
1c003814:	028004a5 	addi.w	$r5,$r5,1(0x1)
1c003818:	29803065 	st.w	$r5,$r3,12(0xc)
1c00381c:	28403065 	ld.h	$r5,$r3,12(0xc)
1c003820:	03401cac 	andi	$r12,$r5,0x7
1c003824:	02bff58c 	addi.w	$r12,$r12,-3(0xffd)
1c003828:	2980306c 	st.w	$r12,$r3,12(0xc)
1c00382c:	2a40306c 	ld.hu	$r12,$r3,12(0xc)
1c003830:	00488cae 	srai.w	$r14,$r5,0x3
1c003834:	03400dce 	andi	$r14,$r14,0x3
1c003838:	6800ba0c 	bltu	$r16,$r12,184(0xb8) # 1c0038f0 <core_init_state+0x130>
1c00383c:	0040898c 	slli.w	$r12,$r12,0x2
1c003840:	0010322c 	add.w	$r12,$r17,$r12
1c003844:	2880018c 	ld.w	$r12,$r12,0
1c003848:	004089ce 	slli.w	$r14,$r14,0x2
1c00384c:	02802009 	addi.w	$r9,$r0,8(0x8)
1c003850:	4c000180 	jirl	$r0,$r12,0
1c003854:	00103a6e 	add.w	$r14,$r19,$r14
1c003858:	288001cc 	ld.w	$r12,$r14,0
1c00385c:	001025aa 	add.w	$r10,$r13,$r9
1c003860:	0280054b 	addi.w	$r11,$r10,1(0x1)
1c003864:	6bffad6f 	bltu	$r11,$r15,-84(0x3ffac) # 1c003810 <core_init_state+0x50>
1c003868:	001034cc 	add.w	$r12,$r6,$r13
1c00386c:	001010c6 	add.w	$r6,$r6,$r4
1c003870:	6c0011a4 	bgeu	$r13,$r4,16(0x10) # 1c003880 <core_init_state+0xc0>
1c003874:	29000180 	st.b	$r0,$r12,0
1c003878:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00387c:	5ffff8cc 	bne	$r6,$r12,-8(0x3fff8) # 1c003874 <core_init_state+0xb4>
1c003880:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003884:	4c000020 	jirl	$r0,$r1,0
1c003888:	00103a8e 	add.w	$r14,$r20,$r14
1c00388c:	288001cc 	ld.w	$r12,$r14,0
1c003890:	53ffcfff 	b	-52(0xfffffcc) # 1c00385c <core_init_state+0x9c>
1c003894:	001038ee 	add.w	$r14,$r7,$r14
1c003898:	288001cc 	ld.w	$r12,$r14,0
1c00389c:	53ffc3ff 	b	-64(0xfffffc0) # 1c00385c <core_init_state+0x9c>
1c0038a0:	001034cd 	add.w	$r13,$r6,$r13
1c0038a4:	00102589 	add.w	$r9,$r12,$r9
1c0038a8:	2a00018e 	ld.bu	$r14,$r12,0
1c0038ac:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c0038b0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0038b4:	293ffdae 	st.b	$r14,$r13,-1(0xfff)
1c0038b8:	5ffff12c 	bne	$r9,$r12,-16(0x3fff0) # 1c0038a8 <core_init_state+0xe8>
1c0038bc:	028004a5 	addi.w	$r5,$r5,1(0x1)
1c0038c0:	29803065 	st.w	$r5,$r3,12(0xc)
1c0038c4:	28403065 	ld.h	$r5,$r3,12(0xc)
1c0038c8:	001028ca 	add.w	$r10,$r6,$r10
1c0038cc:	29000152 	st.b	$r18,$r10,0
1c0038d0:	03401cac 	andi	$r12,$r5,0x7
1c0038d4:	02bff58c 	addi.w	$r12,$r12,-3(0xffd)
1c0038d8:	2980306c 	st.w	$r12,$r3,12(0xc)
1c0038dc:	2a40306c 	ld.hu	$r12,$r3,12(0xc)
1c0038e0:	00488cae 	srai.w	$r14,$r5,0x3
1c0038e4:	0015016d 	move	$r13,$r11
1c0038e8:	03400dce 	andi	$r14,$r14,0x3
1c0038ec:	6fff520c 	bgeu	$r16,$r12,-176(0x3ff50) # 1c00383c <core_init_state+0x7c>
1c0038f0:	004089ce 	slli.w	$r14,$r14,0x2
1c0038f4:	0010390e 	add.w	$r14,$r8,$r14
1c0038f8:	02801009 	addi.w	$r9,$r0,4(0x4)
1c0038fc:	288001cc 	ld.w	$r12,$r14,0
1c003900:	53ff5fff 	b	-164(0xfffff5c) # 1c00385c <core_init_state+0x9c>
1c003904:	001034cc 	add.w	$r12,$r6,$r13
1c003908:	001010c6 	add.w	$r6,$r6,$r4
1c00390c:	6c0015a4 	bgeu	$r13,$r4,20(0x14) # 1c003920 <core_init_state+0x160>
1c003910:	29000180 	st.b	$r0,$r12,0
1c003914:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003918:	5ffff8cc 	bne	$r6,$r12,-8(0x3fff8) # 1c003910 <core_init_state+0x150>
1c00391c:	4c000020 	jirl	$r0,$r1,0
1c003920:	4c000020 	jirl	$r0,$r1,0
1c003924:	03400000 	andi	$r0,$r0,0x0
1c003928:	03400000 	andi	$r0,$r0,0x0
1c00392c:	03400000 	andi	$r0,$r0,0x0

1c003930 <core_state_transition>:
1c003930:	2880008d 	ld.w	$r13,$r4,0
1c003934:	00150091 	move	$r17,$r4
1c003938:	00150004 	move	$r4,$r0
1c00393c:	2a0001af 	ld.bu	$r15,$r13,0
1c003940:	001501ae 	move	$r14,$r13
1c003944:	5802f9e0 	beq	$r15,$r0,760(0x2f8) # 1c003c3c <core_state_transition+0x30c>
1c003948:	0280b010 	addi.w	$r16,$r0,44(0x2c)
1c00394c:	028005ae 	addi.w	$r14,$r13,1(0x1)
1c003950:	5802e9f0 	beq	$r15,$r16,744(0x2e8) # 1c003c38 <core_state_transition+0x308>
1c003954:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003958:	02bf41ec 	addi.w	$r12,$r15,-48(0xfd0)
1c00395c:	2980306c 	st.w	$r12,$r3,12(0xc)
1c003960:	288000b2 	ld.w	$r18,$r5,0
1c003964:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c003968:	02802413 	addi.w	$r19,$r0,9(0x9)
1c00396c:	02800652 	addi.w	$r18,$r18,1(0x1)
1c003970:	6800ca6c 	bltu	$r19,$r12,200(0xc8) # 1c003a38 <core_state_transition+0x108>
1c003974:	298000b2 	st.w	$r18,$r5,0
1c003978:	2a0005ac 	ld.bu	$r12,$r13,1(0x1)
1c00397c:	58018180 	beq	$r12,$r0,384(0x180) # 1c003afc <core_state_transition+0x1cc>
1c003980:	028009ad 	addi.w	$r13,$r13,2(0x2)
1c003984:	58017590 	beq	$r12,$r16,372(0x174) # 1c003af8 <core_state_transition+0x1c8>
1c003988:	0280b810 	addi.w	$r16,$r0,46(0x2e)
1c00398c:	02802412 	addi.w	$r18,$r0,9(0x9)
1c003990:	0280b013 	addi.w	$r19,$r0,44(0x2c)
1c003994:	02bf418f 	addi.w	$r15,$r12,-48(0xfd0)
1c003998:	58003190 	beq	$r12,$r16,48(0x30) # 1c0039c8 <core_state_transition+0x98>
1c00399c:	2980306f 	st.w	$r15,$r3,12(0xc)
1c0039a0:	2a00306f 	ld.bu	$r15,$r3,12(0xc)
1c0039a4:	028005b4 	addi.w	$r20,$r13,1(0x1)
1c0039a8:	6800ca4f 	bltu	$r18,$r15,200(0xc8) # 1c003a70 <core_state_transition+0x140>
1c0039ac:	2a0005cc 	ld.bu	$r12,$r14,1(0x1)
1c0039b0:	001501ae 	move	$r14,$r13
1c0039b4:	58014580 	beq	$r12,$r0,324(0x144) # 1c003af8 <core_state_transition+0x1c8>
1c0039b8:	5802c193 	beq	$r12,$r19,704(0x2c0) # 1c003c78 <core_state_transition+0x348>
1c0039bc:	0015028d 	move	$r13,$r20
1c0039c0:	02bf418f 	addi.w	$r15,$r12,-48(0xfd0)
1c0039c4:	5fffd990 	bne	$r12,$r16,-40(0x3ffd8) # 1c00399c <core_state_transition+0x6c>
1c0039c8:	288040ac 	ld.w	$r12,$r5,16(0x10)
1c0039cc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0039d0:	298040ac 	st.w	$r12,$r5,16(0x10)
1c0039d4:	2a0005cc 	ld.bu	$r12,$r14,1(0x1)
1c0039d8:	001501ae 	move	$r14,$r13
1c0039dc:	58025580 	beq	$r12,$r0,596(0x254) # 1c003c30 <core_state_transition+0x300>
1c0039e0:	0280b00e 	addi.w	$r14,$r0,44(0x2c)
1c0039e4:	028005af 	addi.w	$r15,$r13,1(0x1)
1c0039e8:	5802458e 	beq	$r12,$r14,580(0x244) # 1c003c2c <core_state_transition+0x2fc>
1c0039ec:	02bf7c13 	addi.w	$r19,$r0,-33(0xfdf)
1c0039f0:	02811412 	addi.w	$r18,$r0,69(0x45)
1c0039f4:	02802414 	addi.w	$r20,$r0,9(0x9)
1c0039f8:	0280b004 	addi.w	$r4,$r0,44(0x2c)
1c0039fc:	02bf418e 	addi.w	$r14,$r12,-48(0xfd0)
1c003a00:	2980306e 	st.w	$r14,$r3,12(0xc)
1c003a04:	0014cd8c 	and	$r12,$r12,$r19
1c003a08:	2a003070 	ld.bu	$r16,$r3,12(0xc)
1c003a0c:	5800f992 	beq	$r12,$r18,248(0xf8) # 1c003b04 <core_state_transition+0x1d4>
1c003a10:	028005ee 	addi.w	$r14,$r15,1(0x1)
1c003a14:	6c01ce90 	bgeu	$r20,$r16,460(0x1cc) # 1c003be0 <core_state_transition+0x2b0>
1c003a18:	288050ac 	ld.w	$r12,$r5,20(0x14)
1c003a1c:	001501ee 	move	$r14,$r15
1c003a20:	02800404 	addi.w	$r4,$r0,1(0x1)
1c003a24:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003a28:	298050ac 	st.w	$r12,$r5,20(0x14)
1c003a2c:	2980022e 	st.w	$r14,$r17,0
1c003a30:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003a34:	4c000020 	jirl	$r0,$r1,0
1c003a38:	0280ac0c 	addi.w	$r12,$r0,43(0x2b)
1c003a3c:	580055ec 	beq	$r15,$r12,84(0x54) # 1c003a90 <core_state_transition+0x160>
1c003a40:	0280b40c 	addi.w	$r12,$r0,45(0x2d)
1c003a44:	58004dec 	beq	$r15,$r12,76(0x4c) # 1c003a90 <core_state_transition+0x160>
1c003a48:	0280b80c 	addi.w	$r12,$r0,46(0x2e)
1c003a4c:	5801adec 	beq	$r15,$r12,428(0x1ac) # 1c003bf8 <core_state_transition+0x2c8>
1c003a50:	288010ac 	ld.w	$r12,$r5,4(0x4)
1c003a54:	298000b2 	st.w	$r18,$r5,0
1c003a58:	02800404 	addi.w	$r4,$r0,1(0x1)
1c003a5c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003a60:	298010ac 	st.w	$r12,$r5,4(0x4)
1c003a64:	2980022e 	st.w	$r14,$r17,0
1c003a68:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003a6c:	4c000020 	jirl	$r0,$r1,0
1c003a70:	288040ac 	ld.w	$r12,$r5,16(0x10)
1c003a74:	001501ae 	move	$r14,$r13
1c003a78:	02800404 	addi.w	$r4,$r0,1(0x1)
1c003a7c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003a80:	298040ac 	st.w	$r12,$r5,16(0x10)
1c003a84:	2980022e 	st.w	$r14,$r17,0
1c003a88:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003a8c:	4c000020 	jirl	$r0,$r1,0
1c003a90:	298000b2 	st.w	$r18,$r5,0
1c003a94:	2a0005b2 	ld.bu	$r18,$r13,1(0x1)
1c003a98:	5801ce40 	beq	$r18,$r0,460(0x1cc) # 1c003c64 <core_state_transition+0x334>
1c003a9c:	028009ae 	addi.w	$r14,$r13,2(0x2)
1c003aa0:	5801c650 	beq	$r18,$r16,452(0x1c4) # 1c003c64 <core_state_transition+0x334>
1c003aa4:	02bf424c 	addi.w	$r12,$r18,-48(0xfd0)
1c003aa8:	2980306c 	st.w	$r12,$r3,12(0xc)
1c003aac:	288020af 	ld.w	$r15,$r5,8(0x8)
1c003ab0:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c003ab4:	02802410 	addi.w	$r16,$r0,9(0x9)
1c003ab8:	028005ef 	addi.w	$r15,$r15,1(0x1)
1c003abc:	6c00260c 	bgeu	$r16,$r12,36(0x24) # 1c003ae0 <core_state_transition+0x1b0>
1c003ac0:	0280b80c 	addi.w	$r12,$r0,46(0x2e)
1c003ac4:	5801524c 	beq	$r18,$r12,336(0x150) # 1c003c14 <core_state_transition+0x2e4>
1c003ac8:	298020af 	st.w	$r15,$r5,8(0x8)
1c003acc:	2980022e 	st.w	$r14,$r17,0
1c003ad0:	02800404 	addi.w	$r4,$r0,1(0x1)
1c003ad4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003ad8:	4c000020 	jirl	$r0,$r1,0
1c003adc:	03400000 	andi	$r0,$r0,0x0
1c003ae0:	298020af 	st.w	$r15,$r5,8(0x8)
1c003ae4:	2a0009ac 	ld.bu	$r12,$r13,2(0x2)
1c003ae8:	58001580 	beq	$r12,$r0,20(0x14) # 1c003afc <core_state_transition+0x1cc>
1c003aec:	0280b00f 	addi.w	$r15,$r0,44(0x2c)
1c003af0:	028005cd 	addi.w	$r13,$r14,1(0x1)
1c003af4:	5ffe958f 	bne	$r12,$r15,-364(0x3fe94) # 1c003988 <core_state_transition+0x58>
1c003af8:	001501ae 	move	$r14,$r13
1c003afc:	02801004 	addi.w	$r4,$r0,4(0x4)
1c003b00:	53ff87ff 	b	-124(0xfffff84) # 1c003a84 <core_state_transition+0x154>
1c003b04:	288050ac 	ld.w	$r12,$r5,20(0x14)
1c003b08:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003b0c:	298050ac 	st.w	$r12,$r5,20(0x14)
1c003b10:	2a0005ac 	ld.bu	$r12,$r13,1(0x1)
1c003b14:	58014580 	beq	$r12,$r0,324(0x144) # 1c003c58 <core_state_transition+0x328>
1c003b18:	0280b010 	addi.w	$r16,$r0,44(0x2c)
1c003b1c:	028005ee 	addi.w	$r14,$r15,1(0x1)
1c003b20:	58013d90 	beq	$r12,$r16,316(0x13c) # 1c003c5c <core_state_transition+0x32c>
1c003b24:	288030ad 	ld.w	$r13,$r5,12(0xc)
1c003b28:	02bf558c 	addi.w	$r12,$r12,-43(0xfd5)
1c003b2c:	0343f58c 	andi	$r12,$r12,0xfd
1c003b30:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c003b34:	298030ad 	st.w	$r13,$r5,12(0xc)
1c003b38:	58001980 	beq	$r12,$r0,24(0x18) # 1c003b50 <core_state_transition+0x220>
1c003b3c:	2980022e 	st.w	$r14,$r17,0
1c003b40:	02800404 	addi.w	$r4,$r0,1(0x1)
1c003b44:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003b48:	4c000020 	jirl	$r0,$r1,0
1c003b4c:	03400000 	andi	$r0,$r0,0x0
1c003b50:	2a0005ec 	ld.bu	$r12,$r15,1(0x1)
1c003b54:	5800fd80 	beq	$r12,$r0,252(0xfc) # 1c003c50 <core_state_transition+0x320>
1c003b58:	028009ee 	addi.w	$r14,$r15,2(0x2)
1c003b5c:	5800f590 	beq	$r12,$r16,244(0xf4) # 1c003c50 <core_state_transition+0x320>
1c003b60:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c003b64:	288060ad 	ld.w	$r13,$r5,24(0x18)
1c003b68:	2980306c 	st.w	$r12,$r3,12(0xc)
1c003b6c:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c003b70:	028005ad 	addi.w	$r13,$r13,1(0x1)
1c003b74:	02802412 	addi.w	$r18,$r0,9(0x9)
1c003b78:	298060ad 	st.w	$r13,$r5,24(0x18)
1c003b7c:	6bffc24c 	bltu	$r18,$r12,-64(0x3ffc0) # 1c003b3c <core_state_transition+0x20c>
1c003b80:	2a0009ec 	ld.bu	$r12,$r15,2(0x2)
1c003b84:	5800c580 	beq	$r12,$r0,196(0xc4) # 1c003c48 <core_state_transition+0x318>
1c003b88:	02800ded 	addi.w	$r13,$r15,3(0x3)
1c003b8c:	5800b990 	beq	$r12,$r16,184(0xb8) # 1c003c44 <core_state_transition+0x314>
1c003b90:	02802410 	addi.w	$r16,$r0,9(0x9)
1c003b94:	0280b012 	addi.w	$r18,$r0,44(0x2c)
1c003b98:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c003b9c:	2980306c 	st.w	$r12,$r3,12(0xc)
1c003ba0:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c003ba4:	028005af 	addi.w	$r15,$r13,1(0x1)
1c003ba8:	6c001e0c 	bgeu	$r16,$r12,28(0x1c) # 1c003bc4 <core_state_transition+0x294>
1c003bac:	288010ac 	ld.w	$r12,$r5,4(0x4)
1c003bb0:	001501ae 	move	$r14,$r13
1c003bb4:	02800404 	addi.w	$r4,$r0,1(0x1)
1c003bb8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003bbc:	298010ac 	st.w	$r12,$r5,4(0x4)
1c003bc0:	53fec7ff 	b	-316(0xffffec4) # 1c003a84 <core_state_transition+0x154>
1c003bc4:	2a0005cc 	ld.bu	$r12,$r14,1(0x1)
1c003bc8:	001501ae 	move	$r14,$r13
1c003bcc:	58007980 	beq	$r12,$r0,120(0x78) # 1c003c44 <core_state_transition+0x314>
1c003bd0:	58009d92 	beq	$r12,$r18,156(0x9c) # 1c003c6c <core_state_transition+0x33c>
1c003bd4:	001501ed 	move	$r13,$r15
1c003bd8:	53ffc3ff 	b	-64(0xfffffc0) # 1c003b98 <core_state_transition+0x268>
1c003bdc:	03400000 	andi	$r0,$r0,0x0
1c003be0:	2a0005ac 	ld.bu	$r12,$r13,1(0x1)
1c003be4:	001501ed 	move	$r13,$r15
1c003be8:	58004580 	beq	$r12,$r0,68(0x44) # 1c003c2c <core_state_transition+0x2fc>
1c003bec:	58004584 	beq	$r12,$r4,68(0x44) # 1c003c30 <core_state_transition+0x300>
1c003bf0:	001501cf 	move	$r15,$r14
1c003bf4:	53fe0bff 	b	-504(0xffffe08) # 1c0039fc <core_state_transition+0xcc>
1c003bf8:	298000b2 	st.w	$r18,$r5,0
1c003bfc:	2a0005ac 	ld.bu	$r12,$r13,1(0x1)
1c003c00:	58003180 	beq	$r12,$r0,48(0x30) # 1c003c30 <core_state_transition+0x300>
1c003c04:	028009af 	addi.w	$r15,$r13,2(0x2)
1c003c08:	58002590 	beq	$r12,$r16,36(0x24) # 1c003c2c <core_state_transition+0x2fc>
1c003c0c:	001501cd 	move	$r13,$r14
1c003c10:	53fddfff 	b	-548(0xffffddc) # 1c0039ec <core_state_transition+0xbc>
1c003c14:	298020af 	st.w	$r15,$r5,8(0x8)
1c003c18:	2a0009ac 	ld.bu	$r12,$r13,2(0x2)
1c003c1c:	58001580 	beq	$r12,$r0,20(0x14) # 1c003c30 <core_state_transition+0x300>
1c003c20:	0280b00d 	addi.w	$r13,$r0,44(0x2c)
1c003c24:	028005cf 	addi.w	$r15,$r14,1(0x1)
1c003c28:	5fffe58d 	bne	$r12,$r13,-28(0x3ffe4) # 1c003c0c <core_state_transition+0x2dc>
1c003c2c:	001501ee 	move	$r14,$r15
1c003c30:	02801404 	addi.w	$r4,$r0,5(0x5)
1c003c34:	53fe53ff 	b	-432(0xffffe50) # 1c003a84 <core_state_transition+0x154>
1c003c38:	00150004 	move	$r4,$r0
1c003c3c:	2980022e 	st.w	$r14,$r17,0
1c003c40:	4c000020 	jirl	$r0,$r1,0
1c003c44:	001501ae 	move	$r14,$r13
1c003c48:	02801c04 	addi.w	$r4,$r0,7(0x7)
1c003c4c:	53fe3bff 	b	-456(0xffffe38) # 1c003a84 <core_state_transition+0x154>
1c003c50:	02801804 	addi.w	$r4,$r0,6(0x6)
1c003c54:	53fe33ff 	b	-464(0xffffe30) # 1c003a84 <core_state_transition+0x154>
1c003c58:	001501ee 	move	$r14,$r15
1c003c5c:	02800c04 	addi.w	$r4,$r0,3(0x3)
1c003c60:	53fe27ff 	b	-476(0xffffe24) # 1c003a84 <core_state_transition+0x154>
1c003c64:	02800804 	addi.w	$r4,$r0,2(0x2)
1c003c68:	53fe1fff 	b	-484(0xffffe1c) # 1c003a84 <core_state_transition+0x154>
1c003c6c:	001501ee 	move	$r14,$r15
1c003c70:	02801c04 	addi.w	$r4,$r0,7(0x7)
1c003c74:	53fe13ff 	b	-496(0xffffe10) # 1c003a84 <core_state_transition+0x154>
1c003c78:	0015028e 	move	$r14,$r20
1c003c7c:	02801004 	addi.w	$r4,$r0,4(0x4)
1c003c80:	53fe07ff 	b	-508(0xffffe04) # 1c003a84 <core_state_transition+0x154>
1c003c84:	03400000 	andi	$r0,$r0,0x0
1c003c88:	03400000 	andi	$r0,$r0,0x0
1c003c8c:	03400000 	andi	$r0,$r0,0x0

1c003c90 <core_bench_state>:
1c003c90:	02be8063 	addi.w	$r3,$r3,-96(0xfa0)
1c003c94:	29816077 	st.w	$r23,$r3,88(0x58)
1c003c98:	29815078 	st.w	$r24,$r3,84(0x54)
1c003c9c:	02804077 	addi.w	$r23,$r3,16(0x10)
1c003ca0:	0280c078 	addi.w	$r24,$r3,48(0x30)
1c003ca4:	29817061 	st.w	$r1,$r3,92(0x5c)
1c003ca8:	29814079 	st.w	$r25,$r3,80(0x50)
1c003cac:	001500aa 	move	$r10,$r5
1c003cb0:	0015008b 	move	$r11,$r4
1c003cb4:	29803065 	st.w	$r5,$r3,12(0xc)
1c003cb8:	0281406e 	addi.w	$r14,$r3,80(0x50)
1c003cbc:	001502ed 	move	$r13,$r23
1c003cc0:	0015030c 	move	$r12,$r24
1c003cc4:	29800180 	st.w	$r0,$r12,0
1c003cc8:	298001a0 	st.w	$r0,$r13,0
1c003ccc:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c003cd0:	028011ad 	addi.w	$r13,$r13,4(0x4)
1c003cd4:	5ffff18e 	bne	$r12,$r14,-16(0x3fff0) # 1c003cc4 <core_bench_state+0x34>
1c003cd8:	2a00014d 	ld.bu	$r13,$r10,0
1c003cdc:	580135a0 	beq	$r13,$r0,308(0x134) # 1c003e10 <core_bench_state+0x180>
1c003ce0:	02803079 	addi.w	$r25,$r3,12(0xc)
1c003ce4:	0280c065 	addi.w	$r5,$r3,48(0x30)
1c003ce8:	00150324 	move	$r4,$r25
1c003cec:	57fc47ff 	bl	-956(0xffffc44) # 1c003930 <core_state_transition>
1c003cf0:	0281406c 	addi.w	$r12,$r3,80(0x50)
1c003cf4:	00408884 	slli.w	$r4,$r4,0x2
1c003cf8:	00101184 	add.w	$r4,$r12,$r4
1c003cfc:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c003d00:	28bf008c 	ld.w	$r12,$r4,-64(0xfc0)
1c003d04:	2a0001ad 	ld.bu	$r13,$r13,0
1c003d08:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003d0c:	29bf008c 	st.w	$r12,$r4,-64(0xfc0)
1c003d10:	5fffd5a0 	bne	$r13,$r0,-44(0x3ffd4) # 1c003ce4 <core_bench_state+0x54>
1c003d14:	2980306a 	st.w	$r10,$r3,12(0xc)
1c003d18:	00102d4b 	add.w	$r11,$r10,$r11
1c003d1c:	2a00014d 	ld.bu	$r13,$r10,0
1c003d20:	6c00e54b 	bgeu	$r10,$r11,228(0xe4) # 1c003e04 <core_bench_state+0x174>
1c003d24:	0015014c 	move	$r12,$r10
1c003d28:	0280b00f 	addi.w	$r15,$r0,44(0x2c)
1c003d2c:	50000800 	b	8(0x8) # 1c003d34 <core_bench_state+0xa4>
1c003d30:	2a00018d 	ld.bu	$r13,$r12,0
1c003d34:	001599ae 	xor	$r14,$r13,$r6
1c003d38:	580009af 	beq	$r13,$r15,8(0x8) # 1c003d40 <core_bench_state+0xb0>
1c003d3c:	2900018e 	st.b	$r14,$r12,0
1c003d40:	2880306c 	ld.w	$r12,$r3,12(0xc)
1c003d44:	0010218c 	add.w	$r12,$r12,$r8
1c003d48:	2980306c 	st.w	$r12,$r3,12(0xc)
1c003d4c:	6bffe58b 	bltu	$r12,$r11,-28(0x3ffe4) # 1c003d30 <core_bench_state+0xa0>
1c003d50:	2a00014c 	ld.bu	$r12,$r10,0
1c003d54:	2980306a 	st.w	$r10,$r3,12(0xc)
1c003d58:	02803079 	addi.w	$r25,$r3,12(0xc)
1c003d5c:	58003d80 	beq	$r12,$r0,60(0x3c) # 1c003d98 <core_bench_state+0x108>
1c003d60:	0280c065 	addi.w	$r5,$r3,48(0x30)
1c003d64:	00150324 	move	$r4,$r25
1c003d68:	57fbcbff 	bl	-1080(0xffffbc8) # 1c003930 <core_state_transition>
1c003d6c:	0281406c 	addi.w	$r12,$r3,80(0x50)
1c003d70:	00408884 	slli.w	$r4,$r4,0x2
1c003d74:	00101184 	add.w	$r4,$r12,$r4
1c003d78:	2880306d 	ld.w	$r13,$r3,12(0xc)
1c003d7c:	28bf008c 	ld.w	$r12,$r4,-64(0xfc0)
1c003d80:	2a0001ad 	ld.bu	$r13,$r13,0
1c003d84:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003d88:	29bf008c 	st.w	$r12,$r4,-64(0xfc0)
1c003d8c:	5fffd5a0 	bne	$r13,$r0,-44(0x3ffd4) # 1c003d60 <core_bench_state+0xd0>
1c003d90:	2980306a 	st.w	$r10,$r3,12(0xc)
1c003d94:	6c002d4b 	bgeu	$r10,$r11,44(0x2c) # 1c003dc0 <core_bench_state+0x130>
1c003d98:	0280b00e 	addi.w	$r14,$r0,44(0x2c)
1c003d9c:	03400000 	andi	$r0,$r0,0x0
1c003da0:	2a00014c 	ld.bu	$r12,$r10,0
1c003da4:	00159d8d 	xor	$r13,$r12,$r7
1c003da8:	5800098e 	beq	$r12,$r14,8(0x8) # 1c003db0 <core_bench_state+0x120>
1c003dac:	2900014d 	st.b	$r13,$r10,0
1c003db0:	2880306a 	ld.w	$r10,$r3,12(0xc)
1c003db4:	0010214a 	add.w	$r10,$r10,$r8
1c003db8:	2980306a 	st.w	$r10,$r3,12(0xc)
1c003dbc:	6bffe54b 	bltu	$r10,$r11,-28(0x3ffe4) # 1c003da0 <core_bench_state+0x110>
1c003dc0:	028082f9 	addi.w	$r25,$r23,32(0x20)
1c003dc4:	288002e4 	ld.w	$r4,$r23,0
1c003dc8:	00150125 	move	$r5,$r9
1c003dcc:	02801318 	addi.w	$r24,$r24,4(0x4)
1c003dd0:	5401c000 	bl	448(0x1c0) # 1c003f90 <crcu32>
1c003dd4:	00150085 	move	$r5,$r4
1c003dd8:	28bff304 	ld.w	$r4,$r24,-4(0xffc)
1c003ddc:	028012f7 	addi.w	$r23,$r23,4(0x4)
1c003de0:	5401b000 	bl	432(0x1b0) # 1c003f90 <crcu32>
1c003de4:	00150089 	move	$r9,$r4
1c003de8:	5fffdf37 	bne	$r25,$r23,-36(0x3ffdc) # 1c003dc4 <core_bench_state+0x134>
1c003dec:	28817061 	ld.w	$r1,$r3,92(0x5c)
1c003df0:	28816077 	ld.w	$r23,$r3,88(0x58)
1c003df4:	28815078 	ld.w	$r24,$r3,84(0x54)
1c003df8:	28814079 	ld.w	$r25,$r3,80(0x50)
1c003dfc:	02818063 	addi.w	$r3,$r3,96(0x60)
1c003e00:	4c000020 	jirl	$r0,$r1,0
1c003e04:	5fff5da0 	bne	$r13,$r0,-164(0x3ff5c) # 1c003d60 <core_bench_state+0xd0>
1c003e08:	53ffbbff 	b	-72(0xfffffb8) # 1c003dc0 <core_bench_state+0x130>
1c003e0c:	03400000 	andi	$r0,$r0,0x0
1c003e10:	2980306a 	st.w	$r10,$r3,12(0xc)
1c003e14:	00102d4b 	add.w	$r11,$r10,$r11
1c003e18:	6bff0d4b 	bltu	$r10,$r11,-244(0x3ff0c) # 1c003d24 <core_bench_state+0x94>
1c003e1c:	53ffa7ff 	b	-92(0xfffffa4) # 1c003dc0 <core_bench_state+0x130>

1c003e20 <get_seed_32>:
1c003e20:	0280140c 	addi.w	$r12,$r0,5(0x5)
1c003e24:	68006d84 	bltu	$r12,$r4,108(0x6c) # 1c003e90 <get_seed_32+0x70>
1c003e28:	1c00008c 	pcaddu12i	$r12,4(0x4)
1c003e2c:	02a0018c 	addi.w	$r12,$r12,-2048(0x800)
1c003e30:	00408884 	slli.w	$r4,$r4,0x2
1c003e34:	00101184 	add.w	$r4,$r12,$r4
1c003e38:	2880008c 	ld.w	$r12,$r4,0
1c003e3c:	4c000180 	jirl	$r0,$r12,0
1c003e40:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c003e44:	2888018c 	ld.w	$r12,$r12,512(0x200)
1c003e48:	28800184 	ld.w	$r4,$r12,0
1c003e4c:	4c000020 	jirl	$r0,$r1,0
1c003e50:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c003e54:	2887318c 	ld.w	$r12,$r12,460(0x1cc)
1c003e58:	28800184 	ld.w	$r4,$r12,0
1c003e5c:	4c000020 	jirl	$r0,$r1,0
1c003e60:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c003e64:	2888018c 	ld.w	$r12,$r12,512(0x200)
1c003e68:	28800184 	ld.w	$r4,$r12,0
1c003e6c:	4c000020 	jirl	$r0,$r1,0
1c003e70:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c003e74:	2886f18c 	ld.w	$r12,$r12,444(0x1bc)
1c003e78:	28800184 	ld.w	$r4,$r12,0
1c003e7c:	4c000020 	jirl	$r0,$r1,0
1c003e80:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c003e84:	2886d18c 	ld.w	$r12,$r12,436(0x1b4)
1c003e88:	28800184 	ld.w	$r4,$r12,0
1c003e8c:	4c000020 	jirl	$r0,$r1,0
1c003e90:	00150004 	move	$r4,$r0
1c003e94:	4c000020 	jirl	$r0,$r1,0
1c003e98:	03400000 	andi	$r0,$r0,0x0
1c003e9c:	03400000 	andi	$r0,$r0,0x0

1c003ea0 <crcu8>:
1c003ea0:	15ffff4f 	lu12i.w	$r15,-6(0xffffa)
1c003ea4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003ea8:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c003eac:	038005ef 	ori	$r15,$r15,0x1
1c003eb0:	001590ad 	xor	$r13,$r5,$r4
1c003eb4:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c003eb8:	004484a5 	srli.w	$r5,$r5,0x1
1c003ebc:	2980306c 	st.w	$r12,$r3,12(0xc)
1c003ec0:	034005ad 	andi	$r13,$r13,0x1
1c003ec4:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c003ec8:	0015bcae 	xor	$r14,$r5,$r15
1c003ecc:	00448484 	srli.w	$r4,$r4,0x1
1c003ed0:	58000da0 	beq	$r13,$r0,12(0xc) # 1c003edc <crcu8+0x3c>
1c003ed4:	2980306e 	st.w	$r14,$r3,12(0xc)
1c003ed8:	2a403065 	ld.hu	$r5,$r3,12(0xc)
1c003edc:	5fffd580 	bne	$r12,$r0,-44(0x3ffd4) # 1c003eb0 <crcu8+0x10>
1c003ee0:	001500a4 	move	$r4,$r5
1c003ee4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003ee8:	4c000020 	jirl	$r0,$r1,0
1c003eec:	03400000 	andi	$r0,$r0,0x0

1c003ef0 <crcu16>:
1c003ef0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003ef4:	29803064 	st.w	$r4,$r3,12(0xc)
1c003ef8:	2a00306e 	ld.bu	$r14,$r3,12(0xc)
1c003efc:	15ffff50 	lu12i.w	$r16,-6(0xffffa)
1c003f00:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c003f04:	03800610 	ori	$r16,$r16,0x1
1c003f08:	0015b8ad 	xor	$r13,$r5,$r14
1c003f0c:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c003f10:	004484a5 	srli.w	$r5,$r5,0x1
1c003f14:	2980306c 	st.w	$r12,$r3,12(0xc)
1c003f18:	034005ad 	andi	$r13,$r13,0x1
1c003f1c:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c003f20:	0015c0af 	xor	$r15,$r5,$r16
1c003f24:	004485ce 	srli.w	$r14,$r14,0x1
1c003f28:	58000da0 	beq	$r13,$r0,12(0xc) # 1c003f34 <crcu16+0x44>
1c003f2c:	2980306f 	st.w	$r15,$r3,12(0xc)
1c003f30:	2a403065 	ld.hu	$r5,$r3,12(0xc)
1c003f34:	5fffd580 	bne	$r12,$r0,-44(0x3ffd4) # 1c003f08 <crcu16+0x18>
1c003f38:	15ffff4f 	lu12i.w	$r15,-6(0xffffa)
1c003f3c:	0044a084 	srli.w	$r4,$r4,0x8
1c003f40:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c003f44:	038005ef 	ori	$r15,$r15,0x1
1c003f48:	001590ad 	xor	$r13,$r5,$r4
1c003f4c:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c003f50:	004484a5 	srli.w	$r5,$r5,0x1
1c003f54:	2980306c 	st.w	$r12,$r3,12(0xc)
1c003f58:	034005ad 	andi	$r13,$r13,0x1
1c003f5c:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c003f60:	0015bcae 	xor	$r14,$r5,$r15
1c003f64:	00448484 	srli.w	$r4,$r4,0x1
1c003f68:	58000da0 	beq	$r13,$r0,12(0xc) # 1c003f74 <crcu16+0x84>
1c003f6c:	2980306e 	st.w	$r14,$r3,12(0xc)
1c003f70:	2a403065 	ld.hu	$r5,$r3,12(0xc)
1c003f74:	5fffd580 	bne	$r12,$r0,-44(0x3ffd4) # 1c003f48 <crcu16+0x58>
1c003f78:	001500a4 	move	$r4,$r5
1c003f7c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003f80:	4c000020 	jirl	$r0,$r1,0
1c003f84:	03400000 	andi	$r0,$r0,0x0
1c003f88:	03400000 	andi	$r0,$r0,0x0
1c003f8c:	03400000 	andi	$r0,$r0,0x0

1c003f90 <crcu32>:
1c003f90:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003f94:	29803064 	st.w	$r4,$r3,12(0xc)
1c003f98:	00150091 	move	$r17,$r4
1c003f9c:	2a403064 	ld.hu	$r4,$r3,12(0xc)
1c003fa0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003fa4:	57ff4fff 	bl	-180(0xfffff4c) # 1c003ef0 <crcu16>
1c003fa8:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003fac:	00150085 	move	$r5,$r4
1c003fb0:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003fb4:	0044c224 	srli.w	$r4,$r17,0x10
1c003fb8:	53ff3bff 	b	-200(0xfffff38) # 1c003ef0 <crcu16>
1c003fbc:	03400000 	andi	$r0,$r0,0x0

1c003fc0 <crc16>:
1c003fc0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003fc4:	29403864 	st.h	$r4,$r3,14(0xe)
1c003fc8:	2a403864 	ld.hu	$r4,$r3,14(0xe)
1c003fcc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003fd0:	53ff23ff 	b	-224(0xfffff20) # 1c003ef0 <crcu16>
1c003fd4:	03400000 	andi	$r0,$r0,0x0
1c003fd8:	03400000 	andi	$r0,$r0,0x0
1c003fdc:	03400000 	andi	$r0,$r0,0x0

1c003fe0 <check_data_types>:
1c003fe0:	00150004 	move	$r4,$r0
1c003fe4:	4c000020 	jirl	$r0,$r1,0
1c003fe8:	03400000 	andi	$r0,$r0,0x0
1c003fec:	03400000 	andi	$r0,$r0,0x0

1c003ff0 <Proc_2>:
1c003ff0:	1c00078d 	pcaddu12i	$r13,60(0x3c)
1c003ff4:	288161ad 	ld.w	$r13,$r13,88(0x58)
1c003ff8:	280001ad 	ld.b	$r13,$r13,0
1c003ffc:	0281040c 	addi.w	$r12,$r0,65(0x41)
1c004000:	580009ac 	beq	$r13,$r12,8(0x8) # 1c004008 <Proc_2+0x18>
1c004004:	4c000020 	jirl	$r0,$r1,0
1c004008:	2880008c 	ld.w	$r12,$r4,0
1c00400c:	1c00078d 	pcaddu12i	$r13,60(0x3c)
1c004010:	2880e1ad 	ld.w	$r13,$r13,56(0x38)
1c004014:	288001ad 	ld.w	$r13,$r13,0
1c004018:	0280258c 	addi.w	$r12,$r12,9(0x9)
1c00401c:	0011358c 	sub.w	$r12,$r12,$r13
1c004020:	2980008c 	st.w	$r12,$r4,0
1c004024:	4c000020 	jirl	$r0,$r1,0
1c004028:	03400000 	andi	$r0,$r0,0x0
1c00402c:	03400000 	andi	$r0,$r0,0x0

1c004030 <Proc_3>:
1c004030:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c004034:	2880818c 	ld.w	$r12,$r12,32(0x20)
1c004038:	28800186 	ld.w	$r6,$r12,0
1c00403c:	580010c0 	beq	$r6,$r0,16(0x10) # 1c00404c <Proc_3+0x1c>
1c004040:	288000cd 	ld.w	$r13,$r6,0
1c004044:	2980008d 	st.w	$r13,$r4,0
1c004048:	28800186 	ld.w	$r6,$r12,0
1c00404c:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c004050:	28bfe18c 	ld.w	$r12,$r12,-8(0xff8)
1c004054:	28800185 	ld.w	$r5,$r12,0
1c004058:	028030c6 	addi.w	$r6,$r6,12(0xc)
1c00405c:	02802804 	addi.w	$r4,$r0,10(0xa)
1c004060:	500a0000 	b	2560(0xa00) # 1c004a60 <Proc_7>
1c004064:	03400000 	andi	$r0,$r0,0x0
1c004068:	03400000 	andi	$r0,$r0,0x0
1c00406c:	03400000 	andi	$r0,$r0,0x0

1c004070 <Proc_1>:
1c004070:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004074:	29800079 	st.w	$r25,$r3,0
1c004078:	1c000799 	pcaddu12i	$r25,60(0x3c)
1c00407c:	28bf6339 	ld.w	$r25,$r25,-40(0xfd8)
1c004080:	29801078 	st.w	$r24,$r3,4(0x4)
1c004084:	2880032c 	ld.w	$r12,$r25,0
1c004088:	28800098 	ld.w	$r24,$r4,0
1c00408c:	29802077 	st.w	$r23,$r3,8(0x8)
1c004090:	29803061 	st.w	$r1,$r3,12(0xc)
1c004094:	00150097 	move	$r23,$r4
1c004098:	0015030d 	move	$r13,$r24
1c00409c:	0280c18e 	addi.w	$r14,$r12,48(0x30)
1c0040a0:	28800192 	ld.w	$r18,$r12,0
1c0040a4:	28801191 	ld.w	$r17,$r12,4(0x4)
1c0040a8:	28802190 	ld.w	$r16,$r12,8(0x8)
1c0040ac:	2880318f 	ld.w	$r15,$r12,12(0xc)
1c0040b0:	028041ad 	addi.w	$r13,$r13,16(0x10)
1c0040b4:	0280418c 	addi.w	$r12,$r12,16(0x10)
1c0040b8:	29bfc1b2 	st.w	$r18,$r13,-16(0xff0)
1c0040bc:	29bfd1b1 	st.w	$r17,$r13,-12(0xff4)
1c0040c0:	29bfe1b0 	st.w	$r16,$r13,-8(0xff8)
1c0040c4:	29bff1af 	st.w	$r15,$r13,-4(0xffc)
1c0040c8:	5fffd98e 	bne	$r12,$r14,-40(0x3ffd8) # 1c0040a0 <Proc_1+0x30>
1c0040cc:	288002ed 	ld.w	$r13,$r23,0
1c0040d0:	0280140c 	addi.w	$r12,$r0,5(0x5)
1c0040d4:	298032ec 	st.w	$r12,$r23,12(0xc)
1c0040d8:	2980330c 	st.w	$r12,$r24,12(0xc)
1c0040dc:	00150304 	move	$r4,$r24
1c0040e0:	2980030d 	st.w	$r13,$r24,0
1c0040e4:	57ff4fff 	bl	-180(0xfffff4c) # 1c004030 <Proc_3>
1c0040e8:	2880130c 	ld.w	$r12,$r24,4(0x4)
1c0040ec:	58005580 	beq	$r12,$r0,84(0x54) # 1c004140 <Proc_1+0xd0>
1c0040f0:	288002ec 	ld.w	$r12,$r23,0
1c0040f4:	001502e4 	move	$r4,$r23
1c0040f8:	0280c191 	addi.w	$r17,$r12,48(0x30)
1c0040fc:	28800190 	ld.w	$r16,$r12,0
1c004100:	2880118f 	ld.w	$r15,$r12,4(0x4)
1c004104:	2880218e 	ld.w	$r14,$r12,8(0x8)
1c004108:	2880318d 	ld.w	$r13,$r12,12(0xc)
1c00410c:	02804084 	addi.w	$r4,$r4,16(0x10)
1c004110:	0280418c 	addi.w	$r12,$r12,16(0x10)
1c004114:	29bfc090 	st.w	$r16,$r4,-16(0xff0)
1c004118:	29bfd08f 	st.w	$r15,$r4,-12(0xff4)
1c00411c:	29bfe08e 	st.w	$r14,$r4,-8(0xff8)
1c004120:	29bff08d 	st.w	$r13,$r4,-4(0xffc)
1c004124:	5fffd991 	bne	$r12,$r17,-40(0x3ffd8) # 1c0040fc <Proc_1+0x8c>
1c004128:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00412c:	28802077 	ld.w	$r23,$r3,8(0x8)
1c004130:	28801078 	ld.w	$r24,$r3,4(0x4)
1c004134:	28800079 	ld.w	$r25,$r3,0
1c004138:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00413c:	4c000020 	jirl	$r0,$r1,0
1c004140:	288022e4 	ld.w	$r4,$r23,8(0x8)
1c004144:	0280180c 	addi.w	$r12,$r0,6(0x6)
1c004148:	02802305 	addi.w	$r5,$r24,8(0x8)
1c00414c:	2980330c 	st.w	$r12,$r24,12(0xc)
1c004150:	5408b000 	bl	2224(0x8b0) # 1c004a00 <Proc_6>
1c004154:	2880032c 	ld.w	$r12,$r25,0
1c004158:	28803304 	ld.w	$r4,$r24,12(0xc)
1c00415c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004160:	2880018c 	ld.w	$r12,$r12,0
1c004164:	28802077 	ld.w	$r23,$r3,8(0x8)
1c004168:	28800079 	ld.w	$r25,$r3,0
1c00416c:	2980030c 	st.w	$r12,$r24,0
1c004170:	02803306 	addi.w	$r6,$r24,12(0xc)
1c004174:	28801078 	ld.w	$r24,$r3,4(0x4)
1c004178:	02802805 	addi.w	$r5,$r0,10(0xa)
1c00417c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004180:	5008e000 	b	2272(0x8e0) # 1c004a60 <Proc_7>
1c004184:	03400000 	andi	$r0,$r0,0x0
1c004188:	03400000 	andi	$r0,$r0,0x0
1c00418c:	03400000 	andi	$r0,$r0,0x0

1c004190 <dhry_upstream_main>:
1c004190:	02bdc063 	addi.w	$r3,$r3,-144(0xf70)
1c004194:	0280c004 	addi.w	$r4,$r0,48(0x30)
1c004198:	29823061 	st.w	$r1,$r3,140(0x8c)
1c00419c:	2980106c 	st.w	$r12,$r3,4(0x4)
1c0041a0:	29821077 	st.w	$r23,$r3,132(0x84)
1c0041a4:	2981a07e 	st.w	$r30,$r3,104(0x68)
1c0041a8:	1c000797 	pcaddu12i	$r23,60(0x3c)
1c0041ac:	28ba52f7 	ld.w	$r23,$r23,-364(0xe94)
1c0041b0:	29822076 	st.w	$r22,$r3,136(0x88)
1c0041b4:	29820078 	st.w	$r24,$r3,128(0x80)
1c0041b8:	2981f079 	st.w	$r25,$r3,124(0x7c)
1c0041bc:	2981e07a 	st.w	$r26,$r3,120(0x78)
1c0041c0:	2981d07b 	st.w	$r27,$r3,116(0x74)
1c0041c4:	2981c07c 	st.w	$r28,$r3,112(0x70)
1c0041c8:	2981b07d 	st.w	$r29,$r3,108(0x6c)
1c0041cc:	2981907f 	st.w	$r31,$r3,100(0x64)
1c0041d0:	57cbb3ff 	bl	-13392(0xfffcbb0) # 1c000d80 <dhry_malloc>
1c0041d4:	298002e4 	st.w	$r4,$r23,0
1c0041d8:	0280c004 	addi.w	$r4,$r0,48(0x30)
1c0041dc:	57cba7ff 	bl	-13404(0xfffcba4) # 1c000d80 <dhry_malloc>
1c0041e0:	288002ee 	ld.w	$r14,$r23,0
1c0041e4:	02800810 	addi.w	$r16,$r0,2(0x2)
1c0041e8:	0280a00f 	addi.w	$r15,$r0,40(0x28)
1c0041ec:	1c00079e 	pcaddu12i	$r30,60(0x3c)
1c0041f0:	28b993de 	ld.w	$r30,$r30,-412(0xe64)
1c0041f4:	29802090 	st.w	$r16,$r4,8(0x8)
1c0041f8:	2980308f 	st.w	$r15,$r4,12(0xc)
1c0041fc:	0015008d 	move	$r13,$r4
1c004200:	298003c4 	st.w	$r4,$r30,0
1c004204:	29801080 	st.w	$r0,$r4,4(0x4)
1c004208:	298001ae 	st.w	$r14,$r13,0
1c00420c:	1c000065 	pcaddu12i	$r5,3(0x3)
1c004210:	02b930a5 	addi.w	$r5,$r5,-436(0xe4c)
1c004214:	02804084 	addi.w	$r4,$r4,16(0x10)
1c004218:	57cabbff 	bl	-13640(0xfffcab8) # 1c000cd0 <strcpy>
1c00421c:	1c000065 	pcaddu12i	$r5,3(0x3)
1c004220:	02b970a5 	addi.w	$r5,$r5,-420(0xe5c)
1c004224:	02808064 	addi.w	$r4,$r3,32(0x20)
1c004228:	57caabff 	bl	-13656(0xfffcaa8) # 1c000cd0 <strcpy>
1c00422c:	0280280d 	addi.w	$r13,$r0,10(0xa)
1c004230:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c004234:	28b8018c 	ld.w	$r12,$r12,-512(0xe00)
1c004238:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00423c:	02827084 	addi.w	$r4,$r4,156(0x9c)
1c004240:	2999718d 	st.w	$r13,$r12,1628(0x65c)
1c004244:	57cbcfff 	bl	-13364(0xfffcbcc) # 1c000e10 <dhry_printf>
1c004248:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00424c:	028fe084 	addi.w	$r4,$r4,1016(0x3f8)
1c004250:	57cbc3ff 	bl	-13376(0xfffcbc0) # 1c000e10 <dhry_printf>
1c004254:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004258:	02820084 	addi.w	$r4,$r4,128(0x80)
1c00425c:	57cbb7ff 	bl	-13388(0xfffcbb4) # 1c000e10 <dhry_printf>
1c004260:	1c00078d 	pcaddu12i	$r13,60(0x3c)
1c004264:	02bf21ad 	addi.w	$r13,$r13,-56(0xfc8)
1c004268:	288001ad 	ld.w	$r13,$r13,0
1c00426c:	2880106c 	ld.w	$r12,$r3,4(0x4)
1c004270:	5806ada0 	beq	$r13,$r0,1708(0x6ac) # 1c00491c <dhry_upstream_main+0x78c>
1c004274:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004278:	028ff084 	addi.w	$r4,$r4,1020(0x3fc)
1c00427c:	57cb97ff 	bl	-13420(0xfffcb94) # 1c000e10 <dhry_printf>
1c004280:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004284:	02815084 	addi.w	$r4,$r4,84(0x54)
1c004288:	57cb8bff 	bl	-13432(0xfffcb88) # 1c000e10 <dhry_printf>
1c00428c:	2880106c 	ld.w	$r12,$r3,4(0x4)
1c004290:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004294:	0290f084 	addi.w	$r4,$r4,1084(0x43c)
1c004298:	2980106c 	st.w	$r12,$r3,4(0x4)
1c00429c:	57cb77ff 	bl	-13452(0xfffcb74) # 1c000e10 <dhry_printf>
1c0042a0:	02810065 	addi.w	$r5,$r3,64(0x40)
1c0042a4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0042a8:	02918084 	addi.w	$r4,$r4,1120(0x460)
1c0042ac:	57cb17ff 	bl	-13548(0xfffcb14) # 1c000dc0 <dhry_scanf>
1c0042b0:	2881006d 	ld.w	$r13,$r3,64(0x40)
1c0042b4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0042b8:	02808084 	addi.w	$r4,$r4,32(0x20)
1c0042bc:	1c00079a 	pcaddu12i	$r26,60(0x3c)
1c0042c0:	28b6335a 	ld.w	$r26,$r26,-628(0xd8c)
1c0042c4:	001501b7 	move	$r23,$r13
1c0042c8:	2980306d 	st.w	$r13,$r3,12(0xc)
1c0042cc:	57cb47ff 	bl	-13500(0xfffcb44) # 1c000e10 <dhry_printf>
1c0042d0:	001502e5 	move	$r5,$r23
1c0042d4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0042d8:	0290d084 	addi.w	$r4,$r4,1076(0x434)
1c0042dc:	57cb37ff 	bl	-13516(0xfffcb34) # 1c000e10 <dhry_printf>
1c0042e0:	00150004 	move	$r4,$r0
1c0042e4:	57cdcfff 	bl	-12852(0xfffcdcc) # 1c0010b0 <dhry_time>
1c0042e8:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c0042ec:	28b5018c 	ld.w	$r12,$r12,-704(0xd40)
1c0042f0:	29800184 	st.w	$r4,$r12,0
1c0042f4:	001502ed 	move	$r13,$r23
1c0042f8:	2880106c 	ld.w	$r12,$r3,4(0x4)
1c0042fc:	1c00079b 	pcaddu12i	$r27,60(0x3c)
1c004300:	28b5837b 	ld.w	$r27,$r27,-672(0xd60)
1c004304:	1c000797 	pcaddu12i	$r23,60(0x3c)
1c004308:	28b522f7 	ld.w	$r23,$r23,-696(0xd48)
1c00430c:	1c00079c 	pcaddu12i	$r28,60(0x3c)
1c004310:	28b4e39c 	ld.w	$r28,$r28,-712(0xd38)
1c004314:	6401800d 	bge	$r0,$r13,384(0x180) # 1c004494 <dhry_upstream_main+0x304>
1c004318:	2880306c 	ld.w	$r12,$r3,12(0xc)
1c00431c:	02800419 	addi.w	$r25,$r0,1(0x1)
1c004320:	1c00079a 	pcaddu12i	$r26,60(0x3c)
1c004324:	28b4a35a 	ld.w	$r26,$r26,-728(0xd28)
1c004328:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00432c:	2980206c 	st.w	$r12,$r3,8(0x8)
1c004330:	1c00079b 	pcaddu12i	$r27,60(0x3c)
1c004334:	28b4b37b 	ld.w	$r27,$r27,-724(0xd2c)
1c004338:	1c000797 	pcaddu12i	$r23,60(0x3c)
1c00433c:	28b452f7 	ld.w	$r23,$r23,-748(0xd14)
1c004340:	1c00079c 	pcaddu12i	$r28,60(0x3c)
1c004344:	28b4139c 	ld.w	$r28,$r28,-764(0xd04)
1c004348:	0280041d 	addi.w	$r29,$r0,1(0x1)
1c00434c:	1c00007f 	pcaddu12i	$r31,3(0x3)
1c004350:	028fb3ff 	addi.w	$r31,$r31,1004(0x3ec)
1c004354:	0281080c 	addi.w	$r12,$r0,66(0x42)
1c004358:	0281040d 	addi.w	$r13,$r0,65(0x41)
1c00435c:	1c000065 	pcaddu12i	$r5,3(0x3)
1c004360:	02b4f0a5 	addi.w	$r5,$r5,-708(0xd3c)
1c004364:	02810064 	addi.w	$r4,$r3,64(0x40)
1c004368:	2900034d 	st.b	$r13,$r26,0
1c00436c:	290002ec 	st.b	$r12,$r23,0
1c004370:	2980037d 	st.w	$r29,$r27,0
1c004374:	57c95fff 	bl	-13988(0xfffc95c) # 1c000cd0 <strcpy>
1c004378:	02810065 	addi.w	$r5,$r3,64(0x40)
1c00437c:	02808064 	addi.w	$r4,$r3,32(0x20)
1c004380:	2980707d 	st.w	$r29,$r3,28(0x1c)
1c004384:	5407ac00 	bl	1964(0x7ac) # 1c004b30 <Func_2>
1c004388:	0240048d 	sltui	$r13,$r4,1(0x1)
1c00438c:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c004390:	02806066 	addi.w	$r6,$r3,24(0x18)
1c004394:	02800c05 	addi.w	$r5,$r0,3(0x3)
1c004398:	02800804 	addi.w	$r4,$r0,2(0x2)
1c00439c:	2980036d 	st.w	$r13,$r27,0
1c0043a0:	2980606c 	st.w	$r12,$r3,24(0x18)
1c0043a4:	5406bc00 	bl	1724(0x6bc) # 1c004a60 <Proc_7>
1c0043a8:	28806067 	ld.w	$r7,$r3,24(0x18)
1c0043ac:	02800c06 	addi.w	$r6,$r0,3(0x3)
1c0043b0:	1c000785 	pcaddu12i	$r5,60(0x3c)
1c0043b4:	28b200a5 	ld.w	$r5,$r5,-896(0xc80)
1c0043b8:	1c000784 	pcaddu12i	$r4,60(0x3c)
1c0043bc:	28b28084 	ld.w	$r4,$r4,-864(0xca0)
1c0043c0:	5406c000 	bl	1728(0x6c0) # 1c004a80 <Proc_8>
1c0043c4:	288003c4 	ld.w	$r4,$r30,0
1c0043c8:	02802418 	addi.w	$r24,$r0,9(0x9)
1c0043cc:	57fca7ff 	bl	-860(0xffffca4) # 1c004070 <Proc_1>
1c0043d0:	280002ed 	ld.b	$r13,$r23,0
1c0043d4:	0281000c 	addi.w	$r12,$r0,64(0x40)
1c0043d8:	6400758d 	bge	$r12,$r13,116(0x74) # 1c00444c <dhry_upstream_main+0x2bc>
1c0043dc:	02810416 	addi.w	$r22,$r0,65(0x41)
1c0043e0:	02800c18 	addi.w	$r24,$r0,3(0x3)
1c0043e4:	50001800 	b	24(0x18) # 1c0043fc <dhry_upstream_main+0x26c>
1c0043e8:	028006cc 	addi.w	$r12,$r22,1(0x1)
1c0043ec:	2980106c 	st.w	$r12,$r3,4(0x4)
1c0043f0:	280002ed 	ld.b	$r13,$r23,0
1c0043f4:	28001076 	ld.b	$r22,$r3,4(0x4)
1c0043f8:	60004db6 	blt	$r13,$r22,76(0x4c) # 1c004444 <dhry_upstream_main+0x2b4>
1c0043fc:	02810c05 	addi.w	$r5,$r0,67(0x43)
1c004400:	001502c4 	move	$r4,$r22
1c004404:	5406ec00 	bl	1772(0x6ec) # 1c004af0 <Func_1>
1c004408:	2880706d 	ld.w	$r13,$r3,28(0x1c)
1c00440c:	5fffdc8d 	bne	$r4,$r13,-36(0x3ffdc) # 1c0043e8 <dhry_upstream_main+0x258>
1c004410:	02807065 	addi.w	$r5,$r3,28(0x1c)
1c004414:	00150004 	move	$r4,$r0
1c004418:	5405e800 	bl	1512(0x5e8) # 1c004a00 <Proc_6>
1c00441c:	001503e5 	move	$r5,$r31
1c004420:	02810064 	addi.w	$r4,$r3,64(0x40)
1c004424:	57c8afff 	bl	-14164(0xfffc8ac) # 1c000cd0 <strcpy>
1c004428:	028006cc 	addi.w	$r12,$r22,1(0x1)
1c00442c:	2980106c 	st.w	$r12,$r3,4(0x4)
1c004430:	280002ed 	ld.b	$r13,$r23,0
1c004434:	28001076 	ld.b	$r22,$r3,4(0x4)
1c004438:	29800399 	st.w	$r25,$r28,0
1c00443c:	00150338 	move	$r24,$r25
1c004440:	67ffbdb6 	bge	$r13,$r22,-68(0x3ffbc) # 1c0043fc <dhry_upstream_main+0x26c>
1c004444:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c004448:	001c3318 	mul.w	$r24,$r24,$r12
1c00444c:	2880606e 	ld.w	$r14,$r3,24(0x18)
1c004450:	2800034f 	ld.b	$r15,$r26,0
1c004454:	02810410 	addi.w	$r16,$r0,65(0x41)
1c004458:	00203b0d 	div.w	$r13,$r24,$r14
1c00445c:	5c0009c0 	bne	$r14,$r0,8(0x8) # 1c004464 <dhry_upstream_main+0x2d4>
1c004460:	002a0007 	break	0x7
1c004464:	001501ac 	move	$r12,$r13
1c004468:	5c0011f0 	bne	$r15,$r16,16(0x10) # 1c004478 <dhry_upstream_main+0x2e8>
1c00446c:	2880038f 	ld.w	$r15,$r28,0
1c004470:	028025ac 	addi.w	$r12,$r13,9(0x9)
1c004474:	00113d8c 	sub.w	$r12,$r12,$r15
1c004478:	2880206f 	ld.w	$r15,$r3,8(0x8)
1c00447c:	02800739 	addi.w	$r25,$r25,1(0x1)
1c004480:	5ffed72f 	bne	$r25,$r15,-300(0x3fed4) # 1c004354 <dhry_upstream_main+0x1c4>
1c004484:	00113b18 	sub.w	$r24,$r24,$r14
1c004488:	02801c19 	addi.w	$r25,$r0,7(0x7)
1c00448c:	001c6719 	mul.w	$r25,$r24,$r25
1c004490:	00113739 	sub.w	$r25,$r25,$r13
1c004494:	00150004 	move	$r4,$r0
1c004498:	2980106c 	st.w	$r12,$r3,4(0x4)
1c00449c:	1c000798 	pcaddu12i	$r24,60(0x3c)
1c0044a0:	28ae7318 	ld.w	$r24,$r24,-1124(0xb9c)
1c0044a4:	57cc0fff 	bl	-13300(0xfffcc0c) # 1c0010b0 <dhry_time>
1c0044a8:	29800304 	st.w	$r4,$r24,0
1c0044ac:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0044b0:	028ab084 	addi.w	$r4,$r4,684(0x2ac)
1c0044b4:	57c95fff 	bl	-13988(0xfffc95c) # 1c000e10 <dhry_printf>
1c0044b8:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0044bc:	02b87084 	addi.w	$r4,$r4,-484(0xe1c)
1c0044c0:	57c953ff 	bl	-14000(0xfffc950) # 1c000e10 <dhry_printf>
1c0044c4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0044c8:	028a9084 	addi.w	$r4,$r4,676(0x2a4)
1c0044cc:	57c947ff 	bl	-14012(0xfffc944) # 1c000e10 <dhry_printf>
1c0044d0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0044d4:	02b81084 	addi.w	$r4,$r4,-508(0xe04)
1c0044d8:	57c93bff 	bl	-14024(0xfffc938) # 1c000e10 <dhry_printf>
1c0044dc:	28800385 	ld.w	$r5,$r28,0
1c0044e0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0044e4:	028b0084 	addi.w	$r4,$r4,704(0x2c0)
1c0044e8:	57c92bff 	bl	-14040(0xfffc928) # 1c000e10 <dhry_printf>
1c0044ec:	02801405 	addi.w	$r5,$r0,5(0x5)
1c0044f0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0044f4:	028b3084 	addi.w	$r4,$r4,716(0x2cc)
1c0044f8:	57c91bff 	bl	-14056(0xfffc918) # 1c000e10 <dhry_printf>
1c0044fc:	28800365 	ld.w	$r5,$r27,0
1c004500:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004504:	028b6084 	addi.w	$r4,$r4,728(0x2d8)
1c004508:	57c90bff 	bl	-14072(0xfffc908) # 1c000e10 <dhry_printf>
1c00450c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004510:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004514:	028ab084 	addi.w	$r4,$r4,684(0x2ac)
1c004518:	57c8fbff 	bl	-14088(0xfffc8f8) # 1c000e10 <dhry_printf>
1c00451c:	28000345 	ld.b	$r5,$r26,0
1c004520:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004524:	028b5084 	addi.w	$r4,$r4,724(0x2d4)
1c004528:	57c8ebff 	bl	-14104(0xfffc8e8) # 1c000e10 <dhry_printf>
1c00452c:	02810405 	addi.w	$r5,$r0,65(0x41)
1c004530:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004534:	028b8084 	addi.w	$r4,$r4,736(0x2e0)
1c004538:	57c8dbff 	bl	-14120(0xfffc8d8) # 1c000e10 <dhry_printf>
1c00453c:	280002e5 	ld.b	$r5,$r23,0
1c004540:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004544:	028bb084 	addi.w	$r4,$r4,748(0x2ec)
1c004548:	1c000797 	pcaddu12i	$r23,60(0x3c)
1c00454c:	28abd2f7 	ld.w	$r23,$r23,-1292(0xaf4)
1c004550:	57c8c3ff 	bl	-14144(0xfffc8c0) # 1c000e10 <dhry_printf>
1c004554:	02810805 	addi.w	$r5,$r0,66(0x42)
1c004558:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00455c:	028ae084 	addi.w	$r4,$r4,696(0x2b8)
1c004560:	57c8b3ff 	bl	-14160(0xfffc8b0) # 1c000e10 <dhry_printf>
1c004564:	1c00078d 	pcaddu12i	$r13,60(0x3c)
1c004568:	28abd1ad 	ld.w	$r13,$r13,-1292(0xaf4)
1c00456c:	288081a5 	ld.w	$r5,$r13,32(0x20)
1c004570:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004574:	028b6084 	addi.w	$r4,$r4,728(0x2d8)
1c004578:	57c89bff 	bl	-14184(0xfffc898) # 1c000e10 <dhry_printf>
1c00457c:	02801c05 	addi.w	$r5,$r0,7(0x7)
1c004580:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004584:	0288f084 	addi.w	$r4,$r4,572(0x23c)
1c004588:	57c88bff 	bl	-14200(0xfffc888) # 1c000e10 <dhry_printf>
1c00458c:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c004590:	28aa918c 	ld.w	$r12,$r12,-1372(0xaa4)
1c004594:	28997185 	ld.w	$r5,$r12,1628(0x65c)
1c004598:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00459c:	028b3084 	addi.w	$r4,$r4,716(0x2cc)
1c0045a0:	57c873ff 	bl	-14224(0xfffc870) # 1c000e10 <dhry_printf>
1c0045a4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0045a8:	028b7084 	addi.w	$r4,$r4,732(0x2dc)
1c0045ac:	57c867ff 	bl	-14236(0xfffc864) # 1c000e10 <dhry_printf>
1c0045b0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0045b4:	028bf084 	addi.w	$r4,$r4,764(0x2fc)
1c0045b8:	57c85bff 	bl	-14248(0xfffc858) # 1c000e10 <dhry_printf>
1c0045bc:	288003cd 	ld.w	$r13,$r30,0
1c0045c0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0045c4:	028be084 	addi.w	$r4,$r4,760(0x2f8)
1c0045c8:	288001a5 	ld.w	$r5,$r13,0
1c0045cc:	57c847ff 	bl	-14268(0xfffc844) # 1c000e10 <dhry_printf>
1c0045d0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0045d4:	028c1084 	addi.w	$r4,$r4,772(0x304)
1c0045d8:	57c83bff 	bl	-14280(0xfffc838) # 1c000e10 <dhry_printf>
1c0045dc:	288003cd 	ld.w	$r13,$r30,0
1c0045e0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0045e4:	028ca084 	addi.w	$r4,$r4,808(0x328)
1c0045e8:	288011a5 	ld.w	$r5,$r13,4(0x4)
1c0045ec:	57c827ff 	bl	-14300(0xfffc824) # 1c000e10 <dhry_printf>
1c0045f0:	00150005 	move	$r5,$r0
1c0045f4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0045f8:	02872084 	addi.w	$r4,$r4,456(0x1c8)
1c0045fc:	57c817ff 	bl	-14316(0xfffc814) # 1c000e10 <dhry_printf>
1c004600:	288003cd 	ld.w	$r13,$r30,0
1c004604:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004608:	028c8084 	addi.w	$r4,$r4,800(0x320)
1c00460c:	288021a5 	ld.w	$r5,$r13,8(0x8)
1c004610:	57c803ff 	bl	-14336(0xfffc800) # 1c000e10 <dhry_printf>
1c004614:	02800805 	addi.w	$r5,$r0,2(0x2)
1c004618:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00461c:	02869084 	addi.w	$r4,$r4,420(0x1a4)
1c004620:	57c7f3ff 	bl	-14352(0xfffc7f0) # 1c000e10 <dhry_printf>
1c004624:	288003cd 	ld.w	$r13,$r30,0
1c004628:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00462c:	028c6084 	addi.w	$r4,$r4,792(0x318)
1c004630:	288031a5 	ld.w	$r5,$r13,12(0xc)
1c004634:	57c7dfff 	bl	-14372(0xfffc7dc) # 1c000e10 <dhry_printf>
1c004638:	02804405 	addi.w	$r5,$r0,17(0x11)
1c00463c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004640:	02860084 	addi.w	$r4,$r4,384(0x180)
1c004644:	57c7cfff 	bl	-14388(0xfffc7cc) # 1c000e10 <dhry_printf>
1c004648:	288003c5 	ld.w	$r5,$r30,0
1c00464c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004650:	028c4084 	addi.w	$r4,$r4,784(0x310)
1c004654:	028040a5 	addi.w	$r5,$r5,16(0x10)
1c004658:	57c7bbff 	bl	-14408(0xfffc7b8) # 1c000e10 <dhry_printf>
1c00465c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004660:	028c7084 	addi.w	$r4,$r4,796(0x31c)
1c004664:	57c7afff 	bl	-14420(0xfffc7ac) # 1c000e10 <dhry_printf>
1c004668:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00466c:	028d2084 	addi.w	$r4,$r4,840(0x348)
1c004670:	57c7a3ff 	bl	-14432(0xfffc7a0) # 1c000e10 <dhry_printf>
1c004674:	288002ed 	ld.w	$r13,$r23,0
1c004678:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00467c:	02890084 	addi.w	$r4,$r4,576(0x240)
1c004680:	288001a5 	ld.w	$r5,$r13,0
1c004684:	57c78fff 	bl	-14452(0xfffc78c) # 1c000e10 <dhry_printf>
1c004688:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00468c:	028cf084 	addi.w	$r4,$r4,828(0x33c)
1c004690:	57c783ff 	bl	-14464(0xfffc780) # 1c000e10 <dhry_printf>
1c004694:	288002ed 	ld.w	$r13,$r23,0
1c004698:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00469c:	0289c084 	addi.w	$r4,$r4,624(0x270)
1c0046a0:	288011a5 	ld.w	$r5,$r13,4(0x4)
1c0046a4:	57c76fff 	bl	-14484(0xfffc76c) # 1c000e10 <dhry_printf>
1c0046a8:	00150005 	move	$r5,$r0
1c0046ac:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0046b0:	02844084 	addi.w	$r4,$r4,272(0x110)
1c0046b4:	57c75fff 	bl	-14500(0xfffc75c) # 1c000e10 <dhry_printf>
1c0046b8:	288002ed 	ld.w	$r13,$r23,0
1c0046bc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0046c0:	0289a084 	addi.w	$r4,$r4,616(0x268)
1c0046c4:	288021a5 	ld.w	$r5,$r13,8(0x8)
1c0046c8:	57c74bff 	bl	-14520(0xfffc748) # 1c000e10 <dhry_printf>
1c0046cc:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0046d0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0046d4:	0283b084 	addi.w	$r4,$r4,236(0xec)
1c0046d8:	57c73bff 	bl	-14536(0xfffc738) # 1c000e10 <dhry_printf>
1c0046dc:	288002ed 	ld.w	$r13,$r23,0
1c0046e0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0046e4:	02898084 	addi.w	$r4,$r4,608(0x260)
1c0046e8:	288031a5 	ld.w	$r5,$r13,12(0xc)
1c0046ec:	57c727ff 	bl	-14556(0xfffc724) # 1c000e10 <dhry_printf>
1c0046f0:	02804805 	addi.w	$r5,$r0,18(0x12)
1c0046f4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0046f8:	02832084 	addi.w	$r4,$r4,200(0xc8)
1c0046fc:	57c717ff 	bl	-14572(0xfffc714) # 1c000e10 <dhry_printf>
1c004700:	288002e5 	ld.w	$r5,$r23,0
1c004704:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004708:	02896084 	addi.w	$r4,$r4,600(0x258)
1c00470c:	028040a5 	addi.w	$r5,$r5,16(0x10)
1c004710:	57c703ff 	bl	-14592(0xfffc700) # 1c000e10 <dhry_printf>
1c004714:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004718:	02899084 	addi.w	$r4,$r4,612(0x264)
1c00471c:	57c6f7ff 	bl	-14604(0xfffc6f4) # 1c000e10 <dhry_printf>
1c004720:	2880106c 	ld.w	$r12,$r3,4(0x4)
1c004724:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004728:	028b8084 	addi.w	$r4,$r4,736(0x2e0)
1c00472c:	00150185 	move	$r5,$r12
1c004730:	57c6e3ff 	bl	-14624(0xfffc6e0) # 1c000e10 <dhry_printf>
1c004734:	02801405 	addi.w	$r5,$r0,5(0x5)
1c004738:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00473c:	02821084 	addi.w	$r4,$r4,132(0x84)
1c004740:	57c6d3ff 	bl	-14640(0xfffc6d0) # 1c000e10 <dhry_printf>
1c004744:	00150325 	move	$r5,$r25
1c004748:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00474c:	028b6084 	addi.w	$r4,$r4,728(0x2d8)
1c004750:	57c6c3ff 	bl	-14656(0xfffc6c0) # 1c000e10 <dhry_printf>
1c004754:	02803405 	addi.w	$r5,$r0,13(0xd)
1c004758:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00475c:	02819084 	addi.w	$r4,$r4,100(0x64)
1c004760:	57c6b3ff 	bl	-14672(0xfffc6b0) # 1c000e10 <dhry_printf>
1c004764:	28806065 	ld.w	$r5,$r3,24(0x18)
1c004768:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00476c:	028b5084 	addi.w	$r4,$r4,724(0x2d4)
1c004770:	57c6a3ff 	bl	-14688(0xfffc6a0) # 1c000e10 <dhry_printf>
1c004774:	02801c05 	addi.w	$r5,$r0,7(0x7)
1c004778:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00477c:	02811084 	addi.w	$r4,$r4,68(0x44)
1c004780:	57c693ff 	bl	-14704(0xfffc690) # 1c000e10 <dhry_printf>
1c004784:	28807065 	ld.w	$r5,$r3,28(0x1c)
1c004788:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00478c:	028b4084 	addi.w	$r4,$r4,720(0x2d0)
1c004790:	57c683ff 	bl	-14720(0xfffc680) # 1c000e10 <dhry_printf>
1c004794:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004798:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00479c:	02809084 	addi.w	$r4,$r4,36(0x24)
1c0047a0:	57c673ff 	bl	-14736(0xfffc670) # 1c000e10 <dhry_printf>
1c0047a4:	02808065 	addi.w	$r5,$r3,32(0x20)
1c0047a8:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0047ac:	028b3084 	addi.w	$r4,$r4,716(0x2cc)
1c0047b0:	57c663ff 	bl	-14752(0xfffc660) # 1c000e10 <dhry_printf>
1c0047b4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0047b8:	028b7084 	addi.w	$r4,$r4,732(0x2dc)
1c0047bc:	57c657ff 	bl	-14764(0xfffc654) # 1c000e10 <dhry_printf>
1c0047c0:	02810065 	addi.w	$r5,$r3,64(0x40)
1c0047c4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0047c8:	028c1084 	addi.w	$r4,$r4,772(0x304)
1c0047cc:	57c647ff 	bl	-14780(0xfffc644) # 1c000e10 <dhry_printf>
1c0047d0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0047d4:	028c5084 	addi.w	$r4,$r4,788(0x314)
1c0047d8:	57c63bff 	bl	-14792(0xfffc638) # 1c000e10 <dhry_printf>
1c0047dc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0047e0:	02abe084 	addi.w	$r4,$r4,-1288(0xaf8)
1c0047e4:	57c62fff 	bl	-14804(0xfffc62c) # 1c000e10 <dhry_printf>
1c0047e8:	1c00078c 	pcaddu12i	$r12,60(0x3c)
1c0047ec:	28a1018c 	ld.w	$r12,$r12,-1984(0x840)
1c0047f0:	2880018e 	ld.w	$r14,$r12,0
1c0047f4:	28800304 	ld.w	$r4,$r24,0
1c0047f8:	1c00078d 	pcaddu12i	$r13,60(0x3c)
1c0047fc:	28a0b1ad 	ld.w	$r13,$r13,-2004(0x82c)
1c004800:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004804:	00113884 	sub.w	$r4,$r4,$r14
1c004808:	298001a4 	st.w	$r4,$r13,0
1c00480c:	64013584 	bge	$r12,$r4,308(0x134) # 1c004940 <dhry_upstream_main+0x7b0>
1c004810:	5412a000 	bl	4768(0x12a0) # 1c005ab0 <__floatsisf>
1c004814:	0015009a 	move	$r26,$r4
1c004818:	28803064 	ld.w	$r4,$r3,12(0xc)
1c00481c:	1c000778 	pcaddu12i	$r24,59(0x3b)
1c004820:	289ff318 	ld.w	$r24,$r24,2044(0x7fc)
1c004824:	1c000777 	pcaddu12i	$r23,59(0x3b)
1c004828:	289ff2f7 	ld.w	$r23,$r23,2044(0x7fc)
1c00482c:	54128400 	bl	4740(0x1284) # 1c005ab0 <__floatsisf>
1c004830:	00150099 	move	$r25,$r4
1c004834:	00150344 	move	$r4,$r26
1c004838:	5422f800 	bl	8952(0x22f8) # 1c006b30 <__extendsfdf2>
1c00483c:	1c00006c 	pcaddu12i	$r12,3(0x3)
1c004840:	028e918c 	addi.w	$r12,$r12,932(0x3a4)
1c004844:	28800186 	ld.w	$r6,$r12,0
1c004848:	28801187 	ld.w	$r7,$r12,4(0x4)
1c00484c:	541c3400 	bl	7220(0x1c34) # 1c006480 <__muldf3>
1c004850:	0015009c 	move	$r28,$r4
1c004854:	00150324 	move	$r4,$r25
1c004858:	001500bd 	move	$r29,$r5
1c00485c:	5422d400 	bl	8916(0x22d4) # 1c006b30 <__extendsfdf2>
1c004860:	00150086 	move	$r6,$r4
1c004864:	001500a7 	move	$r7,$r5
1c004868:	00150384 	move	$r4,$r28
1c00486c:	001503a5 	move	$r5,$r29
1c004870:	5413d000 	bl	5072(0x13d0) # 1c005c40 <__divdf3>
1c004874:	54243c00 	bl	9276(0x243c) # 1c006cb0 <__truncdfsf2>
1c004878:	00150345 	move	$r5,$r26
1c00487c:	29800304 	st.w	$r4,$r24,0
1c004880:	00150324 	move	$r4,$r25
1c004884:	540dec00 	bl	3564(0xdec) # 1c005670 <__divsf3>
1c004888:	298002e4 	st.w	$r4,$r23,0
1c00488c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004890:	028ba084 	addi.w	$r4,$r4,744(0x2e8)
1c004894:	57c57fff 	bl	-14980(0xfffc57c) # 1c000e10 <dhry_printf>
1c004898:	28800304 	ld.w	$r4,$r24,0
1c00489c:	54229400 	bl	8852(0x2294) # 1c006b30 <__extendsfdf2>
1c0048a0:	00150086 	move	$r6,$r4
1c0048a4:	001500a7 	move	$r7,$r5
1c0048a8:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0048ac:	028bf084 	addi.w	$r4,$r4,764(0x2fc)
1c0048b0:	57c563ff 	bl	-15008(0xfffc560) # 1c000e10 <dhry_printf>
1c0048b4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0048b8:	028be084 	addi.w	$r4,$r4,760(0x2f8)
1c0048bc:	57c557ff 	bl	-15020(0xfffc554) # 1c000e10 <dhry_printf>
1c0048c0:	288002e4 	ld.w	$r4,$r23,0
1c0048c4:	54226c00 	bl	8812(0x226c) # 1c006b30 <__extendsfdf2>
1c0048c8:	00150086 	move	$r6,$r4
1c0048cc:	001500a7 	move	$r7,$r5
1c0048d0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0048d4:	028b5084 	addi.w	$r4,$r4,724(0x2d4)
1c0048d8:	57c53bff 	bl	-15048(0xfffc538) # 1c000e10 <dhry_printf>
1c0048dc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0048e0:	02a7e084 	addi.w	$r4,$r4,-1544(0x9f8)
1c0048e4:	57c52fff 	bl	-15060(0xfffc52c) # 1c000e10 <dhry_printf>
1c0048e8:	28823061 	ld.w	$r1,$r3,140(0x8c)
1c0048ec:	28822076 	ld.w	$r22,$r3,136(0x88)
1c0048f0:	28821077 	ld.w	$r23,$r3,132(0x84)
1c0048f4:	28820078 	ld.w	$r24,$r3,128(0x80)
1c0048f8:	2881f079 	ld.w	$r25,$r3,124(0x7c)
1c0048fc:	2881e07a 	ld.w	$r26,$r3,120(0x78)
1c004900:	2881d07b 	ld.w	$r27,$r3,116(0x74)
1c004904:	2881c07c 	ld.w	$r28,$r3,112(0x70)
1c004908:	2881b07d 	ld.w	$r29,$r3,108(0x6c)
1c00490c:	2881a07e 	ld.w	$r30,$r3,104(0x68)
1c004910:	2881907f 	ld.w	$r31,$r3,100(0x64)
1c004914:	02824063 	addi.w	$r3,$r3,144(0x90)
1c004918:	4c000020 	jirl	$r0,$r1,0
1c00491c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004920:	02b60084 	addi.w	$r4,$r4,-640(0xd80)
1c004924:	2980106c 	st.w	$r12,$r3,4(0x4)
1c004928:	57c4ebff 	bl	-15128(0xfffc4e8) # 1c000e10 <dhry_printf>
1c00492c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004930:	02a6a084 	addi.w	$r4,$r4,-1624(0x9a8)
1c004934:	57c4dfff 	bl	-15140(0xfffc4dc) # 1c000e10 <dhry_printf>
1c004938:	2880106c 	ld.w	$r12,$r3,4(0x4)
1c00493c:	53f957ff 	b	-1708(0xffff954) # 1c004290 <dhry_upstream_main+0x100>
1c004940:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004944:	02877084 	addi.w	$r4,$r4,476(0x1dc)
1c004948:	57c4cbff 	bl	-15160(0xfffc4c8) # 1c000e10 <dhry_printf>
1c00494c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004950:	02882084 	addi.w	$r4,$r4,520(0x208)
1c004954:	57c4bfff 	bl	-15172(0xfffc4bc) # 1c000e10 <dhry_printf>
1c004958:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00495c:	02a5f084 	addi.w	$r4,$r4,-1668(0x97c)
1c004960:	57c4b3ff 	bl	-15184(0xfffc4b0) # 1c000e10 <dhry_printf>
1c004964:	28823061 	ld.w	$r1,$r3,140(0x8c)
1c004968:	28822076 	ld.w	$r22,$r3,136(0x88)
1c00496c:	28821077 	ld.w	$r23,$r3,132(0x84)
1c004970:	28820078 	ld.w	$r24,$r3,128(0x80)
1c004974:	2881f079 	ld.w	$r25,$r3,124(0x7c)
1c004978:	2881e07a 	ld.w	$r26,$r3,120(0x78)
1c00497c:	2881d07b 	ld.w	$r27,$r3,116(0x74)
1c004980:	2881c07c 	ld.w	$r28,$r3,112(0x70)
1c004984:	2881b07d 	ld.w	$r29,$r3,108(0x6c)
1c004988:	2881a07e 	ld.w	$r30,$r3,104(0x68)
1c00498c:	2881907f 	ld.w	$r31,$r3,100(0x64)
1c004990:	02824063 	addi.w	$r3,$r3,144(0x90)
1c004994:	4c000020 	jirl	$r0,$r1,0
1c004998:	03400000 	andi	$r0,$r0,0x0
1c00499c:	03400000 	andi	$r0,$r0,0x0

1c0049a0 <Proc_4>:
1c0049a0:	1c00076c 	pcaddu12i	$r12,59(0x3b)
1c0049a4:	289aa18c 	ld.w	$r12,$r12,1704(0x6a8)
1c0049a8:	2800018c 	ld.b	$r12,$r12,0
1c0049ac:	1c00076d 	pcaddu12i	$r13,59(0x3b)
1c0049b0:	289ac1ad 	ld.w	$r13,$r13,1712(0x6b0)
1c0049b4:	288001ae 	ld.w	$r14,$r13,0
1c0049b8:	03c1058c 	xori	$r12,$r12,0x41
1c0049bc:	0240058c 	sltui	$r12,$r12,1(0x1)
1c0049c0:	1c00076f 	pcaddu12i	$r15,59(0x3b)
1c0049c4:	289a31ef 	ld.w	$r15,$r15,1676(0x68c)
1c0049c8:	02810810 	addi.w	$r16,$r0,66(0x42)
1c0049cc:	0015398c 	or	$r12,$r12,$r14
1c0049d0:	290001f0 	st.b	$r16,$r15,0
1c0049d4:	298001ac 	st.w	$r12,$r13,0
1c0049d8:	4c000020 	jirl	$r0,$r1,0
1c0049dc:	03400000 	andi	$r0,$r0,0x0

1c0049e0 <Proc_5>:
1c0049e0:	1c00076d 	pcaddu12i	$r13,59(0x3b)
1c0049e4:	2899a1ad 	ld.w	$r13,$r13,1640(0x668)
1c0049e8:	0281040e 	addi.w	$r14,$r0,65(0x41)
1c0049ec:	1c00076c 	pcaddu12i	$r12,59(0x3b)
1c0049f0:	2899c18c 	ld.w	$r12,$r12,1648(0x670)
1c0049f4:	290001ae 	st.b	$r14,$r13,0
1c0049f8:	29800180 	st.w	$r0,$r12,0
1c0049fc:	4c000020 	jirl	$r0,$r1,0

1c004a00 <Proc_6>:
1c004a00:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c004a04:	58002c8c 	beq	$r4,$r12,44(0x2c) # 1c004a30 <Proc_6+0x30>
1c004a08:	02800c0e 	addi.w	$r14,$r0,3(0x3)
1c004a0c:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c004a10:	298000ae 	st.w	$r14,$r5,0
1c004a14:	58002c8d 	beq	$r4,$r13,44(0x2c) # 1c004a40 <Proc_6+0x40>
1c004a18:	58003c80 	beq	$r4,$r0,60(0x3c) # 1c004a54 <Proc_6+0x54>
1c004a1c:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c004a20:	5800088d 	beq	$r4,$r13,8(0x8) # 1c004a28 <Proc_6+0x28>
1c004a24:	4c000020 	jirl	$r0,$r1,0
1c004a28:	298000ac 	st.w	$r12,$r5,0
1c004a2c:	4c000020 	jirl	$r0,$r1,0
1c004a30:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004a34:	298000ac 	st.w	$r12,$r5,0
1c004a38:	4c000020 	jirl	$r0,$r1,0
1c004a3c:	03400000 	andi	$r0,$r0,0x0
1c004a40:	1c00076d 	pcaddu12i	$r13,59(0x3b)
1c004a44:	289811ad 	ld.w	$r13,$r13,1540(0x604)
1c004a48:	288001ad 	ld.w	$r13,$r13,0
1c004a4c:	0281900c 	addi.w	$r12,$r0,100(0x64)
1c004a50:	67ffdd8d 	bge	$r12,$r13,-36(0x3ffdc) # 1c004a2c <Proc_6+0x2c>
1c004a54:	298000a0 	st.w	$r0,$r5,0
1c004a58:	4c000020 	jirl	$r0,$r1,0
1c004a5c:	03400000 	andi	$r0,$r0,0x0

1c004a60 <Proc_7>:
1c004a60:	0280088c 	addi.w	$r12,$r4,2(0x2)
1c004a64:	00101585 	add.w	$r5,$r12,$r5
1c004a68:	001501a4 	move	$r4,$r13
1c004a6c:	298000c5 	st.w	$r5,$r6,0
1c004a70:	4c000020 	jirl	$r0,$r1,0
1c004a74:	03400000 	andi	$r0,$r0,0x0
1c004a78:	03400000 	andi	$r0,$r0,0x0
1c004a7c:	03400000 	andi	$r0,$r0,0x0

1c004a80 <Proc_8>:
1c004a80:	028014ce 	addi.w	$r14,$r6,5(0x5)
1c004a84:	0283200c 	addi.w	$r12,$r0,200(0xc8)
1c004a88:	001c31cc 	mul.w	$r12,$r14,$r12
1c004a8c:	004088c6 	slli.w	$r6,$r6,0x2
1c004a90:	004089cd 	slli.w	$r13,$r14,0x2
1c004a94:	0010348d 	add.w	$r13,$r4,$r13
1c004a98:	001501e4 	move	$r4,$r15
1c004a9c:	2981e1ae 	st.w	$r14,$r13,120(0x78)
1c004aa0:	298001a7 	st.w	$r7,$r13,0
1c004aa4:	298011a7 	st.w	$r7,$r13,4(0x4)
1c004aa8:	1c000770 	pcaddu12i	$r16,59(0x3b)
1c004aac:	28967210 	ld.w	$r16,$r16,1436(0x59c)
1c004ab0:	02801411 	addi.w	$r17,$r0,5(0x5)
1c004ab4:	0010198f 	add.w	$r15,$r12,$r6
1c004ab8:	001030ac 	add.w	$r12,$r5,$r12
1c004abc:	00103ca5 	add.w	$r5,$r5,$r15
1c004ac0:	288040af 	ld.w	$r15,$r5,16(0x10)
1c004ac4:	298050ae 	st.w	$r14,$r5,20(0x14)
1c004ac8:	298060ae 	st.w	$r14,$r5,24(0x18)
1c004acc:	0010198c 	add.w	$r12,$r12,$r6
1c004ad0:	028005ee 	addi.w	$r14,$r15,1(0x1)
1c004ad4:	298040ae 	st.w	$r14,$r5,16(0x10)
1c004ad8:	288001ad 	ld.w	$r13,$r13,0
1c004adc:	03bed00e 	ori	$r14,$r0,0xfb4
1c004ae0:	001031ce 	add.w	$r14,$r14,$r12
1c004ae4:	29800211 	st.w	$r17,$r16,0
1c004ae8:	298001cd 	st.w	$r13,$r14,0
1c004aec:	4c000020 	jirl	$r0,$r1,0

1c004af0 <Func_1>:
1c004af0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004af4:	29003c64 	st.b	$r4,$r3,15(0xf)
1c004af8:	28003c6c 	ld.b	$r12,$r3,15(0xf)
1c004afc:	29003c65 	st.b	$r5,$r3,15(0xf)
1c004b00:	28003c65 	ld.b	$r5,$r3,15(0xf)
1c004b04:	00150004 	move	$r4,$r0
1c004b08:	5c001585 	bne	$r12,$r5,20(0x14) # 1c004b1c <Func_1+0x2c>
1c004b0c:	1c00076d 	pcaddu12i	$r13,59(0x3b)
1c004b10:	2894f1ad 	ld.w	$r13,$r13,1340(0x53c)
1c004b14:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004b18:	290001ac 	st.b	$r12,$r13,0
1c004b1c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004b20:	4c000020 	jirl	$r0,$r1,0
1c004b24:	03400000 	andi	$r0,$r0,0x0
1c004b28:	03400000 	andi	$r0,$r0,0x0
1c004b2c:	03400000 	andi	$r0,$r0,0x0

1c004b30 <Func_2>:
1c004b30:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004b34:	29803061 	st.w	$r1,$r3,12(0xc)
1c004b38:	1c000770 	pcaddu12i	$r16,59(0x3b)
1c004b3c:	28944210 	ld.w	$r16,$r16,1296(0x510)
1c004b40:	2800088c 	ld.b	$r12,$r4,2(0x2)
1c004b44:	28000cad 	ld.b	$r13,$r5,3(0x3)
1c004b48:	2800020f 	ld.b	$r15,$r16,0
1c004b4c:	0015000e 	move	$r14,$r0
1c004b50:	5800418d 	beq	$r12,$r13,64(0x40) # 1c004b90 <Func_2+0x60>
1c004b54:	580009c0 	beq	$r14,$r0,8(0x8) # 1c004b5c <Func_2+0x2c>
1c004b58:	2900020f 	st.b	$r15,$r16,0
1c004b5c:	57c197ff 	bl	-15980(0xfffc194) # 1c000cf0 <strcmp>
1c004b60:	0015000c 	move	$r12,$r0
1c004b64:	64001804 	bge	$r0,$r4,24(0x18) # 1c004b7c <Func_2+0x4c>
1c004b68:	1c00076d 	pcaddu12i	$r13,59(0x3b)
1c004b6c:	289371ad 	ld.w	$r13,$r13,1244(0x4dc)
1c004b70:	0280280e 	addi.w	$r14,$r0,10(0xa)
1c004b74:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004b78:	298001ae 	st.w	$r14,$r13,0
1c004b7c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004b80:	00150184 	move	$r4,$r12
1c004b84:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004b88:	4c000020 	jirl	$r0,$r1,0
1c004b8c:	03400000 	andi	$r0,$r0,0x0
1c004b90:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c004b94:	0015018f 	move	$r15,$r12
1c004b98:	53ffbbff 	b	-72(0xfffffb8) # 1c004b50 <Func_2+0x20>
1c004b9c:	03400000 	andi	$r0,$r0,0x0

1c004ba0 <Func_3>:
1c004ba0:	03c00884 	xori	$r4,$r4,0x2
1c004ba4:	02400484 	sltui	$r4,$r4,1(0x1)
1c004ba8:	4c000020 	jirl	$r0,$r1,0
1c004bac:	03400000 	andi	$r0,$r0,0x0

1c004bb0 <__divdi3>:
1c004bb0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004bb4:	0015000f 	move	$r15,$r0
1c004bb8:	640018a0 	bge	$r5,$r0,24(0x18) # 1c004bd0 <__divdi3+0x20>
1c004bbc:	00111004 	sub.w	$r4,$r0,$r4
1c004bc0:	00111405 	sub.w	$r5,$r0,$r5
1c004bc4:	0012900c 	sltu	$r12,$r0,$r4
1c004bc8:	02bffc0f 	addi.w	$r15,$r0,-1(0xfff)
1c004bcc:	001130a5 	sub.w	$r5,$r5,$r12
1c004bd0:	640018e0 	bge	$r7,$r0,24(0x18) # 1c004be8 <__divdi3+0x38>
1c004bd4:	00111806 	sub.w	$r6,$r0,$r6
1c004bd8:	00111c07 	sub.w	$r7,$r0,$r7
1c004bdc:	0012980c 	sltu	$r12,$r0,$r6
1c004be0:	00143c0f 	nor	$r15,$r0,$r15
1c004be4:	001130e7 	sub.w	$r7,$r7,$r12
1c004be8:	001500f0 	move	$r16,$r7
1c004bec:	001500ce 	move	$r14,$r6
1c004bf0:	00150093 	move	$r19,$r4
1c004bf4:	001500b2 	move	$r18,$r5
1c004bf8:	5c0220e0 	bne	$r7,$r0,544(0x220) # 1c004e18 <__divdi3+0x268>
1c004bfc:	6c011ca6 	bgeu	$r5,$r6,284(0x11c) # 1c004d18 <__divdi3+0x168>
1c004c00:	1400020c 	lu12i.w	$r12,16(0x10)
1c004c04:	6c02accc 	bgeu	$r6,$r12,684(0x2ac) # 1c004eb0 <__divdi3+0x300>
1c004c08:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c004c0c:	001500d1 	move	$r17,$r6
1c004c10:	6c000d86 	bgeu	$r12,$r6,12(0xc) # 1c004c1c <__divdi3+0x6c>
1c004c14:	0044a0d1 	srli.w	$r17,$r6,0x8
1c004c18:	02802010 	addi.w	$r16,$r0,8(0x8)
1c004c1c:	1c00076c 	pcaddu12i	$r12,59(0x3b)
1c004c20:	2890e18c 	ld.w	$r12,$r12,1080(0x438)
1c004c24:	0010458c 	add.w	$r12,$r12,$r17
1c004c28:	2a00018c 	ld.bu	$r12,$r12,0
1c004c2c:	0280800d 	addi.w	$r13,$r0,32(0x20)
1c004c30:	00104190 	add.w	$r16,$r12,$r16
1c004c34:	001141ac 	sub.w	$r12,$r13,$r16
1c004c38:	58001980 	beq	$r12,$r0,24(0x18) # 1c004c50 <__divdi3+0xa0>
1c004c3c:	001730a5 	sll.w	$r5,$r5,$r12
1c004c40:	0017c090 	srl.w	$r16,$r4,$r16
1c004c44:	001730ce 	sll.w	$r14,$r6,$r12
1c004c48:	00173093 	sll.w	$r19,$r4,$r12
1c004c4c:	00151612 	or	$r18,$r16,$r5
1c004c50:	2980306e 	st.w	$r14,$r3,12(0xc)
1c004c54:	2a403074 	ld.hu	$r20,$r3,12(0xc)
1c004c58:	0044c1c5 	srli.w	$r5,$r14,0x10
1c004c5c:	0044c26d 	srli.w	$r13,$r19,0x10
1c004c60:	00219650 	mod.wu	$r16,$r18,$r5
1c004c64:	5c0008a0 	bne	$r5,$r0,8(0x8) # 1c004c6c <__divdi3+0xbc>
1c004c68:	002a0007 	break	0x7
1c004c6c:	0021164c 	div.wu	$r12,$r18,$r5
1c004c70:	5c0008a0 	bne	$r5,$r0,8(0x8) # 1c004c78 <__divdi3+0xc8>
1c004c74:	002a0007 	break	0x7
1c004c78:	0040c210 	slli.w	$r16,$r16,0x10
1c004c7c:	0015360d 	or	$r13,$r16,$r13
1c004c80:	001c3290 	mul.w	$r16,$r20,$r12
1c004c84:	6c0019b0 	bgeu	$r13,$r16,24(0x18) # 1c004c9c <__divdi3+0xec>
1c004c88:	001039ad 	add.w	$r13,$r13,$r14
1c004c8c:	02bffd91 	addi.w	$r17,$r12,-1(0xfff)
1c004c90:	680009ae 	bltu	$r13,$r14,8(0x8) # 1c004c98 <__divdi3+0xe8>
1c004c94:	68047db0 	bltu	$r13,$r16,1148(0x47c) # 1c005110 <__divdi3+0x560>
1c004c98:	0015022c 	move	$r12,$r17
1c004c9c:	001141ad 	sub.w	$r13,$r13,$r16
1c004ca0:	002115a4 	div.wu	$r4,$r13,$r5
1c004ca4:	5c0008a0 	bne	$r5,$r0,8(0x8) # 1c004cac <__divdi3+0xfc>
1c004ca8:	002a0007 	break	0x7
1c004cac:	001c1294 	mul.w	$r20,$r20,$r4
1c004cb0:	29803073 	st.w	$r19,$r3,12(0xc)
1c004cb4:	002195b1 	mod.wu	$r17,$r13,$r5
1c004cb8:	5c0008a0 	bne	$r5,$r0,8(0x8) # 1c004cc0 <__divdi3+0x110>
1c004cbc:	002a0007 	break	0x7
1c004cc0:	2a403073 	ld.hu	$r19,$r3,12(0xc)
1c004cc4:	0040c231 	slli.w	$r17,$r17,0x10
1c004cc8:	00154e31 	or	$r17,$r17,$r19
1c004ccc:	6c001e34 	bgeu	$r17,$r20,28(0x1c) # 1c004ce8 <__divdi3+0x138>
1c004cd0:	001045d1 	add.w	$r17,$r14,$r17
1c004cd4:	02bffc8d 	addi.w	$r13,$r4,-1(0xfff)
1c004cd8:	68000e2e 	bltu	$r17,$r14,12(0xc) # 1c004ce4 <__divdi3+0x134>
1c004cdc:	02bff884 	addi.w	$r4,$r4,-2(0xffe)
1c004ce0:	68000a34 	bltu	$r17,$r20,8(0x8) # 1c004ce8 <__divdi3+0x138>
1c004ce4:	001501a4 	move	$r4,$r13
1c004ce8:	0040c18c 	slli.w	$r12,$r12,0x10
1c004cec:	0015000d 	move	$r13,$r0
1c004cf0:	0015118c 	or	$r12,$r12,$r4
1c004cf4:	00150184 	move	$r4,$r12
1c004cf8:	001501a5 	move	$r5,$r13
1c004cfc:	580015e0 	beq	$r15,$r0,20(0x14) # 1c004d10 <__divdi3+0x160>
1c004d00:	00113004 	sub.w	$r4,$r0,$r12
1c004d04:	00113405 	sub.w	$r5,$r0,$r13
1c004d08:	0012900c 	sltu	$r12,$r0,$r4
1c004d0c:	001130a5 	sub.w	$r5,$r5,$r12
1c004d10:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004d14:	4c000020 	jirl	$r0,$r1,0
1c004d18:	5c0014c0 	bne	$r6,$r0,20(0x14) # 1c004d2c <__divdi3+0x17c>
1c004d1c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004d20:	00211d8e 	div.wu	$r14,$r12,$r7
1c004d24:	5c0008e0 	bne	$r7,$r0,8(0x8) # 1c004d2c <__divdi3+0x17c>
1c004d28:	002a0007 	break	0x7
1c004d2c:	1400020c 	lu12i.w	$r12,16(0x10)
1c004d30:	680165cc 	bltu	$r14,$r12,356(0x164) # 1c004e94 <__divdi3+0x2e4>
1c004d34:	1402000c 	lu12i.w	$r12,4096(0x1000)
1c004d38:	0044c1d1 	srli.w	$r17,$r14,0x10
1c004d3c:	02804010 	addi.w	$r16,$r0,16(0x10)
1c004d40:	68000dcc 	bltu	$r14,$r12,12(0xc) # 1c004d4c <__divdi3+0x19c>
1c004d44:	0044e1d1 	srli.w	$r17,$r14,0x18
1c004d48:	02806010 	addi.w	$r16,$r0,24(0x18)
1c004d4c:	1c00076d 	pcaddu12i	$r13,59(0x3b)
1c004d50:	288c21ad 	ld.w	$r13,$r13,776(0x308)
1c004d54:	001045ad 	add.w	$r13,$r13,$r17
1c004d58:	2a0001b2 	ld.bu	$r18,$r13,0
1c004d5c:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c004d60:	00104250 	add.w	$r16,$r18,$r16
1c004d64:	0011418c 	sub.w	$r12,$r12,$r16
1c004d68:	5c028d80 	bne	$r12,$r0,652(0x28c) # 1c004ff4 <__divdi3+0x444>
1c004d6c:	2980306e 	st.w	$r14,$r3,12(0xc)
1c004d70:	2a403074 	ld.hu	$r20,$r3,12(0xc)
1c004d74:	001138b2 	sub.w	$r18,$r5,$r14
1c004d78:	0044c1c6 	srli.w	$r6,$r14,0x10
1c004d7c:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c004d80:	00211a4c 	div.wu	$r12,$r18,$r6
1c004d84:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c004d8c <__divdi3+0x1dc>
1c004d88:	002a0007 	break	0x7
1c004d8c:	001c5184 	mul.w	$r4,$r12,$r20
1c004d90:	00219a51 	mod.wu	$r17,$r18,$r6
1c004d94:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c004d9c <__divdi3+0x1ec>
1c004d98:	002a0007 	break	0x7
1c004d9c:	0044c270 	srli.w	$r16,$r19,0x10
1c004da0:	0040c231 	slli.w	$r17,$r17,0x10
1c004da4:	00154230 	or	$r16,$r17,$r16
1c004da8:	6c001a04 	bgeu	$r16,$r4,24(0x18) # 1c004dc0 <__divdi3+0x210>
1c004dac:	00103a10 	add.w	$r16,$r16,$r14
1c004db0:	02bffd91 	addi.w	$r17,$r12,-1(0xfff)
1c004db4:	68000a0e 	bltu	$r16,$r14,8(0x8) # 1c004dbc <__divdi3+0x20c>
1c004db8:	68036a04 	bltu	$r16,$r4,872(0x368) # 1c005120 <__divdi3+0x570>
1c004dbc:	0015022c 	move	$r12,$r17
1c004dc0:	00111210 	sub.w	$r16,$r16,$r4
1c004dc4:	00211a04 	div.wu	$r4,$r16,$r6
1c004dc8:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c004dd0 <__divdi3+0x220>
1c004dcc:	002a0007 	break	0x7
1c004dd0:	001c5094 	mul.w	$r20,$r4,$r20
1c004dd4:	29803073 	st.w	$r19,$r3,12(0xc)
1c004dd8:	00219a12 	mod.wu	$r18,$r16,$r6
1c004ddc:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c004de4 <__divdi3+0x234>
1c004de0:	002a0007 	break	0x7
1c004de4:	2a403071 	ld.hu	$r17,$r3,12(0xc)
1c004de8:	0040c250 	slli.w	$r16,$r18,0x10
1c004dec:	00154611 	or	$r17,$r16,$r17
1c004df0:	6c001e34 	bgeu	$r17,$r20,28(0x1c) # 1c004e0c <__divdi3+0x25c>
1c004df4:	001045d1 	add.w	$r17,$r14,$r17
1c004df8:	02bffc90 	addi.w	$r16,$r4,-1(0xfff)
1c004dfc:	68000e2e 	bltu	$r17,$r14,12(0xc) # 1c004e08 <__divdi3+0x258>
1c004e00:	02bff884 	addi.w	$r4,$r4,-2(0xffe)
1c004e04:	68000a34 	bltu	$r17,$r20,8(0x8) # 1c004e0c <__divdi3+0x25c>
1c004e08:	00150204 	move	$r4,$r16
1c004e0c:	0040c18c 	slli.w	$r12,$r12,0x10
1c004e10:	0015118c 	or	$r12,$r12,$r4
1c004e14:	53fee3ff 	b	-288(0xffffee0) # 1c004cf4 <__divdi3+0x144>
1c004e18:	0015000d 	move	$r13,$r0
1c004e1c:	0015000c 	move	$r12,$r0
1c004e20:	6bfed4a7 	bltu	$r5,$r7,-300(0x3fed4) # 1c004cf4 <__divdi3+0x144>
1c004e24:	1400020c 	lu12i.w	$r12,16(0x10)
1c004e28:	680050ec 	bltu	$r7,$r12,80(0x50) # 1c004e78 <__divdi3+0x2c8>
1c004e2c:	1402000c 	lu12i.w	$r12,4096(0x1000)
1c004e30:	0044c0ee 	srli.w	$r14,$r7,0x10
1c004e34:	02804010 	addi.w	$r16,$r0,16(0x10)
1c004e38:	68000cec 	bltu	$r7,$r12,12(0xc) # 1c004e44 <__divdi3+0x294>
1c004e3c:	0044e0ee 	srli.w	$r14,$r7,0x18
1c004e40:	02806010 	addi.w	$r16,$r0,24(0x18)
1c004e44:	1c00076c 	pcaddu12i	$r12,59(0x3b)
1c004e48:	2888418c 	ld.w	$r12,$r12,528(0x210)
1c004e4c:	0010398c 	add.w	$r12,$r12,$r14
1c004e50:	2a00018e 	ld.bu	$r14,$r12,0
1c004e54:	0280800d 	addi.w	$r13,$r0,32(0x20)
1c004e58:	001041ce 	add.w	$r14,$r14,$r16
1c004e5c:	001139ad 	sub.w	$r13,$r13,$r14
1c004e60:	5c0071a0 	bne	$r13,$r0,112(0x70) # 1c004ed0 <__divdi3+0x320>
1c004e64:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004e68:	6bfe8ce5 	bltu	$r7,$r5,-372(0x3fe8c) # 1c004cf4 <__divdi3+0x144>
1c004e6c:	00129884 	sltu	$r4,$r4,$r6
1c004e70:	03c0048c 	xori	$r12,$r4,0x1
1c004e74:	53fe83ff 	b	-384(0xffffe80) # 1c004cf4 <__divdi3+0x144>
1c004e78:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c004e7c:	001500ee 	move	$r14,$r7
1c004e80:	00150010 	move	$r16,$r0
1c004e84:	6fffc187 	bgeu	$r12,$r7,-64(0x3ffc0) # 1c004e44 <__divdi3+0x294>
1c004e88:	0044a0ee 	srli.w	$r14,$r7,0x8
1c004e8c:	02802010 	addi.w	$r16,$r0,8(0x8)
1c004e90:	53ffb7ff 	b	-76(0xfffffb4) # 1c004e44 <__divdi3+0x294>
1c004e94:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c004e98:	001501d1 	move	$r17,$r14
1c004e9c:	6ffeb18e 	bgeu	$r12,$r14,-336(0x3feb0) # 1c004d4c <__divdi3+0x19c>
1c004ea0:	0044a1d1 	srli.w	$r17,$r14,0x8
1c004ea4:	02802010 	addi.w	$r16,$r0,8(0x8)
1c004ea8:	53fea7ff 	b	-348(0xffffea4) # 1c004d4c <__divdi3+0x19c>
1c004eac:	03400000 	andi	$r0,$r0,0x0
1c004eb0:	1402000c 	lu12i.w	$r12,4096(0x1000)
1c004eb4:	0044c0d1 	srli.w	$r17,$r6,0x10
1c004eb8:	02804010 	addi.w	$r16,$r0,16(0x10)
1c004ebc:	6bfd60cc 	bltu	$r6,$r12,-672(0x3fd60) # 1c004c1c <__divdi3+0x6c>
1c004ec0:	0044e0d1 	srli.w	$r17,$r6,0x18
1c004ec4:	02806010 	addi.w	$r16,$r0,24(0x18)
1c004ec8:	53fd57ff 	b	-684(0xffffd54) # 1c004c1c <__divdi3+0x6c>
1c004ecc:	03400000 	andi	$r0,$r0,0x0
1c004ed0:	0017b8d0 	srl.w	$r16,$r6,$r14
1c004ed4:	001734e7 	sll.w	$r7,$r7,$r13
1c004ed8:	00151e07 	or	$r7,$r16,$r7
1c004edc:	29803067 	st.w	$r7,$r3,12(0xc)
1c004ee0:	0017b8ac 	srl.w	$r12,$r5,$r14
1c004ee4:	2a403071 	ld.hu	$r17,$r3,12(0xc)
1c004ee8:	0017b88e 	srl.w	$r14,$r4,$r14
1c004eec:	001734a5 	sll.w	$r5,$r5,$r13
1c004ef0:	0044c0f3 	srli.w	$r19,$r7,0x10
1c004ef4:	001515c5 	or	$r5,$r14,$r5
1c004ef8:	00214d92 	div.wu	$r18,$r12,$r19
1c004efc:	5c000a60 	bne	$r19,$r0,8(0x8) # 1c004f04 <__divdi3+0x354>
1c004f00:	002a0007 	break	0x7
1c004f04:	0021cd8e 	mod.wu	$r14,$r12,$r19
1c004f08:	5c000a60 	bne	$r19,$r0,8(0x8) # 1c004f10 <__divdi3+0x360>
1c004f0c:	002a0007 	break	0x7
1c004f10:	0044c0ac 	srli.w	$r12,$r5,0x10
1c004f14:	0040c1ce 	slli.w	$r14,$r14,0x10
1c004f18:	001531ce 	or	$r14,$r14,$r12
1c004f1c:	001c4a2c 	mul.w	$r12,$r17,$r18
1c004f20:	001734c6 	sll.w	$r6,$r6,$r13
1c004f24:	6c001dcc 	bgeu	$r14,$r12,28(0x1c) # 1c004f40 <__divdi3+0x390>
1c004f28:	00101dce 	add.w	$r14,$r14,$r7
1c004f2c:	02bffe50 	addi.w	$r16,$r18,-1(0xfff)
1c004f30:	6801d9c7 	bltu	$r14,$r7,472(0x1d8) # 1c005108 <__divdi3+0x558>
1c004f34:	6c01d5cc 	bgeu	$r14,$r12,468(0x1d4) # 1c005108 <__divdi3+0x558>
1c004f38:	02bffa52 	addi.w	$r18,$r18,-2(0xffe)
1c004f3c:	00101dce 	add.w	$r14,$r14,$r7
1c004f40:	001131ce 	sub.w	$r14,$r14,$r12
1c004f44:	00214dd4 	div.wu	$r20,$r14,$r19
1c004f48:	5c000a60 	bne	$r19,$r0,8(0x8) # 1c004f50 <__divdi3+0x3a0>
1c004f4c:	002a0007 	break	0x7
1c004f50:	001c5231 	mul.w	$r17,$r17,$r20
1c004f54:	29803065 	st.w	$r5,$r3,12(0xc)
1c004f58:	0021cdd0 	mod.wu	$r16,$r14,$r19
1c004f5c:	5c000a60 	bne	$r19,$r0,8(0x8) # 1c004f64 <__divdi3+0x3b4>
1c004f60:	002a0007 	break	0x7
1c004f64:	2a403065 	ld.hu	$r5,$r3,12(0xc)
1c004f68:	0040c20e 	slli.w	$r14,$r16,0x10
1c004f6c:	001515c5 	or	$r5,$r14,$r5
1c004f70:	6c0020b1 	bgeu	$r5,$r17,32(0x20) # 1c004f90 <__divdi3+0x3e0>
1c004f74:	00101ca5 	add.w	$r5,$r5,$r7
1c004f78:	02bffe8c 	addi.w	$r12,$r20,-1(0xfff)
1c004f7c:	68017ca7 	bltu	$r5,$r7,380(0x17c) # 1c0050f8 <__divdi3+0x548>
1c004f80:	6c0178b1 	bgeu	$r5,$r17,376(0x178) # 1c0050f8 <__divdi3+0x548>
1c004f84:	02bffa94 	addi.w	$r20,$r20,-2(0xffe)
1c004f88:	00101ca5 	add.w	$r5,$r5,$r7
1c004f8c:	03400000 	andi	$r0,$r0,0x0
1c004f90:	0040c24c 	slli.w	$r12,$r18,0x10
1c004f94:	140001f2 	lu12i.w	$r18,15(0xf)
1c004f98:	03bffe52 	ori	$r18,$r18,0xfff
1c004f9c:	0015518c 	or	$r12,$r12,$r20
1c004fa0:	0044c0d3 	srli.w	$r19,$r6,0x10
1c004fa4:	0044c190 	srli.w	$r16,$r12,0x10
1c004fa8:	0014c98e 	and	$r14,$r12,$r18
1c004fac:	0014c8c6 	and	$r6,$r6,$r18
1c004fb0:	001c19d2 	mul.w	$r18,$r14,$r6
1c004fb4:	001144a5 	sub.w	$r5,$r5,$r17
1c004fb8:	001c1a06 	mul.w	$r6,$r16,$r6
1c004fbc:	001c4dce 	mul.w	$r14,$r14,$r19
1c004fc0:	001c4e11 	mul.w	$r17,$r16,$r19
1c004fc4:	001019ce 	add.w	$r14,$r14,$r6
1c004fc8:	0044c250 	srli.w	$r16,$r18,0x10
1c004fcc:	00103a0e 	add.w	$r14,$r16,$r14
1c004fd0:	6c000dc6 	bgeu	$r14,$r6,12(0xc) # 1c004fdc <__divdi3+0x42c>
1c004fd4:	14000210 	lu12i.w	$r16,16(0x10)
1c004fd8:	00104231 	add.w	$r17,$r17,$r16
1c004fdc:	0044c1d0 	srli.w	$r16,$r14,0x10
1c004fe0:	00104610 	add.w	$r16,$r16,$r17
1c004fe4:	6800fcb0 	bltu	$r5,$r16,252(0xfc) # 1c0050e0 <__divdi3+0x530>
1c004fe8:	5800d8b0 	beq	$r5,$r16,216(0xd8) # 1c0050c0 <__divdi3+0x510>
1c004fec:	0015000d 	move	$r13,$r0
1c004ff0:	53fd07ff 	b	-764(0xffffd04) # 1c004cf4 <__divdi3+0x144>
1c004ff4:	001731ce 	sll.w	$r14,$r14,$r12
1c004ff8:	2980306e 	st.w	$r14,$r3,12(0xc)
1c004ffc:	0017c0b1 	srl.w	$r17,$r5,$r16
1c005000:	2a403074 	ld.hu	$r20,$r3,12(0xc)
1c005004:	001730a5 	sll.w	$r5,$r5,$r12
1c005008:	0017c090 	srl.w	$r16,$r4,$r16
1c00500c:	0044c1c6 	srli.w	$r6,$r14,0x10
1c005010:	00151610 	or	$r16,$r16,$r5
1c005014:	00211a2d 	div.wu	$r13,$r17,$r6
1c005018:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c005020 <__divdi3+0x470>
1c00501c:	002a0007 	break	0x7
1c005020:	00173093 	sll.w	$r19,$r4,$r12
1c005024:	00219a2c 	mod.wu	$r12,$r17,$r6
1c005028:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c005030 <__divdi3+0x480>
1c00502c:	002a0007 	break	0x7
1c005030:	0044c211 	srli.w	$r17,$r16,0x10
1c005034:	0040c18c 	slli.w	$r12,$r12,0x10
1c005038:	0015458c 	or	$r12,$r12,$r17
1c00503c:	001c3691 	mul.w	$r17,$r20,$r13
1c005040:	6c002191 	bgeu	$r12,$r17,32(0x20) # 1c005060 <__divdi3+0x4b0>
1c005044:	0010398c 	add.w	$r12,$r12,$r14
1c005048:	02bffdb2 	addi.w	$r18,$r13,-1(0xfff)
1c00504c:	6800b58e 	bltu	$r12,$r14,180(0xb4) # 1c005100 <__divdi3+0x550>
1c005050:	6c00b191 	bgeu	$r12,$r17,176(0xb0) # 1c005100 <__divdi3+0x550>
1c005054:	02bff9ad 	addi.w	$r13,$r13,-2(0xffe)
1c005058:	0010398c 	add.w	$r12,$r12,$r14
1c00505c:	03400000 	andi	$r0,$r0,0x0
1c005060:	0011458c 	sub.w	$r12,$r12,$r17
1c005064:	00211985 	div.wu	$r5,$r12,$r6
1c005068:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c005070 <__divdi3+0x4c0>
1c00506c:	002a0007 	break	0x7
1c005070:	001c1691 	mul.w	$r17,$r20,$r5
1c005074:	29803070 	st.w	$r16,$r3,12(0xc)
1c005078:	00219992 	mod.wu	$r18,$r12,$r6
1c00507c:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c005084 <__divdi3+0x4d4>
1c005080:	002a0007 	break	0x7
1c005084:	2a403070 	ld.hu	$r16,$r3,12(0xc)
1c005088:	0040c252 	slli.w	$r18,$r18,0x10
1c00508c:	00154250 	or	$r16,$r18,$r16
1c005090:	6c002211 	bgeu	$r16,$r17,32(0x20) # 1c0050b0 <__divdi3+0x500>
1c005094:	00103a10 	add.w	$r16,$r16,$r14
1c005098:	02bffcac 	addi.w	$r12,$r5,-1(0xfff)
1c00509c:	6800560e 	bltu	$r16,$r14,84(0x54) # 1c0050f0 <__divdi3+0x540>
1c0050a0:	6c005211 	bgeu	$r16,$r17,80(0x50) # 1c0050f0 <__divdi3+0x540>
1c0050a4:	02bff8a5 	addi.w	$r5,$r5,-2(0xffe)
1c0050a8:	00103a10 	add.w	$r16,$r16,$r14
1c0050ac:	03400000 	andi	$r0,$r0,0x0
1c0050b0:	0040c1ad 	slli.w	$r13,$r13,0x10
1c0050b4:	00114612 	sub.w	$r18,$r16,$r17
1c0050b8:	001515ad 	or	$r13,$r13,$r5
1c0050bc:	53fcc7ff 	b	-828(0xffffcc4) # 1c004d80 <__divdi3+0x1d0>
1c0050c0:	140001f0 	lu12i.w	$r16,15(0xf)
1c0050c4:	03bffe10 	ori	$r16,$r16,0xfff
1c0050c8:	0014c1ce 	and	$r14,$r14,$r16
1c0050cc:	0014c252 	and	$r18,$r18,$r16
1c0050d0:	0040c1ce 	slli.w	$r14,$r14,0x10
1c0050d4:	0017348d 	sll.w	$r13,$r4,$r13
1c0050d8:	001049ce 	add.w	$r14,$r14,$r18
1c0050dc:	6fff11ae 	bgeu	$r13,$r14,-240(0x3ff10) # 1c004fec <__divdi3+0x43c>
1c0050e0:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c0050e4:	0015000d 	move	$r13,$r0
1c0050e8:	53fc0fff 	b	-1012(0xffffc0c) # 1c004cf4 <__divdi3+0x144>
1c0050ec:	03400000 	andi	$r0,$r0,0x0
1c0050f0:	00150185 	move	$r5,$r12
1c0050f4:	53ffbfff 	b	-68(0xfffffbc) # 1c0050b0 <__divdi3+0x500>
1c0050f8:	00150194 	move	$r20,$r12
1c0050fc:	53fe97ff 	b	-364(0xffffe94) # 1c004f90 <__divdi3+0x3e0>
1c005100:	0015024d 	move	$r13,$r18
1c005104:	53ff5fff 	b	-164(0xfffff5c) # 1c005060 <__divdi3+0x4b0>
1c005108:	00150212 	move	$r18,$r16
1c00510c:	53fe37ff 	b	-460(0xffffe34) # 1c004f40 <__divdi3+0x390>
1c005110:	02bff98c 	addi.w	$r12,$r12,-2(0xffe)
1c005114:	001039ad 	add.w	$r13,$r13,$r14
1c005118:	53fb87ff 	b	-1148(0xffffb84) # 1c004c9c <__divdi3+0xec>
1c00511c:	03400000 	andi	$r0,$r0,0x0
1c005120:	02bff98c 	addi.w	$r12,$r12,-2(0xffe)
1c005124:	00103a10 	add.w	$r16,$r16,$r14
1c005128:	53fc9bff 	b	-872(0xffffc98) # 1c004dc0 <__divdi3+0x210>
1c00512c:	03400000 	andi	$r0,$r0,0x0

1c005130 <__udivdi3>:
1c005130:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005134:	001500ad 	move	$r13,$r5
1c005138:	5c0220e0 	bne	$r7,$r0,544(0x220) # 1c005358 <__udivdi3+0x228>
1c00513c:	001500ef 	move	$r15,$r7
1c005140:	001500ce 	move	$r14,$r6
1c005144:	00150091 	move	$r17,$r4
1c005148:	6c0108a6 	bgeu	$r5,$r6,264(0x108) # 1c005250 <__udivdi3+0x120>
1c00514c:	1400020c 	lu12i.w	$r12,16(0x10)
1c005150:	6c02a8cc 	bgeu	$r6,$r12,680(0x2a8) # 1c0053f8 <__udivdi3+0x2c8>
1c005154:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c005158:	001500d2 	move	$r18,$r6
1c00515c:	6c000d86 	bgeu	$r12,$r6,12(0xc) # 1c005168 <__udivdi3+0x38>
1c005160:	0044a0d2 	srli.w	$r18,$r6,0x8
1c005164:	0280200f 	addi.w	$r15,$r0,8(0x8)
1c005168:	1c00076c 	pcaddu12i	$r12,59(0x3b)
1c00516c:	28bbb18c 	ld.w	$r12,$r12,-276(0xeec)
1c005170:	0010498c 	add.w	$r12,$r12,$r18
1c005174:	2a00018c 	ld.bu	$r12,$r12,0
1c005178:	02808010 	addi.w	$r16,$r0,32(0x20)
1c00517c:	00103d8f 	add.w	$r15,$r12,$r15
1c005180:	00113e0c 	sub.w	$r12,$r16,$r15
1c005184:	58001980 	beq	$r12,$r0,24(0x18) # 1c00519c <__udivdi3+0x6c>
1c005188:	001731ad 	sll.w	$r13,$r13,$r12
1c00518c:	0017bc8f 	srl.w	$r15,$r4,$r15
1c005190:	001730ce 	sll.w	$r14,$r6,$r12
1c005194:	00173091 	sll.w	$r17,$r4,$r12
1c005198:	001535e5 	or	$r5,$r15,$r13
1c00519c:	2980306e 	st.w	$r14,$r3,12(0xc)
1c0051a0:	2a403070 	ld.hu	$r16,$r3,12(0xc)
1c0051a4:	0044c1d2 	srli.w	$r18,$r14,0x10
1c0051a8:	0044c22d 	srli.w	$r13,$r17,0x10
1c0051ac:	0021c8af 	mod.wu	$r15,$r5,$r18
1c0051b0:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c0051b8 <__udivdi3+0x88>
1c0051b4:	002a0007 	break	0x7
1c0051b8:	002148ac 	div.wu	$r12,$r5,$r18
1c0051bc:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c0051c4 <__udivdi3+0x94>
1c0051c0:	002a0007 	break	0x7
1c0051c4:	0040c1ef 	slli.w	$r15,$r15,0x10
1c0051c8:	001535ed 	or	$r13,$r15,$r13
1c0051cc:	001c320f 	mul.w	$r15,$r16,$r12
1c0051d0:	6c0019af 	bgeu	$r13,$r15,24(0x18) # 1c0051e8 <__udivdi3+0xb8>
1c0051d4:	001039ad 	add.w	$r13,$r13,$r14
1c0051d8:	02bffd93 	addi.w	$r19,$r12,-1(0xfff)
1c0051dc:	680009ae 	bltu	$r13,$r14,8(0x8) # 1c0051e4 <__udivdi3+0xb4>
1c0051e0:	680471af 	bltu	$r13,$r15,1136(0x470) # 1c005650 <__udivdi3+0x520>
1c0051e4:	0015026c 	move	$r12,$r19
1c0051e8:	00113dad 	sub.w	$r13,$r13,$r15
1c0051ec:	002149a4 	div.wu	$r4,$r13,$r18
1c0051f0:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c0051f8 <__udivdi3+0xc8>
1c0051f4:	002a0007 	break	0x7
1c0051f8:	001c1210 	mul.w	$r16,$r16,$r4
1c0051fc:	29803071 	st.w	$r17,$r3,12(0xc)
1c005200:	0021c9af 	mod.wu	$r15,$r13,$r18
1c005204:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c00520c <__udivdi3+0xdc>
1c005208:	002a0007 	break	0x7
1c00520c:	2a403071 	ld.hu	$r17,$r3,12(0xc)
1c005210:	0040c1ef 	slli.w	$r15,$r15,0x10
1c005214:	001545ef 	or	$r15,$r15,$r17
1c005218:	6c001df0 	bgeu	$r15,$r16,28(0x1c) # 1c005234 <__udivdi3+0x104>
1c00521c:	00103dcf 	add.w	$r15,$r14,$r15
1c005220:	02bffc8d 	addi.w	$r13,$r4,-1(0xfff)
1c005224:	68000dee 	bltu	$r15,$r14,12(0xc) # 1c005230 <__udivdi3+0x100>
1c005228:	02bff884 	addi.w	$r4,$r4,-2(0xffe)
1c00522c:	680009f0 	bltu	$r15,$r16,8(0x8) # 1c005234 <__udivdi3+0x104>
1c005230:	001501a4 	move	$r4,$r13
1c005234:	0040c18c 	slli.w	$r12,$r12,0x10
1c005238:	00150005 	move	$r5,$r0
1c00523c:	0015118c 	or	$r12,$r12,$r4
1c005240:	00150184 	move	$r4,$r12
1c005244:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005248:	4c000020 	jirl	$r0,$r1,0
1c00524c:	03400000 	andi	$r0,$r0,0x0
1c005250:	5c0014c0 	bne	$r6,$r0,20(0x14) # 1c005264 <__udivdi3+0x134>
1c005254:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005258:	0021198e 	div.wu	$r14,$r12,$r6
1c00525c:	5c0008c0 	bne	$r6,$r0,8(0x8) # 1c005264 <__udivdi3+0x134>
1c005260:	002a0007 	break	0x7
1c005264:	1400020c 	lu12i.w	$r12,16(0x10)
1c005268:	680179cc 	bltu	$r14,$r12,376(0x178) # 1c0053e0 <__udivdi3+0x2b0>
1c00526c:	1402000c 	lu12i.w	$r12,4096(0x1000)
1c005270:	0044c1d2 	srli.w	$r18,$r14,0x10
1c005274:	0280400f 	addi.w	$r15,$r0,16(0x10)
1c005278:	68000dcc 	bltu	$r14,$r12,12(0xc) # 1c005284 <__udivdi3+0x154>
1c00527c:	0044e1d2 	srli.w	$r18,$r14,0x18
1c005280:	0280600f 	addi.w	$r15,$r0,24(0x18)
1c005284:	1c000770 	pcaddu12i	$r16,59(0x3b)
1c005288:	28b74210 	ld.w	$r16,$r16,-560(0xdd0)
1c00528c:	00104a10 	add.w	$r16,$r16,$r18
1c005290:	2a000210 	ld.bu	$r16,$r16,0
1c005294:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c005298:	00103e0f 	add.w	$r15,$r16,$r15
1c00529c:	00113d8c 	sub.w	$r12,$r12,$r15
1c0052a0:	5c02a180 	bne	$r12,$r0,672(0x2a0) # 1c005540 <__udivdi3+0x410>
1c0052a4:	2980306e 	st.w	$r14,$r3,12(0xc)
1c0052a8:	2a403070 	ld.hu	$r16,$r3,12(0xc)
1c0052ac:	001139ad 	sub.w	$r13,$r13,$r14
1c0052b0:	0044c1d2 	srli.w	$r18,$r14,0x10
1c0052b4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0052b8:	002149ac 	div.wu	$r12,$r13,$r18
1c0052bc:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c0052c4 <__udivdi3+0x194>
1c0052c0:	002a0007 	break	0x7
1c0052c4:	001c4193 	mul.w	$r19,$r12,$r16
1c0052c8:	0021c9af 	mod.wu	$r15,$r13,$r18
1c0052cc:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c0052d4 <__udivdi3+0x1a4>
1c0052d0:	002a0007 	break	0x7
1c0052d4:	0044c22d 	srli.w	$r13,$r17,0x10
1c0052d8:	0040c1ef 	slli.w	$r15,$r15,0x10
1c0052dc:	001535ed 	or	$r13,$r15,$r13
1c0052e0:	6c0019b3 	bgeu	$r13,$r19,24(0x18) # 1c0052f8 <__udivdi3+0x1c8>
1c0052e4:	001039ad 	add.w	$r13,$r13,$r14
1c0052e8:	02bffd8f 	addi.w	$r15,$r12,-1(0xfff)
1c0052ec:	680009ae 	bltu	$r13,$r14,8(0x8) # 1c0052f4 <__udivdi3+0x1c4>
1c0052f0:	680371b3 	bltu	$r13,$r19,880(0x370) # 1c005660 <__udivdi3+0x530>
1c0052f4:	001501ec 	move	$r12,$r15
1c0052f8:	00114dad 	sub.w	$r13,$r13,$r19
1c0052fc:	29803071 	st.w	$r17,$r3,12(0xc)
1c005300:	002149a4 	div.wu	$r4,$r13,$r18
1c005304:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c00530c <__udivdi3+0x1dc>
1c005308:	002a0007 	break	0x7
1c00530c:	001c4091 	mul.w	$r17,$r4,$r16
1c005310:	0021c9b0 	mod.wu	$r16,$r13,$r18
1c005314:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c00531c <__udivdi3+0x1ec>
1c005318:	002a0007 	break	0x7
1c00531c:	2a40306f 	ld.hu	$r15,$r3,12(0xc)
1c005320:	0040c20d 	slli.w	$r13,$r16,0x10
1c005324:	00153daf 	or	$r15,$r13,$r15
1c005328:	6c001df1 	bgeu	$r15,$r17,28(0x1c) # 1c005344 <__udivdi3+0x214>
1c00532c:	00103dcf 	add.w	$r15,$r14,$r15
1c005330:	02bffc8d 	addi.w	$r13,$r4,-1(0xfff)
1c005334:	68000dee 	bltu	$r15,$r14,12(0xc) # 1c005340 <__udivdi3+0x210>
1c005338:	02bff884 	addi.w	$r4,$r4,-2(0xffe)
1c00533c:	680009f1 	bltu	$r15,$r17,8(0x8) # 1c005344 <__udivdi3+0x214>
1c005340:	001501a4 	move	$r4,$r13
1c005344:	0040c18c 	slli.w	$r12,$r12,0x10
1c005348:	0015118c 	or	$r12,$r12,$r4
1c00534c:	00150184 	move	$r4,$r12
1c005350:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005354:	4c000020 	jirl	$r0,$r1,0
1c005358:	00150005 	move	$r5,$r0
1c00535c:	0015000c 	move	$r12,$r0
1c005360:	6bfee1a7 	bltu	$r13,$r7,-288(0x3fee0) # 1c005240 <__udivdi3+0x110>
1c005364:	1400020c 	lu12i.w	$r12,16(0x10)
1c005368:	680058ec 	bltu	$r7,$r12,88(0x58) # 1c0053c0 <__udivdi3+0x290>
1c00536c:	1402000c 	lu12i.w	$r12,4096(0x1000)
1c005370:	0044c0ee 	srli.w	$r14,$r7,0x10
1c005374:	02804011 	addi.w	$r17,$r0,16(0x10)
1c005378:	68000cec 	bltu	$r7,$r12,12(0xc) # 1c005384 <__udivdi3+0x254>
1c00537c:	0044e0ee 	srli.w	$r14,$r7,0x18
1c005380:	02806011 	addi.w	$r17,$r0,24(0x18)
1c005384:	1c00076f 	pcaddu12i	$r15,59(0x3b)
1c005388:	28b341ef 	ld.w	$r15,$r15,-816(0xcd0)
1c00538c:	001039ef 	add.w	$r15,$r15,$r14
1c005390:	2a0001ee 	ld.bu	$r14,$r15,0
1c005394:	02808010 	addi.w	$r16,$r0,32(0x20)
1c005398:	001045ce 	add.w	$r14,$r14,$r17
1c00539c:	00113a10 	sub.w	$r16,$r16,$r14
1c0053a0:	5c007600 	bne	$r16,$r0,116(0x74) # 1c005414 <__udivdi3+0x2e4>
1c0053a4:	00150005 	move	$r5,$r0
1c0053a8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0053ac:	6bfe94ed 	bltu	$r7,$r13,-364(0x3fe94) # 1c005240 <__udivdi3+0x110>
1c0053b0:	0012988c 	sltu	$r12,$r4,$r6
1c0053b4:	03c0058c 	xori	$r12,$r12,0x1
1c0053b8:	53fe8bff 	b	-376(0xffffe88) # 1c005240 <__udivdi3+0x110>
1c0053bc:	03400000 	andi	$r0,$r0,0x0
1c0053c0:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c0053c4:	001500ee 	move	$r14,$r7
1c0053c8:	00150011 	move	$r17,$r0
1c0053cc:	6fffb987 	bgeu	$r12,$r7,-72(0x3ffb8) # 1c005384 <__udivdi3+0x254>
1c0053d0:	0044a0ee 	srli.w	$r14,$r7,0x8
1c0053d4:	02802011 	addi.w	$r17,$r0,8(0x8)
1c0053d8:	53ffafff 	b	-84(0xfffffac) # 1c005384 <__udivdi3+0x254>
1c0053dc:	03400000 	andi	$r0,$r0,0x0
1c0053e0:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c0053e4:	001501d2 	move	$r18,$r14
1c0053e8:	6ffe9d8e 	bgeu	$r12,$r14,-356(0x3fe9c) # 1c005284 <__udivdi3+0x154>
1c0053ec:	0044a1d2 	srli.w	$r18,$r14,0x8
1c0053f0:	0280200f 	addi.w	$r15,$r0,8(0x8)
1c0053f4:	53fe93ff 	b	-368(0xffffe90) # 1c005284 <__udivdi3+0x154>
1c0053f8:	1402000c 	lu12i.w	$r12,4096(0x1000)
1c0053fc:	0044c0d2 	srli.w	$r18,$r6,0x10
1c005400:	0280400f 	addi.w	$r15,$r0,16(0x10)
1c005404:	6bfd64cc 	bltu	$r6,$r12,-668(0x3fd64) # 1c005168 <__udivdi3+0x38>
1c005408:	0044e0d2 	srli.w	$r18,$r6,0x18
1c00540c:	0280600f 	addi.w	$r15,$r0,24(0x18)
1c005410:	53fd5bff 	b	-680(0xffffd58) # 1c005168 <__udivdi3+0x38>
1c005414:	0017b8cc 	srl.w	$r12,$r6,$r14
1c005418:	001740e7 	sll.w	$r7,$r7,$r16
1c00541c:	00151d87 	or	$r7,$r12,$r7
1c005420:	29803067 	st.w	$r7,$r3,12(0xc)
1c005424:	0017b9af 	srl.w	$r15,$r13,$r14
1c005428:	2a403071 	ld.hu	$r17,$r3,12(0xc)
1c00542c:	0017b88e 	srl.w	$r14,$r4,$r14
1c005430:	001741ad 	sll.w	$r13,$r13,$r16
1c005434:	0044c0f3 	srli.w	$r19,$r7,0x10
1c005438:	001535cd 	or	$r13,$r14,$r13
1c00543c:	0021cdee 	mod.wu	$r14,$r15,$r19
1c005440:	5c000a60 	bne	$r19,$r0,8(0x8) # 1c005448 <__udivdi3+0x318>
1c005444:	002a0007 	break	0x7
1c005448:	00214df2 	div.wu	$r18,$r15,$r19
1c00544c:	5c000a60 	bne	$r19,$r0,8(0x8) # 1c005454 <__udivdi3+0x324>
1c005450:	002a0007 	break	0x7
1c005454:	0044c1ac 	srli.w	$r12,$r13,0x10
1c005458:	0040c1ce 	slli.w	$r14,$r14,0x10
1c00545c:	001531ce 	or	$r14,$r14,$r12
1c005460:	001c4a2c 	mul.w	$r12,$r17,$r18
1c005464:	001740c6 	sll.w	$r6,$r6,$r16
1c005468:	6c001dcc 	bgeu	$r14,$r12,28(0x1c) # 1c005484 <__udivdi3+0x354>
1c00546c:	00101dce 	add.w	$r14,$r14,$r7
1c005470:	02bffe4f 	addi.w	$r15,$r18,-1(0xfff)
1c005474:	6801d5c7 	bltu	$r14,$r7,468(0x1d4) # 1c005648 <__udivdi3+0x518>
1c005478:	6c01d1cc 	bgeu	$r14,$r12,464(0x1d0) # 1c005648 <__udivdi3+0x518>
1c00547c:	02bffa52 	addi.w	$r18,$r18,-2(0xffe)
1c005480:	00101dce 	add.w	$r14,$r14,$r7
1c005484:	001131ce 	sub.w	$r14,$r14,$r12
1c005488:	00214dd4 	div.wu	$r20,$r14,$r19
1c00548c:	5c000a60 	bne	$r19,$r0,8(0x8) # 1c005494 <__udivdi3+0x364>
1c005490:	002a0007 	break	0x7
1c005494:	001c5231 	mul.w	$r17,$r17,$r20
1c005498:	2980306d 	st.w	$r13,$r3,12(0xc)
1c00549c:	0021cdcf 	mod.wu	$r15,$r14,$r19
1c0054a0:	5c000a60 	bne	$r19,$r0,8(0x8) # 1c0054a8 <__udivdi3+0x378>
1c0054a4:	002a0007 	break	0x7
1c0054a8:	2a40306d 	ld.hu	$r13,$r3,12(0xc)
1c0054ac:	0040c1ee 	slli.w	$r14,$r15,0x10
1c0054b0:	001535cd 	or	$r13,$r14,$r13
1c0054b4:	6c001db1 	bgeu	$r13,$r17,28(0x1c) # 1c0054d0 <__udivdi3+0x3a0>
1c0054b8:	00101dad 	add.w	$r13,$r13,$r7
1c0054bc:	02bffe8c 	addi.w	$r12,$r20,-1(0xfff)
1c0054c0:	680179a7 	bltu	$r13,$r7,376(0x178) # 1c005638 <__udivdi3+0x508>
1c0054c4:	6c0175b1 	bgeu	$r13,$r17,372(0x174) # 1c005638 <__udivdi3+0x508>
1c0054c8:	02bffa94 	addi.w	$r20,$r20,-2(0xffe)
1c0054cc:	00101dad 	add.w	$r13,$r13,$r7
1c0054d0:	0040c24c 	slli.w	$r12,$r18,0x10
1c0054d4:	140001f2 	lu12i.w	$r18,15(0xf)
1c0054d8:	03bffe52 	ori	$r18,$r18,0xfff
1c0054dc:	0015518c 	or	$r12,$r12,$r20
1c0054e0:	0044c0d3 	srli.w	$r19,$r6,0x10
1c0054e4:	0044c18f 	srli.w	$r15,$r12,0x10
1c0054e8:	0014c98e 	and	$r14,$r12,$r18
1c0054ec:	0014c8c6 	and	$r6,$r6,$r18
1c0054f0:	001c19d2 	mul.w	$r18,$r14,$r6
1c0054f4:	001145ad 	sub.w	$r13,$r13,$r17
1c0054f8:	001c19e6 	mul.w	$r6,$r15,$r6
1c0054fc:	001c4dce 	mul.w	$r14,$r14,$r19
1c005500:	001c4df1 	mul.w	$r17,$r15,$r19
1c005504:	001019ce 	add.w	$r14,$r14,$r6
1c005508:	0044c24f 	srli.w	$r15,$r18,0x10
1c00550c:	001039ee 	add.w	$r14,$r15,$r14
1c005510:	6c000dc6 	bgeu	$r14,$r6,12(0xc) # 1c00551c <__udivdi3+0x3ec>
1c005514:	1400020f 	lu12i.w	$r15,16(0x10)
1c005518:	00103e31 	add.w	$r17,$r17,$r15
1c00551c:	0044c1cf 	srli.w	$r15,$r14,0x10
1c005520:	001045ef 	add.w	$r15,$r15,$r17
1c005524:	680101af 	bltu	$r13,$r15,256(0x100) # 1c005624 <__udivdi3+0x4f4>
1c005528:	5800ddaf 	beq	$r13,$r15,220(0xdc) # 1c005604 <__udivdi3+0x4d4>
1c00552c:	00150005 	move	$r5,$r0
1c005530:	00150184 	move	$r4,$r12
1c005534:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005538:	4c000020 	jirl	$r0,$r1,0
1c00553c:	03400000 	andi	$r0,$r0,0x0
1c005540:	001731ce 	sll.w	$r14,$r14,$r12
1c005544:	2980306e 	st.w	$r14,$r3,12(0xc)
1c005548:	0017bdb4 	srl.w	$r20,$r13,$r15
1c00554c:	2a403070 	ld.hu	$r16,$r3,12(0xc)
1c005550:	001731ad 	sll.w	$r13,$r13,$r12
1c005554:	0017bc8f 	srl.w	$r15,$r4,$r15
1c005558:	0044c1d2 	srli.w	$r18,$r14,0x10
1c00555c:	001535ed 	or	$r13,$r15,$r13
1c005560:	00214a93 	div.wu	$r19,$r20,$r18
1c005564:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c00556c <__udivdi3+0x43c>
1c005568:	002a0007 	break	0x7
1c00556c:	0044c1af 	srli.w	$r15,$r13,0x10
1c005570:	00173091 	sll.w	$r17,$r4,$r12
1c005574:	0021ca8c 	mod.wu	$r12,$r20,$r18
1c005578:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c005580 <__udivdi3+0x450>
1c00557c:	002a0007 	break	0x7
1c005580:	0040c18c 	slli.w	$r12,$r12,0x10
1c005584:	00153d8c 	or	$r12,$r12,$r15
1c005588:	001c4e0f 	mul.w	$r15,$r16,$r19
1c00558c:	6c001d8f 	bgeu	$r12,$r15,28(0x1c) # 1c0055a8 <__udivdi3+0x478>
1c005590:	0010398c 	add.w	$r12,$r12,$r14
1c005594:	02bffe74 	addi.w	$r20,$r19,-1(0xfff)
1c005598:	6800a98e 	bltu	$r12,$r14,168(0xa8) # 1c005640 <__udivdi3+0x510>
1c00559c:	6c00a58f 	bgeu	$r12,$r15,164(0xa4) # 1c005640 <__udivdi3+0x510>
1c0055a0:	02bffa73 	addi.w	$r19,$r19,-2(0xffe)
1c0055a4:	0010398c 	add.w	$r12,$r12,$r14
1c0055a8:	00113d8f 	sub.w	$r15,$r12,$r15
1c0055ac:	002149f4 	div.wu	$r20,$r15,$r18
1c0055b0:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c0055b8 <__udivdi3+0x488>
1c0055b4:	002a0007 	break	0x7
1c0055b8:	001c5204 	mul.w	$r4,$r16,$r20
1c0055bc:	2980306d 	st.w	$r13,$r3,12(0xc)
1c0055c0:	0021c9ec 	mod.wu	$r12,$r15,$r18
1c0055c4:	5c000a40 	bne	$r18,$r0,8(0x8) # 1c0055cc <__udivdi3+0x49c>
1c0055c8:	002a0007 	break	0x7
1c0055cc:	2a40306d 	ld.hu	$r13,$r3,12(0xc)
1c0055d0:	0040c18c 	slli.w	$r12,$r12,0x10
1c0055d4:	0015358d 	or	$r13,$r12,$r13
1c0055d8:	6c001da4 	bgeu	$r13,$r4,28(0x1c) # 1c0055f4 <__udivdi3+0x4c4>
1c0055dc:	001039ad 	add.w	$r13,$r13,$r14
1c0055e0:	02bffe8c 	addi.w	$r12,$r20,-1(0xfff)
1c0055e4:	68004dae 	bltu	$r13,$r14,76(0x4c) # 1c005630 <__udivdi3+0x500>
1c0055e8:	6c0049a4 	bgeu	$r13,$r4,72(0x48) # 1c005630 <__udivdi3+0x500>
1c0055ec:	02bffa94 	addi.w	$r20,$r20,-2(0xffe)
1c0055f0:	001039ad 	add.w	$r13,$r13,$r14
1c0055f4:	0040c265 	slli.w	$r5,$r19,0x10
1c0055f8:	001111ad 	sub.w	$r13,$r13,$r4
1c0055fc:	001550a5 	or	$r5,$r5,$r20
1c005600:	53fcbbff 	b	-840(0xffffcb8) # 1c0052b8 <__udivdi3+0x188>
1c005604:	140001ef 	lu12i.w	$r15,15(0xf)
1c005608:	03bffdef 	ori	$r15,$r15,0xfff
1c00560c:	0014bdce 	and	$r14,$r14,$r15
1c005610:	0014be52 	and	$r18,$r18,$r15
1c005614:	0040c1ce 	slli.w	$r14,$r14,0x10
1c005618:	0017408d 	sll.w	$r13,$r4,$r16
1c00561c:	001049ce 	add.w	$r14,$r14,$r18
1c005620:	6fff0dae 	bgeu	$r13,$r14,-244(0x3ff0c) # 1c00552c <__udivdi3+0x3fc>
1c005624:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c005628:	00150005 	move	$r5,$r0
1c00562c:	53ff07ff 	b	-252(0xfffff04) # 1c005530 <__udivdi3+0x400>
1c005630:	00150194 	move	$r20,$r12
1c005634:	53ffc3ff 	b	-64(0xfffffc0) # 1c0055f4 <__udivdi3+0x4c4>
1c005638:	00150194 	move	$r20,$r12
1c00563c:	53fe97ff 	b	-364(0xffffe94) # 1c0054d0 <__udivdi3+0x3a0>
1c005640:	00150293 	move	$r19,$r20
1c005644:	53ff67ff 	b	-156(0xfffff64) # 1c0055a8 <__udivdi3+0x478>
1c005648:	001501f2 	move	$r18,$r15
1c00564c:	53fe3bff 	b	-456(0xffffe38) # 1c005484 <__udivdi3+0x354>
1c005650:	02bff98c 	addi.w	$r12,$r12,-2(0xffe)
1c005654:	001039ad 	add.w	$r13,$r13,$r14
1c005658:	53fb93ff 	b	-1136(0xffffb90) # 1c0051e8 <__udivdi3+0xb8>
1c00565c:	03400000 	andi	$r0,$r0,0x0
1c005660:	02bff98c 	addi.w	$r12,$r12,-2(0xffe)
1c005664:	001039ad 	add.w	$r13,$r13,$r14
1c005668:	53fc93ff 	b	-880(0xffffc90) # 1c0052f8 <__udivdi3+0x1c8>
1c00566c:	03400000 	andi	$r0,$r0,0x0

1c005670 <__divsf3>:
1c005670:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c005674:	0044dc8c 	srli.w	$r12,$r4,0x17
1c005678:	2980306c 	st.w	$r12,$r3,12(0xc)
1c00567c:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c005680:	2980a077 	st.w	$r23,$r3,40(0x28)
1c005684:	1400fff7 	lu12i.w	$r23,2047(0x7ff)
1c005688:	2980607b 	st.w	$r27,$r3,24(0x18)
1c00568c:	03bffef7 	ori	$r23,$r23,0xfff
1c005690:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c005694:	29809078 	st.w	$r24,$r3,36(0x24)
1c005698:	29808079 	st.w	$r25,$r3,32(0x20)
1c00569c:	2980707a 	st.w	$r26,$r3,28(0x1c)
1c0056a0:	2980507c 	st.w	$r28,$r3,20(0x14)
1c0056a4:	2980407d 	st.w	$r29,$r3,16(0x10)
1c0056a8:	0044fc9b 	srli.w	$r27,$r4,0x1f
1c0056ac:	001492f7 	and	$r23,$r23,$r4
1c0056b0:	58011180 	beq	$r12,$r0,272(0x110) # 1c0057c0 <__divsf3+0x150>
1c0056b4:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c0056b8:	5801498d 	beq	$r12,$r13,328(0x148) # 1c005800 <__divsf3+0x190>
1c0056bc:	00408ef7 	slli.w	$r23,$r23,0x3
1c0056c0:	1408000d 	lu12i.w	$r13,16384(0x4000)
1c0056c4:	02be059a 	addi.w	$r26,$r12,-127(0xf81)
1c0056c8:	00150018 	move	$r24,$r0
1c0056cc:	001536f7 	or	$r23,$r23,$r13
1c0056d0:	0015001d 	move	$r29,$r0
1c0056d4:	0044dcac 	srli.w	$r12,$r5,0x17
1c0056d8:	2980306c 	st.w	$r12,$r3,12(0xc)
1c0056dc:	2a00306c 	ld.bu	$r12,$r3,12(0xc)
1c0056e0:	1400fff9 	lu12i.w	$r25,2047(0x7ff)
1c0056e4:	03bfff39 	ori	$r25,$r25,0xfff
1c0056e8:	0044fcbc 	srli.w	$r28,$r5,0x1f
1c0056ec:	00149739 	and	$r25,$r25,$r5
1c0056f0:	5800a580 	beq	$r12,$r0,164(0xa4) # 1c005794 <__divsf3+0x124>
1c0056f4:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c0056f8:	5800418d 	beq	$r12,$r13,64(0x40) # 1c005738 <__divsf3+0xc8>
1c0056fc:	00408f39 	slli.w	$r25,$r25,0x3
1c005700:	14080005 	lu12i.w	$r5,16384(0x4000)
1c005704:	02be058c 	addi.w	$r12,$r12,-127(0xf81)
1c005708:	0015000d 	move	$r13,$r0
1c00570c:	00151739 	or	$r25,$r25,$r5
1c005710:	0011335a 	sub.w	$r26,$r26,$r12
1c005714:	001561b8 	or	$r24,$r13,$r24
1c005718:	1c00004c 	pcaddu12i	$r12,2(0x2)
1c00571c:	0293418c 	addi.w	$r12,$r12,1232(0x4d0)
1c005720:	00408b18 	slli.w	$r24,$r24,0x2
1c005724:	00106198 	add.w	$r24,$r12,$r24
1c005728:	2880030f 	ld.w	$r15,$r24,0
1c00572c:	0015f36e 	xor	$r14,$r27,$r28
1c005730:	00103d8c 	add.w	$r12,$r12,$r15
1c005734:	4c000180 	jirl	$r0,$r12,0
1c005738:	02bc075a 	addi.w	$r26,$r26,-255(0xf01)
1c00573c:	5c010720 	bne	$r25,$r0,260(0x104) # 1c005840 <__divsf3+0x1d0>
1c005740:	0280080d 	addi.w	$r13,$r0,2(0x2)
1c005744:	50005800 	b	88(0x58) # 1c00579c <__divsf3+0x12c>
1c005748:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c00574c:	0015000c 	move	$r12,$r0
1c005750:	1400ffe4 	lu12i.w	$r4,2047(0x7ff)
1c005754:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c005758:	03bffc84 	ori	$r4,$r4,0xfff
1c00575c:	0040ddad 	slli.w	$r13,$r13,0x17
1c005760:	00149184 	and	$r4,$r12,$r4
1c005764:	0040fdce 	slli.w	$r14,$r14,0x1f
1c005768:	00153484 	or	$r4,$r4,$r13
1c00576c:	2880a077 	ld.w	$r23,$r3,40(0x28)
1c005770:	28809078 	ld.w	$r24,$r3,36(0x24)
1c005774:	28808079 	ld.w	$r25,$r3,32(0x20)
1c005778:	2880707a 	ld.w	$r26,$r3,28(0x1c)
1c00577c:	2880607b 	ld.w	$r27,$r3,24(0x18)
1c005780:	2880507c 	ld.w	$r28,$r3,20(0x14)
1c005784:	2880407d 	ld.w	$r29,$r3,16(0x10)
1c005788:	00153884 	or	$r4,$r4,$r14
1c00578c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c005790:	4c000020 	jirl	$r0,$r1,0
1c005794:	5c008f20 	bne	$r25,$r0,140(0x8c) # 1c005820 <__divsf3+0x1b0>
1c005798:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c00579c:	001561b8 	or	$r24,$r13,$r24
1c0057a0:	1c00004c 	pcaddu12i	$r12,2(0x2)
1c0057a4:	0292218c 	addi.w	$r12,$r12,1160(0x488)
1c0057a8:	00408b18 	slli.w	$r24,$r24,0x2
1c0057ac:	00106198 	add.w	$r24,$r12,$r24
1c0057b0:	2880030f 	ld.w	$r15,$r24,0
1c0057b4:	0015f36e 	xor	$r14,$r27,$r28
1c0057b8:	00103d8c 	add.w	$r12,$r12,$r15
1c0057bc:	4c000180 	jirl	$r0,$r12,0
1c0057c0:	02801018 	addi.w	$r24,$r0,4(0x4)
1c0057c4:	0015001a 	move	$r26,$r0
1c0057c8:	0280041d 	addi.w	$r29,$r0,1(0x1)
1c0057cc:	5bff0ae0 	beq	$r23,$r0,-248(0x3ff08) # 1c0056d4 <__divsf3+0x64>
1c0057d0:	001502e4 	move	$r4,$r23
1c0057d4:	29803065 	st.w	$r5,$r3,12(0xc)
1c0057d8:	54172800 	bl	5928(0x1728) # 1c006f00 <__clzsi2>
1c0057dc:	02be280c 	addi.w	$r12,$r0,-118(0xf8a)
1c0057e0:	02bfec8d 	addi.w	$r13,$r4,-5(0xffb)
1c0057e4:	00150018 	move	$r24,$r0
1c0057e8:	0015001d 	move	$r29,$r0
1c0057ec:	0011119a 	sub.w	$r26,$r12,$r4
1c0057f0:	001736f7 	sll.w	$r23,$r23,$r13
1c0057f4:	28803065 	ld.w	$r5,$r3,12(0xc)
1c0057f8:	53fedfff 	b	-292(0xffffedc) # 1c0056d4 <__divsf3+0x64>
1c0057fc:	03400000 	andi	$r0,$r0,0x0
1c005800:	02803018 	addi.w	$r24,$r0,12(0xc)
1c005804:	0283fc1a 	addi.w	$r26,$r0,255(0xff)
1c005808:	02800c1d 	addi.w	$r29,$r0,3(0x3)
1c00580c:	5ffecae0 	bne	$r23,$r0,-312(0x3fec8) # 1c0056d4 <__divsf3+0x64>
1c005810:	02802018 	addi.w	$r24,$r0,8(0x8)
1c005814:	0280081d 	addi.w	$r29,$r0,2(0x2)
1c005818:	53febfff 	b	-324(0xffffebc) # 1c0056d4 <__divsf3+0x64>
1c00581c:	03400000 	andi	$r0,$r0,0x0
1c005820:	00150324 	move	$r4,$r25
1c005824:	5416dc00 	bl	5852(0x16dc) # 1c006f00 <__clzsi2>
1c005828:	02bfec8e 	addi.w	$r14,$r4,-5(0xffb)
1c00582c:	0010134c 	add.w	$r12,$r26,$r4
1c005830:	0015000d 	move	$r13,$r0
1c005834:	00173b39 	sll.w	$r25,$r25,$r14
1c005838:	0281d99a 	addi.w	$r26,$r12,118(0x76)
1c00583c:	53fedbff 	b	-296(0xffffed8) # 1c005714 <__divsf3+0xa4>
1c005840:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c005844:	53fed3ff 	b	-304(0xffffed0) # 1c005714 <__divsf3+0xa4>
1c005848:	0015036e 	move	$r14,$r27
1c00584c:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c005850:	5bfefbac 	beq	$r29,$r12,-264(0x3fef8) # 1c005748 <__divsf3+0xd8>
1c005854:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c005858:	58023bac 	beq	$r29,$r12,568(0x238) # 1c005a90 <__divsf3+0x420>
1c00585c:	0280040f 	addi.w	$r15,$r0,1(0x1)
1c005860:	0015000d 	move	$r13,$r0
1c005864:	0015000c 	move	$r12,$r0
1c005868:	5bfeebaf 	beq	$r29,$r15,-280(0x3fee8) # 1c005750 <__divsf3+0xe0>
1c00586c:	0281ff4f 	addi.w	$r15,$r26,127(0x7f)
1c005870:	6401700f 	bge	$r0,$r15,368(0x170) # 1c0059e0 <__divsf3+0x370>
1c005874:	03401eec 	andi	$r12,$r23,0x7
1c005878:	58001580 	beq	$r12,$r0,20(0x14) # 1c00588c <__divsf3+0x21c>
1c00587c:	03403eec 	andi	$r12,$r23,0xf
1c005880:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c005884:	5800098d 	beq	$r12,$r13,8(0x8) # 1c00588c <__divsf3+0x21c>
1c005888:	028012f7 	addi.w	$r23,$r23,4(0x4)
1c00588c:	1410000c 	lu12i.w	$r12,32768(0x8000)
1c005890:	0014b2ec 	and	$r12,$r23,$r12
1c005894:	58001580 	beq	$r12,$r0,20(0x14) # 1c0058a8 <__divsf3+0x238>
1c005898:	15efffec 	lu12i.w	$r12,-32769(0xf7fff)
1c00589c:	03bffd8c 	ori	$r12,$r12,0xfff
1c0058a0:	0282034f 	addi.w	$r15,$r26,128(0x80)
1c0058a4:	0014b2f7 	and	$r23,$r23,$r12
1c0058a8:	0283f810 	addi.w	$r16,$r0,254(0xfe)
1c0058ac:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c0058b0:	0015000c 	move	$r12,$r0
1c0058b4:	63fe9e0f 	blt	$r16,$r15,-356(0x3fe9c) # 1c005750 <__divsf3+0xe0>
1c0058b8:	00409af7 	slli.w	$r23,$r23,0x6
1c0058bc:	2980306f 	st.w	$r15,$r3,12(0xc)
1c0058c0:	2a00306d 	ld.bu	$r13,$r3,12(0xc)
1c0058c4:	0044a6ec 	srli.w	$r12,$r23,0x9
1c0058c8:	53fe8bff 	b	-376(0xffffe88) # 1c005750 <__divsf3+0xe0>
1c0058cc:	03400000 	andi	$r0,$r0,0x0
1c0058d0:	1400ffec 	lu12i.w	$r12,2047(0x7ff)
1c0058d4:	0015000e 	move	$r14,$r0
1c0058d8:	03bffd8c 	ori	$r12,$r12,0xfff
1c0058dc:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c0058e0:	53fe73ff 	b	-400(0xffffe70) # 1c005750 <__divsf3+0xe0>
1c0058e4:	0015000d 	move	$r13,$r0
1c0058e8:	0015000c 	move	$r12,$r0
1c0058ec:	53fe67ff 	b	-412(0xffffe64) # 1c005750 <__divsf3+0xe0>
1c0058f0:	1400800c 	lu12i.w	$r12,1024(0x400)
1c0058f4:	1400ffed 	lu12i.w	$r13,2047(0x7ff)
1c0058f8:	03bffdad 	ori	$r13,$r13,0xfff
1c0058fc:	001532ec 	or	$r12,$r23,$r12
1c005900:	0014b58c 	and	$r12,$r12,$r13
1c005904:	0015036e 	move	$r14,$r27
1c005908:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c00590c:	53fe47ff 	b	-444(0xffffe44) # 1c005750 <__divsf3+0xe0>
1c005910:	0015038e 	move	$r14,$r28
1c005914:	00150337 	move	$r23,$r25
1c005918:	001501bd 	move	$r29,$r13
1c00591c:	53ff33ff 	b	-208(0xfffff30) # 1c00584c <__divsf3+0x1dc>
1c005920:	140001ed 	lu12i.w	$r13,15(0xf)
1c005924:	00409731 	slli.w	$r17,$r25,0x5
1c005928:	03bffdad 	ori	$r13,$r13,0xfff
1c00592c:	0044c230 	srli.w	$r16,$r17,0x10
1c005930:	0014b62d 	and	$r13,$r17,$r13
1c005934:	6c011ef9 	bgeu	$r23,$r25,284(0x11c) # 1c005a50 <__divsf3+0x3e0>
1c005938:	002142ef 	div.wu	$r15,$r23,$r16
1c00593c:	5c000a00 	bne	$r16,$r0,8(0x8) # 1c005944 <__divsf3+0x2d4>
1c005940:	002a0007 	break	0x7
1c005944:	001c35f2 	mul.w	$r18,$r15,$r13
1c005948:	001502f3 	move	$r19,$r23
1c00594c:	02bfff5a 	addi.w	$r26,$r26,-1(0xfff)
1c005950:	00150017 	move	$r23,$r0
1c005954:	0021c26c 	mod.wu	$r12,$r19,$r16
1c005958:	5c000a00 	bne	$r16,$r0,8(0x8) # 1c005960 <__divsf3+0x2f0>
1c00595c:	002a0007 	break	0x7
1c005960:	0040c18c 	slli.w	$r12,$r12,0x10
1c005964:	00155d8c 	or	$r12,$r12,$r23
1c005968:	6c001d92 	bgeu	$r12,$r18,28(0x1c) # 1c005984 <__divsf3+0x314>
1c00596c:	0010458c 	add.w	$r12,$r12,$r17
1c005970:	02bffdf3 	addi.w	$r19,$r15,-1(0xfff)
1c005974:	68011591 	bltu	$r12,$r17,276(0x114) # 1c005a88 <__divsf3+0x418>
1c005978:	6c011192 	bgeu	$r12,$r18,272(0x110) # 1c005a88 <__divsf3+0x418>
1c00597c:	02bff9ef 	addi.w	$r15,$r15,-2(0xffe)
1c005980:	0010458c 	add.w	$r12,$r12,$r17
1c005984:	0011498c 	sub.w	$r12,$r12,$r18
1c005988:	00214184 	div.wu	$r4,$r12,$r16
1c00598c:	5c000a00 	bne	$r16,$r0,8(0x8) # 1c005994 <__divsf3+0x324>
1c005990:	002a0007 	break	0x7
1c005994:	001c3497 	mul.w	$r23,$r4,$r13
1c005998:	0021c18d 	mod.wu	$r13,$r12,$r16
1c00599c:	5c000a00 	bne	$r16,$r0,8(0x8) # 1c0059a4 <__divsf3+0x334>
1c0059a0:	002a0007 	break	0x7
1c0059a4:	0040c1ac 	slli.w	$r12,$r13,0x10
1c0059a8:	6c001d97 	bgeu	$r12,$r23,28(0x1c) # 1c0059c4 <__divsf3+0x354>
1c0059ac:	0010458c 	add.w	$r12,$r12,$r17
1c0059b0:	02bffc8d 	addi.w	$r13,$r4,-1(0xfff)
1c0059b4:	6800cd91 	bltu	$r12,$r17,204(0xcc) # 1c005a80 <__divsf3+0x410>
1c0059b8:	6c00c997 	bgeu	$r12,$r23,200(0xc8) # 1c005a80 <__divsf3+0x410>
1c0059bc:	02bff884 	addi.w	$r4,$r4,-2(0xffe)
1c0059c0:	0010458c 	add.w	$r12,$r12,$r17
1c0059c4:	0040c1ef 	slli.w	$r15,$r15,0x10
1c0059c8:	0015dd97 	xor	$r23,$r12,$r23
1c0059cc:	001511e4 	or	$r4,$r15,$r4
1c0059d0:	0012dc17 	sltu	$r23,$r0,$r23
1c0059d4:	00155c97 	or	$r23,$r4,$r23
1c0059d8:	53fe97ff 	b	-364(0xffffe94) # 1c00586c <__divsf3+0x1fc>
1c0059dc:	03400000 	andi	$r0,$r0,0x0
1c0059e0:	02800410 	addi.w	$r16,$r0,1(0x1)
1c0059e4:	00113e10 	sub.w	$r16,$r16,$r15
1c0059e8:	580019e0 	beq	$r15,$r0,24(0x18) # 1c005a00 <__divsf3+0x390>
1c0059ec:	02806c0f 	addi.w	$r15,$r0,27(0x1b)
1c0059f0:	0015000d 	move	$r13,$r0
1c0059f4:	0015000c 	move	$r12,$r0
1c0059f8:	63fd59f0 	blt	$r15,$r16,-680(0x3fd58) # 1c005750 <__divsf3+0xe0>
1c0059fc:	03400000 	andi	$r0,$r0,0x0
1c005a00:	02827b4f 	addi.w	$r15,$r26,158(0x9e)
1c005a04:	00173eef 	sll.w	$r15,$r23,$r15
1c005a08:	0017c2f0 	srl.w	$r16,$r23,$r16
1c005a0c:	0012bc0f 	sltu	$r15,$r0,$r15
1c005a10:	00153e0f 	or	$r15,$r16,$r15
1c005a14:	03401dec 	andi	$r12,$r15,0x7
1c005a18:	58001580 	beq	$r12,$r0,20(0x14) # 1c005a2c <__divsf3+0x3bc>
1c005a1c:	03403dec 	andi	$r12,$r15,0xf
1c005a20:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c005a24:	5800098d 	beq	$r12,$r13,8(0x8) # 1c005a2c <__divsf3+0x3bc>
1c005a28:	028011ef 	addi.w	$r15,$r15,4(0x4)
1c005a2c:	14080010 	lu12i.w	$r16,16384(0x4000)
1c005a30:	0014c1f0 	and	$r16,$r15,$r16
1c005a34:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c005a38:	0015000c 	move	$r12,$r0
1c005a3c:	5ffd1600 	bne	$r16,$r0,-748(0x3fd14) # 1c005750 <__divsf3+0xe0>
1c005a40:	004099ec 	slli.w	$r12,$r15,0x6
1c005a44:	0015000d 	move	$r13,$r0
1c005a48:	0044a58c 	srli.w	$r12,$r12,0x9
1c005a4c:	53fd07ff 	b	-764(0xffffd04) # 1c005750 <__divsf3+0xe0>
1c005a50:	004486f3 	srli.w	$r19,$r23,0x1
1c005a54:	0040fef7 	slli.w	$r23,$r23,0x1f
1c005a58:	0021426f 	div.wu	$r15,$r19,$r16
1c005a5c:	5c000a00 	bne	$r16,$r0,8(0x8) # 1c005a64 <__divsf3+0x3f4>
1c005a60:	002a0007 	break	0x7
1c005a64:	001c3db2 	mul.w	$r18,$r13,$r15
1c005a68:	0044c2f7 	srli.w	$r23,$r23,0x10
1c005a6c:	53feebff 	b	-280(0xffffee8) # 1c005954 <__divsf3+0x2e4>
1c005a70:	0015038e 	move	$r14,$r28
1c005a74:	001501bd 	move	$r29,$r13
1c005a78:	00150017 	move	$r23,$r0
1c005a7c:	53fdd3ff 	b	-560(0xffffdd0) # 1c00584c <__divsf3+0x1dc>
1c005a80:	001501a4 	move	$r4,$r13
1c005a84:	53ff43ff 	b	-192(0xfffff40) # 1c0059c4 <__divsf3+0x354>
1c005a88:	0015026f 	move	$r15,$r19
1c005a8c:	53fefbff 	b	-264(0xffffef8) # 1c005984 <__divsf3+0x314>
1c005a90:	1400800d 	lu12i.w	$r13,1024(0x400)
1c005a94:	1400ffef 	lu12i.w	$r15,2047(0x7ff)
1c005a98:	001536ec 	or	$r12,$r23,$r13
1c005a9c:	03bffded 	ori	$r13,$r15,0xfff
1c005aa0:	0014b58c 	and	$r12,$r12,$r13
1c005aa4:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c005aa8:	53fcabff 	b	-856(0xffffca8) # 1c005750 <__divsf3+0xe0>
1c005aac:	03400000 	andi	$r0,$r0,0x0

1c005ab0 <__floatsisf>:
1c005ab0:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005ab4:	29805078 	st.w	$r24,$r3,20(0x14)
1c005ab8:	29807061 	st.w	$r1,$r3,28(0x1c)
1c005abc:	29806077 	st.w	$r23,$r3,24(0x18)
1c005ac0:	00150018 	move	$r24,$r0
1c005ac4:	0015000d 	move	$r13,$r0
1c005ac8:	0015000c 	move	$r12,$r0
1c005acc:	58005080 	beq	$r4,$r0,80(0x50) # 1c005b1c <__floatsisf+0x6c>
1c005ad0:	0048fc8c 	srai.w	$r12,$r4,0x1f
1c005ad4:	00159197 	xor	$r23,$r12,$r4
1c005ad8:	001132f7 	sub.w	$r23,$r23,$r12
1c005adc:	0044fc98 	srli.w	$r24,$r4,0x1f
1c005ae0:	001502e4 	move	$r4,$r23
1c005ae4:	54141c00 	bl	5148(0x141c) # 1c006f00 <__clzsi2>
1c005ae8:	0282780d 	addi.w	$r13,$r0,158(0x9e)
1c005aec:	0282580c 	addi.w	$r12,$r0,150(0x96)
1c005af0:	001111ae 	sub.w	$r14,$r13,$r4
1c005af4:	60005d8e 	blt	$r12,$r14,92(0x5c) # 1c005b50 <__floatsisf+0xa0>
1c005af8:	2980306e 	st.w	$r14,$r3,12(0xc)
1c005afc:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c005b00:	2a00306d 	ld.bu	$r13,$r3,12(0xc)
1c005b04:	6400fd84 	bge	$r12,$r4,252(0xfc) # 1c005c00 <__floatsisf+0x150>
1c005b08:	02bfe084 	addi.w	$r4,$r4,-8(0xff8)
1c005b0c:	1400ffee 	lu12i.w	$r14,2047(0x7ff)
1c005b10:	001712ec 	sll.w	$r12,$r23,$r4
1c005b14:	03bffdce 	ori	$r14,$r14,0xfff
1c005b18:	0014b98c 	and	$r12,$r12,$r14
1c005b1c:	1400ffe4 	lu12i.w	$r4,2047(0x7ff)
1c005b20:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005b24:	03bffc84 	ori	$r4,$r4,0xfff
1c005b28:	0040ddad 	slli.w	$r13,$r13,0x17
1c005b2c:	00149184 	and	$r4,$r12,$r4
1c005b30:	0040ff18 	slli.w	$r24,$r24,0x1f
1c005b34:	00153484 	or	$r4,$r4,$r13
1c005b38:	00156084 	or	$r4,$r4,$r24
1c005b3c:	28806077 	ld.w	$r23,$r3,24(0x18)
1c005b40:	28805078 	ld.w	$r24,$r3,20(0x14)
1c005b44:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005b48:	4c000020 	jirl	$r0,$r1,0
1c005b4c:	03400000 	andi	$r0,$r0,0x0
1c005b50:	0282640c 	addi.w	$r12,$r0,153(0x99)
1c005b54:	6400218e 	bge	$r12,$r14,32(0x20) # 1c005b74 <__floatsisf+0xc4>
1c005b58:	0280140c 	addi.w	$r12,$r0,5(0x5)
1c005b5c:	02806c8d 	addi.w	$r13,$r4,27(0x1b)
1c005b60:	001736ed 	sll.w	$r13,$r23,$r13
1c005b64:	0011118c 	sub.w	$r12,$r12,$r4
1c005b68:	0017b2ec 	srl.w	$r12,$r23,$r12
1c005b6c:	0012b417 	sltu	$r23,$r0,$r13
1c005b70:	00155d97 	or	$r23,$r12,$r23
1c005b74:	0280140c 	addi.w	$r12,$r0,5(0x5)
1c005b78:	64000d84 	bge	$r12,$r4,12(0xc) # 1c005b84 <__floatsisf+0xd4>
1c005b7c:	02bfec8c 	addi.w	$r12,$r4,-5(0xffb)
1c005b80:	001732f7 	sll.w	$r23,$r23,$r12
1c005b84:	15f7ffec 	lu12i.w	$r12,-16385(0xfbfff)
1c005b88:	03bffd8c 	ori	$r12,$r12,0xfff
1c005b8c:	03401eef 	andi	$r15,$r23,0x7
1c005b90:	0014b2ed 	and	$r13,$r23,$r12
1c005b94:	58002de0 	beq	$r15,$r0,44(0x2c) # 1c005bc0 <__floatsisf+0x110>
1c005b98:	03403ef7 	andi	$r23,$r23,0xf
1c005b9c:	0280100f 	addi.w	$r15,$r0,4(0x4)
1c005ba0:	580022ef 	beq	$r23,$r15,32(0x20) # 1c005bc0 <__floatsisf+0x110>
1c005ba4:	028011ad 	addi.w	$r13,$r13,4(0x4)
1c005ba8:	1408000f 	lu12i.w	$r15,16384(0x4000)
1c005bac:	0014bdaf 	and	$r15,$r13,$r15
1c005bb0:	580011e0 	beq	$r15,$r0,16(0x10) # 1c005bc0 <__floatsisf+0x110>
1c005bb4:	02827c0e 	addi.w	$r14,$r0,159(0x9f)
1c005bb8:	0014b1ad 	and	$r13,$r13,$r12
1c005bbc:	001111ce 	sub.w	$r14,$r14,$r4
1c005bc0:	2980306e 	st.w	$r14,$r3,12(0xc)
1c005bc4:	004099ac 	slli.w	$r12,$r13,0x6
1c005bc8:	2a00306d 	ld.bu	$r13,$r3,12(0xc)
1c005bcc:	1400ffe4 	lu12i.w	$r4,2047(0x7ff)
1c005bd0:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005bd4:	0044a58c 	srli.w	$r12,$r12,0x9
1c005bd8:	03bffc84 	ori	$r4,$r4,0xfff
1c005bdc:	0040ddad 	slli.w	$r13,$r13,0x17
1c005be0:	00149184 	and	$r4,$r12,$r4
1c005be4:	0040ff18 	slli.w	$r24,$r24,0x1f
1c005be8:	00153484 	or	$r4,$r4,$r13
1c005bec:	00156084 	or	$r4,$r4,$r24
1c005bf0:	28806077 	ld.w	$r23,$r3,24(0x18)
1c005bf4:	28805078 	ld.w	$r24,$r3,20(0x14)
1c005bf8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005bfc:	4c000020 	jirl	$r0,$r1,0
1c005c00:	1400ffec 	lu12i.w	$r12,2047(0x7ff)
1c005c04:	03bffd8c 	ori	$r12,$r12,0xfff
1c005c08:	1400ffe4 	lu12i.w	$r4,2047(0x7ff)
1c005c0c:	0014b2ec 	and	$r12,$r23,$r12
1c005c10:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005c14:	03bffc84 	ori	$r4,$r4,0xfff
1c005c18:	0040ddad 	slli.w	$r13,$r13,0x17
1c005c1c:	00149184 	and	$r4,$r12,$r4
1c005c20:	0040ff18 	slli.w	$r24,$r24,0x1f
1c005c24:	00153484 	or	$r4,$r4,$r13
1c005c28:	00156084 	or	$r4,$r4,$r24
1c005c2c:	28806077 	ld.w	$r23,$r3,24(0x18)
1c005c30:	28805078 	ld.w	$r24,$r3,20(0x14)
1c005c34:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005c38:	4c000020 	jirl	$r0,$r1,0
1c005c3c:	03400000 	andi	$r0,$r0,0x0

1c005c40 <__divdf3>:
1c005c40:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c005c44:	2980d078 	st.w	$r24,$r3,52(0x34)
1c005c48:	2980a07b 	st.w	$r27,$r3,40(0x28)
1c005c4c:	14001ff8 	lu12i.w	$r24,255(0xff)
1c005c50:	0015009b 	move	$r27,$r4
1c005c54:	0044d0a4 	srli.w	$r4,$r5,0x14
1c005c58:	2980807d 	st.w	$r29,$r3,32(0x20)
1c005c5c:	03bfff18 	ori	$r24,$r24,0xfff
1c005c60:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c005c64:	2980e077 	st.w	$r23,$r3,56(0x38)
1c005c68:	2980c079 	st.w	$r25,$r3,48(0x30)
1c005c6c:	2980b07a 	st.w	$r26,$r3,44(0x2c)
1c005c70:	2980907c 	st.w	$r28,$r3,36(0x24)
1c005c74:	2980707e 	st.w	$r30,$r3,28(0x1c)
1c005c78:	035ffc84 	andi	$r4,$r4,0x7ff
1c005c7c:	00149718 	and	$r24,$r24,$r5
1c005c80:	0044fcbd 	srli.w	$r29,$r5,0x1f
1c005c84:	58021c80 	beq	$r4,$r0,540(0x21c) # 1c005ea0 <__divdf3+0x260>
1c005c88:	029ffc0c 	addi.w	$r12,$r0,2047(0x7ff)
1c005c8c:	58026c8c 	beq	$r4,$r12,620(0x26c) # 1c005ef8 <__divdf3+0x2b8>
1c005c90:	0044f77c 	srli.w	$r28,$r27,0x1d
1c005c94:	00408f18 	slli.w	$r24,$r24,0x3
1c005c98:	1401000d 	lu12i.w	$r13,2048(0x800)
1c005c9c:	00156398 	or	$r24,$r28,$r24
1c005ca0:	00408f7a 	slli.w	$r26,$r27,0x3
1c005ca4:	02b00499 	addi.w	$r25,$r4,-1023(0xc01)
1c005ca8:	0015001b 	move	$r27,$r0
1c005cac:	0015001e 	move	$r30,$r0
1c005cb0:	0015371c 	or	$r28,$r24,$r13
1c005cb4:	14001ff7 	lu12i.w	$r23,255(0xff)
1c005cb8:	0044d0ef 	srli.w	$r15,$r7,0x14
1c005cbc:	03bffef7 	ori	$r23,$r23,0xfff
1c005cc0:	035ffdef 	andi	$r15,$r15,0x7ff
1c005cc4:	0044fcf8 	srli.w	$r24,$r7,0x1f
1c005cc8:	00149ef7 	and	$r23,$r23,$r7
1c005ccc:	580185e0 	beq	$r15,$r0,388(0x184) # 1c005e50 <__divdf3+0x210>
1c005cd0:	029ffc0c 	addi.w	$r12,$r0,2047(0x7ff)
1c005cd4:	580051ec 	beq	$r15,$r12,80(0x50) # 1c005d24 <__divdf3+0xe4>
1c005cd8:	00408ee4 	slli.w	$r4,$r23,0x3
1c005cdc:	0044f4d7 	srli.w	$r23,$r6,0x1d
1c005ce0:	14010007 	lu12i.w	$r7,2048(0x800)
1c005ce4:	02b005ef 	addi.w	$r15,$r15,-1023(0xc01)
1c005ce8:	001512f7 	or	$r23,$r23,$r4
1c005cec:	00408cd1 	slli.w	$r17,$r6,0x3
1c005cf0:	00113f39 	sub.w	$r25,$r25,$r15
1c005cf4:	0015000d 	move	$r13,$r0
1c005cf8:	00151ef7 	or	$r23,$r23,$r7
1c005cfc:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c005d00:	0015e3b0 	xor	$r16,$r29,$r24
1c005d04:	6802959b 	bltu	$r12,$r27,660(0x294) # 1c005f98 <__divdf3+0x358>
1c005d08:	1c00004f 	pcaddu12i	$r15,2(0x2)
1c005d0c:	02bd81ef 	addi.w	$r15,$r15,-160(0xf60)
1c005d10:	00408b6e 	slli.w	$r14,$r27,0x2
1c005d14:	001039ee 	add.w	$r14,$r15,$r14
1c005d18:	288001cc 	ld.w	$r12,$r14,0
1c005d1c:	001031ef 	add.w	$r15,$r15,$r12
1c005d20:	4c0001e0 	jirl	$r0,$r15,0
1c005d24:	00151af1 	or	$r17,$r23,$r6
1c005d28:	02a00739 	addi.w	$r25,$r25,-2047(0x801)
1c005d2c:	5c01ea20 	bne	$r17,$r0,488(0x1e8) # 1c005f14 <__divdf3+0x2d4>
1c005d30:	03800b7b 	ori	$r27,$r27,0x2
1c005d34:	00150017 	move	$r23,$r0
1c005d38:	0280080d 	addi.w	$r13,$r0,2(0x2)
1c005d3c:	53ffc3ff 	b	-64(0xfffffc0) # 1c005cfc <__divdf3+0xbc>
1c005d40:	001503b0 	move	$r16,$r29
1c005d44:	029ffc0f 	addi.w	$r15,$r0,2047(0x7ff)
1c005d48:	0015000c 	move	$r12,$r0
1c005d4c:	0015001a 	move	$r26,$r0
1c005d50:	14001fee 	lu12i.w	$r14,255(0xff)
1c005d54:	03bffdce 	ori	$r14,$r14,0xfff
1c005d58:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c005d5c:	0040d1ef 	slli.w	$r15,$r15,0x14
1c005d60:	0014b98c 	and	$r12,$r12,$r14
1c005d64:	0040fe10 	slli.w	$r16,$r16,0x1f
1c005d68:	00153d8c 	or	$r12,$r12,$r15
1c005d6c:	0015418c 	or	$r12,$r12,$r16
1c005d70:	00150344 	move	$r4,$r26
1c005d74:	2880e077 	ld.w	$r23,$r3,56(0x38)
1c005d78:	2880d078 	ld.w	$r24,$r3,52(0x34)
1c005d7c:	2880c079 	ld.w	$r25,$r3,48(0x30)
1c005d80:	2880b07a 	ld.w	$r26,$r3,44(0x2c)
1c005d84:	2880a07b 	ld.w	$r27,$r3,40(0x28)
1c005d88:	2880907c 	ld.w	$r28,$r3,36(0x24)
1c005d8c:	2880807d 	ld.w	$r29,$r3,32(0x20)
1c005d90:	2880707e 	ld.w	$r30,$r3,28(0x1c)
1c005d94:	00150185 	move	$r5,$r12
1c005d98:	02810063 	addi.w	$r3,$r3,64(0x40)
1c005d9c:	4c000020 	jirl	$r0,$r1,0
1c005da0:	0015031d 	move	$r29,$r24
1c005da4:	001502fc 	move	$r28,$r23
1c005da8:	0015023a 	move	$r26,$r17
1c005dac:	001501be 	move	$r30,$r13
1c005db0:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c005db4:	5bff8fcc 	beq	$r30,$r12,-116(0x3ff8c) # 1c005d40 <__divdf3+0x100>
1c005db8:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c005dbc:	580697cc 	beq	$r30,$r12,1684(0x694) # 1c006450 <__divdf3+0x810>
1c005dc0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005dc4:	028fff33 	addi.w	$r19,$r25,1023(0x3ff)
1c005dc8:	001503b0 	move	$r16,$r29
1c005dcc:	580077cc 	beq	$r30,$r12,116(0x74) # 1c005e40 <__divdf3+0x200>
1c005dd0:	64005813 	bge	$r0,$r19,88(0x58) # 1c005e28 <__divdf3+0x1e8>
1c005dd4:	03401f4c 	andi	$r12,$r26,0x7
1c005dd8:	5c04fd80 	bne	$r12,$r0,1276(0x4fc) # 1c0062d4 <__divdf3+0x694>
1c005ddc:	00448f4e 	srli.w	$r14,$r26,0x3
1c005de0:	1402000c 	lu12i.w	$r12,4096(0x1000)
1c005de4:	0014b38c 	and	$r12,$r28,$r12
1c005de8:	58001580 	beq	$r12,$r0,20(0x14) # 1c005dfc <__divdf3+0x1bc>
1c005dec:	15fdffec 	lu12i.w	$r12,-4097(0xfefff)
1c005df0:	03bffd8c 	ori	$r12,$r12,0xfff
1c005df4:	02900333 	addi.w	$r19,$r25,1024(0x400)
1c005df8:	0014b39c 	and	$r28,$r28,$r12
1c005dfc:	029ff80d 	addi.w	$r13,$r0,2046(0x7fe)
1c005e00:	029ffc0f 	addi.w	$r15,$r0,2047(0x7ff)
1c005e04:	0015000c 	move	$r12,$r0
1c005e08:	0015001a 	move	$r26,$r0
1c005e0c:	63ff45b3 	blt	$r13,$r19,-188(0x3ff44) # 1c005d50 <__divdf3+0x110>
1c005e10:	0040f79a 	slli.w	$r26,$r28,0x1d
1c005e14:	0040a78d 	slli.w	$r13,$r28,0x9
1c005e18:	035ffe6f 	andi	$r15,$r19,0x7ff
1c005e1c:	00153b5a 	or	$r26,$r26,$r14
1c005e20:	0044b1ac 	srli.w	$r12,$r13,0xc
1c005e24:	53ff2fff 	b	-212(0xfffff2c) # 1c005d50 <__divdf3+0x110>
1c005e28:	5804ee60 	beq	$r19,$r0,1260(0x4ec) # 1c006314 <__divdf3+0x6d4>
1c005e2c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005e30:	0280e00d 	addi.w	$r13,$r0,56(0x38)
1c005e34:	00114d8c 	sub.w	$r12,$r12,$r19
1c005e38:	640569ac 	bge	$r13,$r12,1384(0x568) # 1c0063a0 <__divdf3+0x760>
1c005e3c:	03400000 	andi	$r0,$r0,0x0
1c005e40:	0015000f 	move	$r15,$r0
1c005e44:	0015000c 	move	$r12,$r0
1c005e48:	0015001a 	move	$r26,$r0
1c005e4c:	53ff07ff 	b	-252(0xfffff04) # 1c005d50 <__divdf3+0x110>
1c005e50:	00151af1 	or	$r17,$r23,$r6
1c005e54:	5800e620 	beq	$r17,$r0,228(0xe4) # 1c005f38 <__divdf3+0x2f8>
1c005e58:	5803dee0 	beq	$r23,$r0,988(0x3dc) # 1c006234 <__divdf3+0x5f4>
1c005e5c:	001502e4 	move	$r4,$r23
1c005e60:	29802066 	st.w	$r6,$r3,8(0x8)
1c005e64:	54109c00 	bl	4252(0x109c) # 1c006f00 <__clzsi2>
1c005e68:	28802066 	ld.w	$r6,$r3,8(0x8)
1c005e6c:	02bfd48d 	addi.w	$r13,$r4,-11(0xff5)
1c005e70:	0280740c 	addi.w	$r12,$r0,29(0x1d)
1c005e74:	02bfe091 	addi.w	$r17,$r4,-8(0xff8)
1c005e78:	0011358c 	sub.w	$r12,$r12,$r13
1c005e7c:	001746f7 	sll.w	$r23,$r23,$r17
1c005e80:	001744d1 	sll.w	$r17,$r6,$r17
1c005e84:	0017b0c6 	srl.w	$r6,$r6,$r12
1c005e88:	00155cd7 	or	$r23,$r6,$r23
1c005e8c:	00106484 	add.w	$r4,$r4,$r25
1c005e90:	0015000d 	move	$r13,$r0
1c005e94:	028fcc99 	addi.w	$r25,$r4,1011(0x3f3)
1c005e98:	53fe67ff 	b	-412(0xffffe64) # 1c005cfc <__divdf3+0xbc>
1c005e9c:	03400000 	andi	$r0,$r0,0x0
1c005ea0:	00156f1c 	or	$r28,$r24,$r27
1c005ea4:	58008380 	beq	$r28,$r0,128(0x80) # 1c005f24 <__divdf3+0x2e4>
1c005ea8:	29803067 	st.w	$r7,$r3,12(0xc)
1c005eac:	29802066 	st.w	$r6,$r3,8(0x8)
1c005eb0:	58035700 	beq	$r24,$r0,852(0x354) # 1c006204 <__divdf3+0x5c4>
1c005eb4:	00150304 	move	$r4,$r24
1c005eb8:	54104800 	bl	4168(0x1048) # 1c006f00 <__clzsi2>
1c005ebc:	28802066 	ld.w	$r6,$r3,8(0x8)
1c005ec0:	28803067 	ld.w	$r7,$r3,12(0xc)
1c005ec4:	02bfd48e 	addi.w	$r14,$r4,-11(0xff5)
1c005ec8:	0280741c 	addi.w	$r28,$r0,29(0x1d)
1c005ecc:	02bfe08d 	addi.w	$r13,$r4,-8(0xff8)
1c005ed0:	00113b9c 	sub.w	$r28,$r28,$r14
1c005ed4:	00173718 	sll.w	$r24,$r24,$r13
1c005ed8:	0017377a 	sll.w	$r26,$r27,$r13
1c005edc:	0017f36d 	srl.w	$r13,$r27,$r28
1c005ee0:	001561bc 	or	$r28,$r13,$r24
1c005ee4:	02b03419 	addi.w	$r25,$r0,-1011(0xc0d)
1c005ee8:	0015001b 	move	$r27,$r0
1c005eec:	0015001e 	move	$r30,$r0
1c005ef0:	00111339 	sub.w	$r25,$r25,$r4
1c005ef4:	53fdc3ff 	b	-576(0xffffdc0) # 1c005cb4 <__divdf3+0x74>
1c005ef8:	00156f1c 	or	$r28,$r24,$r27
1c005efc:	5c004f80 	bne	$r28,$r0,76(0x4c) # 1c005f48 <__divdf3+0x308>
1c005f00:	0015001a 	move	$r26,$r0
1c005f04:	0280201b 	addi.w	$r27,$r0,8(0x8)
1c005f08:	029ffc19 	addi.w	$r25,$r0,2047(0x7ff)
1c005f0c:	0280081e 	addi.w	$r30,$r0,2(0x2)
1c005f10:	53fda7ff 	b	-604(0xffffda4) # 1c005cb4 <__divdf3+0x74>
1c005f14:	03800f7b 	ori	$r27,$r27,0x3
1c005f18:	001500d1 	move	$r17,$r6
1c005f1c:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c005f20:	53fddfff 	b	-548(0xffffddc) # 1c005cfc <__divdf3+0xbc>
1c005f24:	0015001a 	move	$r26,$r0
1c005f28:	0280101b 	addi.w	$r27,$r0,4(0x4)
1c005f2c:	00150019 	move	$r25,$r0
1c005f30:	0280041e 	addi.w	$r30,$r0,1(0x1)
1c005f34:	53fd83ff 	b	-640(0xffffd80) # 1c005cb4 <__divdf3+0x74>
1c005f38:	0380077b 	ori	$r27,$r27,0x1
1c005f3c:	00150017 	move	$r23,$r0
1c005f40:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c005f44:	53fdbbff 	b	-584(0xffffdb8) # 1c005cfc <__divdf3+0xbc>
1c005f48:	0015037a 	move	$r26,$r27
1c005f4c:	0015031c 	move	$r28,$r24
1c005f50:	0280301b 	addi.w	$r27,$r0,12(0xc)
1c005f54:	029ffc19 	addi.w	$r25,$r0,2047(0x7ff)
1c005f58:	02800c1e 	addi.w	$r30,$r0,3(0x3)
1c005f5c:	53fd5bff 	b	-680(0xffffd58) # 1c005cb4 <__divdf3+0x74>
1c005f60:	14001fed 	lu12i.w	$r13,255(0xff)
1c005f64:	00150010 	move	$r16,$r0
1c005f68:	02bffc1a 	addi.w	$r26,$r0,-1(0xfff)
1c005f6c:	03bffdac 	ori	$r12,$r13,0xfff
1c005f70:	029ffc0f 	addi.w	$r15,$r0,2047(0x7ff)
1c005f74:	53fddfff 	b	-548(0xffffddc) # 1c005d50 <__divdf3+0x110>
1c005f78:	1400100d 	lu12i.w	$r13,128(0x80)
1c005f7c:	14001fee 	lu12i.w	$r14,255(0xff)
1c005f80:	0015378c 	or	$r12,$r28,$r13
1c005f84:	03bffdcd 	ori	$r13,$r14,0xfff
1c005f88:	001503b0 	move	$r16,$r29
1c005f8c:	0014b58c 	and	$r12,$r12,$r13
1c005f90:	029ffc0f 	addi.w	$r15,$r0,2047(0x7ff)
1c005f94:	53fdbfff 	b	-580(0xffffdbc) # 1c005d50 <__divdf3+0x110>
1c005f98:	68030afc 	bltu	$r23,$r28,776(0x308) # 1c0062a0 <__divdf3+0x660>
1c005f9c:	5802fefc 	beq	$r23,$r28,764(0x2fc) # 1c006298 <__divdf3+0x658>
1c005fa0:	02bfff39 	addi.w	$r25,$r25,-1(0xfff)
1c005fa4:	00150398 	move	$r24,$r28
1c005fa8:	00150012 	move	$r18,$r0
1c005fac:	0044e22c 	srli.w	$r12,$r17,0x18
1c005fb0:	0040a2f7 	slli.w	$r23,$r23,0x8
1c005fb4:	00155d97 	or	$r23,$r12,$r23
1c005fb8:	29802077 	st.w	$r23,$r3,8(0x8)
1c005fbc:	2a402064 	ld.hu	$r4,$r3,8(0x8)
1c005fc0:	0044c2f4 	srli.w	$r20,$r23,0x10
1c005fc4:	0044c34e 	srli.w	$r14,$r26,0x10
1c005fc8:	0021d313 	mod.wu	$r19,$r24,$r20
1c005fcc:	5c000a80 	bne	$r20,$r0,8(0x8) # 1c005fd4 <__divdf3+0x394>
1c005fd0:	002a0007 	break	0x7
1c005fd4:	0021530f 	div.wu	$r15,$r24,$r20
1c005fd8:	5c000a80 	bne	$r20,$r0,8(0x8) # 1c005fe0 <__divdf3+0x3a0>
1c005fdc:	002a0007 	break	0x7
1c005fe0:	0040c26c 	slli.w	$r12,$r19,0x10
1c005fe4:	001531ce 	or	$r14,$r14,$r12
1c005fe8:	001c3c8c 	mul.w	$r12,$r4,$r15
1c005fec:	0040a231 	slli.w	$r17,$r17,0x8
1c005ff0:	6c0021cc 	bgeu	$r14,$r12,32(0x20) # 1c006010 <__divdf3+0x3d0>
1c005ff4:	00105dce 	add.w	$r14,$r14,$r23
1c005ff8:	02bffded 	addi.w	$r13,$r15,-1(0xfff)
1c005ffc:	680395d7 	bltu	$r14,$r23,916(0x394) # 1c006390 <__divdf3+0x750>
1c006000:	6c0391cc 	bgeu	$r14,$r12,912(0x390) # 1c006390 <__divdf3+0x750>
1c006004:	02bff9ef 	addi.w	$r15,$r15,-2(0xffe)
1c006008:	00105dce 	add.w	$r14,$r14,$r23
1c00600c:	03400000 	andi	$r0,$r0,0x0
1c006010:	001131ce 	sub.w	$r14,$r14,$r12
1c006014:	002151d8 	div.wu	$r24,$r14,$r20
1c006018:	5c000a80 	bne	$r20,$r0,8(0x8) # 1c006020 <__divdf3+0x3e0>
1c00601c:	002a0007 	break	0x7
1c006020:	001c608d 	mul.w	$r13,$r4,$r24
1c006024:	2980207a 	st.w	$r26,$r3,8(0x8)
1c006028:	0021d1cc 	mod.wu	$r12,$r14,$r20
1c00602c:	5c000a80 	bne	$r20,$r0,8(0x8) # 1c006034 <__divdf3+0x3f4>
1c006030:	002a0007 	break	0x7
1c006034:	2a40207a 	ld.hu	$r26,$r3,8(0x8)
1c006038:	0040c18e 	slli.w	$r14,$r12,0x10
1c00603c:	00153b4e 	or	$r14,$r26,$r14
1c006040:	6c0021cd 	bgeu	$r14,$r13,32(0x20) # 1c006060 <__divdf3+0x420>
1c006044:	00105dce 	add.w	$r14,$r14,$r23
1c006048:	02bfff0c 	addi.w	$r12,$r24,-1(0xfff)
1c00604c:	68034dd7 	bltu	$r14,$r23,844(0x34c) # 1c006398 <__divdf3+0x758>
1c006050:	6c0349cd 	bgeu	$r14,$r13,840(0x348) # 1c006398 <__divdf3+0x758>
1c006054:	02bffb18 	addi.w	$r24,$r24,-2(0xffe)
1c006058:	00105dce 	add.w	$r14,$r14,$r23
1c00605c:	03400000 	andi	$r0,$r0,0x0
1c006060:	0040c1ef 	slli.w	$r15,$r15,0x10
1c006064:	140001f3 	lu12i.w	$r19,15(0xf)
1c006068:	001561fc 	or	$r28,$r15,$r24
1c00606c:	03bffe6f 	ori	$r15,$r19,0xfff
1c006070:	0014bf93 	and	$r19,$r28,$r15
1c006074:	0044c225 	srli.w	$r5,$r17,0x10
1c006078:	001135da 	sub.w	$r26,$r14,$r13
1c00607c:	001c4cac 	mul.w	$r12,$r5,$r19
1c006080:	0044c38d 	srli.w	$r13,$r28,0x10
1c006084:	0014be2f 	and	$r15,$r17,$r15
1c006088:	001c3e66 	mul.w	$r6,$r19,$r15
1c00608c:	001c3da7 	mul.w	$r7,$r13,$r15
1c006090:	0044c0ce 	srli.w	$r14,$r6,0x10
1c006094:	00101d8c 	add.w	$r12,$r12,$r7
1c006098:	001c15b3 	mul.w	$r19,$r13,$r5
1c00609c:	001031cc 	add.w	$r12,$r14,$r12
1c0060a0:	6c000d87 	bgeu	$r12,$r7,12(0xc) # 1c0060ac <__divdf3+0x46c>
1c0060a4:	1400020d 	lu12i.w	$r13,16(0x10)
1c0060a8:	00103673 	add.w	$r19,$r19,$r13
1c0060ac:	140001ee 	lu12i.w	$r14,15(0xf)
1c0060b0:	03bffdce 	ori	$r14,$r14,0xfff
1c0060b4:	0044c18d 	srli.w	$r13,$r12,0x10
1c0060b8:	0014b98c 	and	$r12,$r12,$r14
1c0060bc:	0014b8c6 	and	$r6,$r6,$r14
1c0060c0:	0040c18c 	slli.w	$r12,$r12,0x10
1c0060c4:	00104dad 	add.w	$r13,$r13,$r19
1c0060c8:	0010198c 	add.w	$r12,$r12,$r6
1c0060cc:	6801a74d 	bltu	$r26,$r13,420(0x1a4) # 1c006270 <__divdf3+0x630>
1c0060d0:	58019b4d 	beq	$r26,$r13,408(0x198) # 1c006268 <__divdf3+0x628>
1c0060d4:	0011324c 	sub.w	$r12,$r18,$r12
1c0060d8:	0011374e 	sub.w	$r14,$r26,$r13
1c0060dc:	0012b24d 	sltu	$r13,$r18,$r12
1c0060e0:	001135ce 	sub.w	$r14,$r14,$r13
1c0060e4:	028fff33 	addi.w	$r19,$r25,1023(0x3ff)
1c0060e8:	580212ee 	beq	$r23,$r14,528(0x210) # 1c0062f8 <__divdf3+0x6b8>
1c0060ec:	002151cd 	div.wu	$r13,$r14,$r20
1c0060f0:	5c000a80 	bne	$r20,$r0,8(0x8) # 1c0060f8 <__divdf3+0x4b8>
1c0060f4:	002a0007 	break	0x7
1c0060f8:	001c3486 	mul.w	$r6,$r4,$r13
1c0060fc:	0021d1d2 	mod.wu	$r18,$r14,$r20
1c006100:	5c000a80 	bne	$r20,$r0,8(0x8) # 1c006108 <__divdf3+0x4c8>
1c006104:	002a0007 	break	0x7
1c006108:	0044c18e 	srli.w	$r14,$r12,0x10
1c00610c:	0040c252 	slli.w	$r18,$r18,0x10
1c006110:	001549ce 	or	$r14,$r14,$r18
1c006114:	6c001dc6 	bgeu	$r14,$r6,28(0x1c) # 1c006130 <__divdf3+0x4f0>
1c006118:	00105dce 	add.w	$r14,$r14,$r23
1c00611c:	02bffdb2 	addi.w	$r18,$r13,-1(0xfff)
1c006120:	6802f9d7 	bltu	$r14,$r23,760(0x2f8) # 1c006418 <__divdf3+0x7d8>
1c006124:	6c02f5c6 	bgeu	$r14,$r6,756(0x2f4) # 1c006418 <__divdf3+0x7d8>
1c006128:	02bff9ad 	addi.w	$r13,$r13,-2(0xffe)
1c00612c:	00105dce 	add.w	$r14,$r14,$r23
1c006130:	001119ce 	sub.w	$r14,$r14,$r6
1c006134:	002151da 	div.wu	$r26,$r14,$r20
1c006138:	5c000a80 	bne	$r20,$r0,8(0x8) # 1c006140 <__divdf3+0x500>
1c00613c:	002a0007 	break	0x7
1c006140:	001c6884 	mul.w	$r4,$r4,$r26
1c006144:	2980206c 	st.w	$r12,$r3,8(0x8)
1c006148:	0021d1d2 	mod.wu	$r18,$r14,$r20
1c00614c:	5c000a80 	bne	$r20,$r0,8(0x8) # 1c006154 <__divdf3+0x514>
1c006150:	002a0007 	break	0x7
1c006154:	2a40206c 	ld.hu	$r12,$r3,8(0x8)
1c006158:	0040c24e 	slli.w	$r14,$r18,0x10
1c00615c:	0015398c 	or	$r12,$r12,$r14
1c006160:	6c002184 	bgeu	$r12,$r4,32(0x20) # 1c006180 <__divdf3+0x540>
1c006164:	00105d8c 	add.w	$r12,$r12,$r23
1c006168:	02bfff4e 	addi.w	$r14,$r26,-1(0xfff)
1c00616c:	6802a597 	bltu	$r12,$r23,676(0x2a4) # 1c006410 <__divdf3+0x7d0>
1c006170:	6c02a184 	bgeu	$r12,$r4,672(0x2a0) # 1c006410 <__divdf3+0x7d0>
1c006174:	02bffb5a 	addi.w	$r26,$r26,-2(0xffe)
1c006178:	00105d8c 	add.w	$r12,$r12,$r23
1c00617c:	03400000 	andi	$r0,$r0,0x0
1c006180:	0040c1ad 	slli.w	$r13,$r13,0x10
1c006184:	001569ba 	or	$r26,$r13,$r26
1c006188:	2980207a 	st.w	$r26,$r3,8(0x8)
1c00618c:	2a40206d 	ld.hu	$r13,$r3,8(0x8)
1c006190:	0044c34e 	srli.w	$r14,$r26,0x10
1c006194:	001c3dd2 	mul.w	$r18,$r14,$r15
1c006198:	0011118c 	sub.w	$r12,$r12,$r4
1c00619c:	001c38ae 	mul.w	$r14,$r5,$r14
1c0061a0:	001c3daf 	mul.w	$r15,$r13,$r15
1c0061a4:	001c34a5 	mul.w	$r5,$r5,$r13
1c0061a8:	0044c1ed 	srli.w	$r13,$r15,0x10
1c0061ac:	001048a5 	add.w	$r5,$r5,$r18
1c0061b0:	001015ad 	add.w	$r13,$r13,$r5
1c0061b4:	6c000db2 	bgeu	$r13,$r18,12(0xc) # 1c0061c0 <__divdf3+0x580>
1c0061b8:	14000212 	lu12i.w	$r18,16(0x10)
1c0061bc:	001049ce 	add.w	$r14,$r14,$r18
1c0061c0:	140001f4 	lu12i.w	$r20,15(0xf)
1c0061c4:	03bffe94 	ori	$r20,$r20,0xfff
1c0061c8:	0044c1b2 	srli.w	$r18,$r13,0x10
1c0061cc:	0014d1ad 	and	$r13,$r13,$r20
1c0061d0:	0014d1ef 	and	$r15,$r15,$r20
1c0061d4:	0040c1ad 	slli.w	$r13,$r13,0x10
1c0061d8:	00103a4e 	add.w	$r14,$r18,$r14
1c0061dc:	00103dad 	add.w	$r13,$r13,$r15
1c0061e0:	6c00d98e 	bgeu	$r12,$r14,216(0xd8) # 1c0062b8 <__divdf3+0x678>
1c0061e4:	001032ec 	add.w	$r12,$r23,$r12
1c0061e8:	02bfff4f 	addi.w	$r15,$r26,-1(0xfff)
1c0061ec:	68025d97 	bltu	$r12,$r23,604(0x25c) # 1c006448 <__divdf3+0x808>
1c0061f0:	6802318e 	bltu	$r12,$r14,560(0x230) # 1c006420 <__divdf3+0x7e0>
1c0061f4:	58027d8e 	beq	$r12,$r14,636(0x27c) # 1c006470 <__divdf3+0x830>
1c0061f8:	001501fa 	move	$r26,$r15
1c0061fc:	0380075a 	ori	$r26,$r26,0x1
1c006200:	53fbd3ff 	b	-1072(0xffffbd0) # 1c005dd0 <__divdf3+0x190>
1c006204:	00150364 	move	$r4,$r27
1c006208:	540cf800 	bl	3320(0xcf8) # 1c006f00 <__clzsi2>
1c00620c:	02bfe08d 	addi.w	$r13,$r4,-8(0xff8)
1c006210:	0280548e 	addi.w	$r14,$r4,21(0x15)
1c006214:	0280700f 	addi.w	$r15,$r0,28(0x1c)
1c006218:	0015001a 	move	$r26,$r0
1c00621c:	02808084 	addi.w	$r4,$r4,32(0x20)
1c006220:	0017377c 	sll.w	$r28,$r27,$r13
1c006224:	28802066 	ld.w	$r6,$r3,8(0x8)
1c006228:	28803067 	ld.w	$r7,$r3,12(0xc)
1c00622c:	63fcb9ee 	blt	$r15,$r14,-840(0x3fcb8) # 1c005ee4 <__divdf3+0x2a4>
1c006230:	53fc9bff 	b	-872(0xffffc98) # 1c005ec8 <__divdf3+0x288>
1c006234:	001500c4 	move	$r4,$r6
1c006238:	29802066 	st.w	$r6,$r3,8(0x8)
1c00623c:	540cc400 	bl	3268(0xcc4) # 1c006f00 <__clzsi2>
1c006240:	0280548d 	addi.w	$r13,$r4,21(0x15)
1c006244:	0280700c 	addi.w	$r12,$r0,28(0x1c)
1c006248:	00150087 	move	$r7,$r4
1c00624c:	28802066 	ld.w	$r6,$r3,8(0x8)
1c006250:	02808084 	addi.w	$r4,$r4,32(0x20)
1c006254:	67fc1d8d 	bge	$r12,$r13,-996(0x3fc1c) # 1c005e70 <__divdf3+0x230>
1c006258:	02bfe0e7 	addi.w	$r7,$r7,-8(0xff8)
1c00625c:	00150011 	move	$r17,$r0
1c006260:	00171cd7 	sll.w	$r23,$r6,$r7
1c006264:	53fc2bff 	b	-984(0xffffc28) # 1c005e8c <__divdf3+0x24c>
1c006268:	6ffe6e4c 	bgeu	$r18,$r12,-404(0x3fe6c) # 1c0060d4 <__divdf3+0x494>
1c00626c:	03400000 	andi	$r0,$r0,0x0
1c006270:	00104652 	add.w	$r18,$r18,$r17
1c006274:	0012c64e 	sltu	$r14,$r18,$r17
1c006278:	00105dce 	add.w	$r14,$r14,$r23
1c00627c:	00103b5a 	add.w	$r26,$r26,$r14
1c006280:	02bfff93 	addi.w	$r19,$r28,-1(0xfff)
1c006284:	6c0042fa 	bgeu	$r23,$r26,64(0x40) # 1c0062c4 <__divdf3+0x684>
1c006288:	68016f4d 	bltu	$r26,$r13,364(0x16c) # 1c0063f4 <__divdf3+0x7b4>
1c00628c:	580165ba 	beq	$r13,$r26,356(0x164) # 1c0063f0 <__divdf3+0x7b0>
1c006290:	0015027c 	move	$r28,$r19
1c006294:	53fe43ff 	b	-448(0xffffe40) # 1c0060d4 <__divdf3+0x494>
1c006298:	6bfd0b51 	bltu	$r26,$r17,-760(0x3fd08) # 1c005fa0 <__divdf3+0x360>
1c00629c:	03400000 	andi	$r0,$r0,0x0
1c0062a0:	0040ff8f 	slli.w	$r15,$r28,0x1f
1c0062a4:	0044874d 	srli.w	$r13,$r26,0x1
1c0062a8:	0040ff52 	slli.w	$r18,$r26,0x1f
1c0062ac:	00448798 	srli.w	$r24,$r28,0x1
1c0062b0:	001535fa 	or	$r26,$r15,$r13
1c0062b4:	53fcfbff 	b	-776(0xffffcf8) # 1c005fac <__divdf3+0x36c>
1c0062b8:	5fff458e 	bne	$r12,$r14,-188(0x3ff44) # 1c0061fc <__divdf3+0x5bc>
1c0062bc:	5bfb15a0 	beq	$r13,$r0,-1260(0x3fb14) # 1c005dd0 <__divdf3+0x190>
1c0062c0:	53ff27ff 	b	-220(0xfffff24) # 1c0061e4 <__divdf3+0x5a4>
1c0062c4:	5fffcefa 	bne	$r23,$r26,-52(0x3ffcc) # 1c006290 <__divdf3+0x650>
1c0062c8:	6fffc251 	bgeu	$r18,$r17,-64(0x3ffc0) # 1c006288 <__divdf3+0x648>
1c0062cc:	0015027c 	move	$r28,$r19
1c0062d0:	53fe07ff 	b	-508(0xffffe04) # 1c0060d4 <__divdf3+0x494>
1c0062d4:	03403f4c 	andi	$r12,$r26,0xf
1c0062d8:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c0062dc:	5bfb018d 	beq	$r12,$r13,-1280(0x3fb00) # 1c005ddc <__divdf3+0x19c>
1c0062e0:	027ff34c 	sltui	$r12,$r26,-4(0xffc)
1c0062e4:	0280134d 	addi.w	$r13,$r26,4(0x4)
1c0062e8:	03c0058c 	xori	$r12,$r12,0x1
1c0062ec:	00448dae 	srli.w	$r14,$r13,0x3
1c0062f0:	0010339c 	add.w	$r28,$r28,$r12
1c0062f4:	53faefff 	b	-1300(0xffffaec) # 1c005de0 <__divdf3+0x1a0>
1c0062f8:	0015000e 	move	$r14,$r0
1c0062fc:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006300:	63fff013 	blt	$r0,$r19,-16(0x3fff0) # 1c0062f0 <__divdf3+0x6b0>
1c006304:	02bffc1a 	addi.w	$r26,$r0,-1(0xfff)
1c006308:	5ffb2660 	bne	$r19,$r0,-1244(0x3fb24) # 1c005e2c <__divdf3+0x1ec>
1c00630c:	02b00419 	addi.w	$r25,$r0,-1023(0xc01)
1c006310:	02bffc1a 	addi.w	$r26,$r0,-1(0xfff)
1c006314:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006318:	02907b24 	addi.w	$r4,$r25,1054(0x41e)
1c00631c:	0017b351 	srl.w	$r17,$r26,$r12
1c006320:	00171398 	sll.w	$r24,$r28,$r4
1c006324:	0017135a 	sll.w	$r26,$r26,$r4
1c006328:	00154711 	or	$r17,$r24,$r17
1c00632c:	0012e81a 	sltu	$r26,$r0,$r26
1c006330:	00156a31 	or	$r17,$r17,$r26
1c006334:	0017b38e 	srl.w	$r14,$r28,$r12
1c006338:	03401e2c 	andi	$r12,$r17,0x7
1c00633c:	58002180 	beq	$r12,$r0,32(0x20) # 1c00635c <__divdf3+0x71c>
1c006340:	03403e2c 	andi	$r12,$r17,0xf
1c006344:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c006348:	5800158d 	beq	$r12,$r13,20(0x14) # 1c00635c <__divdf3+0x71c>
1c00634c:	0280122c 	addi.w	$r12,$r17,4(0x4)
1c006350:	0012c58d 	sltu	$r13,$r12,$r17
1c006354:	001035ce 	add.w	$r14,$r14,$r13
1c006358:	00150191 	move	$r17,$r12
1c00635c:	1401000d 	lu12i.w	$r13,2048(0x800)
1c006360:	0014b5cd 	and	$r13,$r14,$r13
1c006364:	0280040f 	addi.w	$r15,$r0,1(0x1)
1c006368:	0015000c 	move	$r12,$r0
1c00636c:	0015001a 	move	$r26,$r0
1c006370:	5ff9e1a0 	bne	$r13,$r0,-1568(0x3f9e0) # 1c005d50 <__divdf3+0x110>
1c006374:	0040a5cd 	slli.w	$r13,$r14,0x9
1c006378:	0044b1ac 	srli.w	$r12,$r13,0xc
1c00637c:	0040f5ce 	slli.w	$r14,$r14,0x1d
1c006380:	00448e3a 	srli.w	$r26,$r17,0x3
1c006384:	0015000f 	move	$r15,$r0
1c006388:	00153b5a 	or	$r26,$r26,$r14
1c00638c:	53f9c7ff 	b	-1596(0xffff9c4) # 1c005d50 <__divdf3+0x110>
1c006390:	001501af 	move	$r15,$r13
1c006394:	53fc7fff 	b	-900(0xffffc7c) # 1c006010 <__divdf3+0x3d0>
1c006398:	00150198 	move	$r24,$r12
1c00639c:	53fcc7ff 	b	-828(0xffffcc4) # 1c006060 <__divdf3+0x420>
1c0063a0:	02807c0d 	addi.w	$r13,$r0,31(0x1f)
1c0063a4:	67ff75ac 	bge	$r13,$r12,-140(0x3ff74) # 1c006318 <__divdf3+0x6d8>
1c0063a8:	02bf8411 	addi.w	$r17,$r0,-31(0xfe1)
1c0063ac:	00114e31 	sub.w	$r17,$r17,$r19
1c0063b0:	0280800d 	addi.w	$r13,$r0,32(0x20)
1c0063b4:	0017c791 	srl.w	$r17,$r28,$r17
1c0063b8:	5800118d 	beq	$r12,$r13,16(0x10) # 1c0063c8 <__divdf3+0x788>
1c0063bc:	0290fb2d 	addi.w	$r13,$r25,1086(0x43e)
1c0063c0:	0017378d 	sll.w	$r13,$r28,$r13
1c0063c4:	0015375a 	or	$r26,$r26,$r13
1c0063c8:	0012e81a 	sltu	$r26,$r0,$r26
1c0063cc:	00154751 	or	$r17,$r26,$r17
1c0063d0:	03401e2e 	andi	$r14,$r17,0x7
1c0063d4:	0015000c 	move	$r12,$r0
1c0063d8:	5bffa9c0 	beq	$r14,$r0,-88(0x3ffa8) # 1c006380 <__divdf3+0x740>
1c0063dc:	03403e2c 	andi	$r12,$r17,0xf
1c0063e0:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c0063e4:	0015000e 	move	$r14,$r0
1c0063e8:	5fff658d 	bne	$r12,$r13,-156(0x3ff64) # 1c00634c <__divdf3+0x70c>
1c0063ec:	53ff8bff 	b	-120(0xfffff88) # 1c006374 <__divdf3+0x734>
1c0063f0:	6ffea24c 	bgeu	$r18,$r12,-352(0x3fea0) # 1c006290 <__divdf3+0x650>
1c0063f4:	00104652 	add.w	$r18,$r18,$r17
1c0063f8:	0012c64e 	sltu	$r14,$r18,$r17
1c0063fc:	00105dce 	add.w	$r14,$r14,$r23
1c006400:	02bffb9c 	addi.w	$r28,$r28,-2(0xffe)
1c006404:	00103b5a 	add.w	$r26,$r26,$r14
1c006408:	53fccfff 	b	-820(0xffffccc) # 1c0060d4 <__divdf3+0x494>
1c00640c:	03400000 	andi	$r0,$r0,0x0
1c006410:	001501da 	move	$r26,$r14
1c006414:	53fd6fff 	b	-660(0xffffd6c) # 1c006180 <__divdf3+0x540>
1c006418:	0015024d 	move	$r13,$r18
1c00641c:	53fd17ff 	b	-748(0xffffd14) # 1c006130 <__divdf3+0x4f0>
1c006420:	00408632 	slli.w	$r18,$r17,0x1
1c006424:	0012c64f 	sltu	$r15,$r18,$r17
1c006428:	00105df7 	add.w	$r23,$r15,$r23
1c00642c:	02bffb5a 	addi.w	$r26,$r26,-2(0xffe)
1c006430:	00150251 	move	$r17,$r18
1c006434:	00105d8c 	add.w	$r12,$r12,$r23
1c006438:	5ffdc58e 	bne	$r12,$r14,-572(0x3fdc4) # 1c0061fc <__divdf3+0x5bc>
1c00643c:	5bf9962d 	beq	$r17,$r13,-1644(0x3f994) # 1c005dd0 <__divdf3+0x190>
1c006440:	0380075a 	ori	$r26,$r26,0x1
1c006444:	53f98fff 	b	-1652(0xffff98c) # 1c005dd0 <__divdf3+0x190>
1c006448:	001501fa 	move	$r26,$r15
1c00644c:	53ffefff 	b	-20(0xfffffec) # 1c006438 <__divdf3+0x7f8>
1c006450:	1400100e 	lu12i.w	$r14,128(0x80)
1c006454:	14001fed 	lu12i.w	$r13,255(0xff)
1c006458:	00153b8c 	or	$r12,$r28,$r14
1c00645c:	03bffdad 	ori	$r13,$r13,0xfff
1c006460:	001503b0 	move	$r16,$r29
1c006464:	0014b58c 	and	$r12,$r12,$r13
1c006468:	029ffc0f 	addi.w	$r15,$r0,2047(0x7ff)
1c00646c:	53f8e7ff 	b	-1820(0xffff8e4) # 1c005d50 <__divdf3+0x110>
1c006470:	6bffb22d 	bltu	$r17,$r13,-80(0x3ffb0) # 1c006420 <__divdf3+0x7e0>
1c006474:	001501fa 	move	$r26,$r15
1c006478:	53ffc7ff 	b	-60(0xfffffc4) # 1c00643c <__divdf3+0x7fc>
1c00647c:	03400000 	andi	$r0,$r0,0x0

1c006480 <__muldf3>:
1c006480:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c006484:	2980e077 	st.w	$r23,$r3,56(0x38)
1c006488:	0044d0ad 	srli.w	$r13,$r5,0x14
1c00648c:	14001ff7 	lu12i.w	$r23,255(0xff)
1c006490:	2980d078 	st.w	$r24,$r3,52(0x34)
1c006494:	2980807d 	st.w	$r29,$r3,32(0x20)
1c006498:	03bffef7 	ori	$r23,$r23,0xfff
1c00649c:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c0064a0:	2980c079 	st.w	$r25,$r3,48(0x30)
1c0064a4:	2980b07a 	st.w	$r26,$r3,44(0x2c)
1c0064a8:	2980a07b 	st.w	$r27,$r3,40(0x28)
1c0064ac:	2980907c 	st.w	$r28,$r3,36(0x24)
1c0064b0:	2980707e 	st.w	$r30,$r3,28(0x1c)
1c0064b4:	035ffdad 	andi	$r13,$r13,0x7ff
1c0064b8:	00150098 	move	$r24,$r4
1c0064bc:	0044fcbd 	srli.w	$r29,$r5,0x1f
1c0064c0:	001496f7 	and	$r23,$r23,$r5
1c0064c4:	580145a0 	beq	$r13,$r0,324(0x144) # 1c006608 <__muldf3+0x188>
1c0064c8:	029ffc0c 	addi.w	$r12,$r0,2047(0x7ff)
1c0064cc:	580205ac 	beq	$r13,$r12,516(0x204) # 1c0066d0 <__muldf3+0x250>
1c0064d0:	00408ee4 	slli.w	$r4,$r23,0x3
1c0064d4:	0044f717 	srli.w	$r23,$r24,0x1d
1c0064d8:	14010005 	lu12i.w	$r5,2048(0x800)
1c0064dc:	001512f7 	or	$r23,$r23,$r4
1c0064e0:	00408f1a 	slli.w	$r26,$r24,0x3
1c0064e4:	02b005bb 	addi.w	$r27,$r13,-1023(0xc01)
1c0064e8:	00150019 	move	$r25,$r0
1c0064ec:	0015001c 	move	$r28,$r0
1c0064f0:	001516f7 	or	$r23,$r23,$r5
1c0064f4:	14001ff8 	lu12i.w	$r24,255(0xff)
1c0064f8:	0044d0ed 	srli.w	$r13,$r7,0x14
1c0064fc:	03bfff18 	ori	$r24,$r24,0xfff
1c006500:	035ffdad 	andi	$r13,$r13,0x7ff
1c006504:	0044fcfe 	srli.w	$r30,$r7,0x1f
1c006508:	00149f18 	and	$r24,$r24,$r7
1c00650c:	580175a0 	beq	$r13,$r0,372(0x174) # 1c006680 <__muldf3+0x200>
1c006510:	029ffc0c 	addi.w	$r12,$r0,2047(0x7ff)
1c006514:	580055ac 	beq	$r13,$r12,84(0x54) # 1c006568 <__muldf3+0xe8>
1c006518:	00408f04 	slli.w	$r4,$r24,0x3
1c00651c:	0044f4d8 	srli.w	$r24,$r6,0x1d
1c006520:	14010007 	lu12i.w	$r7,2048(0x800)
1c006524:	02b005ad 	addi.w	$r13,$r13,-1023(0xc01)
1c006528:	00151318 	or	$r24,$r24,$r4
1c00652c:	00408cd0 	slli.w	$r16,$r6,0x3
1c006530:	0010377b 	add.w	$r27,$r27,$r13
1c006534:	00150012 	move	$r18,$r0
1c006538:	00151f18 	or	$r24,$r24,$r7
1c00653c:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c006540:	0015fbaf 	xor	$r15,$r29,$r30
1c006544:	02800771 	addi.w	$r17,$r27,1(0x1)
1c006548:	68024199 	bltu	$r12,$r25,576(0x240) # 1c006788 <__muldf3+0x308>
1c00654c:	1c00002e 	pcaddu12i	$r14,1(0x1)
1c006550:	029d71ce 	addi.w	$r14,$r14,1884(0x75c)
1c006554:	00408b39 	slli.w	$r25,$r25,0x2
1c006558:	001065d9 	add.w	$r25,$r14,$r25
1c00655c:	2880032c 	ld.w	$r12,$r25,0
1c006560:	001031ce 	add.w	$r14,$r14,$r12
1c006564:	4c0001c0 	jirl	$r0,$r14,0
1c006568:	00151b10 	or	$r16,$r24,$r6
1c00656c:	029fff7b 	addi.w	$r27,$r27,2047(0x7ff)
1c006570:	5c01ca00 	bne	$r16,$r0,456(0x1c8) # 1c006738 <__muldf3+0x2b8>
1c006574:	03800b39 	ori	$r25,$r25,0x2
1c006578:	00150018 	move	$r24,$r0
1c00657c:	02800812 	addi.w	$r18,$r0,2(0x2)
1c006580:	53ffbfff 	b	-68(0xfffffbc) # 1c00653c <__muldf3+0xbc>
1c006584:	001503cf 	move	$r15,$r30
1c006588:	00150317 	move	$r23,$r24
1c00658c:	0015021a 	move	$r26,$r16
1c006590:	0015025c 	move	$r28,$r18
1c006594:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c006598:	58015b8c 	beq	$r28,$r12,344(0x158) # 1c0066f0 <__muldf3+0x270>
1c00659c:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c0065a0:	58056b8c 	beq	$r28,$r12,1384(0x568) # 1c006b08 <__muldf3+0x688>
1c0065a4:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0065a8:	5c03b78c 	bne	$r28,$r12,948(0x3b4) # 1c00695c <__muldf3+0x4dc>
1c0065ac:	0015000d 	move	$r13,$r0
1c0065b0:	00150017 	move	$r23,$r0
1c0065b4:	0015001a 	move	$r26,$r0
1c0065b8:	14001fe5 	lu12i.w	$r5,255(0xff)
1c0065bc:	03bffca5 	ori	$r5,$r5,0xfff
1c0065c0:	001496f7 	and	$r23,$r23,$r5
1c0065c4:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c0065c8:	0040d1ad 	slli.w	$r13,$r13,0x14
1c0065cc:	0040fdef 	slli.w	$r15,$r15,0x1f
1c0065d0:	001536f7 	or	$r23,$r23,$r13
1c0065d4:	00153ef7 	or	$r23,$r23,$r15
1c0065d8:	00150344 	move	$r4,$r26
1c0065dc:	001502e5 	move	$r5,$r23
1c0065e0:	2880e077 	ld.w	$r23,$r3,56(0x38)
1c0065e4:	2880d078 	ld.w	$r24,$r3,52(0x34)
1c0065e8:	2880c079 	ld.w	$r25,$r3,48(0x30)
1c0065ec:	2880b07a 	ld.w	$r26,$r3,44(0x2c)
1c0065f0:	2880a07b 	ld.w	$r27,$r3,40(0x28)
1c0065f4:	2880907c 	ld.w	$r28,$r3,36(0x24)
1c0065f8:	2880807d 	ld.w	$r29,$r3,32(0x20)
1c0065fc:	2880707e 	ld.w	$r30,$r3,28(0x1c)
1c006600:	02810063 	addi.w	$r3,$r3,64(0x40)
1c006604:	4c000020 	jirl	$r0,$r1,0
1c006608:	001512fa 	or	$r26,$r23,$r4
1c00660c:	58011b40 	beq	$r26,$r0,280(0x118) # 1c006724 <__muldf3+0x2a4>
1c006610:	29803067 	st.w	$r7,$r3,12(0xc)
1c006614:	29802066 	st.w	$r6,$r3,8(0x8)
1c006618:	5803e2e0 	beq	$r23,$r0,992(0x3e0) # 1c0069f8 <__muldf3+0x578>
1c00661c:	001502e4 	move	$r4,$r23
1c006620:	5408e000 	bl	2272(0x8e0) # 1c006f00 <__clzsi2>
1c006624:	28802066 	ld.w	$r6,$r3,8(0x8)
1c006628:	28803067 	ld.w	$r7,$r3,12(0xc)
1c00662c:	0015008d 	move	$r13,$r4
1c006630:	02bfd48f 	addi.w	$r15,$r4,-11(0xff5)
1c006634:	0280740e 	addi.w	$r14,$r0,29(0x1d)
1c006638:	02bfe1ac 	addi.w	$r12,$r13,-8(0xff8)
1c00663c:	00113dce 	sub.w	$r14,$r14,$r15
1c006640:	001732f7 	sll.w	$r23,$r23,$r12
1c006644:	0017331a 	sll.w	$r26,$r24,$r12
1c006648:	0017bb18 	srl.w	$r24,$r24,$r14
1c00664c:	00155f17 	or	$r23,$r24,$r23
1c006650:	02b0341b 	addi.w	$r27,$r0,-1011(0xc0d)
1c006654:	0011377b 	sub.w	$r27,$r27,$r13
1c006658:	14001ff8 	lu12i.w	$r24,255(0xff)
1c00665c:	0044d0ed 	srli.w	$r13,$r7,0x14
1c006660:	03bfff18 	ori	$r24,$r24,0xfff
1c006664:	035ffdad 	andi	$r13,$r13,0x7ff
1c006668:	00150019 	move	$r25,$r0
1c00666c:	0015001c 	move	$r28,$r0
1c006670:	0044fcfe 	srli.w	$r30,$r7,0x1f
1c006674:	00149f18 	and	$r24,$r24,$r7
1c006678:	5ffe99a0 	bne	$r13,$r0,-360(0x3fe98) # 1c006510 <__muldf3+0x90>
1c00667c:	03400000 	andi	$r0,$r0,0x0
1c006680:	00151b10 	or	$r16,$r24,$r6
1c006684:	58007e00 	beq	$r16,$r0,124(0x7c) # 1c006700 <__muldf3+0x280>
1c006688:	58034300 	beq	$r24,$r0,832(0x340) # 1c0069c8 <__muldf3+0x548>
1c00668c:	00150304 	move	$r4,$r24
1c006690:	29802066 	st.w	$r6,$r3,8(0x8)
1c006694:	54086c00 	bl	2156(0x86c) # 1c006f00 <__clzsi2>
1c006698:	28802066 	ld.w	$r6,$r3,8(0x8)
1c00669c:	0015008d 	move	$r13,$r4
1c0066a0:	02bfd48e 	addi.w	$r14,$r4,-11(0xff5)
1c0066a4:	0280740c 	addi.w	$r12,$r0,29(0x1d)
1c0066a8:	02bfe1b0 	addi.w	$r16,$r13,-8(0xff8)
1c0066ac:	0011398c 	sub.w	$r12,$r12,$r14
1c0066b0:	00174318 	sll.w	$r24,$r24,$r16
1c0066b4:	001740d0 	sll.w	$r16,$r6,$r16
1c0066b8:	0017b0c6 	srl.w	$r6,$r6,$r12
1c0066bc:	001560d8 	or	$r24,$r6,$r24
1c0066c0:	0011376d 	sub.w	$r13,$r27,$r13
1c0066c4:	00150012 	move	$r18,$r0
1c0066c8:	02b035bb 	addi.w	$r27,$r13,-1011(0xc0d)
1c0066cc:	53fe73ff 	b	-400(0xffffe70) # 1c00653c <__muldf3+0xbc>
1c0066d0:	001512fa 	or	$r26,$r23,$r4
1c0066d4:	5c003f40 	bne	$r26,$r0,60(0x3c) # 1c006710 <__muldf3+0x290>
1c0066d8:	00150017 	move	$r23,$r0
1c0066dc:	02802019 	addi.w	$r25,$r0,8(0x8)
1c0066e0:	029ffc1b 	addi.w	$r27,$r0,2047(0x7ff)
1c0066e4:	0280081c 	addi.w	$r28,$r0,2(0x2)
1c0066e8:	53fe0fff 	b	-500(0xffffe0c) # 1c0064f4 <__muldf3+0x74>
1c0066ec:	03400000 	andi	$r0,$r0,0x0
1c0066f0:	029ffc0d 	addi.w	$r13,$r0,2047(0x7ff)
1c0066f4:	00150017 	move	$r23,$r0
1c0066f8:	0015001a 	move	$r26,$r0
1c0066fc:	53febfff 	b	-324(0xffffebc) # 1c0065b8 <__muldf3+0x138>
1c006700:	03800739 	ori	$r25,$r25,0x1
1c006704:	00150018 	move	$r24,$r0
1c006708:	02800412 	addi.w	$r18,$r0,1(0x1)
1c00670c:	53fe33ff 	b	-464(0xffffe30) # 1c00653c <__muldf3+0xbc>
1c006710:	0015009a 	move	$r26,$r4
1c006714:	02803019 	addi.w	$r25,$r0,12(0xc)
1c006718:	029ffc1b 	addi.w	$r27,$r0,2047(0x7ff)
1c00671c:	02800c1c 	addi.w	$r28,$r0,3(0x3)
1c006720:	53fdd7ff 	b	-556(0xffffdd4) # 1c0064f4 <__muldf3+0x74>
1c006724:	00150017 	move	$r23,$r0
1c006728:	02801019 	addi.w	$r25,$r0,4(0x4)
1c00672c:	0015001b 	move	$r27,$r0
1c006730:	0280041c 	addi.w	$r28,$r0,1(0x1)
1c006734:	53fdc3ff 	b	-576(0xffffdc0) # 1c0064f4 <__muldf3+0x74>
1c006738:	03800f39 	ori	$r25,$r25,0x3
1c00673c:	001500d0 	move	$r16,$r6
1c006740:	02800c12 	addi.w	$r18,$r0,3(0x3)
1c006744:	53fdfbff 	b	-520(0xffffdf8) # 1c00653c <__muldf3+0xbc>
1c006748:	001503af 	move	$r15,$r29
1c00674c:	53fe4bff 	b	-440(0xffffe48) # 1c006594 <__muldf3+0x114>
1c006750:	14001ff7 	lu12i.w	$r23,255(0xff)
1c006754:	0015000f 	move	$r15,$r0
1c006758:	02bffc1a 	addi.w	$r26,$r0,-1(0xfff)
1c00675c:	03bffef7 	ori	$r23,$r23,0xfff
1c006760:	029ffc0d 	addi.w	$r13,$r0,2047(0x7ff)
1c006764:	53fe57ff 	b	-428(0xffffe54) # 1c0065b8 <__muldf3+0x138>
1c006768:	14001005 	lu12i.w	$r5,128(0x80)
1c00676c:	14001fec 	lu12i.w	$r12,255(0xff)
1c006770:	001516f7 	or	$r23,$r23,$r5
1c006774:	03bffd8c 	ori	$r12,$r12,0xfff
1c006778:	001503af 	move	$r15,$r29
1c00677c:	0014b2f7 	and	$r23,$r23,$r12
1c006780:	029ffc0d 	addi.w	$r13,$r0,2047(0x7ff)
1c006784:	53fe37ff 	b	-460(0xffffe34) # 1c0065b8 <__muldf3+0x138>
1c006788:	140001ed 	lu12i.w	$r13,15(0xf)
1c00678c:	03bffdad 	ori	$r13,$r13,0xfff
1c006790:	0044c209 	srli.w	$r9,$r16,0x10
1c006794:	0044c348 	srli.w	$r8,$r26,0x10
1c006798:	0014b610 	and	$r16,$r16,$r13
1c00679c:	001c2514 	mul.w	$r20,$r8,$r9
1c0067a0:	0014b74c 	and	$r12,$r26,$r13
1c0067a4:	001c4193 	mul.w	$r19,$r12,$r16
1c0067a8:	001c4112 	mul.w	$r18,$r8,$r16
1c0067ac:	0044c26e 	srli.w	$r14,$r19,0x10
1c0067b0:	001c312d 	mul.w	$r13,$r9,$r12
1c0067b4:	001049ad 	add.w	$r13,$r13,$r18
1c0067b8:	001035ce 	add.w	$r14,$r14,$r13
1c0067bc:	6c000dd2 	bgeu	$r14,$r18,12(0xc) # 1c0067c8 <__muldf3+0x348>
1c0067c0:	1400020d 	lu12i.w	$r13,16(0x10)
1c0067c4:	00103694 	add.w	$r20,$r20,$r13
1c0067c8:	140001ed 	lu12i.w	$r13,15(0xf)
1c0067cc:	03bffdad 	ori	$r13,$r13,0xfff
1c0067d0:	0044c305 	srli.w	$r5,$r24,0x10
1c0067d4:	0014b718 	and	$r24,$r24,$r13
1c0067d8:	001c3306 	mul.w	$r6,$r24,$r12
1c0067dc:	0014b673 	and	$r19,$r19,$r13
1c0067e0:	0044c1da 	srli.w	$r26,$r14,0x10
1c0067e4:	0014b5ce 	and	$r14,$r14,$r13
1c0067e8:	0040c1ce 	slli.w	$r14,$r14,0x10
1c0067ec:	00104dd3 	add.w	$r19,$r14,$r19
1c0067f0:	001c30ac 	mul.w	$r12,$r5,$r12
1c0067f4:	0044c0cd 	srli.w	$r13,$r6,0x10
1c0067f8:	001c6112 	mul.w	$r18,$r8,$r24
1c0067fc:	0010498c 	add.w	$r12,$r12,$r18
1c006800:	001c150e 	mul.w	$r14,$r8,$r5
1c006804:	001031ad 	add.w	$r13,$r13,$r12
1c006808:	6c000db2 	bgeu	$r13,$r18,12(0xc) # 1c006814 <__muldf3+0x394>
1c00680c:	1400020c 	lu12i.w	$r12,16(0x10)
1c006810:	001031ce 	add.w	$r14,$r14,$r12
1c006814:	0044c1ac 	srli.w	$r12,$r13,0x10
1c006818:	00103988 	add.w	$r8,$r12,$r14
1c00681c:	140001ee 	lu12i.w	$r14,15(0xf)
1c006820:	03bffdce 	ori	$r14,$r14,0xfff
1c006824:	0014b9ad 	and	$r13,$r13,$r14
1c006828:	0014b8c6 	and	$r6,$r6,$r14
1c00682c:	0040c1ad 	slli.w	$r13,$r13,0x10
1c006830:	0014baee 	and	$r14,$r23,$r14
1c006834:	0044c2f7 	srli.w	$r23,$r23,0x10
1c006838:	001019a6 	add.w	$r6,$r13,$r6
1c00683c:	00101b5a 	add.w	$r26,$r26,$r6
1c006840:	001c41cd 	mul.w	$r13,$r14,$r16
1c006844:	001c392c 	mul.w	$r12,$r9,$r14
1c006848:	001c42f0 	mul.w	$r16,$r23,$r16
1c00684c:	001c5d24 	mul.w	$r4,$r9,$r23
1c006850:	0010418c 	add.w	$r12,$r12,$r16
1c006854:	0044c1a9 	srli.w	$r9,$r13,0x10
1c006858:	00103129 	add.w	$r9,$r9,$r12
1c00685c:	6c000d30 	bgeu	$r9,$r16,12(0xc) # 1c006868 <__muldf3+0x3e8>
1c006860:	1400020c 	lu12i.w	$r12,16(0x10)
1c006864:	00103084 	add.w	$r4,$r4,$r12
1c006868:	140001f0 	lu12i.w	$r16,15(0xf)
1c00686c:	03bffe10 	ori	$r16,$r16,0xfff
1c006870:	0014c1ac 	and	$r12,$r13,$r16
1c006874:	0014c12d 	and	$r13,$r9,$r16
1c006878:	0040c1ad 	slli.w	$r13,$r13,0x10
1c00687c:	0044c129 	srli.w	$r9,$r9,0x10
1c006880:	00101129 	add.w	$r9,$r9,$r4
1c006884:	001031ad 	add.w	$r13,$r13,$r12
1c006888:	001c3b0a 	mul.w	$r10,$r24,$r14
1c00688c:	001c38b2 	mul.w	$r18,$r5,$r14
1c006890:	001c62f8 	mul.w	$r24,$r23,$r24
1c006894:	001c5cb7 	mul.w	$r23,$r5,$r23
1c006898:	00106250 	add.w	$r16,$r18,$r24
1c00689c:	0044c145 	srli.w	$r5,$r10,0x10
1c0068a0:	001040b0 	add.w	$r16,$r5,$r16
1c0068a4:	6c000e18 	bgeu	$r16,$r24,12(0xc) # 1c0068b0 <__muldf3+0x430>
1c0068a8:	1400020c 	lu12i.w	$r12,16(0x10)
1c0068ac:	001032f7 	add.w	$r23,$r23,$r12
1c0068b0:	140001ee 	lu12i.w	$r14,15(0xf)
1c0068b4:	03bffdce 	ori	$r14,$r14,0xfff
1c0068b8:	0014ba0c 	and	$r12,$r16,$r14
1c0068bc:	0014b94a 	and	$r10,$r10,$r14
1c0068c0:	0040c18c 	slli.w	$r12,$r12,0x10
1c0068c4:	0010535a 	add.w	$r26,$r26,$r20
1c0068c8:	0010298c 	add.w	$r12,$r12,$r10
1c0068cc:	00129b54 	sltu	$r20,$r26,$r6
1c0068d0:	0010218c 	add.w	$r12,$r12,$r8
1c0068d4:	00105185 	add.w	$r5,$r12,$r20
1c0068d8:	0010375a 	add.w	$r26,$r26,$r13
1c0068dc:	0012b74d 	sltu	$r13,$r26,$r13
1c0068e0:	001024b2 	add.w	$r18,$r5,$r9
1c0068e4:	0012a18c 	sltu	$r12,$r12,$r8
1c0068e8:	0012d0a5 	sltu	$r5,$r5,$r20
1c0068ec:	00103654 	add.w	$r20,$r18,$r13
1c0068f0:	00151585 	or	$r5,$r12,$r5
1c0068f4:	0044c210 	srli.w	$r16,$r16,0x10
1c0068f8:	0012a649 	sltu	$r9,$r18,$r9
1c0068fc:	0012b68d 	sltu	$r13,$r20,$r13
1c006900:	001040a5 	add.w	$r5,$r5,$r16
1c006904:	00153529 	or	$r9,$r9,$r13
1c006908:	0040a74e 	slli.w	$r14,$r26,0x9
1c00690c:	001024a5 	add.w	$r5,$r5,$r9
1c006910:	00154dd3 	or	$r19,$r14,$r19
1c006914:	00105ca5 	add.w	$r5,$r5,$r23
1c006918:	0044df5a 	srli.w	$r26,$r26,0x17
1c00691c:	0012cc13 	sltu	$r19,$r0,$r19
1c006920:	0044de84 	srli.w	$r4,$r20,0x17
1c006924:	0040a4a5 	slli.w	$r5,$r5,0x9
1c006928:	0040a68c 	slli.w	$r12,$r20,0x9
1c00692c:	1402000e 	lu12i.w	$r14,4096(0x1000)
1c006930:	00156a7a 	or	$r26,$r19,$r26
1c006934:	001510b7 	or	$r23,$r5,$r4
1c006938:	0015335a 	or	$r26,$r26,$r12
1c00693c:	0014baec 	and	$r12,$r23,$r14
1c006940:	5801c180 	beq	$r12,$r0,448(0x1c0) # 1c006b00 <__muldf3+0x680>
1c006944:	0044874d 	srli.w	$r13,$r26,0x1
1c006948:	0340075a 	andi	$r26,$r26,0x1
1c00694c:	0040feec 	slli.w	$r12,$r23,0x1f
1c006950:	001569ba 	or	$r26,$r13,$r26
1c006954:	0015335a 	or	$r26,$r26,$r12
1c006958:	004486f7 	srli.w	$r23,$r23,0x1
1c00695c:	028ffe2d 	addi.w	$r13,$r17,1023(0x3ff)
1c006960:	6400c40d 	bge	$r0,$r13,196(0xc4) # 1c006a24 <__muldf3+0x5a4>
1c006964:	03401f4c 	andi	$r12,$r26,0x7
1c006968:	58002180 	beq	$r12,$r0,32(0x20) # 1c006988 <__muldf3+0x508>
1c00696c:	03403f4c 	andi	$r12,$r26,0xf
1c006970:	0280100e 	addi.w	$r14,$r0,4(0x4)
1c006974:	5800158e 	beq	$r12,$r14,20(0x14) # 1c006988 <__muldf3+0x508>
1c006978:	0280134c 	addi.w	$r12,$r26,4(0x4)
1c00697c:	0012e98e 	sltu	$r14,$r12,$r26
1c006980:	00103af7 	add.w	$r23,$r23,$r14
1c006984:	0015019a 	move	$r26,$r12
1c006988:	1402000c 	lu12i.w	$r12,4096(0x1000)
1c00698c:	0014b2ec 	and	$r12,$r23,$r12
1c006990:	58001580 	beq	$r12,$r0,20(0x14) # 1c0069a4 <__muldf3+0x524>
1c006994:	15fdffec 	lu12i.w	$r12,-4097(0xfefff)
1c006998:	03bffd8c 	ori	$r12,$r12,0xfff
1c00699c:	0290022d 	addi.w	$r13,$r17,1024(0x400)
1c0069a0:	0014b2f7 	and	$r23,$r23,$r12
1c0069a4:	029ff80c 	addi.w	$r12,$r0,2046(0x7fe)
1c0069a8:	63fd498d 	blt	$r12,$r13,-696(0x3fd48) # 1c0066f0 <__muldf3+0x270>
1c0069ac:	00448f4c 	srli.w	$r12,$r26,0x3
1c0069b0:	0040a6e5 	slli.w	$r5,$r23,0x9
1c0069b4:	0040f6fa 	slli.w	$r26,$r23,0x1d
1c0069b8:	035ffdad 	andi	$r13,$r13,0x7ff
1c0069bc:	0015335a 	or	$r26,$r26,$r12
1c0069c0:	0044b0b7 	srli.w	$r23,$r5,0xc
1c0069c4:	53fbf7ff 	b	-1036(0xffffbf4) # 1c0065b8 <__muldf3+0x138>
1c0069c8:	001500c4 	move	$r4,$r6
1c0069cc:	29802066 	st.w	$r6,$r3,8(0x8)
1c0069d0:	54053000 	bl	1328(0x530) # 1c006f00 <__clzsi2>
1c0069d4:	0280700c 	addi.w	$r12,$r0,28(0x1c)
1c0069d8:	0280548e 	addi.w	$r14,$r4,21(0x15)
1c0069dc:	0280808d 	addi.w	$r13,$r4,32(0x20)
1c0069e0:	28802066 	ld.w	$r6,$r3,8(0x8)
1c0069e4:	67fcc18e 	bge	$r12,$r14,-832(0x3fcc0) # 1c0066a4 <__muldf3+0x224>
1c0069e8:	02bfe084 	addi.w	$r4,$r4,-8(0xff8)
1c0069ec:	00150010 	move	$r16,$r0
1c0069f0:	001710d8 	sll.w	$r24,$r6,$r4
1c0069f4:	53fccfff 	b	-820(0xffffccc) # 1c0066c0 <__muldf3+0x240>
1c0069f8:	54050800 	bl	1288(0x508) # 1c006f00 <__clzsi2>
1c0069fc:	0280700c 	addi.w	$r12,$r0,28(0x1c)
1c006a00:	0280548f 	addi.w	$r15,$r4,21(0x15)
1c006a04:	0280808d 	addi.w	$r13,$r4,32(0x20)
1c006a08:	28802066 	ld.w	$r6,$r3,8(0x8)
1c006a0c:	28803067 	ld.w	$r7,$r3,12(0xc)
1c006a10:	67fc258f 	bge	$r12,$r15,-988(0x3fc24) # 1c006634 <__muldf3+0x1b4>
1c006a14:	02bfe084 	addi.w	$r4,$r4,-8(0xff8)
1c006a18:	0015001a 	move	$r26,$r0
1c006a1c:	00171317 	sll.w	$r23,$r24,$r4
1c006a20:	53fc33ff 	b	-976(0xffffc30) # 1c006650 <__muldf3+0x1d0>
1c006a24:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006a28:	0011358c 	sub.w	$r12,$r12,$r13
1c006a2c:	5c007da0 	bne	$r13,$r0,124(0x7c) # 1c006aa8 <__muldf3+0x628>
1c006a30:	02907a31 	addi.w	$r17,$r17,1054(0x41e)
1c006a34:	0017b350 	srl.w	$r16,$r26,$r12
1c006a38:	0017475a 	sll.w	$r26,$r26,$r17
1c006a3c:	001746f1 	sll.w	$r17,$r23,$r17
1c006a40:	0012e81a 	sltu	$r26,$r0,$r26
1c006a44:	00154230 	or	$r16,$r17,$r16
1c006a48:	00156a10 	or	$r16,$r16,$r26
1c006a4c:	0017b2ee 	srl.w	$r14,$r23,$r12
1c006a50:	03401e0c 	andi	$r12,$r16,0x7
1c006a54:	58002180 	beq	$r12,$r0,32(0x20) # 1c006a74 <__muldf3+0x5f4>
1c006a58:	03403e0c 	andi	$r12,$r16,0xf
1c006a5c:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c006a60:	5800158d 	beq	$r12,$r13,20(0x14) # 1c006a74 <__muldf3+0x5f4>
1c006a64:	0280120c 	addi.w	$r12,$r16,4(0x4)
1c006a68:	0012c18d 	sltu	$r13,$r12,$r16
1c006a6c:	001035ce 	add.w	$r14,$r14,$r13
1c006a70:	00150190 	move	$r16,$r12
1c006a74:	1401000c 	lu12i.w	$r12,2048(0x800)
1c006a78:	0014b1cc 	and	$r12,$r14,$r12
1c006a7c:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c006a80:	00150017 	move	$r23,$r0
1c006a84:	0015001a 	move	$r26,$r0
1c006a88:	5ffb3180 	bne	$r12,$r0,-1232(0x3fb30) # 1c0065b8 <__muldf3+0x138>
1c006a8c:	0040a5cc 	slli.w	$r12,$r14,0x9
1c006a90:	0044b197 	srli.w	$r23,$r12,0xc
1c006a94:	0040f5ce 	slli.w	$r14,$r14,0x1d
1c006a98:	00448e1a 	srli.w	$r26,$r16,0x3
1c006a9c:	0015000d 	move	$r13,$r0
1c006aa0:	00153b5a 	or	$r26,$r26,$r14
1c006aa4:	53fb17ff 	b	-1260(0xffffb14) # 1c0065b8 <__muldf3+0x138>
1c006aa8:	0280e00e 	addi.w	$r14,$r0,56(0x38)
1c006aac:	63fb01cc 	blt	$r14,$r12,-1280(0x3fb00) # 1c0065ac <__muldf3+0x12c>
1c006ab0:	02807c0e 	addi.w	$r14,$r0,31(0x1f)
1c006ab4:	67ff7dcc 	bge	$r14,$r12,-132(0x3ff7c) # 1c006a30 <__muldf3+0x5b0>
1c006ab8:	02bf8410 	addi.w	$r16,$r0,-31(0xfe1)
1c006abc:	0011360d 	sub.w	$r13,$r16,$r13
1c006ac0:	0280800e 	addi.w	$r14,$r0,32(0x20)
1c006ac4:	0017b6f0 	srl.w	$r16,$r23,$r13
1c006ac8:	5800118e 	beq	$r12,$r14,16(0x10) # 1c006ad8 <__muldf3+0x658>
1c006acc:	0290fa2c 	addi.w	$r12,$r17,1086(0x43e)
1c006ad0:	001732ec 	sll.w	$r12,$r23,$r12
1c006ad4:	0015335a 	or	$r26,$r26,$r12
1c006ad8:	0012e81a 	sltu	$r26,$r0,$r26
1c006adc:	00154350 	or	$r16,$r26,$r16
1c006ae0:	03401e0e 	andi	$r14,$r16,0x7
1c006ae4:	00150017 	move	$r23,$r0
1c006ae8:	5bffb1c0 	beq	$r14,$r0,-80(0x3ffb0) # 1c006a98 <__muldf3+0x618>
1c006aec:	03403e0c 	andi	$r12,$r16,0xf
1c006af0:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c006af4:	0015000e 	move	$r14,$r0
1c006af8:	5fff6d8d 	bne	$r12,$r13,-148(0x3ff6c) # 1c006a64 <__muldf3+0x5e4>
1c006afc:	53ff93ff 	b	-112(0xfffff90) # 1c006a8c <__muldf3+0x60c>
1c006b00:	00150371 	move	$r17,$r27
1c006b04:	53fe5bff 	b	-424(0xffffe58) # 1c00695c <__muldf3+0x4dc>
1c006b08:	1400100d 	lu12i.w	$r13,128(0x80)
1c006b0c:	14001fec 	lu12i.w	$r12,255(0xff)
1c006b10:	001536f7 	or	$r23,$r23,$r13
1c006b14:	03bffd8c 	ori	$r12,$r12,0xfff
1c006b18:	0014b2f7 	and	$r23,$r23,$r12
1c006b1c:	029ffc0d 	addi.w	$r13,$r0,2047(0x7ff)
1c006b20:	53fa9bff 	b	-1384(0xffffa98) # 1c0065b8 <__muldf3+0x138>
1c006b24:	03400000 	andi	$r0,$r0,0x0
1c006b28:	03400000 	andi	$r0,$r0,0x0
1c006b2c:	03400000 	andi	$r0,$r0,0x0

1c006b30 <__extendsfdf2>:
1c006b30:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c006b34:	0044dc8d 	srli.w	$r13,$r4,0x17
1c006b38:	2980306d 	st.w	$r13,$r3,12(0xc)
1c006b3c:	2a00306d 	ld.bu	$r13,$r3,12(0xc)
1c006b40:	29806077 	st.w	$r23,$r3,24(0x18)
1c006b44:	1400fff7 	lu12i.w	$r23,2047(0x7ff)
1c006b48:	028005af 	addi.w	$r15,$r13,1(0x1)
1c006b4c:	29805078 	st.w	$r24,$r3,20(0x14)
1c006b50:	03bffef7 	ori	$r23,$r23,0xfff
1c006b54:	29807061 	st.w	$r1,$r3,28(0x1c)
1c006b58:	0343f9ef 	andi	$r15,$r15,0xfe
1c006b5c:	0044fc98 	srli.w	$r24,$r4,0x1f
1c006b60:	001492f7 	and	$r23,$r23,$r4
1c006b64:	58004de0 	beq	$r15,$r0,76(0x4c) # 1c006bb0 <__extendsfdf2+0x80>
1c006b68:	00448eec 	srli.w	$r12,$r23,0x3
1c006b6c:	028e01a4 	addi.w	$r4,$r13,896(0x380)
1c006b70:	0040f6f7 	slli.w	$r23,$r23,0x1d
1c006b74:	14001fef 	lu12i.w	$r15,255(0xff)
1c006b78:	03bffdef 	ori	$r15,$r15,0xfff
1c006b7c:	0040d08d 	slli.w	$r13,$r4,0x14
1c006b80:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c006b84:	0014bd8c 	and	$r12,$r12,$r15
1c006b88:	0040ff0e 	slli.w	$r14,$r24,0x1f
1c006b8c:	0015358c 	or	$r12,$r12,$r13
1c006b90:	0015398c 	or	$r12,$r12,$r14
1c006b94:	001502e4 	move	$r4,$r23
1c006b98:	28805078 	ld.w	$r24,$r3,20(0x14)
1c006b9c:	28806077 	ld.w	$r23,$r3,24(0x18)
1c006ba0:	00150185 	move	$r5,$r12
1c006ba4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c006ba8:	4c000020 	jirl	$r0,$r1,0
1c006bac:	03400000 	andi	$r0,$r0,0x0
1c006bb0:	5c0085a0 	bne	$r13,$r0,132(0x84) # 1c006c34 <__extendsfdf2+0x104>
1c006bb4:	00150004 	move	$r4,$r0
1c006bb8:	0015000c 	move	$r12,$r0
1c006bbc:	5bffbae0 	beq	$r23,$r0,-72(0x3ffb8) # 1c006b74 <__extendsfdf2+0x44>
1c006bc0:	001502e4 	move	$r4,$r23
1c006bc4:	54033c00 	bl	828(0x33c) # 1c006f00 <__clzsi2>
1c006bc8:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c006bcc:	6000c984 	blt	$r12,$r4,200(0xc8) # 1c006c94 <__extendsfdf2+0x164>
1c006bd0:	02802c0d 	addi.w	$r13,$r0,11(0xb)
1c006bd4:	0280548c 	addi.w	$r12,$r4,21(0x15)
1c006bd8:	001111ad 	sub.w	$r13,$r13,$r4
1c006bdc:	0017b6ed 	srl.w	$r13,$r23,$r13
1c006be0:	001732f7 	sll.w	$r23,$r23,$r12
1c006be4:	028e240e 	addi.w	$r14,$r0,905(0x389)
1c006be8:	14001fec 	lu12i.w	$r12,255(0xff)
1c006bec:	001111c4 	sub.w	$r4,$r14,$r4
1c006bf0:	03bffd8c 	ori	$r12,$r12,0xfff
1c006bf4:	14001fef 	lu12i.w	$r15,255(0xff)
1c006bf8:	0014b1ac 	and	$r12,$r13,$r12
1c006bfc:	035ffc84 	andi	$r4,$r4,0x7ff
1c006c00:	03bffdef 	ori	$r15,$r15,0xfff
1c006c04:	0040d08d 	slli.w	$r13,$r4,0x14
1c006c08:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c006c0c:	0014bd8c 	and	$r12,$r12,$r15
1c006c10:	0040ff0e 	slli.w	$r14,$r24,0x1f
1c006c14:	0015358c 	or	$r12,$r12,$r13
1c006c18:	0015398c 	or	$r12,$r12,$r14
1c006c1c:	001502e4 	move	$r4,$r23
1c006c20:	28805078 	ld.w	$r24,$r3,20(0x14)
1c006c24:	28806077 	ld.w	$r23,$r3,24(0x18)
1c006c28:	00150185 	move	$r5,$r12
1c006c2c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c006c30:	4c000020 	jirl	$r0,$r1,0
1c006c34:	029ffc04 	addi.w	$r4,$r0,2047(0x7ff)
1c006c38:	0015000c 	move	$r12,$r0
1c006c3c:	5bff3ae0 	beq	$r23,$r0,-200(0x3ff38) # 1c006b74 <__extendsfdf2+0x44>
1c006c40:	00448eed 	srli.w	$r13,$r23,0x3
1c006c44:	14001fee 	lu12i.w	$r14,255(0xff)
1c006c48:	1400100c 	lu12i.w	$r12,128(0x80)
1c006c4c:	001531ac 	or	$r12,$r13,$r12
1c006c50:	14001fef 	lu12i.w	$r15,255(0xff)
1c006c54:	03bffdcd 	ori	$r13,$r14,0xfff
1c006c58:	0014b58c 	and	$r12,$r12,$r13
1c006c5c:	03bffdef 	ori	$r15,$r15,0xfff
1c006c60:	0040d08d 	slli.w	$r13,$r4,0x14
1c006c64:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c006c68:	0014bd8c 	and	$r12,$r12,$r15
1c006c6c:	0040ff0e 	slli.w	$r14,$r24,0x1f
1c006c70:	0015358c 	or	$r12,$r12,$r13
1c006c74:	0040f6f7 	slli.w	$r23,$r23,0x1d
1c006c78:	0015398c 	or	$r12,$r12,$r14
1c006c7c:	001502e4 	move	$r4,$r23
1c006c80:	28805078 	ld.w	$r24,$r3,20(0x14)
1c006c84:	28806077 	ld.w	$r23,$r3,24(0x18)
1c006c88:	00150185 	move	$r5,$r12
1c006c8c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c006c90:	4c000020 	jirl	$r0,$r1,0
1c006c94:	02bfd48d 	addi.w	$r13,$r4,-11(0xff5)
1c006c98:	001736ed 	sll.w	$r13,$r23,$r13
1c006c9c:	00150017 	move	$r23,$r0
1c006ca0:	53ff47ff 	b	-188(0xfffff44) # 1c006be4 <__extendsfdf2+0xb4>
1c006ca4:	03400000 	andi	$r0,$r0,0x0
1c006ca8:	03400000 	andi	$r0,$r0,0x0
1c006cac:	03400000 	andi	$r0,$r0,0x0

1c006cb0 <__truncdfsf2>:
1c006cb0:	0044d0ae 	srli.w	$r14,$r5,0x14
1c006cb4:	14001fec 	lu12i.w	$r12,255(0xff)
1c006cb8:	03bffd8c 	ori	$r12,$r12,0xfff
1c006cbc:	035ffdce 	andi	$r14,$r14,0x7ff
1c006cc0:	0014958c 	and	$r12,$r12,$r5
1c006cc4:	028005d0 	addi.w	$r16,$r14,1(0x1)
1c006cc8:	0044f48d 	srli.w	$r13,$r4,0x1d
1c006ccc:	00408d8c 	slli.w	$r12,$r12,0x3
1c006cd0:	035ffa10 	andi	$r16,$r16,0x7fe
1c006cd4:	0044fcaf 	srli.w	$r15,$r5,0x1f
1c006cd8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c006cdc:	00408c91 	slli.w	$r17,$r4,0x3
1c006ce0:	001531a5 	or	$r5,$r13,$r12
1c006ce4:	5800be00 	beq	$r16,$r0,188(0xbc) # 1c006da0 <__truncdfsf2+0xf0>
1c006ce8:	02b201d0 	addi.w	$r16,$r14,-896(0xc80)
1c006cec:	0283f812 	addi.w	$r18,$r0,254(0xfe)
1c006cf0:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c006cf4:	0015000c 	move	$r12,$r0
1c006cf8:	64002a50 	bge	$r18,$r16,40(0x28) # 1c006d20 <__truncdfsf2+0x70>
1c006cfc:	1400ffe4 	lu12i.w	$r4,2047(0x7ff)
1c006d00:	03bffc84 	ori	$r4,$r4,0xfff
1c006d04:	0040ddad 	slli.w	$r13,$r13,0x17
1c006d08:	00149184 	and	$r4,$r12,$r4
1c006d0c:	0040fdef 	slli.w	$r15,$r15,0x1f
1c006d10:	00153484 	or	$r4,$r4,$r13
1c006d14:	00153c84 	or	$r4,$r4,$r15
1c006d18:	02804063 	addi.w	$r3,$r3,16(0x10)
1c006d1c:	4c000020 	jirl	$r0,$r1,0
1c006d20:	64013410 	bge	$r0,$r16,308(0x134) # 1c006e54 <__truncdfsf2+0x1a4>
1c006d24:	0040988e 	slli.w	$r14,$r4,0x6
1c006d28:	00408cad 	slli.w	$r13,$r5,0x3
1c006d2c:	0012b805 	sltu	$r5,$r0,$r14
1c006d30:	001534ad 	or	$r13,$r5,$r13
1c006d34:	0044f62c 	srli.w	$r12,$r17,0x1d
1c006d38:	001531ac 	or	$r12,$r13,$r12
1c006d3c:	03401d8d 	andi	$r13,$r12,0x7
1c006d40:	5801b1a0 	beq	$r13,$r0,432(0x1b0) # 1c006ef0 <__truncdfsf2+0x240>
1c006d44:	03403d8d 	andi	$r13,$r12,0xf
1c006d48:	0280100e 	addi.w	$r14,$r0,4(0x4)
1c006d4c:	580009ae 	beq	$r13,$r14,8(0x8) # 1c006d54 <__truncdfsf2+0xa4>
1c006d50:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c006d54:	1408000d 	lu12i.w	$r13,16384(0x4000)
1c006d58:	0014b58d 	and	$r13,$r12,$r13
1c006d5c:	580195a0 	beq	$r13,$r0,404(0x194) # 1c006ef0 <__truncdfsf2+0x240>
1c006d60:	02800610 	addi.w	$r16,$r16,1(0x1)
1c006d64:	29803070 	st.w	$r16,$r3,12(0xc)
1c006d68:	0283fc0e 	addi.w	$r14,$r0,255(0xff)
1c006d6c:	2a00306d 	ld.bu	$r13,$r3,12(0xc)
1c006d70:	5800ba0e 	beq	$r16,$r14,184(0xb8) # 1c006e28 <__truncdfsf2+0x178>
1c006d74:	0040998c 	slli.w	$r12,$r12,0x6
1c006d78:	0044a58c 	srli.w	$r12,$r12,0x9
1c006d7c:	1400ffe4 	lu12i.w	$r4,2047(0x7ff)
1c006d80:	03bffc84 	ori	$r4,$r4,0xfff
1c006d84:	0040ddad 	slli.w	$r13,$r13,0x17
1c006d88:	00149184 	and	$r4,$r12,$r4
1c006d8c:	0040fdef 	slli.w	$r15,$r15,0x1f
1c006d90:	00153484 	or	$r4,$r4,$r13
1c006d94:	00153c84 	or	$r4,$r4,$r15
1c006d98:	02804063 	addi.w	$r3,$r3,16(0x10)
1c006d9c:	4c000020 	jirl	$r0,$r1,0
1c006da0:	001544b1 	or	$r17,$r5,$r17
1c006da4:	5c004dc0 	bne	$r14,$r0,76(0x4c) # 1c006df0 <__truncdfsf2+0x140>
1c006da8:	0015000d 	move	$r13,$r0
1c006dac:	0015000c 	move	$r12,$r0
1c006db0:	5bff4e20 	beq	$r17,$r0,-180(0x3ff4c) # 1c006cfc <__truncdfsf2+0x4c>
1c006db4:	0280140c 	addi.w	$r12,$r0,5(0x5)
1c006db8:	2980306e 	st.w	$r14,$r3,12(0xc)
1c006dbc:	2a00306d 	ld.bu	$r13,$r3,12(0xc)
1c006dc0:	0040998c 	slli.w	$r12,$r12,0x6
1c006dc4:	1400ffe4 	lu12i.w	$r4,2047(0x7ff)
1c006dc8:	0044a58c 	srli.w	$r12,$r12,0x9
1c006dcc:	03bffc84 	ori	$r4,$r4,0xfff
1c006dd0:	0040ddad 	slli.w	$r13,$r13,0x17
1c006dd4:	00149184 	and	$r4,$r12,$r4
1c006dd8:	0040fdef 	slli.w	$r15,$r15,0x1f
1c006ddc:	00153484 	or	$r4,$r4,$r13
1c006de0:	00153c84 	or	$r4,$r4,$r15
1c006de4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c006de8:	4c000020 	jirl	$r0,$r1,0
1c006dec:	03400000 	andi	$r0,$r0,0x0
1c006df0:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c006df4:	0015000c 	move	$r12,$r0
1c006df8:	5bff0620 	beq	$r17,$r0,-252(0x3ff04) # 1c006cfc <__truncdfsf2+0x4c>
1c006dfc:	1400800c 	lu12i.w	$r12,1024(0x400)
1c006e00:	1400ffe4 	lu12i.w	$r4,2047(0x7ff)
1c006e04:	001530ac 	or	$r12,$r5,$r12
1c006e08:	03bffc84 	ori	$r4,$r4,0xfff
1c006e0c:	0040ddad 	slli.w	$r13,$r13,0x17
1c006e10:	00149184 	and	$r4,$r12,$r4
1c006e14:	0040fdef 	slli.w	$r15,$r15,0x1f
1c006e18:	00153484 	or	$r4,$r4,$r13
1c006e1c:	00153c84 	or	$r4,$r4,$r15
1c006e20:	02804063 	addi.w	$r3,$r3,16(0x10)
1c006e24:	4c000020 	jirl	$r0,$r1,0
1c006e28:	1400ffe4 	lu12i.w	$r4,2047(0x7ff)
1c006e2c:	0283fc0d 	addi.w	$r13,$r0,255(0xff)
1c006e30:	0015000c 	move	$r12,$r0
1c006e34:	03bffc84 	ori	$r4,$r4,0xfff
1c006e38:	0040ddad 	slli.w	$r13,$r13,0x17
1c006e3c:	00149184 	and	$r4,$r12,$r4
1c006e40:	0040fdef 	slli.w	$r15,$r15,0x1f
1c006e44:	00153484 	or	$r4,$r4,$r13
1c006e48:	00153c84 	or	$r4,$r4,$r15
1c006e4c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c006e50:	4c000020 	jirl	$r0,$r1,0
1c006e54:	02bfa40c 	addi.w	$r12,$r0,-23(0xfe9)
1c006e58:	6000620c 	blt	$r16,$r12,96(0x60) # 1c006eb8 <__truncdfsf2+0x208>
1c006e5c:	0280780d 	addi.w	$r13,$r0,30(0x1e)
1c006e60:	14010012 	lu12i.w	$r18,2048(0x800)
1c006e64:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c006e68:	001141ad 	sub.w	$r13,$r13,$r16
1c006e6c:	001548a5 	or	$r5,$r5,$r18
1c006e70:	6000518d 	blt	$r12,$r13,80(0x50) # 1c006ec0 <__truncdfsf2+0x210>
1c006e74:	02b209ce 	addi.w	$r14,$r14,-894(0xc82)
1c006e78:	00173a2c 	sll.w	$r12,$r17,$r14
1c006e7c:	0012b00c 	sltu	$r12,$r0,$r12
1c006e80:	001738a5 	sll.w	$r5,$r5,$r14
1c006e84:	0017b62d 	srl.w	$r13,$r17,$r13
1c006e88:	00151585 	or	$r5,$r12,$r5
1c006e8c:	001515ac 	or	$r12,$r13,$r5
1c006e90:	03401d8d 	andi	$r13,$r12,0x7
1c006e94:	00150010 	move	$r16,$r0
1c006e98:	5ffeada0 	bne	$r13,$r0,-340(0x3feac) # 1c006d44 <__truncdfsf2+0x94>
1c006e9c:	1408000e 	lu12i.w	$r14,16384(0x4000)
1c006ea0:	0014b98e 	and	$r14,$r12,$r14
1c006ea4:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c006ea8:	5bff11c0 	beq	$r14,$r0,-240(0x3ff10) # 1c006db8 <__truncdfsf2+0x108>
1c006eac:	0040998c 	slli.w	$r12,$r12,0x6
1c006eb0:	0044a58c 	srli.w	$r12,$r12,0x9
1c006eb4:	53fecbff 	b	-312(0xffffec8) # 1c006d7c <__truncdfsf2+0xcc>
1c006eb8:	0015000e 	move	$r14,$r0
1c006ebc:	53fefbff 	b	-264(0xffffef8) # 1c006db4 <__truncdfsf2+0x104>
1c006ec0:	02bff80c 	addi.w	$r12,$r0,-2(0xffe)
1c006ec4:	00114190 	sub.w	$r16,$r12,$r16
1c006ec8:	02808012 	addi.w	$r18,$r0,32(0x20)
1c006ecc:	0017c0b0 	srl.w	$r16,$r5,$r16
1c006ed0:	580011b2 	beq	$r13,$r18,16(0x10) # 1c006ee0 <__truncdfsf2+0x230>
1c006ed4:	02b289ce 	addi.w	$r14,$r14,-862(0xca2)
1c006ed8:	001738a5 	sll.w	$r5,$r5,$r14
1c006edc:	00151631 	or	$r17,$r17,$r5
1c006ee0:	0012c40c 	sltu	$r12,$r0,$r17
1c006ee4:	0015418c 	or	$r12,$r12,$r16
1c006ee8:	53ffabff 	b	-88(0xfffffa8) # 1c006e90 <__truncdfsf2+0x1e0>
1c006eec:	03400000 	andi	$r0,$r0,0x0
1c006ef0:	0015020e 	move	$r14,$r16
1c006ef4:	53fec7ff 	b	-316(0xffffec4) # 1c006db8 <__truncdfsf2+0x108>
1c006ef8:	03400000 	andi	$r0,$r0,0x0
1c006efc:	03400000 	andi	$r0,$r0,0x0

1c006f00 <__clzsi2>:
1c006f00:	1400020c 	lu12i.w	$r12,16(0x10)
1c006f04:	6c004c8c 	bgeu	$r4,$r12,76(0x4c) # 1c006f50 <__clzsi2+0x50>
1c006f08:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c006f0c:	0280800d 	addi.w	$r13,$r0,32(0x20)
1c006f10:	68002184 	bltu	$r12,$r4,32(0x20) # 1c006f30 <__clzsi2+0x30>
1c006f14:	1c00072c 	pcaddu12i	$r12,57(0x39)
1c006f18:	2885018c 	ld.w	$r12,$r12,320(0x140)
1c006f1c:	0010118c 	add.w	$r12,$r12,$r4
1c006f20:	2a000184 	ld.bu	$r4,$r12,0
1c006f24:	001111a4 	sub.w	$r4,$r13,$r4
1c006f28:	4c000020 	jirl	$r0,$r1,0
1c006f2c:	03400000 	andi	$r0,$r0,0x0
1c006f30:	0044a084 	srli.w	$r4,$r4,0x8
1c006f34:	1c00072c 	pcaddu12i	$r12,57(0x39)
1c006f38:	2884818c 	ld.w	$r12,$r12,288(0x120)
1c006f3c:	0010118c 	add.w	$r12,$r12,$r4
1c006f40:	2a000184 	ld.bu	$r4,$r12,0
1c006f44:	0280600d 	addi.w	$r13,$r0,24(0x18)
1c006f48:	001111a4 	sub.w	$r4,$r13,$r4
1c006f4c:	4c000020 	jirl	$r0,$r1,0
1c006f50:	1402000c 	lu12i.w	$r12,4096(0x1000)
1c006f54:	6800248c 	bltu	$r4,$r12,36(0x24) # 1c006f78 <__clzsi2+0x78>
1c006f58:	0044e084 	srli.w	$r4,$r4,0x18
1c006f5c:	1c00072c 	pcaddu12i	$r12,57(0x39)
1c006f60:	2883e18c 	ld.w	$r12,$r12,248(0xf8)
1c006f64:	0010118c 	add.w	$r12,$r12,$r4
1c006f68:	2a000184 	ld.bu	$r4,$r12,0
1c006f6c:	0280200d 	addi.w	$r13,$r0,8(0x8)
1c006f70:	001111a4 	sub.w	$r4,$r13,$r4
1c006f74:	4c000020 	jirl	$r0,$r1,0
1c006f78:	0044c084 	srli.w	$r4,$r4,0x10
1c006f7c:	1c00072c 	pcaddu12i	$r12,57(0x39)
1c006f80:	2883618c 	ld.w	$r12,$r12,216(0xd8)
1c006f84:	0010118c 	add.w	$r12,$r12,$r4
1c006f88:	2a000184 	ld.bu	$r4,$r12,0
1c006f8c:	0280400d 	addi.w	$r13,$r0,16(0x10)
1c006f90:	001111a4 	sub.w	$r4,$r13,$r4
1c006f94:	4c000020 	jirl	$r0,$r1,0
1c006f98:	03400000 	andi	$r0,$r0,0x0
1c006f9c:	03400000 	andi	$r0,$r0,0x0
