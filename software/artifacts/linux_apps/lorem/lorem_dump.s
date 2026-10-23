
lorem:     file format elf64-littleaarch64


Disassembly of section .init:

0000000000000ad0 <_init>:
 ad0:	d503201f 	nop
 ad4:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
 ad8:	910003fd 	mov	x29, sp
 adc:	94000156 	bl	1034 <call_weak_fn>
 ae0:	a8c17bfd 	ldp	x29, x30, [sp], #16
 ae4:	d65f03c0 	ret

Disassembly of section .plt:

0000000000000af0 <.plt>:
 af0:	a9bf7bf0 	stp	x16, x30, [sp, #-16]!
 af4:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 af8:	f9478211 	ldr	x17, [x16, #3840]
 afc:	913c0210 	add	x16, x16, #0xf00
 b00:	d61f0220 	br	x17
 b04:	d503201f 	nop
 b08:	d503201f 	nop
 b0c:	d503201f 	nop

0000000000000b10 <exit@plt>:
 b10:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 b14:	f9478611 	ldr	x17, [x16, #3848]
 b18:	913c2210 	add	x16, x16, #0xf08
 b1c:	d61f0220 	br	x17

0000000000000b20 <__libc_start_main@plt>:
 b20:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 b24:	f9478a11 	ldr	x17, [x16, #3856]
 b28:	913c4210 	add	x16, x16, #0xf10
 b2c:	d61f0220 	br	x17

0000000000000b30 <perror@plt>:
 b30:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 b34:	f9478e11 	ldr	x17, [x16, #3864]
 b38:	913c6210 	add	x16, x16, #0xf18
 b3c:	d61f0220 	br	x17

0000000000000b40 <__cxa_finalize@plt>:
 b40:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 b44:	f9479211 	ldr	x17, [x16, #3872]
 b48:	913c8210 	add	x16, x16, #0xf20
 b4c:	d61f0220 	br	x17

0000000000000b50 <fclose@plt>:
 b50:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 b54:	f9479611 	ldr	x17, [x16, #3880]
 b58:	913ca210 	add	x16, x16, #0xf28
 b5c:	d61f0220 	br	x17

0000000000000b60 <fopen@plt>:
 b60:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 b64:	f9479a11 	ldr	x17, [x16, #3888]
 b68:	913cc210 	add	x16, x16, #0xf30
 b6c:	d61f0220 	br	x17

0000000000000b70 <malloc@plt>:
 b70:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 b74:	f9479e11 	ldr	x17, [x16, #3896]
 b78:	913ce210 	add	x16, x16, #0xf38
 b7c:	d61f0220 	br	x17

0000000000000b80 <open@plt>:
 b80:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 b84:	f947a211 	ldr	x17, [x16, #3904]
 b88:	913d0210 	add	x16, x16, #0xf40
 b8c:	d61f0220 	br	x17

0000000000000b90 <close@plt>:
 b90:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 b94:	f947a611 	ldr	x17, [x16, #3912]
 b98:	913d2210 	add	x16, x16, #0xf48
 b9c:	d61f0220 	br	x17

0000000000000ba0 <__gmon_start__@plt>:
 ba0:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 ba4:	f947aa11 	ldr	x17, [x16, #3920]
 ba8:	913d4210 	add	x16, x16, #0xf50
 bac:	d61f0220 	br	x17

0000000000000bb0 <abort@plt>:
 bb0:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 bb4:	f947ae11 	ldr	x17, [x16, #3928]
 bb8:	913d6210 	add	x16, x16, #0xf58
 bbc:	d61f0220 	br	x17

0000000000000bc0 <puts@plt>:
 bc0:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 bc4:	f947b211 	ldr	x17, [x16, #3936]
 bc8:	913d8210 	add	x16, x16, #0xf60
 bcc:	d61f0220 	br	x17

0000000000000bd0 <strcmp@plt>:
 bd0:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 bd4:	f947b611 	ldr	x17, [x16, #3944]
 bd8:	913da210 	add	x16, x16, #0xf68
 bdc:	d61f0220 	br	x17

0000000000000be0 <mmap@plt>:
 be0:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 be4:	f947ba11 	ldr	x17, [x16, #3952]
 be8:	913dc210 	add	x16, x16, #0xf70
 bec:	d61f0220 	br	x17

0000000000000bf0 <fread@plt>:
 bf0:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 bf4:	f947be11 	ldr	x17, [x16, #3960]
 bf8:	913de210 	add	x16, x16, #0xf78
 bfc:	d61f0220 	br	x17

0000000000000c00 <free@plt>:
 c00:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 c04:	f947c211 	ldr	x17, [x16, #3968]
 c08:	913e0210 	add	x16, x16, #0xf80
 c0c:	d61f0220 	br	x17

0000000000000c10 <munmap@plt>:
 c10:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 c14:	f947c611 	ldr	x17, [x16, #3976]
 c18:	913e2210 	add	x16, x16, #0xf88
 c1c:	d61f0220 	br	x17

0000000000000c20 <strcspn@plt>:
 c20:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 c24:	f947ca11 	ldr	x17, [x16, #3984]
 c28:	913e4210 	add	x16, x16, #0xf90
 c2c:	d61f0220 	br	x17

0000000000000c30 <printf@plt>:
 c30:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 c34:	f947ce11 	ldr	x17, [x16, #3992]
 c38:	913e6210 	add	x16, x16, #0xf98
 c3c:	d61f0220 	br	x17

0000000000000c40 <putchar@plt>:
 c40:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 c44:	f947d211 	ldr	x17, [x16, #4000]
 c48:	913e8210 	add	x16, x16, #0xfa0
 c4c:	d61f0220 	br	x17

0000000000000c50 <fgets@plt>:
 c50:	f0000010 	adrp	x16, 3000 <__FRAME_END__+0x378>
 c54:	f947d611 	ldr	x17, [x16, #4008]
 c58:	913ea210 	add	x16, x16, #0xfa8
 c5c:	d61f0220 	br	x17

Disassembly of section .text:

0000000000001000 <_start>:
    1000:	d503201f 	nop
    1004:	d280001d 	mov	x29, #0x0                   	// #0
    1008:	d280001e 	mov	x30, #0x0                   	// #0
    100c:	aa0003e5 	mov	x5, x0
    1010:	f94003e1 	ldr	x1, [sp]
    1014:	910023e2 	add	x2, sp, #0x8
    1018:	910003e6 	mov	x6, sp
    101c:	d0000000 	adrp	x0, 3000 <__FRAME_END__+0x378>
    1020:	f947f400 	ldr	x0, [x0, #4072]
    1024:	d2800003 	mov	x3, #0x0                   	// #0
    1028:	d2800004 	mov	x4, #0x0                   	// #0
    102c:	97fffebd 	bl	b20 <__libc_start_main@plt>
    1030:	97fffee0 	bl	bb0 <abort@plt>

0000000000001034 <call_weak_fn>:
    1034:	d0000000 	adrp	x0, 3000 <__FRAME_END__+0x378>
    1038:	f947ec00 	ldr	x0, [x0, #4056]
    103c:	b4000040 	cbz	x0, 1044 <call_weak_fn+0x10>
    1040:	17fffed8 	b	ba0 <__gmon_start__@plt>
    1044:	d65f03c0 	ret

0000000000001048 <deregister_tm_clones>:
    1048:	f0000000 	adrp	x0, 4000 <__data_start>
    104c:	91004000 	add	x0, x0, #0x10
    1050:	f0000001 	adrp	x1, 4000 <__data_start>
    1054:	91004021 	add	x1, x1, #0x10
    1058:	eb00003f 	cmp	x1, x0
    105c:	540000c0 	b.eq	1074 <deregister_tm_clones+0x2c>  // b.none
    1060:	d0000001 	adrp	x1, 3000 <__FRAME_END__+0x378>
    1064:	f947dc21 	ldr	x1, [x1, #4024]
    1068:	b4000061 	cbz	x1, 1074 <deregister_tm_clones+0x2c>
    106c:	aa0103f0 	mov	x16, x1
    1070:	d61f0200 	br	x16
    1074:	d65f03c0 	ret

0000000000001078 <register_tm_clones>:
    1078:	f0000000 	adrp	x0, 4000 <__data_start>
    107c:	91004000 	add	x0, x0, #0x10
    1080:	f0000001 	adrp	x1, 4000 <__data_start>
    1084:	91004021 	add	x1, x1, #0x10
    1088:	cb000021 	sub	x1, x1, x0
    108c:	d2800042 	mov	x2, #0x2                   	// #2
    1090:	9343fc21 	asr	x1, x1, #3
    1094:	9ac20c21 	sdiv	x1, x1, x2
    1098:	b40000c1 	cbz	x1, 10b0 <register_tm_clones+0x38>
    109c:	d0000002 	adrp	x2, 3000 <__FRAME_END__+0x378>
    10a0:	f947f842 	ldr	x2, [x2, #4080]
    10a4:	b4000062 	cbz	x2, 10b0 <register_tm_clones+0x38>
    10a8:	aa0203f0 	mov	x16, x2
    10ac:	d61f0200 	br	x16
    10b0:	d65f03c0 	ret

00000000000010b4 <__do_global_dtors_aux>:
    10b4:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    10b8:	910003fd 	mov	x29, sp
    10bc:	f9000bf3 	str	x19, [sp, #16]
    10c0:	f0000013 	adrp	x19, 4000 <__data_start>
    10c4:	39404260 	ldrb	w0, [x19, #16]
    10c8:	35000140 	cbnz	w0, 10f0 <__do_global_dtors_aux+0x3c>
    10cc:	d0000000 	adrp	x0, 3000 <__FRAME_END__+0x378>
    10d0:	f947e000 	ldr	x0, [x0, #4032]
    10d4:	b4000080 	cbz	x0, 10e4 <__do_global_dtors_aux+0x30>
    10d8:	f0000000 	adrp	x0, 4000 <__data_start>
    10dc:	f9400400 	ldr	x0, [x0, #8]
    10e0:	97fffe98 	bl	b40 <__cxa_finalize@plt>
    10e4:	97ffffd9 	bl	1048 <deregister_tm_clones>
    10e8:	52800020 	mov	w0, #0x1                   	// #1
    10ec:	39004260 	strb	w0, [x19, #16]
    10f0:	f9400bf3 	ldr	x19, [sp, #16]
    10f4:	a8c27bfd 	ldp	x29, x30, [sp], #32
    10f8:	d65f03c0 	ret

00000000000010fc <frame_dummy>:
    10fc:	17ffffdf 	b	1078 <register_tm_clones>

0000000000001100 <populate_from_file>:
    1100:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    1104:	910003fd 	mov	x29, sp
    1108:	f90017e0 	str	x0, [sp, #40]
    110c:	f90013e1 	str	x1, [sp, #32]
    1110:	f9000fe2 	str	x2, [sp, #24]
    1114:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1118:	9121a001 	add	x1, x0, #0x868
    111c:	f9400fe0 	ldr	x0, [sp, #24]
    1120:	97fffe90 	bl	b60 <fopen@plt>
    1124:	f9001fe0 	str	x0, [sp, #56]
    1128:	f9401fe0 	ldr	x0, [sp, #56]
    112c:	f100001f 	cmp	x0, #0x0
    1130:	540000e1 	b.ne	114c <populate_from_file+0x4c>  // b.any
    1134:	f9400fe1 	ldr	x1, [sp, #24]
    1138:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    113c:	9121c000 	add	x0, x0, #0x870
    1140:	97fffebc 	bl	c30 <printf@plt>
    1144:	52800020 	mov	w0, #0x1                   	// #1
    1148:	97fffe72 	bl	b10 <exit@plt>
    114c:	f9401fe3 	ldr	x3, [sp, #56]
    1150:	f94013e2 	ldr	x2, [sp, #32]
    1154:	d2800021 	mov	x1, #0x1                   	// #1
    1158:	f94017e0 	ldr	x0, [sp, #40]
    115c:	97fffea5 	bl	bf0 <fread@plt>
    1160:	f9401fe0 	ldr	x0, [sp, #56]
    1164:	97fffe7b 	bl	b50 <fclose@plt>
    1168:	d503201f 	nop
    116c:	a8c47bfd 	ldp	x29, x30, [sp], #64
    1170:	d65f03c0 	ret

0000000000001174 <lorem>:
    1174:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    1178:	910003fd 	mov	x29, sp
    117c:	52820041 	mov	w1, #0x1002                	// #4098
    1180:	72a00201 	movk	w1, #0x10, lsl #16
    1184:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1188:	91222000 	add	x0, x0, #0x888
    118c:	97fffe7d 	bl	b80 <open@plt>
    1190:	b90027e0 	str	w0, [sp, #36]
    1194:	b94027e0 	ldr	w0, [sp, #36]
    1198:	3100041f 	cmn	w0, #0x1
    119c:	540000c1 	b.ne	11b4 <lorem+0x40>  // b.any
    11a0:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    11a4:	91226000 	add	x0, x0, #0x898
    11a8:	97fffe62 	bl	b30 <perror@plt>
    11ac:	52800020 	mov	w0, #0x1                   	// #1
    11b0:	97fffe58 	bl	b10 <exit@plt>
    11b4:	d2c00105 	mov	x5, #0x800000000           	// #34359738368
    11b8:	b94027e4 	ldr	w4, [sp, #36]
    11bc:	52800023 	mov	w3, #0x1                   	// #1
    11c0:	52800062 	mov	w2, #0x3                   	// #3
    11c4:	d2820001 	mov	x1, #0x1000                	// #4096
    11c8:	d2800000 	mov	x0, #0x0                   	// #0
    11cc:	97fffe85 	bl	be0 <mmap@plt>
    11d0:	f90017e0 	str	x0, [sp, #40]
    11d4:	d2a80005 	mov	x5, #0x40000000            	// #1073741824
    11d8:	f2c00105 	movk	x5, #0x8, lsl #32
    11dc:	b94027e4 	ldr	w4, [sp, #36]
    11e0:	52800023 	mov	w3, #0x1                   	// #1
    11e4:	52800062 	mov	w2, #0x3                   	// #3
    11e8:	d2820001 	mov	x1, #0x1000                	// #4096
    11ec:	d2800000 	mov	x0, #0x0                   	// #0
    11f0:	97fffe7c 	bl	be0 <mmap@plt>
    11f4:	f9001be0 	str	x0, [sp, #48]
    11f8:	f0000000 	adrp	x0, 4000 <__data_start>
    11fc:	91005000 	add	x0, x0, #0x14
    1200:	b9400000 	ldr	w0, [x0]
    1204:	7100001f 	cmp	w0, #0x0
    1208:	540001e1 	b.ne	1244 <lorem+0xd0>  // b.any
    120c:	f0000000 	adrp	x0, 4000 <__data_start>
    1210:	91005000 	add	x0, x0, #0x14
    1214:	52800021 	mov	w1, #0x1                   	// #1
    1218:	b9000001 	str	w1, [x0]
    121c:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1220:	9122c002 	add	x2, x0, #0x8b0
    1224:	d2810001 	mov	x1, #0x800                 	// #2048
    1228:	f94017e0 	ldr	x0, [sp, #40]
    122c:	97ffffb5 	bl	1100 <populate_from_file>
    1230:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1234:	91232002 	add	x2, x0, #0x8c8
    1238:	d2810001 	mov	x1, #0x800                 	// #2048
    123c:	f9401be0 	ldr	x0, [sp, #48]
    1240:	97ffffb0 	bl	1100 <populate_from_file>
    1244:	d2810000 	mov	x0, #0x800                 	// #2048
    1248:	97fffe4a 	bl	b70 <malloc@plt>
    124c:	f9001fe0 	str	x0, [sp, #56]
    1250:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1254:	91232002 	add	x2, x0, #0x8c8
    1258:	d2810001 	mov	x1, #0x800                 	// #2048
    125c:	f9401fe0 	ldr	x0, [sp, #56]
    1260:	97ffffa8 	bl	1100 <populate_from_file>
    1264:	b9001fff 	str	wzr, [sp, #28]
    1268:	1400001a 	b	12d0 <lorem+0x15c>
    126c:	b9401fe0 	ldr	w0, [sp, #28]
    1270:	940000b7 	bl	154c <vetted_uint8_read>
    1274:	39006fe0 	strb	w0, [sp, #27]
    1278:	b9401fe0 	ldr	w0, [sp, #28]
    127c:	f9401fe1 	ldr	x1, [sp, #56]
    1280:	8b000020 	add	x0, x1, x0
    1284:	39400000 	ldrb	w0, [x0]
    1288:	39406fe1 	ldrb	w1, [sp, #27]
    128c:	6b00003f 	cmp	w1, w0
    1290:	540001a0 	b.eq	12c4 <lorem+0x150>  // b.none
    1294:	b9401fe0 	ldr	w0, [sp, #28]
    1298:	f9401fe1 	ldr	x1, [sp, #56]
    129c:	8b000020 	add	x0, x1, x0
    12a0:	39400000 	ldrb	w0, [x0]
    12a4:	2a0003e1 	mov	w1, w0
    12a8:	39406fe0 	ldrb	w0, [sp, #27]
    12ac:	2a0003e3 	mov	w3, w0
    12b0:	2a0103e2 	mov	w2, w1
    12b4:	b9401fe1 	ldr	w1, [sp, #28]
    12b8:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    12bc:	91236000 	add	x0, x0, #0x8d8
    12c0:	97fffe5c 	bl	c30 <printf@plt>
    12c4:	b9401fe0 	ldr	w0, [sp, #28]
    12c8:	11000400 	add	w0, w0, #0x1
    12cc:	b9001fe0 	str	w0, [sp, #28]
    12d0:	b9401fe0 	ldr	w0, [sp, #28]
    12d4:	71003c1f 	cmp	w0, #0xf
    12d8:	54fffca9 	b.ls	126c <lorem+0xf8>  // b.plast
    12dc:	b90023ff 	str	wzr, [sp, #32]
    12e0:	1400000b 	b	130c <lorem+0x198>
    12e4:	b94023e0 	ldr	w0, [sp, #32]
    12e8:	940000b9 	bl	15cc <vetted_uint32_read>
    12ec:	2a0003e2 	mov	w2, w0
    12f0:	b94023e1 	ldr	w1, [sp, #32]
    12f4:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    12f8:	91240000 	add	x0, x0, #0x900
    12fc:	97fffe4d 	bl	c30 <printf@plt>
    1300:	b94023e0 	ldr	w0, [sp, #32]
    1304:	11001000 	add	w0, w0, #0x4
    1308:	b90023e0 	str	w0, [sp, #32]
    130c:	b94023e0 	ldr	w0, [sp, #32]
    1310:	7100fc1f 	cmp	w0, #0x3f
    1314:	54fffe89 	b.ls	12e4 <lorem+0x170>  // b.plast
    1318:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    131c:	91248000 	add	x0, x0, #0x920
    1320:	97fffe28 	bl	bc0 <puts@plt>
    1324:	d2820001 	mov	x1, #0x1000                	// #4096
    1328:	f94017e0 	ldr	x0, [sp, #40]
    132c:	97fffe39 	bl	c10 <munmap@plt>
    1330:	d2820001 	mov	x1, #0x1000                	// #4096
    1334:	f9401be0 	ldr	x0, [sp, #48]
    1338:	97fffe36 	bl	c10 <munmap@plt>
    133c:	f9401fe0 	ldr	x0, [sp, #56]
    1340:	97fffe30 	bl	c00 <free@plt>
    1344:	b94027e0 	ldr	w0, [sp, #36]
    1348:	97fffe12 	bl	b90 <close@plt>
    134c:	d503201f 	nop
    1350:	a8c47bfd 	ldp	x29, x30, [sp], #64
    1354:	d65f03c0 	ret

0000000000001358 <main>:
    1358:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    135c:	910003fd 	mov	x29, sp
    1360:	d0000000 	adrp	x0, 3000 <__FRAME_END__+0x378>
    1364:	f947f000 	ldr	x0, [x0, #4064]
    1368:	f9400001 	ldr	x1, [x0]
    136c:	f90017e1 	str	x1, [sp, #40]
    1370:	d2800001 	mov	x1, #0x0                   	// #0
    1374:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1378:	9124a000 	add	x0, x0, #0x928
    137c:	97fffe2d 	bl	c30 <printf@plt>
    1380:	d0000000 	adrp	x0, 3000 <__FRAME_END__+0x378>
    1384:	f947e800 	ldr	x0, [x0, #4048]
    1388:	f9400001 	ldr	x1, [x0]
    138c:	910063e0 	add	x0, sp, #0x18
    1390:	aa0103e2 	mov	x2, x1
    1394:	52800141 	mov	w1, #0xa                   	// #10
    1398:	97fffe2e 	bl	c50 <fgets@plt>
    139c:	f100001f 	cmp	x0, #0x0
    13a0:	54000800 	b.eq	14a0 <main+0x148>  // b.none
    13a4:	910063e2 	add	x2, sp, #0x18
    13a8:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    13ac:	91254001 	add	x1, x0, #0x950
    13b0:	aa0203e0 	mov	x0, x2
    13b4:	97fffe1b 	bl	c20 <strcspn@plt>
    13b8:	aa0003e1 	mov	x1, x0
    13bc:	910063e0 	add	x0, sp, #0x18
    13c0:	3821681f 	strb	wzr, [x0, x1]
    13c4:	910063e2 	add	x2, sp, #0x18
    13c8:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    13cc:	91256001 	add	x1, x0, #0x958
    13d0:	aa0203e0 	mov	x0, x2
    13d4:	97fffdff 	bl	bd0 <strcmp@plt>
    13d8:	7100001f 	cmp	w0, #0x0
    13dc:	54000121 	b.ne	1400 <main+0xa8>  // b.any
    13e0:	52800000 	mov	w0, #0x0                   	// #0
    13e4:	940000cc 	bl	1714 <bfx>
    13e8:	9400004f 	bl	1524 <touch_signature>
    13ec:	52800020 	mov	w0, #0x1                   	// #1
    13f0:	940000c9 	bl	1714 <bfx>
    13f4:	52800040 	mov	w0, #0x2                   	// #2
    13f8:	940000c7 	bl	1714 <bfx>
    13fc:	17ffffde 	b	1374 <main+0x1c>
    1400:	910063e2 	add	x2, sp, #0x18
    1404:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1408:	91258001 	add	x1, x0, #0x960
    140c:	aa0203e0 	mov	x0, x2
    1410:	97fffdf0 	bl	bd0 <strcmp@plt>
    1414:	7100001f 	cmp	w0, #0x0
    1418:	54000081 	b.ne	1428 <main+0xd0>  // b.any
    141c:	52800060 	mov	w0, #0x3                   	// #3
    1420:	940000bd 	bl	1714 <bfx>
    1424:	17ffffd4 	b	1374 <main+0x1c>
    1428:	910063e2 	add	x2, sp, #0x18
    142c:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1430:	9125a001 	add	x1, x0, #0x968
    1434:	aa0203e0 	mov	x0, x2
    1438:	97fffde6 	bl	bd0 <strcmp@plt>
    143c:	7100001f 	cmp	w0, #0x0
    1440:	54000081 	b.ne	1450 <main+0xf8>  // b.any
    1444:	52800080 	mov	w0, #0x4                   	// #4
    1448:	940000b3 	bl	1714 <bfx>
    144c:	17ffffca 	b	1374 <main+0x1c>
    1450:	910063e2 	add	x2, sp, #0x18
    1454:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1458:	9125c001 	add	x1, x0, #0x970
    145c:	aa0203e0 	mov	x0, x2
    1460:	97fffddc 	bl	bd0 <strcmp@plt>
    1464:	7100001f 	cmp	w0, #0x0
    1468:	540000a1 	b.ne	147c <main+0x124>  // b.any
    146c:	52800140 	mov	w0, #0xa                   	// #10
    1470:	97fffdf4 	bl	c40 <putchar@plt>
    1474:	97ffff40 	bl	1174 <lorem>
    1478:	17ffffbf 	b	1374 <main+0x1c>
    147c:	910063e0 	add	x0, sp, #0x18
    1480:	aa0003e1 	mov	x1, x0
    1484:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1488:	9125e000 	add	x0, x0, #0x978
    148c:	97fffde9 	bl	c30 <printf@plt>
    1490:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1494:	91264000 	add	x0, x0, #0x990
    1498:	97fffdca 	bl	bc0 <puts@plt>
    149c:	17ffffb6 	b	1374 <main+0x1c>
    14a0:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    14a4:	9126e000 	add	x0, x0, #0x9b8
    14a8:	97fffdc6 	bl	bc0 <puts@plt>
    14ac:	17ffffb2 	b	1374 <main+0x1c>

00000000000014b0 <get_full_signature_pattern>:
    14b0:	d10083ff 	sub	sp, sp, #0x20
    14b4:	f90007e0 	str	x0, [sp, #8]
    14b8:	39001fe1 	strb	w1, [sp, #7]
    14bc:	d0000000 	adrp	x0, 3000 <__FRAME_END__+0x378>
    14c0:	f947fc00 	ldr	x0, [x0, #4088]
    14c4:	f9000fe0 	str	x0, [sp, #24]
    14c8:	b90017ff 	str	wzr, [sp, #20]
    14cc:	1400000e 	b	1504 <get_full_signature_pattern+0x54>
    14d0:	b98017e0 	ldrsw	x0, [sp, #20]
    14d4:	d37ef400 	lsl	x0, x0, #2
    14d8:	f9400fe1 	ldr	x1, [sp, #24]
    14dc:	8b000021 	add	x1, x1, x0
    14e0:	b98017e0 	ldrsw	x0, [sp, #20]
    14e4:	d37ef400 	lsl	x0, x0, #2
    14e8:	f94007e2 	ldr	x2, [sp, #8]
    14ec:	8b000040 	add	x0, x2, x0
    14f0:	b9400021 	ldr	w1, [x1]
    14f4:	b9000001 	str	w1, [x0]
    14f8:	b94017e0 	ldr	w0, [sp, #20]
    14fc:	11000400 	add	w0, w0, #0x1
    1500:	b90017e0 	str	w0, [sp, #20]
    1504:	39401fe0 	ldrb	w0, [sp, #7]
    1508:	b94017e1 	ldr	w1, [sp, #20]
    150c:	6b00003f 	cmp	w1, w0
    1510:	54fffe0b 	b.lt	14d0 <get_full_signature_pattern+0x20>  // b.tstop
    1514:	d503201f 	nop
    1518:	d503201f 	nop
    151c:	910083ff 	add	sp, sp, #0x20
    1520:	d65f03c0 	ret

0000000000001524 <touch_signature>:
    1524:	d10043ff 	sub	sp, sp, #0x10
    1528:	d0000000 	adrp	x0, 3000 <__FRAME_END__+0x378>
    152c:	f947fc00 	ldr	x0, [x0, #4088]
    1530:	f90007e0 	str	x0, [sp, #8]
    1534:	f94007e0 	ldr	x0, [sp, #8]
    1538:	b9400000 	ldr	w0, [x0]
    153c:	b90007e0 	str	w0, [sp, #4]
    1540:	d503201f 	nop
    1544:	910043ff 	add	sp, sp, #0x10
    1548:	d65f03c0 	ret

000000000000154c <vetted_uint8_read>:
    154c:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    1550:	910003fd 	mov	x29, sp
    1554:	f9000fe0 	str	x0, [sp, #24]
    1558:	f9400fe0 	ldr	x0, [sp, #24]
    155c:	92402c00 	and	x0, x0, #0xfff
    1560:	9400003b 	bl	164c <bfx_data_offset>
    1564:	f9400fe0 	ldr	x0, [sp, #24]
    1568:	12001c00 	and	w0, w0, #0xff
    156c:	12001400 	and	w0, w0, #0x3f
    1570:	12001c00 	and	w0, w0, #0xff
    1574:	940003a3 	bl	2400 <vetted_read_8>
    1578:	3900bfe0 	strb	w0, [sp, #47]
    157c:	3940bfe0 	ldrb	w0, [sp, #47]
    1580:	a8c37bfd 	ldp	x29, x30, [sp], #48
    1584:	d65f03c0 	ret

0000000000001588 <vetted_uint16_read>:
    1588:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    158c:	910003fd 	mov	x29, sp
    1590:	f9000fe0 	str	x0, [sp, #24]
    1594:	f9400fe0 	ldr	x0, [sp, #24]
    1598:	92402c00 	and	x0, x0, #0xfff
    159c:	9400002c 	bl	164c <bfx_data_offset>
    15a0:	f9400fe0 	ldr	x0, [sp, #24]
    15a4:	12001c00 	and	w0, w0, #0xff
    15a8:	121f1000 	and	w0, w0, #0x3e
    15ac:	12001c00 	and	w0, w0, #0xff
    15b0:	940003a4 	bl	2440 <vetted_read_16>
    15b4:	79005fe0 	strh	w0, [sp, #46]
    15b8:	52800060 	mov	w0, #0x3                   	// #3
    15bc:	94000056 	bl	1714 <bfx>
    15c0:	79405fe0 	ldrh	w0, [sp, #46]
    15c4:	a8c37bfd 	ldp	x29, x30, [sp], #48
    15c8:	d65f03c0 	ret

00000000000015cc <vetted_uint32_read>:
    15cc:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    15d0:	910003fd 	mov	x29, sp
    15d4:	f9000fe0 	str	x0, [sp, #24]
    15d8:	f9400fe0 	ldr	x0, [sp, #24]
    15dc:	92402c00 	and	x0, x0, #0xfff
    15e0:	9400001b 	bl	164c <bfx_data_offset>
    15e4:	f9400fe0 	ldr	x0, [sp, #24]
    15e8:	12001c00 	and	w0, w0, #0xff
    15ec:	121e0c00 	and	w0, w0, #0x3c
    15f0:	12001c00 	and	w0, w0, #0xff
    15f4:	940003a3 	bl	2480 <vetted_read_32>
    15f8:	b9002fe0 	str	w0, [sp, #44]
    15fc:	b9402fe0 	ldr	w0, [sp, #44]
    1600:	a8c37bfd 	ldp	x29, x30, [sp], #48
    1604:	d65f03c0 	ret

0000000000001608 <vetted_uint64_read>:
    1608:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    160c:	910003fd 	mov	x29, sp
    1610:	f9000fe0 	str	x0, [sp, #24]
    1614:	f9400fe0 	ldr	x0, [sp, #24]
    1618:	92402c00 	and	x0, x0, #0xfff
    161c:	9400000c 	bl	164c <bfx_data_offset>
    1620:	f9400fe0 	ldr	x0, [sp, #24]
    1624:	12001c00 	and	w0, w0, #0xff
    1628:	121d0800 	and	w0, w0, #0x38
    162c:	12001c00 	and	w0, w0, #0xff
    1630:	940003a4 	bl	24c0 <vetted_read_64>
    1634:	f90017e0 	str	x0, [sp, #40]
    1638:	52800060 	mov	w0, #0x3                   	// #3
    163c:	94000036 	bl	1714 <bfx>
    1640:	f94017e0 	ldr	x0, [sp, #40]
    1644:	a8c37bfd 	ldp	x29, x30, [sp], #48
    1648:	d65f03c0 	ret

000000000000164c <bfx_data_offset>:
    164c:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    1650:	910003fd 	mov	x29, sp
    1654:	f9000fe0 	str	x0, [sp, #24]
    1658:	52b00020 	mov	w0, #0x80010000            	// #-2147418112
    165c:	b90023e0 	str	w0, [sp, #32]
    1660:	52820041 	mov	w1, #0x1002                	// #4098
    1664:	72a00201 	movk	w1, #0x10, lsl #16
    1668:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    166c:	91274000 	add	x0, x0, #0x9d0
    1670:	97fffd44 	bl	b80 <open@plt>
    1674:	b90027e0 	str	w0, [sp, #36]
    1678:	b94027e0 	ldr	w0, [sp, #36]
    167c:	3100041f 	cmn	w0, #0x1
    1680:	540000c1 	b.ne	1698 <bfx_data_offset+0x4c>  // b.any
    1684:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1688:	91278000 	add	x0, x0, #0x9e0
    168c:	97fffd29 	bl	b30 <perror@plt>
    1690:	52800020 	mov	w0, #0x1                   	// #1
    1694:	97fffd1f 	bl	b10 <exit@plt>
    1698:	b94023e0 	ldr	w0, [sp, #32]
    169c:	aa0003e5 	mov	x5, x0
    16a0:	b94027e4 	ldr	w4, [sp, #36]
    16a4:	52800023 	mov	w3, #0x1                   	// #1
    16a8:	52800062 	mov	w2, #0x3                   	// #3
    16ac:	d2802501 	mov	x1, #0x128                 	// #296
    16b0:	d2800000 	mov	x0, #0x0                   	// #0
    16b4:	97fffd4b 	bl	be0 <mmap@plt>
    16b8:	f90017e0 	str	x0, [sp, #40]
    16bc:	f94017e0 	ldr	x0, [sp, #40]
    16c0:	b100041f 	cmn	x0, #0x1
    16c4:	54000101 	b.ne	16e4 <bfx_data_offset+0x98>  // b.any
    16c8:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    16cc:	9127e000 	add	x0, x0, #0x9f8
    16d0:	97fffd18 	bl	b30 <perror@plt>
    16d4:	b94027e0 	ldr	w0, [sp, #36]
    16d8:	97fffd2e 	bl	b90 <close@plt>
    16dc:	52800020 	mov	w0, #0x1                   	// #1
    16e0:	97fffd0c 	bl	b10 <exit@plt>
    16e4:	f9400fe0 	ldr	x0, [sp, #24]
    16e8:	2a0003e1 	mov	w1, w0
    16ec:	f94017e0 	ldr	x0, [sp, #40]
    16f0:	b9012401 	str	w1, [x0, #292]
    16f4:	d2820001 	mov	x1, #0x1000                	// #4096
    16f8:	f94017e0 	ldr	x0, [sp, #40]
    16fc:	97fffd45 	bl	c10 <munmap@plt>
    1700:	b94027e0 	ldr	w0, [sp, #36]
    1704:	97fffd23 	bl	b90 <close@plt>
    1708:	d503201f 	nop
    170c:	a8c37bfd 	ldp	x29, x30, [sp], #48
    1710:	d65f03c0 	ret

0000000000001714 <bfx>:
    1714:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    1718:	910003fd 	mov	x29, sp
    171c:	39007fe0 	strb	w0, [sp, #31]
    1720:	52b00020 	mov	w0, #0x80010000            	// #-2147418112
    1724:	b90023e0 	str	w0, [sp, #32]
    1728:	52820041 	mov	w1, #0x1002                	// #4098
    172c:	72a00201 	movk	w1, #0x10, lsl #16
    1730:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1734:	91274000 	add	x0, x0, #0x9d0
    1738:	97fffd12 	bl	b80 <open@plt>
    173c:	b90027e0 	str	w0, [sp, #36]
    1740:	b94027e0 	ldr	w0, [sp, #36]
    1744:	3100041f 	cmn	w0, #0x1
    1748:	540000c1 	b.ne	1760 <bfx+0x4c>  // b.any
    174c:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1750:	91278000 	add	x0, x0, #0x9e0
    1754:	97fffcf7 	bl	b30 <perror@plt>
    1758:	52800020 	mov	w0, #0x1                   	// #1
    175c:	97fffced 	bl	b10 <exit@plt>
    1760:	b94023e0 	ldr	w0, [sp, #32]
    1764:	aa0003e5 	mov	x5, x0
    1768:	b94027e4 	ldr	w4, [sp, #36]
    176c:	52800023 	mov	w3, #0x1                   	// #1
    1770:	52800062 	mov	w2, #0x3                   	// #3
    1774:	d2802501 	mov	x1, #0x128                 	// #296
    1778:	d2800000 	mov	x0, #0x0                   	// #0
    177c:	97fffd19 	bl	be0 <mmap@plt>
    1780:	f90017e0 	str	x0, [sp, #40]
    1784:	f94017e0 	ldr	x0, [sp, #40]
    1788:	b100041f 	cmn	x0, #0x1
    178c:	54000101 	b.ne	17ac <bfx+0x98>  // b.any
    1790:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1794:	9127e000 	add	x0, x0, #0x9f8
    1798:	97fffce6 	bl	b30 <perror@plt>
    179c:	b94027e0 	ldr	w0, [sp, #36]
    17a0:	97fffcfc 	bl	b90 <close@plt>
    17a4:	52800020 	mov	w0, #0x1                   	// #1
    17a8:	97fffcda 	bl	b10 <exit@plt>
    17ac:	39407fe0 	ldrb	w0, [sp, #31]
    17b0:	7100101f 	cmp	w0, #0x4
    17b4:	54000920 	b.eq	18d8 <bfx+0x1c4>  // b.none
    17b8:	7100101f 	cmp	w0, #0x4
    17bc:	540009cc 	b.gt	18f4 <bfx+0x1e0>
    17c0:	71000c1f 	cmp	w0, #0x3
    17c4:	54000740 	b.eq	18ac <bfx+0x198>  // b.none
    17c8:	71000c1f 	cmp	w0, #0x3
    17cc:	5400094c 	b.gt	18f4 <bfx+0x1e0>
    17d0:	7100081f 	cmp	w0, #0x2
    17d4:	54000580 	b.eq	1884 <bfx+0x170>  // b.none
    17d8:	7100081f 	cmp	w0, #0x2
    17dc:	540008cc 	b.gt	18f4 <bfx+0x1e0>
    17e0:	7100001f 	cmp	w0, #0x0
    17e4:	54000080 	b.eq	17f4 <bfx+0xe0>  // b.none
    17e8:	7100041f 	cmp	w0, #0x1
    17ec:	54000880 	b.eq	18fc <bfx+0x1e8>  // b.none
    17f0:	14000041 	b	18f4 <bfx+0x1e0>
    17f4:	f94017e0 	ldr	x0, [sp, #40]
    17f8:	52800081 	mov	w1, #0x4                   	// #4
    17fc:	b900c001 	str	w1, [x0, #192]
    1800:	f94017e0 	ldr	x0, [sp, #40]
    1804:	5294aae1 	mov	w1, #0xa557                	// #42327
    1808:	72a750a1 	movk	w1, #0x3a85, lsl #16
    180c:	b9008001 	str	w1, [x0, #128]
    1810:	f94017e0 	ldr	x0, [sp, #40]
    1814:	529d6561 	mov	w1, #0xeb2b                	// #60203
    1818:	72a35061 	movk	w1, #0x1a83, lsl #16
    181c:	b9008401 	str	w1, [x0, #132]
    1820:	f94017e0 	ldr	x0, [sp, #40]
    1824:	5299be21 	mov	w1, #0xcdf1                	// #52721
    1828:	72b86321 	movk	w1, #0xc319, lsl #16
    182c:	b9008801 	str	w1, [x0, #136]
    1830:	f94017e0 	ldr	x0, [sp, #40]
    1834:	529760c1 	mov	w1, #0xbb06                	// #47878
    1838:	72b7d621 	movk	w1, #0xbeb1, lsl #16
    183c:	b9008c01 	str	w1, [x0, #140]
    1840:	f94017e0 	ldr	x0, [sp, #40]
    1844:	52a80001 	mov	w1, #0x40000000            	// #1073741824
    1848:	b9001c01 	str	w1, [x0, #28]
    184c:	f94017e0 	ldr	x0, [sp, #40]
    1850:	52800101 	mov	w1, #0x8                   	// #8
    1854:	b9002001 	str	w1, [x0, #32]
    1858:	f94017e0 	ldr	x0, [sp, #40]
    185c:	52800181 	mov	w1, #0xc                   	// #12
    1860:	b9001801 	str	w1, [x0, #24]
    1864:	f94017e0 	ldr	x0, [sp, #40]
    1868:	52804021 	mov	w1, #0x201                 	// #513
    186c:	72a03c01 	movk	w1, #0x1e0, lsl #16
    1870:	b9000001 	str	w1, [x0]
    1874:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    1878:	91282000 	add	x0, x0, #0xa08
    187c:	97fffcd1 	bl	bc0 <puts@plt>
    1880:	14000020 	b	1900 <bfx+0x1ec>
    1884:	d0000000 	adrp	x0, 3000 <__FRAME_END__+0x378>
    1888:	f947e400 	ldr	x0, [x0, #4040]
    188c:	12002c01 	and	w1, w0, #0xfff
    1890:	f94017e0 	ldr	x0, [sp, #40]
    1894:	b9001001 	str	w1, [x0, #16]
    1898:	f94017e0 	ldr	x0, [sp, #40]
    189c:	52804021 	mov	w1, #0x201                 	// #513
    18a0:	72a44001 	movk	w1, #0x2200, lsl #16
    18a4:	b9000001 	str	w1, [x0]
    18a8:	14000016 	b	1900 <bfx+0x1ec>
    18ac:	f94017e0 	ldr	x0, [sp, #40]
    18b0:	52804021 	mov	w1, #0x201                 	// #513
    18b4:	72a04801 	movk	w1, #0x240, lsl #16
    18b8:	b9000001 	str	w1, [x0]
    18bc:	d503201f 	nop
    18c0:	f94017e0 	ldr	x0, [sp, #40]
    18c4:	b9400400 	ldr	w0, [x0, #4]
    18c8:	120d0000 	and	w0, w0, #0x80000
    18cc:	7100001f 	cmp	w0, #0x0
    18d0:	54ffff80 	b.eq	18c0 <bfx+0x1ac>  // b.none
    18d4:	1400000b 	b	1900 <bfx+0x1ec>
    18d8:	f94017e0 	ldr	x0, [sp, #40]
    18dc:	52800021 	mov	w1, #0x1                   	// #1
    18e0:	b9000001 	str	w1, [x0]
    18e4:	b0000000 	adrp	x0, 2000 <SIGNATURE>
    18e8:	91286000 	add	x0, x0, #0xa18
    18ec:	97fffcb5 	bl	bc0 <puts@plt>
    18f0:	14000004 	b	1900 <bfx+0x1ec>
    18f4:	d503201f 	nop
    18f8:	14000002 	b	1900 <bfx+0x1ec>
    18fc:	d503201f 	nop
    1900:	d2820001 	mov	x1, #0x1000                	// #4096
    1904:	f94017e0 	ldr	x0, [sp, #40]
    1908:	97fffcc2 	bl	c10 <munmap@plt>
    190c:	b94027e0 	ldr	w0, [sp, #36]
    1910:	97fffca0 	bl	b90 <close@plt>
    1914:	d503201f 	nop
    1918:	a8c37bfd 	ldp	x29, x30, [sp], #48
    191c:	d65f03c0 	ret
    1920:	d503201f 	nop
    1924:	d503201f 	nop
    1928:	d503201f 	nop
    192c:	d503201f 	nop
    1930:	d503201f 	nop
    1934:	d503201f 	nop
    1938:	d503201f 	nop
    193c:	d503201f 	nop
    1940:	d503201f 	nop
    1944:	d503201f 	nop
    1948:	d503201f 	nop
    194c:	d503201f 	nop
    1950:	d503201f 	nop
    1954:	d503201f 	nop
    1958:	d503201f 	nop
    195c:	d503201f 	nop
    1960:	d503201f 	nop
    1964:	d503201f 	nop
    1968:	d503201f 	nop
    196c:	d503201f 	nop
    1970:	d503201f 	nop
    1974:	d503201f 	nop
    1978:	d503201f 	nop
    197c:	d503201f 	nop
    1980:	d503201f 	nop
    1984:	d503201f 	nop
    1988:	d503201f 	nop
    198c:	d503201f 	nop
    1990:	d503201f 	nop
    1994:	d503201f 	nop
    1998:	d503201f 	nop
    199c:	d503201f 	nop
    19a0:	d503201f 	nop
    19a4:	d503201f 	nop
    19a8:	d503201f 	nop
    19ac:	d503201f 	nop
    19b0:	d503201f 	nop
    19b4:	d503201f 	nop
    19b8:	d503201f 	nop
    19bc:	d503201f 	nop
    19c0:	d503201f 	nop
    19c4:	d503201f 	nop
    19c8:	d503201f 	nop
    19cc:	d503201f 	nop
    19d0:	d503201f 	nop
    19d4:	d503201f 	nop
    19d8:	d503201f 	nop
    19dc:	d503201f 	nop
    19e0:	d503201f 	nop
    19e4:	d503201f 	nop
    19e8:	d503201f 	nop
    19ec:	d503201f 	nop
    19f0:	d503201f 	nop
    19f4:	d503201f 	nop
    19f8:	d503201f 	nop
    19fc:	d503201f 	nop
    1a00:	d503201f 	nop
    1a04:	d503201f 	nop
    1a08:	d503201f 	nop
    1a0c:	d503201f 	nop
    1a10:	d503201f 	nop
    1a14:	d503201f 	nop
    1a18:	d503201f 	nop
    1a1c:	d503201f 	nop
    1a20:	d503201f 	nop
    1a24:	d503201f 	nop
    1a28:	d503201f 	nop
    1a2c:	d503201f 	nop
    1a30:	d503201f 	nop
    1a34:	d503201f 	nop
    1a38:	d503201f 	nop
    1a3c:	d503201f 	nop
    1a40:	d503201f 	nop
    1a44:	d503201f 	nop
    1a48:	d503201f 	nop
    1a4c:	d503201f 	nop
    1a50:	d503201f 	nop
    1a54:	d503201f 	nop
    1a58:	d503201f 	nop
    1a5c:	d503201f 	nop
    1a60:	d503201f 	nop
    1a64:	d503201f 	nop
    1a68:	d503201f 	nop
    1a6c:	d503201f 	nop
    1a70:	d503201f 	nop
    1a74:	d503201f 	nop
    1a78:	d503201f 	nop
    1a7c:	d503201f 	nop
    1a80:	d503201f 	nop
    1a84:	d503201f 	nop
    1a88:	d503201f 	nop
    1a8c:	d503201f 	nop
    1a90:	d503201f 	nop
    1a94:	d503201f 	nop
    1a98:	d503201f 	nop
    1a9c:	d503201f 	nop
    1aa0:	d503201f 	nop
    1aa4:	d503201f 	nop
    1aa8:	d503201f 	nop
    1aac:	d503201f 	nop
    1ab0:	d503201f 	nop
    1ab4:	d503201f 	nop
    1ab8:	d503201f 	nop
    1abc:	d503201f 	nop
    1ac0:	d503201f 	nop
    1ac4:	d503201f 	nop
    1ac8:	d503201f 	nop
    1acc:	d503201f 	nop
    1ad0:	d503201f 	nop
    1ad4:	d503201f 	nop
    1ad8:	d503201f 	nop
    1adc:	d503201f 	nop
    1ae0:	d503201f 	nop
    1ae4:	d503201f 	nop
    1ae8:	d503201f 	nop
    1aec:	d503201f 	nop
    1af0:	d503201f 	nop
    1af4:	d503201f 	nop
    1af8:	d503201f 	nop
    1afc:	d503201f 	nop
    1b00:	d503201f 	nop
    1b04:	d503201f 	nop
    1b08:	d503201f 	nop
    1b0c:	d503201f 	nop
    1b10:	d503201f 	nop
    1b14:	d503201f 	nop
    1b18:	d503201f 	nop
    1b1c:	d503201f 	nop
    1b20:	d503201f 	nop
    1b24:	d503201f 	nop
    1b28:	d503201f 	nop
    1b2c:	d503201f 	nop
    1b30:	d503201f 	nop
    1b34:	d503201f 	nop
    1b38:	d503201f 	nop
    1b3c:	d503201f 	nop
    1b40:	d503201f 	nop
    1b44:	d503201f 	nop
    1b48:	d503201f 	nop
    1b4c:	d503201f 	nop
    1b50:	d503201f 	nop
    1b54:	d503201f 	nop
    1b58:	d503201f 	nop
    1b5c:	d503201f 	nop
    1b60:	d503201f 	nop
    1b64:	d503201f 	nop
    1b68:	d503201f 	nop
    1b6c:	d503201f 	nop
    1b70:	d503201f 	nop
    1b74:	d503201f 	nop
    1b78:	d503201f 	nop
    1b7c:	d503201f 	nop
    1b80:	d503201f 	nop
    1b84:	d503201f 	nop
    1b88:	d503201f 	nop
    1b8c:	d503201f 	nop
    1b90:	d503201f 	nop
    1b94:	d503201f 	nop
    1b98:	d503201f 	nop
    1b9c:	d503201f 	nop
    1ba0:	d503201f 	nop
    1ba4:	d503201f 	nop
    1ba8:	d503201f 	nop
    1bac:	d503201f 	nop
    1bb0:	d503201f 	nop
    1bb4:	d503201f 	nop
    1bb8:	d503201f 	nop
    1bbc:	d503201f 	nop
    1bc0:	d503201f 	nop
    1bc4:	d503201f 	nop
    1bc8:	d503201f 	nop
    1bcc:	d503201f 	nop
    1bd0:	d503201f 	nop
    1bd4:	d503201f 	nop
    1bd8:	d503201f 	nop
    1bdc:	d503201f 	nop
    1be0:	d503201f 	nop
    1be4:	d503201f 	nop
    1be8:	d503201f 	nop
    1bec:	d503201f 	nop
    1bf0:	d503201f 	nop
    1bf4:	d503201f 	nop
    1bf8:	d503201f 	nop
    1bfc:	d503201f 	nop
    1c00:	d503201f 	nop
    1c04:	d503201f 	nop
    1c08:	d503201f 	nop
    1c0c:	d503201f 	nop
    1c10:	d503201f 	nop
    1c14:	d503201f 	nop
    1c18:	d503201f 	nop
    1c1c:	d503201f 	nop
    1c20:	d503201f 	nop
    1c24:	d503201f 	nop
    1c28:	d503201f 	nop
    1c2c:	d503201f 	nop
    1c30:	d503201f 	nop
    1c34:	d503201f 	nop
    1c38:	d503201f 	nop
    1c3c:	d503201f 	nop
    1c40:	d503201f 	nop
    1c44:	d503201f 	nop
    1c48:	d503201f 	nop
    1c4c:	d503201f 	nop
    1c50:	d503201f 	nop
    1c54:	d503201f 	nop
    1c58:	d503201f 	nop
    1c5c:	d503201f 	nop
    1c60:	d503201f 	nop
    1c64:	d503201f 	nop
    1c68:	d503201f 	nop
    1c6c:	d503201f 	nop
    1c70:	d503201f 	nop
    1c74:	d503201f 	nop
    1c78:	d503201f 	nop
    1c7c:	d503201f 	nop
    1c80:	d503201f 	nop
    1c84:	d503201f 	nop
    1c88:	d503201f 	nop
    1c8c:	d503201f 	nop
    1c90:	d503201f 	nop
    1c94:	d503201f 	nop
    1c98:	d503201f 	nop
    1c9c:	d503201f 	nop
    1ca0:	d503201f 	nop
    1ca4:	d503201f 	nop
    1ca8:	d503201f 	nop
    1cac:	d503201f 	nop
    1cb0:	d503201f 	nop
    1cb4:	d503201f 	nop
    1cb8:	d503201f 	nop
    1cbc:	d503201f 	nop
    1cc0:	d503201f 	nop
    1cc4:	d503201f 	nop
    1cc8:	d503201f 	nop
    1ccc:	d503201f 	nop
    1cd0:	d503201f 	nop
    1cd4:	d503201f 	nop
    1cd8:	d503201f 	nop
    1cdc:	d503201f 	nop
    1ce0:	d503201f 	nop
    1ce4:	d503201f 	nop
    1ce8:	d503201f 	nop
    1cec:	d503201f 	nop
    1cf0:	d503201f 	nop
    1cf4:	d503201f 	nop
    1cf8:	d503201f 	nop
    1cfc:	d503201f 	nop
    1d00:	d503201f 	nop
    1d04:	d503201f 	nop
    1d08:	d503201f 	nop
    1d0c:	d503201f 	nop
    1d10:	d503201f 	nop
    1d14:	d503201f 	nop
    1d18:	d503201f 	nop
    1d1c:	d503201f 	nop
    1d20:	d503201f 	nop
    1d24:	d503201f 	nop
    1d28:	d503201f 	nop
    1d2c:	d503201f 	nop
    1d30:	d503201f 	nop
    1d34:	d503201f 	nop
    1d38:	d503201f 	nop
    1d3c:	d503201f 	nop
    1d40:	d503201f 	nop
    1d44:	d503201f 	nop
    1d48:	d503201f 	nop
    1d4c:	d503201f 	nop
    1d50:	d503201f 	nop
    1d54:	d503201f 	nop
    1d58:	d503201f 	nop
    1d5c:	d503201f 	nop
    1d60:	d503201f 	nop
    1d64:	d503201f 	nop
    1d68:	d503201f 	nop
    1d6c:	d503201f 	nop
    1d70:	d503201f 	nop
    1d74:	d503201f 	nop
    1d78:	d503201f 	nop
    1d7c:	d503201f 	nop
    1d80:	d503201f 	nop
    1d84:	d503201f 	nop
    1d88:	d503201f 	nop
    1d8c:	d503201f 	nop
    1d90:	d503201f 	nop
    1d94:	d503201f 	nop
    1d98:	d503201f 	nop
    1d9c:	d503201f 	nop
    1da0:	d503201f 	nop
    1da4:	d503201f 	nop
    1da8:	d503201f 	nop
    1dac:	d503201f 	nop
    1db0:	d503201f 	nop
    1db4:	d503201f 	nop
    1db8:	d503201f 	nop
    1dbc:	d503201f 	nop
    1dc0:	d503201f 	nop
    1dc4:	d503201f 	nop
    1dc8:	d503201f 	nop
    1dcc:	d503201f 	nop
    1dd0:	d503201f 	nop
    1dd4:	d503201f 	nop
    1dd8:	d503201f 	nop
    1ddc:	d503201f 	nop
    1de0:	d503201f 	nop
    1de4:	d503201f 	nop
    1de8:	d503201f 	nop
    1dec:	d503201f 	nop
    1df0:	d503201f 	nop
    1df4:	d503201f 	nop
    1df8:	d503201f 	nop
    1dfc:	d503201f 	nop
    1e00:	d503201f 	nop
    1e04:	d503201f 	nop
    1e08:	d503201f 	nop
    1e0c:	d503201f 	nop
    1e10:	d503201f 	nop
    1e14:	d503201f 	nop
    1e18:	d503201f 	nop
    1e1c:	d503201f 	nop
    1e20:	d503201f 	nop
    1e24:	d503201f 	nop
    1e28:	d503201f 	nop
    1e2c:	d503201f 	nop
    1e30:	d503201f 	nop
    1e34:	d503201f 	nop
    1e38:	d503201f 	nop
    1e3c:	d503201f 	nop
    1e40:	d503201f 	nop
    1e44:	d503201f 	nop
    1e48:	d503201f 	nop
    1e4c:	d503201f 	nop
    1e50:	d503201f 	nop
    1e54:	d503201f 	nop
    1e58:	d503201f 	nop
    1e5c:	d503201f 	nop
    1e60:	d503201f 	nop
    1e64:	d503201f 	nop
    1e68:	d503201f 	nop
    1e6c:	d503201f 	nop
    1e70:	d503201f 	nop
    1e74:	d503201f 	nop
    1e78:	d503201f 	nop
    1e7c:	d503201f 	nop
    1e80:	d503201f 	nop
    1e84:	d503201f 	nop
    1e88:	d503201f 	nop
    1e8c:	d503201f 	nop
    1e90:	d503201f 	nop
    1e94:	d503201f 	nop
    1e98:	d503201f 	nop
    1e9c:	d503201f 	nop
    1ea0:	d503201f 	nop
    1ea4:	d503201f 	nop
    1ea8:	d503201f 	nop
    1eac:	d503201f 	nop
    1eb0:	d503201f 	nop
    1eb4:	d503201f 	nop
    1eb8:	d503201f 	nop
    1ebc:	d503201f 	nop
    1ec0:	d503201f 	nop
    1ec4:	d503201f 	nop
    1ec8:	d503201f 	nop
    1ecc:	d503201f 	nop
    1ed0:	d503201f 	nop
    1ed4:	d503201f 	nop
    1ed8:	d503201f 	nop
    1edc:	d503201f 	nop
    1ee0:	d503201f 	nop
    1ee4:	d503201f 	nop
    1ee8:	d503201f 	nop
    1eec:	d503201f 	nop
    1ef0:	d503201f 	nop
    1ef4:	d503201f 	nop
    1ef8:	d503201f 	nop
    1efc:	d503201f 	nop
    1f00:	d503201f 	nop
    1f04:	d503201f 	nop
    1f08:	d503201f 	nop
    1f0c:	d503201f 	nop
    1f10:	d503201f 	nop
    1f14:	d503201f 	nop
    1f18:	d503201f 	nop
    1f1c:	d503201f 	nop
    1f20:	d503201f 	nop
    1f24:	d503201f 	nop
    1f28:	d503201f 	nop
    1f2c:	d503201f 	nop
    1f30:	d503201f 	nop
    1f34:	d503201f 	nop
    1f38:	d503201f 	nop
    1f3c:	d503201f 	nop
    1f40:	d503201f 	nop
    1f44:	d503201f 	nop
    1f48:	d503201f 	nop
    1f4c:	d503201f 	nop
    1f50:	d503201f 	nop
    1f54:	d503201f 	nop
    1f58:	d503201f 	nop
    1f5c:	d503201f 	nop
    1f60:	d503201f 	nop
    1f64:	d503201f 	nop
    1f68:	d503201f 	nop
    1f6c:	d503201f 	nop
    1f70:	d503201f 	nop
    1f74:	d503201f 	nop
    1f78:	d503201f 	nop
    1f7c:	d503201f 	nop
    1f80:	d503201f 	nop
    1f84:	d503201f 	nop
    1f88:	d503201f 	nop
    1f8c:	d503201f 	nop
    1f90:	d503201f 	nop
    1f94:	d503201f 	nop
    1f98:	d503201f 	nop
    1f9c:	d503201f 	nop
    1fa0:	d503201f 	nop
    1fa4:	d503201f 	nop
    1fa8:	d503201f 	nop
    1fac:	d503201f 	nop
    1fb0:	d503201f 	nop
    1fb4:	d503201f 	nop
    1fb8:	d503201f 	nop
    1fbc:	d503201f 	nop
    1fc0:	d503201f 	nop
    1fc4:	d503201f 	nop
    1fc8:	d503201f 	nop
    1fcc:	d503201f 	nop
    1fd0:	d503201f 	nop
    1fd4:	d503201f 	nop
    1fd8:	d503201f 	nop
    1fdc:	d503201f 	nop
    1fe0:	d503201f 	nop
    1fe4:	d503201f 	nop
    1fe8:	d503201f 	nop
    1fec:	d503201f 	nop
    1ff0:	d503201f 	nop
    1ff4:	d503201f 	nop
    1ff8:	d503201f 	nop
    1ffc:	d503201f 	nop

0000000000002000 <SIGNATURE>:
    2000:	3a85a557 	.word	0x3a85a557
    2004:	1a83eb2b 	.word	0x1a83eb2b
    2008:	c319cdf1 	.word	0xc319cdf1
    200c:	beb1bb06 	.word	0xbeb1bb06
    2010:	d503201f 	nop
    2014:	d503201f 	nop
    2018:	d503201f 	nop
    201c:	d503201f 	nop
    2020:	d503201f 	nop
    2024:	d503201f 	nop
    2028:	d503201f 	nop
    202c:	d503201f 	nop
    2030:	d503201f 	nop
    2034:	d503201f 	nop
    2038:	d503201f 	nop
    203c:	d503201f 	nop
    2040:	d503201f 	nop
    2044:	d503201f 	nop
    2048:	d503201f 	nop
    204c:	d503201f 	nop
    2050:	d503201f 	nop
    2054:	d503201f 	nop
    2058:	d503201f 	nop
    205c:	d503201f 	nop
    2060:	d503201f 	nop
    2064:	d503201f 	nop
    2068:	d503201f 	nop
    206c:	d503201f 	nop
    2070:	d503201f 	nop
    2074:	d503201f 	nop
    2078:	d503201f 	nop
    207c:	d503201f 	nop
    2080:	d503201f 	nop
    2084:	d503201f 	nop
    2088:	d503201f 	nop
    208c:	d503201f 	nop
    2090:	d503201f 	nop
    2094:	d503201f 	nop
    2098:	d503201f 	nop
    209c:	d503201f 	nop
    20a0:	d503201f 	nop
    20a4:	d503201f 	nop
    20a8:	d503201f 	nop
    20ac:	d503201f 	nop
    20b0:	d503201f 	nop
    20b4:	d503201f 	nop
    20b8:	d503201f 	nop
    20bc:	d503201f 	nop
    20c0:	d503201f 	nop
    20c4:	d503201f 	nop
    20c8:	d503201f 	nop
    20cc:	d503201f 	nop
    20d0:	d503201f 	nop
    20d4:	d503201f 	nop
    20d8:	d503201f 	nop
    20dc:	d503201f 	nop
    20e0:	d503201f 	nop
    20e4:	d503201f 	nop
    20e8:	d503201f 	nop
    20ec:	d503201f 	nop
    20f0:	d503201f 	nop
    20f4:	d503201f 	nop
    20f8:	d503201f 	nop
    20fc:	d503201f 	nop
    2100:	d503201f 	nop
    2104:	d503201f 	nop
    2108:	d503201f 	nop
    210c:	d503201f 	nop
    2110:	d503201f 	nop
    2114:	d503201f 	nop
    2118:	d503201f 	nop
    211c:	d503201f 	nop
    2120:	d503201f 	nop
    2124:	d503201f 	nop
    2128:	d503201f 	nop
    212c:	d503201f 	nop
    2130:	d503201f 	nop
    2134:	d503201f 	nop
    2138:	d503201f 	nop
    213c:	d503201f 	nop
    2140:	d503201f 	nop
    2144:	d503201f 	nop
    2148:	d503201f 	nop
    214c:	d503201f 	nop
    2150:	d503201f 	nop
    2154:	d503201f 	nop
    2158:	d503201f 	nop
    215c:	d503201f 	nop
    2160:	d503201f 	nop
    2164:	d503201f 	nop
    2168:	d503201f 	nop
    216c:	d503201f 	nop
    2170:	d503201f 	nop
    2174:	d503201f 	nop
    2178:	d503201f 	nop
    217c:	d503201f 	nop
    2180:	d503201f 	nop
    2184:	d503201f 	nop
    2188:	d503201f 	nop
    218c:	d503201f 	nop
    2190:	d503201f 	nop
    2194:	d503201f 	nop
    2198:	d503201f 	nop
    219c:	d503201f 	nop
    21a0:	d503201f 	nop
    21a4:	d503201f 	nop
    21a8:	d503201f 	nop
    21ac:	d503201f 	nop
    21b0:	d503201f 	nop
    21b4:	d503201f 	nop
    21b8:	d503201f 	nop
    21bc:	d503201f 	nop
    21c0:	d503201f 	nop
    21c4:	d503201f 	nop
    21c8:	d503201f 	nop
    21cc:	d503201f 	nop
    21d0:	d503201f 	nop
    21d4:	d503201f 	nop
    21d8:	d503201f 	nop
    21dc:	d503201f 	nop
    21e0:	d503201f 	nop
    21e4:	d503201f 	nop
    21e8:	d503201f 	nop
    21ec:	d503201f 	nop
    21f0:	d503201f 	nop
    21f4:	d503201f 	nop
    21f8:	d503201f 	nop
    21fc:	d503201f 	nop
    2200:	d503201f 	nop
    2204:	d503201f 	nop
    2208:	d503201f 	nop
    220c:	d503201f 	nop
    2210:	d503201f 	nop
    2214:	d503201f 	nop
    2218:	d503201f 	nop
    221c:	d503201f 	nop
    2220:	d503201f 	nop
    2224:	d503201f 	nop
    2228:	d503201f 	nop
    222c:	d503201f 	nop
    2230:	d503201f 	nop
    2234:	d503201f 	nop
    2238:	d503201f 	nop
    223c:	d503201f 	nop
    2240:	d503201f 	nop
    2244:	d503201f 	nop
    2248:	d503201f 	nop
    224c:	d503201f 	nop
    2250:	d503201f 	nop
    2254:	d503201f 	nop
    2258:	d503201f 	nop
    225c:	d503201f 	nop
    2260:	d503201f 	nop
    2264:	d503201f 	nop
    2268:	d503201f 	nop
    226c:	d503201f 	nop
    2270:	d503201f 	nop
    2274:	d503201f 	nop
    2278:	d503201f 	nop
    227c:	d503201f 	nop
    2280:	d503201f 	nop
    2284:	d503201f 	nop
    2288:	d503201f 	nop
    228c:	d503201f 	nop
    2290:	d503201f 	nop
    2294:	d503201f 	nop
    2298:	d503201f 	nop
    229c:	d503201f 	nop
    22a0:	d503201f 	nop
    22a4:	d503201f 	nop
    22a8:	d503201f 	nop
    22ac:	d503201f 	nop
    22b0:	d503201f 	nop
    22b4:	d503201f 	nop
    22b8:	d503201f 	nop
    22bc:	d503201f 	nop
    22c0:	d503201f 	nop
    22c4:	d503201f 	nop
    22c8:	d503201f 	nop
    22cc:	d503201f 	nop
    22d0:	d503201f 	nop
    22d4:	d503201f 	nop
    22d8:	d503201f 	nop
    22dc:	d503201f 	nop
    22e0:	d503201f 	nop
    22e4:	d503201f 	nop
    22e8:	d503201f 	nop
    22ec:	d503201f 	nop
    22f0:	d503201f 	nop
    22f4:	d503201f 	nop
    22f8:	d503201f 	nop
    22fc:	d503201f 	nop
    2300:	d503201f 	nop
    2304:	d503201f 	nop
    2308:	d503201f 	nop
    230c:	d503201f 	nop
    2310:	d503201f 	nop
    2314:	d503201f 	nop
    2318:	d503201f 	nop
    231c:	d503201f 	nop
    2320:	d503201f 	nop
    2324:	d503201f 	nop
    2328:	d503201f 	nop
    232c:	d503201f 	nop
    2330:	d503201f 	nop
    2334:	d503201f 	nop
    2338:	d503201f 	nop
    233c:	d503201f 	nop
    2340:	d503201f 	nop
    2344:	d503201f 	nop
    2348:	d503201f 	nop
    234c:	d503201f 	nop
    2350:	d503201f 	nop
    2354:	d503201f 	nop
    2358:	d503201f 	nop
    235c:	d503201f 	nop
    2360:	d503201f 	nop
    2364:	d503201f 	nop
    2368:	d503201f 	nop
    236c:	d503201f 	nop
    2370:	d503201f 	nop
    2374:	d503201f 	nop
    2378:	d503201f 	nop
    237c:	d503201f 	nop
    2380:	d503201f 	nop
    2384:	d503201f 	nop
    2388:	d503201f 	nop
    238c:	d503201f 	nop
    2390:	d503201f 	nop
    2394:	d503201f 	nop
    2398:	d503201f 	nop
    239c:	d503201f 	nop
    23a0:	d503201f 	nop
    23a4:	d503201f 	nop
    23a8:	d503201f 	nop
    23ac:	d503201f 	nop
    23b0:	d503201f 	nop
    23b4:	d503201f 	nop
    23b8:	d503201f 	nop
    23bc:	d503201f 	nop
    23c0:	d503201f 	nop
    23c4:	d503201f 	nop
    23c8:	d503201f 	nop
    23cc:	d503201f 	nop
    23d0:	d503201f 	nop
    23d4:	d503201f 	nop
    23d8:	d503201f 	nop
    23dc:	d503201f 	nop
    23e0:	d503201f 	nop
    23e4:	d503201f 	nop
    23e8:	d503201f 	nop
    23ec:	d503201f 	nop
    23f0:	d503201f 	nop
    23f4:	d503201f 	nop
    23f8:	d503201f 	nop
    23fc:	d503201f 	nop

0000000000002400 <vetted_read_8>:
    2400:	58002201 	ldr	x1, 2840 <END_POOL>
    2404:	8b204021 	add	x1, x1, w0, uxtw
    2408:	39400020 	ldrb	w0, [x1]
    240c:	d65f03c0 	ret
    2410:	3a85a557 	.word	0x3a85a557
    2414:	1a83eb2b 	.word	0x1a83eb2b
    2418:	c319cdf1 	.word	0xc319cdf1
    241c:	beb1bb06 	.word	0xbeb1bb06
    2420:	d503201f 	nop
    2424:	d503201f 	nop
    2428:	d503201f 	nop
    242c:	d503201f 	nop
    2430:	d503201f 	nop
    2434:	d503201f 	nop
    2438:	d503201f 	nop
    243c:	d503201f 	nop

0000000000002440 <vetted_read_16>:
    2440:	58002001 	ldr	x1, 2840 <END_POOL>
    2444:	8b204021 	add	x1, x1, w0, uxtw
    2448:	79400020 	ldrh	w0, [x1]
    244c:	d65f03c0 	ret
    2450:	3a85a557 	.word	0x3a85a557
    2454:	1a83eb2b 	.word	0x1a83eb2b
    2458:	c319cdf1 	.word	0xc319cdf1
    245c:	beb1bb06 	.word	0xbeb1bb06
    2460:	d503201f 	nop
    2464:	d503201f 	nop
    2468:	d503201f 	nop
    246c:	d503201f 	nop
    2470:	d503201f 	nop
    2474:	d503201f 	nop
    2478:	d503201f 	nop
    247c:	d503201f 	nop

0000000000002480 <vetted_read_32>:
    2480:	58001e01 	ldr	x1, 2840 <END_POOL>
    2484:	8b204021 	add	x1, x1, w0, uxtw
    2488:	b9400020 	ldr	w0, [x1]
    248c:	d65f03c0 	ret
    2490:	3a85a557 	.word	0x3a85a557
    2494:	1a83eb2b 	.word	0x1a83eb2b
    2498:	c319cdf1 	.word	0xc319cdf1
    249c:	beb1bb06 	.word	0xbeb1bb06
    24a0:	d503201f 	nop
    24a4:	d503201f 	nop
    24a8:	d503201f 	nop
    24ac:	d503201f 	nop
    24b0:	d503201f 	nop
    24b4:	d503201f 	nop
    24b8:	d503201f 	nop
    24bc:	d503201f 	nop

00000000000024c0 <vetted_read_64>:
    24c0:	58001c01 	ldr	x1, 2840 <END_POOL>
    24c4:	8b204021 	add	x1, x1, w0, uxtw
    24c8:	f9400020 	ldr	x0, [x1]
    24cc:	d65f03c0 	ret
    24d0:	3a85a557 	.word	0x3a85a557
    24d4:	1a83eb2b 	.word	0x1a83eb2b
    24d8:	c319cdf1 	.word	0xc319cdf1
    24dc:	beb1bb06 	.word	0xbeb1bb06
    24e0:	d503201f 	nop
    24e4:	d503201f 	nop
    24e8:	d503201f 	nop
    24ec:	d503201f 	nop
    24f0:	d503201f 	nop
    24f4:	d503201f 	nop
    24f8:	d503201f 	nop
    24fc:	d503201f 	nop
    2500:	d503201f 	nop
    2504:	d503201f 	nop
    2508:	d503201f 	nop
    250c:	d503201f 	nop
    2510:	d503201f 	nop
    2514:	d503201f 	nop
    2518:	d503201f 	nop
    251c:	d503201f 	nop
    2520:	d503201f 	nop
    2524:	d503201f 	nop
    2528:	d503201f 	nop
    252c:	d503201f 	nop
    2530:	d503201f 	nop
    2534:	d503201f 	nop
    2538:	d503201f 	nop
    253c:	d503201f 	nop
    2540:	d503201f 	nop
    2544:	d503201f 	nop
    2548:	d503201f 	nop
    254c:	d503201f 	nop
    2550:	d503201f 	nop
    2554:	d503201f 	nop
    2558:	d503201f 	nop
    255c:	d503201f 	nop
    2560:	d503201f 	nop
    2564:	d503201f 	nop
    2568:	d503201f 	nop
    256c:	d503201f 	nop
    2570:	d503201f 	nop
    2574:	d503201f 	nop
    2578:	d503201f 	nop
    257c:	d503201f 	nop
    2580:	d503201f 	nop
    2584:	d503201f 	nop
    2588:	d503201f 	nop
    258c:	d503201f 	nop
    2590:	d503201f 	nop
    2594:	d503201f 	nop
    2598:	d503201f 	nop
    259c:	d503201f 	nop
    25a0:	d503201f 	nop
    25a4:	d503201f 	nop
    25a8:	d503201f 	nop
    25ac:	d503201f 	nop
    25b0:	d503201f 	nop
    25b4:	d503201f 	nop
    25b8:	d503201f 	nop
    25bc:	d503201f 	nop
    25c0:	d503201f 	nop
    25c4:	d503201f 	nop
    25c8:	d503201f 	nop
    25cc:	d503201f 	nop
    25d0:	d503201f 	nop
    25d4:	d503201f 	nop
    25d8:	d503201f 	nop
    25dc:	d503201f 	nop
    25e0:	d503201f 	nop
    25e4:	d503201f 	nop
    25e8:	d503201f 	nop
    25ec:	d503201f 	nop
    25f0:	d503201f 	nop
    25f4:	d503201f 	nop
    25f8:	d503201f 	nop
    25fc:	d503201f 	nop
    2600:	d503201f 	nop
    2604:	d503201f 	nop
    2608:	d503201f 	nop
    260c:	d503201f 	nop
    2610:	d503201f 	nop
    2614:	d503201f 	nop
    2618:	d503201f 	nop
    261c:	d503201f 	nop
    2620:	d503201f 	nop
    2624:	d503201f 	nop
    2628:	d503201f 	nop
    262c:	d503201f 	nop
    2630:	d503201f 	nop
    2634:	d503201f 	nop
    2638:	d503201f 	nop
    263c:	d503201f 	nop
    2640:	d503201f 	nop
    2644:	d503201f 	nop
    2648:	d503201f 	nop
    264c:	d503201f 	nop
    2650:	d503201f 	nop
    2654:	d503201f 	nop
    2658:	d503201f 	nop
    265c:	d503201f 	nop
    2660:	d503201f 	nop
    2664:	d503201f 	nop
    2668:	d503201f 	nop
    266c:	d503201f 	nop
    2670:	d503201f 	nop
    2674:	d503201f 	nop
    2678:	d503201f 	nop
    267c:	d503201f 	nop
    2680:	d503201f 	nop
    2684:	d503201f 	nop
    2688:	d503201f 	nop
    268c:	d503201f 	nop
    2690:	d503201f 	nop
    2694:	d503201f 	nop
    2698:	d503201f 	nop
    269c:	d503201f 	nop
    26a0:	d503201f 	nop
    26a4:	d503201f 	nop
    26a8:	d503201f 	nop
    26ac:	d503201f 	nop
    26b0:	d503201f 	nop
    26b4:	d503201f 	nop
    26b8:	d503201f 	nop
    26bc:	d503201f 	nop
    26c0:	d503201f 	nop
    26c4:	d503201f 	nop
    26c8:	d503201f 	nop
    26cc:	d503201f 	nop
    26d0:	d503201f 	nop
    26d4:	d503201f 	nop
    26d8:	d503201f 	nop
    26dc:	d503201f 	nop
    26e0:	d503201f 	nop
    26e4:	d503201f 	nop
    26e8:	d503201f 	nop
    26ec:	d503201f 	nop
    26f0:	d503201f 	nop
    26f4:	d503201f 	nop
    26f8:	d503201f 	nop
    26fc:	d503201f 	nop
    2700:	d503201f 	nop
    2704:	d503201f 	nop
    2708:	d503201f 	nop
    270c:	d503201f 	nop
    2710:	d503201f 	nop
    2714:	d503201f 	nop
    2718:	d503201f 	nop
    271c:	d503201f 	nop
    2720:	d503201f 	nop
    2724:	d503201f 	nop
    2728:	d503201f 	nop
    272c:	d503201f 	nop
    2730:	d503201f 	nop
    2734:	d503201f 	nop
    2738:	d503201f 	nop
    273c:	d503201f 	nop
    2740:	d503201f 	nop
    2744:	d503201f 	nop
    2748:	d503201f 	nop
    274c:	d503201f 	nop
    2750:	d503201f 	nop
    2754:	d503201f 	nop
    2758:	d503201f 	nop
    275c:	d503201f 	nop
    2760:	d503201f 	nop
    2764:	d503201f 	nop
    2768:	d503201f 	nop
    276c:	d503201f 	nop
    2770:	d503201f 	nop
    2774:	d503201f 	nop
    2778:	d503201f 	nop
    277c:	d503201f 	nop
    2780:	d503201f 	nop
    2784:	d503201f 	nop
    2788:	d503201f 	nop
    278c:	d503201f 	nop
    2790:	d503201f 	nop
    2794:	d503201f 	nop
    2798:	d503201f 	nop
    279c:	d503201f 	nop
    27a0:	d503201f 	nop
    27a4:	d503201f 	nop
    27a8:	d503201f 	nop
    27ac:	d503201f 	nop
    27b0:	d503201f 	nop
    27b4:	d503201f 	nop
    27b8:	d503201f 	nop
    27bc:	d503201f 	nop
    27c0:	d503201f 	nop
    27c4:	d503201f 	nop
    27c8:	d503201f 	nop
    27cc:	d503201f 	nop
    27d0:	d503201f 	nop
    27d4:	d503201f 	nop
    27d8:	d503201f 	nop
    27dc:	d503201f 	nop
    27e0:	d503201f 	nop
    27e4:	d503201f 	nop
    27e8:	d503201f 	nop
    27ec:	d503201f 	nop
    27f0:	d503201f 	nop
    27f4:	d503201f 	nop
    27f8:	d503201f 	nop
    27fc:	d503201f 	nop

0000000000002800 <DATA_POOL>:
    2800:	3a85a557 	.word	0x3a85a557
    2804:	1a83eb2b 	.word	0x1a83eb2b
    2808:	c319cdf1 	.word	0xc319cdf1
    280c:	beb1bb06 	.word	0xbeb1bb06
    2810:	d503201f 	nop
    2814:	d503201f 	nop
    2818:	d503201f 	nop
    281c:	d503201f 	nop
    2820:	d503201f 	nop
    2824:	d503201f 	nop
    2828:	d503201f 	nop
    282c:	d503201f 	nop
    2830:	d503201f 	nop
    2834:	d503201f 	nop
    2838:	d503201f 	nop
    283c:	d503201f 	nop

0000000000002840 <END_POOL>:
    2840:	00002800 	.word	0x00002800
    2844:	00000000 	.word	0x00000000

Disassembly of section .fini:

0000000000002848 <_fini>:
    2848:	d503201f 	nop
    284c:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    2850:	910003fd 	mov	x29, sp
    2854:	a8c17bfd 	ldp	x29, x30, [sp], #16
    2858:	d65f03c0 	ret
