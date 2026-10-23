
victim:     file format elf64-littleaarch64


Disassembly of section .init:

0000000000000858 <_init>:
 858:	d503201f 	nop
 85c:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
 860:	910003fd 	mov	x29, sp
 864:	94000054 	bl	9b4 <call_weak_fn>
 868:	a8c17bfd 	ldp	x29, x30, [sp], #16
 86c:	d65f03c0 	ret

Disassembly of section .plt:

0000000000000870 <.plt>:
 870:	a9bf7bf0 	stp	x16, x30, [sp, #-16]!
 874:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 878:	f947aa11 	ldr	x17, [x16, #3920]
 87c:	913d4210 	add	x16, x16, #0xf50
 880:	d61f0220 	br	x17
 884:	d503201f 	nop
 888:	d503201f 	nop
 88c:	d503201f 	nop

0000000000000890 <exit@plt>:
 890:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 894:	f947ae11 	ldr	x17, [x16, #3928]
 898:	913d6210 	add	x16, x16, #0xf58
 89c:	d61f0220 	br	x17

00000000000008a0 <__libc_start_main@plt>:
 8a0:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 8a4:	f947b211 	ldr	x17, [x16, #3936]
 8a8:	913d8210 	add	x16, x16, #0xf60
 8ac:	d61f0220 	br	x17

00000000000008b0 <perror@plt>:
 8b0:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 8b4:	f947b611 	ldr	x17, [x16, #3944]
 8b8:	913da210 	add	x16, x16, #0xf68
 8bc:	d61f0220 	br	x17

00000000000008c0 <__cxa_finalize@plt>:
 8c0:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 8c4:	f947ba11 	ldr	x17, [x16, #3952]
 8c8:	913dc210 	add	x16, x16, #0xf70
 8cc:	d61f0220 	br	x17

00000000000008d0 <open@plt>:
 8d0:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 8d4:	f947be11 	ldr	x17, [x16, #3960]
 8d8:	913de210 	add	x16, x16, #0xf78
 8dc:	d61f0220 	br	x17

00000000000008e0 <__stack_chk_fail@plt>:
 8e0:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 8e4:	f947c211 	ldr	x17, [x16, #3968]
 8e8:	913e0210 	add	x16, x16, #0xf80
 8ec:	d61f0220 	br	x17

00000000000008f0 <close@plt>:
 8f0:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 8f4:	f947c611 	ldr	x17, [x16, #3976]
 8f8:	913e2210 	add	x16, x16, #0xf88
 8fc:	d61f0220 	br	x17

0000000000000900 <__gmon_start__@plt>:
 900:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 904:	f947ca11 	ldr	x17, [x16, #3984]
 908:	913e4210 	add	x16, x16, #0xf90
 90c:	d61f0220 	br	x17

0000000000000910 <abort@plt>:
 910:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 914:	f947ce11 	ldr	x17, [x16, #3992]
 918:	913e6210 	add	x16, x16, #0xf98
 91c:	d61f0220 	br	x17

0000000000000920 <puts@plt>:
 920:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 924:	f947d211 	ldr	x17, [x16, #4000]
 928:	913e8210 	add	x16, x16, #0xfa0
 92c:	d61f0220 	br	x17

0000000000000930 <mmap@plt>:
 930:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 934:	f947d611 	ldr	x17, [x16, #4008]
 938:	913ea210 	add	x16, x16, #0xfa8
 93c:	d61f0220 	br	x17

0000000000000940 <munmap@plt>:
 940:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 944:	f947da11 	ldr	x17, [x16, #4016]
 948:	913ec210 	add	x16, x16, #0xfb0
 94c:	d61f0220 	br	x17

0000000000000950 <printf@plt>:
 950:	d0000010 	adrp	x16, 2000 <__FRAME_END__+0xcc0>
 954:	f947de11 	ldr	x17, [x16, #4024]
 958:	913ee210 	add	x16, x16, #0xfb8
 95c:	d61f0220 	br	x17

Disassembly of section .text:

0000000000000980 <_start>:
 980:	d503201f 	nop
 984:	d280001d 	mov	x29, #0x0                   	// #0
 988:	d280001e 	mov	x30, #0x0                   	// #0
 98c:	aa0003e5 	mov	x5, x0
 990:	f94003e1 	ldr	x1, [sp]
 994:	910023e2 	add	x2, sp, #0x8
 998:	910003e6 	mov	x6, sp
 99c:	d0000000 	adrp	x0, 2000 <__FRAME_END__+0xcc0>
 9a0:	f947f400 	ldr	x0, [x0, #4072]
 9a4:	d2800003 	mov	x3, #0x0                   	// #0
 9a8:	d2800004 	mov	x4, #0x0                   	// #0
 9ac:	97ffffbd 	bl	8a0 <__libc_start_main@plt>
 9b0:	97ffffd8 	bl	910 <abort@plt>

00000000000009b4 <call_weak_fn>:
 9b4:	d0000000 	adrp	x0, 2000 <__FRAME_END__+0xcc0>
 9b8:	f947ec00 	ldr	x0, [x0, #4056]
 9bc:	b4000040 	cbz	x0, 9c4 <call_weak_fn+0x10>
 9c0:	17ffffd0 	b	900 <__gmon_start__@plt>
 9c4:	d65f03c0 	ret

00000000000009c8 <deregister_tm_clones>:
 9c8:	f0000000 	adrp	x0, 3000 <__data_start>
 9cc:	91004000 	add	x0, x0, #0x10
 9d0:	f0000001 	adrp	x1, 3000 <__data_start>
 9d4:	91004021 	add	x1, x1, #0x10
 9d8:	eb00003f 	cmp	x1, x0
 9dc:	540000c0 	b.eq	9f4 <deregister_tm_clones+0x2c>  // b.none
 9e0:	d0000001 	adrp	x1, 2000 <__FRAME_END__+0xcc0>
 9e4:	f947e421 	ldr	x1, [x1, #4040]
 9e8:	b4000061 	cbz	x1, 9f4 <deregister_tm_clones+0x2c>
 9ec:	aa0103f0 	mov	x16, x1
 9f0:	d61f0200 	br	x16
 9f4:	d65f03c0 	ret

00000000000009f8 <register_tm_clones>:
 9f8:	f0000000 	adrp	x0, 3000 <__data_start>
 9fc:	91004000 	add	x0, x0, #0x10
 a00:	f0000001 	adrp	x1, 3000 <__data_start>
 a04:	91004021 	add	x1, x1, #0x10
 a08:	cb000021 	sub	x1, x1, x0
 a0c:	d2800042 	mov	x2, #0x2                   	// #2
 a10:	9343fc21 	asr	x1, x1, #3
 a14:	9ac20c21 	sdiv	x1, x1, x2
 a18:	b40000c1 	cbz	x1, a30 <register_tm_clones+0x38>
 a1c:	d0000002 	adrp	x2, 2000 <__FRAME_END__+0xcc0>
 a20:	f947f842 	ldr	x2, [x2, #4080]
 a24:	b4000062 	cbz	x2, a30 <register_tm_clones+0x38>
 a28:	aa0203f0 	mov	x16, x2
 a2c:	d61f0200 	br	x16
 a30:	d65f03c0 	ret

0000000000000a34 <__do_global_dtors_aux>:
 a34:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
 a38:	910003fd 	mov	x29, sp
 a3c:	f9000bf3 	str	x19, [sp, #16]
 a40:	f0000013 	adrp	x19, 3000 <__data_start>
 a44:	39404260 	ldrb	w0, [x19, #16]
 a48:	35000140 	cbnz	w0, a70 <__do_global_dtors_aux+0x3c>
 a4c:	d0000000 	adrp	x0, 2000 <__FRAME_END__+0xcc0>
 a50:	f947e800 	ldr	x0, [x0, #4048]
 a54:	b4000080 	cbz	x0, a64 <__do_global_dtors_aux+0x30>
 a58:	f0000000 	adrp	x0, 3000 <__data_start>
 a5c:	f9400400 	ldr	x0, [x0, #8]
 a60:	97ffff98 	bl	8c0 <__cxa_finalize@plt>
 a64:	97ffffd9 	bl	9c8 <deregister_tm_clones>
 a68:	52800020 	mov	w0, #0x1                   	// #1
 a6c:	39004260 	strb	w0, [x19, #16]
 a70:	f9400bf3 	ldr	x19, [sp, #16]
 a74:	a8c27bfd 	ldp	x29, x30, [sp], #32
 a78:	d65f03c0 	ret

0000000000000a7c <frame_dummy>:
 a7c:	17ffffdf 	b	9f8 <register_tm_clones>

0000000000000a80 <configure_BFX_IP>:
 a80:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
 a84:	910003fd 	mov	x29, sp
 a88:	39007fe0 	strb	w0, [sp, #31]
 a8c:	52b00020 	mov	w0, #0x80010000            	// #-2147418112
 a90:	b90023e0 	str	w0, [sp, #32]
 a94:	52820041 	mov	w1, #0x1002                	// #4098
 a98:	72a00201 	movk	w1, #0x10, lsl #16
 a9c:	90000000 	adrp	x0, 0 <__abi_tag-0x254>
 aa0:	913e8000 	add	x0, x0, #0xfa0
 aa4:	97ffff8b 	bl	8d0 <open@plt>
 aa8:	b90027e0 	str	w0, [sp, #36]
 aac:	b94027e0 	ldr	w0, [sp, #36]
 ab0:	3100041f 	cmn	w0, #0x1
 ab4:	540000c1 	b.ne	acc <configure_BFX_IP+0x4c>  // b.any
 ab8:	90000000 	adrp	x0, 0 <__abi_tag-0x254>
 abc:	913ec000 	add	x0, x0, #0xfb0
 ac0:	97ffff7c 	bl	8b0 <perror@plt>
 ac4:	52800020 	mov	w0, #0x1                   	// #1
 ac8:	97ffff72 	bl	890 <exit@plt>
 acc:	b94023e0 	ldr	w0, [sp, #32]
 ad0:	aa0003e5 	mov	x5, x0
 ad4:	b94027e4 	ldr	w4, [sp, #36]
 ad8:	52800023 	mov	w3, #0x1                   	// #1
 adc:	52800062 	mov	w2, #0x3                   	// #3
 ae0:	d2820001 	mov	x1, #0x1000                	// #4096
 ae4:	d2800000 	mov	x0, #0x0                   	// #0
 ae8:	97ffff92 	bl	930 <mmap@plt>
 aec:	f90017e0 	str	x0, [sp, #40]
 af0:	f94017e0 	ldr	x0, [sp, #40]
 af4:	b100041f 	cmn	x0, #0x1
 af8:	54000101 	b.ne	b18 <configure_BFX_IP+0x98>  // b.any
 afc:	90000000 	adrp	x0, 0 <__abi_tag-0x254>
 b00:	913f2000 	add	x0, x0, #0xfc8
 b04:	97ffff6b 	bl	8b0 <perror@plt>
 b08:	b94027e0 	ldr	w0, [sp, #36]
 b0c:	97ffff79 	bl	8f0 <close@plt>
 b10:	52800020 	mov	w0, #0x1                   	// #1
 b14:	97ffff5f 	bl	890 <exit@plt>
 b18:	f94017e0 	ldr	x0, [sp, #40]
 b1c:	52800201 	mov	w1, #0x10                  	// #16
 b20:	b900c001 	str	w1, [x0, #192]
 b24:	39407fe0 	ldrb	w0, [sp, #31]
 b28:	7100001f 	cmp	w0, #0x0
 b2c:	54000160 	b.eq	b58 <configure_BFX_IP+0xd8>  // b.none
 b30:	f94017e0 	ldr	x0, [sp, #40]
 b34:	b900001f 	str	wzr, [x0]
 b38:	f94017e0 	ldr	x0, [sp, #40]
 b3c:	52804021 	mov	w1, #0x201                 	// #513
 b40:	72a00401 	movk	w1, #0x20, lsl #16
 b44:	b9000001 	str	w1, [x0]
 b48:	90000000 	adrp	x0, 0 <__abi_tag-0x254>
 b4c:	913f6000 	add	x0, x0, #0xfd8
 b50:	97ffff74 	bl	920 <puts@plt>
 b54:	14000006 	b	b6c <configure_BFX_IP+0xec>
 b58:	f94017e0 	ldr	x0, [sp, #40]
 b5c:	b900001f 	str	wzr, [x0]
 b60:	90000000 	adrp	x0, 0 <__abi_tag-0x254>
 b64:	913fe000 	add	x0, x0, #0xff8
 b68:	97ffff6e 	bl	920 <puts@plt>
 b6c:	d2820001 	mov	x1, #0x1000                	// #4096
 b70:	f94017e0 	ldr	x0, [sp, #40]
 b74:	97ffff73 	bl	940 <munmap@plt>
 b78:	b94027e0 	ldr	w0, [sp, #36]
 b7c:	97ffff5d 	bl	8f0 <close@plt>
 b80:	d503201f 	nop
 b84:	a8c37bfd 	ldp	x29, x30, [sp], #48
 b88:	d65f03c0 	ret

0000000000000b8c <main>:
 b8c:	a9b97bfd 	stp	x29, x30, [sp, #-112]!
 b90:	910003fd 	mov	x29, sp
 b94:	d0000000 	adrp	x0, 2000 <__FRAME_END__+0xcc0>
 b98:	f947f000 	ldr	x0, [x0, #4064]
 b9c:	f9400001 	ldr	x1, [x0]
 ba0:	f90037e1 	str	x1, [sp, #104]
 ba4:	d2800001 	mov	x1, #0x0                   	// #0
 ba8:	d2c00200 	mov	x0, #0x1000000000          	// #68719476736
 bac:	f9000fe0 	str	x0, [sp, #24]
 bb0:	52820041 	mov	w1, #0x1002                	// #4098
 bb4:	72a00201 	movk	w1, #0x10, lsl #16
 bb8:	90000000 	adrp	x0, 0 <__abi_tag-0x254>
 bbc:	913e8000 	add	x0, x0, #0xfa0
 bc0:	97ffff44 	bl	8d0 <open@plt>
 bc4:	b90017e0 	str	w0, [sp, #20]
 bc8:	b94017e0 	ldr	w0, [sp, #20]
 bcc:	3100041f 	cmn	w0, #0x1
 bd0:	540000c1 	b.ne	be8 <main+0x5c>  // b.any
 bd4:	90000000 	adrp	x0, 0 <__abi_tag-0x254>
 bd8:	913ec000 	add	x0, x0, #0xfb0
 bdc:	97ffff35 	bl	8b0 <perror@plt>
 be0:	52800020 	mov	w0, #0x1                   	// #1
 be4:	97ffff2b 	bl	890 <exit@plt>
 be8:	f9400fe0 	ldr	x0, [sp, #24]
 bec:	aa0003e5 	mov	x5, x0
 bf0:	b94017e4 	ldr	w4, [sp, #20]
 bf4:	52800023 	mov	w3, #0x1                   	// #1
 bf8:	52800062 	mov	w2, #0x3                   	// #3
 bfc:	d2820001 	mov	x1, #0x1000                	// #4096
 c00:	d2800000 	mov	x0, #0x0                   	// #0
 c04:	97ffff4b 	bl	930 <mmap@plt>
 c08:	f90013e0 	str	x0, [sp, #32]
 c0c:	f94013e0 	ldr	x0, [sp, #32]
 c10:	b100041f 	cmn	x0, #0x1
 c14:	54000101 	b.ne	c34 <main+0xa8>  // b.any
 c18:	90000000 	adrp	x0, 0 <__abi_tag-0x254>
 c1c:	913f2000 	add	x0, x0, #0xfc8
 c20:	97ffff24 	bl	8b0 <perror@plt>
 c24:	b94017e0 	ldr	w0, [sp, #20]
 c28:	97ffff32 	bl	8f0 <close@plt>
 c2c:	52800020 	mov	w0, #0x1                   	// #1
 c30:	97ffff18 	bl	890 <exit@plt>
 c34:	f9400fe1 	ldr	x1, [sp, #24]
 c38:	b0000000 	adrp	x0, 1000 <_IO_stdin_used+0x68>
 c3c:	91006000 	add	x0, x0, #0x18
 c40:	97ffff44 	bl	950 <printf@plt>
 c44:	f94013e1 	ldr	x1, [sp, #32]
 c48:	b0000000 	adrp	x0, 1000 <_IO_stdin_used+0x68>
 c4c:	91006000 	add	x0, x0, #0x18
 c50:	97ffff40 	bl	950 <printf@plt>
 c54:	f94013e0 	ldr	x0, [sp, #32]
 c58:	d2802021 	mov	x1, #0x101                 	// #257
 c5c:	f2a02021 	movk	x1, #0x101, lsl #16
 c60:	f2cacf01 	movk	x1, #0x5678, lsl #32
 c64:	f2e24681 	movk	x1, #0x1234, lsl #48
 c68:	f9000001 	str	x1, [x0]
 c6c:	f94013e0 	ldr	x0, [sp, #32]
 c70:	f9400000 	ldr	x0, [x0]
 c74:	aa0003e1 	mov	x1, x0
 c78:	b0000000 	adrp	x0, 1000 <_IO_stdin_used+0x68>
 c7c:	9100c000 	add	x0, x0, #0x30
 c80:	97ffff34 	bl	950 <printf@plt>
 c84:	f94013e0 	ldr	x0, [sp, #32]
 c88:	94000046 	bl	da0 <vetted_uint8_read>
 c8c:	12001c00 	and	w0, w0, #0xff
 c90:	2a0003e1 	mov	w1, w0
 c94:	b0000000 	adrp	x0, 1000 <_IO_stdin_used+0x68>
 c98:	91014000 	add	x0, x0, #0x50
 c9c:	97ffff2d 	bl	950 <printf@plt>
 ca0:	f94013e0 	ldr	x0, [sp, #32]
 ca4:	94000048 	bl	dc4 <vetted_uint16_read>
 ca8:	12003c00 	and	w0, w0, #0xffff
 cac:	2a0003e1 	mov	w1, w0
 cb0:	b0000000 	adrp	x0, 1000 <_IO_stdin_used+0x68>
 cb4:	9101c000 	add	x0, x0, #0x70
 cb8:	97ffff26 	bl	950 <printf@plt>
 cbc:	f94013e0 	ldr	x0, [sp, #32]
 cc0:	94000049 	bl	de4 <vetted_uint32_read>
 cc4:	2a0003e1 	mov	w1, w0
 cc8:	b0000000 	adrp	x0, 1000 <_IO_stdin_used+0x68>
 ccc:	91024000 	add	x0, x0, #0x90
 cd0:	97ffff20 	bl	950 <printf@plt>
 cd4:	f94013e0 	ldr	x0, [sp, #32]
 cd8:	9400004a 	bl	e00 <vetted_uint64_read>
 cdc:	aa0003e1 	mov	x1, x0
 ce0:	b0000000 	adrp	x0, 1000 <_IO_stdin_used+0x68>
 ce4:	9102c000 	add	x0, x0, #0xb0
 ce8:	97ffff1a 	bl	950 <printf@plt>
 cec:	d2820001 	mov	x1, #0x1000                	// #4096
 cf0:	f94013e0 	ldr	x0, [sp, #32]
 cf4:	97ffff13 	bl	940 <munmap@plt>
 cf8:	b94017e0 	ldr	w0, [sp, #20]
 cfc:	97fffefd 	bl	8f0 <close@plt>
 d00:	52800000 	mov	w0, #0x0                   	// #0
 d04:	2a0003e1 	mov	w1, w0
 d08:	d0000000 	adrp	x0, 2000 <__FRAME_END__+0xcc0>
 d0c:	f947f000 	ldr	x0, [x0, #4064]
 d10:	f94037e3 	ldr	x3, [sp, #104]
 d14:	f9400002 	ldr	x2, [x0]
 d18:	eb020063 	subs	x3, x3, x2
 d1c:	d2800002 	mov	x2, #0x0                   	// #0
 d20:	54000040 	b.eq	d28 <main+0x19c>  // b.none
 d24:	97fffeef 	bl	8e0 <__stack_chk_fail@plt>
 d28:	2a0103e0 	mov	w0, w1
 d2c:	a8c77bfd 	ldp	x29, x30, [sp], #112
 d30:	d65f03c0 	ret

0000000000000d34 <get_full_signature_pattern>:
 d34:	d10083ff 	sub	sp, sp, #0x20
 d38:	f90007e0 	str	x0, [sp, #8]
 d3c:	d0000000 	adrp	x0, 2000 <__FRAME_END__+0xcc0>
 d40:	f947fc00 	ldr	x0, [x0, #4088]
 d44:	f9000fe0 	str	x0, [sp, #24]
 d48:	b90017ff 	str	wzr, [sp, #20]
 d4c:	1400000e 	b	d84 <get_full_signature_pattern+0x50>
 d50:	b98017e0 	ldrsw	x0, [sp, #20]
 d54:	d37ef400 	lsl	x0, x0, #2
 d58:	f9400fe1 	ldr	x1, [sp, #24]
 d5c:	8b000021 	add	x1, x1, x0
 d60:	b98017e0 	ldrsw	x0, [sp, #20]
 d64:	d37ef400 	lsl	x0, x0, #2
 d68:	f94007e2 	ldr	x2, [sp, #8]
 d6c:	8b000040 	add	x0, x2, x0
 d70:	b9400021 	ldr	w1, [x1]
 d74:	b9000001 	str	w1, [x0]
 d78:	b94017e0 	ldr	w0, [sp, #20]
 d7c:	11000400 	add	w0, w0, #0x1
 d80:	b90017e0 	str	w0, [sp, #20]
 d84:	b94017e0 	ldr	w0, [sp, #20]
 d88:	71003c1f 	cmp	w0, #0xf
 d8c:	54fffe2d 	b.le	d50 <get_full_signature_pattern+0x1c>
 d90:	d503201f 	nop
 d94:	d503201f 	nop
 d98:	910083ff 	add	sp, sp, #0x20
 d9c:	d65f03c0 	ret

0000000000000da0 <vetted_uint8_read>:
 da0:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
 da4:	910003fd 	mov	x29, sp
 da8:	f9000fe0 	str	x0, [sp, #24]
 dac:	f9400fe0 	ldr	x0, [sp, #24]
 db0:	94000064 	bl	f40 <vetted_read>
 db4:	3900bfe0 	strb	w0, [sp, #47]
 db8:	3940bfe0 	ldrb	w0, [sp, #47]
 dbc:	a8c37bfd 	ldp	x29, x30, [sp], #48
 dc0:	d65f03c0 	ret

0000000000000dc4 <vetted_uint16_read>:
 dc4:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
 dc8:	910003fd 	mov	x29, sp
 dcc:	f9000fe0 	str	x0, [sp, #24]
 dd0:	f9400fe0 	ldr	x0, [sp, #24]
 dd4:	9400005b 	bl	f40 <vetted_read>
 dd8:	12003c00 	and	w0, w0, #0xffff
 ddc:	a8c27bfd 	ldp	x29, x30, [sp], #32
 de0:	d65f03c0 	ret

0000000000000de4 <vetted_uint32_read>:
 de4:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
 de8:	910003fd 	mov	x29, sp
 dec:	f9000fe0 	str	x0, [sp, #24]
 df0:	f9400fe0 	ldr	x0, [sp, #24]
 df4:	94000053 	bl	f40 <vetted_read>
 df8:	a8c27bfd 	ldp	x29, x30, [sp], #32
 dfc:	d65f03c0 	ret

0000000000000e00 <vetted_uint64_read>:
 e00:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
 e04:	910003fd 	mov	x29, sp
 e08:	f9000fe0 	str	x0, [sp, #24]
 e0c:	f9400fe0 	ldr	x0, [sp, #24]
 e10:	9400004c 	bl	f40 <vetted_read>
 e14:	a8c27bfd 	ldp	x29, x30, [sp], #32
 e18:	d65f03c0 	ret

0000000000000e1c <vetted_uint8_write>:
 e1c:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
 e20:	910003fd 	mov	x29, sp
 e24:	f9000fe0 	str	x0, [sp, #24]
 e28:	39005fe1 	strb	w1, [sp, #23]
 e2c:	f9400fe0 	ldr	x0, [sp, #24]
 e30:	97fffff4 	bl	e00 <vetted_uint64_read>
 e34:	9278dc01 	and	x1, x0, #0xffffffffffffff00
 e38:	39405fe0 	ldrb	w0, [sp, #23]
 e3c:	aa000020 	orr	x0, x1, x0
 e40:	f90017e0 	str	x0, [sp, #40]
 e44:	f94017e1 	ldr	x1, [sp, #40]
 e48:	f9400fe0 	ldr	x0, [sp, #24]
 e4c:	9400003f 	bl	f48 <vetted_write>
 e50:	d503201f 	nop
 e54:	a8c37bfd 	ldp	x29, x30, [sp], #48
 e58:	d65f03c0 	ret

0000000000000e5c <vetted_uint16_write>:
 e5c:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
 e60:	910003fd 	mov	x29, sp
 e64:	f9000fe0 	str	x0, [sp, #24]
 e68:	79002fe1 	strh	w1, [sp, #22]
 e6c:	f9400fe0 	ldr	x0, [sp, #24]
 e70:	97ffffe4 	bl	e00 <vetted_uint64_read>
 e74:	9270bc01 	and	x1, x0, #0xffffffffffff0000
 e78:	79402fe0 	ldrh	w0, [sp, #22]
 e7c:	aa000020 	orr	x0, x1, x0
 e80:	f90017e0 	str	x0, [sp, #40]
 e84:	f94017e1 	ldr	x1, [sp, #40]
 e88:	f9400fe0 	ldr	x0, [sp, #24]
 e8c:	9400002f 	bl	f48 <vetted_write>
 e90:	d503201f 	nop
 e94:	a8c37bfd 	ldp	x29, x30, [sp], #48
 e98:	d65f03c0 	ret

0000000000000e9c <vetted_uint32_write>:
 e9c:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
 ea0:	910003fd 	mov	x29, sp
 ea4:	f9000fe0 	str	x0, [sp, #24]
 ea8:	b90017e1 	str	w1, [sp, #20]
 eac:	f9400fe0 	ldr	x0, [sp, #24]
 eb0:	97ffffd4 	bl	e00 <vetted_uint64_read>
 eb4:	92607c01 	and	x1, x0, #0xffffffff00000000
 eb8:	b94017e0 	ldr	w0, [sp, #20]
 ebc:	aa000020 	orr	x0, x1, x0
 ec0:	f90017e0 	str	x0, [sp, #40]
 ec4:	f94017e1 	ldr	x1, [sp, #40]
 ec8:	f9400fe0 	ldr	x0, [sp, #24]
 ecc:	9400001f 	bl	f48 <vetted_write>
 ed0:	d503201f 	nop
 ed4:	a8c37bfd 	ldp	x29, x30, [sp], #48
 ed8:	d65f03c0 	ret

0000000000000edc <vetted_uint64_write>:
 edc:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
 ee0:	910003fd 	mov	x29, sp
 ee4:	f9000fe0 	str	x0, [sp, #24]
 ee8:	f9000be1 	str	x1, [sp, #16]
 eec:	f9400be1 	ldr	x1, [sp, #16]
 ef0:	f9400fe0 	ldr	x0, [sp, #24]
 ef4:	94000015 	bl	f48 <vetted_write>
 ef8:	d503201f 	nop
 efc:	a8c27bfd 	ldp	x29, x30, [sp], #32
 f00:	d65f03c0 	ret
 f04:	d503201f 	nop
 f08:	d503201f 	nop
 f0c:	d503201f 	nop
 f10:	d503201f 	nop
 f14:	d503201f 	nop
 f18:	d503201f 	nop
 f1c:	d503201f 	nop
 f20:	d503201f 	nop
 f24:	d503201f 	nop
 f28:	d503201f 	nop
 f2c:	d503201f 	nop
 f30:	d503201f 	nop
 f34:	d503201f 	nop
 f38:	d503201f 	nop
 f3c:	d503201f 	nop

0000000000000f40 <vetted_read>:
 f40:	f9400000 	ldr	x0, [x0]
 f44:	d65f03c0 	ret

0000000000000f48 <vetted_write>:
 f48:	f9000001 	str	x1, [x0]
 f4c:	d65f03c0 	ret

0000000000000f50 <SIGNATURE>:
 f50:	474ba785 	.word	0x474ba785
 f54:	83a3cf17 	.word	0x83a3cf17
 f58:	a9670e78 	.word	0xa9670e78
 f5c:	2e481ded 	.word	0x2e481ded

0000000000000f60 <PADDING>:
 f60:	d503201f 	nop
 f64:	d503201f 	nop
 f68:	d503201f 	nop
 f6c:	d503201f 	nop
 f70:	d503201f 	nop
 f74:	d503201f 	nop
 f78:	d503201f 	nop
 f7c:	d503201f 	nop

Disassembly of section .fini:

0000000000000f80 <_fini>:
 f80:	d503201f 	nop
 f84:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
 f88:	910003fd 	mov	x29, sp
 f8c:	a8c17bfd 	ldp	x29, x30, [sp], #16
 f90:	d65f03c0 	ret
