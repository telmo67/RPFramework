
/home/telmo/Documents/Thesis/bfx/dfpga-tool-v2/software/artifacts/baremetal_1/build/zcu104/baremetal.elf:     file format elf64-littleaarch64


Disassembly of section .start:

0000000000000000 <_start>:
   0:	d53800a0 	mrs	x0, mpidr_el1
   4:	92401c00 	and	x0, x0, #0xff
   8:	d5384241 	mrs	x1, currentel
   c:	d342fc21 	lsr	x1, x1, #2
  10:	f100003f 	cmp	x1, #0x0
  14:	54000000 	b.eq	14 <_start+0x14>  // b.none
  18:	f1000c3f 	cmp	x1, #0x3
  1c:	54000000 	b.eq	1c <_start+0x1c>  // b.none
  20:	f100043f 	cmp	x1, #0x1
  24:	540001e0 	b.eq	60 <_enter_el1>  // b.none
  28:	d53800a1 	mrs	x1, mpidr_el1
  2c:	d51c00a1 	msr	vmpidr_el2, x1
  30:	d2800001 	mov	x1, #0x0                   	// #0
  34:	b2610021 	orr	x1, x1, #0x80000000
  38:	d51c2141 	msr	vtcr_el2, x1
  3c:	1000be21 	adr	x1, 1800 <_exception_vector>
  40:	d51cc001 	msr	vbar_el2, x1
  44:	d2807881 	mov	x1, #0x3c4                 	// #964
  48:	d51c4001 	msr	spsr_el2, x1
  4c:	d2b00001 	mov	x1, #0x80000000            	// #2147483648
  50:	d51c1101 	msr	hcr_el2, x1
  54:	10000061 	adr	x1, 60 <_enter_el1>
  58:	d51c4021 	msr	elr_el2, x1
  5c:	d69f03e0 	eret

0000000000000060 <_enter_el1>:
  60:	1000bd01 	adr	x1, 1800 <_exception_vector>
  64:	d518c001 	msr	vbar_el1, x1
  68:	58000541 	ldr	x1, 110 <clear+0x14>
  6c:	d518a201 	msr	mair_el1, x1
  70:	d2a00601 	mov	x1, #0x300000              	// #3145728
  74:	d5181041 	msr	cpacr_el1, x1
  78:	58000501 	ldr	x1, 118 <clear+0x1c>
  7c:	d5182041 	msr	tcr_el1, x1
  80:	100bfc01 	adr	x1, 18000 <root_page_table>
  84:	d5182001 	msr	ttbr0_el1, x1
  88:	d508871f 	tlbi	vmalle1
  8c:	d503379f 	dsb	nsh
  90:	d5033fdf 	isb
  94:	58000461 	ldr	x1, 120 <clear+0x24>
  98:	d5181001 	msr	sctlr_el1, x1
  9c:	d508871f 	tlbi	vmalle1
  a0:	d503379f 	dsb	nsh
  a4:	d5033fdf 	isb
  a8:	b50000e0 	cbnz	x0, c4 <_enter_el1+0x64>
  ac:	580003f0 	ldr	x16, 128 <clear+0x2c>
  b0:	58000411 	ldr	x17, 130 <clear+0x34>
  b4:	94000012 	bl	fc <clear>
  b8:	1008a101 	adr	x1, 114d8 <wait_flag>
  bc:	d2800022 	mov	x2, #0x1                   	// #1
  c0:	f9000022 	str	x2, [x1]
  c4:	1008a0a1 	adr	x1, 114d8 <wait_flag>
  c8:	f9400022 	ldr	x2, [x1]
  cc:	b4ffffc2 	cbz	x2, c4 <_enter_el1+0x64>
  d0:	d2800023 	mov	x3, #0x1                   	// #1
  d4:	d5184203 	msr	spsel, x3
  d8:	90002001 	adrp	x1, 400000 <__lock___arc4random_mutex>
  dc:	9112c021 	add	x1, x1, #0x4b0
  e0:	580002c2 	ldr	x2, 138 <clear+0x3c>
  e4:	8b020021 	add	x1, x1, x2
  e8:	9b020401 	madd	x1, x0, x2, x1
  ec:	9100003f 	mov	sp, x1
  f0:	1400023d 	b	9e4 <_init>
  f4:	1400022b 	b	9a0 <_exit>

00000000000000f8 <psci_wake_up>:
  f8:	14000000 	b	f8 <psci_wake_up>

00000000000000fc <clear>:
  fc:	eb11021f 	cmp	x16, x17
 100:	5400006a 	b.ge	10c <clear+0x10>  // b.tcont
 104:	f800861f 	str	xzr, [x16], #8
 108:	17fffffd 	b	fc <clear>
 10c:	d65f03c0 	ret
 110:	0004ff00 	.word	0x0004ff00
 114:	00000000 	.word	0x00000000
 118:	00802510 	.word	0x00802510
 11c:	00000000 	.word	0x00000000
 120:	30c51835 	.word	0x30c51835
 124:	00000000 	.word	0x00000000
 128:	00100000 	.word	0x00100000
 12c:	00000000 	.word	0x00000000
 130:	004004b0 	.word	0x004004b0
 134:	00000000 	.word	0x00000000
 138:	00004000 	.word	0x00004000
 13c:	00000000 	.word	0x00000000

Disassembly of section .text:

0000000000000800 <irq_set_handler>:
     800:	710ffc1f 	cmp	w0, #0x3ff
     804:	54000088 	b.hi	814 <irq_set_handler+0x14>  // b.pmore
     808:	90000802 	adrp	x2, 100000 <irq_handlers>
     80c:	91000042 	add	x2, x2, #0x0
     810:	f8205841 	str	x1, [x2, w0, uxtw #3]
     814:	d65f03c0 	ret
     818:	d503201f 	nop
     81c:	d503201f 	nop

0000000000000820 <irq_handle>:
     820:	2a0003e1 	mov	w1, w0
     824:	710ffc1f 	cmp	w0, #0x3ff
     828:	540000e8 	b.hi	844 <irq_handle+0x24>  // b.pmore
     82c:	90000802 	adrp	x2, 100000 <irq_handlers>
     830:	91000042 	add	x2, x2, #0x0
     834:	f8615841 	ldr	x1, [x2, w1, uxtw #3]
     838:	b4000061 	cbz	x1, 844 <irq_handle+0x24>
     83c:	aa0103f0 	mov	x16, x1
     840:	d61f0200 	br	x16
     844:	d65f03c0 	ret
	...

0000000000000860 <_read>:
     860:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
     864:	910003fd 	mov	x29, sp
     868:	f90013f5 	str	x21, [sp, #32]
     86c:	2a0203f5 	mov	w21, w2
     870:	7100005f 	cmp	w2, #0x0
     874:	5400012d 	b.le	898 <_read+0x38>
     878:	a90153f3 	stp	x19, x20, [sp, #16]
     87c:	aa0103f3 	mov	x19, x1
     880:	8b22c034 	add	x20, x1, w2, sxtw
     884:	9400007f 	bl	a80 <uart_getchar>
     888:	38001660 	strb	w0, [x19], #1
     88c:	eb14027f 	cmp	x19, x20
     890:	54ffffa1 	b.ne	884 <_read+0x24>  // b.any
     894:	a94153f3 	ldp	x19, x20, [sp, #16]
     898:	2a1503e0 	mov	w0, w21
     89c:	f94013f5 	ldr	x21, [sp, #32]
     8a0:	a8c37bfd 	ldp	x29, x30, [sp], #48
     8a4:	d65f03c0 	ret

00000000000008a8 <_write>:
     8a8:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
     8ac:	910003fd 	mov	x29, sp
     8b0:	a90153f3 	stp	x19, x20, [sp, #16]
     8b4:	8b22c034 	add	x20, x1, w2, sxtw
     8b8:	f90013f5 	str	x21, [sp, #32]
     8bc:	2a0203f5 	mov	w21, w2
     8c0:	7100005f 	cmp	w2, #0x0
     8c4:	5400022d 	b.le	908 <_write+0x60>
     8c8:	aa0103f3 	mov	x19, x1
     8cc:	14000005 	b	8e0 <_write+0x38>
     8d0:	91000673 	add	x19, x19, #0x1
     8d4:	94000065 	bl	a68 <uart_putc>
     8d8:	eb14027f 	cmp	x19, x20
     8dc:	54000160 	b.eq	908 <_write+0x60>  // b.none
     8e0:	39400260 	ldrb	w0, [x19]
     8e4:	7100281f 	cmp	w0, #0xa
     8e8:	54ffff41 	b.ne	8d0 <_write+0x28>  // b.any
     8ec:	528001a0 	mov	w0, #0xd                   	// #13
     8f0:	9400005e 	bl	a68 <uart_putc>
     8f4:	39400260 	ldrb	w0, [x19]
     8f8:	91000673 	add	x19, x19, #0x1
     8fc:	9400005b 	bl	a68 <uart_putc>
     900:	eb14027f 	cmp	x19, x20
     904:	54fffee1 	b.ne	8e0 <_write+0x38>  // b.any
     908:	2a1503e0 	mov	w0, w21
     90c:	f94013f5 	ldr	x21, [sp, #32]
     910:	a94153f3 	ldp	x19, x20, [sp, #16]
     914:	a8c37bfd 	ldp	x29, x30, [sp], #48
     918:	d65f03c0 	ret
     91c:	d503201f 	nop

0000000000000920 <_lseek>:
     920:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
     924:	910003fd 	mov	x29, sp
     928:	94000646 	bl	2240 <__errno>
     92c:	aa0003e1 	mov	x1, x0
     930:	528003a2 	mov	w2, #0x1d                  	// #29
     934:	a8c17bfd 	ldp	x29, x30, [sp], #16
     938:	12800000 	mov	w0, #0xffffffff            	// #-1
     93c:	b9000022 	str	w2, [x1]
     940:	d65f03c0 	ret

0000000000000944 <_close>:
     944:	12800000 	mov	w0, #0xffffffff            	// #-1
     948:	d65f03c0 	ret

000000000000094c <_fstat>:
     94c:	52840002 	mov	w2, #0x2000                	// #8192
     950:	52800000 	mov	w0, #0x0                   	// #0
     954:	b9000422 	str	w2, [x1, #4]
     958:	d65f03c0 	ret
     95c:	d503201f 	nop

0000000000000960 <_isatty>:
     960:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
     964:	910003fd 	mov	x29, sp
     968:	94000636 	bl	2240 <__errno>
     96c:	aa0003e1 	mov	x1, x0
     970:	52800322 	mov	w2, #0x19                  	// #25
     974:	a8c17bfd 	ldp	x29, x30, [sp], #16
     978:	52800000 	mov	w0, #0x0                   	// #0
     97c:	b9000022 	str	w2, [x1]
     980:	d65f03c0 	ret

0000000000000984 <_sbrk>:
     984:	b0000082 	adrp	x2, 11000 <categories+0x50>
     988:	2a0003e1 	mov	w1, w0
     98c:	f9425840 	ldr	x0, [x2, #1200]
     990:	8b21c001 	add	x1, x0, w1, sxtw
     994:	f9025841 	str	x1, [x2, #1200]
     998:	d65f03c0 	ret
     99c:	d503201f 	nop

00000000000009a0 <_exit>:
     9a0:	d5033bbf 	dmb	ish
     9a4:	d503207f 	wfi
     9a8:	17ffffff 	b	9a4 <_exit+0x4>

00000000000009ac <_getpid>:
     9ac:	52800020 	mov	w0, #0x1                   	// #1
     9b0:	d65f03c0 	ret
     9b4:	d503201f 	nop
     9b8:	d503201f 	nop
     9bc:	d503201f 	nop

00000000000009c0 <_kill>:
     9c0:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
     9c4:	910003fd 	mov	x29, sp
     9c8:	9400061e 	bl	2240 <__errno>
     9cc:	aa0003e1 	mov	x1, x0
     9d0:	528002c2 	mov	w2, #0x16                  	// #22
     9d4:	a8c17bfd 	ldp	x29, x30, [sp], #16
     9d8:	12800000 	mov	w0, #0xffffffff            	// #-1
     9dc:	b9000022 	str	w2, [x1]
     9e0:	d65f03c0 	ret

00000000000009e4 <_init>:
     9e4:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
     9e8:	d0000800 	adrp	x0, 102000 <init_lock>
     9ec:	52800021 	mov	w1, #0x1                   	// #1
     9f0:	910003fd 	mov	x29, sp
     9f4:	f9000bf3 	str	x19, [sp, #16]
     9f8:	91000013 	add	x19, x0, #0x0
     9fc:	885ffe62 	ldaxr	w2, [x19]
     a00:	35ffffe2 	cbnz	w2, 9fc <_init+0x18>
     a04:	88027e61 	stxr	w2, w1, [x19]
     a08:	35ffffa2 	cbnz	w2, 9fc <_init+0x18>
     a0c:	39401260 	ldrb	w0, [x19, #4]
     a10:	b9002fe2 	str	w2, [sp, #44]
     a14:	360000a0 	tbz	w0, #0, a28 <_init+0x44>
     a18:	889ffe7f 	stlr	wzr, [x19]
     a1c:	94000091 	bl	c60 <arch_init>
     a20:	94000240 	bl	1320 <main>
     a24:	97ffffdf 	bl	9a0 <_exit>
     a28:	39001261 	strb	w1, [x19, #4]
     a2c:	94000005 	bl	a40 <uart_init>
     a30:	17fffffa 	b	a18 <_init+0x34>
	...

0000000000000a40 <uart_init>:
     a40:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
     a44:	910003fd 	mov	x29, sp
     a48:	f9000bf3 	str	x19, [sp, #16]
     a4c:	b0000093 	adrp	x19, 11000 <categories+0x50>
     a50:	f9425e60 	ldr	x0, [x19, #1208]
     a54:	94000023 	bl	ae0 <xil_uart_init>
     a58:	f9425e60 	ldr	x0, [x19, #1208]
     a5c:	f9400bf3 	ldr	x19, [sp, #16]
     a60:	a8c27bfd 	ldp	x29, x30, [sp], #32
     a64:	14000037 	b	b40 <xil_uart_enable>

0000000000000a68 <uart_putc>:
     a68:	b0000082 	adrp	x2, 11000 <categories+0x50>
     a6c:	2a0003e1 	mov	w1, w0
     a70:	f9425c40 	ldr	x0, [x2, #1208]
     a74:	1400004f 	b	bb0 <xil_uart_putc>
     a78:	d503201f 	nop
     a7c:	d503201f 	nop

0000000000000a80 <uart_getchar>:
     a80:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
     a84:	b0000080 	adrp	x0, 11000 <categories+0x50>
     a88:	910003fd 	mov	x29, sp
     a8c:	f9425c00 	ldr	x0, [x0, #1208]
     a90:	94000044 	bl	ba0 <xil_uart_getc>
     a94:	a8c17bfd 	ldp	x29, x30, [sp], #16
     a98:	d65f03c0 	ret
     a9c:	d503201f 	nop

0000000000000aa0 <uart_enable_rxirq>:
     aa0:	b0000080 	adrp	x0, 11000 <categories+0x50>
     aa4:	52800021 	mov	w1, #0x1                   	// #1
     aa8:	f9425c00 	ldr	x0, [x0, #1208]
     aac:	14000055 	b	c00 <xil_uart_enable_irq>

0000000000000ab0 <uart_clear_rxirq>:
     ab0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
     ab4:	910003fd 	mov	x29, sp
     ab8:	f9000bf3 	str	x19, [sp, #16]
     abc:	b0000093 	adrp	x19, 11000 <categories+0x50>
     ac0:	f9425e60 	ldr	x0, [x19, #1208]
     ac4:	94000059 	bl	c28 <xil_uart_clear_rxbuf>
     ac8:	f9425e60 	ldr	x0, [x19, #1208]
     acc:	12800001 	mov	w1, #0xffffffff            	// #-1
     ad0:	f9400bf3 	ldr	x19, [sp, #16]
     ad4:	a8c27bfd 	ldp	x29, x30, [sp], #32
     ad8:	14000052 	b	c20 <xil_uart_clear_irq>
     adc:	00000000 	udf	#0

0000000000000ae0 <xil_uart_init>:
     ae0:	aa0003e1 	mov	x1, x0
     ae4:	52800504 	mov	w4, #0x28                  	// #40
     ae8:	528011e0 	mov	w0, #0x8f                  	// #143
     aec:	528000a3 	mov	w3, #0x5                   	// #5
     af0:	52800066 	mov	w6, #0x3                   	// #3
     af4:	52800285 	mov	w5, #0x14                  	// #20
     af8:	b9000024 	str	w4, [x1]
     afc:	52800022 	mov	w2, #0x1                   	// #1
     b00:	b9001820 	str	w0, [x1, #24]
     b04:	12800004 	mov	w4, #0xffffffff            	// #-1
     b08:	b9003423 	str	w3, [x1, #52]
     b0c:	2a0203e0 	mov	w0, w2
     b10:	b9000026 	str	w6, [x1]
     b14:	52802063 	mov	w3, #0x103                 	// #259
     b18:	b9000025 	str	w5, [x1]
     b1c:	b9002022 	str	w2, [x1, #32]
     b20:	b9001c3f 	str	wzr, [x1, #28]
     b24:	b9001424 	str	w4, [x1, #20]
     b28:	b9000822 	str	w2, [x1, #8]
     b2c:	b9400022 	ldr	w2, [x1]
     b30:	2a030042 	orr	w2, w2, w3
     b34:	b9000022 	str	w2, [x1]
     b38:	d65f03c0 	ret
     b3c:	d503201f 	nop

0000000000000b40 <xil_uart_enable>:
     b40:	b9400002 	ldr	w2, [x0]
     b44:	528022e1 	mov	w1, #0x117                 	// #279
     b48:	b9000001 	str	w1, [x0]
     b4c:	d65f03c0 	ret

0000000000000b50 <xil_uart_disable>:
     b50:	b9400002 	ldr	w2, [x0]
     b54:	52802501 	mov	w1, #0x128                 	// #296
     b58:	b9000001 	str	w1, [x0]
     b5c:	d65f03c0 	ret

0000000000000b60 <xil_uart_set_baud_rate>:
     b60:	aa0003e1 	mov	x1, x0
     b64:	52800506 	mov	w6, #0x28                  	// #40
     b68:	528011e5 	mov	w5, #0x8f                  	// #143
     b6c:	528000a4 	mov	w4, #0x5                   	// #5
     b70:	52800063 	mov	w3, #0x3                   	// #3
     b74:	52800282 	mov	w2, #0x14                  	// #20
     b78:	b9000026 	str	w6, [x1]
     b7c:	52800020 	mov	w0, #0x1                   	// #1
     b80:	b9001825 	str	w5, [x1, #24]
     b84:	b9003424 	str	w4, [x1, #52]
     b88:	b9000023 	str	w3, [x1]
     b8c:	b9000022 	str	w2, [x1]
     b90:	d65f03c0 	ret
     b94:	d503201f 	nop
     b98:	d503201f 	nop
     b9c:	d503201f 	nop

0000000000000ba0 <xil_uart_getc>:
     ba0:	b9402c01 	ldr	w1, [x0, #44]
     ba4:	34ffffe1 	cbz	w1, ba0 <xil_uart_getc>
     ba8:	b9403000 	ldr	w0, [x0, #48]
     bac:	d65f03c0 	ret

0000000000000bb0 <xil_uart_putc>:
     bb0:	13001c21 	sxtb	w1, w1
     bb4:	d503201f 	nop
     bb8:	d503201f 	nop
     bbc:	d503201f 	nop
     bc0:	b9402c02 	ldr	w2, [x0, #44]
     bc4:	3727ffe2 	tbnz	w2, #4, bc0 <xil_uart_putc+0x10>
     bc8:	b9003001 	str	w1, [x0, #48]
     bcc:	d65f03c0 	ret

0000000000000bd0 <xil_uart_puts>:
     bd0:	39400022 	ldrb	w2, [x1]
     bd4:	34000142 	cbz	w2, bfc <xil_uart_puts+0x2c>
     bd8:	d503201f 	nop
     bdc:	d503201f 	nop
     be0:	91000421 	add	x1, x1, #0x1
     be4:	13001c43 	sxtb	w3, w2
     be8:	b9402c02 	ldr	w2, [x0, #44]
     bec:	3727ffe2 	tbnz	w2, #4, be8 <xil_uart_puts+0x18>
     bf0:	b9003003 	str	w3, [x0, #48]
     bf4:	39400022 	ldrb	w2, [x1]
     bf8:	35ffff42 	cbnz	w2, be0 <xil_uart_puts+0x10>
     bfc:	d65f03c0 	ret

0000000000000c00 <xil_uart_enable_irq>:
     c00:	b9000801 	str	w1, [x0, #8]
     c04:	b9401002 	ldr	w2, [x0, #16]
     c08:	2a010041 	orr	w1, w2, w1
     c0c:	b9001001 	str	w1, [x0, #16]
     c10:	d65f03c0 	ret
     c14:	d503201f 	nop
     c18:	d503201f 	nop
     c1c:	d503201f 	nop

0000000000000c20 <xil_uart_clear_irq>:
     c20:	b9001401 	str	w1, [x0, #20]
     c24:	d65f03c0 	ret

0000000000000c28 <xil_uart_clear_rxbuf>:
     c28:	b9402c01 	ldr	w1, [x0, #44]
     c2c:	360000c1 	tbz	w1, #0, c44 <xil_uart_clear_rxbuf+0x1c>
     c30:	b9402c01 	ldr	w1, [x0, #44]
     c34:	34ffffe1 	cbz	w1, c30 <xil_uart_clear_rxbuf+0x8>
     c38:	b9403001 	ldr	w1, [x0, #48]
     c3c:	b9402c01 	ldr	w1, [x0, #44]
     c40:	3707ff81 	tbnz	w1, #0, c30 <xil_uart_clear_rxbuf+0x8>
     c44:	d65f03c0 	ret
	...

0000000000000c60 <arch_init>:
     c60:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
     c64:	910003fd 	mov	x29, sp
     c68:	a90153f3 	stp	x19, x20, [sp, #16]
     c6c:	d53800b3 	mrs	x19, mpidr_el1
     c70:	940000bf 	bl	f6c <gic_init>
     c74:	92401e73 	and	x19, x19, #0xff
     c78:	d53be002 	mrs	x2, cntfrq_el0
     c7c:	d0000801 	adrp	x1, 102000 <init_lock>
     c80:	d2800020 	mov	x0, #0x1                   	// #1
     c84:	f9000422 	str	x2, [x1, #8]
     c88:	d51be320 	msr	cntv_ctl_el0, x0
     c8c:	b5000173 	cbnz	x19, cb8 <arch_init+0x58>
     c90:	90000014 	adrp	x20, 0 <_start>
     c94:	91000294 	add	x20, x20, #0x0
     c98:	f100027f 	cmp	x19, #0x0
     c9c:	aa1403e1 	mov	x1, x20
     ca0:	9a9f1673 	csinc	x19, x19, xzr, ne	// ne = any
     ca4:	d2800002 	mov	x2, #0x0                   	// #0
     ca8:	aa1303e0 	mov	x0, x19
     cac:	91000673 	add	x19, x19, #0x1
     cb0:	94000024 	bl	d40 <psci_cpu_on>
     cb4:	34ffff20 	cbz	w0, c98 <arch_init+0x38>
     cb8:	d50342ff 	msr	daifclr, #0x2
     cbc:	a94153f3 	ldp	x19, x20, [sp, #16]
     cc0:	a8c27bfd 	ldp	x29, x30, [sp], #32
     cc4:	d65f03c0 	ret
	...

0000000000000ce0 <smc_call>:
     ce0:	d4000003 	smc	#0x0
     ce4:	d65f03c0 	ret

0000000000000ce8 <psci_version>:
     ce8:	d2b08000 	mov	x0, #0x84000000            	// #2214592512
     cec:	d2800001 	mov	x1, #0x0                   	// #0
     cf0:	d2800002 	mov	x2, #0x0                   	// #0
     cf4:	d4000003 	smc	#0x0
     cf8:	d65f03c0 	ret
     cfc:	d503201f 	nop

0000000000000d00 <psci_cpu_suspend>:
     d00:	2a0003e3 	mov	w3, w0
     d04:	d2800020 	mov	x0, #0x1                   	// #1
     d08:	aa0103e2 	mov	x2, x1
     d0c:	f2b88000 	movk	x0, #0xc400, lsl #16
     d10:	2a0303e1 	mov	w1, w3
     d14:	d4000003 	smc	#0x0
     d18:	d65f03c0 	ret
     d1c:	d503201f 	nop

0000000000000d20 <psci_cpu_off>:
     d20:	d2800040 	mov	x0, #0x2                   	// #2
     d24:	d2800001 	mov	x1, #0x0                   	// #0
     d28:	f2b08000 	movk	x0, #0x8400, lsl #16
     d2c:	d2800002 	mov	x2, #0x0                   	// #0
     d30:	d4000003 	smc	#0x0
     d34:	d65f03c0 	ret
     d38:	d503201f 	nop
     d3c:	d503201f 	nop

0000000000000d40 <psci_cpu_on>:
     d40:	aa0003e3 	mov	x3, x0
     d44:	d2800060 	mov	x0, #0x3                   	// #3
     d48:	aa0103e2 	mov	x2, x1
     d4c:	f2b88000 	movk	x0, #0xc400, lsl #16
     d50:	aa0303e1 	mov	x1, x3
     d54:	d4000003 	smc	#0x0
     d58:	d65f03c0 	ret
     d5c:	d503201f 	nop

0000000000000d60 <psci_affinity_info>:
     d60:	aa0003e3 	mov	x3, x0
     d64:	d2800080 	mov	x0, #0x4                   	// #4
     d68:	2a0103e2 	mov	w2, w1
     d6c:	f2b88000 	movk	x0, #0xc400, lsl #16
     d70:	aa0303e1 	mov	x1, x3
     d74:	d4000003 	smc	#0x0
     d78:	d65f03c0 	ret
     d7c:	00000000 	udf	#0

0000000000000d80 <irq_enable>:
     d80:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
     d84:	52800021 	mov	w1, #0x1                   	// #1
     d88:	910003fd 	mov	x29, sp
     d8c:	f9000bf3 	str	x19, [sp, #16]
     d90:	2a0003f3 	mov	w19, w0
     d94:	aa1303e0 	mov	x0, x19
     d98:	9400007e 	bl	f90 <gic_set_enable>
     d9c:	aa1303e0 	mov	x0, x19
     da0:	940000b3 	bl	106c <gic_get_trgt>
     da4:	12001c02 	and	w2, w0, #0xff
     da8:	d53800a3 	mrs	x3, mpidr_el1
     dac:	aa1303e0 	mov	x0, x19
     db0:	52800021 	mov	w1, #0x1                   	// #1
     db4:	f9400bf3 	ldr	x19, [sp, #16]
     db8:	1ac32021 	lsl	w1, w1, w3
     dbc:	a8c27bfd 	ldp	x29, x30, [sp], #32
     dc0:	2a010041 	orr	w1, w2, w1
     dc4:	1400008f 	b	1000 <gic_set_trgt>

0000000000000dc8 <irq_set_prio>:
     dc8:	2a0003e0 	mov	w0, w0
     dcc:	140000be 	b	10c4 <gic_set_prio>

0000000000000dd0 <irq_send_ipi>:
     dd0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
     dd4:	910003fd 	mov	x29, sp
     dd8:	a90153f3 	stp	x19, x20, [sp, #16]
     ddc:	aa0003f4 	mov	x20, x0
     de0:	d2800013 	mov	x19, #0x0                   	// #0
     de4:	14000004 	b	df4 <irq_send_ipi+0x24>
     de8:	91000673 	add	x19, x19, #0x1
     dec:	f101027f 	cmp	x19, #0x40
     df0:	54000120 	b.eq	e14 <irq_send_ipi+0x44>  // b.none
     df4:	9ad32681 	lsr	x1, x20, x19
     df8:	3607ff81 	tbz	w1, #0, de8 <irq_send_ipi+0x18>
     dfc:	aa1303e0 	mov	x0, x19
     e00:	d2800001 	mov	x1, #0x0                   	// #0
     e04:	91000673 	add	x19, x19, #0x1
     e08:	940000a6 	bl	10a0 <gic_send_sgi>
     e0c:	f101027f 	cmp	x19, #0x40
     e10:	54ffff21 	b.ne	df4 <irq_send_ipi+0x24>  // b.any
     e14:	a94153f3 	ldp	x19, x20, [sp, #16]
     e18:	a8c27bfd 	ldp	x29, x30, [sp], #32
     e1c:	d65f03c0 	ret

0000000000000e20 <timer_set>:
     e20:	d53be041 	mrs	x1, cntvct_el0
     e24:	8b010000 	add	x0, x0, x1
     e28:	d51be340 	msr	cntv_cval_el0, x0
     e2c:	d65f03c0 	ret

0000000000000e30 <timer_get>:
     e30:	d53be040 	mrs	x0, cntvct_el0
     e34:	d65f03c0 	ret
	...

0000000000000e40 <gicc_init>:
     e40:	b0000081 	adrp	x1, 11000 <categories+0x50>
     e44:	91130022 	add	x2, x1, #0x4c0
     e48:	12800000 	mov	w0, #0xffffffff            	// #-1
     e4c:	f9426021 	ldr	x1, [x1, #1216]
     e50:	f9400442 	ldr	x2, [x2, #8]
     e54:	b9018020 	str	w0, [x1, #384]
     e58:	b9028020 	str	w0, [x1, #640]
     e5c:	b9038020 	str	w0, [x1, #896]
     e60:	b90f1020 	str	w0, [x1, #3856]
     e64:	b90f1420 	str	w0, [x1, #3860]
     e68:	b90f1820 	str	w0, [x1, #3864]
     e6c:	b90f1c20 	str	w0, [x1, #3868]
     e70:	b9040020 	str	w0, [x1, #1024]
     e74:	b9040420 	str	w0, [x1, #1028]
     e78:	b9040820 	str	w0, [x1, #1032]
     e7c:	b9040c20 	str	w0, [x1, #1036]
     e80:	b9041020 	str	w0, [x1, #1040]
     e84:	b9041420 	str	w0, [x1, #1044]
     e88:	b9041820 	str	w0, [x1, #1048]
     e8c:	b9041c20 	str	w0, [x1, #1052]
     e90:	b9040020 	str	w0, [x1, #1024]
     e94:	b9040420 	str	w0, [x1, #1028]
     e98:	b9040820 	str	w0, [x1, #1032]
     e9c:	b9040c20 	str	w0, [x1, #1036]
     ea0:	b9041020 	str	w0, [x1, #1040]
     ea4:	b9041420 	str	w0, [x1, #1044]
     ea8:	b9041820 	str	w0, [x1, #1048]
     eac:	b9041c20 	str	w0, [x1, #1052]
     eb0:	b9000440 	str	w0, [x2, #4]
     eb4:	b9400040 	ldr	w0, [x2]
     eb8:	32000000 	orr	w0, w0, #0x1
     ebc:	b9000040 	str	w0, [x2]
     ec0:	d65f03c0 	ret

0000000000000ec4 <gicd_init>:
     ec4:	b0000080 	adrp	x0, 11000 <categories+0x50>
     ec8:	f9426000 	ldr	x0, [x0, #1216]
     ecc:	b9400401 	ldr	w1, [x0, #4]
     ed0:	12001021 	and	w1, w1, #0x1f
     ed4:	11000423 	add	w3, w1, #0x1
     ed8:	34000141 	cbz	w1, f00 <gicd_init+0x3c>
     edc:	52800021 	mov	w1, #0x1                   	// #1
     ee0:	12800004 	mov	w4, #0xffffffff            	// #-1
     ee4:	8b214802 	add	x2, x0, w1, uxtw #2
     ee8:	11000421 	add	w1, w1, #0x1
     eec:	b9018044 	str	w4, [x2, #384]
     ef0:	b9028044 	str	w4, [x2, #640]
     ef4:	b9038044 	str	w4, [x2, #896]
     ef8:	6b01007f 	cmp	w3, w1
     efc:	54ffff41 	b.ne	ee4 <gicd_init+0x20>  // b.any
     f00:	2a0303e4 	mov	w4, w3
     f04:	d37d1462 	ubfiz	x2, x3, #3, #6
     f08:	d2800001 	mov	x1, #0x0                   	// #0
     f0c:	12800005 	mov	w5, #0xffffffff            	// #-1
     f10:	8b21c803 	add	x3, x0, w1, sxtw #2
     f14:	91000421 	add	x1, x1, #0x1
     f18:	b9040065 	str	w5, [x3, #1024]
     f1c:	eb02003f 	cmp	x1, x2
     f20:	54ffff83 	b.cc	f10 <gicd_init+0x4c>  // b.lo, b.ul, b.last
     f24:	d2800001 	mov	x1, #0x0                   	// #0
     f28:	8b21c803 	add	x3, x0, w1, sxtw #2
     f2c:	91000421 	add	x1, x1, #0x1
     f30:	b908007f 	str	wzr, [x3, #2048]
     f34:	eb02003f 	cmp	x1, x2
     f38:	54ffff83 	b.cc	f28 <gicd_init+0x64>  // b.lo, b.ul, b.last
     f3c:	d37ff883 	lsl	x3, x4, #1
     f40:	d2800001 	mov	x1, #0x0                   	// #0
     f44:	3201f3e4 	mov	w4, #0xaaaaaaaa            	// #-1431655766
     f48:	8b21c802 	add	x2, x0, w1, sxtw #2
     f4c:	91000421 	add	x1, x1, #0x1
     f50:	b90c0044 	str	w4, [x2, #3072]
     f54:	eb01007f 	cmp	x3, x1
     f58:	54ffff88 	b.hi	f48 <gicd_init+0x84>  // b.pmore
     f5c:	b9400001 	ldr	w1, [x0]
     f60:	32000021 	orr	w1, w1, #0x1
     f64:	b9000001 	str	w1, [x0]
     f68:	d65f03c0 	ret

0000000000000f6c <gic_init>:
     f6c:	d53800a0 	mrs	x0, mpidr_el1
     f70:	72001c1f 	tst	w0, #0xff
     f74:	54000040 	b.eq	f7c <gic_init+0x10>  // b.none
     f78:	17ffffb2 	b	e40 <gicc_init>
     f7c:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
     f80:	910003fd 	mov	x29, sp
     f84:	97ffffd0 	bl	ec4 <gicd_init>
     f88:	a8c17bfd 	ldp	x29, x30, [sp], #16
     f8c:	17ffffad 	b	e40 <gicc_init>

0000000000000f90 <gic_set_enable>:
     f90:	d0000802 	adrp	x2, 102000 <init_lock>
     f94:	d10043ff 	sub	sp, sp, #0x10
     f98:	12001c21 	and	w1, w1, #0xff
     f9c:	d345fc03 	lsr	x3, x0, #5
     fa0:	91004045 	add	x5, x2, #0x10
     fa4:	52800024 	mov	w4, #0x1                   	// #1
     fa8:	885ffca6 	ldaxr	w6, [x5]
     fac:	35ffffe6 	cbnz	w6, fa8 <gic_set_enable+0x18>
     fb0:	88067ca4 	stxr	w6, w4, [x5]
     fb4:	35ffffa6 	cbnz	w6, fa8 <gic_set_enable+0x18>
     fb8:	b0000085 	adrp	x5, 11000 <categories+0x50>
     fbc:	12001000 	and	w0, w0, #0x1f
     fc0:	d2800024 	mov	x4, #0x1                   	// #1
     fc4:	b9000fe6 	str	w6, [sp, #12]
     fc8:	9ac02080 	lsl	x0, x4, x0
     fcc:	f94260a4 	ldr	x4, [x5, #1216]
     fd0:	8b030883 	add	x3, x4, x3, lsl #2
     fd4:	360000c1 	tbz	w1, #0, fec <gic_set_enable+0x5c>
     fd8:	91004042 	add	x2, x2, #0x10
     fdc:	b9010060 	str	w0, [x3, #256]
     fe0:	889ffc5f 	stlr	wzr, [x2]
     fe4:	910043ff 	add	sp, sp, #0x10
     fe8:	d65f03c0 	ret
     fec:	91004042 	add	x2, x2, #0x10
     ff0:	b9018060 	str	w0, [x3, #384]
     ff4:	889ffc5f 	stlr	wzr, [x2]
     ff8:	910043ff 	add	sp, sp, #0x10
     ffc:	d65f03c0 	ret

0000000000001000 <gic_set_trgt>:
    1000:	d10043ff 	sub	sp, sp, #0x10
    1004:	d37df002 	lsl	x2, x0, #3
    1008:	b0000803 	adrp	x3, 102000 <init_lock>
    100c:	12001c21 	and	w1, w1, #0xff
    1010:	52800024 	mov	w4, #0x1                   	// #1
    1014:	d37d0400 	ubfiz	x0, x0, #3, #2
    1018:	91004065 	add	x5, x3, #0x10
    101c:	885ffca6 	ldaxr	w6, [x5]
    1020:	35ffffe6 	cbnz	w6, 101c <gic_set_trgt+0x1c>
    1024:	88067ca4 	stxr	w6, w4, [x5]
    1028:	35ffffa6 	cbnz	w6, 101c <gic_set_trgt+0x1c>
    102c:	90000083 	adrp	x3, 11000 <categories+0x50>
    1030:	d345fc42 	lsr	x2, x2, #5
    1034:	1ac02021 	lsl	w1, w1, w0
    1038:	b9000fe6 	str	w6, [sp, #12]
    103c:	f9426064 	ldr	x4, [x3, #1216]
    1040:	52801fe3 	mov	w3, #0xff                  	// #255
    1044:	1ac02063 	lsl	w3, w3, w0
    1048:	8b020880 	add	x0, x4, x2, lsl #2
    104c:	b9480002 	ldr	w2, [x0, #2048]
    1050:	4a020021 	eor	w1, w1, w2
    1054:	0a030021 	and	w1, w1, w3
    1058:	4a020021 	eor	w1, w1, w2
    105c:	b9080001 	str	w1, [x0, #2048]
    1060:	889ffcbf 	stlr	wzr, [x5]
    1064:	910043ff 	add	sp, sp, #0x10
    1068:	d65f03c0 	ret

000000000000106c <gic_get_trgt>:
    106c:	90000082 	adrp	x2, 11000 <categories+0x50>
    1070:	927ee803 	and	x3, x0, #0x1ffffffffffffffc
    1074:	d37d0400 	ubfiz	x0, x0, #3, #2
    1078:	52801fe1 	mov	w1, #0xff                  	// #255
    107c:	f9426042 	ldr	x2, [x2, #1216]
    1080:	1ac02021 	lsl	w1, w1, w0
    1084:	8b030042 	add	x2, x2, x3
    1088:	b9480042 	ldr	w2, [x2, #2048]
    108c:	0a020021 	and	w1, w1, w2
    1090:	1ac02420 	lsr	w0, w1, w0
    1094:	d65f03c0 	ret
    1098:	d503201f 	nop
    109c:	d503201f 	nop

00000000000010a0 <gic_send_sgi>:
    10a0:	90000083 	adrp	x3, 11000 <categories+0x50>
    10a4:	11004002 	add	w2, w0, #0x10
    10a8:	12000c21 	and	w1, w1, #0xf
    10ac:	d2800020 	mov	x0, #0x1                   	// #1
    10b0:	f9426063 	ldr	x3, [x3, #1216]
    10b4:	9ac22000 	lsl	x0, x0, x2
    10b8:	2a000021 	orr	w1, w1, w0
    10bc:	b90f0061 	str	w1, [x3, #3840]
    10c0:	d65f03c0 	ret

00000000000010c4 <gic_set_prio>:
    10c4:	d10043ff 	sub	sp, sp, #0x10
    10c8:	b0000804 	adrp	x4, 102000 <init_lock>
    10cc:	12001c21 	and	w1, w1, #0xff
    10d0:	52800025 	mov	w5, #0x1                   	// #1
    10d4:	d37df002 	lsl	x2, x0, #3
    10d8:	d37d0403 	ubfiz	x3, x0, #3, #2
    10dc:	91004086 	add	x6, x4, #0x10
    10e0:	885ffcc7 	ldaxr	w7, [x6]
    10e4:	35ffffe7 	cbnz	w7, 10e0 <gic_set_prio+0x1c>
    10e8:	88077cc5 	stxr	w7, w5, [x6]
    10ec:	35ffffa7 	cbnz	w7, 10e0 <gic_set_prio+0x1c>
    10f0:	90000084 	adrp	x4, 11000 <categories+0x50>
    10f4:	d345fc40 	lsr	x0, x2, #5
    10f8:	b9000fe7 	str	w7, [sp, #12]
    10fc:	52801fe2 	mov	w2, #0xff                  	// #255
    1100:	f9426084 	ldr	x4, [x4, #1216]
    1104:	1ac32021 	lsl	w1, w1, w3
    1108:	1ac32042 	lsl	w2, w2, w3
    110c:	8b000880 	add	x0, x4, x0, lsl #2
    1110:	b9440003 	ldr	w3, [x0, #1024]
    1114:	0a220062 	bic	w2, w3, w2
    1118:	2a010042 	orr	w2, w2, w1
    111c:	b9040002 	str	w2, [x0, #1024]
    1120:	889ffcdf 	stlr	wzr, [x6]
    1124:	910043ff 	add	sp, sp, #0x10
    1128:	d65f03c0 	ret

000000000000112c <gic_is_pending>:
    112c:	90000081 	adrp	x1, 11000 <categories+0x50>
    1130:	f9426022 	ldr	x2, [x1, #1216]
    1134:	d345fc01 	lsr	x1, x0, #5
    1138:	8b010841 	add	x1, x2, x1, lsl #2
    113c:	b9420021 	ldr	w1, [x1, #512]
    1140:	1ac02420 	lsr	w0, w1, w0
    1144:	12000000 	and	w0, w0, #0x1
    1148:	d65f03c0 	ret

000000000000114c <gic_set_pending>:
    114c:	52800024 	mov	w4, #0x1                   	// #1
    1150:	d345fc03 	lsr	x3, x0, #5
    1154:	b0000802 	adrp	x2, 102000 <init_lock>
    1158:	d10043ff 	sub	sp, sp, #0x10
    115c:	12001c21 	and	w1, w1, #0xff
    1160:	91004046 	add	x6, x2, #0x10
    1164:	1ac02080 	lsl	w0, w4, w0
    1168:	885ffcc5 	ldaxr	w5, [x6]
    116c:	35ffffe5 	cbnz	w5, 1168 <gic_set_pending+0x1c>
    1170:	88057cc4 	stxr	w5, w4, [x6]
    1174:	35ffffa5 	cbnz	w5, 1168 <gic_set_pending+0x1c>
    1178:	90000084 	adrp	x4, 11000 <categories+0x50>
    117c:	b9000fe5 	str	w5, [sp, #12]
    1180:	f9426084 	ldr	x4, [x4, #1216]
    1184:	8b030883 	add	x3, x4, x3, lsl #2
    1188:	360000c1 	tbz	w1, #0, 11a0 <gic_set_pending+0x54>
    118c:	91004042 	add	x2, x2, #0x10
    1190:	b9020060 	str	w0, [x3, #512]
    1194:	889ffc5f 	stlr	wzr, [x2]
    1198:	910043ff 	add	sp, sp, #0x10
    119c:	d65f03c0 	ret
    11a0:	91004042 	add	x2, x2, #0x10
    11a4:	b9028060 	str	w0, [x3, #640]
    11a8:	889ffc5f 	stlr	wzr, [x2]
    11ac:	910043ff 	add	sp, sp, #0x10
    11b0:	d65f03c0 	ret
    11b4:	d503201f 	nop
    11b8:	d503201f 	nop
    11bc:	d503201f 	nop

00000000000011c0 <gic_is_active>:
    11c0:	90000081 	adrp	x1, 11000 <categories+0x50>
    11c4:	f9426022 	ldr	x2, [x1, #1216]
    11c8:	d345fc01 	lsr	x1, x0, #5
    11cc:	8b010841 	add	x1, x2, x1, lsl #2
    11d0:	b9430021 	ldr	w1, [x1, #768]
    11d4:	1ac02420 	lsr	w0, w1, w0
    11d8:	12000000 	and	w0, w0, #0x1
    11dc:	d65f03c0 	ret

00000000000011e0 <gic_handle>:
    11e0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    11e4:	910003fd 	mov	x29, sp
    11e8:	a90153f3 	stp	x19, x20, [sp, #16]
    11ec:	90000093 	adrp	x19, 11000 <categories+0x50>
    11f0:	91130273 	add	x19, x19, #0x4c0
    11f4:	f9400660 	ldr	x0, [x19, #8]
    11f8:	b9400c14 	ldr	w20, [x0, #12]
    11fc:	12002680 	and	w0, w20, #0x3ff
    1200:	710ff41f 	cmp	w0, #0x3fd
    1204:	54000088 	b.hi	1214 <gic_handle+0x34>  // b.pmore
    1208:	97fffd86 	bl	820 <irq_handle>
    120c:	f9400660 	ldr	x0, [x19, #8]
    1210:	b9001014 	str	w20, [x0, #16]
    1214:	a94153f3 	ldp	x19, x20, [sp, #16]
    1218:	a8c27bfd 	ldp	x29, x30, [sp], #32
    121c:	d65f03c0 	ret

0000000000001220 <timer_handler>:
    1220:	b0000800 	adrp	x0, 102000 <init_lock>
    1224:	d2869b61 	mov	x1, #0x34db                	// #13531
    1228:	f2baf6c1 	movk	x1, #0xd7b6, lsl #16
    122c:	f0000fe2 	adrp	x2, 200000 <timer_flag>
    1230:	f9400400 	ldr	x0, [x0, #8]
    1234:	f2dbd041 	movk	x1, #0xde82, lsl #32
    1238:	f2e86361 	movk	x1, #0x431b, lsl #48
    123c:	52800023 	mov	w3, #0x1                   	// #1
    1240:	39000043 	strb	w3, [x2]
    1244:	8b000800 	add	x0, x0, x0, lsl #2
    1248:	8b000800 	add	x0, x0, x0, lsl #2
    124c:	8b000800 	add	x0, x0, x0, lsl #2
    1250:	d37df000 	lsl	x0, x0, #3
    1254:	9bc17c00 	umulh	x0, x0, x1
    1258:	d352fc00 	lsr	x0, x0, #18
    125c:	17fffef1 	b	e20 <timer_set>

0000000000001260 <set_ip>:
    1260:	90000081 	adrp	x1, 11000 <categories+0x50>
    1264:	72001c1f 	tst	w0, #0xff
    1268:	f9426821 	ldr	x1, [x1, #1232]
    126c:	b9400020 	ldr	w0, [x1]
    1270:	32000002 	orr	w2, w0, #0x1
    1274:	121f7800 	and	w0, w0, #0xfffffffe
    1278:	1a820000 	csel	w0, w0, w2, eq	// eq = none
    127c:	b9000020 	str	w0, [x1]
    1280:	d5033f9f 	dsb	sy
    1284:	d65f03c0 	ret

0000000000001288 <clear_ip>:
    1288:	90000081 	adrp	x1, 11000 <categories+0x50>
    128c:	72001c1f 	tst	w0, #0xff
    1290:	f9426821 	ldr	x1, [x1, #1232]
    1294:	b9400020 	ldr	w0, [x1]
    1298:	321f0002 	orr	w2, w0, #0x2
    129c:	121e7800 	and	w0, w0, #0xfffffffd
    12a0:	1a820000 	csel	w0, w0, w2, eq	// eq = none
    12a4:	b9000020 	str	w0, [x1]
    12a8:	d5033f9f 	dsb	sy
    12ac:	d65f03c0 	ret

00000000000012b0 <invalidateCache>:
    12b0:	d5087620 	dc	ivac, x0
    12b4:	d5033f9f 	dsb	sy
    12b8:	d65f03c0 	ret
    12bc:	d503201f 	nop

00000000000012c0 <invaliInstCache>:
    12c0:	d50b7520 	ic	ivau, x0
    12c4:	d5033b9f 	dsb	ish
    12c8:	d5033fdf 	isb
    12cc:	d65f03c0 	ret

00000000000012d0 <invalidate_all_instruction_cache>:
    12d0:	d508751f 	ic	iallu
    12d4:	d5033f9f 	dsb	sy
    12d8:	d5033fdf 	isb
    12dc:	d65f03c0 	ret

00000000000012e0 <invalidate_and_clean_cache>:
    12e0:	d50b7e20 	dc	civac, x0
    12e4:	d65f03c0 	ret

00000000000012e8 <invalidate_range>:
    12e8:	34000101 	cbz	w1, 1308 <invalidate_range+0x20>
    12ec:	52800002 	mov	w2, #0x0                   	// #0
    12f0:	8b224003 	add	x3, x0, w2, uxtw
    12f4:	d5087623 	dc	ivac, x3
    12f8:	d5033f9f 	dsb	sy
    12fc:	11010042 	add	w2, w2, #0x40
    1300:	6b02003f 	cmp	w1, w2
    1304:	54ffff68 	b.hi	12f0 <invalidate_range+0x8>  // b.pmore
    1308:	d5033f9f 	dsb	sy
    130c:	d65f03c0 	ret
	...

0000000000001320 <main>:
    1320:	d283f40c 	mov	x12, #0x1fa0                	// #8096
    1324:	cb2c63ff 	sub	sp, sp, x12
    1328:	a9007bfd 	stp	x29, x30, [sp]
    132c:	910003fd 	mov	x29, sp
    1330:	a90153f3 	stp	x19, x20, [sp, #16]
    1334:	a9025bf5 	stp	x21, x22, [sp, #32]
    1338:	a90363f7 	stp	x23, x24, [sp, #48]
    133c:	f90023f9 	str	x25, [sp, #64]
    1340:	d53800a0 	mrs	x0, mpidr_el1
    1344:	f0000ff5 	adrp	x21, 200000 <timer_flag>
    1348:	910002b5 	add	x21, x21, #0x0
    134c:	72001c1f 	tst	w0, #0xff
    1350:	54000bc0 	b.eq	14c8 <main+0x1a8>  // b.none
    1354:	394022a0 	ldrb	w0, [x21, #8]
    1358:	3607ffe0 	tbz	w0, #0, 1354 <main+0x34>
    135c:	d283e802 	mov	x2, #0x1f40                	// #8000
    1360:	52800001 	mov	w1, #0x0                   	// #0
    1364:	910183e0 	add	x0, sp, #0x60
    1368:	94000416 	bl	23c0 <memset>
    136c:	52800360 	mov	w0, #0x1b                  	// #27
    1370:	90000001 	adrp	x1, 1000 <gic_set_trgt>
    1374:	91088021 	add	x1, x1, #0x220
    1378:	97fffd22 	bl	800 <irq_set_handler>
    137c:	b0000800 	adrp	x0, 102000 <init_lock>
    1380:	d2869b61 	mov	x1, #0x34db                	// #13531
    1384:	f2baf6c1 	movk	x1, #0xd7b6, lsl #16
    1388:	f00017f3 	adrp	x19, 300000 <cache_buf>
    138c:	f9400400 	ldr	x0, [x0, #8]
    1390:	f2dbd041 	movk	x1, #0xde82, lsl #32
    1394:	f2e86361 	movk	x1, #0x431b, lsl #48
    1398:	91000273 	add	x19, x19, #0x0
    139c:	8b000800 	add	x0, x0, x0, lsl #2
    13a0:	8b000800 	add	x0, x0, x0, lsl #2
    13a4:	8b000800 	add	x0, x0, x0, lsl #2
    13a8:	d37df000 	lsl	x0, x0, #3
    13ac:	9bc17c00 	umulh	x0, x0, x1
    13b0:	d352fc00 	lsr	x0, x0, #18
    13b4:	97fffe9b 	bl	e20 <timer_set>
    13b8:	52800360 	mov	w0, #0x1b                  	// #27
    13bc:	97fffe71 	bl	d80 <irq_enable>
    13c0:	52800001 	mov	w1, #0x0                   	// #0
    13c4:	52800360 	mov	w0, #0x1b                  	// #27
    13c8:	97fffe80 	bl	dc8 <irq_set_prio>
    13cc:	d2800000 	mov	x0, #0x0                   	// #0
    13d0:	d2800021 	mov	x1, #0x1                   	// #1
    13d4:	f8207a61 	str	x1, [x19, x0, lsl #3]
    13d8:	91002000 	add	x0, x0, #0x8
    13dc:	f140801f 	cmp	x0, #0x20, lsl #12
    13e0:	54ffffa1 	b.ne	13d4 <main+0xb4>  // b.any
    13e4:	d5033f9f 	dsb	sy
    13e8:	90000098 	adrp	x24, 11000 <categories+0x50>
    13ec:	f9426b01 	ldr	x1, [x24, #1232]
    13f0:	b9400020 	ldr	w0, [x1]
    13f4:	32000000 	orr	w0, w0, #0x1
    13f8:	b9000020 	str	w0, [x1]
    13fc:	d5033f9f 	dsb	sy
    1400:	910183f7 	add	x23, sp, #0x60
    1404:	d2800034 	mov	x20, #0x1                   	// #1
    1408:	aa1703f9 	mov	x25, x23
    140c:	394002a0 	ldrb	w0, [x21]
    1410:	72001c1f 	tst	w0, #0xff
    1414:	54ffffc0 	b.eq	140c <main+0xec>  // b.none
    1418:	390002bf 	strb	wzr, [x21]
    141c:	97fffe85 	bl	e30 <timer_get>
    1420:	aa0003f6 	mov	x22, x0
    1424:	d2800001 	mov	x1, #0x0                   	// #0
    1428:	f8217a74 	str	x20, [x19, x1, lsl #3]
    142c:	91002021 	add	x1, x1, #0x8
    1430:	f140803f 	cmp	x1, #0x20, lsl #12
    1434:	54ffffa1 	b.ne	1428 <main+0x108>  // b.any
    1438:	d5033f9f 	dsb	sy
    143c:	97fffe7d 	bl	e30 <timer_get>
    1440:	cb160000 	sub	x0, x0, x22
    1444:	f8008720 	str	x0, [x25], #8
    1448:	d283f401 	mov	x1, #0x1fa0                	// #8096
    144c:	8b2163e0 	add	x0, sp, x1
    1450:	eb00033f 	cmp	x25, x0
    1454:	54fffdc1 	b.ne	140c <main+0xec>  // b.any
    1458:	f9426b01 	ldr	x1, [x24, #1232]
    145c:	b9400020 	ldr	w0, [x1]
    1460:	121f7800 	and	w0, w0, #0xfffffffe
    1464:	b9000020 	str	w0, [x1]
    1468:	d5033f9f 	dsb	sy
    146c:	910012a1 	add	x1, x21, #0x4
    1470:	885ffc20 	ldaxr	w0, [x1]
    1474:	35ffffe0 	cbnz	w0, 1470 <main+0x150>
    1478:	88007c34 	stxr	w0, w20, [x1]
    147c:	35ffffa0 	cbnz	w0, 1470 <main+0x150>
    1480:	f0000073 	adrp	x19, 10000 <_raise_r+0x40>
    1484:	91228273 	add	x19, x19, #0x8a0
    1488:	b9005fe0 	str	w0, [sp, #92]
    148c:	f84086e2 	ldr	x2, [x23], #8
    1490:	aa1303e0 	mov	x0, x19
    1494:	52800001 	mov	w1, #0x0                   	// #0
    1498:	940002fa 	bl	2080 <printf>
    149c:	d283f400 	mov	x0, #0x1fa0                	// #8096
    14a0:	8b2063e0 	add	x0, sp, x0
    14a4:	eb0002ff 	cmp	x23, x0
    14a8:	54ffff21 	b.ne	148c <main+0x16c>  // b.any
    14ac:	910012a0 	add	x0, x21, #0x4
    14b0:	889ffc1f 	stlr	wzr, [x0]
    14b4:	d503201f 	nop
    14b8:	d503201f 	nop
    14bc:	d503201f 	nop
    14c0:	d503207f 	wfi
    14c4:	17ffffff 	b	14c0 <main+0x1a0>
    14c8:	910012a0 	add	x0, x21, #0x4
    14cc:	52800033 	mov	w19, #0x1                   	// #1
    14d0:	885ffc01 	ldaxr	w1, [x0]
    14d4:	35ffffe1 	cbnz	w1, 14d0 <main+0x1b0>
    14d8:	88017c13 	stxr	w1, w19, [x0]
    14dc:	35ffffa1 	cbnz	w1, 14d0 <main+0x1b0>
    14e0:	f0000060 	adrp	x0, 10000 <_raise_r+0x40>
    14e4:	91224000 	add	x0, x0, #0x890
    14e8:	b9005be1 	str	w1, [sp, #88]
    14ec:	9400034d 	bl	2220 <puts>
    14f0:	910012a0 	add	x0, x21, #0x4
    14f4:	889ffc1f 	stlr	wzr, [x0]
    14f8:	390022b3 	strb	w19, [x21, #8]
    14fc:	17ffff96 	b	1354 <main+0x34>
	...

0000000000001800 <_exception_vector>:
    1800:	14000000 	b	1800 <_exception_vector>
    1804:	d503201f 	nop
    1808:	d503201f 	nop
    180c:	d503201f 	nop
    1810:	d503201f 	nop
    1814:	d503201f 	nop
    1818:	d503201f 	nop
    181c:	d503201f 	nop
    1820:	d503201f 	nop
    1824:	d503201f 	nop
    1828:	d503201f 	nop
    182c:	d503201f 	nop
    1830:	d503201f 	nop
    1834:	d503201f 	nop
    1838:	d503201f 	nop
    183c:	d503201f 	nop
    1840:	d503201f 	nop
    1844:	d503201f 	nop
    1848:	d503201f 	nop
    184c:	d503201f 	nop
    1850:	d503201f 	nop
    1854:	d503201f 	nop
    1858:	d503201f 	nop
    185c:	d503201f 	nop
    1860:	d503201f 	nop
    1864:	d503201f 	nop
    1868:	d503201f 	nop
    186c:	d503201f 	nop
    1870:	d503201f 	nop
    1874:	d503201f 	nop
    1878:	d503201f 	nop
    187c:	d503201f 	nop

0000000000001880 <curr_el_sp0_irq>:
    1880:	14000000 	b	1880 <curr_el_sp0_irq>
    1884:	d503201f 	nop
    1888:	d503201f 	nop
    188c:	d503201f 	nop
    1890:	d503201f 	nop
    1894:	d503201f 	nop
    1898:	d503201f 	nop
    189c:	d503201f 	nop
    18a0:	d503201f 	nop
    18a4:	d503201f 	nop
    18a8:	d503201f 	nop
    18ac:	d503201f 	nop
    18b0:	d503201f 	nop
    18b4:	d503201f 	nop
    18b8:	d503201f 	nop
    18bc:	d503201f 	nop
    18c0:	d503201f 	nop
    18c4:	d503201f 	nop
    18c8:	d503201f 	nop
    18cc:	d503201f 	nop
    18d0:	d503201f 	nop
    18d4:	d503201f 	nop
    18d8:	d503201f 	nop
    18dc:	d503201f 	nop
    18e0:	d503201f 	nop
    18e4:	d503201f 	nop
    18e8:	d503201f 	nop
    18ec:	d503201f 	nop
    18f0:	d503201f 	nop
    18f4:	d503201f 	nop
    18f8:	d503201f 	nop
    18fc:	d503201f 	nop

0000000000001900 <curr_el_sp0_fiq>:
    1900:	14000000 	b	1900 <curr_el_sp0_fiq>
    1904:	d503201f 	nop
    1908:	d503201f 	nop
    190c:	d503201f 	nop
    1910:	d503201f 	nop
    1914:	d503201f 	nop
    1918:	d503201f 	nop
    191c:	d503201f 	nop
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

0000000000001980 <curr_el_sp0_serror>:
    1980:	14000000 	b	1980 <curr_el_sp0_serror>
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

0000000000001a00 <curr_el_spx_sync>:
    1a00:	14000000 	b	1a00 <curr_el_spx_sync>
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

0000000000001a80 <curr_el_spx_irq>:
    1a80:	d102c3ff 	sub	sp, sp, #0xb0
    1a84:	a90007e0 	stp	x0, x1, [sp]
    1a88:	a9010fe2 	stp	x2, x3, [sp, #16]
    1a8c:	a90217e4 	stp	x4, x5, [sp, #32]
    1a90:	a9031fe6 	stp	x6, x7, [sp, #48]
    1a94:	a90427e8 	stp	x8, x9, [sp, #64]
    1a98:	a9052fea 	stp	x10, x11, [sp, #80]
    1a9c:	a90637ec 	stp	x12, x13, [sp, #96]
    1aa0:	a9073fee 	stp	x14, x15, [sp, #112]
    1aa4:	a90847f0 	stp	x16, x17, [sp, #128]
    1aa8:	a9094ff2 	stp	x18, x19, [sp, #144]
    1aac:	a90a7bfd 	stp	x29, x30, [sp, #160]
    1ab0:	97fffdcc 	bl	11e0 <gic_handle>
    1ab4:	a94007e0 	ldp	x0, x1, [sp]
    1ab8:	a9410fe2 	ldp	x2, x3, [sp, #16]
    1abc:	a94217e4 	ldp	x4, x5, [sp, #32]
    1ac0:	a9431fe6 	ldp	x6, x7, [sp, #48]
    1ac4:	a94427e8 	ldp	x8, x9, [sp, #64]
    1ac8:	a9452fea 	ldp	x10, x11, [sp, #80]
    1acc:	a94637ec 	ldp	x12, x13, [sp, #96]
    1ad0:	a9473fee 	ldp	x14, x15, [sp, #112]
    1ad4:	a94847f0 	ldp	x16, x17, [sp, #128]
    1ad8:	a9494ff2 	ldp	x18, x19, [sp, #144]
    1adc:	a94a7bfd 	ldp	x29, x30, [sp, #160]
    1ae0:	9102c3ff 	add	sp, sp, #0xb0
    1ae4:	d69f03e0 	eret
    1ae8:	d503201f 	nop
    1aec:	d503201f 	nop
    1af0:	d503201f 	nop
    1af4:	d503201f 	nop
    1af8:	d503201f 	nop
    1afc:	d503201f 	nop

0000000000001b00 <curr_el_spx_fiq>:
    1b00:	d102c3ff 	sub	sp, sp, #0xb0
    1b04:	a90007e0 	stp	x0, x1, [sp]
    1b08:	a9010fe2 	stp	x2, x3, [sp, #16]
    1b0c:	a90217e4 	stp	x4, x5, [sp, #32]
    1b10:	a9031fe6 	stp	x6, x7, [sp, #48]
    1b14:	a90427e8 	stp	x8, x9, [sp, #64]
    1b18:	a9052fea 	stp	x10, x11, [sp, #80]
    1b1c:	a90637ec 	stp	x12, x13, [sp, #96]
    1b20:	a9073fee 	stp	x14, x15, [sp, #112]
    1b24:	a90847f0 	stp	x16, x17, [sp, #128]
    1b28:	a9094ff2 	stp	x18, x19, [sp, #144]
    1b2c:	a90a7bfd 	stp	x29, x30, [sp, #160]
    1b30:	97fffdac 	bl	11e0 <gic_handle>
    1b34:	a94007e0 	ldp	x0, x1, [sp]
    1b38:	a9410fe2 	ldp	x2, x3, [sp, #16]
    1b3c:	a94217e4 	ldp	x4, x5, [sp, #32]
    1b40:	a9431fe6 	ldp	x6, x7, [sp, #48]
    1b44:	a94427e8 	ldp	x8, x9, [sp, #64]
    1b48:	a9452fea 	ldp	x10, x11, [sp, #80]
    1b4c:	a94637ec 	ldp	x12, x13, [sp, #96]
    1b50:	a9473fee 	ldp	x14, x15, [sp, #112]
    1b54:	a94847f0 	ldp	x16, x17, [sp, #128]
    1b58:	a9494ff2 	ldp	x18, x19, [sp, #144]
    1b5c:	a94a7bfd 	ldp	x29, x30, [sp, #160]
    1b60:	9102c3ff 	add	sp, sp, #0xb0
    1b64:	d69f03e0 	eret
    1b68:	d503201f 	nop
    1b6c:	d503201f 	nop
    1b70:	d503201f 	nop
    1b74:	d503201f 	nop
    1b78:	d503201f 	nop
    1b7c:	d503201f 	nop

0000000000001b80 <curr_el_spx_serror>:
    1b80:	14000000 	b	1b80 <curr_el_spx_serror>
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

0000000000001c00 <lower_el_aarch64_sync>:
    1c00:	14000000 	b	1c00 <lower_el_aarch64_sync>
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

0000000000001c80 <lower_el_aarch64_irq>:
    1c80:	14000000 	b	1c80 <lower_el_aarch64_irq>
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

0000000000001d00 <lower_el_aarch64_fiq>:
    1d00:	14000000 	b	1d00 <lower_el_aarch64_fiq>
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

0000000000001d80 <lower_el_aarch64_serror>:
    1d80:	14000000 	b	1d80 <lower_el_aarch64_serror>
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

0000000000001e00 <lower_el_aarch32_sync>:
    1e00:	14000000 	b	1e00 <lower_el_aarch32_sync>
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

0000000000001e80 <lower_el_aarch32_irq>:
    1e80:	14000000 	b	1e80 <lower_el_aarch32_irq>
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

0000000000001f00 <lower_el_aarch32_fiq>:
    1f00:	14000000 	b	1f00 <lower_el_aarch32_fiq>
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

0000000000001f80 <lower_el_aarch32_serror>:
    1f80:	14000000 	b	1f80 <lower_el_aarch32_serror>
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

0000000000002000 <_printf_r>:
    2000:	a9b07bfd 	stp	x29, x30, [sp, #-256]!
    2004:	128005ea 	mov	w10, #0xffffffd0            	// #-48
    2008:	12800fe9 	mov	w9, #0xffffff80            	// #-128
    200c:	910003fd 	mov	x29, sp
    2010:	910403e8 	add	x8, sp, #0x100
    2014:	910343eb 	add	x11, sp, #0xd0
    2018:	f9001be8 	str	x8, [sp, #48]
    201c:	aa0103e8 	mov	x8, x1
    2020:	910403e1 	add	x1, sp, #0x100
    2024:	a903afe1 	stp	x1, x11, [sp, #56]
    2028:	290927ea 	stp	w10, w9, [sp, #72]
    202c:	ad0287e0 	stp	q0, q1, [sp, #80]
    2030:	f9400801 	ldr	x1, [x0, #16]
    2034:	ad038fe2 	stp	q2, q3, [sp, #112]
    2038:	ad41fffe 	ldp	q30, q31, [sp, #48]
    203c:	ad0497e4 	stp	q4, q5, [sp, #144]
    2040:	ad059fe6 	stp	q6, q7, [sp, #176]
    2044:	ad00fffe 	stp	q30, q31, [sp, #16]
    2048:	a90d0fe2 	stp	x2, x3, [sp, #208]
    204c:	910043e3 	add	x3, sp, #0x10
    2050:	aa0803e2 	mov	x2, x8
    2054:	a90e17e4 	stp	x4, x5, [sp, #224]
    2058:	a90f1fe6 	stp	x6, x7, [sp, #240]
    205c:	94000179 	bl	2640 <_vfprintf_r>
    2060:	a8d07bfd 	ldp	x29, x30, [sp], #256
    2064:	d65f03c0 	ret
	...

0000000000002080 <printf>:
    2080:	a9af7bfd 	stp	x29, x30, [sp, #-272]!
    2084:	128006eb 	mov	w11, #0xffffffc8            	// #-56
    2088:	12800fea 	mov	w10, #0xffffff80            	// #-128
    208c:	910003fd 	mov	x29, sp
    2090:	910343ec 	add	x12, sp, #0xd0
    2094:	910443e8 	add	x8, sp, #0x110
    2098:	f0000069 	adrp	x9, 11000 <categories+0x50>
    209c:	a90323e8 	stp	x8, x8, [sp, #48]
    20a0:	aa0003e8 	mov	x8, x0
    20a4:	f90023ec 	str	x12, [sp, #64]
    20a8:	29092beb 	stp	w11, w10, [sp, #72]
    20ac:	f9427120 	ldr	x0, [x9, #1248]
    20b0:	a90d8be1 	stp	x1, x2, [sp, #216]
    20b4:	aa0803e2 	mov	x2, x8
    20b8:	ad41fffe 	ldp	q30, q31, [sp, #48]
    20bc:	a90e93e3 	stp	x3, x4, [sp, #232]
    20c0:	910043e3 	add	x3, sp, #0x10
    20c4:	a90f9be5 	stp	x5, x6, [sp, #248]
    20c8:	f90087e7 	str	x7, [sp, #264]
    20cc:	ad00fffe 	stp	q30, q31, [sp, #16]
    20d0:	ad0287e0 	stp	q0, q1, [sp, #80]
    20d4:	ad038fe2 	stp	q2, q3, [sp, #112]
    20d8:	ad0497e4 	stp	q4, q5, [sp, #144]
    20dc:	ad059fe6 	stp	q6, q7, [sp, #176]
    20e0:	f9400801 	ldr	x1, [x0, #16]
    20e4:	94000157 	bl	2640 <_vfprintf_r>
    20e8:	a8d17bfd 	ldp	x29, x30, [sp], #272
    20ec:	d65f03c0 	ret
	...

0000000000002100 <_puts_r>:
    2100:	a9ba7bfd 	stp	x29, x30, [sp, #-96]!
    2104:	910003fd 	mov	x29, sp
    2108:	a90153f3 	stp	x19, x20, [sp, #16]
    210c:	aa0003f4 	mov	x20, x0
    2110:	aa0103f3 	mov	x19, x1
    2114:	aa0103e0 	mov	x0, x1
    2118:	940000fa 	bl	2500 <strlen>
    211c:	f9402682 	ldr	x2, [x20, #72]
    2120:	91000404 	add	x4, x0, #0x1
    2124:	910103e6 	add	x6, sp, #0x40
    2128:	d0000061 	adrp	x1, 10000 <_raise_r+0x40>
    212c:	d2800023 	mov	x3, #0x1                   	// #1
    2130:	9122c021 	add	x1, x1, #0x8b0
    2134:	52800045 	mov	w5, #0x2                   	// #2
    2138:	f90017e6 	str	x6, [sp, #40]
    213c:	b90033e5 	str	w5, [sp, #48]
    2140:	f9001fe4 	str	x4, [sp, #56]
    2144:	a90403f3 	stp	x19, x0, [sp, #64]
    2148:	a9050fe1 	stp	x1, x3, [sp, #80]
    214c:	f9400a93 	ldr	x19, [x20, #16]
    2150:	b40005e2 	cbz	x2, 220c <_puts_r+0x10c>
    2154:	b940b261 	ldr	w1, [x19, #176]
    2158:	79c02260 	ldrsh	w0, [x19, #16]
    215c:	360002a1 	tbz	w1, #0, 21b0 <_puts_r+0xb0>
    2160:	37680320 	tbnz	w0, #13, 21c4 <_puts_r+0xc4>
    2164:	32130000 	orr	w0, w0, #0x2000
    2168:	12127821 	and	w1, w1, #0xffffdfff
    216c:	79002260 	strh	w0, [x19, #16]
    2170:	b900b261 	str	w1, [x19, #176]
    2174:	aa1403e0 	mov	x0, x20
    2178:	aa1303e1 	mov	x1, x19
    217c:	9100a3e2 	add	x2, sp, #0x28
    2180:	940011e8 	bl	6920 <__sfvwrite_r>
    2184:	b940b261 	ldr	w1, [x19, #176]
    2188:	7100001f 	cmp	w0, #0x0
    218c:	52800154 	mov	w20, #0xa                   	// #10
    2190:	5a9f0294 	csinv	w20, w20, wzr, eq	// eq = none
    2194:	37000061 	tbnz	w1, #0, 21a0 <_puts_r+0xa0>
    2198:	79402260 	ldrh	w0, [x19, #16]
    219c:	364801a0 	tbz	w0, #9, 21d0 <_puts_r+0xd0>
    21a0:	2a1403e0 	mov	w0, w20
    21a4:	a94153f3 	ldp	x19, x20, [sp, #16]
    21a8:	a8c67bfd 	ldp	x29, x30, [sp], #96
    21ac:	d65f03c0 	ret
    21b0:	364801c0 	tbz	w0, #9, 21e8 <_puts_r+0xe8>
    21b4:	366ffd80 	tbz	w0, #13, 2164 <_puts_r+0x64>
    21b8:	366ffde1 	tbz	w1, #13, 2174 <_puts_r+0x74>
    21bc:	12800014 	mov	w20, #0xffffffff            	// #-1
    21c0:	17fffff6 	b	2198 <_puts_r+0x98>
    21c4:	366ffd81 	tbz	w1, #13, 2174 <_puts_r+0x74>
    21c8:	12800014 	mov	w20, #0xffffffff            	// #-1
    21cc:	17fffff5 	b	21a0 <_puts_r+0xa0>
    21d0:	f9405260 	ldr	x0, [x19, #160]
    21d4:	9400006b 	bl	2380 <__retarget_lock_release_recursive>
    21d8:	2a1403e0 	mov	w0, w20
    21dc:	a94153f3 	ldp	x19, x20, [sp, #16]
    21e0:	a8c67bfd 	ldp	x29, x30, [sp], #96
    21e4:	d65f03c0 	ret
    21e8:	f9405260 	ldr	x0, [x19, #160]
    21ec:	94000045 	bl	2300 <__retarget_lock_acquire_recursive>
    21f0:	79c02260 	ldrsh	w0, [x19, #16]
    21f4:	b940b261 	ldr	w1, [x19, #176]
    21f8:	366ffb60 	tbz	w0, #13, 2164 <_puts_r+0x64>
    21fc:	366ffbc1 	tbz	w1, #13, 2174 <_puts_r+0x74>
    2200:	12800014 	mov	w20, #0xffffffff            	// #-1
    2204:	3607fca1 	tbz	w1, #0, 2198 <_puts_r+0x98>
    2208:	17ffffe6 	b	21a0 <_puts_r+0xa0>
    220c:	aa1403e0 	mov	x0, x20
    2210:	94001174 	bl	67e0 <__sinit>
    2214:	17ffffd0 	b	2154 <_puts_r+0x54>
	...

0000000000002220 <puts>:
    2220:	f0000062 	adrp	x2, 11000 <categories+0x50>
    2224:	aa0003e1 	mov	x1, x0
    2228:	f9427040 	ldr	x0, [x2, #1248]
    222c:	17ffffb5 	b	2100 <_puts_r>
	...

0000000000002240 <__errno>:
    2240:	f0000060 	adrp	x0, 11000 <categories+0x50>
    2244:	f9427000 	ldr	x0, [x0, #1248]
    2248:	d65f03c0 	ret
	...

0000000000002260 <__retarget_lock_init>:
    2260:	d65f03c0 	ret
	...

0000000000002280 <__retarget_lock_init_recursive>:
    2280:	d65f03c0 	ret
	...

00000000000022a0 <__retarget_lock_close>:
    22a0:	d65f03c0 	ret
	...

00000000000022c0 <__retarget_lock_close_recursive>:
    22c0:	d65f03c0 	ret
	...

00000000000022e0 <__retarget_lock_acquire>:
    22e0:	d65f03c0 	ret
	...

0000000000002300 <__retarget_lock_acquire_recursive>:
    2300:	d65f03c0 	ret
	...

0000000000002320 <__retarget_lock_try_acquire>:
    2320:	52800020 	mov	w0, #0x1                   	// #1
    2324:	d65f03c0 	ret
	...

0000000000002340 <__retarget_lock_try_acquire_recursive>:
    2340:	52800020 	mov	w0, #0x1                   	// #1
    2344:	d65f03c0 	ret
	...

0000000000002360 <__retarget_lock_release>:
    2360:	d65f03c0 	ret
	...

0000000000002380 <__retarget_lock_release_recursive>:
    2380:	d65f03c0 	ret
	...

00000000000023c0 <memset>:
    23c0:	d503245f 	bti	c
    23c4:	4e010c20 	dup	v0.16b, w1
    23c8:	8b020004 	add	x4, x0, x2
    23cc:	f101805f 	cmp	x2, #0x60
    23d0:	54000388 	b.hi	2440 <memset+0x80>  // b.pmore
    23d4:	f100405f 	cmp	x2, #0x10
    23d8:	540001e2 	b.cs	2414 <memset+0x54>  // b.hs, b.nlast
    23dc:	4e083c01 	mov	x1, v0.d[0]
    23e0:	36180082 	tbz	w2, #3, 23f0 <memset+0x30>
    23e4:	f9000001 	str	x1, [x0]
    23e8:	f81f8081 	stur	x1, [x4, #-8]
    23ec:	d65f03c0 	ret
    23f0:	36100082 	tbz	w2, #2, 2400 <memset+0x40>
    23f4:	b9000001 	str	w1, [x0]
    23f8:	b81fc081 	stur	w1, [x4, #-4]
    23fc:	d65f03c0 	ret
    2400:	b4000082 	cbz	x2, 2410 <memset+0x50>
    2404:	39000001 	strb	w1, [x0]
    2408:	36080042 	tbz	w2, #1, 2410 <memset+0x50>
    240c:	781fe081 	sturh	w1, [x4, #-2]
    2410:	d65f03c0 	ret
    2414:	3d800000 	str	q0, [x0]
    2418:	373000c2 	tbnz	w2, #6, 2430 <memset+0x70>
    241c:	3c9f0080 	stur	q0, [x4, #-16]
    2420:	36280062 	tbz	w2, #5, 242c <memset+0x6c>
    2424:	3d800400 	str	q0, [x0, #16]
    2428:	3c9e0080 	stur	q0, [x4, #-32]
    242c:	d65f03c0 	ret
    2430:	3d800400 	str	q0, [x0, #16]
    2434:	ad010000 	stp	q0, q0, [x0, #32]
    2438:	ad3f0080 	stp	q0, q0, [x4, #-32]
    243c:	d65f03c0 	ret
    2440:	12001c21 	and	w1, w1, #0xff
    2444:	927cec03 	and	x3, x0, #0xfffffffffffffff0
    2448:	3d800000 	str	q0, [x0]
    244c:	f102805f 	cmp	x2, #0xa0
    2450:	7a402820 	ccmp	w1, #0x0, #0x0, cs	// cs = hs, nlast
    2454:	54000241 	b.ne	249c <memset+0xdc>  // b.any
    2458:	d53b00e5 	mrs	x5, dczid_el0
    245c:	924010a5 	and	x5, x5, #0x1f
    2460:	f10010bf 	cmp	x5, #0x4
    2464:	540001c1 	b.ne	249c <memset+0xdc>  // b.any
    2468:	3d800460 	str	q0, [x3, #16]
    246c:	ad010060 	stp	q0, q0, [x3, #32]
    2470:	927ae463 	and	x3, x3, #0xffffffffffffffc0
    2474:	cb030082 	sub	x2, x4, x3
    2478:	d1020042 	sub	x2, x2, #0x80
    247c:	d503201f 	nop
    2480:	91010063 	add	x3, x3, #0x40
    2484:	d50b7423 	dc	zva, x3
    2488:	f1010042 	subs	x2, x2, #0x40
    248c:	54ffffa8 	b.hi	2480 <memset+0xc0>  // b.pmore
    2490:	ad3e0080 	stp	q0, q0, [x4, #-64]
    2494:	ad3f0080 	stp	q0, q0, [x4, #-32]
    2498:	d65f03c0 	ret
    249c:	cb030082 	sub	x2, x4, x3
    24a0:	d1004063 	sub	x3, x3, #0x10
    24a4:	d1014042 	sub	x2, x2, #0x50
    24a8:	ad010060 	stp	q0, q0, [x3, #32]
    24ac:	ad820060 	stp	q0, q0, [x3, #64]!
    24b0:	f1010042 	subs	x2, x2, #0x40
    24b4:	54ffffa8 	b.hi	24a8 <memset+0xe8>  // b.pmore
    24b8:	ad3e0080 	stp	q0, q0, [x4, #-64]
    24bc:	ad3f0080 	stp	q0, q0, [x4, #-32]
    24c0:	d65f03c0 	ret
	...

0000000000002500 <strlen>:
    2500:	d503245f 	bti	c
    2504:	92402c04 	and	x4, x0, #0xfff
    2508:	f13f809f 	cmp	x4, #0xfe0
    250c:	540006c8 	b.hi	25e4 <strlen+0xe4>  // b.pmore
    2510:	a9400c02 	ldp	x2, x3, [x0]
    2514:	b200c3e8 	mov	x8, #0x101010101010101     	// #72340172838076673
    2518:	cb080044 	sub	x4, x2, x8
    251c:	b200d845 	orr	x5, x2, #0x7f7f7f7f7f7f7f7f
    2520:	cb080066 	sub	x6, x3, x8
    2524:	b200d867 	orr	x7, x3, #0x7f7f7f7f7f7f7f7f
    2528:	ea250084 	bics	x4, x4, x5
    252c:	8a2700c5 	bic	x5, x6, x7
    2530:	fa4008a0 	ccmp	x5, #0x0, #0x0, eq	// eq = none
    2534:	54000100 	b.eq	2554 <strlen+0x54>  // b.none
    2538:	9a853084 	csel	x4, x4, x5, cc	// cc = lo, ul, last
    253c:	d2800100 	mov	x0, #0x8                   	// #8
    2540:	dac00c84 	rev	x4, x4
    2544:	9a8033e0 	csel	x0, xzr, x0, cc	// cc = lo, ul, last
    2548:	dac01084 	clz	x4, x4
    254c:	8b440c00 	add	x0, x0, x4, lsr #3
    2550:	d65f03c0 	ret
    2554:	a9410c02 	ldp	x2, x3, [x0, #16]
    2558:	cb080044 	sub	x4, x2, x8
    255c:	b200d845 	orr	x5, x2, #0x7f7f7f7f7f7f7f7f
    2560:	cb080066 	sub	x6, x3, x8
    2564:	b200d867 	orr	x7, x3, #0x7f7f7f7f7f7f7f7f
    2568:	ea250084 	bics	x4, x4, x5
    256c:	8a2700c5 	bic	x5, x6, x7
    2570:	fa4008a0 	ccmp	x5, #0x0, #0x0, eq	// eq = none
    2574:	54000140 	b.eq	259c <strlen+0x9c>  // b.none
    2578:	9a853084 	csel	x4, x4, x5, cc	// cc = lo, ul, last
    257c:	d2800300 	mov	x0, #0x18                  	// #24
    2580:	dac00c84 	rev	x4, x4
    2584:	d2800206 	mov	x6, #0x10                  	// #16
    2588:	dac01084 	clz	x4, x4
    258c:	9a8030c0 	csel	x0, x6, x0, cc	// cc = lo, ul, last
    2590:	8b440c00 	add	x0, x0, x4, lsr #3
    2594:	d65f03c0 	ret
    2598:	d503201f 	nop
    259c:	927be801 	and	x1, x0, #0xffffffffffffffe0
    25a0:	adc10821 	ldp	q1, q2, [x1, #32]!
    25a4:	6e22ac20 	uminp	v0.16b, v1.16b, v2.16b
    25a8:	6e20ac00 	uminp	v0.16b, v0.16b, v0.16b
    25ac:	0e209800 	cmeq	v0.8b, v0.8b, #0
    25b0:	9e660003 	fmov	x3, d0
    25b4:	b4ffff63 	cbz	x3, 25a0 <strlen+0xa0>
    25b8:	4e209820 	cmeq	v0.16b, v1.16b, #0
    25bc:	cb000020 	sub	x0, x1, x0
    25c0:	35000063 	cbnz	w3, 25cc <strlen+0xcc>
    25c4:	4e209840 	cmeq	v0.16b, v2.16b, #0
    25c8:	91004000 	add	x0, x0, #0x10
    25cc:	0f0c8400 	shrn	v0.8b, v0.8h, #4
    25d0:	9e660003 	fmov	x3, d0
    25d4:	dac00063 	rbit	x3, x3
    25d8:	dac01062 	clz	x2, x3
    25dc:	8b420800 	add	x0, x0, x2, lsr #2
    25e0:	d65f03c0 	ret
    25e4:	927be801 	and	x1, x0, #0xffffffffffffffe0
    25e8:	52818062 	mov	w2, #0xc03                 	// #3075
    25ec:	72b80602 	movk	w2, #0xc030, lsl #16
    25f0:	4c40a021 	ld1	{v1.16b-v2.16b}, [x1]
    25f4:	4e040c40 	dup	v0.4s, w2
    25f8:	4e209821 	cmeq	v1.16b, v1.16b, #0
    25fc:	4e209842 	cmeq	v2.16b, v2.16b, #0
    2600:	4e201c21 	and	v1.16b, v1.16b, v0.16b
    2604:	4e201c42 	and	v2.16b, v2.16b, v0.16b
    2608:	4e22bc20 	addp	v0.16b, v1.16b, v2.16b
    260c:	4e20bc00 	addp	v0.16b, v0.16b, v0.16b
    2610:	9e660003 	fmov	x3, d0
    2614:	d37ff804 	lsl	x4, x0, #1
    2618:	9ac42463 	lsr	x3, x3, x4
    261c:	b4fffc23 	cbz	x3, 25a0 <strlen+0xa0>
    2620:	dac00063 	rbit	x3, x3
    2624:	dac01060 	clz	x0, x3
    2628:	d341fc00 	lsr	x0, x0, #1
    262c:	d65f03c0 	ret
	...

0000000000002640 <_vfprintf_r>:
    2640:	d10a43ff 	sub	sp, sp, #0x290
    2644:	a9007bfd 	stp	x29, x30, [sp]
    2648:	910003fd 	mov	x29, sp
    264c:	a90153f3 	stp	x19, x20, [sp, #16]
    2650:	aa0303f4 	mov	x20, x3
    2654:	aa0003f3 	mov	x19, x0
    2658:	a9025bf5 	stp	x21, x22, [sp, #32]
    265c:	aa0103f6 	mov	x22, x1
    2660:	a9046bf9 	stp	x25, x26, [sp, #64]
    2664:	aa0203fa 	mov	x26, x2
    2668:	a9400861 	ldp	x1, x2, [x3]
    266c:	f90047e1 	str	x1, [sp, #136]
    2670:	f9400861 	ldr	x1, [x3, #16]
    2674:	f9005be2 	str	x2, [sp, #176]
    2678:	f9008be1 	str	x1, [sp, #272]
    267c:	29430861 	ldp	w1, w2, [x3, #24]
    2680:	b90087e1 	str	w1, [sp, #132]
    2684:	b9011be2 	str	w2, [sp, #280]
    2688:	9400162e 	bl	7f40 <_localeconv_r>
    268c:	f9400000 	ldr	x0, [x0]
    2690:	f90063e0 	str	x0, [sp, #192]
    2694:	97ffff9b 	bl	2500 <strlen>
    2698:	f9005fe0 	str	x0, [sp, #184]
    269c:	d2800102 	mov	x2, #0x8                   	// #8
    26a0:	9105e3e0 	add	x0, sp, #0x178
    26a4:	52800001 	mov	w1, #0x0                   	// #0
    26a8:	97ffff46 	bl	23c0 <memset>
    26ac:	b4000073 	cbz	x19, 26b8 <_vfprintf_r+0x78>
    26b0:	f9402660 	ldr	x0, [x19, #72]
    26b4:	b400d620 	cbz	x0, 4178 <_vfprintf_r+0x1b38>
    26b8:	b940b2c1 	ldr	w1, [x22, #176]
    26bc:	79c022c0 	ldrsh	w0, [x22, #16]
    26c0:	36004b01 	tbz	w1, #0, 3020 <_vfprintf_r+0x9e0>
    26c4:	3768b680 	tbnz	w0, #13, 3d94 <_vfprintf_r+0x1754>
    26c8:	32130002 	orr	w2, w0, #0x2000
    26cc:	12127821 	and	w1, w1, #0xffffdfff
    26d0:	2a0203e0 	mov	w0, w2
    26d4:	790022c2 	strh	w2, [x22, #16]
    26d8:	b900b2c1 	str	w1, [x22, #176]
    26dc:	361805a0 	tbz	w0, #3, 2790 <_vfprintf_r+0x150>
    26e0:	f9400ec1 	ldr	x1, [x22, #24]
    26e4:	b4000561 	cbz	x1, 2790 <_vfprintf_r+0x150>
    26e8:	52800341 	mov	w1, #0x1a                  	// #26
    26ec:	0a010001 	and	w1, w0, w1
    26f0:	7100283f 	cmp	w1, #0xa
    26f4:	54000600 	b.eq	27b4 <_vfprintf_r+0x174>  // b.none
    26f8:	a90363f7 	stp	x23, x24, [sp, #48]
    26fc:	910843f7 	add	x23, sp, #0x210
    2700:	f0000074 	adrp	x20, 11000 <categories+0x50>
    2704:	6d063fee 	stp	d14, d15, [sp, #96]
    2708:	2f00e40f 	movi	d15, #0x0
    270c:	911d0294 	add	x20, x20, #0x740
    2710:	a90573fb 	stp	x27, x28, [sp, #80]
    2714:	aa1703fb 	mov	x27, x23
    2718:	d0000060 	adrp	x0, 10000 <_raise_r+0x40>
    271c:	52800018 	mov	w24, #0x0                   	// #0
    2720:	912f6000 	add	x0, x0, #0xbd8
    2724:	f9003ffa 	str	x26, [sp, #120]
    2728:	f9004be0 	str	x0, [sp, #144]
    272c:	b9009bff 	str	wzr, [sp, #152]
    2730:	b900cbff 	str	wzr, [sp, #200]
    2734:	a90fffff 	stp	xzr, xzr, [sp, #248]
    2738:	f90087ff 	str	xzr, [sp, #264]
    273c:	f900cbf7 	str	x23, [sp, #400]
    2740:	b9019bff 	str	wzr, [sp, #408]
    2744:	f900d3ff 	str	xzr, [sp, #416]
    2748:	f9403ffc 	ldr	x28, [sp, #120]
    274c:	f940ea95 	ldr	x21, [x20, #464]
    2750:	940015e4 	bl	7ee0 <__locale_mb_cur_max>
    2754:	9105e3e4 	add	x4, sp, #0x178
    2758:	93407c03 	sxtw	x3, w0
    275c:	aa1c03e2 	mov	x2, x28
    2760:	9105b3e1 	add	x1, sp, #0x16c
    2764:	aa1303e0 	mov	x0, x19
    2768:	d63f02a0 	blr	x21
    276c:	7100001f 	cmp	w0, #0x0
    2770:	340005a0 	cbz	w0, 2824 <_vfprintf_r+0x1e4>
    2774:	540004ab 	b.lt	2808 <_vfprintf_r+0x1c8>  // b.tstop
    2778:	b9416fe1 	ldr	w1, [sp, #364]
    277c:	7100943f 	cmp	w1, #0x25
    2780:	54003060 	b.eq	2d8c <_vfprintf_r+0x74c>  // b.none
    2784:	93407c00 	sxtw	x0, w0
    2788:	8b00039c 	add	x28, x28, x0
    278c:	17fffff0 	b	274c <_vfprintf_r+0x10c>
    2790:	aa1603e1 	mov	x1, x22
    2794:	aa1303e0 	mov	x0, x19
    2798:	94001212 	bl	6fe0 <__swsetup_r>
    279c:	3501a7c0 	cbnz	w0, 5c94 <_vfprintf_r+0x3654>
    27a0:	79c022c0 	ldrsh	w0, [x22, #16]
    27a4:	52800341 	mov	w1, #0x1a                  	// #26
    27a8:	0a010001 	and	w1, w0, w1
    27ac:	7100283f 	cmp	w1, #0xa
    27b0:	54fffa41 	b.ne	26f8 <_vfprintf_r+0xb8>  // b.any
    27b4:	79c026c1 	ldrsh	w1, [x22, #18]
    27b8:	37fffa01 	tbnz	w1, #31, 26f8 <_vfprintf_r+0xb8>
    27bc:	b940b2c1 	ldr	w1, [x22, #176]
    27c0:	37000041 	tbnz	w1, #0, 27c8 <_vfprintf_r+0x188>
    27c4:	36492d40 	tbz	w0, #9, 4d6c <_vfprintf_r+0x272c>
    27c8:	ad407e9e 	ldp	q30, q31, [x20]
    27cc:	9104c3e3 	add	x3, sp, #0x130
    27d0:	aa1a03e2 	mov	x2, x26
    27d4:	aa1603e1 	mov	x1, x22
    27d8:	aa1303e0 	mov	x0, x19
    27dc:	3d804ffe 	str	q30, [sp, #304]
    27e0:	3d80047f 	str	q31, [x3, #16]
    27e4:	94000dd7 	bl	5f40 <__sbprintf>
    27e8:	2a0003f4 	mov	w20, w0
    27ec:	a9407bfd 	ldp	x29, x30, [sp]
    27f0:	2a1403e0 	mov	w0, w20
    27f4:	a94153f3 	ldp	x19, x20, [sp, #16]
    27f8:	a9425bf5 	ldp	x21, x22, [sp, #32]
    27fc:	a9446bf9 	ldp	x25, x26, [sp, #64]
    2800:	910a43ff 	add	sp, sp, #0x290
    2804:	d65f03c0 	ret
    2808:	9105e3e0 	add	x0, sp, #0x178
    280c:	d2800102 	mov	x2, #0x8                   	// #8
    2810:	52800001 	mov	w1, #0x0                   	// #0
    2814:	97fffeeb 	bl	23c0 <memset>
    2818:	d2800020 	mov	x0, #0x1                   	// #1
    281c:	8b00039c 	add	x28, x28, x0
    2820:	17ffffcb 	b	274c <_vfprintf_r+0x10c>
    2824:	2a0003f9 	mov	w25, w0
    2828:	f9403fe0 	ldr	x0, [sp, #120]
    282c:	cb000380 	sub	x0, x28, x0
    2830:	2a0003fa 	mov	w26, w0
    2834:	3400f740 	cbz	w0, 471c <_vfprintf_r+0x20dc>
    2838:	f9403fe1 	ldr	x1, [sp, #120]
    283c:	93407f42 	sxtw	x2, w26
    2840:	f940d3e0 	ldr	x0, [sp, #416]
    2844:	a9000b61 	stp	x1, x2, [x27]
    2848:	9100437b 	add	x27, x27, #0x10
    284c:	b9419be1 	ldr	w1, [sp, #408]
    2850:	8b020000 	add	x0, x0, x2
    2854:	f900d3e0 	str	x0, [sp, #416]
    2858:	11000420 	add	w0, w1, #0x1
    285c:	b9019be0 	str	w0, [sp, #408]
    2860:	71001c1f 	cmp	w0, #0x7
    2864:	54003d0c 	b.gt	3004 <_vfprintf_r+0x9c4>
    2868:	0b1a0318 	add	w24, w24, w26
    286c:	3400f599 	cbz	w25, 471c <_vfprintf_r+0x20dc>
    2870:	39400789 	ldrb	w9, [x28, #1]
    2874:	91000795 	add	x21, x28, #0x1
    2878:	5280000b 	mov	w11, #0x0                   	// #0
    287c:	5280000a 	mov	w10, #0x0                   	// #0
    2880:	12800007 	mov	w7, #0xffffffff            	// #-1
    2884:	2a0b03f9 	mov	w25, w11
    2888:	2a0a03fa 	mov	w26, w10
    288c:	2a0703fc 	mov	w28, w7
    2890:	39057fff 	strb	wzr, [sp, #351]
    2894:	910006b5 	add	x21, x21, #0x1
    2898:	51008120 	sub	w0, w9, #0x20
    289c:	7101681f 	cmp	w0, #0x5a
    28a0:	540000c8 	b.hi	28b8 <_vfprintf_r+0x278>  // b.pmore
    28a4:	f9404be1 	ldr	x1, [sp, #144]
    28a8:	78605820 	ldrh	w0, [x1, w0, uxtw #1]
    28ac:	10000061 	adr	x1, 28b8 <_vfprintf_r+0x278>
    28b0:	8b20a820 	add	x0, x1, w0, sxth #2
    28b4:	d61f0000 	br	x0
    28b8:	f9003ff5 	str	x21, [sp, #120]
    28bc:	2a1903eb 	mov	w11, w25
    28c0:	2a1a03ea 	mov	w10, w26
    28c4:	3400f2c9 	cbz	w9, 471c <_vfprintf_r+0x20dc>
    28c8:	5280003a 	mov	w26, #0x1                   	// #1
    28cc:	9106a3e5 	add	x5, sp, #0x1a8
    28d0:	2a1a03e8 	mov	w8, w26
    28d4:	d2800019 	mov	x25, #0x0                   	// #0
    28d8:	52800007 	mov	w7, #0x0                   	// #0
    28dc:	52800004 	mov	w4, #0x0                   	// #0
    28e0:	b900a3ff 	str	wzr, [sp, #160]
    28e4:	b900abff 	str	wzr, [sp, #168]
    28e8:	39057fff 	strb	wzr, [sp, #351]
    28ec:	3906a3e9 	strb	w9, [sp, #424]
    28f0:	f940d3e0 	ldr	x0, [sp, #416]
    28f4:	5280108f 	mov	w15, #0x84                  	// #132
    28f8:	6a0f015c 	ands	w28, w10, w15
    28fc:	aa0003e2 	mov	x2, x0
    2900:	54002fe0 	b.eq	2efc <_vfprintf_r+0x8bc>  // b.none
    2904:	39457fe1 	ldrb	w1, [sp, #351]
    2908:	34000321 	cbz	w1, 296c <_vfprintf_r+0x32c>
    290c:	b9419bf0 	ldr	w16, [sp, #408]
    2910:	5280000d 	mov	w13, #0x0                   	// #0
    2914:	91000400 	add	x0, x0, #0x1
    2918:	11000610 	add	w16, w16, #0x1
    291c:	b9019bf0 	str	w16, [sp, #408]
    2920:	91057fe1 	add	x1, sp, #0x15f
    2924:	f900d3e0 	str	x0, [sp, #416]
    2928:	d2800022 	mov	x2, #0x1                   	// #1
    292c:	a9000b61 	stp	x1, x2, [x27]
    2930:	9100437b 	add	x27, x27, #0x10
    2934:	71001e1f 	cmp	w16, #0x7
    2938:	54003b0c 	b.gt	3098 <_vfprintf_r+0xa58>
    293c:	3400018d 	cbz	w13, 296c <_vfprintf_r+0x32c>
    2940:	b9419bf0 	ldr	w16, [sp, #408]
    2944:	91000800 	add	x0, x0, #0x2
    2948:	11000610 	add	w16, w16, #0x1
    294c:	b9019bf0 	str	w16, [sp, #408]
    2950:	910583e1 	add	x1, sp, #0x160
    2954:	f900d3e0 	str	x0, [sp, #416]
    2958:	d2800042 	mov	x2, #0x2                   	// #2
    295c:	a9000b61 	stp	x1, x2, [x27]
    2960:	9100437b 	add	x27, x27, #0x10
    2964:	71001e1f 	cmp	w16, #0x7
    2968:	540036cc 	b.gt	3040 <_vfprintf_r+0xa00>
    296c:	7102039f 	cmp	w28, #0x80
    2970:	540021a0 	b.eq	2da4 <_vfprintf_r+0x764>  // b.none
    2974:	4b1a00e7 	sub	w7, w7, w26
    2978:	710000ff 	cmp	w7, #0x0
    297c:	5400048c 	b.gt	2a0c <_vfprintf_r+0x3cc>
    2980:	37400e4a 	tbnz	w10, #8, 2b48 <_vfprintf_r+0x508>
    2984:	b9419be1 	ldr	w1, [sp, #408]
    2988:	93407f4c 	sxtw	x12, w26
    298c:	8b0c0000 	add	x0, x0, x12
    2990:	f900d3e0 	str	x0, [sp, #416]
    2994:	11000421 	add	w1, w1, #0x1
    2998:	b9019be1 	str	w1, [sp, #408]
    299c:	a9003365 	stp	x5, x12, [x27]
    29a0:	71001c3f 	cmp	w1, #0x7
    29a4:	54001a2c 	b.gt	2ce8 <_vfprintf_r+0x6a8>
    29a8:	9100437b 	add	x27, x27, #0x10
    29ac:	3610008a 	tbz	w10, #2, 29bc <_vfprintf_r+0x37c>
    29b0:	4b08017a 	sub	w26, w11, w8
    29b4:	7100035f 	cmp	w26, #0x0
    29b8:	54007c0c 	b.gt	3938 <_vfprintf_r+0x12f8>
    29bc:	6b08017f 	cmp	w11, w8
    29c0:	1a88a163 	csel	w3, w11, w8, ge	// ge = tcont
    29c4:	0b030318 	add	w24, w24, w3
    29c8:	b5001b20 	cbnz	x0, 2d2c <_vfprintf_r+0x6ec>
    29cc:	b9019bff 	str	wzr, [sp, #408]
    29d0:	b4000099 	cbz	x25, 29e0 <_vfprintf_r+0x3a0>
    29d4:	aa1903e1 	mov	x1, x25
    29d8:	aa1303e0 	mov	x0, x19
    29dc:	94001d51 	bl	9f20 <_free_r>
    29e0:	aa1703fb 	mov	x27, x23
    29e4:	17ffff59 	b	2748 <_vfprintf_r+0x108>
    29e8:	5100c120 	sub	w0, w9, #0x30
    29ec:	52800019 	mov	w25, #0x0                   	// #0
    29f0:	384016a9 	ldrb	w9, [x21], #1
    29f4:	0b190b2b 	add	w11, w25, w25, lsl #2
    29f8:	0b0b0419 	add	w25, w0, w11, lsl #1
    29fc:	5100c120 	sub	w0, w9, #0x30
    2a00:	7100241f 	cmp	w0, #0x9
    2a04:	54ffff69 	b.ls	29f0 <_vfprintf_r+0x3b0>  // b.plast
    2a08:	17ffffa4 	b	2898 <_vfprintf_r+0x258>
    2a0c:	d000006d 	adrp	x13, 10000 <_raise_r+0x40>
    2a10:	b9419be1 	ldr	w1, [sp, #408]
    2a14:	913241bc 	add	x28, x13, #0xc90
    2a18:	710040ff 	cmp	w7, #0x10
    2a1c:	540005cd 	b.le	2ad4 <_vfprintf_r+0x494>
    2a20:	aa1b03e2 	mov	x2, x27
    2a24:	2a0703f5 	mov	w21, w7
    2a28:	2a1a03fb 	mov	w27, w26
    2a2c:	d280020e 	mov	x14, #0x10                  	// #16
    2a30:	aa1c03fa 	mov	x26, x28
    2a34:	2a0403fc 	mov	w28, w4
    2a38:	b900d3eb 	str	w11, [sp, #208]
    2a3c:	b900dbe9 	str	w9, [sp, #216]
    2a40:	f90073e5 	str	x5, [sp, #224]
    2a44:	b900ebea 	str	w10, [sp, #232]
    2a48:	b900f3e8 	str	w8, [sp, #240]
    2a4c:	14000004 	b	2a5c <_vfprintf_r+0x41c>
    2a50:	510042b5 	sub	w21, w21, #0x10
    2a54:	710042bf 	cmp	w21, #0x10
    2a58:	540002ad 	b.le	2aac <_vfprintf_r+0x46c>
    2a5c:	91004000 	add	x0, x0, #0x10
    2a60:	11000421 	add	w1, w1, #0x1
    2a64:	b9019be1 	str	w1, [sp, #408]
    2a68:	91004042 	add	x2, x2, #0x10
    2a6c:	f900d3e0 	str	x0, [sp, #416]
    2a70:	a93f385a 	stp	x26, x14, [x2, #-16]
    2a74:	71001c3f 	cmp	w1, #0x7
    2a78:	54fffecd 	b.le	2a50 <_vfprintf_r+0x410>
    2a7c:	910643e2 	add	x2, sp, #0x190
    2a80:	aa1603e1 	mov	x1, x22
    2a84:	aa1303e0 	mov	x0, x19
    2a88:	94000d6e 	bl	6040 <__sprint_r>
    2a8c:	350015a0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    2a90:	510042b5 	sub	w21, w21, #0x10
    2a94:	b9419be1 	ldr	w1, [sp, #408]
    2a98:	f940d3e0 	ldr	x0, [sp, #416]
    2a9c:	aa1703e2 	mov	x2, x23
    2aa0:	d280020e 	mov	x14, #0x10                  	// #16
    2aa4:	710042bf 	cmp	w21, #0x10
    2aa8:	54fffdac 	b.gt	2a5c <_vfprintf_r+0x41c>
    2aac:	f94073e5 	ldr	x5, [sp, #224]
    2ab0:	2a1c03e4 	mov	w4, w28
    2ab4:	b940d3eb 	ldr	w11, [sp, #208]
    2ab8:	aa1a03fc 	mov	x28, x26
    2abc:	b940dbe9 	ldr	w9, [sp, #216]
    2ac0:	2a1b03fa 	mov	w26, w27
    2ac4:	b940ebea 	ldr	w10, [sp, #232]
    2ac8:	2a1503e7 	mov	w7, w21
    2acc:	b940f3e8 	ldr	w8, [sp, #240]
    2ad0:	aa0203fb 	mov	x27, x2
    2ad4:	93407ce7 	sxtw	x7, w7
    2ad8:	11000421 	add	w1, w1, #0x1
    2adc:	8b070000 	add	x0, x0, x7
    2ae0:	b9019be1 	str	w1, [sp, #408]
    2ae4:	f900d3e0 	str	x0, [sp, #416]
    2ae8:	9100437b 	add	x27, x27, #0x10
    2aec:	a93f1f7c 	stp	x28, x7, [x27, #-16]
    2af0:	71001c3f 	cmp	w1, #0x7
    2af4:	54fff46d 	b.le	2980 <_vfprintf_r+0x340>
    2af8:	910643e2 	add	x2, sp, #0x190
    2afc:	aa1603e1 	mov	x1, x22
    2b00:	aa1303e0 	mov	x0, x19
    2b04:	b900d3eb 	str	w11, [sp, #208]
    2b08:	b900dbe9 	str	w9, [sp, #216]
    2b0c:	f90073e5 	str	x5, [sp, #224]
    2b10:	b900ebea 	str	w10, [sp, #232]
    2b14:	b900f3e8 	str	w8, [sp, #240]
    2b18:	b9011fe4 	str	w4, [sp, #284]
    2b1c:	94000d49 	bl	6040 <__sprint_r>
    2b20:	35001100 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    2b24:	b940ebea 	ldr	w10, [sp, #232]
    2b28:	aa1703fb 	mov	x27, x23
    2b2c:	f94073e5 	ldr	x5, [sp, #224]
    2b30:	f940d3e0 	ldr	x0, [sp, #416]
    2b34:	b940d3eb 	ldr	w11, [sp, #208]
    2b38:	b940dbe9 	ldr	w9, [sp, #216]
    2b3c:	b940f3e8 	ldr	w8, [sp, #240]
    2b40:	b9411fe4 	ldr	w4, [sp, #284]
    2b44:	3647f20a 	tbz	w10, #8, 2984 <_vfprintf_r+0x344>
    2b48:	7101953f 	cmp	w9, #0x65
    2b4c:	54001e4d 	b.le	2f14 <_vfprintf_r+0x8d4>
    2b50:	1e6021e8 	fcmp	d15, #0.0
    2b54:	540007e1 	b.ne	2c50 <_vfprintf_r+0x610>  // b.any
    2b58:	b9419be1 	ldr	w1, [sp, #408]
    2b5c:	91000400 	add	x0, x0, #0x1
    2b60:	f900d3e0 	str	x0, [sp, #416]
    2b64:	d0000062 	adrp	x2, 10000 <_raise_r+0x40>
    2b68:	11000421 	add	w1, w1, #0x1
    2b6c:	b9019be1 	str	w1, [sp, #408]
    2b70:	91244042 	add	x2, x2, #0x910
    2b74:	d2800024 	mov	x4, #0x1                   	// #1
    2b78:	a9001362 	stp	x2, x4, [x27]
    2b7c:	9100437b 	add	x27, x27, #0x10
    2b80:	71001c3f 	cmp	w1, #0x7
    2b84:	5400c58c 	b.gt	4434 <_vfprintf_r+0x1df4>
    2b88:	b9409be2 	ldr	w2, [sp, #152]
    2b8c:	b9416be1 	ldr	w1, [sp, #360]
    2b90:	6b02003f 	cmp	w1, w2
    2b94:	5400904a 	b.ge	3d9c <_vfprintf_r+0x175c>  // b.tcont
    2b98:	a94b8fe2 	ldp	x2, x3, [sp, #184]
    2b9c:	9100437b 	add	x27, x27, #0x10
    2ba0:	b9419be1 	ldr	w1, [sp, #408]
    2ba4:	11000421 	add	w1, w1, #0x1
    2ba8:	b9019be1 	str	w1, [sp, #408]
    2bac:	8b020000 	add	x0, x0, x2
    2bb0:	f900d3e0 	str	x0, [sp, #416]
    2bb4:	a93f0b63 	stp	x3, x2, [x27, #-16]
    2bb8:	71001c3f 	cmp	w1, #0x7
    2bbc:	54009fac 	b.gt	3fb0 <_vfprintf_r+0x1970>
    2bc0:	b9409be1 	ldr	w1, [sp, #152]
    2bc4:	5100043a 	sub	w26, w1, #0x1
    2bc8:	7100035f 	cmp	w26, #0x0
    2bcc:	54ffef0d 	b.le	29ac <_vfprintf_r+0x36c>
    2bd0:	d000006d 	adrp	x13, 10000 <_raise_r+0x40>
    2bd4:	b9419be1 	ldr	w1, [sp, #408]
    2bd8:	913241bc 	add	x28, x13, #0xc90
    2bdc:	7100435f 	cmp	w26, #0x10
    2be0:	5400d18d 	b.le	4610 <_vfprintf_r+0x1fd0>
    2be4:	aa1b03e2 	mov	x2, x27
    2be8:	d2800215 	mov	x21, #0x10                  	// #16
    2bec:	aa1c03fb 	mov	x27, x28
    2bf0:	2a0803fc 	mov	w28, w8
    2bf4:	b900a3eb 	str	w11, [sp, #160]
    2bf8:	b900abea 	str	w10, [sp, #168]
    2bfc:	14000004 	b	2c0c <_vfprintf_r+0x5cc>
    2c00:	5100435a 	sub	w26, w26, #0x10
    2c04:	7100435f 	cmp	w26, #0x10
    2c08:	5400cfad 	b.le	45fc <_vfprintf_r+0x1fbc>
    2c0c:	91004000 	add	x0, x0, #0x10
    2c10:	11000421 	add	w1, w1, #0x1
    2c14:	b9019be1 	str	w1, [sp, #408]
    2c18:	91004042 	add	x2, x2, #0x10
    2c1c:	f900d3e0 	str	x0, [sp, #416]
    2c20:	a93f545b 	stp	x27, x21, [x2, #-16]
    2c24:	71001c3f 	cmp	w1, #0x7
    2c28:	54fffecd 	b.le	2c00 <_vfprintf_r+0x5c0>
    2c2c:	910643e2 	add	x2, sp, #0x190
    2c30:	aa1603e1 	mov	x1, x22
    2c34:	aa1303e0 	mov	x0, x19
    2c38:	94000d02 	bl	6040 <__sprint_r>
    2c3c:	35000820 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    2c40:	f940d3e0 	ldr	x0, [sp, #416]
    2c44:	aa1703e2 	mov	x2, x23
    2c48:	b9419be1 	ldr	w1, [sp, #408]
    2c4c:	17ffffed 	b	2c00 <_vfprintf_r+0x5c0>
    2c50:	b9416be2 	ldr	w2, [sp, #360]
    2c54:	7100005f 	cmp	w2, #0x0
    2c58:	5400798c 	b.gt	3b88 <_vfprintf_r+0x1548>
    2c5c:	b9419be1 	ldr	w1, [sp, #408]
    2c60:	91000400 	add	x0, x0, #0x1
    2c64:	f900d3e0 	str	x0, [sp, #416]
    2c68:	d0000064 	adrp	x4, 10000 <_raise_r+0x40>
    2c6c:	11000421 	add	w1, w1, #0x1
    2c70:	b9019be1 	str	w1, [sp, #408]
    2c74:	91244084 	add	x4, x4, #0x910
    2c78:	d2800027 	mov	x7, #0x1                   	// #1
    2c7c:	a9001f64 	stp	x4, x7, [x27]
    2c80:	9100437b 	add	x27, x27, #0x10
    2c84:	71001c3f 	cmp	w1, #0x7
    2c88:	54012c4c 	b.gt	5210 <_vfprintf_r+0x2bd0>
    2c8c:	b9409be1 	ldr	w1, [sp, #152]
    2c90:	2a020021 	orr	w1, w1, w2
    2c94:	3400f421 	cbz	w1, 4b18 <_vfprintf_r+0x24d8>
    2c98:	a94b93e3 	ldp	x3, x4, [sp, #184]
    2c9c:	91004366 	add	x6, x27, #0x10
    2ca0:	b9419be1 	ldr	w1, [sp, #408]
    2ca4:	11000421 	add	w1, w1, #0x1
    2ca8:	b9019be1 	str	w1, [sp, #408]
    2cac:	8b000060 	add	x0, x3, x0
    2cb0:	f900d3e0 	str	x0, [sp, #416]
    2cb4:	a9000f64 	stp	x4, x3, [x27]
    2cb8:	71001c3f 	cmp	w1, #0x7
    2cbc:	5400f44c 	b.gt	4b44 <_vfprintf_r+0x2504>
    2cc0:	37f94262 	tbnz	w2, #31, 550c <_vfprintf_r+0x2ecc>
    2cc4:	b9809be2 	ldrsw	x2, [sp, #152]
    2cc8:	11000421 	add	w1, w1, #0x1
    2ccc:	b9019be1 	str	w1, [sp, #408]
    2cd0:	910040db 	add	x27, x6, #0x10
    2cd4:	8b000040 	add	x0, x2, x0
    2cd8:	f900d3e0 	str	x0, [sp, #416]
    2cdc:	a90008c5 	stp	x5, x2, [x6]
    2ce0:	71001c3f 	cmp	w1, #0x7
    2ce4:	54ffe64d 	b.le	29ac <_vfprintf_r+0x36c>
    2ce8:	910643e2 	add	x2, sp, #0x190
    2cec:	aa1603e1 	mov	x1, x22
    2cf0:	aa1303e0 	mov	x0, x19
    2cf4:	b900a3eb 	str	w11, [sp, #160]
    2cf8:	b900abea 	str	w10, [sp, #168]
    2cfc:	b900d3e8 	str	w8, [sp, #208]
    2d00:	94000cd0 	bl	6040 <__sprint_r>
    2d04:	350001e0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    2d08:	f940d3e0 	ldr	x0, [sp, #416]
    2d0c:	aa1703fb 	mov	x27, x23
    2d10:	b940a3eb 	ldr	w11, [sp, #160]
    2d14:	b940abea 	ldr	w10, [sp, #168]
    2d18:	b940d3e8 	ldr	w8, [sp, #208]
    2d1c:	17ffff24 	b	29ac <_vfprintf_r+0x36c>
    2d20:	394002a9 	ldrb	w9, [x21]
    2d24:	321c035a 	orr	w26, w26, #0x10
    2d28:	17fffedb 	b	2894 <_vfprintf_r+0x254>
    2d2c:	910643e2 	add	x2, sp, #0x190
    2d30:	aa1603e1 	mov	x1, x22
    2d34:	aa1303e0 	mov	x0, x19
    2d38:	94000cc2 	bl	6040 <__sprint_r>
    2d3c:	34ffe480 	cbz	w0, 29cc <_vfprintf_r+0x38c>
    2d40:	2a1803f4 	mov	w20, w24
    2d44:	b4000099 	cbz	x25, 2d54 <_vfprintf_r+0x714>
    2d48:	aa1903e1 	mov	x1, x25
    2d4c:	aa1303e0 	mov	x0, x19
    2d50:	94001c74 	bl	9f20 <_free_r>
    2d54:	79c022c0 	ldrsh	w0, [x22, #16]
    2d58:	b940b2c1 	ldr	w1, [x22, #176]
    2d5c:	36001ce1 	tbz	w1, #0, 30f8 <_vfprintf_r+0xab8>
    2d60:	373145a0 	tbnz	w0, #6, 5614 <_vfprintf_r+0x2fd4>
    2d64:	a94363f7 	ldp	x23, x24, [sp, #48]
    2d68:	a94573fb 	ldp	x27, x28, [sp, #80]
    2d6c:	6d463fee 	ldp	d14, d15, [sp, #96]
    2d70:	2a1403e0 	mov	w0, w20
    2d74:	a9407bfd 	ldp	x29, x30, [sp]
    2d78:	a94153f3 	ldp	x19, x20, [sp, #16]
    2d7c:	a9425bf5 	ldp	x21, x22, [sp, #32]
    2d80:	a9446bf9 	ldp	x25, x26, [sp, #64]
    2d84:	910a43ff 	add	sp, sp, #0x290
    2d88:	d65f03c0 	ret
    2d8c:	2a0003f9 	mov	w25, w0
    2d90:	f9403fe0 	ldr	x0, [sp, #120]
    2d94:	cb000380 	sub	x0, x28, x0
    2d98:	2a0003fa 	mov	w26, w0
    2d9c:	34ffd6a0 	cbz	w0, 2870 <_vfprintf_r+0x230>
    2da0:	17fffea6 	b	2838 <_vfprintf_r+0x1f8>
    2da4:	4b08016e 	sub	w14, w11, w8
    2da8:	710001df 	cmp	w14, #0x0
    2dac:	54ffde4d 	b.le	2974 <_vfprintf_r+0x334>
    2db0:	d000006d 	adrp	x13, 10000 <_raise_r+0x40>
    2db4:	b9419be1 	ldr	w1, [sp, #408]
    2db8:	913241bc 	add	x28, x13, #0xc90
    2dbc:	710041df 	cmp	w14, #0x10
    2dc0:	5400060d 	b.le	2e80 <_vfprintf_r+0x840>
    2dc4:	aa1b03e2 	mov	x2, x27
    2dc8:	2a0e03f5 	mov	w21, w14
    2dcc:	2a1a03fb 	mov	w27, w26
    2dd0:	d280020f 	mov	x15, #0x10                  	// #16
    2dd4:	aa1c03fa 	mov	x26, x28
    2dd8:	2a0403fc 	mov	w28, w4
    2ddc:	b900d3eb 	str	w11, [sp, #208]
    2de0:	b900dbe9 	str	w9, [sp, #216]
    2de4:	f90073e5 	str	x5, [sp, #224]
    2de8:	b900ebea 	str	w10, [sp, #232]
    2dec:	b900f3e7 	str	w7, [sp, #240]
    2df0:	b9011fe8 	str	w8, [sp, #284]
    2df4:	14000004 	b	2e04 <_vfprintf_r+0x7c4>
    2df8:	510042b5 	sub	w21, w21, #0x10
    2dfc:	710042bf 	cmp	w21, #0x10
    2e00:	540002ad 	b.le	2e54 <_vfprintf_r+0x814>
    2e04:	91004000 	add	x0, x0, #0x10
    2e08:	11000421 	add	w1, w1, #0x1
    2e0c:	b9019be1 	str	w1, [sp, #408]
    2e10:	91004042 	add	x2, x2, #0x10
    2e14:	f900d3e0 	str	x0, [sp, #416]
    2e18:	a93f3c5a 	stp	x26, x15, [x2, #-16]
    2e1c:	71001c3f 	cmp	w1, #0x7
    2e20:	54fffecd 	b.le	2df8 <_vfprintf_r+0x7b8>
    2e24:	910643e2 	add	x2, sp, #0x190
    2e28:	aa1603e1 	mov	x1, x22
    2e2c:	aa1303e0 	mov	x0, x19
    2e30:	94000c84 	bl	6040 <__sprint_r>
    2e34:	35fff860 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    2e38:	510042b5 	sub	w21, w21, #0x10
    2e3c:	b9419be1 	ldr	w1, [sp, #408]
    2e40:	f940d3e0 	ldr	x0, [sp, #416]
    2e44:	aa1703e2 	mov	x2, x23
    2e48:	d280020f 	mov	x15, #0x10                  	// #16
    2e4c:	710042bf 	cmp	w21, #0x10
    2e50:	54fffdac 	b.gt	2e04 <_vfprintf_r+0x7c4>
    2e54:	f94073e5 	ldr	x5, [sp, #224]
    2e58:	2a1c03e4 	mov	w4, w28
    2e5c:	b940d3eb 	ldr	w11, [sp, #208]
    2e60:	aa1a03fc 	mov	x28, x26
    2e64:	b940dbe9 	ldr	w9, [sp, #216]
    2e68:	2a1b03fa 	mov	w26, w27
    2e6c:	b940ebea 	ldr	w10, [sp, #232]
    2e70:	2a1503ee 	mov	w14, w21
    2e74:	b940f3e7 	ldr	w7, [sp, #240]
    2e78:	aa0203fb 	mov	x27, x2
    2e7c:	b9411fe8 	ldr	w8, [sp, #284]
    2e80:	93407dce 	sxtw	x14, w14
    2e84:	11000421 	add	w1, w1, #0x1
    2e88:	8b0e0000 	add	x0, x0, x14
    2e8c:	b9019be1 	str	w1, [sp, #408]
    2e90:	f900d3e0 	str	x0, [sp, #416]
    2e94:	9100437b 	add	x27, x27, #0x10
    2e98:	a93f3b7c 	stp	x28, x14, [x27, #-16]
    2e9c:	71001c3f 	cmp	w1, #0x7
    2ea0:	54ffd6ad 	b.le	2974 <_vfprintf_r+0x334>
    2ea4:	910643e2 	add	x2, sp, #0x190
    2ea8:	aa1603e1 	mov	x1, x22
    2eac:	aa1303e0 	mov	x0, x19
    2eb0:	b900d3eb 	str	w11, [sp, #208]
    2eb4:	b900dbe9 	str	w9, [sp, #216]
    2eb8:	f90073e5 	str	x5, [sp, #224]
    2ebc:	b900ebea 	str	w10, [sp, #232]
    2ec0:	b900f3e7 	str	w7, [sp, #240]
    2ec4:	b9011fe8 	str	w8, [sp, #284]
    2ec8:	b90123e4 	str	w4, [sp, #288]
    2ecc:	94000c5d 	bl	6040 <__sprint_r>
    2ed0:	35fff380 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    2ed4:	f94073e5 	ldr	x5, [sp, #224]
    2ed8:	aa1703fb 	mov	x27, x23
    2edc:	f940d3e0 	ldr	x0, [sp, #416]
    2ee0:	b940d3eb 	ldr	w11, [sp, #208]
    2ee4:	b940dbe9 	ldr	w9, [sp, #216]
    2ee8:	b940ebea 	ldr	w10, [sp, #232]
    2eec:	b940f3e7 	ldr	w7, [sp, #240]
    2ef0:	b9411fe8 	ldr	w8, [sp, #284]
    2ef4:	b94123e4 	ldr	w4, [sp, #288]
    2ef8:	17fffe9f 	b	2974 <_vfprintf_r+0x334>
    2efc:	4b08016d 	sub	w13, w11, w8
    2f00:	710001bf 	cmp	w13, #0x0
    2f04:	540063ec 	b.gt	3b80 <_vfprintf_r+0x1540>
    2f08:	39457fe1 	ldrb	w1, [sp, #351]
    2f0c:	34ffd341 	cbz	w1, 2974 <_vfprintf_r+0x334>
    2f10:	17fffe7f 	b	290c <_vfprintf_r+0x2cc>
    2f14:	b9419be1 	ldr	w1, [sp, #408]
    2f18:	91000400 	add	x0, x0, #0x1
    2f1c:	b9409be2 	ldr	w2, [sp, #152]
    2f20:	91004364 	add	x4, x27, #0x10
    2f24:	11000421 	add	w1, w1, #0x1
    2f28:	7100045f 	cmp	w2, #0x1
    2f2c:	540014ed 	b.le	31c8 <_vfprintf_r+0xb88>
    2f30:	b9019be1 	str	w1, [sp, #408]
    2f34:	d2800022 	mov	x2, #0x1                   	// #1
    2f38:	f900d3e0 	str	x0, [sp, #416]
    2f3c:	a9000b65 	stp	x5, x2, [x27]
    2f40:	71001c3f 	cmp	w1, #0x7
    2f44:	5400706c 	b.gt	3d50 <_vfprintf_r+0x1710>
    2f48:	a94b8fe2 	ldp	x2, x3, [sp, #184]
    2f4c:	11000421 	add	w1, w1, #0x1
    2f50:	b9019be1 	str	w1, [sp, #408]
    2f54:	91004084 	add	x4, x4, #0x10
    2f58:	8b020000 	add	x0, x0, x2
    2f5c:	f900d3e0 	str	x0, [sp, #416]
    2f60:	a93f0883 	stp	x3, x2, [x4, #-16]
    2f64:	71001c3f 	cmp	w1, #0x7
    2f68:	54006cac 	b.gt	3cfc <_vfprintf_r+0x16bc>
    2f6c:	1e6021e8 	fcmp	d15, #0.0
    2f70:	b9409be2 	ldr	w2, [sp, #152]
    2f74:	5100045a 	sub	w26, w2, #0x1
    2f78:	54001540 	b.eq	3220 <_vfprintf_r+0xbe0>  // b.none
    2f7c:	93407f5a 	sxtw	x26, w26
    2f80:	11000421 	add	w1, w1, #0x1
    2f84:	8b1a0000 	add	x0, x0, x26
    2f88:	b9019be1 	str	w1, [sp, #408]
    2f8c:	f900d3e0 	str	x0, [sp, #416]
    2f90:	910004a5 	add	x5, x5, #0x1
    2f94:	a9006885 	stp	x5, x26, [x4]
    2f98:	71001c3f 	cmp	w1, #0x7
    2f9c:	54007dcc 	b.gt	3f54 <_vfprintf_r+0x1914>
    2fa0:	91004084 	add	x4, x4, #0x10
    2fa4:	b980cbe2 	ldrsw	x2, [sp, #200]
    2fa8:	11000421 	add	w1, w1, #0x1
    2fac:	b9019be1 	str	w1, [sp, #408]
    2fb0:	9105c3e5 	add	x5, sp, #0x170
    2fb4:	8b000040 	add	x0, x2, x0
    2fb8:	f900d3e0 	str	x0, [sp, #416]
    2fbc:	a9000885 	stp	x5, x2, [x4]
    2fc0:	9100409b 	add	x27, x4, #0x10
    2fc4:	71001c3f 	cmp	w1, #0x7
    2fc8:	54ffcf2d 	b.le	29ac <_vfprintf_r+0x36c>
    2fcc:	910643e2 	add	x2, sp, #0x190
    2fd0:	aa1603e1 	mov	x1, x22
    2fd4:	aa1303e0 	mov	x0, x19
    2fd8:	b900a3eb 	str	w11, [sp, #160]
    2fdc:	b900abea 	str	w10, [sp, #168]
    2fe0:	b900d3e8 	str	w8, [sp, #208]
    2fe4:	94000c17 	bl	6040 <__sprint_r>
    2fe8:	35ffeac0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    2fec:	f940d3e0 	ldr	x0, [sp, #416]
    2ff0:	aa1703fb 	mov	x27, x23
    2ff4:	b940a3eb 	ldr	w11, [sp, #160]
    2ff8:	b940abea 	ldr	w10, [sp, #168]
    2ffc:	b940d3e8 	ldr	w8, [sp, #208]
    3000:	17fffe6b 	b	29ac <_vfprintf_r+0x36c>
    3004:	910643e2 	add	x2, sp, #0x190
    3008:	aa1603e1 	mov	x1, x22
    300c:	aa1303e0 	mov	x0, x19
    3010:	94000c0c 	bl	6040 <__sprint_r>
    3014:	35013b80 	cbnz	w0, 5784 <_vfprintf_r+0x3144>
    3018:	aa1703fb 	mov	x27, x23
    301c:	17fffe13 	b	2868 <_vfprintf_r+0x228>
    3020:	36481420 	tbz	w0, #9, 32a4 <_vfprintf_r+0xc64>
    3024:	366fb520 	tbz	w0, #13, 26c8 <_vfprintf_r+0x88>
    3028:	366fb5a1 	tbz	w1, #13, 26dc <_vfprintf_r+0x9c>
    302c:	794022c0 	ldrh	w0, [x22, #16]
    3030:	36496ae0 	tbz	w0, #9, 5d8c <_vfprintf_r+0x374c>
    3034:	12800000 	mov	w0, #0xffffffff            	// #-1
    3038:	2a0003f4 	mov	w20, w0
    303c:	17ffff4d 	b	2d70 <_vfprintf_r+0x730>
    3040:	910643e2 	add	x2, sp, #0x190
    3044:	aa1603e1 	mov	x1, x22
    3048:	aa1303e0 	mov	x0, x19
    304c:	b900d3eb 	str	w11, [sp, #208]
    3050:	b900dbe9 	str	w9, [sp, #216]
    3054:	f90073e5 	str	x5, [sp, #224]
    3058:	b900ebea 	str	w10, [sp, #232]
    305c:	b900f3e7 	str	w7, [sp, #240]
    3060:	b9011fe8 	str	w8, [sp, #284]
    3064:	b90123e4 	str	w4, [sp, #288]
    3068:	94000bf6 	bl	6040 <__sprint_r>
    306c:	35ffe6a0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    3070:	f94073e5 	ldr	x5, [sp, #224]
    3074:	aa1703fb 	mov	x27, x23
    3078:	f940d3e0 	ldr	x0, [sp, #416]
    307c:	b940d3eb 	ldr	w11, [sp, #208]
    3080:	b940dbe9 	ldr	w9, [sp, #216]
    3084:	b940ebea 	ldr	w10, [sp, #232]
    3088:	b940f3e7 	ldr	w7, [sp, #240]
    308c:	b9411fe8 	ldr	w8, [sp, #284]
    3090:	b94123e4 	ldr	w4, [sp, #288]
    3094:	17fffe36 	b	296c <_vfprintf_r+0x32c>
    3098:	910643e2 	add	x2, sp, #0x190
    309c:	aa1603e1 	mov	x1, x22
    30a0:	aa1303e0 	mov	x0, x19
    30a4:	b900d3eb 	str	w11, [sp, #208]
    30a8:	b900dbed 	str	w13, [sp, #216]
    30ac:	b900e3e9 	str	w9, [sp, #224]
    30b0:	f90077e5 	str	x5, [sp, #232]
    30b4:	b900f3ea 	str	w10, [sp, #240]
    30b8:	b9011fe7 	str	w7, [sp, #284]
    30bc:	b90123e8 	str	w8, [sp, #288]
    30c0:	b9012be4 	str	w4, [sp, #296]
    30c4:	94000bdf 	bl	6040 <__sprint_r>
    30c8:	35ffe3c0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    30cc:	f94077e5 	ldr	x5, [sp, #232]
    30d0:	aa1703fb 	mov	x27, x23
    30d4:	f940d3e0 	ldr	x0, [sp, #416]
    30d8:	b940d3eb 	ldr	w11, [sp, #208]
    30dc:	b940dbed 	ldr	w13, [sp, #216]
    30e0:	b940e3e9 	ldr	w9, [sp, #224]
    30e4:	b940f3ea 	ldr	w10, [sp, #240]
    30e8:	b9411fe7 	ldr	w7, [sp, #284]
    30ec:	b94123e8 	ldr	w8, [sp, #288]
    30f0:	b9412be4 	ldr	w4, [sp, #296]
    30f4:	17fffe12 	b	293c <_vfprintf_r+0x2fc>
    30f8:	374fe340 	tbnz	w0, #9, 2d60 <_vfprintf_r+0x720>
    30fc:	f94052c0 	ldr	x0, [x22, #160]
    3100:	97fffca0 	bl	2380 <__retarget_lock_release_recursive>
    3104:	79c022c0 	ldrsh	w0, [x22, #16]
    3108:	17ffff16 	b	2d60 <_vfprintf_r+0x720>
    310c:	f9003ff5 	str	x21, [sp, #120]
    3110:	2a1903eb 	mov	w11, w25
    3114:	b9411be0 	ldr	w0, [sp, #280]
    3118:	2a1a03ea 	mov	w10, w26
    311c:	2a1c03e7 	mov	w7, w28
    3120:	36186a2a 	tbz	w10, #3, 3e64 <_vfprintf_r+0x1824>
    3124:	37f8f460 	tbnz	w0, #31, 4fb0 <_vfprintf_r+0x2970>
    3128:	f94047e0 	ldr	x0, [sp, #136]
    312c:	91003c00 	add	x0, x0, #0xf
    3130:	927cec00 	and	x0, x0, #0xfffffffffffffff0
    3134:	91004001 	add	x1, x0, #0x10
    3138:	f90047e1 	str	x1, [sp, #136]
    313c:	3dc00000 	ldr	q0, [x0]
    3140:	b900a3eb 	str	w11, [sp, #160]
    3144:	b900abe9 	str	w9, [sp, #168]
    3148:	b900d3ea 	str	w10, [sp, #208]
    314c:	b900dbe7 	str	w7, [sp, #216]
    3150:	940034bc 	bl	10440 <__trunctfdf2>
    3154:	b940a3eb 	ldr	w11, [sp, #160]
    3158:	1e60400f 	fmov	d15, d0
    315c:	b940abe9 	ldr	w9, [sp, #168]
    3160:	b940d3ea 	ldr	w10, [sp, #208]
    3164:	b940dbe7 	ldr	w7, [sp, #216]
    3168:	1e60c1fe 	fabs	d30, d15
    316c:	92f00200 	mov	x0, #0x7fefffffffffffff    	// #9218868437227405311
    3170:	9e67001f 	fmov	d31, x0
    3174:	1e7f23c0 	fcmp	d30, d31
    3178:	5400806d 	b.le	4184 <_vfprintf_r+0x1b44>
    317c:	1e6021f8 	fcmpe	d15, #0.0
    3180:	1218794a 	and	w10, w10, #0xffffff7f
    3184:	5400efa4 	b.mi	4f78 <_vfprintf_r+0x2938>  // b.first
    3188:	39457fe1 	ldrb	w1, [sp, #351]
    318c:	7101213f 	cmp	w9, #0x48
    3190:	b0000060 	adrp	x0, 10000 <_raise_r+0x40>
    3194:	b0000065 	adrp	x5, 10000 <_raise_r+0x40>
    3198:	91230000 	add	x0, x0, #0x8c0
    319c:	9122e0a5 	add	x5, x5, #0x8b8
    31a0:	9a80b0a5 	csel	x5, x5, x0, lt	// lt = tstop
    31a4:	35013e41 	cbnz	w1, 596c <_vfprintf_r+0x332c>
    31a8:	5280007a 	mov	w26, #0x3                   	// #3
    31ac:	d2800019 	mov	x25, #0x0                   	// #0
    31b0:	2a1a03e8 	mov	w8, w26
    31b4:	52800007 	mov	w7, #0x0                   	// #0
    31b8:	52800004 	mov	w4, #0x0                   	// #0
    31bc:	b900a3ff 	str	wzr, [sp, #160]
    31c0:	b900abff 	str	wzr, [sp, #168]
    31c4:	17fffdcb 	b	28f0 <_vfprintf_r+0x2b0>
    31c8:	3707eb4a 	tbnz	w10, #0, 2f30 <_vfprintf_r+0x8f0>
    31cc:	b9019be1 	str	w1, [sp, #408]
    31d0:	d2800022 	mov	x2, #0x1                   	// #1
    31d4:	f900d3e0 	str	x0, [sp, #416]
    31d8:	a9000b65 	stp	x5, x2, [x27]
    31dc:	71001c3f 	cmp	w1, #0x7
    31e0:	54ffee2d 	b.le	2fa4 <_vfprintf_r+0x964>
    31e4:	910643e2 	add	x2, sp, #0x190
    31e8:	aa1603e1 	mov	x1, x22
    31ec:	aa1303e0 	mov	x0, x19
    31f0:	b900a3eb 	str	w11, [sp, #160]
    31f4:	b900abea 	str	w10, [sp, #168]
    31f8:	b900d3e8 	str	w8, [sp, #208]
    31fc:	94000b91 	bl	6040 <__sprint_r>
    3200:	35ffda00 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    3204:	f940d3e0 	ldr	x0, [sp, #416]
    3208:	aa1703e4 	mov	x4, x23
    320c:	b940a3eb 	ldr	w11, [sp, #160]
    3210:	b940abea 	ldr	w10, [sp, #168]
    3214:	b940d3e8 	ldr	w8, [sp, #208]
    3218:	b9419be1 	ldr	w1, [sp, #408]
    321c:	17ffff62 	b	2fa4 <_vfprintf_r+0x964>
    3220:	b9409be2 	ldr	w2, [sp, #152]
    3224:	7100045f 	cmp	w2, #0x1
    3228:	54ffebed 	b.le	2fa4 <_vfprintf_r+0x964>
    322c:	b000006d 	adrp	x13, 10000 <_raise_r+0x40>
    3230:	913241bc 	add	x28, x13, #0xc90
    3234:	7100445f 	cmp	w2, #0x11
    3238:	540067ed 	b.le	3f34 <_vfprintf_r+0x18f4>
    323c:	aa1c03fb 	mov	x27, x28
    3240:	d2800215 	mov	x21, #0x10                  	// #16
    3244:	2a0803fc 	mov	w28, w8
    3248:	b900a3eb 	str	w11, [sp, #160]
    324c:	b900abea 	str	w10, [sp, #168]
    3250:	14000004 	b	3260 <_vfprintf_r+0xc20>
    3254:	5100435a 	sub	w26, w26, #0x10
    3258:	7100435f 	cmp	w26, #0x10
    325c:	5400664d 	b.le	3f24 <_vfprintf_r+0x18e4>
    3260:	91004000 	add	x0, x0, #0x10
    3264:	11000421 	add	w1, w1, #0x1
    3268:	b9019be1 	str	w1, [sp, #408]
    326c:	91004084 	add	x4, x4, #0x10
    3270:	f900d3e0 	str	x0, [sp, #416]
    3274:	a93f549b 	stp	x27, x21, [x4, #-16]
    3278:	71001c3f 	cmp	w1, #0x7
    327c:	54fffecd 	b.le	3254 <_vfprintf_r+0xc14>
    3280:	910643e2 	add	x2, sp, #0x190
    3284:	aa1603e1 	mov	x1, x22
    3288:	aa1303e0 	mov	x0, x19
    328c:	94000b6d 	bl	6040 <__sprint_r>
    3290:	35ffd580 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    3294:	f940d3e0 	ldr	x0, [sp, #416]
    3298:	aa1703e4 	mov	x4, x23
    329c:	b9419be1 	ldr	w1, [sp, #408]
    32a0:	17ffffed 	b	3254 <_vfprintf_r+0xc14>
    32a4:	f94052c0 	ldr	x0, [x22, #160]
    32a8:	97fffc16 	bl	2300 <__retarget_lock_acquire_recursive>
    32ac:	79c022c0 	ldrsh	w0, [x22, #16]
    32b0:	b940b2c1 	ldr	w1, [x22, #176]
    32b4:	366fa0a0 	tbz	w0, #13, 26c8 <_vfprintf_r+0x88>
    32b8:	366fa121 	tbz	w1, #13, 26dc <_vfprintf_r+0x9c>
    32bc:	3607eb81 	tbz	w1, #0, 302c <_vfprintf_r+0x9ec>
    32c0:	17ffff5d 	b	3034 <_vfprintf_r+0x9f4>
    32c4:	f9003ff5 	str	x21, [sp, #120]
    32c8:	2a1903eb 	mov	w11, w25
    32cc:	2a1a03ea 	mov	w10, w26
    32d0:	2a1c03e7 	mov	w7, w28
    32d4:	37285d6a 	tbnz	w10, #5, 3e80 <_vfprintf_r+0x1840>
    32d8:	37205d4a 	tbnz	w10, #4, 3e80 <_vfprintf_r+0x1840>
    32dc:	b94087e0 	ldr	w0, [sp, #132]
    32e0:	3630abaa 	tbz	w10, #6, 4854 <_vfprintf_r+0x2214>
    32e4:	37f8d1c0 	tbnz	w0, #31, 4d1c <_vfprintf_r+0x26dc>
    32e8:	f94047e0 	ldr	x0, [sp, #136]
    32ec:	91002c01 	add	x1, x0, #0xb
    32f0:	927df021 	and	x1, x1, #0xfffffffffffffff8
    32f4:	f90047e1 	str	x1, [sp, #136]
    32f8:	7980001a 	ldrsh	x26, [x0]
    32fc:	aa1a03e0 	mov	x0, x26
    3300:	b7f82740 	tbnz	x0, #63, 37e8 <_vfprintf_r+0x11a8>
    3304:	710000ff 	cmp	w7, #0x0
    3308:	540011cb 	b.lt	3540 <_vfprintf_r+0xf00>  // b.tstop
    330c:	1218794a 	and	w10, w10, #0xffffff7f
    3310:	fa400b40 	ccmp	x26, #0x0, #0x0, eq	// eq = none
    3314:	54001161 	b.ne	3540 <_vfprintf_r+0xf00>  // b.any
    3318:	39457fe0 	ldrb	w0, [sp, #351]
    331c:	910833e5 	add	x5, sp, #0x20c
    3320:	d2800019 	mov	x25, #0x0                   	// #0
    3324:	5280001a 	mov	w26, #0x0                   	// #0
    3328:	7100001f 	cmp	w0, #0x0
    332c:	52800007 	mov	w7, #0x0                   	// #0
    3330:	1a9f07e8 	cset	w8, ne	// ne = any
    3334:	52800004 	mov	w4, #0x0                   	// #0
    3338:	b900a3ff 	str	wzr, [sp, #160]
    333c:	b900abff 	str	wzr, [sp, #168]
    3340:	17fffd6c 	b	28f0 <_vfprintf_r+0x2b0>
    3344:	b94087e0 	ldr	w0, [sp, #132]
    3348:	2a1903eb 	mov	w11, w25
    334c:	f9003ff5 	str	x21, [sp, #120]
    3350:	2a1a03ea 	mov	w10, w26
    3354:	2a1c03e7 	mov	w7, w28
    3358:	37f85ae0 	tbnz	w0, #31, 3eb4 <_vfprintf_r+0x1874>
    335c:	f94047e0 	ldr	x0, [sp, #136]
    3360:	91003c01 	add	x1, x0, #0xf
    3364:	927df021 	and	x1, x1, #0xfffffffffffffff8
    3368:	f90047e1 	str	x1, [sp, #136]
    336c:	f9400005 	ldr	x5, [x0]
    3370:	39057fff 	strb	wzr, [sp, #351]
    3374:	b4009e05 	cbz	x5, 4734 <_vfprintf_r+0x20f4>
    3378:	71014d3f 	cmp	w9, #0x53
    337c:	54008780 	b.eq	446c <_vfprintf_r+0x1e2c>  // b.none
    3380:	121c0144 	and	w4, w10, #0x10
    3384:	3720874a 	tbnz	w10, #4, 446c <_vfprintf_r+0x1e2c>
    3388:	37f8caa7 	tbnz	w7, #31, 4cdc <_vfprintf_r+0x269c>
    338c:	93407ce2 	sxtw	x2, w7
    3390:	aa0503e0 	mov	x0, x5
    3394:	52800001 	mov	w1, #0x0                   	// #0
    3398:	f90053e5 	str	x5, [sp, #160]
    339c:	b900abe7 	str	w7, [sp, #168]
    33a0:	b900d3eb 	str	w11, [sp, #208]
    33a4:	b900dbea 	str	w10, [sp, #216]
    33a8:	b900e3e4 	str	w4, [sp, #224]
    33ac:	94001395 	bl	8200 <memchr>
    33b0:	f94053e5 	ldr	x5, [sp, #160]
    33b4:	aa0003f9 	mov	x25, x0
    33b8:	39457fe1 	ldrb	w1, [sp, #351]
    33bc:	b940abe7 	ldr	w7, [sp, #168]
    33c0:	b940d3eb 	ldr	w11, [sp, #208]
    33c4:	b940dbea 	ldr	w10, [sp, #216]
    33c8:	b940e3e4 	ldr	w4, [sp, #224]
    33cc:	b4012720 	cbz	x0, 58b0 <_vfprintf_r+0x3270>
    33d0:	cb050003 	sub	x3, x0, x5
    33d4:	2a0303fa 	mov	w26, w3
    33d8:	0aa37c68 	bic	w8, w3, w3, asr #31
    33dc:	34000041 	cbz	w1, 33e4 <_vfprintf_r+0xda4>
    33e0:	11000508 	add	w8, w8, #0x1
    33e4:	52800007 	mov	w7, #0x0                   	// #0
    33e8:	d2800019 	mov	x25, #0x0                   	// #0
    33ec:	52800e69 	mov	w9, #0x73                  	// #115
    33f0:	b900a3ff 	str	wzr, [sp, #160]
    33f4:	b900abff 	str	wzr, [sp, #168]
    33f8:	17fffd3e 	b	28f0 <_vfprintf_r+0x2b0>
    33fc:	f9003ff5 	str	x21, [sp, #120]
    3400:	2a1903eb 	mov	w11, w25
    3404:	2a1a03ea 	mov	w10, w26
    3408:	71010d3f 	cmp	w9, #0x43
    340c:	540061e0 	b.eq	4048 <_vfprintf_r+0x1a08>  // b.none
    3410:	372061ca 	tbnz	w10, #4, 4048 <_vfprintf_r+0x1a08>
    3414:	b94087e0 	ldr	w0, [sp, #132]
    3418:	37f8f560 	tbnz	w0, #31, 52c4 <_vfprintf_r+0x2c84>
    341c:	f94047e0 	ldr	x0, [sp, #136]
    3420:	91002c01 	add	x1, x0, #0xb
    3424:	927df021 	and	x1, x1, #0xfffffffffffffff8
    3428:	f90047e1 	str	x1, [sp, #136]
    342c:	b9400000 	ldr	w0, [x0]
    3430:	52800028 	mov	w8, #0x1                   	// #1
    3434:	9106a3f5 	add	x21, sp, #0x1a8
    3438:	2a0803fa 	mov	w26, w8
    343c:	3906a3e0 	strb	w0, [sp, #424]
    3440:	aa1503e5 	mov	x5, x21
    3444:	d2800019 	mov	x25, #0x0                   	// #0
    3448:	52800007 	mov	w7, #0x0                   	// #0
    344c:	52800004 	mov	w4, #0x0                   	// #0
    3450:	b900a3ff 	str	wzr, [sp, #160]
    3454:	b900abff 	str	wzr, [sp, #168]
    3458:	39057fff 	strb	wzr, [sp, #351]
    345c:	17fffd25 	b	28f0 <_vfprintf_r+0x2b0>
    3460:	4b1903f9 	neg	w25, w25
    3464:	f90047e0 	str	x0, [sp, #136]
    3468:	394002a9 	ldrb	w9, [x21]
    346c:	321e035a 	orr	w26, w26, #0x4
    3470:	17fffd09 	b	2894 <_vfprintf_r+0x254>
    3474:	b94087e0 	ldr	w0, [sp, #132]
    3478:	2a1903eb 	mov	w11, w25
    347c:	f9003ff5 	str	x21, [sp, #120]
    3480:	2a1c03e7 	mov	w7, w28
    3484:	321c0341 	orr	w1, w26, #0x10
    3488:	37f84c00 	tbnz	w0, #31, 3e08 <_vfprintf_r+0x17c8>
    348c:	f94047e0 	ldr	x0, [sp, #136]
    3490:	91003c02 	add	x2, x0, #0xf
    3494:	927df042 	and	x2, x2, #0xfffffffffffffff8
    3498:	f90047e2 	str	x2, [sp, #136]
    349c:	f9400000 	ldr	x0, [x0]
    34a0:	39057fff 	strb	wzr, [sp, #351]
    34a4:	1215782a 	and	w10, w1, #0xfffffbff
    34a8:	710000ff 	cmp	w7, #0x0
    34ac:	54002bab 	b.lt	3a20 <_vfprintf_r+0x13e0>  // b.tstop
    34b0:	1280900a 	mov	w10, #0xfffffb7f            	// #-1153
    34b4:	fa400800 	ccmp	x0, #0x0, #0x0, eq	// eq = none
    34b8:	0a0a002a 	and	w10, w1, w10
    34bc:	54002b21 	b.ne	3a20 <_vfprintf_r+0x13e0>  // b.any
    34c0:	12000028 	and	w8, w1, #0x1
    34c4:	36004701 	tbz	w1, #0, 3da4 <_vfprintf_r+0x1764>
    34c8:	52800600 	mov	w0, #0x30                  	// #48
    34cc:	2a0803fa 	mov	w26, w8
    34d0:	91082fe5 	add	x5, sp, #0x20b
    34d4:	d2800019 	mov	x25, #0x0                   	// #0
    34d8:	52800007 	mov	w7, #0x0                   	// #0
    34dc:	52800004 	mov	w4, #0x0                   	// #0
    34e0:	b900a3ff 	str	wzr, [sp, #160]
    34e4:	b900abff 	str	wzr, [sp, #168]
    34e8:	39082fe0 	strb	w0, [sp, #523]
    34ec:	17fffd01 	b	28f0 <_vfprintf_r+0x2b0>
    34f0:	394002a9 	ldrb	w9, [x21]
    34f4:	321d035a 	orr	w26, w26, #0x8
    34f8:	17fffce7 	b	2894 <_vfprintf_r+0x254>
    34fc:	b94087e1 	ldr	w1, [sp, #132]
    3500:	2a1903eb 	mov	w11, w25
    3504:	f9003ff5 	str	x21, [sp, #120]
    3508:	2a1c03e7 	mov	w7, w28
    350c:	321c0340 	orr	w0, w26, #0x10
    3510:	37f84961 	tbnz	w1, #31, 3e3c <_vfprintf_r+0x17fc>
    3514:	f94047e1 	ldr	x1, [sp, #136]
    3518:	91003c22 	add	x2, x1, #0xf
    351c:	927df042 	and	x2, x2, #0xfffffffffffffff8
    3520:	f90047e2 	str	x2, [sp, #136]
    3524:	39057fff 	strb	wzr, [sp, #351]
    3528:	f940003a 	ldr	x26, [x1]
    352c:	710000ff 	cmp	w7, #0x0
    3530:	54005ceb 	b.lt	40cc <_vfprintf_r+0x1a8c>  // b.tstop
    3534:	1218780a 	and	w10, w0, #0xffffff7f
    3538:	fa400b40 	ccmp	x26, #0x0, #0x0, eq	// eq = none
    353c:	540005e0 	b.eq	35f8 <_vfprintf_r+0xfb8>  // b.none
    3540:	f100275f 	cmp	x26, #0x9
    3544:	540088a8 	b.hi	4658 <_vfprintf_r+0x2018>  // b.pmore
    3548:	710000ff 	cmp	w7, #0x0
    354c:	39457fee 	ldrb	w14, [sp, #351]
    3550:	1a9fc4e8 	csinc	w8, w7, wzr, gt
    3554:	91082fe5 	add	x5, sp, #0x20b
    3558:	1100c340 	add	w0, w26, #0x30
    355c:	52800004 	mov	w4, #0x0                   	// #0
    3560:	5280003a 	mov	w26, #0x1                   	// #1
    3564:	d2800019 	mov	x25, #0x0                   	// #0
    3568:	39082fe0 	strb	w0, [sp, #523]
    356c:	3400004e 	cbz	w14, 3574 <_vfprintf_r+0xf34>
    3570:	11000508 	add	w8, w8, #0x1
    3574:	34014884 	cbz	w4, 5e84 <_vfprintf_r+0x3844>
    3578:	f940d3e0 	ldr	x0, [sp, #416]
    357c:	5280108f 	mov	w15, #0x84                  	// #132
    3580:	b9419bf0 	ldr	w16, [sp, #408]
    3584:	11000908 	add	w8, w8, #0x2
    3588:	6a0f015c 	ands	w28, w10, w15
    358c:	aa0003e2 	mov	x2, x0
    3590:	2a1003e1 	mov	w1, w16
    3594:	54001c00 	b.eq	3914 <_vfprintf_r+0x12d4>  // b.none
    3598:	b900a3ff 	str	wzr, [sp, #160]
    359c:	52800004 	mov	w4, #0x0                   	// #0
    35a0:	b900abff 	str	wzr, [sp, #168]
    35a4:	34ff9d0e 	cbz	w14, 2944 <_vfprintf_r+0x304>
    35a8:	5280004d 	mov	w13, #0x2                   	// #2
    35ac:	17fffcda 	b	2914 <_vfprintf_r+0x2d4>
    35b0:	37f85920 	tbnz	w0, #31, 40d4 <_vfprintf_r+0x1a94>
    35b4:	f94047e0 	ldr	x0, [sp, #136]
    35b8:	91003c03 	add	x3, x0, #0xf
    35bc:	927df063 	and	x3, x3, #0xfffffffffffffff8
    35c0:	f94047e0 	ldr	x0, [sp, #136]
    35c4:	f9400001 	ldr	x1, [x0]
    35c8:	f100003f 	cmp	x1, #0x0
    35cc:	1a9f07e0 	cset	w0, ne	// ne = any
    35d0:	6a00015f 	tst	w10, w0
    35d4:	540070c1 	b.ne	43ec <_vfprintf_r+0x1dac>  // b.any
    35d8:	39057fff 	strb	wzr, [sp, #351]
    35dc:	710000ff 	cmp	w7, #0x0
    35e0:	540058cb 	b.lt	40f8 <_vfprintf_r+0x1ab8>  // b.tstop
    35e4:	7a400800 	ccmp	w0, #0x0, #0x0, eq	// eq = none
    35e8:	12809000 	mov	w0, #0xfffffb7f            	// #-1153
    35ec:	0a00014a 	and	w10, w10, w0
    35f0:	54000721 	b.ne	36d4 <_vfprintf_r+0x1094>  // b.any
    35f4:	f90047e3 	str	x3, [sp, #136]
    35f8:	39457fee 	ldrb	w14, [sp, #351]
    35fc:	121f0144 	and	w4, w10, #0x2
    3600:	910833e5 	add	x5, sp, #0x20c
    3604:	52800008 	mov	w8, #0x0                   	// #0
    3608:	5280001a 	mov	w26, #0x0                   	// #0
    360c:	52800007 	mov	w7, #0x0                   	// #0
    3610:	d2800019 	mov	x25, #0x0                   	// #0
    3614:	17ffffd6 	b	356c <_vfprintf_r+0xf2c>
    3618:	f9003ff5 	str	x21, [sp, #120]
    361c:	2a1903eb 	mov	w11, w25
    3620:	2a1a03ea 	mov	w10, w26
    3624:	2a1c03e7 	mov	w7, w28
    3628:	3728404a 	tbnz	w10, #5, 3e30 <_vfprintf_r+0x17f0>
    362c:	3720402a 	tbnz	w10, #4, 3e30 <_vfprintf_r+0x17f0>
    3630:	b94087e0 	ldr	w0, [sp, #132]
    3634:	3630922a 	tbz	w10, #6, 4878 <_vfprintf_r+0x2238>
    3638:	37f8b220 	tbnz	w0, #31, 4c7c <_vfprintf_r+0x263c>
    363c:	f94047e0 	ldr	x0, [sp, #136]
    3640:	91002c01 	add	x1, x0, #0xb
    3644:	927df021 	and	x1, x1, #0xfffffffffffffff8
    3648:	f90047e1 	str	x1, [sp, #136]
    364c:	39057fff 	strb	wzr, [sp, #351]
    3650:	7940001a 	ldrh	w26, [x0]
    3654:	710000ff 	cmp	w7, #0x0
    3658:	54fff74b 	b.lt	3540 <_vfprintf_r+0xf00>  // b.tstop
    365c:	1218794a 	and	w10, w10, #0xffffff7f
    3660:	fa400b40 	ccmp	x26, #0x0, #0x0, eq	// eq = none
    3664:	54fff6e1 	b.ne	3540 <_vfprintf_r+0xf00>  // b.any
    3668:	17ffffe4 	b	35f8 <_vfprintf_r+0xfb8>
    366c:	394002a9 	ldrb	w9, [x21]
    3670:	321b035a 	orr	w26, w26, #0x20
    3674:	17fffc88 	b	2894 <_vfprintf_r+0x254>
    3678:	b94087e0 	ldr	w0, [sp, #132]
    367c:	2a1903eb 	mov	w11, w25
    3680:	f9003ff5 	str	x21, [sp, #120]
    3684:	2a1a03ea 	mov	w10, w26
    3688:	2a1c03e7 	mov	w7, w28
    368c:	37f84280 	tbnz	w0, #31, 3edc <_vfprintf_r+0x189c>
    3690:	f94047e0 	ldr	x0, [sp, #136]
    3694:	91003c03 	add	x3, x0, #0xf
    3698:	927df063 	and	x3, x3, #0xfffffffffffffff8
    369c:	528f0600 	mov	w0, #0x7830                	// #30768
    36a0:	7902c3e0 	strh	w0, [sp, #352]
    36a4:	f94047e0 	ldr	x0, [sp, #136]
    36a8:	39057fff 	strb	wzr, [sp, #351]
    36ac:	f9400001 	ldr	x1, [x0]
    36b0:	37f87c47 	tbnz	w7, #31, 4638 <_vfprintf_r+0x1ff8>
    36b4:	1218794a 	and	w10, w10, #0xffffff7f
    36b8:	f100003f 	cmp	x1, #0x0
    36bc:	321f014a 	orr	w10, w10, #0x2
    36c0:	7a4008e0 	ccmp	w7, #0x0, #0x0, eq	// eq = none
    36c4:	540085a0 	b.eq	4778 <_vfprintf_r+0x2138>  // b.none
    36c8:	b0000062 	adrp	x2, 10000 <_raise_r+0x40>
    36cc:	91236042 	add	x2, x2, #0x8d8
    36d0:	52800f09 	mov	w9, #0x78                  	// #120
    36d4:	39457fee 	ldrb	w14, [sp, #351]
    36d8:	121f0144 	and	w4, w10, #0x2
    36dc:	f90047e3 	str	x3, [sp, #136]
    36e0:	910833f9 	add	x25, sp, #0x20c
    36e4:	aa1903e5 	mov	x5, x25
    36e8:	92400c20 	and	x0, x1, #0xf
    36ec:	d344fc21 	lsr	x1, x1, #4
    36f0:	38606840 	ldrb	w0, [x2, x0]
    36f4:	381ffca0 	strb	w0, [x5, #-1]!
    36f8:	b5ffff81 	cbnz	x1, 36e8 <_vfprintf_r+0x10a8>
    36fc:	cb050323 	sub	x3, x25, x5
    3700:	d2800019 	mov	x25, #0x0                   	// #0
    3704:	6b0300ff 	cmp	w7, w3
    3708:	2a0303fa 	mov	w26, w3
    370c:	1a83a0e8 	csel	w8, w7, w3, ge	// ge = tcont
    3710:	17ffff97 	b	356c <_vfprintf_r+0xf2c>
    3714:	f9003ff5 	str	x21, [sp, #120]
    3718:	2a1903eb 	mov	w11, w25
    371c:	2a1a03ea 	mov	w10, w26
    3720:	2a1c03e7 	mov	w7, w28
    3724:	372836ca 	tbnz	w10, #5, 3dfc <_vfprintf_r+0x17bc>
    3728:	372036aa 	tbnz	w10, #4, 3dfc <_vfprintf_r+0x17bc>
    372c:	b94087e0 	ldr	w0, [sp, #132]
    3730:	36308f6a 	tbz	w10, #6, 491c <_vfprintf_r+0x22dc>
    3734:	37f8b080 	tbnz	w0, #31, 4d44 <_vfprintf_r+0x2704>
    3738:	f94047e0 	ldr	x0, [sp, #136]
    373c:	91002c01 	add	x1, x0, #0xb
    3740:	927df021 	and	x1, x1, #0xfffffffffffffff8
    3744:	f90047e1 	str	x1, [sp, #136]
    3748:	79400000 	ldrh	w0, [x0]
    374c:	2a0a03e1 	mov	w1, w10
    3750:	17ffff54 	b	34a0 <_vfprintf_r+0xe60>
    3754:	f9003ff5 	str	x21, [sp, #120]
    3758:	2a1a03ea 	mov	w10, w26
    375c:	b94087e0 	ldr	w0, [sp, #132]
    3760:	3628338a 	tbz	w10, #5, 3dd0 <_vfprintf_r+0x1790>
    3764:	37f87c80 	tbnz	w0, #31, 46f4 <_vfprintf_r+0x20b4>
    3768:	f94047e0 	ldr	x0, [sp, #136]
    376c:	91003c01 	add	x1, x0, #0xf
    3770:	927df021 	and	x1, x1, #0xfffffffffffffff8
    3774:	f90047e1 	str	x1, [sp, #136]
    3778:	f9400000 	ldr	x0, [x0]
    377c:	93407f01 	sxtw	x1, w24
    3780:	f9000001 	str	x1, [x0]
    3784:	17fffbf1 	b	2748 <_vfprintf_r+0x108>
    3788:	394002a9 	ldrb	w9, [x21]
    378c:	7101b13f 	cmp	w9, #0x6c
    3790:	54004080 	b.eq	3fa0 <_vfprintf_r+0x1960>  // b.none
    3794:	321c035a 	orr	w26, w26, #0x10
    3798:	17fffc3f 	b	2894 <_vfprintf_r+0x254>
    379c:	394002a9 	ldrb	w9, [x21]
    37a0:	7101a13f 	cmp	w9, #0x68
    37a4:	54003f60 	b.eq	3f90 <_vfprintf_r+0x1950>  // b.none
    37a8:	321a035a 	orr	w26, w26, #0x40
    37ac:	17fffc3a 	b	2894 <_vfprintf_r+0x254>
    37b0:	b94087e0 	ldr	w0, [sp, #132]
    37b4:	2a1903eb 	mov	w11, w25
    37b8:	f9003ff5 	str	x21, [sp, #120]
    37bc:	2a1c03e7 	mov	w7, w28
    37c0:	321c0341 	orr	w1, w26, #0x10
    37c4:	37f83640 	tbnz	w0, #31, 3e8c <_vfprintf_r+0x184c>
    37c8:	f94047e0 	ldr	x0, [sp, #136]
    37cc:	91003c02 	add	x2, x0, #0xf
    37d0:	927df042 	and	x2, x2, #0xfffffffffffffff8
    37d4:	f90047e2 	str	x2, [sp, #136]
    37d8:	f9400000 	ldr	x0, [x0]
    37dc:	2a0103ea 	mov	w10, w1
    37e0:	aa0003fa 	mov	x26, x0
    37e4:	b6ffd900 	tbz	x0, #63, 3304 <_vfprintf_r+0xcc4>
    37e8:	12187940 	and	w0, w10, #0xffffff7f
    37ec:	710000ff 	cmp	w7, #0x0
    37f0:	1a8aa00a 	csel	w10, w0, w10, ge	// ge = tcont
    37f4:	cb1a03fa 	neg	x26, x26
    37f8:	528005a0 	mov	w0, #0x2d                  	// #45
    37fc:	39057fe0 	strb	w0, [sp, #351]
    3800:	17ffff50 	b	3540 <_vfprintf_r+0xf00>
    3804:	aa1503e1 	mov	x1, x21
    3808:	38401429 	ldrb	w9, [x1], #1
    380c:	7100a93f 	cmp	w9, #0x2a
    3810:	54012260 	b.eq	5c5c <_vfprintf_r+0x361c>  // b.none
    3814:	5100c120 	sub	w0, w9, #0x30
    3818:	aa0103f5 	mov	x21, x1
    381c:	52800007 	mov	w7, #0x0                   	// #0
    3820:	5280001c 	mov	w28, #0x0                   	// #0
    3824:	7100241f 	cmp	w0, #0x9
    3828:	54ff8388 	b.hi	2898 <_vfprintf_r+0x258>  // b.pmore
    382c:	38401429 	ldrb	w9, [x1], #1
    3830:	0b0708e7 	add	w7, w7, w7, lsl #2
    3834:	0b070407 	add	w7, w0, w7, lsl #1
    3838:	5100c120 	sub	w0, w9, #0x30
    383c:	7100241f 	cmp	w0, #0x9
    3840:	54ffff69 	b.ls	382c <_vfprintf_r+0x11ec>  // b.plast
    3844:	710000ff 	cmp	w7, #0x0
    3848:	aa0103f5 	mov	x21, x1
    384c:	5a9fa0fc 	csinv	w28, w7, wzr, ge	// ge = tcont
    3850:	17fffc12 	b	2898 <_vfprintf_r+0x258>
    3854:	394002a9 	ldrb	w9, [x21]
    3858:	3219035a 	orr	w26, w26, #0x80
    385c:	17fffc0e 	b	2894 <_vfprintf_r+0x254>
    3860:	52800560 	mov	w0, #0x2b                  	// #43
    3864:	394002a9 	ldrb	w9, [x21]
    3868:	39057fe0 	strb	w0, [sp, #351]
    386c:	17fffc0a 	b	2894 <_vfprintf_r+0x254>
    3870:	b94087e0 	ldr	w0, [sp, #132]
    3874:	37f83460 	tbnz	w0, #31, 3f00 <_vfprintf_r+0x18c0>
    3878:	f94047e0 	ldr	x0, [sp, #136]
    387c:	91002c00 	add	x0, x0, #0xb
    3880:	927df000 	and	x0, x0, #0xfffffffffffffff8
    3884:	f94047e1 	ldr	x1, [sp, #136]
    3888:	b9400039 	ldr	w25, [x1]
    388c:	37ffdeb9 	tbnz	w25, #31, 3460 <_vfprintf_r+0xe20>
    3890:	394002a9 	ldrb	w9, [x21]
    3894:	f90047e0 	str	x0, [sp, #136]
    3898:	17fffbff 	b	2894 <_vfprintf_r+0x254>
    389c:	aa1303e0 	mov	x0, x19
    38a0:	940011a8 	bl	7f40 <_localeconv_r>
    38a4:	f9400400 	ldr	x0, [x0, #8]
    38a8:	f9007fe0 	str	x0, [sp, #248]
    38ac:	97fffb15 	bl	2500 <strlen>
    38b0:	aa0003e1 	mov	x1, x0
    38b4:	aa1303e0 	mov	x0, x19
    38b8:	f90083e1 	str	x1, [sp, #256]
    38bc:	940011a1 	bl	7f40 <_localeconv_r>
    38c0:	f94083e1 	ldr	x1, [sp, #256]
    38c4:	f9400800 	ldr	x0, [x0, #16]
    38c8:	f90087e0 	str	x0, [sp, #264]
    38cc:	f100003f 	cmp	x1, #0x0
    38d0:	394002a9 	ldrb	w9, [x21]
    38d4:	fa401804 	ccmp	x0, #0x0, #0x4, ne	// ne = any
    38d8:	54ff7de0 	b.eq	2894 <_vfprintf_r+0x254>  // b.none
    38dc:	39400001 	ldrb	w1, [x0]
    38e0:	32160340 	orr	w0, w26, #0x400
    38e4:	7100003f 	cmp	w1, #0x0
    38e8:	1a9a101a 	csel	w26, w0, w26, ne	// ne = any
    38ec:	17fffbea 	b	2894 <_vfprintf_r+0x254>
    38f0:	394002a9 	ldrb	w9, [x21]
    38f4:	3200035a 	orr	w26, w26, #0x1
    38f8:	17fffbe7 	b	2894 <_vfprintf_r+0x254>
    38fc:	39457fe0 	ldrb	w0, [sp, #351]
    3900:	394002a9 	ldrb	w9, [x21]
    3904:	35ff7c80 	cbnz	w0, 2894 <_vfprintf_r+0x254>
    3908:	52800400 	mov	w0, #0x20                  	// #32
    390c:	39057fe0 	strb	w0, [sp, #351]
    3910:	17fffbe1 	b	2894 <_vfprintf_r+0x254>
    3914:	4b08016d 	sub	w13, w11, w8
    3918:	b900a3ff 	str	wzr, [sp, #160]
    391c:	b900abff 	str	wzr, [sp, #168]
    3920:	52800004 	mov	w4, #0x0                   	// #0
    3924:	710001bf 	cmp	w13, #0x0
    3928:	54000a6c 	b.gt	3a74 <_vfprintf_r+0x1434>
    392c:	34ff80ce 	cbz	w14, 2944 <_vfprintf_r+0x304>
    3930:	5280004d 	mov	w13, #0x2                   	// #2
    3934:	17fffbf8 	b	2914 <_vfprintf_r+0x2d4>
    3938:	b000006e 	adrp	x14, 10000 <_raise_r+0x40>
    393c:	b9419be1 	ldr	w1, [sp, #408]
    3940:	913281ce 	add	x14, x14, #0xca0
    3944:	7100435f 	cmp	w26, #0x10
    3948:	5400046d 	b.le	39d4 <_vfprintf_r+0x1394>
    394c:	aa1b03e2 	mov	x2, x27
    3950:	aa0e03f5 	mov	x21, x14
    3954:	2a1a03fb 	mov	w27, w26
    3958:	d280021c 	mov	x28, #0x10                  	// #16
    395c:	2a0803fa 	mov	w26, w8
    3960:	b900a3eb 	str	w11, [sp, #160]
    3964:	14000004 	b	3974 <_vfprintf_r+0x1334>
    3968:	5100437b 	sub	w27, w27, #0x10
    396c:	7100437f 	cmp	w27, #0x10
    3970:	5400028d 	b.le	39c0 <_vfprintf_r+0x1380>
    3974:	91004000 	add	x0, x0, #0x10
    3978:	11000421 	add	w1, w1, #0x1
    397c:	b9019be1 	str	w1, [sp, #408]
    3980:	91004042 	add	x2, x2, #0x10
    3984:	f900d3e0 	str	x0, [sp, #416]
    3988:	a93f7055 	stp	x21, x28, [x2, #-16]
    398c:	71001c3f 	cmp	w1, #0x7
    3990:	54fffecd 	b.le	3968 <_vfprintf_r+0x1328>
    3994:	910643e2 	add	x2, sp, #0x190
    3998:	aa1603e1 	mov	x1, x22
    399c:	aa1303e0 	mov	x0, x19
    39a0:	940009a8 	bl	6040 <__sprint_r>
    39a4:	35ff9ce0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    39a8:	5100437b 	sub	w27, w27, #0x10
    39ac:	b9419be1 	ldr	w1, [sp, #408]
    39b0:	f940d3e0 	ldr	x0, [sp, #416]
    39b4:	aa1703e2 	mov	x2, x23
    39b8:	7100437f 	cmp	w27, #0x10
    39bc:	54fffdcc 	b.gt	3974 <_vfprintf_r+0x1334>
    39c0:	b940a3eb 	ldr	w11, [sp, #160]
    39c4:	2a1a03e8 	mov	w8, w26
    39c8:	aa1503ee 	mov	x14, x21
    39cc:	2a1b03fa 	mov	w26, w27
    39d0:	aa0203fb 	mov	x27, x2
    39d4:	93407f5a 	sxtw	x26, w26
    39d8:	11000421 	add	w1, w1, #0x1
    39dc:	8b1a0000 	add	x0, x0, x26
    39e0:	b9019be1 	str	w1, [sp, #408]
    39e4:	f900d3e0 	str	x0, [sp, #416]
    39e8:	a9006b6e 	stp	x14, x26, [x27]
    39ec:	71001c3f 	cmp	w1, #0x7
    39f0:	54ff7e6d 	b.le	29bc <_vfprintf_r+0x37c>
    39f4:	910643e2 	add	x2, sp, #0x190
    39f8:	aa1603e1 	mov	x1, x22
    39fc:	aa1303e0 	mov	x0, x19
    3a00:	b900a3eb 	str	w11, [sp, #160]
    3a04:	b900abe8 	str	w8, [sp, #168]
    3a08:	9400098e 	bl	6040 <__sprint_r>
    3a0c:	35ff99a0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    3a10:	f940d3e0 	ldr	x0, [sp, #416]
    3a14:	b940a3eb 	ldr	w11, [sp, #160]
    3a18:	b940abe8 	ldr	w8, [sp, #168]
    3a1c:	17fffbe8 	b	29bc <_vfprintf_r+0x37c>
    3a20:	910833f9 	add	x25, sp, #0x20c
    3a24:	aa1903e5 	mov	x5, x25
    3a28:	12000801 	and	w1, w0, #0x7
    3a2c:	aa0503e2 	mov	x2, x5
    3a30:	1100c021 	add	w1, w1, #0x30
    3a34:	381ffca1 	strb	w1, [x5, #-1]!
    3a38:	d343fc00 	lsr	x0, x0, #3
    3a3c:	b5ffff60 	cbnz	x0, 3a28 <_vfprintf_r+0x13e8>
    3a40:	7100c03f 	cmp	w1, #0x30
    3a44:	1a9f07e0 	cset	w0, ne	// ne = any
    3a48:	6a00015f 	tst	w10, w0
    3a4c:	54004e21 	b.ne	4410 <_vfprintf_r+0x1dd0>  // b.any
    3a50:	cb050323 	sub	x3, x25, x5
    3a54:	6b0300ff 	cmp	w7, w3
    3a58:	2a0303fa 	mov	w26, w3
    3a5c:	1a83a0e8 	csel	w8, w7, w3, ge	// ge = tcont
    3a60:	d2800019 	mov	x25, #0x0                   	// #0
    3a64:	52800004 	mov	w4, #0x0                   	// #0
    3a68:	b900a3ff 	str	wzr, [sp, #160]
    3a6c:	b900abff 	str	wzr, [sp, #168]
    3a70:	17fffba0 	b	28f0 <_vfprintf_r+0x2b0>
    3a74:	5280005c 	mov	w28, #0x2                   	// #2
    3a78:	b000006e 	adrp	x14, 10000 <_raise_r+0x40>
    3a7c:	2a0103e0 	mov	w0, w1
    3a80:	913281ce 	add	x14, x14, #0xca0
    3a84:	710041bf 	cmp	w13, #0x10
    3a88:	5400060d 	b.le	3b48 <_vfprintf_r+0x1508>
    3a8c:	aa1b03e1 	mov	x1, x27
    3a90:	2a0d03f5 	mov	w21, w13
    3a94:	2a0403fb 	mov	w27, w4
    3a98:	d2800212 	mov	x18, #0x10                  	// #16
    3a9c:	b900d3eb 	str	w11, [sp, #208]
    3aa0:	b900dbe9 	str	w9, [sp, #216]
    3aa4:	f90073e5 	str	x5, [sp, #224]
    3aa8:	b900ebea 	str	w10, [sp, #232]
    3aac:	b900f3e7 	str	w7, [sp, #240]
    3ab0:	b9011fe8 	str	w8, [sp, #284]
    3ab4:	b90123fa 	str	w26, [sp, #288]
    3ab8:	aa0e03fa 	mov	x26, x14
    3abc:	14000004 	b	3acc <_vfprintf_r+0x148c>
    3ac0:	510042b5 	sub	w21, w21, #0x10
    3ac4:	710042bf 	cmp	w21, #0x10
    3ac8:	540002ad 	b.le	3b1c <_vfprintf_r+0x14dc>
    3acc:	91004042 	add	x2, x2, #0x10
    3ad0:	11000400 	add	w0, w0, #0x1
    3ad4:	b9019be0 	str	w0, [sp, #408]
    3ad8:	91004021 	add	x1, x1, #0x10
    3adc:	f900d3e2 	str	x2, [sp, #416]
    3ae0:	a93f483a 	stp	x26, x18, [x1, #-16]
    3ae4:	71001c1f 	cmp	w0, #0x7
    3ae8:	54fffecd 	b.le	3ac0 <_vfprintf_r+0x1480>
    3aec:	910643e2 	add	x2, sp, #0x190
    3af0:	aa1603e1 	mov	x1, x22
    3af4:	aa1303e0 	mov	x0, x19
    3af8:	94000952 	bl	6040 <__sprint_r>
    3afc:	35ff9220 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    3b00:	510042b5 	sub	w21, w21, #0x10
    3b04:	b9419be0 	ldr	w0, [sp, #408]
    3b08:	f940d3e2 	ldr	x2, [sp, #416]
    3b0c:	aa1703e1 	mov	x1, x23
    3b10:	d2800212 	mov	x18, #0x10                  	// #16
    3b14:	710042bf 	cmp	w21, #0x10
    3b18:	54fffdac 	b.gt	3acc <_vfprintf_r+0x148c>
    3b1c:	f94073e5 	ldr	x5, [sp, #224]
    3b20:	aa1a03ee 	mov	x14, x26
    3b24:	b940d3eb 	ldr	w11, [sp, #208]
    3b28:	2a1b03e4 	mov	w4, w27
    3b2c:	b940dbe9 	ldr	w9, [sp, #216]
    3b30:	2a1503ed 	mov	w13, w21
    3b34:	b940ebea 	ldr	w10, [sp, #232]
    3b38:	aa0103fb 	mov	x27, x1
    3b3c:	b940f3e7 	ldr	w7, [sp, #240]
    3b40:	b9411fe8 	ldr	w8, [sp, #284]
    3b44:	b94123fa 	ldr	w26, [sp, #288]
    3b48:	93407dad 	sxtw	x13, w13
    3b4c:	11000410 	add	w16, w0, #0x1
    3b50:	8b0201a0 	add	x0, x13, x2
    3b54:	b9019bf0 	str	w16, [sp, #408]
    3b58:	f900d3e0 	str	x0, [sp, #416]
    3b5c:	a900376e 	stp	x14, x13, [x27]
    3b60:	71001e1f 	cmp	w16, #0x7
    3b64:	54002d4c 	b.gt	410c <_vfprintf_r+0x1acc>
    3b68:	39457fe1 	ldrb	w1, [sp, #351]
    3b6c:	9100437b 	add	x27, x27, #0x10
    3b70:	350012a1 	cbnz	w1, 3dc4 <_vfprintf_r+0x1784>
    3b74:	34ff701c 	cbz	w28, 2974 <_vfprintf_r+0x334>
    3b78:	5280001c 	mov	w28, #0x0                   	// #0
    3b7c:	17fffb72 	b	2944 <_vfprintf_r+0x304>
    3b80:	b9419be1 	ldr	w1, [sp, #408]
    3b84:	17ffffbd 	b	3a78 <_vfprintf_r+0x1438>
    3b88:	b9409be1 	ldr	w1, [sp, #152]
    3b8c:	6b01009f 	cmp	w4, w1
    3b90:	1a81d09a 	csel	w26, w4, w1, le
    3b94:	7100035f 	cmp	w26, #0x0
    3b98:	5400016d 	b.le	3bc4 <_vfprintf_r+0x1584>
    3b9c:	b9419be1 	ldr	w1, [sp, #408]
    3ba0:	93407f42 	sxtw	x2, w26
    3ba4:	8b020000 	add	x0, x0, x2
    3ba8:	f900d3e0 	str	x0, [sp, #416]
    3bac:	11000421 	add	w1, w1, #0x1
    3bb0:	b9019be1 	str	w1, [sp, #408]
    3bb4:	a9000b65 	stp	x5, x2, [x27]
    3bb8:	9100437b 	add	x27, x27, #0x10
    3bbc:	71001c3f 	cmp	w1, #0x7
    3bc0:	5400b96c 	b.gt	52ec <_vfprintf_r+0x2cac>
    3bc4:	0aba7f47 	bic	w7, w26, w26, asr #31
    3bc8:	4b07009a 	sub	w26, w4, w7
    3bcc:	7100035f 	cmp	w26, #0x0
    3bd0:	54005dac 	b.gt	4784 <_vfprintf_r+0x2144>
    3bd4:	8b24c0a4 	add	x4, x5, w4, sxtw
    3bd8:	3750a08a 	tbnz	w10, #10, 4fe8 <_vfprintf_r+0x29a8>
    3bdc:	b9409be1 	ldr	w1, [sp, #152]
    3be0:	b9416bfa 	ldr	w26, [sp, #360]
    3be4:	6b01035f 	cmp	w26, w1
    3be8:	5400004b 	b.lt	3bf0 <_vfprintf_r+0x15b0>  // b.tstop
    3bec:	36007d0a 	tbz	w10, #0, 4b8c <_vfprintf_r+0x254c>
    3bf0:	a94b8fe2 	ldp	x2, x3, [sp, #184]
    3bf4:	9100437b 	add	x27, x27, #0x10
    3bf8:	b9419be1 	ldr	w1, [sp, #408]
    3bfc:	11000421 	add	w1, w1, #0x1
    3c00:	b9019be1 	str	w1, [sp, #408]
    3c04:	8b020000 	add	x0, x0, x2
    3c08:	f900d3e0 	str	x0, [sp, #416]
    3c0c:	a93f0b63 	stp	x3, x2, [x27, #-16]
    3c10:	71001c3f 	cmp	w1, #0x7
    3c14:	5400bf6c 	b.gt	5400 <_vfprintf_r+0x2dc0>
    3c18:	b9409be1 	ldr	w1, [sp, #152]
    3c1c:	4b1a003a 	sub	w26, w1, w26
    3c20:	8b21c0bc 	add	x28, x5, w1, sxtw
    3c24:	cb04039c 	sub	x28, x28, x4
    3c28:	6b1c035f 	cmp	w26, w28
    3c2c:	1a9cb35c 	csel	w28, w26, w28, lt	// lt = tstop
    3c30:	7100039f 	cmp	w28, #0x0
    3c34:	5400016d 	b.le	3c60 <_vfprintf_r+0x1620>
    3c38:	b9419be1 	ldr	w1, [sp, #408]
    3c3c:	93407f82 	sxtw	x2, w28
    3c40:	8b020000 	add	x0, x0, x2
    3c44:	f900d3e0 	str	x0, [sp, #416]
    3c48:	11000421 	add	w1, w1, #0x1
    3c4c:	b9019be1 	str	w1, [sp, #408]
    3c50:	a9000b64 	stp	x4, x2, [x27]
    3c54:	9100437b 	add	x27, x27, #0x10
    3c58:	71001c3f 	cmp	w1, #0x7
    3c5c:	5400c1cc 	b.gt	5494 <_vfprintf_r+0x2e54>
    3c60:	0abc7f9c 	bic	w28, w28, w28, asr #31
    3c64:	4b1c035a 	sub	w26, w26, w28
    3c68:	7100035f 	cmp	w26, #0x0
    3c6c:	54ff6a0d 	b.le	29ac <_vfprintf_r+0x36c>
    3c70:	b000006d 	adrp	x13, 10000 <_raise_r+0x40>
    3c74:	b9419be1 	ldr	w1, [sp, #408]
    3c78:	913241bc 	add	x28, x13, #0xc90
    3c7c:	7100435f 	cmp	w26, #0x10
    3c80:	54004c8d 	b.le	4610 <_vfprintf_r+0x1fd0>
    3c84:	aa1b03e2 	mov	x2, x27
    3c88:	d2800215 	mov	x21, #0x10                  	// #16
    3c8c:	aa1903fb 	mov	x27, x25
    3c90:	aa1c03f9 	mov	x25, x28
    3c94:	2a1803fc 	mov	w28, w24
    3c98:	2a1a03f8 	mov	w24, w26
    3c9c:	2a0803fa 	mov	w26, w8
    3ca0:	b900a3eb 	str	w11, [sp, #160]
    3ca4:	b900abea 	str	w10, [sp, #168]
    3ca8:	14000004 	b	3cb8 <_vfprintf_r+0x1678>
    3cac:	51004318 	sub	w24, w24, #0x10
    3cb0:	7100431f 	cmp	w24, #0x10
    3cb4:	5400bccd 	b.le	544c <_vfprintf_r+0x2e0c>
    3cb8:	91004000 	add	x0, x0, #0x10
    3cbc:	11000421 	add	w1, w1, #0x1
    3cc0:	b9019be1 	str	w1, [sp, #408]
    3cc4:	91004042 	add	x2, x2, #0x10
    3cc8:	f900d3e0 	str	x0, [sp, #416]
    3ccc:	a93f5459 	stp	x25, x21, [x2, #-16]
    3cd0:	71001c3f 	cmp	w1, #0x7
    3cd4:	54fffecd 	b.le	3cac <_vfprintf_r+0x166c>
    3cd8:	910643e2 	add	x2, sp, #0x190
    3cdc:	aa1603e1 	mov	x1, x22
    3ce0:	aa1303e0 	mov	x0, x19
    3ce4:	940008d7 	bl	6040 <__sprint_r>
    3ce8:	3500e700 	cbnz	w0, 59c8 <_vfprintf_r+0x3388>
    3cec:	f940d3e0 	ldr	x0, [sp, #416]
    3cf0:	aa1703e2 	mov	x2, x23
    3cf4:	b9419be1 	ldr	w1, [sp, #408]
    3cf8:	17ffffed 	b	3cac <_vfprintf_r+0x166c>
    3cfc:	910643e2 	add	x2, sp, #0x190
    3d00:	aa1603e1 	mov	x1, x22
    3d04:	aa1303e0 	mov	x0, x19
    3d08:	b900a3eb 	str	w11, [sp, #160]
    3d0c:	f90057e5 	str	x5, [sp, #168]
    3d10:	b900d3ea 	str	w10, [sp, #208]
    3d14:	b900dbe8 	str	w8, [sp, #216]
    3d18:	940008ca 	bl	6040 <__sprint_r>
    3d1c:	35ff8120 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    3d20:	1e6021e8 	fcmp	d15, #0.0
    3d24:	b9409be2 	ldr	w2, [sp, #152]
    3d28:	f94057e5 	ldr	x5, [sp, #168]
    3d2c:	aa1703e4 	mov	x4, x23
    3d30:	f940d3e0 	ldr	x0, [sp, #416]
    3d34:	5100045a 	sub	w26, w2, #0x1
    3d38:	b940a3eb 	ldr	w11, [sp, #160]
    3d3c:	b940d3ea 	ldr	w10, [sp, #208]
    3d40:	b940dbe8 	ldr	w8, [sp, #216]
    3d44:	b9419be1 	ldr	w1, [sp, #408]
    3d48:	54ffa6c0 	b.eq	3220 <_vfprintf_r+0xbe0>  // b.none
    3d4c:	17fffc8c 	b	2f7c <_vfprintf_r+0x93c>
    3d50:	910643e2 	add	x2, sp, #0x190
    3d54:	aa1603e1 	mov	x1, x22
    3d58:	aa1303e0 	mov	x0, x19
    3d5c:	b900a3eb 	str	w11, [sp, #160]
    3d60:	f90057e5 	str	x5, [sp, #168]
    3d64:	b900d3ea 	str	w10, [sp, #208]
    3d68:	b900dbe8 	str	w8, [sp, #216]
    3d6c:	940008b5 	bl	6040 <__sprint_r>
    3d70:	35ff7e80 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    3d74:	f94057e5 	ldr	x5, [sp, #168]
    3d78:	aa1703e4 	mov	x4, x23
    3d7c:	f940d3e0 	ldr	x0, [sp, #416]
    3d80:	b940a3eb 	ldr	w11, [sp, #160]
    3d84:	b940d3ea 	ldr	w10, [sp, #208]
    3d88:	b940dbe8 	ldr	w8, [sp, #216]
    3d8c:	b9419be1 	ldr	w1, [sp, #408]
    3d90:	17fffc6e 	b	2f48 <_vfprintf_r+0x908>
    3d94:	366f4a41 	tbz	w1, #13, 26dc <_vfprintf_r+0x9c>
    3d98:	17fffca7 	b	3034 <_vfprintf_r+0x9f4>
    3d9c:	3607608a 	tbz	w10, #0, 29ac <_vfprintf_r+0x36c>
    3da0:	17fffb7e 	b	2b98 <_vfprintf_r+0x558>
    3da4:	910833e5 	add	x5, sp, #0x20c
    3da8:	5280001a 	mov	w26, #0x0                   	// #0
    3dac:	52800007 	mov	w7, #0x0                   	// #0
    3db0:	52800004 	mov	w4, #0x0                   	// #0
    3db4:	d2800019 	mov	x25, #0x0                   	// #0
    3db8:	b900a3ff 	str	wzr, [sp, #160]
    3dbc:	b900abff 	str	wzr, [sp, #168]
    3dc0:	17fffacc 	b	28f0 <_vfprintf_r+0x2b0>
    3dc4:	2a1c03ed 	mov	w13, w28
    3dc8:	5280001c 	mov	w28, #0x0                   	// #0
    3dcc:	17fffad2 	b	2914 <_vfprintf_r+0x2d4>
    3dd0:	3727ccaa 	tbnz	w10, #4, 3764 <_vfprintf_r+0x1124>
    3dd4:	3730738a 	tbnz	w10, #6, 4c44 <_vfprintf_r+0x2604>
    3dd8:	3648c8aa 	tbz	w10, #9, 56ec <_vfprintf_r+0x30ac>
    3ddc:	37f8e6e0 	tbnz	w0, #31, 5ab8 <_vfprintf_r+0x3478>
    3de0:	f94047e0 	ldr	x0, [sp, #136]
    3de4:	91003c01 	add	x1, x0, #0xf
    3de8:	927df021 	and	x1, x1, #0xfffffffffffffff8
    3dec:	f90047e1 	str	x1, [sp, #136]
    3df0:	f9400000 	ldr	x0, [x0]
    3df4:	39000018 	strb	w24, [x0]
    3df8:	17fffa54 	b	2748 <_vfprintf_r+0x108>
    3dfc:	b94087e0 	ldr	w0, [sp, #132]
    3e00:	2a0a03e1 	mov	w1, w10
    3e04:	36ffb440 	tbz	w0, #31, 348c <_vfprintf_r+0xe4c>
    3e08:	b94087e0 	ldr	w0, [sp, #132]
    3e0c:	11002002 	add	w2, w0, #0x8
    3e10:	7100005f 	cmp	w2, #0x0
    3e14:	5400562d 	b.le	48d8 <_vfprintf_r+0x2298>
    3e18:	f94047e0 	ldr	x0, [sp, #136]
    3e1c:	b90087e2 	str	w2, [sp, #132]
    3e20:	91003c03 	add	x3, x0, #0xf
    3e24:	927df062 	and	x2, x3, #0xfffffffffffffff8
    3e28:	f90047e2 	str	x2, [sp, #136]
    3e2c:	17fffd9c 	b	349c <_vfprintf_r+0xe5c>
    3e30:	b94087e1 	ldr	w1, [sp, #132]
    3e34:	2a0a03e0 	mov	w0, w10
    3e38:	36ffb6e1 	tbz	w1, #31, 3514 <_vfprintf_r+0xed4>
    3e3c:	b94087e1 	ldr	w1, [sp, #132]
    3e40:	11002022 	add	w2, w1, #0x8
    3e44:	7100005f 	cmp	w2, #0x0
    3e48:	54004ecd 	b.le	4820 <_vfprintf_r+0x21e0>
    3e4c:	f94047e1 	ldr	x1, [sp, #136]
    3e50:	b90087e2 	str	w2, [sp, #132]
    3e54:	91003c23 	add	x3, x1, #0xf
    3e58:	927df062 	and	x2, x3, #0xfffffffffffffff8
    3e5c:	f90047e2 	str	x2, [sp, #136]
    3e60:	17fffdb1 	b	3524 <_vfprintf_r+0xee4>
    3e64:	37f884e0 	tbnz	w0, #31, 4f00 <_vfprintf_r+0x28c0>
    3e68:	f94047e0 	ldr	x0, [sp, #136]
    3e6c:	91003c01 	add	x1, x0, #0xf
    3e70:	fd40000f 	ldr	d15, [x0]
    3e74:	927df021 	and	x1, x1, #0xfffffffffffffff8
    3e78:	f90047e1 	str	x1, [sp, #136]
    3e7c:	17fffcbb 	b	3168 <_vfprintf_r+0xb28>
    3e80:	b94087e0 	ldr	w0, [sp, #132]
    3e84:	2a0a03e1 	mov	w1, w10
    3e88:	36ffca00 	tbz	w0, #31, 37c8 <_vfprintf_r+0x1188>
    3e8c:	b94087e0 	ldr	w0, [sp, #132]
    3e90:	11002002 	add	w2, w0, #0x8
    3e94:	7100005f 	cmp	w2, #0x0
    3e98:	5400538d 	b.le	4908 <_vfprintf_r+0x22c8>
    3e9c:	f94047e0 	ldr	x0, [sp, #136]
    3ea0:	b90087e2 	str	w2, [sp, #132]
    3ea4:	91003c03 	add	x3, x0, #0xf
    3ea8:	927df062 	and	x2, x3, #0xfffffffffffffff8
    3eac:	f90047e2 	str	x2, [sp, #136]
    3eb0:	17fffe4a 	b	37d8 <_vfprintf_r+0x1198>
    3eb4:	b94087e0 	ldr	w0, [sp, #132]
    3eb8:	11002001 	add	w1, w0, #0x8
    3ebc:	7100003f 	cmp	w1, #0x0
    3ec0:	54009f8d 	b.le	52b0 <_vfprintf_r+0x2c70>
    3ec4:	f94047e0 	ldr	x0, [sp, #136]
    3ec8:	b90087e1 	str	w1, [sp, #132]
    3ecc:	91003c02 	add	x2, x0, #0xf
    3ed0:	927df041 	and	x1, x2, #0xfffffffffffffff8
    3ed4:	f90047e1 	str	x1, [sp, #136]
    3ed8:	17fffd25 	b	336c <_vfprintf_r+0xd2c>
    3edc:	b94087e0 	ldr	w0, [sp, #132]
    3ee0:	11002000 	add	w0, w0, #0x8
    3ee4:	7100001f 	cmp	w0, #0x0
    3ee8:	54009d6d 	b.le	5294 <_vfprintf_r+0x2c54>
    3eec:	f94047e1 	ldr	x1, [sp, #136]
    3ef0:	b90087e0 	str	w0, [sp, #132]
    3ef4:	91003c23 	add	x3, x1, #0xf
    3ef8:	927df063 	and	x3, x3, #0xfffffffffffffff8
    3efc:	17fffde8 	b	369c <_vfprintf_r+0x105c>
    3f00:	b94087e0 	ldr	w0, [sp, #132]
    3f04:	11002001 	add	w1, w0, #0x8
    3f08:	7100003f 	cmp	w1, #0x0
    3f0c:	54009b6d 	b.le	5278 <_vfprintf_r+0x2c38>
    3f10:	f94047e0 	ldr	x0, [sp, #136]
    3f14:	b90087e1 	str	w1, [sp, #132]
    3f18:	91002c00 	add	x0, x0, #0xb
    3f1c:	927df000 	and	x0, x0, #0xfffffffffffffff8
    3f20:	17fffe59 	b	3884 <_vfprintf_r+0x1244>
    3f24:	b940a3eb 	ldr	w11, [sp, #160]
    3f28:	2a1c03e8 	mov	w8, w28
    3f2c:	b940abea 	ldr	w10, [sp, #168]
    3f30:	aa1b03fc 	mov	x28, x27
    3f34:	93407f5a 	sxtw	x26, w26
    3f38:	11000421 	add	w1, w1, #0x1
    3f3c:	8b1a0000 	add	x0, x0, x26
    3f40:	b9019be1 	str	w1, [sp, #408]
    3f44:	f900d3e0 	str	x0, [sp, #416]
    3f48:	a900689c 	stp	x28, x26, [x4]
    3f4c:	71001c3f 	cmp	w1, #0x7
    3f50:	54ff828d 	b.le	2fa0 <_vfprintf_r+0x960>
    3f54:	910643e2 	add	x2, sp, #0x190
    3f58:	aa1603e1 	mov	x1, x22
    3f5c:	aa1303e0 	mov	x0, x19
    3f60:	b900a3eb 	str	w11, [sp, #160]
    3f64:	b900abea 	str	w10, [sp, #168]
    3f68:	b900d3e8 	str	w8, [sp, #208]
    3f6c:	94000835 	bl	6040 <__sprint_r>
    3f70:	35ff6e80 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    3f74:	f940d3e0 	ldr	x0, [sp, #416]
    3f78:	aa1703e4 	mov	x4, x23
    3f7c:	b940a3eb 	ldr	w11, [sp, #160]
    3f80:	b940abea 	ldr	w10, [sp, #168]
    3f84:	b940d3e8 	ldr	w8, [sp, #208]
    3f88:	b9419be1 	ldr	w1, [sp, #408]
    3f8c:	17fffc06 	b	2fa4 <_vfprintf_r+0x964>
    3f90:	394006a9 	ldrb	w9, [x21, #1]
    3f94:	3217035a 	orr	w26, w26, #0x200
    3f98:	910006b5 	add	x21, x21, #0x1
    3f9c:	17fffa3e 	b	2894 <_vfprintf_r+0x254>
    3fa0:	394006a9 	ldrb	w9, [x21, #1]
    3fa4:	321b035a 	orr	w26, w26, #0x20
    3fa8:	910006b5 	add	x21, x21, #0x1
    3fac:	17fffa3a 	b	2894 <_vfprintf_r+0x254>
    3fb0:	910643e2 	add	x2, sp, #0x190
    3fb4:	aa1603e1 	mov	x1, x22
    3fb8:	aa1303e0 	mov	x0, x19
    3fbc:	b900a3eb 	str	w11, [sp, #160]
    3fc0:	b900abea 	str	w10, [sp, #168]
    3fc4:	b900d3e8 	str	w8, [sp, #208]
    3fc8:	9400081e 	bl	6040 <__sprint_r>
    3fcc:	35ff6ba0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    3fd0:	f940d3e0 	ldr	x0, [sp, #416]
    3fd4:	aa1703fb 	mov	x27, x23
    3fd8:	b940a3eb 	ldr	w11, [sp, #160]
    3fdc:	b940abea 	ldr	w10, [sp, #168]
    3fe0:	b940d3e8 	ldr	w8, [sp, #208]
    3fe4:	17fffaf7 	b	2bc0 <_vfprintf_r+0x580>
    3fe8:	b0000062 	adrp	x2, 10000 <_raise_r+0x40>
    3fec:	2a1903eb 	mov	w11, w25
    3ff0:	2a1a03ea 	mov	w10, w26
    3ff4:	2a1c03e7 	mov	w7, w28
    3ff8:	9123c042 	add	x2, x2, #0x8f0
    3ffc:	f9003ff5 	str	x21, [sp, #120]
    4000:	b94087e0 	ldr	w0, [sp, #132]
    4004:	372fad6a 	tbnz	w10, #5, 35b0 <_vfprintf_r+0xf70>
    4008:	3727ad4a 	tbnz	w10, #4, 35b0 <_vfprintf_r+0xf70>
    400c:	3630414a 	tbz	w10, #6, 4834 <_vfprintf_r+0x21f4>
    4010:	37f864a0 	tbnz	w0, #31, 4ca4 <_vfprintf_r+0x2664>
    4014:	f94047e0 	ldr	x0, [sp, #136]
    4018:	91002c03 	add	x3, x0, #0xb
    401c:	927df063 	and	x3, x3, #0xfffffffffffffff8
    4020:	f94047e0 	ldr	x0, [sp, #136]
    4024:	79400001 	ldrh	w1, [x0]
    4028:	17fffd68 	b	35c8 <_vfprintf_r+0xf88>
    402c:	90000062 	adrp	x2, 10000 <_raise_r+0x40>
    4030:	2a1903eb 	mov	w11, w25
    4034:	2a1a03ea 	mov	w10, w26
    4038:	2a1c03e7 	mov	w7, w28
    403c:	91236042 	add	x2, x2, #0x8d8
    4040:	f9003ff5 	str	x21, [sp, #120]
    4044:	17ffffef 	b	4000 <_vfprintf_r+0x19c0>
    4048:	910623e0 	add	x0, sp, #0x188
    404c:	d2800102 	mov	x2, #0x8                   	// #8
    4050:	52800001 	mov	w1, #0x0                   	// #0
    4054:	b900a3eb 	str	w11, [sp, #160]
    4058:	b900abe9 	str	w9, [sp, #168]
    405c:	b900d3ea 	str	w10, [sp, #208]
    4060:	97fff8d8 	bl	23c0 <memset>
    4064:	b94087e0 	ldr	w0, [sp, #132]
    4068:	b940a3eb 	ldr	w11, [sp, #160]
    406c:	b940abe9 	ldr	w9, [sp, #168]
    4070:	b940d3ea 	ldr	w10, [sp, #208]
    4074:	37f841e0 	tbnz	w0, #31, 48b0 <_vfprintf_r+0x2270>
    4078:	f94047e0 	ldr	x0, [sp, #136]
    407c:	91002c01 	add	x1, x0, #0xb
    4080:	927df021 	and	x1, x1, #0xfffffffffffffff8
    4084:	f90047e1 	str	x1, [sp, #136]
    4088:	b9400002 	ldr	w2, [x0]
    408c:	9106a3f5 	add	x21, sp, #0x1a8
    4090:	910623e3 	add	x3, sp, #0x188
    4094:	aa1503e1 	mov	x1, x21
    4098:	aa1303e0 	mov	x0, x19
    409c:	b900a3eb 	str	w11, [sp, #160]
    40a0:	b900abe9 	str	w9, [sp, #168]
    40a4:	b900d3ea 	str	w10, [sp, #208]
    40a8:	9400240e 	bl	d0e0 <_wcrtomb_r>
    40ac:	b940a3eb 	ldr	w11, [sp, #160]
    40b0:	2a0003fa 	mov	w26, w0
    40b4:	b940abe9 	ldr	w9, [sp, #168]
    40b8:	3100041f 	cmn	w0, #0x1
    40bc:	b940d3ea 	ldr	w10, [sp, #208]
    40c0:	5400a9c0 	b.eq	55f8 <_vfprintf_r+0x2fb8>  // b.none
    40c4:	0aa07c08 	bic	w8, w0, w0, asr #31
    40c8:	17fffcde 	b	3440 <_vfprintf_r+0xe00>
    40cc:	2a0003ea 	mov	w10, w0
    40d0:	17fffd1c 	b	3540 <_vfprintf_r+0xf00>
    40d4:	b94087e0 	ldr	w0, [sp, #132]
    40d8:	11002000 	add	w0, w0, #0x8
    40dc:	7100001f 	cmp	w0, #0x0
    40e0:	5400406d 	b.le	48ec <_vfprintf_r+0x22ac>
    40e4:	f94047e1 	ldr	x1, [sp, #136]
    40e8:	b90087e0 	str	w0, [sp, #132]
    40ec:	91003c23 	add	x3, x1, #0xf
    40f0:	927df063 	and	x3, x3, #0xfffffffffffffff8
    40f4:	17fffd33 	b	35c0 <_vfprintf_r+0xf80>
    40f8:	1215794a 	and	w10, w10, #0xfffffbff
    40fc:	121f0144 	and	w4, w10, #0x2
    4100:	5280000e 	mov	w14, #0x0                   	// #0
    4104:	f90047e3 	str	x3, [sp, #136]
    4108:	17fffd76 	b	36e0 <_vfprintf_r+0x10a0>
    410c:	910643e2 	add	x2, sp, #0x190
    4110:	aa1603e1 	mov	x1, x22
    4114:	aa1303e0 	mov	x0, x19
    4118:	b900d3eb 	str	w11, [sp, #208]
    411c:	b900dbe9 	str	w9, [sp, #216]
    4120:	f90073e5 	str	x5, [sp, #224]
    4124:	b900ebea 	str	w10, [sp, #232]
    4128:	b900f3e7 	str	w7, [sp, #240]
    412c:	b9011fe8 	str	w8, [sp, #284]
    4130:	b90123e4 	str	w4, [sp, #288]
    4134:	940007c3 	bl	6040 <__sprint_r>
    4138:	35ff6040 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    413c:	39457fe1 	ldrb	w1, [sp, #351]
    4140:	f94073e5 	ldr	x5, [sp, #224]
    4144:	f940d3e0 	ldr	x0, [sp, #416]
    4148:	b940d3eb 	ldr	w11, [sp, #208]
    414c:	b940dbe9 	ldr	w9, [sp, #216]
    4150:	b940ebea 	ldr	w10, [sp, #232]
    4154:	b940f3e7 	ldr	w7, [sp, #240]
    4158:	b9411fe8 	ldr	w8, [sp, #284]
    415c:	b94123e4 	ldr	w4, [sp, #288]
    4160:	34003021 	cbz	w1, 4764 <_vfprintf_r+0x2124>
    4164:	2a1c03ed 	mov	w13, w28
    4168:	b9419bf0 	ldr	w16, [sp, #408]
    416c:	aa1703fb 	mov	x27, x23
    4170:	5280001c 	mov	w28, #0x0                   	// #0
    4174:	17fff9e8 	b	2914 <_vfprintf_r+0x2d4>
    4178:	aa1303e0 	mov	x0, x19
    417c:	94000999 	bl	67e0 <__sinit>
    4180:	17fff94e 	b	26b8 <_vfprintf_r+0x78>
    4184:	1e6f21e0 	fcmp	d15, d15
    4188:	5400c806 	b.vs	5a88 <_vfprintf_r+0x3448>
    418c:	121a793a 	and	w26, w9, #0xffffffdf
    4190:	7101075f 	cmp	w26, #0x41
    4194:	54003d61 	b.ne	4940 <_vfprintf_r+0x2300>  // b.any
    4198:	52800f01 	mov	w1, #0x78                  	// #120
    419c:	7101853f 	cmp	w9, #0x61
    41a0:	52800b00 	mov	w0, #0x58                  	// #88
    41a4:	1a811000 	csel	w0, w0, w1, ne	// ne = any
    41a8:	52800601 	mov	w1, #0x30                  	// #48
    41ac:	390583e1 	strb	w1, [sp, #352]
    41b0:	390587e0 	strb	w0, [sp, #353]
    41b4:	71018cff 	cmp	w7, #0x63
    41b8:	54005e0c 	b.gt	4d78 <_vfprintf_r+0x2738>
    41bc:	9e6601e0 	fmov	x0, d15
    41c0:	d360fc00 	lsr	x0, x0, #32
    41c4:	37f8aa40 	tbnz	w0, #31, 570c <_vfprintf_r+0x30cc>
    41c8:	1e6041e0 	fmov	d0, d15
    41cc:	9106a3e5 	add	x5, sp, #0x1a8
    41d0:	5280000d 	mov	w13, #0x0                   	// #0
    41d4:	d2800019 	mov	x25, #0x0                   	// #0
    41d8:	9105a3e0 	add	x0, sp, #0x168
    41dc:	b9009beb 	str	w11, [sp, #152]
    41e0:	b900a3ed 	str	w13, [sp, #160]
    41e4:	b900abe9 	str	w9, [sp, #168]
    41e8:	f90067e5 	str	x5, [sp, #200]
    41ec:	b900d3ea 	str	w10, [sp, #208]
    41f0:	b900dbe7 	str	w7, [sp, #216]
    41f4:	940011b3 	bl	88c0 <frexp>
    41f8:	1e68101f 	fmov	d31, #1.250000000000000000e-01
    41fc:	b9409beb 	ldr	w11, [sp, #152]
    4200:	f94067e5 	ldr	x5, [sp, #200]
    4204:	1e7f081f 	fmul	d31, d0, d31
    4208:	b940a3ed 	ldr	w13, [sp, #160]
    420c:	b940abe9 	ldr	w9, [sp, #168]
    4210:	b940d3ea 	ldr	w10, [sp, #208]
    4214:	1e6023e8 	fcmp	d31, #0.0
    4218:	b940dbe7 	ldr	w7, [sp, #216]
    421c:	54000061 	b.ne	4228 <_vfprintf_r+0x1be8>  // b.any
    4220:	52800020 	mov	w0, #0x1                   	// #1
    4224:	b9016be0 	str	w0, [sp, #360]
    4228:	2a0703e2 	mov	w2, w7
    422c:	7101853f 	cmp	w9, #0x61
    4230:	91000442 	add	x2, x2, #0x1
    4234:	90000060 	adrp	x0, 10000 <_raise_r+0x40>
    4238:	90000061 	adrp	x1, 10000 <_raise_r+0x40>
    423c:	91236000 	add	x0, x0, #0x8d8
    4240:	9123c021 	add	x1, x1, #0x8f0
    4244:	8b0200a2 	add	x2, x5, x2
    4248:	9a801021 	csel	x1, x1, x0, ne	// ne = any
    424c:	aa0503ee 	mov	x14, x5
    4250:	1e66101d 	fmov	d29, #1.600000000000000000e+01
    4254:	14000003 	b	4260 <_vfprintf_r+0x1c20>
    4258:	1e6023e8 	fcmp	d31, #0.0
    425c:	5400b3a0 	b.eq	58d0 <_vfprintf_r+0x3290>  // b.none
    4260:	1e7d0bff 	fmul	d31, d31, d29
    4264:	aa0e03e4 	mov	x4, x14
    4268:	1e7803e0 	fcvtzs	w0, d31
    426c:	1e62001e 	scvtf	d30, w0
    4270:	3860c823 	ldrb	w3, [x1, w0, sxtw]
    4274:	380015c3 	strb	w3, [x14], #1
    4278:	1e7e3bff 	fsub	d31, d31, d30
    427c:	eb0201df 	cmp	x14, x2
    4280:	54fffec1 	b.ne	4258 <_vfprintf_r+0x1c18>  // b.any
    4284:	1e6c101e 	fmov	d30, #5.000000000000000000e-01
    4288:	1e7e23f0 	fcmpe	d31, d30
    428c:	5400008c 	b.gt	429c <_vfprintf_r+0x1c5c>
    4290:	1e7e23e0 	fcmp	d31, d30
    4294:	540002a1 	b.ne	42e8 <_vfprintf_r+0x1ca8>  // b.any
    4298:	36000280 	tbz	w0, #0, 42e8 <_vfprintf_r+0x1ca8>
    429c:	f900c7e4 	str	x4, [sp, #392]
    42a0:	aa0e03e0 	mov	x0, x14
    42a4:	39403c23 	ldrb	w3, [x1, #15]
    42a8:	385ff1c2 	ldurb	w2, [x14, #-1]
    42ac:	6b03005f 	cmp	w2, w3
    42b0:	54000121 	b.ne	42d4 <_vfprintf_r+0x1c94>  // b.any
    42b4:	52800604 	mov	w4, #0x30                  	// #48
    42b8:	381ff004 	sturb	w4, [x0, #-1]
    42bc:	f940c7e0 	ldr	x0, [sp, #392]
    42c0:	d1000402 	sub	x2, x0, #0x1
    42c4:	f900c7e2 	str	x2, [sp, #392]
    42c8:	385ff002 	ldurb	w2, [x0, #-1]
    42cc:	6b03005f 	cmp	w2, w3
    42d0:	54ffff40 	b.eq	42b8 <_vfprintf_r+0x1c78>  // b.none
    42d4:	11000443 	add	w3, w2, #0x1
    42d8:	12001c63 	and	w3, w3, #0xff
    42dc:	7100e45f 	cmp	w2, #0x39
    42e0:	540059a0 	b.eq	4e14 <_vfprintf_r+0x27d4>  // b.none
    42e4:	381ff003 	sturb	w3, [x0, #-1]
    42e8:	b9416be0 	ldr	w0, [sp, #360]
    42ec:	11003d21 	add	w1, w9, #0xf
    42f0:	3905c3e1 	strb	w1, [sp, #368]
    42f4:	4b0501c1 	sub	w1, w14, w5
    42f8:	5100040c 	sub	w12, w0, #0x1
    42fc:	b9009be1 	str	w1, [sp, #152]
    4300:	b9016bec 	str	w12, [sp, #360]
    4304:	321f0144 	orr	w4, w10, #0x2
    4308:	37f856cc 	tbnz	w12, #31, 4de0 <_vfprintf_r+0x27a0>
    430c:	52800560 	mov	w0, #0x2b                  	// #43
    4310:	3905c7e0 	strb	w0, [sp, #369]
    4314:	7100259f 	cmp	w12, #0x9
    4318:	5400570d 	b.le	4df8 <_vfprintf_r+0x27b8>
    431c:	91063fe7 	add	x7, sp, #0x18f
    4320:	529999ae 	mov	w14, #0xcccd                	// #52429
    4324:	aa0703e2 	mov	x2, x7
    4328:	72b9998e 	movk	w14, #0xcccc, lsl #16
    432c:	9bae7d81 	umull	x1, w12, w14
    4330:	aa0203ea 	mov	x10, x2
    4334:	2a0c03e3 	mov	w3, w12
    4338:	d1000442 	sub	x2, x2, #0x1
    433c:	d363fc21 	lsr	x1, x1, #35
    4340:	0b010820 	add	w0, w1, w1, lsl #2
    4344:	4b000580 	sub	w0, w12, w0, lsl #1
    4348:	2a0103ec 	mov	w12, w1
    434c:	1100c000 	add	w0, w0, #0x30
    4350:	381ff140 	sturb	w0, [x10, #-1]
    4354:	71018c7f 	cmp	w3, #0x63
    4358:	54fffeac 	b.gt	432c <_vfprintf_r+0x1cec>
    435c:	1100c02c 	add	w12, w1, #0x30
    4360:	d1000940 	sub	x0, x10, #0x2
    4364:	381ff04c 	sturb	w12, [x2, #-1]
    4368:	eb07001f 	cmp	x0, x7
    436c:	5400cde2 	b.cs	5d28 <_vfprintf_r+0x36e8>  // b.hs, b.nlast
    4370:	9105cbe3 	add	x3, sp, #0x172
    4374:	aa0303e1 	mov	x1, x3
    4378:	38401402 	ldrb	w2, [x0], #1
    437c:	38001422 	strb	w2, [x1], #1
    4380:	eb07001f 	cmp	x0, x7
    4384:	54ffffa1 	b.ne	4378 <_vfprintf_r+0x1d38>  // b.any
    4388:	8b030000 	add	x0, x0, x3
    438c:	d2800041 	mov	x1, #0x2                   	// #2
    4390:	cb0a0021 	sub	x1, x1, x10
    4394:	9105c3e2 	add	x2, sp, #0x170
    4398:	8b000020 	add	x0, x1, x0
    439c:	4b020000 	sub	w0, w0, w2
    43a0:	b900cbe0 	str	w0, [sp, #200]
    43a4:	b9409be0 	ldr	w0, [sp, #152]
    43a8:	b940cbe1 	ldr	w1, [sp, #200]
    43ac:	0b01001a 	add	w26, w0, w1
    43b0:	7100041f 	cmp	w0, #0x1
    43b4:	5400986d 	b.le	56c0 <_vfprintf_r+0x3080>
    43b8:	b940bbe0 	ldr	w0, [sp, #184]
    43bc:	0b00035a 	add	w26, w26, w0
    43c0:	1215788a 	and	w10, w4, #0xfffffbff
    43c4:	0aba7f48 	bic	w8, w26, w26, asr #31
    43c8:	121f0084 	and	w4, w4, #0x2
    43cc:	3218014a 	orr	w10, w10, #0x100
    43d0:	3400900d 	cbz	w13, 55d0 <_vfprintf_r+0x2f90>
    43d4:	528005a0 	mov	w0, #0x2d                  	// #45
    43d8:	11000508 	add	w8, w8, #0x1
    43dc:	528005ae 	mov	w14, #0x2d                  	// #45
    43e0:	52800007 	mov	w7, #0x0                   	// #0
    43e4:	39057fe0 	strb	w0, [sp, #351]
    43e8:	17fffc63 	b	3574 <_vfprintf_r+0xf34>
    43ec:	52800600 	mov	w0, #0x30                  	// #48
    43f0:	39057fff 	strb	wzr, [sp, #351]
    43f4:	390583e0 	strb	w0, [sp, #352]
    43f8:	390587e9 	strb	w9, [sp, #353]
    43fc:	37f85f07 	tbnz	w7, #31, 4fdc <_vfprintf_r+0x299c>
    4400:	12809000 	mov	w0, #0xfffffb7f            	// #-1153
    4404:	0a000140 	and	w0, w10, w0
    4408:	321f000a 	orr	w10, w0, #0x2
    440c:	17fffcb2 	b	36d4 <_vfprintf_r+0x1094>
    4410:	d1000842 	sub	x2, x2, #0x2
    4414:	52800600 	mov	w0, #0x30                  	// #48
    4418:	cb020323 	sub	x3, x25, x2
    441c:	381ff0a0 	sturb	w0, [x5, #-1]
    4420:	6b0300ff 	cmp	w7, w3
    4424:	2a0303fa 	mov	w26, w3
    4428:	1a83a0e8 	csel	w8, w7, w3, ge	// ge = tcont
    442c:	aa0203e5 	mov	x5, x2
    4430:	17fffd8c 	b	3a60 <_vfprintf_r+0x1420>
    4434:	910643e2 	add	x2, sp, #0x190
    4438:	aa1603e1 	mov	x1, x22
    443c:	aa1303e0 	mov	x0, x19
    4440:	b900a3eb 	str	w11, [sp, #160]
    4444:	b900abea 	str	w10, [sp, #168]
    4448:	b900d3e8 	str	w8, [sp, #208]
    444c:	940006fd 	bl	6040 <__sprint_r>
    4450:	35ff4780 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    4454:	f940d3e0 	ldr	x0, [sp, #416]
    4458:	aa1703fb 	mov	x27, x23
    445c:	b940a3eb 	ldr	w11, [sp, #160]
    4460:	b940abea 	ldr	w10, [sp, #168]
    4464:	b940d3e8 	ldr	w8, [sp, #208]
    4468:	17fff9c8 	b	2b88 <_vfprintf_r+0x548>
    446c:	910603e0 	add	x0, sp, #0x180
    4470:	d2800102 	mov	x2, #0x8                   	// #8
    4474:	52800001 	mov	w1, #0x0                   	// #0
    4478:	f90053e5 	str	x5, [sp, #160]
    447c:	b900abeb 	str	w11, [sp, #168]
    4480:	b900d3e9 	str	w9, [sp, #208]
    4484:	b900dbea 	str	w10, [sp, #216]
    4488:	b900e3e7 	str	w7, [sp, #224]
    448c:	f900c7e5 	str	x5, [sp, #392]
    4490:	97fff7cc 	bl	23c0 <memset>
    4494:	b940e3e7 	ldr	w7, [sp, #224]
    4498:	f94053e5 	ldr	x5, [sp, #160]
    449c:	b940abeb 	ldr	w11, [sp, #168]
    44a0:	b940d3e9 	ldr	w9, [sp, #208]
    44a4:	b940dbea 	ldr	w10, [sp, #216]
    44a8:	37f85427 	tbnz	w7, #31, 4f2c <_vfprintf_r+0x28ec>
    44ac:	aa1603e0 	mov	x0, x22
    44b0:	d2800019 	mov	x25, #0x0                   	// #0
    44b4:	5280001a 	mov	w26, #0x0                   	// #0
    44b8:	aa1903f6 	mov	x22, x25
    44bc:	2a0903fc 	mov	w28, w9
    44c0:	2a1803f9 	mov	w25, w24
    44c4:	2a0703f5 	mov	w21, w7
    44c8:	2a1a03f8 	mov	w24, w26
    44cc:	aa0003fa 	mov	x26, x0
    44d0:	b900a3eb 	str	w11, [sp, #160]
    44d4:	f90057e5 	str	x5, [sp, #168]
    44d8:	b900d3ea 	str	w10, [sp, #208]
    44dc:	1400000d 	b	4510 <_vfprintf_r+0x1ed0>
    44e0:	910603e3 	add	x3, sp, #0x180
    44e4:	9106a3e1 	add	x1, sp, #0x1a8
    44e8:	aa1303e0 	mov	x0, x19
    44ec:	940022fd 	bl	d0e0 <_wcrtomb_r>
    44f0:	3100041f 	cmn	w0, #0x1
    44f4:	54009160 	b.eq	5720 <_vfprintf_r+0x30e0>  // b.none
    44f8:	0b000300 	add	w0, w24, w0
    44fc:	6b15001f 	cmp	w0, w21
    4500:	540000ec 	b.gt	451c <_vfprintf_r+0x1edc>
    4504:	910012d6 	add	x22, x22, #0x4
    4508:	540091c0 	b.eq	5740 <_vfprintf_r+0x3100>  // b.none
    450c:	2a0003f8 	mov	w24, w0
    4510:	f940c7e0 	ldr	x0, [sp, #392]
    4514:	b8766802 	ldr	w2, [x0, x22]
    4518:	35fffe42 	cbnz	w2, 44e0 <_vfprintf_r+0x1ea0>
    451c:	f94057e5 	ldr	x5, [sp, #168]
    4520:	aa1a03f6 	mov	x22, x26
    4524:	b940a3eb 	ldr	w11, [sp, #160]
    4528:	2a1803fa 	mov	w26, w24
    452c:	b940d3ea 	ldr	w10, [sp, #208]
    4530:	2a1c03e9 	mov	w9, w28
    4534:	2a1903f8 	mov	w24, w25
    4538:	340068fa 	cbz	w26, 5254 <_vfprintf_r+0x2c14>
    453c:	71018f5f 	cmp	w26, #0x63
    4540:	540082cd 	b.le	5598 <_vfprintf_r+0x2f58>
    4544:	11000741 	add	w1, w26, #0x1
    4548:	aa1303e0 	mov	x0, x19
    454c:	b900a3eb 	str	w11, [sp, #160]
    4550:	93407c21 	sxtw	x1, w1
    4554:	b900abe9 	str	w9, [sp, #168]
    4558:	b900d3ea 	str	w10, [sp, #208]
    455c:	94001771 	bl	a320 <_malloc_r>
    4560:	b940a3eb 	ldr	w11, [sp, #160]
    4564:	aa0003e5 	mov	x5, x0
    4568:	b940abe9 	ldr	w9, [sp, #168]
    456c:	b940d3ea 	ldr	w10, [sp, #208]
    4570:	b400cb60 	cbz	x0, 5edc <_vfprintf_r+0x389c>
    4574:	aa0003f9 	mov	x25, x0
    4578:	d2800102 	mov	x2, #0x8                   	// #8
    457c:	52800001 	mov	w1, #0x0                   	// #0
    4580:	910603e0 	add	x0, sp, #0x180
    4584:	f90053e5 	str	x5, [sp, #160]
    4588:	b900abeb 	str	w11, [sp, #168]
    458c:	b900d3e9 	str	w9, [sp, #208]
    4590:	b900dbea 	str	w10, [sp, #216]
    4594:	97fff78b 	bl	23c0 <memset>
    4598:	f94053e5 	ldr	x5, [sp, #160]
    459c:	93407f40 	sxtw	x0, w26
    45a0:	aa0003f5 	mov	x21, x0
    45a4:	aa0003e3 	mov	x3, x0
    45a8:	aa0503e1 	mov	x1, x5
    45ac:	910603e4 	add	x4, sp, #0x180
    45b0:	910623e2 	add	x2, sp, #0x188
    45b4:	aa1303e0 	mov	x0, x19
    45b8:	9400231a 	bl	d220 <_wcsrtombs_r>
    45bc:	eb0002bf 	cmp	x21, x0
    45c0:	f94053e5 	ldr	x5, [sp, #160]
    45c4:	b940abeb 	ldr	w11, [sp, #168]
    45c8:	b940d3e9 	ldr	w9, [sp, #208]
    45cc:	b940dbea 	ldr	w10, [sp, #216]
    45d0:	5400c321 	b.ne	5e34 <_vfprintf_r+0x37f4>  // b.any
    45d4:	383ac8bf 	strb	wzr, [x5, w26, sxtw]
    45d8:	0aba7f48 	bic	w8, w26, w26, asr #31
    45dc:	39457fe0 	ldrb	w0, [sp, #351]
    45e0:	34000040 	cbz	w0, 45e8 <_vfprintf_r+0x1fa8>
    45e4:	11000508 	add	w8, w8, #0x1
    45e8:	52800007 	mov	w7, #0x0                   	// #0
    45ec:	52800004 	mov	w4, #0x0                   	// #0
    45f0:	b900a3ff 	str	wzr, [sp, #160]
    45f4:	b900abff 	str	wzr, [sp, #168]
    45f8:	17fff8be 	b	28f0 <_vfprintf_r+0x2b0>
    45fc:	b940a3eb 	ldr	w11, [sp, #160]
    4600:	2a1c03e8 	mov	w8, w28
    4604:	b940abea 	ldr	w10, [sp, #168]
    4608:	aa1b03fc 	mov	x28, x27
    460c:	aa0203fb 	mov	x27, x2
    4610:	93407f5a 	sxtw	x26, w26
    4614:	11000421 	add	w1, w1, #0x1
    4618:	8b1a0000 	add	x0, x0, x26
    461c:	b9019be1 	str	w1, [sp, #408]
    4620:	f900d3e0 	str	x0, [sp, #416]
    4624:	a9006b7c 	stp	x28, x26, [x27]
    4628:	71001c3f 	cmp	w1, #0x7
    462c:	54ff35ec 	b.gt	2ce8 <_vfprintf_r+0x6a8>
    4630:	9100437b 	add	x27, x27, #0x10
    4634:	17fff8de 	b	29ac <_vfprintf_r+0x36c>
    4638:	90000062 	adrp	x2, 10000 <_raise_r+0x40>
    463c:	321f014a 	orr	w10, w10, #0x2
    4640:	91236042 	add	x2, x2, #0x8d8
    4644:	5280000e 	mov	w14, #0x0                   	// #0
    4648:	52800044 	mov	w4, #0x2                   	// #2
    464c:	52800f09 	mov	w9, #0x78                  	// #120
    4650:	f90047e3 	str	x3, [sp, #136]
    4654:	17fffc23 	b	36e0 <_vfprintf_r+0x10a0>
    4658:	910833f9 	add	x25, sp, #0x20c
    465c:	b202e7fc 	mov	x28, #0xcccccccccccccccc    	// #-3689348814741910324
    4660:	f94087f5 	ldr	x21, [sp, #264]
    4664:	aa1903e1 	mov	x1, x25
    4668:	12160143 	and	w3, w10, #0x400
    466c:	52800002 	mov	w2, #0x0                   	// #0
    4670:	f29999bc 	movk	x28, #0xcccd
    4674:	14000007 	b	4690 <_vfprintf_r+0x2050>
    4678:	aa1a03e0 	mov	x0, x26
    467c:	9bdc7f5a 	umulh	x26, x26, x28
    4680:	aa0503e1 	mov	x1, x5
    4684:	d343ff5a 	lsr	x26, x26, #3
    4688:	f100241f 	cmp	x0, #0x9
    468c:	54000209 	b.ls	46cc <_vfprintf_r+0x208c>  // b.plast
    4690:	9bdc7f40 	umulh	x0, x26, x28
    4694:	11000442 	add	w2, w2, #0x1
    4698:	d1000425 	sub	x5, x1, #0x1
    469c:	d343fc00 	lsr	x0, x0, #3
    46a0:	8b000800 	add	x0, x0, x0, lsl #2
    46a4:	cb000740 	sub	x0, x26, x0, lsl #1
    46a8:	1100c000 	add	w0, w0, #0x30
    46ac:	381ff020 	sturb	w0, [x1, #-1]
    46b0:	34fffe43 	cbz	w3, 4678 <_vfprintf_r+0x2038>
    46b4:	394002a0 	ldrb	w0, [x21]
    46b8:	7103fc1f 	cmp	w0, #0xff
    46bc:	7a421000 	ccmp	w0, w2, #0x0, ne	// ne = any
    46c0:	54fffdc1 	b.ne	4678 <_vfprintf_r+0x2038>  // b.any
    46c4:	f100275f 	cmp	x26, #0x9
    46c8:	540065c8 	b.hi	5380 <_vfprintf_r+0x2d40>  // b.pmore
    46cc:	cb050323 	sub	x3, x25, x5
    46d0:	39457fee 	ldrb	w14, [sp, #351]
    46d4:	6b0300ff 	cmp	w7, w3
    46d8:	2a0303fa 	mov	w26, w3
    46dc:	1a83a0e8 	csel	w8, w7, w3, ge	// ge = tcont
    46e0:	52800004 	mov	w4, #0x0                   	// #0
    46e4:	d2800019 	mov	x25, #0x0                   	// #0
    46e8:	b9009be2 	str	w2, [sp, #152]
    46ec:	f90087f5 	str	x21, [sp, #264]
    46f0:	17fffb9f 	b	356c <_vfprintf_r+0xf2c>
    46f4:	b94087e0 	ldr	w0, [sp, #132]
    46f8:	11002001 	add	w1, w0, #0x8
    46fc:	7100003f 	cmp	w1, #0x0
    4700:	5400256d 	b.le	4bac <_vfprintf_r+0x256c>
    4704:	f94047e0 	ldr	x0, [sp, #136]
    4708:	b90087e1 	str	w1, [sp, #132]
    470c:	91003c02 	add	x2, x0, #0xf
    4710:	927df041 	and	x1, x2, #0xfffffffffffffff8
    4714:	f90047e1 	str	x1, [sp, #136]
    4718:	17fffc18 	b	3778 <_vfprintf_r+0x1138>
    471c:	f940d3e0 	ldr	x0, [sp, #416]
    4720:	2a1803f4 	mov	w20, w24
    4724:	b5002a00 	cbnz	x0, 4c64 <_vfprintf_r+0x2624>
    4728:	79c022c0 	ldrsh	w0, [x22, #16]
    472c:	b9019bff 	str	wzr, [sp, #408]
    4730:	17fff98a 	b	2d58 <_vfprintf_r+0x718>
    4734:	710018ff 	cmp	w7, #0x6
    4738:	528000c3 	mov	w3, #0x6                   	// #6
    473c:	1a8390e8 	csel	w8, w7, w3, ls	// ls = plast
    4740:	90000065 	adrp	x5, 10000 <_raise_r+0x40>
    4744:	2a0803fa 	mov	w26, w8
    4748:	912420a5 	add	x5, x5, #0x908
    474c:	d2800019 	mov	x25, #0x0                   	// #0
    4750:	52800007 	mov	w7, #0x0                   	// #0
    4754:	52800004 	mov	w4, #0x0                   	// #0
    4758:	b900a3ff 	str	wzr, [sp, #160]
    475c:	b900abff 	str	wzr, [sp, #168]
    4760:	17fff864 	b	28f0 <_vfprintf_r+0x2b0>
    4764:	3400221c 	cbz	w28, 4ba4 <_vfprintf_r+0x2564>
    4768:	b9419bf0 	ldr	w16, [sp, #408]
    476c:	aa1703fb 	mov	x27, x23
    4770:	5280001c 	mov	w28, #0x0                   	// #0
    4774:	17fff874 	b	2944 <_vfprintf_r+0x304>
    4778:	52800f09 	mov	w9, #0x78                  	// #120
    477c:	f90047e3 	str	x3, [sp, #136]
    4780:	17fffb9e 	b	35f8 <_vfprintf_r+0xfb8>
    4784:	9000006d 	adrp	x13, 10000 <_raise_r+0x40>
    4788:	b9419be1 	ldr	w1, [sp, #408]
    478c:	913241bc 	add	x28, x13, #0xc90
    4790:	7100435f 	cmp	w26, #0x10
    4794:	540018cd 	b.le	4aac <_vfprintf_r+0x246c>
    4798:	aa1c03e3 	mov	x3, x28
    479c:	aa1b03e2 	mov	x2, x27
    47a0:	2a1a03f5 	mov	w21, w26
    47a4:	2a1803fc 	mov	w28, w24
    47a8:	aa1903fa 	mov	x26, x25
    47ac:	2a0403fb 	mov	w27, w4
    47b0:	2a0803f9 	mov	w25, w8
    47b4:	aa0303f8 	mov	x24, x3
    47b8:	d2800209 	mov	x9, #0x10                  	// #16
    47bc:	b900d3eb 	str	w11, [sp, #208]
    47c0:	f9006fe5 	str	x5, [sp, #216]
    47c4:	b900e3ea 	str	w10, [sp, #224]
    47c8:	14000004 	b	47d8 <_vfprintf_r+0x2198>
    47cc:	510042b5 	sub	w21, w21, #0x10
    47d0:	710042bf 	cmp	w21, #0x10
    47d4:	5400156d 	b.le	4a80 <_vfprintf_r+0x2440>
    47d8:	91004000 	add	x0, x0, #0x10
    47dc:	11000421 	add	w1, w1, #0x1
    47e0:	b9019be1 	str	w1, [sp, #408]
    47e4:	91004042 	add	x2, x2, #0x10
    47e8:	f900d3e0 	str	x0, [sp, #416]
    47ec:	a93f2458 	stp	x24, x9, [x2, #-16]
    47f0:	71001c3f 	cmp	w1, #0x7
    47f4:	54fffecd 	b.le	47cc <_vfprintf_r+0x218c>
    47f8:	910643e2 	add	x2, sp, #0x190
    47fc:	aa1603e1 	mov	x1, x22
    4800:	aa1303e0 	mov	x0, x19
    4804:	9400060f 	bl	6040 <__sprint_r>
    4808:	350076a0 	cbnz	w0, 56dc <_vfprintf_r+0x309c>
    480c:	f940d3e0 	ldr	x0, [sp, #416]
    4810:	aa1703e2 	mov	x2, x23
    4814:	b9419be1 	ldr	w1, [sp, #408]
    4818:	d2800209 	mov	x9, #0x10                  	// #16
    481c:	17ffffec 	b	47cc <_vfprintf_r+0x218c>
    4820:	f9405be3 	ldr	x3, [sp, #176]
    4824:	b94087e1 	ldr	w1, [sp, #132]
    4828:	b90087e2 	str	w2, [sp, #132]
    482c:	8b21c061 	add	x1, x3, w1, sxtw
    4830:	17fffb3d 	b	3524 <_vfprintf_r+0xee4>
    4834:	36481faa 	tbz	w10, #9, 4c28 <_vfprintf_r+0x25e8>
    4838:	37f889e0 	tbnz	w0, #31, 5974 <_vfprintf_r+0x3334>
    483c:	f94047e0 	ldr	x0, [sp, #136]
    4840:	91002c03 	add	x3, x0, #0xb
    4844:	927df063 	and	x3, x3, #0xfffffffffffffff8
    4848:	f94047e0 	ldr	x0, [sp, #136]
    484c:	39400001 	ldrb	w1, [x0]
    4850:	17fffb5e 	b	35c8 <_vfprintf_r+0xf88>
    4854:	36481c6a 	tbz	w10, #9, 4be0 <_vfprintf_r+0x25a0>
    4858:	37f88c00 	tbnz	w0, #31, 59d8 <_vfprintf_r+0x3398>
    485c:	f94047e0 	ldr	x0, [sp, #136]
    4860:	91002c01 	add	x1, x0, #0xb
    4864:	927df021 	and	x1, x1, #0xfffffffffffffff8
    4868:	f90047e1 	str	x1, [sp, #136]
    486c:	3980001a 	ldrsb	x26, [x0]
    4870:	aa1a03e0 	mov	x0, x26
    4874:	17fffaa3 	b	3300 <_vfprintf_r+0xcc0>
    4878:	37481c4a 	tbnz	w10, #9, 4c00 <_vfprintf_r+0x25c0>
    487c:	37f88500 	tbnz	w0, #31, 591c <_vfprintf_r+0x32dc>
    4880:	f94047e0 	ldr	x0, [sp, #136]
    4884:	91002c01 	add	x1, x0, #0xb
    4888:	927df021 	and	x1, x1, #0xfffffffffffffff8
    488c:	f90047e1 	str	x1, [sp, #136]
    4890:	39057fff 	strb	wzr, [sp, #351]
    4894:	b940001a 	ldr	w26, [x0]
    4898:	37ff6547 	tbnz	w7, #31, 3540 <_vfprintf_r+0xf00>
    489c:	f100035f 	cmp	x26, #0x0
    48a0:	1218794a 	and	w10, w10, #0xffffff7f
    48a4:	7a4008e0 	ccmp	w7, #0x0, #0x0, eq	// eq = none
    48a8:	54ff64c1 	b.ne	3540 <_vfprintf_r+0xf00>  // b.any
    48ac:	17fffb53 	b	35f8 <_vfprintf_r+0xfb8>
    48b0:	b94087e0 	ldr	w0, [sp, #132]
    48b4:	11002001 	add	w1, w0, #0x8
    48b8:	7100003f 	cmp	w1, #0x0
    48bc:	5400206d 	b.le	4cc8 <_vfprintf_r+0x2688>
    48c0:	f94047e0 	ldr	x0, [sp, #136]
    48c4:	b90087e1 	str	w1, [sp, #132]
    48c8:	91002c02 	add	x2, x0, #0xb
    48cc:	927df041 	and	x1, x2, #0xfffffffffffffff8
    48d0:	f90047e1 	str	x1, [sp, #136]
    48d4:	17fffded 	b	4088 <_vfprintf_r+0x1a48>
    48d8:	f9405be3 	ldr	x3, [sp, #176]
    48dc:	b94087e0 	ldr	w0, [sp, #132]
    48e0:	b90087e2 	str	w2, [sp, #132]
    48e4:	8b20c060 	add	x0, x3, w0, sxtw
    48e8:	17fffaed 	b	349c <_vfprintf_r+0xe5c>
    48ec:	f9405be3 	ldr	x3, [sp, #176]
    48f0:	b94087e1 	ldr	w1, [sp, #132]
    48f4:	b90087e0 	str	w0, [sp, #132]
    48f8:	8b21c061 	add	x1, x3, w1, sxtw
    48fc:	f94047e3 	ldr	x3, [sp, #136]
    4900:	f90047e1 	str	x1, [sp, #136]
    4904:	17fffb2f 	b	35c0 <_vfprintf_r+0xf80>
    4908:	f9405be3 	ldr	x3, [sp, #176]
    490c:	b94087e0 	ldr	w0, [sp, #132]
    4910:	b90087e2 	str	w2, [sp, #132]
    4914:	8b20c060 	add	x0, x3, w0, sxtw
    4918:	17fffbb0 	b	37d8 <_vfprintf_r+0x1198>
    491c:	3648152a 	tbz	w10, #9, 4bc0 <_vfprintf_r+0x2580>
    4920:	37f873e0 	tbnz	w0, #31, 579c <_vfprintf_r+0x315c>
    4924:	f94047e0 	ldr	x0, [sp, #136]
    4928:	91002c01 	add	x1, x0, #0xb
    492c:	927df021 	and	x1, x1, #0xfffffffffffffff8
    4930:	f90047e1 	str	x1, [sp, #136]
    4934:	39400000 	ldrb	w0, [x0]
    4938:	2a0a03e1 	mov	w1, w10
    493c:	17fffad9 	b	34a0 <_vfprintf_r+0xe60>
    4940:	9e6601e0 	fmov	x0, d15
    4944:	32180155 	orr	w21, w10, #0x100
    4948:	d360fc00 	lsr	x0, x0, #32
    494c:	310004ff 	cmn	w7, #0x1
    4950:	540023e0 	b.eq	4dcc <_vfprintf_r+0x278c>  // b.none
    4954:	71011f5f 	cmp	w26, #0x47
    4958:	1e6041ee 	fmov	d14, d15
    495c:	7a4008e0 	ccmp	w7, #0x0, #0x0, eq	// eq = none
    4960:	5280000d 	mov	w13, #0x0                   	// #0
    4964:	54008dc0 	b.eq	5b1c <_vfprintf_r+0x34dc>  // b.none
    4968:	36f80060 	tbz	w0, #31, 4974 <_vfprintf_r+0x2334>
    496c:	1e6141ee 	fneg	d14, d15
    4970:	528005ad 	mov	w13, #0x2d                  	// #45
    4974:	71011b5f 	cmp	w26, #0x46
    4978:	54002521 	b.ne	4e1c <_vfprintf_r+0x27dc>  // b.any
    497c:	1e6041c0 	fmov	d0, d14
    4980:	910623e5 	add	x5, sp, #0x188
    4984:	2a0703e2 	mov	w2, w7
    4988:	52800061 	mov	w1, #0x3                   	// #3
    498c:	910603e4 	add	x4, sp, #0x180
    4990:	9105a3e3 	add	x3, sp, #0x168
    4994:	aa1303e0 	mov	x0, x19
    4998:	b9009be7 	str	w7, [sp, #152]
    499c:	b900a3eb 	str	w11, [sp, #160]
    49a0:	b900abed 	str	w13, [sp, #168]
    49a4:	b900d3e9 	str	w9, [sp, #208]
    49a8:	b900dbea 	str	w10, [sp, #216]
    49ac:	94001055 	bl	8b00 <_dtoa_r>
    49b0:	b9409be7 	ldr	w7, [sp, #152]
    49b4:	aa0003e5 	mov	x5, x0
    49b8:	39400001 	ldrb	w1, [x0]
    49bc:	b940a3eb 	ldr	w11, [sp, #160]
    49c0:	b940abed 	ldr	w13, [sp, #168]
    49c4:	7100c03f 	cmp	w1, #0x30
    49c8:	b940d3e9 	ldr	w9, [sp, #208]
    49cc:	8b27c000 	add	x0, x0, w7, sxtw
    49d0:	b940dbea 	ldr	w10, [sp, #216]
    49d4:	54007ec0 	b.eq	59ac <_vfprintf_r+0x336c>  // b.none
    49d8:	b9416be2 	ldr	w2, [sp, #360]
    49dc:	1e6021c8 	fcmp	d14, #0.0
    49e0:	8b22c002 	add	x2, x0, w2, sxtw
    49e4:	54006d40 	b.eq	578c <_vfprintf_r+0x314c>  // b.none
    49e8:	f940c7e0 	ldr	x0, [sp, #392]
    49ec:	eb00005f 	cmp	x2, x0
    49f0:	5400a429 	b.ls	5e74 <_vfprintf_r+0x3834>  // b.plast
    49f4:	52800603 	mov	w3, #0x30                  	// #48
    49f8:	d503201f 	nop
    49fc:	d503201f 	nop
    4a00:	91000401 	add	x1, x0, #0x1
    4a04:	f900c7e1 	str	x1, [sp, #392]
    4a08:	39000003 	strb	w3, [x0]
    4a0c:	f940c7e0 	ldr	x0, [sp, #392]
    4a10:	eb02001f 	cmp	x0, x2
    4a14:	54ffff63 	b.cc	4a00 <_vfprintf_r+0x23c0>  // b.lo, b.ul, b.last
    4a18:	cb050000 	sub	x0, x0, x5
    4a1c:	b9009be0 	str	w0, [sp, #152]
    4a20:	b9416be4 	ldr	w4, [sp, #360]
    4a24:	71011f5f 	cmp	w26, #0x47
    4a28:	54002340 	b.eq	4e90 <_vfprintf_r+0x2850>  // b.none
    4a2c:	71011b5f 	cmp	w26, #0x46
    4a30:	54002381 	b.ne	4ea0 <_vfprintf_r+0x2860>  // b.any
    4a34:	12000140 	and	w0, w10, #0x1
    4a38:	2a070000 	orr	w0, w0, w7
    4a3c:	7100009f 	cmp	w4, #0x0
    4a40:	5400940d 	b.le	5cc0 <_vfprintf_r+0x3680>
    4a44:	35007de0 	cbnz	w0, 5a00 <_vfprintf_r+0x33c0>
    4a48:	2a0403fa 	mov	w26, w4
    4a4c:	52800cc9 	mov	w9, #0x66                  	// #102
    4a50:	37506e8a 	tbnz	w10, #10, 5820 <_vfprintf_r+0x31e0>
    4a54:	0aba7f48 	bic	w8, w26, w26, asr #31
    4a58:	340050cd 	cbz	w13, 5470 <_vfprintf_r+0x2e30>
    4a5c:	528005a0 	mov	w0, #0x2d                  	// #45
    4a60:	11000508 	add	w8, w8, #0x1
    4a64:	2a1503ea 	mov	w10, w21
    4a68:	d2800019 	mov	x25, #0x0                   	// #0
    4a6c:	52800007 	mov	w7, #0x0                   	// #0
    4a70:	b900a3ff 	str	wzr, [sp, #160]
    4a74:	b900abff 	str	wzr, [sp, #168]
    4a78:	39057fe0 	strb	w0, [sp, #351]
    4a7c:	17fff79d 	b	28f0 <_vfprintf_r+0x2b0>
    4a80:	f9406fe5 	ldr	x5, [sp, #216]
    4a84:	2a1b03e4 	mov	w4, w27
    4a88:	b940d3eb 	ldr	w11, [sp, #208]
    4a8c:	aa0203fb 	mov	x27, x2
    4a90:	b940e3ea 	ldr	w10, [sp, #224]
    4a94:	aa1803e2 	mov	x2, x24
    4a98:	2a1903e8 	mov	w8, w25
    4a9c:	2a1c03f8 	mov	w24, w28
    4aa0:	aa1a03f9 	mov	x25, x26
    4aa4:	aa0203fc 	mov	x28, x2
    4aa8:	2a1503fa 	mov	w26, w21
    4aac:	93407f47 	sxtw	x7, w26
    4ab0:	11000421 	add	w1, w1, #0x1
    4ab4:	8b070000 	add	x0, x0, x7
    4ab8:	b9019be1 	str	w1, [sp, #408]
    4abc:	f900d3e0 	str	x0, [sp, #416]
    4ac0:	9100437b 	add	x27, x27, #0x10
    4ac4:	a93f1f7c 	stp	x28, x7, [x27, #-16]
    4ac8:	71001c3f 	cmp	w1, #0x7
    4acc:	54ff884d 	b.le	3bd4 <_vfprintf_r+0x1594>
    4ad0:	910643e2 	add	x2, sp, #0x190
    4ad4:	aa1603e1 	mov	x1, x22
    4ad8:	aa1303e0 	mov	x0, x19
    4adc:	b900d3eb 	str	w11, [sp, #208]
    4ae0:	f9006fe5 	str	x5, [sp, #216]
    4ae4:	b900e3ea 	str	w10, [sp, #224]
    4ae8:	b900ebe8 	str	w8, [sp, #232]
    4aec:	b900f3e4 	str	w4, [sp, #240]
    4af0:	94000554 	bl	6040 <__sprint_r>
    4af4:	35ff1260 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    4af8:	f9406fe5 	ldr	x5, [sp, #216]
    4afc:	aa1703fb 	mov	x27, x23
    4b00:	f940d3e0 	ldr	x0, [sp, #416]
    4b04:	b940d3eb 	ldr	w11, [sp, #208]
    4b08:	b940e3ea 	ldr	w10, [sp, #224]
    4b0c:	b940ebe8 	ldr	w8, [sp, #232]
    4b10:	b940f3e4 	ldr	w4, [sp, #240]
    4b14:	17fffc30 	b	3bd4 <_vfprintf_r+0x1594>
    4b18:	3606f4aa 	tbz	w10, #0, 29ac <_vfprintf_r+0x36c>
    4b1c:	a94b8fe2 	ldp	x2, x3, [sp, #184]
    4b20:	91004366 	add	x6, x27, #0x10
    4b24:	b9419be1 	ldr	w1, [sp, #408]
    4b28:	11000421 	add	w1, w1, #0x1
    4b2c:	b9019be1 	str	w1, [sp, #408]
    4b30:	8b000040 	add	x0, x2, x0
    4b34:	f900d3e0 	str	x0, [sp, #416]
    4b38:	a9000b63 	stp	x3, x2, [x27]
    4b3c:	71001c3f 	cmp	w1, #0x7
    4b40:	54ff0c2d 	b.le	2cc4 <_vfprintf_r+0x684>
    4b44:	910643e2 	add	x2, sp, #0x190
    4b48:	aa1603e1 	mov	x1, x22
    4b4c:	aa1303e0 	mov	x0, x19
    4b50:	b900a3eb 	str	w11, [sp, #160]
    4b54:	f90057e5 	str	x5, [sp, #168]
    4b58:	b900d3ea 	str	w10, [sp, #208]
    4b5c:	b900dbe8 	str	w8, [sp, #216]
    4b60:	94000538 	bl	6040 <__sprint_r>
    4b64:	35ff0ee0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    4b68:	f94057e5 	ldr	x5, [sp, #168]
    4b6c:	aa1703e6 	mov	x6, x23
    4b70:	f940d3e0 	ldr	x0, [sp, #416]
    4b74:	b940a3eb 	ldr	w11, [sp, #160]
    4b78:	b940d3ea 	ldr	w10, [sp, #208]
    4b7c:	b940dbe8 	ldr	w8, [sp, #216]
    4b80:	b9416be2 	ldr	w2, [sp, #360]
    4b84:	b9419be1 	ldr	w1, [sp, #408]
    4b88:	17fff84e 	b	2cc0 <_vfprintf_r+0x680>
    4b8c:	8b21c0bc 	add	x28, x5, w1, sxtw
    4b90:	4b1a003a 	sub	w26, w1, w26
    4b94:	cb04039c 	sub	x28, x28, x4
    4b98:	6b1c035f 	cmp	w26, w28
    4b9c:	1a9cb35c 	csel	w28, w26, w28, lt	// lt = tstop
    4ba0:	17fffc30 	b	3c60 <_vfprintf_r+0x1620>
    4ba4:	aa1703fb 	mov	x27, x23
    4ba8:	17fff773 	b	2974 <_vfprintf_r+0x334>
    4bac:	f9405be2 	ldr	x2, [sp, #176]
    4bb0:	b94087e0 	ldr	w0, [sp, #132]
    4bb4:	b90087e1 	str	w1, [sp, #132]
    4bb8:	8b20c040 	add	x0, x2, w0, sxtw
    4bbc:	17fffaef 	b	3778 <_vfprintf_r+0x1138>
    4bc0:	37f872a0 	tbnz	w0, #31, 5a14 <_vfprintf_r+0x33d4>
    4bc4:	f94047e0 	ldr	x0, [sp, #136]
    4bc8:	91002c01 	add	x1, x0, #0xb
    4bcc:	927df021 	and	x1, x1, #0xfffffffffffffff8
    4bd0:	f90047e1 	str	x1, [sp, #136]
    4bd4:	b9400000 	ldr	w0, [x0]
    4bd8:	2a0a03e1 	mov	w1, w10
    4bdc:	17fffa31 	b	34a0 <_vfprintf_r+0xe60>
    4be0:	37f85f20 	tbnz	w0, #31, 57c4 <_vfprintf_r+0x3184>
    4be4:	f94047e0 	ldr	x0, [sp, #136]
    4be8:	91002c01 	add	x1, x0, #0xb
    4bec:	927df021 	and	x1, x1, #0xfffffffffffffff8
    4bf0:	f90047e1 	str	x1, [sp, #136]
    4bf4:	b980001a 	ldrsw	x26, [x0]
    4bf8:	aa1a03e0 	mov	x0, x26
    4bfc:	17fff9c1 	b	3300 <_vfprintf_r+0xcc0>
    4c00:	37f87300 	tbnz	w0, #31, 5a60 <_vfprintf_r+0x3420>
    4c04:	f94047e0 	ldr	x0, [sp, #136]
    4c08:	91002c01 	add	x1, x0, #0xb
    4c0c:	927df021 	and	x1, x1, #0xfffffffffffffff8
    4c10:	f90047e1 	str	x1, [sp, #136]
    4c14:	39057fff 	strb	wzr, [sp, #351]
    4c18:	3940001a 	ldrb	w26, [x0]
    4c1c:	710000ff 	cmp	w7, #0x0
    4c20:	54ff51ea 	b.ge	365c <_vfprintf_r+0x101c>  // b.tcont
    4c24:	17fffa47 	b	3540 <_vfprintf_r+0xf00>
    4c28:	37f870a0 	tbnz	w0, #31, 5a3c <_vfprintf_r+0x33fc>
    4c2c:	f94047e0 	ldr	x0, [sp, #136]
    4c30:	91002c03 	add	x3, x0, #0xb
    4c34:	927df063 	and	x3, x3, #0xfffffffffffffff8
    4c38:	f94047e0 	ldr	x0, [sp, #136]
    4c3c:	b9400001 	ldr	w1, [x0]
    4c40:	17fffa62 	b	35c8 <_vfprintf_r+0xf88>
    4c44:	37f86800 	tbnz	w0, #31, 5944 <_vfprintf_r+0x3304>
    4c48:	f94047e0 	ldr	x0, [sp, #136]
    4c4c:	91003c01 	add	x1, x0, #0xf
    4c50:	927df021 	and	x1, x1, #0xfffffffffffffff8
    4c54:	f90047e1 	str	x1, [sp, #136]
    4c58:	f9400000 	ldr	x0, [x0]
    4c5c:	79000018 	strh	w24, [x0]
    4c60:	17fff6ba 	b	2748 <_vfprintf_r+0x108>
    4c64:	aa1303e0 	mov	x0, x19
    4c68:	910643e2 	add	x2, sp, #0x190
    4c6c:	aa1603e1 	mov	x1, x22
    4c70:	940004f4 	bl	6040 <__sprint_r>
    4c74:	34ffd5a0 	cbz	w0, 4728 <_vfprintf_r+0x20e8>
    4c78:	17fff837 	b	2d54 <_vfprintf_r+0x714>
    4c7c:	b94087e0 	ldr	w0, [sp, #132]
    4c80:	11002001 	add	w1, w0, #0x8
    4c84:	7100003f 	cmp	w1, #0x0
    4c88:	54005c0d 	b.le	5808 <_vfprintf_r+0x31c8>
    4c8c:	f94047e0 	ldr	x0, [sp, #136]
    4c90:	b90087e1 	str	w1, [sp, #132]
    4c94:	91002c02 	add	x2, x0, #0xb
    4c98:	927df041 	and	x1, x2, #0xfffffffffffffff8
    4c9c:	f90047e1 	str	x1, [sp, #136]
    4ca0:	17fffa6b 	b	364c <_vfprintf_r+0x100c>
    4ca4:	b94087e0 	ldr	w0, [sp, #132]
    4ca8:	11002000 	add	w0, w0, #0x8
    4cac:	7100001f 	cmp	w0, #0x0
    4cb0:	540059ed 	b.le	57ec <_vfprintf_r+0x31ac>
    4cb4:	f94047e1 	ldr	x1, [sp, #136]
    4cb8:	b90087e0 	str	w0, [sp, #132]
    4cbc:	91002c23 	add	x3, x1, #0xb
    4cc0:	927df063 	and	x3, x3, #0xfffffffffffffff8
    4cc4:	17fffcd7 	b	4020 <_vfprintf_r+0x19e0>
    4cc8:	f9405be2 	ldr	x2, [sp, #176]
    4ccc:	b94087e0 	ldr	w0, [sp, #132]
    4cd0:	b90087e1 	str	w1, [sp, #132]
    4cd4:	8b20c040 	add	x0, x2, w0, sxtw
    4cd8:	17fffcec 	b	4088 <_vfprintf_r+0x1a48>
    4cdc:	aa0503e0 	mov	x0, x5
    4ce0:	f90053e5 	str	x5, [sp, #160]
    4ce4:	b900abeb 	str	w11, [sp, #168]
    4ce8:	b900d3ea 	str	w10, [sp, #208]
    4cec:	b900dbe4 	str	w4, [sp, #216]
    4cf0:	97fff604 	bl	2500 <strlen>
    4cf4:	39457fe1 	ldrb	w1, [sp, #351]
    4cf8:	2a0003fa 	mov	w26, w0
    4cfc:	f94053e5 	ldr	x5, [sp, #160]
    4d00:	0aa07c08 	bic	w8, w0, w0, asr #31
    4d04:	b940abeb 	ldr	w11, [sp, #168]
    4d08:	b940d3ea 	ldr	w10, [sp, #208]
    4d0c:	b940dbe4 	ldr	w4, [sp, #216]
    4d10:	34ff36a1 	cbz	w1, 33e4 <_vfprintf_r+0xda4>
    4d14:	11000508 	add	w8, w8, #0x1
    4d18:	17fff9b3 	b	33e4 <_vfprintf_r+0xda4>
    4d1c:	b94087e0 	ldr	w0, [sp, #132]
    4d20:	11002001 	add	w1, w0, #0x8
    4d24:	7100003f 	cmp	w1, #0x0
    4d28:	5400638d 	b.le	5998 <_vfprintf_r+0x3358>
    4d2c:	f94047e0 	ldr	x0, [sp, #136]
    4d30:	b90087e1 	str	w1, [sp, #132]
    4d34:	91002c02 	add	x2, x0, #0xb
    4d38:	927df041 	and	x1, x2, #0xfffffffffffffff8
    4d3c:	f90047e1 	str	x1, [sp, #136]
    4d40:	17fff96e 	b	32f8 <_vfprintf_r+0xcb8>
    4d44:	b94087e0 	ldr	w0, [sp, #132]
    4d48:	11002001 	add	w1, w0, #0x8
    4d4c:	7100003f 	cmp	w1, #0x0
    4d50:	54005dcd 	b.le	5908 <_vfprintf_r+0x32c8>
    4d54:	f94047e0 	ldr	x0, [sp, #136]
    4d58:	b90087e1 	str	w1, [sp, #132]
    4d5c:	91002c02 	add	x2, x0, #0xb
    4d60:	927df041 	and	x1, x2, #0xfffffffffffffff8
    4d64:	f90047e1 	str	x1, [sp, #136]
    4d68:	17fffa78 	b	3748 <_vfprintf_r+0x1108>
    4d6c:	f94052c0 	ldr	x0, [x22, #160]
    4d70:	97fff584 	bl	2380 <__retarget_lock_release_recursive>
    4d74:	17fff695 	b	27c8 <_vfprintf_r+0x188>
    4d78:	110004e1 	add	w1, w7, #0x1
    4d7c:	aa1303e0 	mov	x0, x19
    4d80:	b9009be7 	str	w7, [sp, #152]
    4d84:	93407c21 	sxtw	x1, w1
    4d88:	b900a3eb 	str	w11, [sp, #160]
    4d8c:	b900abe9 	str	w9, [sp, #168]
    4d90:	b900cbea 	str	w10, [sp, #200]
    4d94:	94001563 	bl	a320 <_malloc_r>
    4d98:	b9409be7 	ldr	w7, [sp, #152]
    4d9c:	aa0003e5 	mov	x5, x0
    4da0:	b940a3eb 	ldr	w11, [sp, #160]
    4da4:	b940abe9 	ldr	w9, [sp, #168]
    4da8:	b940cbea 	ldr	w10, [sp, #200]
    4dac:	b4004260 	cbz	x0, 55f8 <_vfprintf_r+0x2fb8>
    4db0:	9e6601e0 	fmov	x0, d15
    4db4:	d360fc00 	lsr	x0, x0, #32
    4db8:	37f87080 	tbnz	w0, #31, 5bc8 <_vfprintf_r+0x3588>
    4dbc:	1e6041e0 	fmov	d0, d15
    4dc0:	aa0503f9 	mov	x25, x5
    4dc4:	5280000d 	mov	w13, #0x0                   	// #0
    4dc8:	17fffd04 	b	41d8 <_vfprintf_r+0x1b98>
    4dcc:	37f872e0 	tbnz	w0, #31, 5c28 <_vfprintf_r+0x35e8>
    4dd0:	1e6041ee 	fmov	d14, d15
    4dd4:	5280000d 	mov	w13, #0x0                   	// #0
    4dd8:	528000c7 	mov	w7, #0x6                   	// #6
    4ddc:	17fffee6 	b	4974 <_vfprintf_r+0x2334>
    4de0:	5280002c 	mov	w12, #0x1                   	// #1
    4de4:	4b00018c 	sub	w12, w12, w0
    4de8:	528005a0 	mov	w0, #0x2d                  	// #45
    4dec:	3905c7e0 	strb	w0, [sp, #369]
    4df0:	7100259f 	cmp	w12, #0x9
    4df4:	54ffa94c 	b.gt	431c <_vfprintf_r+0x1cdc>
    4df8:	9105cbe0 	add	x0, sp, #0x172
    4dfc:	1100c18c 	add	w12, w12, #0x30
    4e00:	3800140c 	strb	w12, [x0], #1
    4e04:	9105c3e1 	add	x1, sp, #0x170
    4e08:	4b010000 	sub	w0, w0, w1
    4e0c:	b900cbe0 	str	w0, [sp, #200]
    4e10:	17fffd65 	b	43a4 <_vfprintf_r+0x1d64>
    4e14:	39402823 	ldrb	w3, [x1, #10]
    4e18:	17fffd33 	b	42e4 <_vfprintf_r+0x1ca4>
    4e1c:	1e6041c0 	fmov	d0, d14
    4e20:	7101175f 	cmp	w26, #0x45
    4e24:	1a8714e0 	cinc	w0, w7, eq	// eq = none
    4e28:	910623e5 	add	x5, sp, #0x188
    4e2c:	2a0003e2 	mov	w2, w0
    4e30:	910603e4 	add	x4, sp, #0x180
    4e34:	9105a3e3 	add	x3, sp, #0x168
    4e38:	52800041 	mov	w1, #0x2                   	// #2
    4e3c:	b9009be0 	str	w0, [sp, #152]
    4e40:	aa1303e0 	mov	x0, x19
    4e44:	b900a3e7 	str	w7, [sp, #160]
    4e48:	b900abeb 	str	w11, [sp, #168]
    4e4c:	b900d3ed 	str	w13, [sp, #208]
    4e50:	b900dbe9 	str	w9, [sp, #216]
    4e54:	b900e3ea 	str	w10, [sp, #224]
    4e58:	94000f2a 	bl	8b00 <_dtoa_r>
    4e5c:	b940a3e7 	ldr	w7, [sp, #160]
    4e60:	aa0003e5 	mov	x5, x0
    4e64:	b940abeb 	ldr	w11, [sp, #168]
    4e68:	71011f5f 	cmp	w26, #0x47
    4e6c:	b940d3ed 	ldr	w13, [sp, #208]
    4e70:	b940dbe9 	ldr	w9, [sp, #216]
    4e74:	b940e3ea 	ldr	w10, [sp, #224]
    4e78:	54007e81 	b.ne	5e48 <_vfprintf_r+0x3808>  // b.any
    4e7c:	3700394a 	tbnz	w10, #0, 55a4 <_vfprintf_r+0x2f64>
    4e80:	f940c7e0 	ldr	x0, [sp, #392]
    4e84:	b9416be4 	ldr	w4, [sp, #360]
    4e88:	cb050000 	sub	x0, x0, x5
    4e8c:	b9009be0 	str	w0, [sp, #152]
    4e90:	6b07009f 	cmp	w4, w7
    4e94:	51000929 	sub	w9, w9, #0x2
    4e98:	3a43d881 	ccmn	w4, #0x3, #0x1, le
    4e9c:	5400018a 	b.ge	4ecc <_vfprintf_r+0x288c>  // b.tcont
    4ea0:	5100048c 	sub	w12, w4, #0x1
    4ea4:	b9016bec 	str	w12, [sp, #360]
    4ea8:	3905c3e9 	strb	w9, [sp, #368]
    4eac:	37f86c6c 	tbnz	w12, #31, 5c38 <_vfprintf_r+0x35f8>
    4eb0:	52800560 	mov	w0, #0x2b                  	// #43
    4eb4:	3905c7e0 	strb	w0, [sp, #369]
    4eb8:	7100259f 	cmp	w12, #0x9
    4ebc:	5400458d 	b.le	576c <_vfprintf_r+0x312c>
    4ec0:	2a0a03e4 	mov	w4, w10
    4ec4:	d2800019 	mov	x25, #0x0                   	// #0
    4ec8:	17fffd15 	b	431c <_vfprintf_r+0x1cdc>
    4ecc:	b9409be1 	ldr	w1, [sp, #152]
    4ed0:	6b04003f 	cmp	w1, w4
    4ed4:	540030ac 	b.gt	54e8 <_vfprintf_r+0x2ea8>
    4ed8:	b940bbe0 	ldr	w0, [sp, #184]
    4edc:	f240015f 	tst	x10, #0x1
    4ee0:	0b00008c 	add	w12, w4, w0
    4ee4:	1a84119a 	csel	w26, w12, w4, ne	// ne = any
    4ee8:	3650006a 	tbz	w10, #10, 4ef4 <_vfprintf_r+0x28b4>
    4eec:	7100009f 	cmp	w4, #0x0
    4ef0:	5400496c 	b.gt	581c <_vfprintf_r+0x31dc>
    4ef4:	0aba7f48 	bic	w8, w26, w26, asr #31
    4ef8:	52800ce9 	mov	w9, #0x67                  	// #103
    4efc:	17fffed7 	b	4a58 <_vfprintf_r+0x2418>
    4f00:	b9411be0 	ldr	w0, [sp, #280]
    4f04:	11004001 	add	w1, w0, #0x10
    4f08:	7100003f 	cmp	w1, #0x0
    4f0c:	540036ad 	b.le	55e0 <_vfprintf_r+0x2fa0>
    4f10:	f94047e0 	ldr	x0, [sp, #136]
    4f14:	b9011be1 	str	w1, [sp, #280]
    4f18:	91003c02 	add	x2, x0, #0xf
    4f1c:	fd40000f 	ldr	d15, [x0]
    4f20:	927df041 	and	x1, x2, #0xfffffffffffffff8
    4f24:	f90047e1 	str	x1, [sp, #136]
    4f28:	17fff890 	b	3168 <_vfprintf_r+0xb28>
    4f2c:	910603e4 	add	x4, sp, #0x180
    4f30:	910623e2 	add	x2, sp, #0x188
    4f34:	aa1303e0 	mov	x0, x19
    4f38:	d2800003 	mov	x3, #0x0                   	// #0
    4f3c:	d2800001 	mov	x1, #0x0                   	// #0
    4f40:	b900a3eb 	str	w11, [sp, #160]
    4f44:	b900abe9 	str	w9, [sp, #168]
    4f48:	f9006be5 	str	x5, [sp, #208]
    4f4c:	b900dbea 	str	w10, [sp, #216]
    4f50:	940020b4 	bl	d220 <_wcsrtombs_r>
    4f54:	f9406be5 	ldr	x5, [sp, #208]
    4f58:	2a0003fa 	mov	w26, w0
    4f5c:	b940a3eb 	ldr	w11, [sp, #160]
    4f60:	3100041f 	cmn	w0, #0x1
    4f64:	b940abe9 	ldr	w9, [sp, #168]
    4f68:	b940dbea 	ldr	w10, [sp, #216]
    4f6c:	54007b80 	b.eq	5edc <_vfprintf_r+0x389c>  // b.none
    4f70:	f900c7e5 	str	x5, [sp, #392]
    4f74:	17fffd71 	b	4538 <_vfprintf_r+0x1ef8>
    4f78:	528005a0 	mov	w0, #0x2d                  	// #45
    4f7c:	39057fe0 	strb	w0, [sp, #351]
    4f80:	71011d3f 	cmp	w9, #0x47
    4f84:	54002aac 	b.gt	54d8 <_vfprintf_r+0x2e98>
    4f88:	90000065 	adrp	x5, 10000 <_raise_r+0x40>
    4f8c:	9122e0a5 	add	x5, x5, #0x8b8
    4f90:	d2800019 	mov	x25, #0x0                   	// #0
    4f94:	5280007a 	mov	w26, #0x3                   	// #3
    4f98:	52800007 	mov	w7, #0x0                   	// #0
    4f9c:	52800004 	mov	w4, #0x0                   	// #0
    4fa0:	52800088 	mov	w8, #0x4                   	// #4
    4fa4:	b900a3ff 	str	wzr, [sp, #160]
    4fa8:	b900abff 	str	wzr, [sp, #168]
    4fac:	17fff651 	b	28f0 <_vfprintf_r+0x2b0>
    4fb0:	b9411be0 	ldr	w0, [sp, #280]
    4fb4:	11004001 	add	w1, w0, #0x10
    4fb8:	7100003f 	cmp	w1, #0x0
    4fbc:	5400378d 	b.le	56ac <_vfprintf_r+0x306c>
    4fc0:	f94047e0 	ldr	x0, [sp, #136]
    4fc4:	b9011be1 	str	w1, [sp, #280]
    4fc8:	91003c00 	add	x0, x0, #0xf
    4fcc:	927cec00 	and	x0, x0, #0xfffffffffffffff0
    4fd0:	91004001 	add	x1, x0, #0x10
    4fd4:	f90047e1 	str	x1, [sp, #136]
    4fd8:	17fff859 	b	313c <_vfprintf_r+0xafc>
    4fdc:	1215794a 	and	w10, w10, #0xfffffbff
    4fe0:	321f014a 	orr	w10, w10, #0x2
    4fe4:	17fffc46 	b	40fc <_vfprintf_r+0x1abc>
    4fe8:	b940a3e3 	ldr	w3, [sp, #160]
    4fec:	b940abf5 	ldr	w21, [sp, #168]
    4ff0:	2a150061 	orr	w1, w3, w21
    4ff4:	340071a1 	cbz	w1, 5e28 <_vfprintf_r+0x37e8>
    4ff8:	b9409be1 	ldr	w1, [sp, #152]
    4ffc:	aa1b03e2 	mov	x2, x27
    5000:	f94083fb 	ldr	x27, [sp, #256]
    5004:	f0000047 	adrp	x7, 10000 <_raise_r+0x40>
    5008:	8b21c0bc 	add	x28, x5, w1, sxtw
    500c:	913240fa 	add	x26, x7, #0xc90
    5010:	f90053f3 	str	x19, [sp, #160]
    5014:	f9006bf9 	str	x25, [sp, #208]
    5018:	aa0403f9 	mov	x25, x4
    501c:	2a0303e4 	mov	w4, w3
    5020:	b900dbf8 	str	w24, [sp, #216]
    5024:	b9011feb 	str	w11, [sp, #284]
    5028:	f90093e5 	str	x5, [sp, #288]
    502c:	b9012bea 	str	w10, [sp, #296]
    5030:	b9012fe8 	str	w8, [sp, #300]
    5034:	aa1c03e8 	mov	x8, x28
    5038:	f94087fc 	ldr	x28, [sp, #264]
    503c:	14000026 	b	50d4 <_vfprintf_r+0x2a94>
    5040:	510006b5 	sub	w21, w21, #0x1
    5044:	b9419be1 	ldr	w1, [sp, #408]
    5048:	8b1b0000 	add	x0, x0, x27
    504c:	f9407fe3 	ldr	x3, [sp, #248]
    5050:	11000421 	add	w1, w1, #0x1
    5054:	b9019be1 	str	w1, [sp, #408]
    5058:	91004042 	add	x2, x2, #0x10
    505c:	f900d3e0 	str	x0, [sp, #416]
    5060:	a93f6c43 	stp	x3, x27, [x2, #-16]
    5064:	71001c3f 	cmp	w1, #0x7
    5068:	5400082c 	b.gt	516c <_vfprintf_r+0x2b2c>
    506c:	39400381 	ldrb	w1, [x28]
    5070:	cb190103 	sub	x3, x8, x25
    5074:	f90057e8 	str	x8, [sp, #168]
    5078:	6b03003f 	cmp	w1, w3
    507c:	1a83b033 	csel	w19, w1, w3, lt	// lt = tstop
    5080:	7100027f 	cmp	w19, #0x0
    5084:	5400018d 	b.le	50b4 <_vfprintf_r+0x2a74>
    5088:	b9419be1 	ldr	w1, [sp, #408]
    508c:	93407e6a 	sxtw	x10, w19
    5090:	8b0a0000 	add	x0, x0, x10
    5094:	f900d3e0 	str	x0, [sp, #416]
    5098:	11000421 	add	w1, w1, #0x1
    509c:	b9019be1 	str	w1, [sp, #408]
    50a0:	a9002859 	stp	x25, x10, [x2]
    50a4:	71001c3f 	cmp	w1, #0x7
    50a8:	540009ac 	b.gt	51dc <_vfprintf_r+0x2b9c>
    50ac:	39400381 	ldrb	w1, [x28]
    50b0:	91004042 	add	x2, x2, #0x10
    50b4:	0ab37e63 	bic	w3, w19, w19, asr #31
    50b8:	4b030038 	sub	w24, w1, w3
    50bc:	7100031f 	cmp	w24, #0x0
    50c0:	5400014c 	b.gt	50e8 <_vfprintf_r+0x2aa8>
    50c4:	7100009f 	cmp	w4, #0x0
    50c8:	8b214339 	add	x25, x25, w1, uxtw
    50cc:	7a40daa0 	ccmp	w21, #0x0, #0x0, le
    50d0:	5400562d 	b.le	5b94 <_vfprintf_r+0x3554>
    50d4:	710002bf 	cmp	w21, #0x0
    50d8:	54fffb4c 	b.gt	5040 <_vfprintf_r+0x2a00>
    50dc:	d100079c 	sub	x28, x28, #0x1
    50e0:	51000484 	sub	w4, w4, #0x1
    50e4:	17ffffd8 	b	5044 <_vfprintf_r+0x2a04>
    50e8:	f000004b 	adrp	x11, 10000 <_raise_r+0x40>
    50ec:	b9419be1 	ldr	w1, [sp, #408]
    50f0:	9132416b 	add	x11, x11, #0xc90
    50f4:	7100431f 	cmp	w24, #0x10
    50f8:	540005cd 	b.le	51b0 <_vfprintf_r+0x2b70>
    50fc:	d2800213 	mov	x19, #0x10                  	// #16
    5100:	b900e3e4 	str	w4, [sp, #224]
    5104:	b900ebf5 	str	w21, [sp, #232]
    5108:	2a1803f5 	mov	w21, w24
    510c:	f94053f8 	ldr	x24, [sp, #160]
    5110:	f9007bfa 	str	x26, [sp, #240]
    5114:	f90087e8 	str	x8, [sp, #264]
    5118:	14000004 	b	5128 <_vfprintf_r+0x2ae8>
    511c:	510042b5 	sub	w21, w21, #0x10
    5120:	710042bf 	cmp	w21, #0x10
    5124:	540003cd 	b.le	519c <_vfprintf_r+0x2b5c>
    5128:	91004000 	add	x0, x0, #0x10
    512c:	11000421 	add	w1, w1, #0x1
    5130:	b9019be1 	str	w1, [sp, #408]
    5134:	91004042 	add	x2, x2, #0x10
    5138:	f900d3e0 	str	x0, [sp, #416]
    513c:	a93f4c5a 	stp	x26, x19, [x2, #-16]
    5140:	71001c3f 	cmp	w1, #0x7
    5144:	54fffecd 	b.le	511c <_vfprintf_r+0x2adc>
    5148:	910643e2 	add	x2, sp, #0x190
    514c:	aa1603e1 	mov	x1, x22
    5150:	aa1803e0 	mov	x0, x24
    5154:	940003bb 	bl	6040 <__sprint_r>
    5158:	35001080 	cbnz	w0, 5368 <_vfprintf_r+0x2d28>
    515c:	f940d3e0 	ldr	x0, [sp, #416]
    5160:	aa1703e2 	mov	x2, x23
    5164:	b9419be1 	ldr	w1, [sp, #408]
    5168:	17ffffed 	b	511c <_vfprintf_r+0x2adc>
    516c:	f94053e0 	ldr	x0, [sp, #160]
    5170:	910643e2 	add	x2, sp, #0x190
    5174:	aa1603e1 	mov	x1, x22
    5178:	b900abe4 	str	w4, [sp, #168]
    517c:	f90073e8 	str	x8, [sp, #224]
    5180:	940003b0 	bl	6040 <__sprint_r>
    5184:	35006260 	cbnz	w0, 5dd0 <_vfprintf_r+0x3790>
    5188:	f94073e8 	ldr	x8, [sp, #224]
    518c:	aa1703e2 	mov	x2, x23
    5190:	f940d3e0 	ldr	x0, [sp, #416]
    5194:	b940abe4 	ldr	w4, [sp, #168]
    5198:	17ffffb5 	b	506c <_vfprintf_r+0x2a2c>
    519c:	f9407beb 	ldr	x11, [sp, #240]
    51a0:	2a1503f8 	mov	w24, w21
    51a4:	f94087e8 	ldr	x8, [sp, #264]
    51a8:	b940e3e4 	ldr	w4, [sp, #224]
    51ac:	b940ebf5 	ldr	w21, [sp, #232]
    51b0:	93407f03 	sxtw	x3, w24
    51b4:	11000421 	add	w1, w1, #0x1
    51b8:	8b030000 	add	x0, x0, x3
    51bc:	b9019be1 	str	w1, [sp, #408]
    51c0:	f900d3e0 	str	x0, [sp, #416]
    51c4:	a9000c4b 	stp	x11, x3, [x2]
    51c8:	71001c3f 	cmp	w1, #0x7
    51cc:	54000b4c 	b.gt	5334 <_vfprintf_r+0x2cf4>
    51d0:	39400381 	ldrb	w1, [x28]
    51d4:	91004042 	add	x2, x2, #0x10
    51d8:	17ffffbb 	b	50c4 <_vfprintf_r+0x2a84>
    51dc:	f94053e0 	ldr	x0, [sp, #160]
    51e0:	910643e2 	add	x2, sp, #0x190
    51e4:	aa1603e1 	mov	x1, x22
    51e8:	b900e3e4 	str	w4, [sp, #224]
    51ec:	f90077e8 	str	x8, [sp, #232]
    51f0:	94000394 	bl	6040 <__sprint_r>
    51f4:	35005ee0 	cbnz	w0, 5dd0 <_vfprintf_r+0x3790>
    51f8:	f94077e8 	ldr	x8, [sp, #232]
    51fc:	aa1703e2 	mov	x2, x23
    5200:	f940d3e0 	ldr	x0, [sp, #416]
    5204:	39400381 	ldrb	w1, [x28]
    5208:	b940e3e4 	ldr	w4, [sp, #224]
    520c:	17ffffaa 	b	50b4 <_vfprintf_r+0x2a74>
    5210:	910643e2 	add	x2, sp, #0x190
    5214:	aa1603e1 	mov	x1, x22
    5218:	aa1303e0 	mov	x0, x19
    521c:	b900a3eb 	str	w11, [sp, #160]
    5220:	f90057e5 	str	x5, [sp, #168]
    5224:	b900d3ea 	str	w10, [sp, #208]
    5228:	b900dbe8 	str	w8, [sp, #216]
    522c:	94000385 	bl	6040 <__sprint_r>
    5230:	35fed880 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    5234:	f94057e5 	ldr	x5, [sp, #168]
    5238:	aa1703fb 	mov	x27, x23
    523c:	f940d3e0 	ldr	x0, [sp, #416]
    5240:	b940a3eb 	ldr	w11, [sp, #160]
    5244:	b940d3ea 	ldr	w10, [sp, #208]
    5248:	b940dbe8 	ldr	w8, [sp, #216]
    524c:	b9416be2 	ldr	w2, [sp, #360]
    5250:	17fff68f 	b	2c8c <_vfprintf_r+0x64c>
    5254:	39457fe0 	ldrb	w0, [sp, #351]
    5258:	52800007 	mov	w7, #0x0                   	// #0
    525c:	52800004 	mov	w4, #0x0                   	// #0
    5260:	d2800019 	mov	x25, #0x0                   	// #0
    5264:	7100001f 	cmp	w0, #0x0
    5268:	b900a3ff 	str	wzr, [sp, #160]
    526c:	1a9f07e8 	cset	w8, ne	// ne = any
    5270:	b900abff 	str	wzr, [sp, #168]
    5274:	17fff59f 	b	28f0 <_vfprintf_r+0x2b0>
    5278:	f9405be2 	ldr	x2, [sp, #176]
    527c:	b94087e0 	ldr	w0, [sp, #132]
    5280:	b90087e1 	str	w1, [sp, #132]
    5284:	8b20c042 	add	x2, x2, w0, sxtw
    5288:	f94047e0 	ldr	x0, [sp, #136]
    528c:	f90047e2 	str	x2, [sp, #136]
    5290:	17fff97d 	b	3884 <_vfprintf_r+0x1244>
    5294:	f9405be2 	ldr	x2, [sp, #176]
    5298:	b94087e1 	ldr	w1, [sp, #132]
    529c:	f94047e3 	ldr	x3, [sp, #136]
    52a0:	b90087e0 	str	w0, [sp, #132]
    52a4:	8b21c041 	add	x1, x2, w1, sxtw
    52a8:	f90047e1 	str	x1, [sp, #136]
    52ac:	17fff8fc 	b	369c <_vfprintf_r+0x105c>
    52b0:	f9405be2 	ldr	x2, [sp, #176]
    52b4:	b94087e0 	ldr	w0, [sp, #132]
    52b8:	b90087e1 	str	w1, [sp, #132]
    52bc:	8b20c040 	add	x0, x2, w0, sxtw
    52c0:	17fff82b 	b	336c <_vfprintf_r+0xd2c>
    52c4:	b94087e0 	ldr	w0, [sp, #132]
    52c8:	11002001 	add	w1, w0, #0x8
    52cc:	7100003f 	cmp	w1, #0x0
    52d0:	54001fcd 	b.le	56c8 <_vfprintf_r+0x3088>
    52d4:	f94047e0 	ldr	x0, [sp, #136]
    52d8:	b90087e1 	str	w1, [sp, #132]
    52dc:	91002c02 	add	x2, x0, #0xb
    52e0:	927df041 	and	x1, x2, #0xfffffffffffffff8
    52e4:	f90047e1 	str	x1, [sp, #136]
    52e8:	17fff851 	b	342c <_vfprintf_r+0xdec>
    52ec:	910643e2 	add	x2, sp, #0x190
    52f0:	aa1603e1 	mov	x1, x22
    52f4:	aa1303e0 	mov	x0, x19
    52f8:	b900d3eb 	str	w11, [sp, #208]
    52fc:	f9006fe5 	str	x5, [sp, #216]
    5300:	b900e3ea 	str	w10, [sp, #224]
    5304:	b900ebe8 	str	w8, [sp, #232]
    5308:	b900f3e4 	str	w4, [sp, #240]
    530c:	9400034d 	bl	6040 <__sprint_r>
    5310:	35fed180 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    5314:	f9406fe5 	ldr	x5, [sp, #216]
    5318:	aa1703fb 	mov	x27, x23
    531c:	f940d3e0 	ldr	x0, [sp, #416]
    5320:	b940d3eb 	ldr	w11, [sp, #208]
    5324:	b940e3ea 	ldr	w10, [sp, #224]
    5328:	b940ebe8 	ldr	w8, [sp, #232]
    532c:	b940f3e4 	ldr	w4, [sp, #240]
    5330:	17fffa25 	b	3bc4 <_vfprintf_r+0x1584>
    5334:	f94053e0 	ldr	x0, [sp, #160]
    5338:	910643e2 	add	x2, sp, #0x190
    533c:	aa1603e1 	mov	x1, x22
    5340:	b900e3e4 	str	w4, [sp, #224]
    5344:	f90077e8 	str	x8, [sp, #232]
    5348:	9400033e 	bl	6040 <__sprint_r>
    534c:	35005420 	cbnz	w0, 5dd0 <_vfprintf_r+0x3790>
    5350:	f94077e8 	ldr	x8, [sp, #232]
    5354:	aa1703e2 	mov	x2, x23
    5358:	f940d3e0 	ldr	x0, [sp, #416]
    535c:	39400381 	ldrb	w1, [x28]
    5360:	b940e3e4 	ldr	w4, [sp, #224]
    5364:	17ffff58 	b	50c4 <_vfprintf_r+0x2a84>
    5368:	f9406bf9 	ldr	x25, [sp, #208]
    536c:	aa1803f3 	mov	x19, x24
    5370:	b940dbe0 	ldr	w0, [sp, #216]
    5374:	2a0003f4 	mov	w20, w0
    5378:	b5fece99 	cbnz	x25, 2d48 <_vfprintf_r+0x708>
    537c:	17fff676 	b	2d54 <_vfprintf_r+0x714>
    5380:	a94f8be1 	ldp	x1, x2, [sp, #248]
    5384:	b900a3eb 	str	w11, [sp, #160]
    5388:	b900abe9 	str	w9, [sp, #168]
    538c:	b900d3ea 	str	w10, [sp, #208]
    5390:	b900dbe7 	str	w7, [sp, #216]
    5394:	b900e3e3 	str	w3, [sp, #224]
    5398:	cb0200a4 	sub	x4, x5, x2
    539c:	f9004fe4 	str	x4, [sp, #152]
    53a0:	aa0403e0 	mov	x0, x4
    53a4:	9400076f 	bl	7160 <strncpy>
    53a8:	b202e7e0 	mov	x0, #0xcccccccccccccccc    	// #-3689348814741910324
    53ac:	394006a1 	ldrb	w1, [x21, #1]
    53b0:	f29999a0 	movk	x0, #0xcccd
    53b4:	b940a3eb 	ldr	w11, [sp, #160]
    53b8:	f9404fe4 	ldr	x4, [sp, #152]
    53bc:	9bc07f5a 	umulh	x26, x26, x0
    53c0:	7100003f 	cmp	w1, #0x0
    53c4:	b940abe9 	ldr	w9, [sp, #168]
    53c8:	b940d3ea 	ldr	w10, [sp, #208]
    53cc:	9a9506b5 	cinc	x21, x21, ne	// ne = any
    53d0:	d343ff5a 	lsr	x26, x26, #3
    53d4:	b940dbe7 	ldr	w7, [sp, #216]
    53d8:	b940e3e3 	ldr	w3, [sp, #224]
    53dc:	d1000485 	sub	x5, x4, #0x1
    53e0:	52800022 	mov	w2, #0x1                   	// #1
    53e4:	9bc07f40 	umulh	x0, x26, x0
    53e8:	d343fc00 	lsr	x0, x0, #3
    53ec:	8b000800 	add	x0, x0, x0, lsl #2
    53f0:	cb000740 	sub	x0, x26, x0, lsl #1
    53f4:	1100c000 	add	w0, w0, #0x30
    53f8:	381ff080 	sturb	w0, [x4, #-1]
    53fc:	17fffcae 	b	46b4 <_vfprintf_r+0x2074>
    5400:	910643e2 	add	x2, sp, #0x190
    5404:	aa1603e1 	mov	x1, x22
    5408:	aa1303e0 	mov	x0, x19
    540c:	f90053e4 	str	x4, [sp, #160]
    5410:	b900abeb 	str	w11, [sp, #168]
    5414:	f9006be5 	str	x5, [sp, #208]
    5418:	b900dbea 	str	w10, [sp, #216]
    541c:	b900e3e8 	str	w8, [sp, #224]
    5420:	94000308 	bl	6040 <__sprint_r>
    5424:	35fec8e0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    5428:	f94053e4 	ldr	x4, [sp, #160]
    542c:	aa1703fb 	mov	x27, x23
    5430:	f9406be5 	ldr	x5, [sp, #208]
    5434:	f940d3e0 	ldr	x0, [sp, #416]
    5438:	b940abeb 	ldr	w11, [sp, #168]
    543c:	b940dbea 	ldr	w10, [sp, #216]
    5440:	b940e3e8 	ldr	w8, [sp, #224]
    5444:	b9416bfa 	ldr	w26, [sp, #360]
    5448:	17fff9f4 	b	3c18 <_vfprintf_r+0x15d8>
    544c:	2a1a03e8 	mov	w8, w26
    5450:	b940a3eb 	ldr	w11, [sp, #160]
    5454:	2a1803fa 	mov	w26, w24
    5458:	b940abea 	ldr	w10, [sp, #168]
    545c:	2a1c03f8 	mov	w24, w28
    5460:	aa1903fc 	mov	x28, x25
    5464:	aa1b03f9 	mov	x25, x27
    5468:	aa0203fb 	mov	x27, x2
    546c:	17fffc69 	b	4610 <_vfprintf_r+0x1fd0>
    5470:	39457fe0 	ldrb	w0, [sp, #351]
    5474:	34000040 	cbz	w0, 547c <_vfprintf_r+0x2e3c>
    5478:	11000508 	add	w8, w8, #0x1
    547c:	2a1503ea 	mov	w10, w21
    5480:	d2800019 	mov	x25, #0x0                   	// #0
    5484:	52800007 	mov	w7, #0x0                   	// #0
    5488:	b900a3ff 	str	wzr, [sp, #160]
    548c:	b900abff 	str	wzr, [sp, #168]
    5490:	17fff518 	b	28f0 <_vfprintf_r+0x2b0>
    5494:	910643e2 	add	x2, sp, #0x190
    5498:	aa1603e1 	mov	x1, x22
    549c:	aa1303e0 	mov	x0, x19
    54a0:	b900a3eb 	str	w11, [sp, #160]
    54a4:	b900abea 	str	w10, [sp, #168]
    54a8:	b900d3e8 	str	w8, [sp, #208]
    54ac:	940002e5 	bl	6040 <__sprint_r>
    54b0:	35fec480 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    54b4:	b9409be1 	ldr	w1, [sp, #152]
    54b8:	aa1703fb 	mov	x27, x23
    54bc:	b9416bfa 	ldr	w26, [sp, #360]
    54c0:	f940d3e0 	ldr	x0, [sp, #416]
    54c4:	4b1a003a 	sub	w26, w1, w26
    54c8:	b940a3eb 	ldr	w11, [sp, #160]
    54cc:	b940abea 	ldr	w10, [sp, #168]
    54d0:	b940d3e8 	ldr	w8, [sp, #208]
    54d4:	17fff9e3 	b	3c60 <_vfprintf_r+0x1620>
    54d8:	f0000045 	adrp	x5, 10000 <_raise_r+0x40>
    54dc:	d2800019 	mov	x25, #0x0                   	// #0
    54e0:	912300a5 	add	x5, x5, #0x8c0
    54e4:	17fffeac 	b	4f94 <_vfprintf_r+0x2954>
    54e8:	b940bbe1 	ldr	w1, [sp, #184]
    54ec:	52800ce9 	mov	w9, #0x67                  	// #103
    54f0:	0b00003a 	add	w26, w1, w0
    54f4:	7100009f 	cmp	w4, #0x0
    54f8:	54ffaacc 	b.gt	4a50 <_vfprintf_r+0x2410>
    54fc:	4b04034c 	sub	w12, w26, w4
    5500:	1100059a 	add	w26, w12, #0x1
    5504:	0aba7f48 	bic	w8, w26, w26, asr #31
    5508:	17fffd54 	b	4a58 <_vfprintf_r+0x2418>
    550c:	f000004d 	adrp	x13, 10000 <_raise_r+0x40>
    5510:	4b0203fa 	neg	w26, w2
    5514:	913241bc 	add	x28, x13, #0xc90
    5518:	3100405f 	cmn	w2, #0x10
    551c:	5400094a 	b.ge	5644 <_vfprintf_r+0x3004>  // b.tcont
    5520:	aa1c03e2 	mov	x2, x28
    5524:	2a0b03fb 	mov	w27, w11
    5528:	2a1a03fc 	mov	w28, w26
    552c:	d2800215 	mov	x21, #0x10                  	// #16
    5530:	2a1803fa 	mov	w26, w24
    5534:	aa0203f8 	mov	x24, x2
    5538:	f90053e5 	str	x5, [sp, #160]
    553c:	b900abea 	str	w10, [sp, #168]
    5540:	b900d3e8 	str	w8, [sp, #208]
    5544:	14000004 	b	5554 <_vfprintf_r+0x2f14>
    5548:	5100439c 	sub	w28, w28, #0x10
    554c:	7100439f 	cmp	w28, #0x10
    5550:	540006ad 	b.le	5624 <_vfprintf_r+0x2fe4>
    5554:	91004000 	add	x0, x0, #0x10
    5558:	11000421 	add	w1, w1, #0x1
    555c:	b9019be1 	str	w1, [sp, #408]
    5560:	910040c6 	add	x6, x6, #0x10
    5564:	f900d3e0 	str	x0, [sp, #416]
    5568:	a93f54d8 	stp	x24, x21, [x6, #-16]
    556c:	71001c3f 	cmp	w1, #0x7
    5570:	54fffecd 	b.le	5548 <_vfprintf_r+0x2f08>
    5574:	910643e2 	add	x2, sp, #0x190
    5578:	aa1603e1 	mov	x1, x22
    557c:	aa1303e0 	mov	x0, x19
    5580:	940002b0 	bl	6040 <__sprint_r>
    5584:	350032a0 	cbnz	w0, 5bd8 <_vfprintf_r+0x3598>
    5588:	f940d3e0 	ldr	x0, [sp, #416]
    558c:	aa1703e6 	mov	x6, x23
    5590:	b9419be1 	ldr	w1, [sp, #408]
    5594:	17ffffed 	b	5548 <_vfprintf_r+0x2f08>
    5598:	9106a3e5 	add	x5, sp, #0x1a8
    559c:	d2800019 	mov	x25, #0x0                   	// #0
    55a0:	17fffbf6 	b	4578 <_vfprintf_r+0x1f38>
    55a4:	1e6021c8 	fcmp	d14, #0.0
    55a8:	54000dc0 	b.eq	5760 <_vfprintf_r+0x3120>  // b.none
    55ac:	b9409be1 	ldr	w1, [sp, #152]
    55b0:	f940c7e0 	ldr	x0, [sp, #392]
    55b4:	8b21c0a2 	add	x2, x5, w1, sxtw
    55b8:	eb00005f 	cmp	x2, x0
    55bc:	54ffa1c8 	b.hi	49f4 <_vfprintf_r+0x23b4>  // b.pmore
    55c0:	cb050000 	sub	x0, x0, x5
    55c4:	b9416be4 	ldr	w4, [sp, #360]
    55c8:	b9009be0 	str	w0, [sp, #152]
    55cc:	17fffe31 	b	4e90 <_vfprintf_r+0x2850>
    55d0:	39457fee 	ldrb	w14, [sp, #351]
    55d4:	52800007 	mov	w7, #0x0                   	// #0
    55d8:	35fefcce 	cbnz	w14, 3570 <_vfprintf_r+0xf30>
    55dc:	17fff7e6 	b	3574 <_vfprintf_r+0xf34>
    55e0:	f9408be2 	ldr	x2, [sp, #272]
    55e4:	b9411be0 	ldr	w0, [sp, #280]
    55e8:	b9011be1 	str	w1, [sp, #280]
    55ec:	8b20c040 	add	x0, x2, w0, sxtw
    55f0:	fd40000f 	ldr	d15, [x0]
    55f4:	17fff6dd 	b	3168 <_vfprintf_r+0xb28>
    55f8:	79c022c0 	ldrsh	w0, [x22, #16]
    55fc:	2a1803f4 	mov	w20, w24
    5600:	b940b2c1 	ldr	w1, [x22, #176]
    5604:	321a0002 	orr	w2, w0, #0x40
    5608:	790022c2 	strh	w2, [x22, #16]
    560c:	37000041 	tbnz	w1, #0, 5614 <_vfprintf_r+0x2fd4>
    5610:	364ed760 	tbz	w0, #9, 30fc <_vfprintf_r+0xabc>
    5614:	a94363f7 	ldp	x23, x24, [sp, #48]
    5618:	a94573fb 	ldp	x27, x28, [sp, #80]
    561c:	6d463fee 	ldp	d14, d15, [sp, #96]
    5620:	17fff685 	b	3034 <_vfprintf_r+0x9f4>
    5624:	f94053e5 	ldr	x5, [sp, #160]
    5628:	aa1803e2 	mov	x2, x24
    562c:	b940abea 	ldr	w10, [sp, #168]
    5630:	2a1a03f8 	mov	w24, w26
    5634:	b940d3e8 	ldr	w8, [sp, #208]
    5638:	2a1c03fa 	mov	w26, w28
    563c:	2a1b03eb 	mov	w11, w27
    5640:	aa0203fc 	mov	x28, x2
    5644:	93407f5a 	sxtw	x26, w26
    5648:	11000421 	add	w1, w1, #0x1
    564c:	8b1a0000 	add	x0, x0, x26
    5650:	b9019be1 	str	w1, [sp, #408]
    5654:	f900d3e0 	str	x0, [sp, #416]
    5658:	910040c6 	add	x6, x6, #0x10
    565c:	a93f68dc 	stp	x28, x26, [x6, #-16]
    5660:	71001c3f 	cmp	w1, #0x7
    5664:	54feb30d 	b.le	2cc4 <_vfprintf_r+0x684>
    5668:	910643e2 	add	x2, sp, #0x190
    566c:	aa1603e1 	mov	x1, x22
    5670:	aa1303e0 	mov	x0, x19
    5674:	b900a3eb 	str	w11, [sp, #160]
    5678:	f90057e5 	str	x5, [sp, #168]
    567c:	b900d3ea 	str	w10, [sp, #208]
    5680:	b900dbe8 	str	w8, [sp, #216]
    5684:	9400026f 	bl	6040 <__sprint_r>
    5688:	35feb5c0 	cbnz	w0, 2d40 <_vfprintf_r+0x700>
    568c:	f94057e5 	ldr	x5, [sp, #168]
    5690:	aa1703e6 	mov	x6, x23
    5694:	f940d3e0 	ldr	x0, [sp, #416]
    5698:	b940a3eb 	ldr	w11, [sp, #160]
    569c:	b940d3ea 	ldr	w10, [sp, #208]
    56a0:	b940dbe8 	ldr	w8, [sp, #216]
    56a4:	b9419be1 	ldr	w1, [sp, #408]
    56a8:	17fff587 	b	2cc4 <_vfprintf_r+0x684>
    56ac:	f9408be2 	ldr	x2, [sp, #272]
    56b0:	b9411be0 	ldr	w0, [sp, #280]
    56b4:	b9011be1 	str	w1, [sp, #280]
    56b8:	8b20c040 	add	x0, x2, w0, sxtw
    56bc:	17fff6a0 	b	313c <_vfprintf_r+0xafc>
    56c0:	36076804 	tbz	w4, #0, 43c0 <_vfprintf_r+0x1d80>
    56c4:	17fffb3d 	b	43b8 <_vfprintf_r+0x1d78>
    56c8:	f9405be2 	ldr	x2, [sp, #176]
    56cc:	b94087e0 	ldr	w0, [sp, #132]
    56d0:	b90087e1 	str	w1, [sp, #132]
    56d4:	8b20c040 	add	x0, x2, w0, sxtw
    56d8:	17fff755 	b	342c <_vfprintf_r+0xdec>
    56dc:	aa1a03f9 	mov	x25, x26
    56e0:	2a1c03f4 	mov	w20, w28
    56e4:	b5feb339 	cbnz	x25, 2d48 <_vfprintf_r+0x708>
    56e8:	17fff59b 	b	2d54 <_vfprintf_r+0x714>
    56ec:	37f827c0 	tbnz	w0, #31, 5be4 <_vfprintf_r+0x35a4>
    56f0:	f94047e0 	ldr	x0, [sp, #136]
    56f4:	91003c01 	add	x1, x0, #0xf
    56f8:	927df021 	and	x1, x1, #0xfffffffffffffff8
    56fc:	f90047e1 	str	x1, [sp, #136]
    5700:	f9400000 	ldr	x0, [x0]
    5704:	b9000018 	str	w24, [x0]
    5708:	17fff410 	b	2748 <_vfprintf_r+0x108>
    570c:	1e6141e0 	fneg	d0, d15
    5710:	9106a3e5 	add	x5, sp, #0x1a8
    5714:	528005ad 	mov	w13, #0x2d                  	// #45
    5718:	d2800019 	mov	x25, #0x0                   	// #0
    571c:	17fffaaf 	b	41d8 <_vfprintf_r+0x1b98>
    5720:	aa1a03f6 	mov	x22, x26
    5724:	79c02340 	ldrsh	w0, [x26, #16]
    5728:	2a1903f4 	mov	w20, w25
    572c:	d2800019 	mov	x25, #0x0                   	// #0
    5730:	321a0000 	orr	w0, w0, #0x40
    5734:	790022c0 	strh	w0, [x22, #16]
    5738:	b5feb099 	cbnz	x25, 2d48 <_vfprintf_r+0x708>
    573c:	17fff586 	b	2d54 <_vfprintf_r+0x714>
    5740:	f94057e5 	ldr	x5, [sp, #168]
    5744:	aa1a03f6 	mov	x22, x26
    5748:	b940a3eb 	ldr	w11, [sp, #160]
    574c:	2a1c03e9 	mov	w9, w28
    5750:	b940d3ea 	ldr	w10, [sp, #208]
    5754:	2a1903f8 	mov	w24, w25
    5758:	2a1503fa 	mov	w26, w21
    575c:	17fffb77 	b	4538 <_vfprintf_r+0x1ef8>
    5760:	b9809be0 	ldrsw	x0, [sp, #152]
    5764:	b9416be4 	ldr	w4, [sp, #360]
    5768:	17fffdca 	b	4e90 <_vfprintf_r+0x2850>
    576c:	52800600 	mov	w0, #0x30                  	// #48
    5770:	2a0a03e4 	mov	w4, w10
    5774:	d2800019 	mov	x25, #0x0                   	// #0
    5778:	3905cbe0 	strb	w0, [sp, #370]
    577c:	9105cfe0 	add	x0, sp, #0x173
    5780:	17fffd9f 	b	4dfc <_vfprintf_r+0x27bc>
    5784:	2a1803f4 	mov	w20, w24
    5788:	17fff573 	b	2d54 <_vfprintf_r+0x714>
    578c:	4b050040 	sub	w0, w2, w5
    5790:	b9416be4 	ldr	w4, [sp, #360]
    5794:	b9009be0 	str	w0, [sp, #152]
    5798:	17fffca7 	b	4a34 <_vfprintf_r+0x23f4>
    579c:	b94087e0 	ldr	w0, [sp, #132]
    57a0:	11002001 	add	w1, w0, #0x8
    57a4:	7100003f 	cmp	w1, #0x0
    57a8:	54002b6d 	b.le	5d14 <_vfprintf_r+0x36d4>
    57ac:	f94047e0 	ldr	x0, [sp, #136]
    57b0:	b90087e1 	str	w1, [sp, #132]
    57b4:	91002c02 	add	x2, x0, #0xb
    57b8:	927df041 	and	x1, x2, #0xfffffffffffffff8
    57bc:	f90047e1 	str	x1, [sp, #136]
    57c0:	17fffc5d 	b	4934 <_vfprintf_r+0x22f4>
    57c4:	b94087e0 	ldr	w0, [sp, #132]
    57c8:	11002001 	add	w1, w0, #0x8
    57cc:	7100003f 	cmp	w1, #0x0
    57d0:	540028ed 	b.le	5cec <_vfprintf_r+0x36ac>
    57d4:	f94047e0 	ldr	x0, [sp, #136]
    57d8:	b90087e1 	str	w1, [sp, #132]
    57dc:	91002c02 	add	x2, x0, #0xb
    57e0:	927df041 	and	x1, x2, #0xfffffffffffffff8
    57e4:	f90047e1 	str	x1, [sp, #136]
    57e8:	17fffd03 	b	4bf4 <_vfprintf_r+0x25b4>
    57ec:	f9405be3 	ldr	x3, [sp, #176]
    57f0:	b94087e1 	ldr	w1, [sp, #132]
    57f4:	b90087e0 	str	w0, [sp, #132]
    57f8:	8b21c061 	add	x1, x3, w1, sxtw
    57fc:	f94047e3 	ldr	x3, [sp, #136]
    5800:	f90047e1 	str	x1, [sp, #136]
    5804:	17fffa07 	b	4020 <_vfprintf_r+0x19e0>
    5808:	f9405be2 	ldr	x2, [sp, #176]
    580c:	b94087e0 	ldr	w0, [sp, #132]
    5810:	b90087e1 	str	w1, [sp, #132]
    5814:	8b20c040 	add	x0, x2, w0, sxtw
    5818:	17fff78d 	b	364c <_vfprintf_r+0x100c>
    581c:	52800ce9 	mov	w9, #0x67                  	// #103
    5820:	f94087e1 	ldr	x1, [sp, #264]
    5824:	39400020 	ldrb	w0, [x1]
    5828:	7103fc1f 	cmp	w0, #0xff
    582c:	54003520 	b.eq	5ed0 <_vfprintf_r+0x3890>  // b.none
    5830:	52800003 	mov	w3, #0x0                   	// #0
    5834:	52800002 	mov	w2, #0x0                   	// #0
    5838:	14000005 	b	584c <_vfprintf_r+0x320c>
    583c:	11000442 	add	w2, w2, #0x1
    5840:	91000421 	add	x1, x1, #0x1
    5844:	7103fc1f 	cmp	w0, #0xff
    5848:	54000120 	b.eq	586c <_vfprintf_r+0x322c>  // b.none
    584c:	6b04001f 	cmp	w0, w4
    5850:	540000ea 	b.ge	586c <_vfprintf_r+0x322c>  // b.tcont
    5854:	4b000084 	sub	w4, w4, w0
    5858:	39400420 	ldrb	w0, [x1, #1]
    585c:	35ffff00 	cbnz	w0, 583c <_vfprintf_r+0x31fc>
    5860:	39400020 	ldrb	w0, [x1]
    5864:	11000463 	add	w3, w3, #0x1
    5868:	17fffff7 	b	5844 <_vfprintf_r+0x3204>
    586c:	b900a3e2 	str	w2, [sp, #160]
    5870:	b900abe3 	str	w3, [sp, #168]
    5874:	f90087e1 	str	x1, [sp, #264]
    5878:	b940a3e1 	ldr	w1, [sp, #160]
    587c:	b940abe0 	ldr	w0, [sp, #168]
    5880:	0b010000 	add	w0, w0, w1
    5884:	b94103e1 	ldr	w1, [sp, #256]
    5888:	1b01681a 	madd	w26, w0, w1, w26
    588c:	0aba7f48 	bic	w8, w26, w26, asr #31
    5890:	34001bed 	cbz	w13, 5c0c <_vfprintf_r+0x35cc>
    5894:	528005a0 	mov	w0, #0x2d                  	// #45
    5898:	11000508 	add	w8, w8, #0x1
    589c:	2a1503ea 	mov	w10, w21
    58a0:	d2800019 	mov	x25, #0x0                   	// #0
    58a4:	52800007 	mov	w7, #0x0                   	// #0
    58a8:	39057fe0 	strb	w0, [sp, #351]
    58ac:	17fff411 	b	28f0 <_vfprintf_r+0x2b0>
    58b0:	34001641 	cbz	w1, 5b78 <_vfprintf_r+0x3538>
    58b4:	110004e8 	add	w8, w7, #0x1
    58b8:	2a0703fa 	mov	w26, w7
    58bc:	52800e69 	mov	w9, #0x73                  	// #115
    58c0:	52800007 	mov	w7, #0x0                   	// #0
    58c4:	b900a3ff 	str	wzr, [sp, #160]
    58c8:	b900abff 	str	wzr, [sp, #168]
    58cc:	17fff409 	b	28f0 <_vfprintf_r+0x2b0>
    58d0:	0b0500e7 	add	w7, w7, w5
    58d4:	6b0e00e7 	subs	w7, w7, w14
    58d8:	54ff5084 	b.mi	42e8 <_vfprintf_r+0x1ca8>  // b.first
    58dc:	93407ce0 	sxtw	x0, w7
    58e0:	aa0e03e2 	mov	x2, x14
    58e4:	91000401 	add	x1, x0, #0x1
    58e8:	52800603 	mov	w3, #0x30                  	// #48
    58ec:	8b0101c1 	add	x1, x14, x1
    58f0:	38001443 	strb	w3, [x2], #1
    58f4:	eb02003f 	cmp	x1, x2
    58f8:	54ffffc1 	b.ne	58f0 <_vfprintf_r+0x32b0>  // b.any
    58fc:	910005ce 	add	x14, x14, #0x1
    5900:	8b0001ce 	add	x14, x14, x0
    5904:	17fffa79 	b	42e8 <_vfprintf_r+0x1ca8>
    5908:	f9405be2 	ldr	x2, [sp, #176]
    590c:	b94087e0 	ldr	w0, [sp, #132]
    5910:	b90087e1 	str	w1, [sp, #132]
    5914:	8b20c040 	add	x0, x2, w0, sxtw
    5918:	17fff78c 	b	3748 <_vfprintf_r+0x1108>
    591c:	b94087e0 	ldr	w0, [sp, #132]
    5920:	11002001 	add	w1, w0, #0x8
    5924:	7100003f 	cmp	w1, #0x0
    5928:	540024ad 	b.le	5dbc <_vfprintf_r+0x377c>
    592c:	f94047e0 	ldr	x0, [sp, #136]
    5930:	b90087e1 	str	w1, [sp, #132]
    5934:	91002c02 	add	x2, x0, #0xb
    5938:	927df041 	and	x1, x2, #0xfffffffffffffff8
    593c:	f90047e1 	str	x1, [sp, #136]
    5940:	17fffbd4 	b	4890 <_vfprintf_r+0x2250>
    5944:	b94087e0 	ldr	w0, [sp, #132]
    5948:	11002001 	add	w1, w0, #0x8
    594c:	7100003f 	cmp	w1, #0x0
    5950:	54001fcd 	b.le	5d48 <_vfprintf_r+0x3708>
    5954:	f94047e0 	ldr	x0, [sp, #136]
    5958:	b90087e1 	str	w1, [sp, #132]
    595c:	91003c02 	add	x2, x0, #0xf
    5960:	927df041 	and	x1, x2, #0xfffffffffffffff8
    5964:	f90047e1 	str	x1, [sp, #136]
    5968:	17fffcbc 	b	4c58 <_vfprintf_r+0x2618>
    596c:	d2800019 	mov	x25, #0x0                   	// #0
    5970:	17fffd89 	b	4f94 <_vfprintf_r+0x2954>
    5974:	b94087e0 	ldr	w0, [sp, #132]
    5978:	11002000 	add	w0, w0, #0x8
    597c:	7100001f 	cmp	w0, #0x0
    5980:	540023ed 	b.le	5dfc <_vfprintf_r+0x37bc>
    5984:	f94047e1 	ldr	x1, [sp, #136]
    5988:	b90087e0 	str	w0, [sp, #132]
    598c:	91002c23 	add	x3, x1, #0xb
    5990:	927df063 	and	x3, x3, #0xfffffffffffffff8
    5994:	17fffbad 	b	4848 <_vfprintf_r+0x2208>
    5998:	f9405be2 	ldr	x2, [sp, #176]
    599c:	b94087e0 	ldr	w0, [sp, #132]
    59a0:	b90087e1 	str	w1, [sp, #132]
    59a4:	8b20c040 	add	x0, x2, w0, sxtw
    59a8:	17fff654 	b	32f8 <_vfprintf_r+0xcb8>
    59ac:	1e6021c8 	fcmp	d14, #0.0
    59b0:	54002341 	b.ne	5e18 <_vfprintf_r+0x37d8>  // b.any
    59b4:	b9416be4 	ldr	w4, [sp, #360]
    59b8:	8b24c000 	add	x0, x0, w4, sxtw
    59bc:	4b050000 	sub	w0, w0, w5
    59c0:	b9009be0 	str	w0, [sp, #152]
    59c4:	17fffc1c 	b	4a34 <_vfprintf_r+0x23f4>
    59c8:	aa1b03f9 	mov	x25, x27
    59cc:	2a1c03f4 	mov	w20, w28
    59d0:	b5fe9bd9 	cbnz	x25, 2d48 <_vfprintf_r+0x708>
    59d4:	17fff4e0 	b	2d54 <_vfprintf_r+0x714>
    59d8:	b94087e0 	ldr	w0, [sp, #132]
    59dc:	11002001 	add	w1, w0, #0x8
    59e0:	7100003f 	cmp	w1, #0x0
    59e4:	54001a8d 	b.le	5d34 <_vfprintf_r+0x36f4>
    59e8:	f94047e0 	ldr	x0, [sp, #136]
    59ec:	b90087e1 	str	w1, [sp, #132]
    59f0:	91002c02 	add	x2, x0, #0xb
    59f4:	927df041 	and	x1, x2, #0xfffffffffffffff8
    59f8:	f90047e1 	str	x1, [sp, #136]
    59fc:	17fffb9c 	b	486c <_vfprintf_r+0x222c>
    5a00:	b940bbe0 	ldr	w0, [sp, #184]
    5a04:	0b0400ec 	add	w12, w7, w4
    5a08:	52800cc9 	mov	w9, #0x66                  	// #102
    5a0c:	0b00019a 	add	w26, w12, w0
    5a10:	17fffc10 	b	4a50 <_vfprintf_r+0x2410>
    5a14:	b94087e0 	ldr	w0, [sp, #132]
    5a18:	11002001 	add	w1, w0, #0x8
    5a1c:	7100003f 	cmp	w1, #0x0
    5a20:	54001e4d 	b.le	5de8 <_vfprintf_r+0x37a8>
    5a24:	f94047e0 	ldr	x0, [sp, #136]
    5a28:	b90087e1 	str	w1, [sp, #132]
    5a2c:	91002c02 	add	x2, x0, #0xb
    5a30:	927df041 	and	x1, x2, #0xfffffffffffffff8
    5a34:	f90047e1 	str	x1, [sp, #136]
    5a38:	17fffc67 	b	4bd4 <_vfprintf_r+0x2594>
    5a3c:	b94087e0 	ldr	w0, [sp, #132]
    5a40:	11002000 	add	w0, w0, #0x8
    5a44:	7100001f 	cmp	w0, #0x0
    5a48:	540018ad 	b.le	5d5c <_vfprintf_r+0x371c>
    5a4c:	f94047e1 	ldr	x1, [sp, #136]
    5a50:	b90087e0 	str	w0, [sp, #132]
    5a54:	91002c23 	add	x3, x1, #0xb
    5a58:	927df063 	and	x3, x3, #0xfffffffffffffff8
    5a5c:	17fffc77 	b	4c38 <_vfprintf_r+0x25f8>
    5a60:	b94087e0 	ldr	w0, [sp, #132]
    5a64:	11002001 	add	w1, w0, #0x8
    5a68:	7100003f 	cmp	w1, #0x0
    5a6c:	5400186d 	b.le	5d78 <_vfprintf_r+0x3738>
    5a70:	f94047e0 	ldr	x0, [sp, #136]
    5a74:	b90087e1 	str	w1, [sp, #132]
    5a78:	91002c02 	add	x2, x0, #0xb
    5a7c:	927df041 	and	x1, x2, #0xfffffffffffffff8
    5a80:	f90047e1 	str	x1, [sp, #136]
    5a84:	17fffc64 	b	4c14 <_vfprintf_r+0x25d4>
    5a88:	9e6601e0 	fmov	x0, d15
    5a8c:	1218794a 	and	w10, w10, #0xffffff7f
    5a90:	d37ffc04 	lsr	x4, x0, #63
    5a94:	b6f80260 	tbz	x0, #63, 5ae0 <_vfprintf_r+0x34a0>
    5a98:	528005a0 	mov	w0, #0x2d                  	// #45
    5a9c:	39057fe0 	strb	w0, [sp, #351]
    5aa0:	71011d3f 	cmp	w9, #0x47
    5aa4:	540017ad 	b.le	5d98 <_vfprintf_r+0x3758>
    5aa8:	f0000045 	adrp	x5, 10000 <_raise_r+0x40>
    5aac:	d2800019 	mov	x25, #0x0                   	// #0
    5ab0:	912340a5 	add	x5, x5, #0x8d0
    5ab4:	17fffd38 	b	4f94 <_vfprintf_r+0x2954>
    5ab8:	b94087e0 	ldr	w0, [sp, #132]
    5abc:	11002001 	add	w1, w0, #0x8
    5ac0:	7100003f 	cmp	w1, #0x0
    5ac4:	5400172d 	b.le	5da8 <_vfprintf_r+0x3768>
    5ac8:	f94047e0 	ldr	x0, [sp, #136]
    5acc:	b90087e1 	str	w1, [sp, #132]
    5ad0:	91003c02 	add	x2, x0, #0xf
    5ad4:	927df041 	and	x1, x2, #0xfffffffffffffff8
    5ad8:	f90047e1 	str	x1, [sp, #136]
    5adc:	17fff8c5 	b	3df0 <_vfprintf_r+0x17b0>
    5ae0:	39457fe1 	ldrb	w1, [sp, #351]
    5ae4:	7101213f 	cmp	w9, #0x48
    5ae8:	f0000040 	adrp	x0, 10000 <_raise_r+0x40>
    5aec:	f0000045 	adrp	x5, 10000 <_raise_r+0x40>
    5af0:	91234000 	add	x0, x0, #0x8d0
    5af4:	912320a5 	add	x5, x5, #0x8c8
    5af8:	9a80b0a5 	csel	x5, x5, x0, lt	// lt = tstop
    5afc:	35001d21 	cbnz	w1, 5ea0 <_vfprintf_r+0x3860>
    5b00:	5280007a 	mov	w26, #0x3                   	// #3
    5b04:	52800007 	mov	w7, #0x0                   	// #0
    5b08:	2a1a03e8 	mov	w8, w26
    5b0c:	d2800019 	mov	x25, #0x0                   	// #0
    5b10:	b900a3ff 	str	wzr, [sp, #160]
    5b14:	b900abff 	str	wzr, [sp, #168]
    5b18:	17fff376 	b	28f0 <_vfprintf_r+0x2b0>
    5b1c:	36f80060 	tbz	w0, #31, 5b28 <_vfprintf_r+0x34e8>
    5b20:	1e6141ee 	fneg	d14, d15
    5b24:	528005ad 	mov	w13, #0x2d                  	// #45
    5b28:	1e6041c0 	fmov	d0, d14
    5b2c:	910623e5 	add	x5, sp, #0x188
    5b30:	910603e4 	add	x4, sp, #0x180
    5b34:	9105a3e3 	add	x3, sp, #0x168
    5b38:	aa1303e0 	mov	x0, x19
    5b3c:	52800022 	mov	w2, #0x1                   	// #1
    5b40:	52800041 	mov	w1, #0x2                   	// #2
    5b44:	b900a3eb 	str	w11, [sp, #160]
    5b48:	b900abed 	str	w13, [sp, #168]
    5b4c:	b900d3e9 	str	w9, [sp, #208]
    5b50:	b900dbea 	str	w10, [sp, #216]
    5b54:	94000beb 	bl	8b00 <_dtoa_r>
    5b58:	52800027 	mov	w7, #0x1                   	// #1
    5b5c:	b940a3eb 	ldr	w11, [sp, #160]
    5b60:	b940abed 	ldr	w13, [sp, #168]
    5b64:	aa0003e5 	mov	x5, x0
    5b68:	b940d3e9 	ldr	w9, [sp, #208]
    5b6c:	b940dbea 	ldr	w10, [sp, #216]
    5b70:	b9009be7 	str	w7, [sp, #152]
    5b74:	17fffcc2 	b	4e7c <_vfprintf_r+0x283c>
    5b78:	2a0703fa 	mov	w26, w7
    5b7c:	2a0703e8 	mov	w8, w7
    5b80:	52800e69 	mov	w9, #0x73                  	// #115
    5b84:	52800007 	mov	w7, #0x0                   	// #0
    5b88:	b900a3ff 	str	wzr, [sp, #160]
    5b8c:	b900abff 	str	wzr, [sp, #168]
    5b90:	17fff358 	b	28f0 <_vfprintf_r+0x2b0>
    5b94:	a94a0ff3 	ldp	x19, x3, [sp, #160]
    5b98:	aa1903e4 	mov	x4, x25
    5b9c:	f9406bf9 	ldr	x25, [sp, #208]
    5ba0:	aa0203fb 	mov	x27, x2
    5ba4:	f94093e5 	ldr	x5, [sp, #288]
    5ba8:	f90087fc 	str	x28, [sp, #264]
    5bac:	b940dbf8 	ldr	w24, [sp, #216]
    5bb0:	b9411feb 	ldr	w11, [sp, #284]
    5bb4:	b9412bea 	ldr	w10, [sp, #296]
    5bb8:	b9412fe8 	ldr	w8, [sp, #300]
    5bbc:	eb03009f 	cmp	x4, x3
    5bc0:	9a839084 	csel	x4, x4, x3, ls	// ls = plast
    5bc4:	17fff806 	b	3bdc <_vfprintf_r+0x159c>
    5bc8:	1e6141e0 	fneg	d0, d15
    5bcc:	aa0503f9 	mov	x25, x5
    5bd0:	528005ad 	mov	w13, #0x2d                  	// #45
    5bd4:	17fff981 	b	41d8 <_vfprintf_r+0x1b98>
    5bd8:	2a1a03f4 	mov	w20, w26
    5bdc:	b5fe8b79 	cbnz	x25, 2d48 <_vfprintf_r+0x708>
    5be0:	17fff45d 	b	2d54 <_vfprintf_r+0x714>
    5be4:	b94087e0 	ldr	w0, [sp, #132]
    5be8:	11002001 	add	w1, w0, #0x8
    5bec:	7100003f 	cmp	w1, #0x0
    5bf0:	5400088d 	b.le	5d00 <_vfprintf_r+0x36c0>
    5bf4:	f94047e0 	ldr	x0, [sp, #136]
    5bf8:	b90087e1 	str	w1, [sp, #132]
    5bfc:	91003c02 	add	x2, x0, #0xf
    5c00:	927df041 	and	x1, x2, #0xfffffffffffffff8
    5c04:	f90047e1 	str	x1, [sp, #136]
    5c08:	17fffebe 	b	5700 <_vfprintf_r+0x30c0>
    5c0c:	39457fe0 	ldrb	w0, [sp, #351]
    5c10:	34001400 	cbz	w0, 5e90 <_vfprintf_r+0x3850>
    5c14:	11000508 	add	w8, w8, #0x1
    5c18:	2a1503ea 	mov	w10, w21
    5c1c:	d2800019 	mov	x25, #0x0                   	// #0
    5c20:	52800007 	mov	w7, #0x0                   	// #0
    5c24:	17fff333 	b	28f0 <_vfprintf_r+0x2b0>
    5c28:	1e6141ee 	fneg	d14, d15
    5c2c:	528005ad 	mov	w13, #0x2d                  	// #45
    5c30:	528000c7 	mov	w7, #0x6                   	// #6
    5c34:	17fffb50 	b	4974 <_vfprintf_r+0x2334>
    5c38:	5280002c 	mov	w12, #0x1                   	// #1
    5c3c:	528005a0 	mov	w0, #0x2d                  	// #45
    5c40:	4b04018c 	sub	w12, w12, w4
    5c44:	3905c7e0 	strb	w0, [sp, #369]
    5c48:	7100259f 	cmp	w12, #0x9
    5c4c:	54ffd90d 	b.le	576c <_vfprintf_r+0x312c>
    5c50:	2a0a03e4 	mov	w4, w10
    5c54:	d2800019 	mov	x25, #0x0                   	// #0
    5c58:	17fff9b1 	b	431c <_vfprintf_r+0x1cdc>
    5c5c:	b94087e2 	ldr	w2, [sp, #132]
    5c60:	37f80202 	tbnz	w2, #31, 5ca0 <_vfprintf_r+0x3660>
    5c64:	f94047e0 	ldr	x0, [sp, #136]
    5c68:	91002c00 	add	x0, x0, #0xb
    5c6c:	927df000 	and	x0, x0, #0xfffffffffffffff8
    5c70:	f94047e3 	ldr	x3, [sp, #136]
    5c74:	b90087e2 	str	w2, [sp, #132]
    5c78:	394006a9 	ldrb	w9, [x21, #1]
    5c7c:	aa0103f5 	mov	x21, x1
    5c80:	f90047e0 	str	x0, [sp, #136]
    5c84:	b9400067 	ldr	w7, [x3]
    5c88:	710000ff 	cmp	w7, #0x0
    5c8c:	5a9fa0fc 	csinv	w28, w7, wzr, ge	// ge = tcont
    5c90:	17fff301 	b	2894 <_vfprintf_r+0x254>
    5c94:	b940b2c0 	ldr	w0, [x22, #176]
    5c98:	37069ce0 	tbnz	w0, #0, 3034 <_vfprintf_r+0x9f4>
    5c9c:	17fff4e4 	b	302c <_vfprintf_r+0x9ec>
    5ca0:	b94087e0 	ldr	w0, [sp, #132]
    5ca4:	11002002 	add	w2, w0, #0x8
    5ca8:	f94047e0 	ldr	x0, [sp, #136]
    5cac:	7100005f 	cmp	w2, #0x0
    5cb0:	5400106d 	b.le	5ebc <_vfprintf_r+0x387c>
    5cb4:	91002c00 	add	x0, x0, #0xb
    5cb8:	927df000 	and	x0, x0, #0xfffffffffffffff8
    5cbc:	17ffffed 	b	5c70 <_vfprintf_r+0x3630>
    5cc0:	350000a0 	cbnz	w0, 5cd4 <_vfprintf_r+0x3694>
    5cc4:	52800028 	mov	w8, #0x1                   	// #1
    5cc8:	52800cc9 	mov	w9, #0x66                  	// #102
    5ccc:	2a0803fa 	mov	w26, w8
    5cd0:	17fffb62 	b	4a58 <_vfprintf_r+0x2418>
    5cd4:	b940bbe0 	ldr	w0, [sp, #184]
    5cd8:	52800cc9 	mov	w9, #0x66                  	// #102
    5cdc:	1100040c 	add	w12, w0, #0x1
    5ce0:	0b07019a 	add	w26, w12, w7
    5ce4:	0aba7f48 	bic	w8, w26, w26, asr #31
    5ce8:	17fffb5c 	b	4a58 <_vfprintf_r+0x2418>
    5cec:	f9405be2 	ldr	x2, [sp, #176]
    5cf0:	b94087e0 	ldr	w0, [sp, #132]
    5cf4:	b90087e1 	str	w1, [sp, #132]
    5cf8:	8b20c040 	add	x0, x2, w0, sxtw
    5cfc:	17fffbbe 	b	4bf4 <_vfprintf_r+0x25b4>
    5d00:	f9405be2 	ldr	x2, [sp, #176]
    5d04:	b94087e0 	ldr	w0, [sp, #132]
    5d08:	b90087e1 	str	w1, [sp, #132]
    5d0c:	8b20c040 	add	x0, x2, w0, sxtw
    5d10:	17fffe7c 	b	5700 <_vfprintf_r+0x30c0>
    5d14:	f9405be2 	ldr	x2, [sp, #176]
    5d18:	b94087e0 	ldr	w0, [sp, #132]
    5d1c:	b90087e1 	str	w1, [sp, #132]
    5d20:	8b20c040 	add	x0, x2, w0, sxtw
    5d24:	17fffb04 	b	4934 <_vfprintf_r+0x22f4>
    5d28:	52800040 	mov	w0, #0x2                   	// #2
    5d2c:	b900cbe0 	str	w0, [sp, #200]
    5d30:	17fff99d 	b	43a4 <_vfprintf_r+0x1d64>
    5d34:	f9405be2 	ldr	x2, [sp, #176]
    5d38:	b94087e0 	ldr	w0, [sp, #132]
    5d3c:	b90087e1 	str	w1, [sp, #132]
    5d40:	8b20c040 	add	x0, x2, w0, sxtw
    5d44:	17fffaca 	b	486c <_vfprintf_r+0x222c>
    5d48:	f9405be2 	ldr	x2, [sp, #176]
    5d4c:	b94087e0 	ldr	w0, [sp, #132]
    5d50:	b90087e1 	str	w1, [sp, #132]
    5d54:	8b20c040 	add	x0, x2, w0, sxtw
    5d58:	17fffbc0 	b	4c58 <_vfprintf_r+0x2618>
    5d5c:	f9405be3 	ldr	x3, [sp, #176]
    5d60:	b94087e1 	ldr	w1, [sp, #132]
    5d64:	b90087e0 	str	w0, [sp, #132]
    5d68:	8b21c061 	add	x1, x3, w1, sxtw
    5d6c:	f94047e3 	ldr	x3, [sp, #136]
    5d70:	f90047e1 	str	x1, [sp, #136]
    5d74:	17fffbb1 	b	4c38 <_vfprintf_r+0x25f8>
    5d78:	f9405be2 	ldr	x2, [sp, #176]
    5d7c:	b94087e0 	ldr	w0, [sp, #132]
    5d80:	b90087e1 	str	w1, [sp, #132]
    5d84:	8b20c040 	add	x0, x2, w0, sxtw
    5d88:	17fffba3 	b	4c14 <_vfprintf_r+0x25d4>
    5d8c:	f94052c0 	ldr	x0, [x22, #160]
    5d90:	97fff17c 	bl	2380 <__retarget_lock_release_recursive>
    5d94:	17fff4a8 	b	3034 <_vfprintf_r+0x9f4>
    5d98:	f0000045 	adrp	x5, 10000 <_raise_r+0x40>
    5d9c:	d2800019 	mov	x25, #0x0                   	// #0
    5da0:	912320a5 	add	x5, x5, #0x8c8
    5da4:	17fffc7c 	b	4f94 <_vfprintf_r+0x2954>
    5da8:	f9405be2 	ldr	x2, [sp, #176]
    5dac:	b94087e0 	ldr	w0, [sp, #132]
    5db0:	b90087e1 	str	w1, [sp, #132]
    5db4:	8b20c040 	add	x0, x2, w0, sxtw
    5db8:	17fff80e 	b	3df0 <_vfprintf_r+0x17b0>
    5dbc:	f9405be2 	ldr	x2, [sp, #176]
    5dc0:	b94087e0 	ldr	w0, [sp, #132]
    5dc4:	b90087e1 	str	w1, [sp, #132]
    5dc8:	8b20c040 	add	x0, x2, w0, sxtw
    5dcc:	17fffab1 	b	4890 <_vfprintf_r+0x2250>
    5dd0:	f9406bf9 	ldr	x25, [sp, #208]
    5dd4:	b940dbe0 	ldr	w0, [sp, #216]
    5dd8:	f94053f3 	ldr	x19, [sp, #160]
    5ddc:	2a0003f4 	mov	w20, w0
    5de0:	b5fe7b59 	cbnz	x25, 2d48 <_vfprintf_r+0x708>
    5de4:	17fff3dc 	b	2d54 <_vfprintf_r+0x714>
    5de8:	f9405be2 	ldr	x2, [sp, #176]
    5dec:	b94087e0 	ldr	w0, [sp, #132]
    5df0:	b90087e1 	str	w1, [sp, #132]
    5df4:	8b20c040 	add	x0, x2, w0, sxtw
    5df8:	17fffb77 	b	4bd4 <_vfprintf_r+0x2594>
    5dfc:	f9405be3 	ldr	x3, [sp, #176]
    5e00:	b94087e1 	ldr	w1, [sp, #132]
    5e04:	b90087e0 	str	w0, [sp, #132]
    5e08:	8b21c061 	add	x1, x3, w1, sxtw
    5e0c:	f94047e3 	ldr	x3, [sp, #136]
    5e10:	f90047e1 	str	x1, [sp, #136]
    5e14:	17fffa8d 	b	4848 <_vfprintf_r+0x2208>
    5e18:	52800022 	mov	w2, #0x1                   	// #1
    5e1c:	4b070042 	sub	w2, w2, w7
    5e20:	b9016be2 	str	w2, [sp, #360]
    5e24:	17fffaee 	b	49dc <_vfprintf_r+0x239c>
    5e28:	b9409be1 	ldr	w1, [sp, #152]
    5e2c:	8b21c0a3 	add	x3, x5, w1, sxtw
    5e30:	17ffff63 	b	5bbc <_vfprintf_r+0x357c>
    5e34:	79c022c0 	ldrsh	w0, [x22, #16]
    5e38:	2a1803f4 	mov	w20, w24
    5e3c:	321a0000 	orr	w0, w0, #0x40
    5e40:	790022c0 	strh	w0, [x22, #16]
    5e44:	17fffe3d 	b	5738 <_vfprintf_r+0x30f8>
    5e48:	1e6021c8 	fcmp	d14, #0.0
    5e4c:	b9409be0 	ldr	w0, [sp, #152]
    5e50:	8b20c0a2 	add	x2, x5, w0, sxtw
    5e54:	54000500 	b.eq	5ef4 <_vfprintf_r+0x38b4>  // b.none
    5e58:	f940c7e0 	ldr	x0, [sp, #392]
    5e5c:	eb00005f 	cmp	x2, x0
    5e60:	54ff5ca8 	b.hi	49f4 <_vfprintf_r+0x23b4>  // b.pmore
    5e64:	4b050000 	sub	w0, w0, w5
    5e68:	b9416be4 	ldr	w4, [sp, #360]
    5e6c:	b9009be0 	str	w0, [sp, #152]
    5e70:	17fffc0c 	b	4ea0 <_vfprintf_r+0x2860>
    5e74:	4b050000 	sub	w0, w0, w5
    5e78:	b9416be4 	ldr	w4, [sp, #360]
    5e7c:	b9009be0 	str	w0, [sp, #152]
    5e80:	17fffaed 	b	4a34 <_vfprintf_r+0x23f4>
    5e84:	b900a3ff 	str	wzr, [sp, #160]
    5e88:	b900abff 	str	wzr, [sp, #168]
    5e8c:	17fff299 	b	28f0 <_vfprintf_r+0x2b0>
    5e90:	2a1503ea 	mov	w10, w21
    5e94:	d2800019 	mov	x25, #0x0                   	// #0
    5e98:	52800007 	mov	w7, #0x0                   	// #0
    5e9c:	17fff295 	b	28f0 <_vfprintf_r+0x2b0>
    5ea0:	52800007 	mov	w7, #0x0                   	// #0
    5ea4:	d2800019 	mov	x25, #0x0                   	// #0
    5ea8:	5280007a 	mov	w26, #0x3                   	// #3
    5eac:	52800088 	mov	w8, #0x4                   	// #4
    5eb0:	b900a3ff 	str	wzr, [sp, #160]
    5eb4:	b900abff 	str	wzr, [sp, #168]
    5eb8:	17fff28e 	b	28f0 <_vfprintf_r+0x2b0>
    5ebc:	f9405be4 	ldr	x4, [sp, #176]
    5ec0:	b94087e3 	ldr	w3, [sp, #132]
    5ec4:	8b23c083 	add	x3, x4, w3, sxtw
    5ec8:	f90047e3 	str	x3, [sp, #136]
    5ecc:	17ffff69 	b	5c70 <_vfprintf_r+0x3630>
    5ed0:	b900a3ff 	str	wzr, [sp, #160]
    5ed4:	b900abff 	str	wzr, [sp, #168]
    5ed8:	17fffe68 	b	5878 <_vfprintf_r+0x3238>
    5edc:	79c022c0 	ldrsh	w0, [x22, #16]
    5ee0:	2a1803f4 	mov	w20, w24
    5ee4:	d2800019 	mov	x25, #0x0                   	// #0
    5ee8:	321a0000 	orr	w0, w0, #0x40
    5eec:	790022c0 	strh	w0, [x22, #16]
    5ef0:	17fffe12 	b	5738 <_vfprintf_r+0x30f8>
    5ef4:	b9416be4 	ldr	w4, [sp, #360]
    5ef8:	17fffbea 	b	4ea0 <_vfprintf_r+0x2860>
    5efc:	00000000 	udf	#0

0000000000005f00 <vfprintf>:
    5f00:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    5f04:	90000063 	adrp	x3, 11000 <categories+0x50>
    5f08:	aa0003e5 	mov	x5, x0
    5f0c:	910003fd 	mov	x29, sp
    5f10:	ad407c5e 	ldp	q30, q31, [x2]
    5f14:	aa0103e2 	mov	x2, x1
    5f18:	f9427060 	ldr	x0, [x3, #1248]
    5f1c:	910043e3 	add	x3, sp, #0x10
    5f20:	3d8007fe 	str	q30, [sp, #16]
    5f24:	aa0503e1 	mov	x1, x5
    5f28:	3d80047f 	str	q31, [x3, #16]
    5f2c:	97fff1c5 	bl	2640 <_vfprintf_r>
    5f30:	a8c37bfd 	ldp	x29, x30, [sp], #48
    5f34:	d65f03c0 	ret
	...

0000000000005f40 <__sbprintf>:
    5f40:	d11443ff 	sub	sp, sp, #0x510
    5f44:	a9007bfd 	stp	x29, x30, [sp]
    5f48:	910003fd 	mov	x29, sp
    5f4c:	a90153f3 	stp	x19, x20, [sp, #16]
    5f50:	aa0103f3 	mov	x19, x1
    5f54:	aa0303f4 	mov	x20, x3
    5f58:	a9025bf5 	stp	x21, x22, [sp, #32]
    5f5c:	910443e3 	add	x3, sp, #0x110
    5f60:	aa0203f6 	mov	x22, x2
    5f64:	79402021 	ldrh	w1, [x1, #16]
    5f68:	52808002 	mov	w2, #0x400                 	// #1024
    5f6c:	f9401a66 	ldr	x6, [x19, #48]
    5f70:	121e7821 	and	w1, w1, #0xfffffffd
    5f74:	f9402265 	ldr	x5, [x19, #64]
    5f78:	aa0003f5 	mov	x21, x0
    5f7c:	79402667 	ldrh	w7, [x19, #18]
    5f80:	9103e3e0 	add	x0, sp, #0xf8
    5f84:	b940b264 	ldr	w4, [x19, #176]
    5f88:	f9002fe3 	str	x3, [sp, #88]
    5f8c:	b90067e2 	str	w2, [sp, #100]
    5f90:	7900d3e1 	strh	w1, [sp, #104]
    5f94:	7900d7e7 	strh	w7, [sp, #106]
    5f98:	f9003be3 	str	x3, [sp, #112]
    5f9c:	b9007be2 	str	w2, [sp, #120]
    5fa0:	b90083ff 	str	wzr, [sp, #128]
    5fa4:	f90047e6 	str	x6, [sp, #136]
    5fa8:	f9004fe5 	str	x5, [sp, #152]
    5fac:	b9010be4 	str	w4, [sp, #264]
    5fb0:	97fff0b4 	bl	2280 <__retarget_lock_init_recursive>
    5fb4:	ad407e9e 	ldp	q30, q31, [x20]
    5fb8:	9100c3e3 	add	x3, sp, #0x30
    5fbc:	aa1603e2 	mov	x2, x22
    5fc0:	910163e1 	add	x1, sp, #0x58
    5fc4:	aa1503e0 	mov	x0, x21
    5fc8:	3d800ffe 	str	q30, [sp, #48]
    5fcc:	3d80047f 	str	q31, [x3, #16]
    5fd0:	97fff19c 	bl	2640 <_vfprintf_r>
    5fd4:	2a0003f4 	mov	w20, w0
    5fd8:	37f800c0 	tbnz	w0, #31, 5ff0 <__sbprintf+0xb0>
    5fdc:	910163e1 	add	x1, sp, #0x58
    5fe0:	aa1503e0 	mov	x0, x21
    5fe4:	940000af 	bl	62a0 <_fflush_r>
    5fe8:	7100001f 	cmp	w0, #0x0
    5fec:	5a9f0294 	csinv	w20, w20, wzr, eq	// eq = none
    5ff0:	7940d3e0 	ldrh	w0, [sp, #104]
    5ff4:	36300080 	tbz	w0, #6, 6004 <__sbprintf+0xc4>
    5ff8:	79402260 	ldrh	w0, [x19, #16]
    5ffc:	321a0000 	orr	w0, w0, #0x40
    6000:	79002260 	strh	w0, [x19, #16]
    6004:	f9407fe0 	ldr	x0, [sp, #248]
    6008:	97fff0ae 	bl	22c0 <__retarget_lock_close_recursive>
    600c:	a9407bfd 	ldp	x29, x30, [sp]
    6010:	2a1403e0 	mov	w0, w20
    6014:	a94153f3 	ldp	x19, x20, [sp, #16]
    6018:	a9425bf5 	ldp	x21, x22, [sp, #32]
    601c:	911443ff 	add	sp, sp, #0x510
    6020:	d65f03c0 	ret
	...

0000000000006040 <__sprint_r>:
    6040:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    6044:	910003fd 	mov	x29, sp
    6048:	f9400843 	ldr	x3, [x2, #16]
    604c:	f9000bf3 	str	x19, [sp, #16]
    6050:	aa0203f3 	mov	x19, x2
    6054:	b50000c3 	cbnz	x3, 606c <__sprint_r+0x2c>
    6058:	52800000 	mov	w0, #0x0                   	// #0
    605c:	b9000a7f 	str	wzr, [x19, #8]
    6060:	f9400bf3 	ldr	x19, [sp, #16]
    6064:	a8c27bfd 	ldp	x29, x30, [sp], #32
    6068:	d65f03c0 	ret
    606c:	9400022d 	bl	6920 <__sfvwrite_r>
    6070:	b9000a7f 	str	wzr, [x19, #8]
    6074:	f9000a7f 	str	xzr, [x19, #16]
    6078:	f9400bf3 	ldr	x19, [sp, #16]
    607c:	a8c27bfd 	ldp	x29, x30, [sp], #32
    6080:	d65f03c0 	ret
	...

00000000000060a0 <__sflush_r>:
    60a0:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    60a4:	910003fd 	mov	x29, sp
    60a8:	a90153f3 	stp	x19, x20, [sp, #16]
    60ac:	aa0103f3 	mov	x19, x1
    60b0:	a9025bf5 	stp	x21, x22, [sp, #32]
    60b4:	aa0003f6 	mov	x22, x0
    60b8:	79c02021 	ldrsh	w1, [x1, #16]
    60bc:	37180801 	tbnz	w1, #3, 61bc <__sflush_r+0x11c>
    60c0:	b9400a62 	ldr	w2, [x19, #8]
    60c4:	32150020 	orr	w0, w1, #0x800
    60c8:	79002260 	strh	w0, [x19, #16]
    60cc:	7100005f 	cmp	w2, #0x0
    60d0:	54000bad 	b.le	6244 <__sflush_r+0x1a4>
    60d4:	f9402664 	ldr	x4, [x19, #72]
    60d8:	b4000684 	cbz	x4, 61a8 <__sflush_r+0x108>
    60dc:	b94002d4 	ldr	w20, [x22]
    60e0:	b90002df 	str	wzr, [x22]
    60e4:	37600b81 	tbnz	w1, #12, 6254 <__sflush_r+0x1b4>
    60e8:	f9401a61 	ldr	x1, [x19, #48]
    60ec:	d2800002 	mov	x2, #0x0                   	// #0
    60f0:	aa1603e0 	mov	x0, x22
    60f4:	52800023 	mov	w3, #0x1                   	// #1
    60f8:	d63f0080 	blr	x4
    60fc:	aa0003e2 	mov	x2, x0
    6100:	b100041f 	cmn	x0, #0x1
    6104:	54000bc0 	b.eq	627c <__sflush_r+0x1dc>  // b.none
    6108:	f9402664 	ldr	x4, [x19, #72]
    610c:	79c02260 	ldrsh	w0, [x19, #16]
    6110:	361000e0 	tbz	w0, #2, 612c <__sflush_r+0x8c>
    6114:	f9402e60 	ldr	x0, [x19, #88]
    6118:	b9800a61 	ldrsw	x1, [x19, #8]
    611c:	cb010042 	sub	x2, x2, x1
    6120:	b4000060 	cbz	x0, 612c <__sflush_r+0x8c>
    6124:	b9807260 	ldrsw	x0, [x19, #112]
    6128:	cb000042 	sub	x2, x2, x0
    612c:	f9401a61 	ldr	x1, [x19, #48]
    6130:	aa1603e0 	mov	x0, x22
    6134:	52800003 	mov	w3, #0x0                   	// #0
    6138:	d63f0080 	blr	x4
    613c:	79c02261 	ldrsh	w1, [x19, #16]
    6140:	b100041f 	cmn	x0, #0x1
    6144:	540008c1 	b.ne	625c <__sflush_r+0x1bc>  // b.any
    6148:	b94002c3 	ldr	w3, [x22]
    614c:	7100747f 	cmp	w3, #0x1d
    6150:	540006c8 	b.hi	6228 <__sflush_r+0x188>  // b.pmore
    6154:	d2800022 	mov	x2, #0x1                   	// #1
    6158:	f2a40802 	movk	x2, #0x2040, lsl #16
    615c:	9ac32442 	lsr	x2, x2, x3
    6160:	36000642 	tbz	w2, #0, 6228 <__sflush_r+0x188>
    6164:	f9400e63 	ldr	x3, [x19, #24]
    6168:	12147822 	and	w2, w1, #0xfffff7ff
    616c:	f9000263 	str	x3, [x19]
    6170:	b9000a7f 	str	wzr, [x19, #8]
    6174:	79002262 	strh	w2, [x19, #16]
    6178:	36600061 	tbz	w1, #12, 6184 <__sflush_r+0xe4>
    617c:	b94002c1 	ldr	w1, [x22]
    6180:	340007a1 	cbz	w1, 6274 <__sflush_r+0x1d4>
    6184:	f9402e61 	ldr	x1, [x19, #88]
    6188:	b90002d4 	str	w20, [x22]
    618c:	b40000e1 	cbz	x1, 61a8 <__sflush_r+0x108>
    6190:	9101d260 	add	x0, x19, #0x74
    6194:	eb00003f 	cmp	x1, x0
    6198:	54000060 	b.eq	61a4 <__sflush_r+0x104>  // b.none
    619c:	aa1603e0 	mov	x0, x22
    61a0:	94000f60 	bl	9f20 <_free_r>
    61a4:	f9002e7f 	str	xzr, [x19, #88]
    61a8:	a94153f3 	ldp	x19, x20, [sp, #16]
    61ac:	52800000 	mov	w0, #0x0                   	// #0
    61b0:	a9425bf5 	ldp	x21, x22, [sp, #32]
    61b4:	a8c37bfd 	ldp	x29, x30, [sp], #48
    61b8:	d65f03c0 	ret
    61bc:	f9400e75 	ldr	x21, [x19, #24]
    61c0:	b4ffff55 	cbz	x21, 61a8 <__sflush_r+0x108>
    61c4:	f9400262 	ldr	x2, [x19]
    61c8:	f9000275 	str	x21, [x19]
    61cc:	52800000 	mov	w0, #0x0                   	// #0
    61d0:	cb150042 	sub	x2, x2, x21
    61d4:	2a0203f4 	mov	w20, w2
    61d8:	f240043f 	tst	x1, #0x3
    61dc:	54000041 	b.ne	61e4 <__sflush_r+0x144>  // b.any
    61e0:	b9402260 	ldr	w0, [x19, #32]
    61e4:	b9000e60 	str	w0, [x19, #12]
    61e8:	7100005f 	cmp	w2, #0x0
    61ec:	540000ac 	b.gt	6200 <__sflush_r+0x160>
    61f0:	17ffffee 	b	61a8 <__sflush_r+0x108>
    61f4:	8b20c2b5 	add	x21, x21, w0, sxtw
    61f8:	7100029f 	cmp	w20, #0x0
    61fc:	54fffd6d 	b.le	61a8 <__sflush_r+0x108>
    6200:	f9401a61 	ldr	x1, [x19, #48]
    6204:	2a1403e3 	mov	w3, w20
    6208:	f9402264 	ldr	x4, [x19, #64]
    620c:	aa1503e2 	mov	x2, x21
    6210:	aa1603e0 	mov	x0, x22
    6214:	d63f0080 	blr	x4
    6218:	4b000294 	sub	w20, w20, w0
    621c:	7100001f 	cmp	w0, #0x0
    6220:	54fffeac 	b.gt	61f4 <__sflush_r+0x154>
    6224:	79c02261 	ldrsh	w1, [x19, #16]
    6228:	321a0021 	orr	w1, w1, #0x40
    622c:	79002261 	strh	w1, [x19, #16]
    6230:	12800000 	mov	w0, #0xffffffff            	// #-1
    6234:	a94153f3 	ldp	x19, x20, [sp, #16]
    6238:	a9425bf5 	ldp	x21, x22, [sp, #32]
    623c:	a8c37bfd 	ldp	x29, x30, [sp], #48
    6240:	d65f03c0 	ret
    6244:	b9407262 	ldr	w2, [x19, #112]
    6248:	7100005f 	cmp	w2, #0x0
    624c:	54fff44c 	b.gt	60d4 <__sflush_r+0x34>
    6250:	17ffffd6 	b	61a8 <__sflush_r+0x108>
    6254:	f9404a62 	ldr	x2, [x19, #144]
    6258:	17ffffae 	b	6110 <__sflush_r+0x70>
    625c:	f9400e63 	ldr	x3, [x19, #24]
    6260:	12147822 	and	w2, w1, #0xfffff7ff
    6264:	f9000263 	str	x3, [x19]
    6268:	b9000a7f 	str	wzr, [x19, #8]
    626c:	79002262 	strh	w2, [x19, #16]
    6270:	3667f8a1 	tbz	w1, #12, 6184 <__sflush_r+0xe4>
    6274:	f9004a60 	str	x0, [x19, #144]
    6278:	17ffffc3 	b	6184 <__sflush_r+0xe4>
    627c:	b94002c0 	ldr	w0, [x22]
    6280:	34fff440 	cbz	w0, 6108 <__sflush_r+0x68>
    6284:	7100741f 	cmp	w0, #0x1d
    6288:	7a561804 	ccmp	w0, #0x16, #0x4, ne	// ne = any
    628c:	54fffcc1 	b.ne	6224 <__sflush_r+0x184>  // b.any
    6290:	b90002d4 	str	w20, [x22]
    6294:	17ffffc5 	b	61a8 <__sflush_r+0x108>
	...

00000000000062a0 <_fflush_r>:
    62a0:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    62a4:	910003fd 	mov	x29, sp
    62a8:	a90153f3 	stp	x19, x20, [sp, #16]
    62ac:	aa0103f3 	mov	x19, x1
    62b0:	aa0003f4 	mov	x20, x0
    62b4:	f90013f5 	str	x21, [sp, #32]
    62b8:	b4000060 	cbz	x0, 62c4 <_fflush_r+0x24>
    62bc:	f9402401 	ldr	x1, [x0, #72]
    62c0:	b4000481 	cbz	x1, 6350 <_fflush_r+0xb0>
    62c4:	79c02260 	ldrsh	w0, [x19, #16]
    62c8:	52800015 	mov	w21, #0x0                   	// #0
    62cc:	34000180 	cbz	w0, 62fc <_fflush_r+0x5c>
    62d0:	b940b261 	ldr	w1, [x19, #176]
    62d4:	37000041 	tbnz	w1, #0, 62dc <_fflush_r+0x3c>
    62d8:	364801c0 	tbz	w0, #9, 6310 <_fflush_r+0x70>
    62dc:	aa1303e1 	mov	x1, x19
    62e0:	aa1403e0 	mov	x0, x20
    62e4:	97ffff6f 	bl	60a0 <__sflush_r>
    62e8:	2a0003f5 	mov	w21, w0
    62ec:	b940b261 	ldr	w1, [x19, #176]
    62f0:	37000061 	tbnz	w1, #0, 62fc <_fflush_r+0x5c>
    62f4:	79402260 	ldrh	w0, [x19, #16]
    62f8:	364801e0 	tbz	w0, #9, 6334 <_fflush_r+0x94>
    62fc:	2a1503e0 	mov	w0, w21
    6300:	f94013f5 	ldr	x21, [sp, #32]
    6304:	a94153f3 	ldp	x19, x20, [sp, #16]
    6308:	a8c37bfd 	ldp	x29, x30, [sp], #48
    630c:	d65f03c0 	ret
    6310:	f9405260 	ldr	x0, [x19, #160]
    6314:	97ffeffb 	bl	2300 <__retarget_lock_acquire_recursive>
    6318:	aa1303e1 	mov	x1, x19
    631c:	aa1403e0 	mov	x0, x20
    6320:	97ffff60 	bl	60a0 <__sflush_r>
    6324:	2a0003f5 	mov	w21, w0
    6328:	b940b261 	ldr	w1, [x19, #176]
    632c:	3707fe81 	tbnz	w1, #0, 62fc <_fflush_r+0x5c>
    6330:	17fffff1 	b	62f4 <_fflush_r+0x54>
    6334:	f9405260 	ldr	x0, [x19, #160]
    6338:	97fff012 	bl	2380 <__retarget_lock_release_recursive>
    633c:	2a1503e0 	mov	w0, w21
    6340:	f94013f5 	ldr	x21, [sp, #32]
    6344:	a94153f3 	ldp	x19, x20, [sp, #16]
    6348:	a8c37bfd 	ldp	x29, x30, [sp], #48
    634c:	d65f03c0 	ret
    6350:	94000124 	bl	67e0 <__sinit>
    6354:	17ffffdc 	b	62c4 <_fflush_r+0x24>
	...

0000000000006360 <fflush>:
    6360:	b40004e0 	cbz	x0, 63fc <fflush+0x9c>
    6364:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    6368:	910003fd 	mov	x29, sp
    636c:	a90153f3 	stp	x19, x20, [sp, #16]
    6370:	aa0003f3 	mov	x19, x0
    6374:	f0000040 	adrp	x0, 11000 <categories+0x50>
    6378:	f90013f5 	str	x21, [sp, #32]
    637c:	f9427015 	ldr	x21, [x0, #1248]
    6380:	b4000075 	cbz	x21, 638c <fflush+0x2c>
    6384:	f94026a0 	ldr	x0, [x21, #72]
    6388:	b4000280 	cbz	x0, 63d8 <fflush+0x78>
    638c:	79c02260 	ldrsh	w0, [x19, #16]
    6390:	52800014 	mov	w20, #0x0                   	// #0
    6394:	34000180 	cbz	w0, 63c4 <fflush+0x64>
    6398:	b940b261 	ldr	w1, [x19, #176]
    639c:	37000041 	tbnz	w1, #0, 63a4 <fflush+0x44>
    63a0:	36480220 	tbz	w0, #9, 63e4 <fflush+0x84>
    63a4:	aa1303e1 	mov	x1, x19
    63a8:	aa1503e0 	mov	x0, x21
    63ac:	97ffff3d 	bl	60a0 <__sflush_r>
    63b0:	2a0003f4 	mov	w20, w0
    63b4:	b940b261 	ldr	w1, [x19, #176]
    63b8:	37000061 	tbnz	w1, #0, 63c4 <fflush+0x64>
    63bc:	79402260 	ldrh	w0, [x19, #16]
    63c0:	36480180 	tbz	w0, #9, 63f0 <fflush+0x90>
    63c4:	f94013f5 	ldr	x21, [sp, #32]
    63c8:	2a1403e0 	mov	w0, w20
    63cc:	a94153f3 	ldp	x19, x20, [sp, #16]
    63d0:	a8c37bfd 	ldp	x29, x30, [sp], #48
    63d4:	d65f03c0 	ret
    63d8:	aa1503e0 	mov	x0, x21
    63dc:	94000101 	bl	67e0 <__sinit>
    63e0:	17ffffeb 	b	638c <fflush+0x2c>
    63e4:	f9405260 	ldr	x0, [x19, #160]
    63e8:	97ffefc6 	bl	2300 <__retarget_lock_acquire_recursive>
    63ec:	17ffffee 	b	63a4 <fflush+0x44>
    63f0:	f9405260 	ldr	x0, [x19, #160]
    63f4:	97ffefe3 	bl	2380 <__retarget_lock_release_recursive>
    63f8:	17fffff3 	b	63c4 <fflush+0x64>
    63fc:	f0000042 	adrp	x2, 11000 <categories+0x50>
    6400:	90000001 	adrp	x1, 6000 <__sbprintf+0xc0>
    6404:	f0000040 	adrp	x0, 11000 <categories+0x50>
    6408:	911c8042 	add	x2, x2, #0x720
    640c:	910a8021 	add	x1, x1, #0x2a0
    6410:	9113a000 	add	x0, x0, #0x4e8
    6414:	1400026b 	b	6dc0 <_fwalk_sglue>
	...

0000000000006420 <stdio_exit_handler>:
    6420:	f0000042 	adrp	x2, 11000 <categories+0x50>
    6424:	f0000021 	adrp	x1, d000 <__eucjp_wctomb+0xa0>
    6428:	911c8042 	add	x2, x2, #0x720
    642c:	910a8021 	add	x1, x1, #0x2a0
    6430:	f0000040 	adrp	x0, 11000 <categories+0x50>
    6434:	9113a000 	add	x0, x0, #0x4e8
    6438:	14000262 	b	6dc0 <_fwalk_sglue>
    643c:	00000000 	udf	#0

0000000000006440 <cleanup_stdio>:
    6440:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    6444:	d0001fc2 	adrp	x2, 400000 <__lock___arc4random_mutex>
    6448:	91010042 	add	x2, x2, #0x40
    644c:	910003fd 	mov	x29, sp
    6450:	f9400401 	ldr	x1, [x0, #8]
    6454:	f9000bf3 	str	x19, [sp, #16]
    6458:	aa0003f3 	mov	x19, x0
    645c:	eb02003f 	cmp	x1, x2
    6460:	54000040 	b.eq	6468 <cleanup_stdio+0x28>  // b.none
    6464:	94001b8f 	bl	d2a0 <_fclose_r>
    6468:	f9400a61 	ldr	x1, [x19, #16]
    646c:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    6470:	9103e000 	add	x0, x0, #0xf8
    6474:	eb00003f 	cmp	x1, x0
    6478:	54000060 	b.eq	6484 <cleanup_stdio+0x44>  // b.none
    647c:	aa1303e0 	mov	x0, x19
    6480:	94001b88 	bl	d2a0 <_fclose_r>
    6484:	f9400e61 	ldr	x1, [x19, #24]
    6488:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    648c:	9106c000 	add	x0, x0, #0x1b0
    6490:	eb00003f 	cmp	x1, x0
    6494:	540000a0 	b.eq	64a8 <cleanup_stdio+0x68>  // b.none
    6498:	aa1303e0 	mov	x0, x19
    649c:	f9400bf3 	ldr	x19, [sp, #16]
    64a0:	a8c27bfd 	ldp	x29, x30, [sp], #32
    64a4:	14001b7f 	b	d2a0 <_fclose_r>
    64a8:	f9400bf3 	ldr	x19, [sp, #16]
    64ac:	a8c27bfd 	ldp	x29, x30, [sp], #32
    64b0:	d65f03c0 	ret
	...

00000000000064c0 <__fp_lock>:
    64c0:	b940b020 	ldr	w0, [x1, #176]
    64c4:	37000060 	tbnz	w0, #0, 64d0 <__fp_lock+0x10>
    64c8:	79402020 	ldrh	w0, [x1, #16]
    64cc:	36480060 	tbz	w0, #9, 64d8 <__fp_lock+0x18>
    64d0:	52800000 	mov	w0, #0x0                   	// #0
    64d4:	d65f03c0 	ret
    64d8:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    64dc:	910003fd 	mov	x29, sp
    64e0:	f9405020 	ldr	x0, [x1, #160]
    64e4:	97ffef87 	bl	2300 <__retarget_lock_acquire_recursive>
    64e8:	52800000 	mov	w0, #0x0                   	// #0
    64ec:	a8c17bfd 	ldp	x29, x30, [sp], #16
    64f0:	d65f03c0 	ret
	...

0000000000006500 <__fp_unlock>:
    6500:	b940b020 	ldr	w0, [x1, #176]
    6504:	37000060 	tbnz	w0, #0, 6510 <__fp_unlock+0x10>
    6508:	79402020 	ldrh	w0, [x1, #16]
    650c:	36480060 	tbz	w0, #9, 6518 <__fp_unlock+0x18>
    6510:	52800000 	mov	w0, #0x0                   	// #0
    6514:	d65f03c0 	ret
    6518:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    651c:	910003fd 	mov	x29, sp
    6520:	f9405020 	ldr	x0, [x1, #160]
    6524:	97ffef97 	bl	2380 <__retarget_lock_release_recursive>
    6528:	52800000 	mov	w0, #0x0                   	// #0
    652c:	a8c17bfd 	ldp	x29, x30, [sp], #16
    6530:	d65f03c0 	ret
	...

0000000000006540 <global_stdio_init.part.0>:
    6540:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    6544:	52800083 	mov	w3, #0x4                   	// #4
    6548:	d0001fc2 	adrp	x2, 400000 <__lock___arc4random_mutex>
    654c:	910003fd 	mov	x29, sp
    6550:	90000001 	adrp	x1, 6000 <__sbprintf+0xc0>
    6554:	a90153f3 	stp	x19, x20, [sp, #16]
    6558:	d0001fd3 	adrp	x19, 400000 <__lock___arc4random_mutex>
    655c:	91010273 	add	x19, x19, #0x40
    6560:	a9025bf5 	stp	x21, x22, [sp, #32]
    6564:	91108021 	add	x1, x1, #0x420
    6568:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    656c:	f9001bf7 	str	x23, [sp, #48]
    6570:	9103a000 	add	x0, x0, #0xe8
    6574:	a9007e7f 	stp	xzr, xzr, [x19]
    6578:	90000015 	adrp	x21, 6000 <__sbprintf+0xc0>
    657c:	90000016 	adrp	x22, 6000 <__sbprintf+0xc0>
    6580:	913b82b5 	add	x21, x21, #0xee0
    6584:	913d82d6 	add	x22, x22, #0xf60
    6588:	f9013441 	str	x1, [x2, #616]
    658c:	90000017 	adrp	x23, 6000 <__sbprintf+0xc0>
    6590:	d2800102 	mov	x2, #0x8                   	// #8
    6594:	913982f7 	add	x23, x23, #0xe60
    6598:	52800001 	mov	w1, #0x0                   	// #0
    659c:	b9001263 	str	w3, [x19, #16]
    65a0:	f9000e7f 	str	xzr, [x19, #24]
    65a4:	90000014 	adrp	x20, 6000 <__sbprintf+0xc0>
    65a8:	b900227f 	str	wzr, [x19, #32]
    65ac:	913f0294 	add	x20, x20, #0xfc0
    65b0:	b9002a7f 	str	wzr, [x19, #40]
    65b4:	b900b27f 	str	wzr, [x19, #176]
    65b8:	97ffef82 	bl	23c0 <memset>
    65bc:	a9035e73 	stp	x19, x23, [x19, #48]
    65c0:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    65c4:	91038000 	add	x0, x0, #0xe0
    65c8:	a9045a75 	stp	x21, x22, [x19, #64]
    65cc:	f9002a74 	str	x20, [x19, #80]
    65d0:	97ffef2c 	bl	2280 <__retarget_lock_init_recursive>
    65d4:	52800123 	mov	w3, #0x9                   	// #9
    65d8:	a90bfe7f 	stp	xzr, xzr, [x19, #184]
    65dc:	72a00023 	movk	w3, #0x1, lsl #16
    65e0:	d2800102 	mov	x2, #0x8                   	// #8
    65e4:	52800001 	mov	w1, #0x0                   	// #0
    65e8:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    65ec:	91068000 	add	x0, x0, #0x1a0
    65f0:	b900ca63 	str	w3, [x19, #200]
    65f4:	f9006a7f 	str	xzr, [x19, #208]
    65f8:	b900da7f 	str	wzr, [x19, #216]
    65fc:	b900e27f 	str	wzr, [x19, #224]
    6600:	b9016a7f 	str	wzr, [x19, #360]
    6604:	97ffef6f 	bl	23c0 <memset>
    6608:	d0001fc1 	adrp	x1, 400000 <__lock___arc4random_mutex>
    660c:	9103e021 	add	x1, x1, #0xf8
    6610:	a90ede61 	stp	x1, x23, [x19, #232]
    6614:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    6618:	91066000 	add	x0, x0, #0x198
    661c:	a90fda75 	stp	x21, x22, [x19, #248]
    6620:	f9008674 	str	x20, [x19, #264]
    6624:	97ffef17 	bl	2280 <__retarget_lock_init_recursive>
    6628:	52800243 	mov	w3, #0x12                  	// #18
    662c:	a9177e7f 	stp	xzr, xzr, [x19, #368]
    6630:	72a00043 	movk	w3, #0x2, lsl #16
    6634:	d2800102 	mov	x2, #0x8                   	// #8
    6638:	52800001 	mov	w1, #0x0                   	// #0
    663c:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    6640:	91096000 	add	x0, x0, #0x258
    6644:	b9018263 	str	w3, [x19, #384]
    6648:	f900c67f 	str	xzr, [x19, #392]
    664c:	b901927f 	str	wzr, [x19, #400]
    6650:	b9019a7f 	str	wzr, [x19, #408]
    6654:	b902227f 	str	wzr, [x19, #544]
    6658:	97ffef5a 	bl	23c0 <memset>
    665c:	d0001fc1 	adrp	x1, 400000 <__lock___arc4random_mutex>
    6660:	9106c021 	add	x1, x1, #0x1b0
    6664:	a91a5e61 	stp	x1, x23, [x19, #416]
    6668:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    666c:	91094000 	add	x0, x0, #0x250
    6670:	a91b5a75 	stp	x21, x22, [x19, #432]
    6674:	f9401bf7 	ldr	x23, [sp, #48]
    6678:	f900e274 	str	x20, [x19, #448]
    667c:	a94153f3 	ldp	x19, x20, [sp, #16]
    6680:	a9425bf5 	ldp	x21, x22, [sp, #32]
    6684:	a8c47bfd 	ldp	x29, x30, [sp], #64
    6688:	17ffeefe 	b	2280 <__retarget_lock_init_recursive>
	...

00000000000066a0 <__sfp>:
    66a0:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    66a4:	910003fd 	mov	x29, sp
    66a8:	a9025bf5 	stp	x21, x22, [sp, #32]
    66ac:	d0001fd5 	adrp	x21, 400000 <__lock___arc4random_mutex>
    66b0:	9100e2b5 	add	x21, x21, #0x38
    66b4:	aa0003f6 	mov	x22, x0
    66b8:	aa1503e0 	mov	x0, x21
    66bc:	a90153f3 	stp	x19, x20, [sp, #16]
    66c0:	f9001bf7 	str	x23, [sp, #48]
    66c4:	97ffef0f 	bl	2300 <__retarget_lock_acquire_recursive>
    66c8:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    66cc:	f9413400 	ldr	x0, [x0, #616]
    66d0:	b4000780 	cbz	x0, 67c0 <__sfp+0x120>
    66d4:	f0000054 	adrp	x20, 11000 <categories+0x50>
    66d8:	911c8294 	add	x20, x20, #0x720
    66dc:	52801717 	mov	w23, #0xb8                  	// #184
    66e0:	b9400a82 	ldr	w2, [x20, #8]
    66e4:	f9400a93 	ldr	x19, [x20, #16]
    66e8:	7100005f 	cmp	w2, #0x0
    66ec:	5400042d 	b.le	6770 <__sfp+0xd0>
    66f0:	9bb74c42 	umaddl	x2, w2, w23, x19
    66f4:	14000004 	b	6704 <__sfp+0x64>
    66f8:	9102e273 	add	x19, x19, #0xb8
    66fc:	eb13005f 	cmp	x2, x19
    6700:	54000380 	b.eq	6770 <__sfp+0xd0>  // b.none
    6704:	79c02261 	ldrsh	w1, [x19, #16]
    6708:	35ffff81 	cbnz	w1, 66f8 <__sfp+0x58>
    670c:	129fffc0 	mov	w0, #0xffff0001            	// #-65535
    6710:	b9001260 	str	w0, [x19, #16]
    6714:	b900b27f 	str	wzr, [x19, #176]
    6718:	91028260 	add	x0, x19, #0xa0
    671c:	97ffeed9 	bl	2280 <__retarget_lock_init_recursive>
    6720:	aa1503e0 	mov	x0, x21
    6724:	97ffef17 	bl	2380 <__retarget_lock_release_recursive>
    6728:	a9007e7f 	stp	xzr, xzr, [x19]
    672c:	9102a260 	add	x0, x19, #0xa8
    6730:	d2800102 	mov	x2, #0x8                   	// #8
    6734:	f9000e7f 	str	xzr, [x19, #24]
    6738:	52800001 	mov	w1, #0x0                   	// #0
    673c:	b900227f 	str	wzr, [x19, #32]
    6740:	b9002a7f 	str	wzr, [x19, #40]
    6744:	97ffef1f 	bl	23c0 <memset>
    6748:	f9002e7f 	str	xzr, [x19, #88]
    674c:	b900627f 	str	wzr, [x19, #96]
    6750:	f9003e7f 	str	xzr, [x19, #120]
    6754:	b900827f 	str	wzr, [x19, #128]
    6758:	f9401bf7 	ldr	x23, [sp, #48]
    675c:	aa1303e0 	mov	x0, x19
    6760:	a94153f3 	ldp	x19, x20, [sp, #16]
    6764:	a9425bf5 	ldp	x21, x22, [sp, #32]
    6768:	a8c47bfd 	ldp	x29, x30, [sp], #64
    676c:	d65f03c0 	ret
    6770:	f9400293 	ldr	x19, [x20]
    6774:	b4000073 	cbz	x19, 6780 <__sfp+0xe0>
    6778:	aa1303f4 	mov	x20, x19
    677c:	17ffffd9 	b	66e0 <__sfp+0x40>
    6780:	aa1603e0 	mov	x0, x22
    6784:	d2805f01 	mov	x1, #0x2f8                 	// #760
    6788:	94000ee6 	bl	a320 <_malloc_r>
    678c:	aa0003f3 	mov	x19, x0
    6790:	b40001c0 	cbz	x0, 67c8 <__sfp+0x128>
    6794:	91006000 	add	x0, x0, #0x18
    6798:	52800081 	mov	w1, #0x4                   	// #4
    679c:	f900027f 	str	xzr, [x19]
    67a0:	d2805c02 	mov	x2, #0x2e0                 	// #736
    67a4:	b9000a61 	str	w1, [x19, #8]
    67a8:	52800001 	mov	w1, #0x0                   	// #0
    67ac:	f9000a60 	str	x0, [x19, #16]
    67b0:	97ffef04 	bl	23c0 <memset>
    67b4:	f9000293 	str	x19, [x20]
    67b8:	aa1303f4 	mov	x20, x19
    67bc:	17ffffc9 	b	66e0 <__sfp+0x40>
    67c0:	97ffff60 	bl	6540 <global_stdio_init.part.0>
    67c4:	17ffffc4 	b	66d4 <__sfp+0x34>
    67c8:	f900029f 	str	xzr, [x20]
    67cc:	aa1503e0 	mov	x0, x21
    67d0:	97ffeeec 	bl	2380 <__retarget_lock_release_recursive>
    67d4:	52800180 	mov	w0, #0xc                   	// #12
    67d8:	b90002c0 	str	w0, [x22]
    67dc:	17ffffdf 	b	6758 <__sfp+0xb8>

00000000000067e0 <__sinit>:
    67e0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    67e4:	910003fd 	mov	x29, sp
    67e8:	a90153f3 	stp	x19, x20, [sp, #16]
    67ec:	aa0003f4 	mov	x20, x0
    67f0:	d0001fd3 	adrp	x19, 400000 <__lock___arc4random_mutex>
    67f4:	9100e273 	add	x19, x19, #0x38
    67f8:	aa1303e0 	mov	x0, x19
    67fc:	97ffeec1 	bl	2300 <__retarget_lock_acquire_recursive>
    6800:	f9402680 	ldr	x0, [x20, #72]
    6804:	b50000e0 	cbnz	x0, 6820 <__sinit+0x40>
    6808:	d0001fc1 	adrp	x1, 400000 <__lock___arc4random_mutex>
    680c:	90000000 	adrp	x0, 6000 <__sbprintf+0xc0>
    6810:	91110000 	add	x0, x0, #0x440
    6814:	f9002680 	str	x0, [x20, #72]
    6818:	f9413420 	ldr	x0, [x1, #616]
    681c:	b40000a0 	cbz	x0, 6830 <__sinit+0x50>
    6820:	aa1303e0 	mov	x0, x19
    6824:	a94153f3 	ldp	x19, x20, [sp, #16]
    6828:	a8c27bfd 	ldp	x29, x30, [sp], #32
    682c:	17ffeed5 	b	2380 <__retarget_lock_release_recursive>
    6830:	97ffff44 	bl	6540 <global_stdio_init.part.0>
    6834:	aa1303e0 	mov	x0, x19
    6838:	a94153f3 	ldp	x19, x20, [sp, #16]
    683c:	a8c27bfd 	ldp	x29, x30, [sp], #32
    6840:	17ffeed0 	b	2380 <__retarget_lock_release_recursive>
	...

0000000000006860 <__sfp_lock_acquire>:
    6860:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    6864:	9100e000 	add	x0, x0, #0x38
    6868:	17ffeea6 	b	2300 <__retarget_lock_acquire_recursive>
	...

0000000000006880 <__sfp_lock_release>:
    6880:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    6884:	9100e000 	add	x0, x0, #0x38
    6888:	17ffeebe 	b	2380 <__retarget_lock_release_recursive>
	...

00000000000068a0 <__fp_lock_all>:
    68a0:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    68a4:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    68a8:	9100e000 	add	x0, x0, #0x38
    68ac:	910003fd 	mov	x29, sp
    68b0:	97ffee94 	bl	2300 <__retarget_lock_acquire_recursive>
    68b4:	a8c17bfd 	ldp	x29, x30, [sp], #16
    68b8:	f0000042 	adrp	x2, 11000 <categories+0x50>
    68bc:	90000001 	adrp	x1, 6000 <__sbprintf+0xc0>
    68c0:	911c8042 	add	x2, x2, #0x720
    68c4:	91130021 	add	x1, x1, #0x4c0
    68c8:	d2800000 	mov	x0, #0x0                   	// #0
    68cc:	1400013d 	b	6dc0 <_fwalk_sglue>
	...

00000000000068e0 <__fp_unlock_all>:
    68e0:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    68e4:	f0000042 	adrp	x2, 11000 <categories+0x50>
    68e8:	90000001 	adrp	x1, 6000 <__sbprintf+0xc0>
    68ec:	910003fd 	mov	x29, sp
    68f0:	911c8042 	add	x2, x2, #0x720
    68f4:	91140021 	add	x1, x1, #0x500
    68f8:	d2800000 	mov	x0, #0x0                   	// #0
    68fc:	94000131 	bl	6dc0 <_fwalk_sglue>
    6900:	a8c17bfd 	ldp	x29, x30, [sp], #16
    6904:	d0001fc0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    6908:	9100e000 	add	x0, x0, #0x38
    690c:	17ffee9d 	b	2380 <__retarget_lock_release_recursive>
	...

0000000000006920 <__sfvwrite_r>:
    6920:	a9b97bfd 	stp	x29, x30, [sp, #-112]!
    6924:	910003fd 	mov	x29, sp
    6928:	a90363f7 	stp	x23, x24, [sp, #48]
    692c:	aa0003f7 	mov	x23, x0
    6930:	f9400840 	ldr	x0, [x2, #16]
    6934:	b4000460 	cbz	x0, 69c0 <__sfvwrite_r+0xa0>
    6938:	a90153f3 	stp	x19, x20, [sp, #16]
    693c:	aa0203f8 	mov	x24, x2
    6940:	aa0103f3 	mov	x19, x1
    6944:	79c02023 	ldrsh	w3, [x1, #16]
    6948:	36180443 	tbz	w3, #3, 69d0 <__sfvwrite_r+0xb0>
    694c:	f9400c20 	ldr	x0, [x1, #24]
    6950:	b4000400 	cbz	x0, 69d0 <__sfvwrite_r+0xb0>
    6954:	a9025bf5 	stp	x21, x22, [sp, #32]
    6958:	a9046bf9 	stp	x25, x26, [sp, #64]
    695c:	f9400314 	ldr	x20, [x24]
    6960:	360804a3 	tbz	w3, #1, 69f4 <__sfvwrite_r+0xd4>
    6964:	d2800016 	mov	x22, #0x0                   	// #0
    6968:	d2800015 	mov	x21, #0x0                   	// #0
    696c:	b27653f9 	mov	x25, #0x7ffffc00            	// #2147482624
    6970:	eb1902bf 	cmp	x21, x25
    6974:	aa1603e2 	mov	x2, x22
    6978:	9a9992a3 	csel	x3, x21, x25, ls	// ls = plast
    697c:	aa1703e0 	mov	x0, x23
    6980:	b4000855 	cbz	x21, 6a88 <__sfvwrite_r+0x168>
    6984:	f9401a61 	ldr	x1, [x19, #48]
    6988:	f9402264 	ldr	x4, [x19, #64]
    698c:	d63f0080 	blr	x4
    6990:	7100001f 	cmp	w0, #0x0
    6994:	5400200d 	b.le	6d94 <__sfvwrite_r+0x474>
    6998:	f9400b01 	ldr	x1, [x24, #16]
    699c:	93407c00 	sxtw	x0, w0
    69a0:	8b0002d6 	add	x22, x22, x0
    69a4:	cb0002b5 	sub	x21, x21, x0
    69a8:	cb000020 	sub	x0, x1, x0
    69ac:	f9000b00 	str	x0, [x24, #16]
    69b0:	b5fffe00 	cbnz	x0, 6970 <__sfvwrite_r+0x50>
    69b4:	a94153f3 	ldp	x19, x20, [sp, #16]
    69b8:	a9425bf5 	ldp	x21, x22, [sp, #32]
    69bc:	a9446bf9 	ldp	x25, x26, [sp, #64]
    69c0:	52800000 	mov	w0, #0x0                   	// #0
    69c4:	a94363f7 	ldp	x23, x24, [sp, #48]
    69c8:	a8c77bfd 	ldp	x29, x30, [sp], #112
    69cc:	d65f03c0 	ret
    69d0:	aa1303e1 	mov	x1, x19
    69d4:	aa1703e0 	mov	x0, x23
    69d8:	94000182 	bl	6fe0 <__swsetup_r>
    69dc:	35001220 	cbnz	w0, 6c20 <__sfvwrite_r+0x300>
    69e0:	a9025bf5 	stp	x21, x22, [sp, #32]
    69e4:	a9046bf9 	stp	x25, x26, [sp, #64]
    69e8:	79c02263 	ldrsh	w3, [x19, #16]
    69ec:	f9400314 	ldr	x20, [x24]
    69f0:	370ffba3 	tbnz	w3, #1, 6964 <__sfvwrite_r+0x44>
    69f4:	a90573fb 	stp	x27, x28, [sp, #80]
    69f8:	370004c3 	tbnz	w3, #0, 6a90 <__sfvwrite_r+0x170>
    69fc:	d280001b 	mov	x27, #0x0                   	// #0
    6a00:	d2800015 	mov	x21, #0x0                   	// #0
    6a04:	b2407bf9 	mov	x25, #0x7fffffff            	// #2147483647
    6a08:	b40003d5 	cbz	x21, 6a80 <__sfvwrite_r+0x160>
    6a0c:	f9400265 	ldr	x5, [x19]
    6a10:	b9400e7c 	ldr	w28, [x19, #12]
    6a14:	aa0503e0 	mov	x0, x5
    6a18:	36480ac3 	tbz	w3, #9, 6b70 <__sfvwrite_r+0x250>
    6a1c:	93407f9a 	sxtw	x26, w28
    6a20:	eb15035f 	cmp	x26, x21
    6a24:	54001049 	b.ls	6c2c <__sfvwrite_r+0x30c>  // b.plast
    6a28:	93407ea1 	sxtw	x1, w21
    6a2c:	aa0103f6 	mov	x22, x1
    6a30:	aa0503e0 	mov	x0, x5
    6a34:	aa0103fa 	mov	x26, x1
    6a38:	2a1503fc 	mov	w28, w21
    6a3c:	aa1b03e1 	mov	x1, x27
    6a40:	aa1a03e2 	mov	x2, x26
    6a44:	9400062f 	bl	8300 <memcpy>
    6a48:	f9400261 	ldr	x1, [x19]
    6a4c:	b9400e60 	ldr	w0, [x19, #12]
    6a50:	8b1a0021 	add	x1, x1, x26
    6a54:	f9000261 	str	x1, [x19]
    6a58:	4b1c0000 	sub	w0, w0, w28
    6a5c:	b9000e60 	str	w0, [x19, #12]
    6a60:	f9400b00 	ldr	x0, [x24, #16]
    6a64:	8b16037b 	add	x27, x27, x22
    6a68:	cb1602b5 	sub	x21, x21, x22
    6a6c:	cb160000 	sub	x0, x0, x22
    6a70:	f9000b00 	str	x0, [x24, #16]
    6a74:	b4000580 	cbz	x0, 6b24 <__sfvwrite_r+0x204>
    6a78:	79c02263 	ldrsh	w3, [x19, #16]
    6a7c:	b5fffc95 	cbnz	x21, 6a0c <__sfvwrite_r+0xec>
    6a80:	a8c1569b 	ldp	x27, x21, [x20], #16
    6a84:	17ffffe1 	b	6a08 <__sfvwrite_r+0xe8>
    6a88:	a8c15696 	ldp	x22, x21, [x20], #16
    6a8c:	17ffffb9 	b	6970 <__sfvwrite_r+0x50>
    6a90:	5280001a 	mov	w26, #0x0                   	// #0
    6a94:	52800000 	mov	w0, #0x0                   	// #0
    6a98:	d280001b 	mov	x27, #0x0                   	// #0
    6a9c:	d2800019 	mov	x25, #0x0                   	// #0
    6aa0:	b40004d9 	cbz	x25, 6b38 <__sfvwrite_r+0x218>
    6aa4:	34000540 	cbz	w0, 6b4c <__sfvwrite_r+0x22c>
    6aa8:	f9400260 	ldr	x0, [x19]
    6aac:	93407f56 	sxtw	x22, w26
    6ab0:	f9400e61 	ldr	x1, [x19, #24]
    6ab4:	eb1902df 	cmp	x22, x25
    6ab8:	b9400e75 	ldr	w21, [x19, #12]
    6abc:	9a9992d6 	csel	x22, x22, x25, ls	// ls = plast
    6ac0:	b9402263 	ldr	w3, [x19, #32]
    6ac4:	eb01001f 	cmp	x0, x1
    6ac8:	0b150075 	add	w21, w3, w21
    6acc:	7a5582c4 	ccmp	w22, w21, #0x4, hi	// hi = pmore
    6ad0:	5400130c 	b.gt	6d30 <__sfvwrite_r+0x410>
    6ad4:	6b16007f 	cmp	w3, w22
    6ad8:	5400114c 	b.gt	6d00 <__sfvwrite_r+0x3e0>
    6adc:	f9401a61 	ldr	x1, [x19, #48]
    6ae0:	aa1b03e2 	mov	x2, x27
    6ae4:	f9402264 	ldr	x4, [x19, #64]
    6ae8:	aa1703e0 	mov	x0, x23
    6aec:	d63f0080 	blr	x4
    6af0:	2a0003f5 	mov	w21, w0
    6af4:	7100001f 	cmp	w0, #0x0
    6af8:	5400088d 	b.le	6c08 <__sfvwrite_r+0x2e8>
    6afc:	6b15035a 	subs	w26, w26, w21
    6b00:	52800020 	mov	w0, #0x1                   	// #1
    6b04:	54000f40 	b.eq	6cec <__sfvwrite_r+0x3cc>  // b.none
    6b08:	f9400b01 	ldr	x1, [x24, #16]
    6b0c:	93407eb5 	sxtw	x21, w21
    6b10:	8b15037b 	add	x27, x27, x21
    6b14:	cb150339 	sub	x25, x25, x21
    6b18:	cb150021 	sub	x1, x1, x21
    6b1c:	f9000b01 	str	x1, [x24, #16]
    6b20:	b5fffc01 	cbnz	x1, 6aa0 <__sfvwrite_r+0x180>
    6b24:	a94153f3 	ldp	x19, x20, [sp, #16]
    6b28:	a9425bf5 	ldp	x21, x22, [sp, #32]
    6b2c:	a9446bf9 	ldp	x25, x26, [sp, #64]
    6b30:	a94573fb 	ldp	x27, x28, [sp, #80]
    6b34:	17ffffa3 	b	69c0 <__sfvwrite_r+0xa0>
    6b38:	f9400699 	ldr	x25, [x20, #8]
    6b3c:	aa1403e0 	mov	x0, x20
    6b40:	91004294 	add	x20, x20, #0x10
    6b44:	b4ffffb9 	cbz	x25, 6b38 <__sfvwrite_r+0x218>
    6b48:	f940001b 	ldr	x27, [x0]
    6b4c:	aa1903e2 	mov	x2, x25
    6b50:	aa1b03e0 	mov	x0, x27
    6b54:	52800141 	mov	w1, #0xa                   	// #10
    6b58:	940005aa 	bl	8200 <memchr>
    6b5c:	9100041a 	add	x26, x0, #0x1
    6b60:	f100001f 	cmp	x0, #0x0
    6b64:	cb1b035a 	sub	x26, x26, x27
    6b68:	1a99175a 	csinc	w26, w26, w25, ne	// ne = any
    6b6c:	17ffffcf 	b	6aa8 <__sfvwrite_r+0x188>
    6b70:	f9400e60 	ldr	x0, [x19, #24]
    6b74:	eb05001f 	cmp	x0, x5
    6b78:	54000223 	b.cc	6bbc <__sfvwrite_r+0x29c>  // b.lo, b.ul, b.last
    6b7c:	b9402266 	ldr	w6, [x19, #32]
    6b80:	eb26c2bf 	cmp	x21, w6, sxtw
    6b84:	540001c3 	b.cc	6bbc <__sfvwrite_r+0x29c>  // b.lo, b.ul, b.last
    6b88:	eb1902bf 	cmp	x21, x25
    6b8c:	aa1b03e2 	mov	x2, x27
    6b90:	9a9992a3 	csel	x3, x21, x25, ls	// ls = plast
    6b94:	aa1703e0 	mov	x0, x23
    6b98:	f9401a61 	ldr	x1, [x19, #48]
    6b9c:	1ac60c63 	sdiv	w3, w3, w6
    6ba0:	f9402265 	ldr	x5, [x19, #64]
    6ba4:	1b067c63 	mul	w3, w3, w6
    6ba8:	d63f00a0 	blr	x5
    6bac:	7100001f 	cmp	w0, #0x0
    6bb0:	540002cd 	b.le	6c08 <__sfvwrite_r+0x2e8>
    6bb4:	93407c16 	sxtw	x22, w0
    6bb8:	17ffffaa 	b	6a60 <__sfvwrite_r+0x140>
    6bbc:	93407f9c 	sxtw	x28, w28
    6bc0:	aa1b03e1 	mov	x1, x27
    6bc4:	eb15039f 	cmp	x28, x21
    6bc8:	aa0503e0 	mov	x0, x5
    6bcc:	9a95939c 	csel	x28, x28, x21, ls	// ls = plast
    6bd0:	93407f96 	sxtw	x22, w28
    6bd4:	aa1603e2 	mov	x2, x22
    6bd8:	940005ca 	bl	8300 <memcpy>
    6bdc:	f9400261 	ldr	x1, [x19]
    6be0:	b9400e60 	ldr	w0, [x19, #12]
    6be4:	8b160021 	add	x1, x1, x22
    6be8:	f9000261 	str	x1, [x19]
    6bec:	4b1c0000 	sub	w0, w0, w28
    6bf0:	b9000e60 	str	w0, [x19, #12]
    6bf4:	35fff360 	cbnz	w0, 6a60 <__sfvwrite_r+0x140>
    6bf8:	aa1303e1 	mov	x1, x19
    6bfc:	aa1703e0 	mov	x0, x23
    6c00:	97fffda8 	bl	62a0 <_fflush_r>
    6c04:	34fff2e0 	cbz	w0, 6a60 <__sfvwrite_r+0x140>
    6c08:	a94573fb 	ldp	x27, x28, [sp, #80]
    6c0c:	79c02260 	ldrsh	w0, [x19, #16]
    6c10:	321a0000 	orr	w0, w0, #0x40
    6c14:	79002260 	strh	w0, [x19, #16]
    6c18:	a9425bf5 	ldp	x21, x22, [sp, #32]
    6c1c:	a9446bf9 	ldp	x25, x26, [sp, #64]
    6c20:	12800000 	mov	w0, #0xffffffff            	// #-1
    6c24:	a94153f3 	ldp	x19, x20, [sp, #16]
    6c28:	17ffff67 	b	69c4 <__sfvwrite_r+0xa4>
    6c2c:	93407eb6 	sxtw	x22, w21
    6c30:	52809001 	mov	w1, #0x480                 	// #1152
    6c34:	6a01007f 	tst	w3, w1
    6c38:	54fff020 	b.eq	6a3c <__sfvwrite_r+0x11c>  // b.none
    6c3c:	b9402266 	ldr	w6, [x19, #32]
    6c40:	f9400e61 	ldr	x1, [x19, #24]
    6c44:	0b0604c6 	add	w6, w6, w6, lsl #1
    6c48:	cb0100b6 	sub	x22, x5, x1
    6c4c:	0b467cc6 	add	w6, w6, w6, lsr #31
    6c50:	93407edc 	sxtw	x28, w22
    6c54:	13017cda 	asr	w26, w6, #1
    6c58:	91000780 	add	x0, x28, #0x1
    6c5c:	8b150000 	add	x0, x0, x21
    6c60:	93407f42 	sxtw	x2, w26
    6c64:	eb00005f 	cmp	x2, x0
    6c68:	54000082 	b.cs	6c78 <__sfvwrite_r+0x358>  // b.hs, b.nlast
    6c6c:	110006c6 	add	w6, w22, #0x1
    6c70:	0b1500da 	add	w26, w6, w21
    6c74:	93407f42 	sxtw	x2, w26
    6c78:	36500743 	tbz	w3, #10, 6d60 <__sfvwrite_r+0x440>
    6c7c:	aa0203e1 	mov	x1, x2
    6c80:	aa1703e0 	mov	x0, x23
    6c84:	94000da7 	bl	a320 <_malloc_r>
    6c88:	b40008a0 	cbz	x0, 6d9c <__sfvwrite_r+0x47c>
    6c8c:	f9400e61 	ldr	x1, [x19, #24]
    6c90:	aa1c03e2 	mov	x2, x28
    6c94:	f90037e0 	str	x0, [sp, #104]
    6c98:	9400059a 	bl	8300 <memcpy>
    6c9c:	79402260 	ldrh	w0, [x19, #16]
    6ca0:	12809001 	mov	w1, #0xfffffb7f            	// #-1153
    6ca4:	f94037e3 	ldr	x3, [sp, #104]
    6ca8:	0a010000 	and	w0, w0, w1
    6cac:	32190000 	orr	w0, w0, #0x80
    6cb0:	79002260 	strh	w0, [x19, #16]
    6cb4:	8b1c0060 	add	x0, x3, x28
    6cb8:	4b160345 	sub	w5, w26, w22
    6cbc:	93407eb6 	sxtw	x22, w21
    6cc0:	f9000260 	str	x0, [x19]
    6cc4:	b9000e65 	str	w5, [x19, #12]
    6cc8:	aa1603e1 	mov	x1, x22
    6ccc:	f9000e63 	str	x3, [x19, #24]
    6cd0:	2a1503fc 	mov	w28, w21
    6cd4:	b900227a 	str	w26, [x19, #32]
    6cd8:	aa0003e5 	mov	x5, x0
    6cdc:	eb1502df 	cmp	x22, x21
    6ce0:	54ffea68 	b.hi	6a2c <__sfvwrite_r+0x10c>  // b.pmore
    6ce4:	aa1603fa 	mov	x26, x22
    6ce8:	17ffff55 	b	6a3c <__sfvwrite_r+0x11c>
    6cec:	aa1303e1 	mov	x1, x19
    6cf0:	aa1703e0 	mov	x0, x23
    6cf4:	97fffd6b 	bl	62a0 <_fflush_r>
    6cf8:	34fff080 	cbz	w0, 6b08 <__sfvwrite_r+0x1e8>
    6cfc:	17ffffc3 	b	6c08 <__sfvwrite_r+0x2e8>
    6d00:	93407edc 	sxtw	x28, w22
    6d04:	aa1b03e1 	mov	x1, x27
    6d08:	aa1c03e2 	mov	x2, x28
    6d0c:	9400057d 	bl	8300 <memcpy>
    6d10:	f9400260 	ldr	x0, [x19]
    6d14:	2a1603f5 	mov	w21, w22
    6d18:	b9400e61 	ldr	w1, [x19, #12]
    6d1c:	8b1c0000 	add	x0, x0, x28
    6d20:	f9000260 	str	x0, [x19]
    6d24:	4b160021 	sub	w1, w1, w22
    6d28:	b9000e61 	str	w1, [x19, #12]
    6d2c:	17ffff74 	b	6afc <__sfvwrite_r+0x1dc>
    6d30:	93407eb6 	sxtw	x22, w21
    6d34:	aa1b03e1 	mov	x1, x27
    6d38:	aa1603e2 	mov	x2, x22
    6d3c:	94000571 	bl	8300 <memcpy>
    6d40:	f9400262 	ldr	x2, [x19]
    6d44:	aa1303e1 	mov	x1, x19
    6d48:	aa1703e0 	mov	x0, x23
    6d4c:	8b160042 	add	x2, x2, x22
    6d50:	f9000262 	str	x2, [x19]
    6d54:	97fffd53 	bl	62a0 <_fflush_r>
    6d58:	34ffed20 	cbz	w0, 6afc <__sfvwrite_r+0x1dc>
    6d5c:	17ffffab 	b	6c08 <__sfvwrite_r+0x2e8>
    6d60:	aa1703e0 	mov	x0, x23
    6d64:	940015af 	bl	c420 <_realloc_r>
    6d68:	aa0003e3 	mov	x3, x0
    6d6c:	b5fffa40 	cbnz	x0, 6cb4 <__sfvwrite_r+0x394>
    6d70:	f9400e61 	ldr	x1, [x19, #24]
    6d74:	aa1703e0 	mov	x0, x23
    6d78:	94000c6a 	bl	9f20 <_free_r>
    6d7c:	79c02260 	ldrsh	w0, [x19, #16]
    6d80:	52800181 	mov	w1, #0xc                   	// #12
    6d84:	b90002e1 	str	w1, [x23]
    6d88:	12187800 	and	w0, w0, #0xffffff7f
    6d8c:	a94573fb 	ldp	x27, x28, [sp, #80]
    6d90:	17ffffa0 	b	6c10 <__sfvwrite_r+0x2f0>
    6d94:	79c02260 	ldrsh	w0, [x19, #16]
    6d98:	17ffff9e 	b	6c10 <__sfvwrite_r+0x2f0>
    6d9c:	79c02260 	ldrsh	w0, [x19, #16]
    6da0:	52800181 	mov	w1, #0xc                   	// #12
    6da4:	b90002e1 	str	w1, [x23]
    6da8:	a94573fb 	ldp	x27, x28, [sp, #80]
    6dac:	17ffff99 	b	6c10 <__sfvwrite_r+0x2f0>
	...

0000000000006dc0 <_fwalk_sglue>:
    6dc0:	a9bb7bfd 	stp	x29, x30, [sp, #-80]!
    6dc4:	910003fd 	mov	x29, sp
    6dc8:	a9025bf5 	stp	x21, x22, [sp, #32]
    6dcc:	aa0203f6 	mov	x22, x2
    6dd0:	52800015 	mov	w21, #0x0                   	// #0
    6dd4:	a90363f7 	stp	x23, x24, [sp, #48]
    6dd8:	aa0003f7 	mov	x23, x0
    6ddc:	aa0103f8 	mov	x24, x1
    6de0:	a90153f3 	stp	x19, x20, [sp, #16]
    6de4:	f90023f9 	str	x25, [sp, #64]
    6de8:	52801719 	mov	w25, #0xb8                  	// #184
    6dec:	b9400ad4 	ldr	w20, [x22, #8]
    6df0:	f9400ad3 	ldr	x19, [x22, #16]
    6df4:	7100029f 	cmp	w20, #0x0
    6df8:	540001ed 	b.le	6e34 <_fwalk_sglue+0x74>
    6dfc:	9bb94e94 	umaddl	x20, w20, w25, x19
    6e00:	79402263 	ldrh	w3, [x19, #16]
    6e04:	7100047f 	cmp	w3, #0x1
    6e08:	54000109 	b.ls	6e28 <_fwalk_sglue+0x68>  // b.plast
    6e0c:	79c02663 	ldrsh	w3, [x19, #18]
    6e10:	aa1303e1 	mov	x1, x19
    6e14:	aa1703e0 	mov	x0, x23
    6e18:	3100047f 	cmn	w3, #0x1
    6e1c:	54000060 	b.eq	6e28 <_fwalk_sglue+0x68>  // b.none
    6e20:	d63f0300 	blr	x24
    6e24:	2a0002b5 	orr	w21, w21, w0
    6e28:	9102e273 	add	x19, x19, #0xb8
    6e2c:	eb14027f 	cmp	x19, x20
    6e30:	54fffe81 	b.ne	6e00 <_fwalk_sglue+0x40>  // b.any
    6e34:	f94002d6 	ldr	x22, [x22]
    6e38:	b5fffdb6 	cbnz	x22, 6dec <_fwalk_sglue+0x2c>
    6e3c:	f94023f9 	ldr	x25, [sp, #64]
    6e40:	2a1503e0 	mov	w0, w21
    6e44:	a94153f3 	ldp	x19, x20, [sp, #16]
    6e48:	a9425bf5 	ldp	x21, x22, [sp, #32]
    6e4c:	a94363f7 	ldp	x23, x24, [sp, #48]
    6e50:	a8c57bfd 	ldp	x29, x30, [sp], #80
    6e54:	d65f03c0 	ret
	...

0000000000006e60 <__sread>:
    6e60:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    6e64:	93407c63 	sxtw	x3, w3
    6e68:	910003fd 	mov	x29, sp
    6e6c:	f9000bf3 	str	x19, [sp, #16]
    6e70:	aa0103f3 	mov	x19, x1
    6e74:	79c02421 	ldrsh	w1, [x1, #18]
    6e78:	940004aa 	bl	8120 <_read_r>
    6e7c:	b7f800e0 	tbnz	x0, #63, 6e98 <__sread+0x38>
    6e80:	f9404a61 	ldr	x1, [x19, #144]
    6e84:	8b000021 	add	x1, x1, x0
    6e88:	f9004a61 	str	x1, [x19, #144]
    6e8c:	f9400bf3 	ldr	x19, [sp, #16]
    6e90:	a8c27bfd 	ldp	x29, x30, [sp], #32
    6e94:	d65f03c0 	ret
    6e98:	79402261 	ldrh	w1, [x19, #16]
    6e9c:	12137821 	and	w1, w1, #0xffffefff
    6ea0:	79002261 	strh	w1, [x19, #16]
    6ea4:	f9400bf3 	ldr	x19, [sp, #16]
    6ea8:	a8c27bfd 	ldp	x29, x30, [sp], #32
    6eac:	d65f03c0 	ret
	...

0000000000006ec0 <__seofread>:
    6ec0:	52800000 	mov	w0, #0x0                   	// #0
    6ec4:	d65f03c0 	ret
	...

0000000000006ee0 <__swrite>:
    6ee0:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    6ee4:	910003fd 	mov	x29, sp
    6ee8:	a90153f3 	stp	x19, x20, [sp, #16]
    6eec:	aa0103f3 	mov	x19, x1
    6ef0:	aa0003f4 	mov	x20, x0
    6ef4:	a9025bf5 	stp	x21, x22, [sp, #32]
    6ef8:	aa0203f5 	mov	x21, x2
    6efc:	2a0303f6 	mov	w22, w3
    6f00:	79c02024 	ldrsh	w4, [x1, #16]
    6f04:	37400184 	tbnz	w4, #8, 6f34 <__swrite+0x54>
    6f08:	79c02661 	ldrsh	w1, [x19, #18]
    6f0c:	12137884 	and	w4, w4, #0xffffefff
    6f10:	79002264 	strh	w4, [x19, #16]
    6f14:	93407ec3 	sxtw	x3, w22
    6f18:	aa1503e2 	mov	x2, x21
    6f1c:	aa1403e0 	mov	x0, x20
    6f20:	94000498 	bl	8180 <_write_r>
    6f24:	a94153f3 	ldp	x19, x20, [sp, #16]
    6f28:	a9425bf5 	ldp	x21, x22, [sp, #32]
    6f2c:	a8c37bfd 	ldp	x29, x30, [sp], #48
    6f30:	d65f03c0 	ret
    6f34:	79c02421 	ldrsh	w1, [x1, #18]
    6f38:	52800043 	mov	w3, #0x2                   	// #2
    6f3c:	d2800002 	mov	x2, #0x0                   	// #0
    6f40:	94000460 	bl	80c0 <_lseek_r>
    6f44:	79c02264 	ldrsh	w4, [x19, #16]
    6f48:	17fffff0 	b	6f08 <__swrite+0x28>
	...

0000000000006f60 <__sseek>:
    6f60:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    6f64:	910003fd 	mov	x29, sp
    6f68:	f9000bf3 	str	x19, [sp, #16]
    6f6c:	aa0103f3 	mov	x19, x1
    6f70:	79c02421 	ldrsh	w1, [x1, #18]
    6f74:	94000453 	bl	80c0 <_lseek_r>
    6f78:	79c02261 	ldrsh	w1, [x19, #16]
    6f7c:	b100041f 	cmn	x0, #0x1
    6f80:	540000e0 	b.eq	6f9c <__sseek+0x3c>  // b.none
    6f84:	32140021 	orr	w1, w1, #0x1000
    6f88:	79002261 	strh	w1, [x19, #16]
    6f8c:	f9004a60 	str	x0, [x19, #144]
    6f90:	f9400bf3 	ldr	x19, [sp, #16]
    6f94:	a8c27bfd 	ldp	x29, x30, [sp], #32
    6f98:	d65f03c0 	ret
    6f9c:	12137821 	and	w1, w1, #0xffffefff
    6fa0:	79002261 	strh	w1, [x19, #16]
    6fa4:	f9400bf3 	ldr	x19, [sp, #16]
    6fa8:	a8c27bfd 	ldp	x29, x30, [sp], #32
    6fac:	d65f03c0 	ret
	...

0000000000006fc0 <__sclose>:
    6fc0:	79c02421 	ldrsh	w1, [x1, #18]
    6fc4:	140003ef 	b	7f80 <_close_r>
	...

0000000000006fe0 <__swsetup_r>:
    6fe0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    6fe4:	f0000042 	adrp	x2, 11000 <categories+0x50>
    6fe8:	910003fd 	mov	x29, sp
    6fec:	a90153f3 	stp	x19, x20, [sp, #16]
    6ff0:	aa0003f4 	mov	x20, x0
    6ff4:	aa0103f3 	mov	x19, x1
    6ff8:	f9427040 	ldr	x0, [x2, #1248]
    6ffc:	b4000060 	cbz	x0, 7008 <__swsetup_r+0x28>
    7000:	f9402401 	ldr	x1, [x0, #72]
    7004:	b4000841 	cbz	x1, 710c <__swsetup_r+0x12c>
    7008:	79c02262 	ldrsh	w2, [x19, #16]
    700c:	36180182 	tbz	w2, #3, 703c <__swsetup_r+0x5c>
    7010:	f9400e60 	ldr	x0, [x19, #24]
    7014:	b4000200 	cbz	x0, 7054 <__swsetup_r+0x74>
    7018:	36000342 	tbz	w2, #0, 7080 <__swsetup_r+0xa0>
    701c:	b9402260 	ldr	w0, [x19, #32]
    7020:	b9000e7f 	str	wzr, [x19, #12]
    7024:	4b0003e0 	neg	w0, w0
    7028:	b9002a60 	str	w0, [x19, #40]
    702c:	52800000 	mov	w0, #0x0                   	// #0
    7030:	a94153f3 	ldp	x19, x20, [sp, #16]
    7034:	a8c27bfd 	ldp	x29, x30, [sp], #32
    7038:	d65f03c0 	ret
    703c:	36200822 	tbz	w2, #4, 7140 <__swsetup_r+0x160>
    7040:	37100282 	tbnz	w2, #2, 7090 <__swsetup_r+0xb0>
    7044:	f9400e60 	ldr	x0, [x19, #24]
    7048:	321d0042 	orr	w2, w2, #0x8
    704c:	79002262 	strh	w2, [x19, #16]
    7050:	b5fffe40 	cbnz	x0, 7018 <__swsetup_r+0x38>
    7054:	36480402 	tbz	w2, #9, 70d4 <__swsetup_r+0xf4>
    7058:	12190041 	and	w1, w2, #0x80
    705c:	373803c2 	tbnz	w2, #7, 70d4 <__swsetup_r+0xf4>
    7060:	37000642 	tbnz	w2, #0, 7128 <__swsetup_r+0x148>
    7064:	360805c2 	tbz	w2, #1, 711c <__swsetup_r+0x13c>
    7068:	b9000e7f 	str	wzr, [x19, #12]
    706c:	34fffe01 	cbz	w1, 702c <__swsetup_r+0x4c>
    7070:	321a0042 	orr	w2, w2, #0x40
    7074:	12800000 	mov	w0, #0xffffffff            	// #-1
    7078:	79002262 	strh	w2, [x19, #16]
    707c:	17ffffed 	b	7030 <__swsetup_r+0x50>
    7080:	37080262 	tbnz	w2, #1, 70cc <__swsetup_r+0xec>
    7084:	b9402260 	ldr	w0, [x19, #32]
    7088:	b9000e60 	str	w0, [x19, #12]
    708c:	17ffffe8 	b	702c <__swsetup_r+0x4c>
    7090:	f9402e61 	ldr	x1, [x19, #88]
    7094:	b4000101 	cbz	x1, 70b4 <__swsetup_r+0xd4>
    7098:	9101d260 	add	x0, x19, #0x74
    709c:	eb00003f 	cmp	x1, x0
    70a0:	54000080 	b.eq	70b0 <__swsetup_r+0xd0>  // b.none
    70a4:	aa1403e0 	mov	x0, x20
    70a8:	94000b9e 	bl	9f20 <_free_r>
    70ac:	79c02262 	ldrsh	w2, [x19, #16]
    70b0:	f9002e7f 	str	xzr, [x19, #88]
    70b4:	f9400e60 	ldr	x0, [x19, #24]
    70b8:	12800481 	mov	w1, #0xffffffdb            	// #-37
    70bc:	0a010042 	and	w2, w2, w1
    70c0:	f9000260 	str	x0, [x19]
    70c4:	b9000a7f 	str	wzr, [x19, #8]
    70c8:	17ffffe0 	b	7048 <__swsetup_r+0x68>
    70cc:	b9000e7f 	str	wzr, [x19, #12]
    70d0:	17ffffd7 	b	702c <__swsetup_r+0x4c>
    70d4:	aa1403e0 	mov	x0, x20
    70d8:	aa1303e1 	mov	x1, x19
    70dc:	940018c9 	bl	d400 <__smakebuf_r>
    70e0:	79c02262 	ldrsh	w2, [x19, #16]
    70e4:	f9400e60 	ldr	x0, [x19, #24]
    70e8:	36000162 	tbz	w2, #0, 7114 <__swsetup_r+0x134>
    70ec:	b9402261 	ldr	w1, [x19, #32]
    70f0:	b9000e7f 	str	wzr, [x19, #12]
    70f4:	4b0103e1 	neg	w1, w1
    70f8:	b9002a61 	str	w1, [x19, #40]
    70fc:	b5fff980 	cbnz	x0, 702c <__swsetup_r+0x4c>
    7100:	12190041 	and	w1, w2, #0x80
    7104:	34fff941 	cbz	w1, 702c <__swsetup_r+0x4c>
    7108:	17ffffda 	b	7070 <__swsetup_r+0x90>
    710c:	97fffdb5 	bl	67e0 <__sinit>
    7110:	17ffffbe 	b	7008 <__swsetup_r+0x28>
    7114:	52800001 	mov	w1, #0x0                   	// #0
    7118:	37080042 	tbnz	w2, #1, 7120 <__swsetup_r+0x140>
    711c:	b9402261 	ldr	w1, [x19, #32]
    7120:	b9000e61 	str	w1, [x19, #12]
    7124:	17fffff6 	b	70fc <__swsetup_r+0x11c>
    7128:	b9402260 	ldr	w0, [x19, #32]
    712c:	b9000e7f 	str	wzr, [x19, #12]
    7130:	4b0003e0 	neg	w0, w0
    7134:	b9002a60 	str	w0, [x19, #40]
    7138:	34fff7a1 	cbz	w1, 702c <__swsetup_r+0x4c>
    713c:	17ffffcd 	b	7070 <__swsetup_r+0x90>
    7140:	52800120 	mov	w0, #0x9                   	// #9
    7144:	b9000280 	str	w0, [x20]
    7148:	321a0042 	orr	w2, w2, #0x40
    714c:	12800000 	mov	w0, #0xffffffff            	// #-1
    7150:	79002262 	strh	w2, [x19, #16]
    7154:	17ffffb7 	b	7030 <__swsetup_r+0x50>
	...

0000000000007160 <strncpy>:
    7160:	aa000023 	orr	x3, x1, x0
    7164:	aa0003e4 	mov	x4, x0
    7168:	f240087f 	tst	x3, #0x7
    716c:	fa470840 	ccmp	x2, #0x7, #0x0, eq	// eq = none
    7170:	54000109 	b.ls	7190 <strncpy+0x30>  // b.plast
    7174:	14000010 	b	71b4 <strncpy+0x54>
    7178:	38401425 	ldrb	w5, [x1], #1
    717c:	d1000446 	sub	x6, x2, #0x1
    7180:	38001465 	strb	w5, [x3], #1
    7184:	340000c5 	cbz	w5, 719c <strncpy+0x3c>
    7188:	aa0303e4 	mov	x4, x3
    718c:	aa0603e2 	mov	x2, x6
    7190:	aa0403e3 	mov	x3, x4
    7194:	b5ffff22 	cbnz	x2, 7178 <strncpy+0x18>
    7198:	d65f03c0 	ret
    719c:	8b020084 	add	x4, x4, x2
    71a0:	b4ffffc6 	cbz	x6, 7198 <strncpy+0x38>
    71a4:	3800147f 	strb	wzr, [x3], #1
    71a8:	eb04007f 	cmp	x3, x4
    71ac:	54ffffc1 	b.ne	71a4 <strncpy+0x44>  // b.any
    71b0:	d65f03c0 	ret
    71b4:	b207dbe6 	mov	x6, #0xfefefefefefefefe    	// #-72340172838076674
    71b8:	f29fdfe6 	movk	x6, #0xfeff
    71bc:	d503201f 	nop
    71c0:	f9400025 	ldr	x5, [x1]
    71c4:	8b0600a3 	add	x3, x5, x6
    71c8:	8a250063 	bic	x3, x3, x5
    71cc:	f201c07f 	tst	x3, #0x8080808080808080
    71d0:	54fffe01 	b.ne	7190 <strncpy+0x30>  // b.any
    71d4:	d1002042 	sub	x2, x2, #0x8
    71d8:	f8008485 	str	x5, [x4], #8
    71dc:	91002021 	add	x1, x1, #0x8
    71e0:	f1001c5f 	cmp	x2, #0x7
    71e4:	54fffee8 	b.hi	71c0 <strncpy+0x60>  // b.pmore
    71e8:	17ffffea 	b	7190 <strncpy+0x30>
	...

0000000000007200 <__currentlocale>:
    7200:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    7204:	910003fd 	mov	x29, sp
    7208:	a90153f3 	stp	x19, x20, [sp, #16]
    720c:	aa0003f4 	mov	x20, x0
    7210:	aa0103e0 	mov	x0, x1
    7214:	a9025bf5 	stp	x21, x22, [sp, #32]
    7218:	91010296 	add	x22, x20, #0x40
    721c:	aa1603f3 	mov	x19, x22
    7220:	f9001bf7 	str	x23, [sp, #48]
    7224:	91008297 	add	x23, x20, #0x20
    7228:	91038294 	add	x20, x20, #0xe0
    722c:	aa0103f5 	mov	x21, x1
    7230:	aa1703e1 	mov	x1, x23
    7234:	94000553 	bl	8780 <strcpy>
    7238:	aa1303e1 	mov	x1, x19
    723c:	aa1703e0 	mov	x0, x23
    7240:	91008273 	add	x19, x19, #0x20
    7244:	940004ff 	bl	8640 <strcmp>
    7248:	35000120 	cbnz	w0, 726c <__currentlocale+0x6c>
    724c:	eb14027f 	cmp	x19, x20
    7250:	54ffff41 	b.ne	7238 <__currentlocale+0x38>  // b.any
    7254:	f9401bf7 	ldr	x23, [sp, #48]
    7258:	aa1503e0 	mov	x0, x21
    725c:	a94153f3 	ldp	x19, x20, [sp, #16]
    7260:	a9425bf5 	ldp	x21, x22, [sp, #32]
    7264:	a8c47bfd 	ldp	x29, x30, [sp], #64
    7268:	d65f03c0 	ret
    726c:	b0000053 	adrp	x19, 10000 <_raise_r+0x40>
    7270:	91246273 	add	x19, x19, #0x918
    7274:	aa1303e1 	mov	x1, x19
    7278:	aa1503e0 	mov	x0, x21
    727c:	94001901 	bl	d680 <strcat>
    7280:	aa1603e1 	mov	x1, x22
    7284:	aa1503e0 	mov	x0, x21
    7288:	910082d6 	add	x22, x22, #0x20
    728c:	940018fd 	bl	d680 <strcat>
    7290:	eb1402df 	cmp	x22, x20
    7294:	54ffff01 	b.ne	7274 <__currentlocale+0x74>  // b.any
    7298:	f9401bf7 	ldr	x23, [sp, #48]
    729c:	aa1503e0 	mov	x0, x21
    72a0:	a94153f3 	ldp	x19, x20, [sp, #16]
    72a4:	a9425bf5 	ldp	x21, x22, [sp, #32]
    72a8:	a8c47bfd 	ldp	x29, x30, [sp], #64
    72ac:	d65f03c0 	ret
	...

00000000000072c0 <__loadlocale>:
    72c0:	a9b67bfd 	stp	x29, x30, [sp, #-160]!
    72c4:	910003fd 	mov	x29, sp
    72c8:	a90153f3 	stp	x19, x20, [sp, #16]
    72cc:	937b7c34 	sbfiz	x20, x1, #5, #32
    72d0:	8b140014 	add	x20, x0, x20
    72d4:	aa0203f3 	mov	x19, x2
    72d8:	a9025bf5 	stp	x21, x22, [sp, #32]
    72dc:	aa0003f6 	mov	x22, x0
    72e0:	aa0203e0 	mov	x0, x2
    72e4:	a90363f7 	stp	x23, x24, [sp, #48]
    72e8:	2a0103f7 	mov	w23, w1
    72ec:	aa1403e1 	mov	x1, x20
    72f0:	940004d4 	bl	8640 <strcmp>
    72f4:	350000e0 	cbnz	w0, 7310 <__loadlocale+0x50>
    72f8:	a9425bf5 	ldp	x21, x22, [sp, #32]
    72fc:	aa1403e0 	mov	x0, x20
    7300:	a94153f3 	ldp	x19, x20, [sp, #16]
    7304:	a94363f7 	ldp	x23, x24, [sp, #48]
    7308:	a8ca7bfd 	ldp	x29, x30, [sp], #160
    730c:	d65f03c0 	ret
    7310:	aa1303e0 	mov	x0, x19
    7314:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7318:	91248021 	add	x1, x1, #0x920
    731c:	940004c9 	bl	8640 <strcmp>
    7320:	b0000055 	adrp	x21, 10000 <_raise_r+0x40>
    7324:	9124a2a1 	add	x1, x21, #0x928
    7328:	340009c0 	cbz	w0, 7460 <__loadlocale+0x1a0>
    732c:	aa1303e0 	mov	x0, x19
    7330:	940004c4 	bl	8640 <strcmp>
    7334:	34000880 	cbz	w0, 7444 <__loadlocale+0x184>
    7338:	39400260 	ldrb	w0, [x19]
    733c:	71010c1f 	cmp	w0, #0x43
    7340:	540009e0 	b.eq	747c <__loadlocale+0x1bc>  // b.none
    7344:	51018400 	sub	w0, w0, #0x61
    7348:	12001c00 	and	w0, w0, #0xff
    734c:	7100641f 	cmp	w0, #0x19
    7350:	540006c8 	b.hi	7428 <__loadlocale+0x168>  // b.pmore
    7354:	39400660 	ldrb	w0, [x19, #1]
    7358:	51018400 	sub	w0, w0, #0x61
    735c:	12001c00 	and	w0, w0, #0xff
    7360:	7100641f 	cmp	w0, #0x19
    7364:	54000628 	b.hi	7428 <__loadlocale+0x168>  // b.pmore
    7368:	39400a60 	ldrb	w0, [x19, #2]
    736c:	91000a78 	add	x24, x19, #0x2
    7370:	51018401 	sub	w1, w0, #0x61
    7374:	12001c21 	and	w1, w1, #0xff
    7378:	7100643f 	cmp	w1, #0x19
    737c:	54000068 	b.hi	7388 <__loadlocale+0xc8>  // b.pmore
    7380:	39400e60 	ldrb	w0, [x19, #3]
    7384:	91000e78 	add	x24, x19, #0x3
    7388:	71017c1f 	cmp	w0, #0x5f
    738c:	54000a00 	b.eq	74cc <__loadlocale+0x20c>  // b.none
    7390:	7100b81f 	cmp	w0, #0x2e
    7394:	54003080 	b.eq	79a4 <__loadlocale+0x6e4>  // b.none
    7398:	528017e1 	mov	w1, #0xbf                  	// #191
    739c:	6a01001f 	tst	w0, w1
    73a0:	54000441 	b.ne	7428 <__loadlocale+0x168>  // b.any
    73a4:	910203f5 	add	x21, sp, #0x80
    73a8:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    73ac:	aa1503e0 	mov	x0, x21
    73b0:	9124e021 	add	x1, x1, #0x938
    73b4:	a9046bf9 	stp	x25, x26, [sp, #64]
    73b8:	940004f2 	bl	8780 <strcpy>
    73bc:	39400300 	ldrb	w0, [x24]
    73c0:	7101001f 	cmp	w0, #0x40
    73c4:	54002f60 	b.eq	79b0 <__loadlocale+0x6f0>  // b.none
    73c8:	52800018 	mov	w24, #0x0                   	// #0
    73cc:	52800019 	mov	w25, #0x0                   	// #0
    73d0:	5280001a 	mov	w26, #0x0                   	// #0
    73d4:	394203e1 	ldrb	w1, [sp, #128]
    73d8:	51010421 	sub	w1, w1, #0x41
    73dc:	7100d03f 	cmp	w1, #0x34
    73e0:	54000488 	b.hi	7470 <__loadlocale+0x1b0>  // b.pmore
    73e4:	b0000040 	adrp	x0, 10000 <_raise_r+0x40>
    73e8:	9132c000 	add	x0, x0, #0xcb0
    73ec:	a90573fb 	stp	x27, x28, [sp, #80]
    73f0:	78615800 	ldrh	w0, [x0, w1, uxtw #1]
    73f4:	10000061 	adr	x1, 7400 <__loadlocale+0x140>
    73f8:	8b20a820 	add	x0, x1, w0, sxth #2
    73fc:	d61f0000 	br	x0
    7400:	d10d4800 	sub	x0, x0, #0x352
    7404:	d28234a1 	mov	x1, #0x11a5                	// #4517
    7408:	f2a00021 	movk	x1, #0x1, lsl #16
    740c:	9ac02420 	lsr	x0, x1, x0
    7410:	37000ea0 	tbnz	w0, #0, 75e4 <__loadlocale+0x324>
    7414:	d503201f 	nop
    7418:	d503201f 	nop
    741c:	d503201f 	nop
    7420:	a9446bf9 	ldp	x25, x26, [sp, #64]
    7424:	a94573fb 	ldp	x27, x28, [sp, #80]
    7428:	d2800014 	mov	x20, #0x0                   	// #0
    742c:	a9425bf5 	ldp	x21, x22, [sp, #32]
    7430:	aa1403e0 	mov	x0, x20
    7434:	a94153f3 	ldp	x19, x20, [sp, #16]
    7438:	a94363f7 	ldp	x23, x24, [sp, #48]
    743c:	a8ca7bfd 	ldp	x29, x30, [sp], #160
    7440:	d65f03c0 	ret
    7444:	910203f5 	add	x21, sp, #0x80
    7448:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    744c:	aa1503e0 	mov	x0, x21
    7450:	9124c021 	add	x1, x1, #0x930
    7454:	a9046bf9 	stp	x25, x26, [sp, #64]
    7458:	940004ca 	bl	8780 <strcpy>
    745c:	17ffffdb 	b	73c8 <__loadlocale+0x108>
    7460:	aa1303e0 	mov	x0, x19
    7464:	940004c7 	bl	8780 <strcpy>
    7468:	9124a2a1 	add	x1, x21, #0x928
    746c:	17ffffb0 	b	732c <__loadlocale+0x6c>
    7470:	a9446bf9 	ldp	x25, x26, [sp, #64]
    7474:	d2800014 	mov	x20, #0x0                   	// #0
    7478:	17ffffed 	b	742c <__loadlocale+0x16c>
    747c:	39400660 	ldrb	w0, [x19, #1]
    7480:	5100b400 	sub	w0, w0, #0x2d
    7484:	12001c00 	and	w0, w0, #0xff
    7488:	7100041f 	cmp	w0, #0x1
    748c:	54fffce8 	b.hi	7428 <__loadlocale+0x168>  // b.pmore
    7490:	91000a78 	add	x24, x19, #0x2
    7494:	a9046bf9 	stp	x25, x26, [sp, #64]
    7498:	910203f5 	add	x21, sp, #0x80
    749c:	aa1803e1 	mov	x1, x24
    74a0:	aa1503e0 	mov	x0, x21
    74a4:	940004b7 	bl	8780 <strcpy>
    74a8:	aa1503e0 	mov	x0, x21
    74ac:	52800801 	mov	w1, #0x40                  	// #64
    74b0:	94000424 	bl	8540 <strchr>
    74b4:	b4000040 	cbz	x0, 74bc <__loadlocale+0x1fc>
    74b8:	3900001f 	strb	wzr, [x0]
    74bc:	aa1503e0 	mov	x0, x21
    74c0:	97ffec10 	bl	2500 <strlen>
    74c4:	8b000318 	add	x24, x24, x0
    74c8:	17ffffbd 	b	73bc <__loadlocale+0xfc>
    74cc:	39400700 	ldrb	w0, [x24, #1]
    74d0:	51010400 	sub	w0, w0, #0x41
    74d4:	12001c00 	and	w0, w0, #0xff
    74d8:	7100641f 	cmp	w0, #0x19
    74dc:	54fffa68 	b.hi	7428 <__loadlocale+0x168>  // b.pmore
    74e0:	39400b00 	ldrb	w0, [x24, #2]
    74e4:	51010400 	sub	w0, w0, #0x41
    74e8:	12001c00 	and	w0, w0, #0xff
    74ec:	7100641f 	cmp	w0, #0x19
    74f0:	54fff9c8 	b.hi	7428 <__loadlocale+0x168>  // b.pmore
    74f4:	39400f00 	ldrb	w0, [x24, #3]
    74f8:	91000f18 	add	x24, x24, #0x3
    74fc:	17ffffa5 	b	7390 <__loadlocale+0xd0>
    7500:	b000005b 	adrp	x27, 10000 <_raise_r+0x40>
    7504:	9125c37b 	add	x27, x27, #0x970
    7508:	aa1b03e1 	mov	x1, x27
    750c:	aa1503e0 	mov	x0, x21
    7510:	9400183c 	bl	d600 <strcasecmp>
    7514:	340000c0 	cbz	w0, 752c <__loadlocale+0x26c>
    7518:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    751c:	aa1503e0 	mov	x0, x21
    7520:	9125e021 	add	x1, x1, #0x978
    7524:	94001837 	bl	d600 <strcasecmp>
    7528:	35fff7c0 	cbnz	w0, 7420 <__loadlocale+0x160>
    752c:	aa1b03e1 	mov	x1, x27
    7530:	aa1503e0 	mov	x0, x21
    7534:	94000493 	bl	8780 <strcpy>
    7538:	b000003b 	adrp	x27, c000 <__b2d+0x40>
    753c:	f0000002 	adrp	x2, a000 <_free_r+0xe0>
    7540:	9137037b 	add	x27, x27, #0xdc0
    7544:	912e0042 	add	x2, x2, #0xb80
    7548:	528000dc 	mov	w28, #0x6                   	// #6
    754c:	71000aff 	cmp	w23, #0x2
    7550:	54001fc0 	b.eq	7948 <__loadlocale+0x688>  // b.none
    7554:	71001aff 	cmp	w23, #0x6
    7558:	54000081 	b.ne	7568 <__loadlocale+0x2a8>  // b.any
    755c:	aa1503e1 	mov	x1, x21
    7560:	9109aac0 	add	x0, x22, #0x26a
    7564:	94000487 	bl	8780 <strcpy>
    7568:	aa1303e1 	mov	x1, x19
    756c:	aa1403e0 	mov	x0, x20
    7570:	94000484 	bl	8780 <strcpy>
    7574:	aa0003f4 	mov	x20, x0
    7578:	a9446bf9 	ldp	x25, x26, [sp, #64]
    757c:	aa1403e0 	mov	x0, x20
    7580:	a94573fb 	ldp	x27, x28, [sp, #80]
    7584:	a94153f3 	ldp	x19, x20, [sp, #16]
    7588:	a9425bf5 	ldp	x21, x22, [sp, #32]
    758c:	a94363f7 	ldp	x23, x24, [sp, #48]
    7590:	a8ca7bfd 	ldp	x29, x30, [sp], #160
    7594:	d65f03c0 	ret
    7598:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    759c:	aa1503e0 	mov	x0, x21
    75a0:	91288021 	add	x1, x1, #0xa20
    75a4:	d2800062 	mov	x2, #0x3                   	// #3
    75a8:	94001876 	bl	d780 <strncasecmp>
    75ac:	35fff3a0 	cbnz	w0, 7420 <__loadlocale+0x160>
    75b0:	39420fe0 	ldrb	w0, [sp, #131]
    75b4:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    75b8:	9128a021 	add	x1, x1, #0xa28
    75bc:	7100b41f 	cmp	w0, #0x2d
    75c0:	910283e0 	add	x0, sp, #0xa0
    75c4:	9a801400 	cinc	x0, x0, eq	// eq = none
    75c8:	d1007400 	sub	x0, x0, #0x1d
    75cc:	9400041d 	bl	8640 <strcmp>
    75d0:	35fff280 	cbnz	w0, 7420 <__loadlocale+0x160>
    75d4:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    75d8:	aa1503e0 	mov	x0, x21
    75dc:	9128c021 	add	x1, x1, #0xa30
    75e0:	94000468 	bl	8780 <strcpy>
    75e4:	f0000002 	adrp	x2, a000 <_free_r+0xe0>
    75e8:	b000003b 	adrp	x27, c000 <__b2d+0x40>
    75ec:	912c8042 	add	x2, x2, #0xb20
    75f0:	9136037b 	add	x27, x27, #0xd80
    75f4:	5280003c 	mov	w28, #0x1                   	// #1
    75f8:	17ffffd5 	b	754c <__loadlocale+0x28c>
    75fc:	b000005b 	adrp	x27, 10000 <_raise_r+0x40>
    7600:	9126837b 	add	x27, x27, #0x9a0
    7604:	aa1b03e1 	mov	x1, x27
    7608:	aa1503e0 	mov	x0, x21
    760c:	940017fd 	bl	d600 <strcasecmp>
    7610:	35fff080 	cbnz	w0, 7420 <__loadlocale+0x160>
    7614:	aa1b03e1 	mov	x1, x27
    7618:	aa1503e0 	mov	x0, x21
    761c:	94000459 	bl	8780 <strcpy>
    7620:	f0000002 	adrp	x2, a000 <_free_r+0xe0>
    7624:	b000003b 	adrp	x27, c000 <__b2d+0x40>
    7628:	91398042 	add	x2, x2, #0xe60
    762c:	913b037b 	add	x27, x27, #0xec0
    7630:	5280005c 	mov	w28, #0x2                   	// #2
    7634:	17ffffc6 	b	754c <__loadlocale+0x28c>
    7638:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    763c:	aa1503e0 	mov	x0, x21
    7640:	91284021 	add	x1, x1, #0xa10
    7644:	940017ef 	bl	d600 <strcasecmp>
    7648:	35ffeec0 	cbnz	w0, 7420 <__loadlocale+0x160>
    764c:	aa1503e0 	mov	x0, x21
    7650:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7654:	91286021 	add	x1, x1, #0xa18
    7658:	9400044a 	bl	8780 <strcpy>
    765c:	17ffffe2 	b	75e4 <__loadlocale+0x324>
    7660:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7664:	aa1503e0 	mov	x0, x21
    7668:	91274021 	add	x1, x1, #0x9d0
    766c:	d2800082 	mov	x2, #0x4                   	// #4
    7670:	94001844 	bl	d780 <strncasecmp>
    7674:	35ffed60 	cbnz	w0, 7420 <__loadlocale+0x160>
    7678:	394213e0 	ldrb	w0, [sp, #132]
    767c:	910213e1 	add	x1, sp, #0x84
    7680:	7100b41f 	cmp	w0, #0x2d
    7684:	54000061 	b.ne	7690 <__loadlocale+0x3d0>  // b.any
    7688:	394217e0 	ldrb	w0, [sp, #133]
    768c:	910217e1 	add	x1, sp, #0x85
    7690:	121a7800 	and	w0, w0, #0xffffffdf
    7694:	12001c00 	and	w0, w0, #0xff
    7698:	7101481f 	cmp	w0, #0x52
    769c:	54001c40 	b.eq	7a24 <__loadlocale+0x764>  // b.none
    76a0:	39400020 	ldrb	w0, [x1]
    76a4:	121a7800 	and	w0, w0, #0xffffffdf
    76a8:	12001c00 	and	w0, w0, #0xff
    76ac:	7101541f 	cmp	w0, #0x55
    76b0:	54001c40 	b.eq	7a38 <__loadlocale+0x778>  // b.none
    76b4:	7101501f 	cmp	w0, #0x54
    76b8:	54ffeb41 	b.ne	7420 <__loadlocale+0x160>  // b.any
    76bc:	aa1503e0 	mov	x0, x21
    76c0:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    76c4:	9127a021 	add	x1, x1, #0x9e8
    76c8:	9400042e 	bl	8780 <strcpy>
    76cc:	17ffffc6 	b	75e4 <__loadlocale+0x324>
    76d0:	b000005b 	adrp	x27, 10000 <_raise_r+0x40>
    76d4:	9126037b 	add	x27, x27, #0x980
    76d8:	aa1b03e1 	mov	x1, x27
    76dc:	aa1503e0 	mov	x0, x21
    76e0:	940017c8 	bl	d600 <strcasecmp>
    76e4:	35ffe9e0 	cbnz	w0, 7420 <__loadlocale+0x160>
    76e8:	aa1b03e1 	mov	x1, x27
    76ec:	aa1503e0 	mov	x0, x21
    76f0:	94000424 	bl	8780 <strcpy>
    76f4:	d000003b 	adrp	x27, d000 <__eucjp_wctomb+0xa0>
    76f8:	90000022 	adrp	x2, b000 <__eucjp_mbtowc+0xc0>
    76fc:	9100837b 	add	x27, x27, #0x20
    7700:	91020042 	add	x2, x2, #0x80
    7704:	5280011c 	mov	w28, #0x8                   	// #8
    7708:	17ffff91 	b	754c <__loadlocale+0x28c>
    770c:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7710:	aa1503e0 	mov	x0, x21
    7714:	9126a021 	add	x1, x1, #0x9a8
    7718:	d2800062 	mov	x2, #0x3                   	// #3
    771c:	94001819 	bl	d780 <strncasecmp>
    7720:	35ffe800 	cbnz	w0, 7420 <__loadlocale+0x160>
    7724:	39420fe0 	ldrb	w0, [sp, #131]
    7728:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    772c:	d2800082 	mov	x2, #0x4                   	// #4
    7730:	9126c021 	add	x1, x1, #0x9b0
    7734:	7100b41f 	cmp	w0, #0x2d
    7738:	910283e0 	add	x0, sp, #0xa0
    773c:	9a80141b 	cinc	x27, x0, eq	// eq = none
    7740:	d100777b 	sub	x27, x27, #0x1d
    7744:	aa1b03e0 	mov	x0, x27
    7748:	9400180e 	bl	d780 <strncasecmp>
    774c:	35ffe6a0 	cbnz	w0, 7420 <__loadlocale+0x160>
    7750:	39401360 	ldrb	w0, [x27, #4]
    7754:	9101e3e1 	add	x1, sp, #0x78
    7758:	52800142 	mov	w2, #0xa                   	// #10
    775c:	7100b41f 	cmp	w0, #0x2d
    7760:	9a9b1760 	cinc	x0, x27, eq	// eq = none
    7764:	91001000 	add	x0, x0, #0x4
    7768:	94001566 	bl	cd00 <strtol>
    776c:	aa0003fb 	mov	x27, x0
    7770:	d1000400 	sub	x0, x0, #0x1
    7774:	f1003c1f 	cmp	x0, #0xf
    7778:	fa4c9b64 	ccmp	x27, #0xc, #0x4, ls	// ls = plast
    777c:	54ffe520 	b.eq	7420 <__loadlocale+0x160>  // b.none
    7780:	f9403fe0 	ldr	x0, [sp, #120]
    7784:	39400000 	ldrb	w0, [x0]
    7788:	35ffe4c0 	cbnz	w0, 7420 <__loadlocale+0x160>
    778c:	aa1503e0 	mov	x0, x21
    7790:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7794:	9126e021 	add	x1, x1, #0x9b8
    7798:	940003fa 	bl	8780 <strcpy>
    779c:	910227e2 	add	x2, sp, #0x89
    77a0:	f1002b7f 	cmp	x27, #0xa
    77a4:	5400008d 	b.le	77b4 <__loadlocale+0x4f4>
    77a8:	91022be2 	add	x2, sp, #0x8a
    77ac:	52800620 	mov	w0, #0x31                  	// #49
    77b0:	390227e0 	strb	w0, [sp, #137]
    77b4:	b203e7e1 	mov	x1, #0x6666666666666666    	// #7378697629483820646
    77b8:	3900045f 	strb	wzr, [x2, #1]
    77bc:	f28ccce1 	movk	x1, #0x6667
    77c0:	9b417f61 	smulh	x1, x27, x1
    77c4:	9342fc21 	asr	x1, x1, #2
    77c8:	cb9bfc21 	sub	x1, x1, x27, asr #63
    77cc:	8b010821 	add	x1, x1, x1, lsl #2
    77d0:	cb010760 	sub	x0, x27, x1, lsl #1
    77d4:	1100c000 	add	w0, w0, #0x30
    77d8:	39000040 	strb	w0, [x2]
    77dc:	17ffff82 	b	75e4 <__loadlocale+0x324>
    77e0:	394207e0 	ldrb	w0, [sp, #129]
    77e4:	121a7800 	and	w0, w0, #0xffffffdf
    77e8:	12001c00 	and	w0, w0, #0xff
    77ec:	7101401f 	cmp	w0, #0x50
    77f0:	54ffe181 	b.ne	7420 <__loadlocale+0x160>  // b.any
    77f4:	d2800042 	mov	x2, #0x2                   	// #2
    77f8:	aa1503e0 	mov	x0, x21
    77fc:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7800:	91272021 	add	x1, x1, #0x9c8
    7804:	97fffe57 	bl	7160 <strncpy>
    7808:	9101e3e1 	add	x1, sp, #0x78
    780c:	91020be0 	add	x0, sp, #0x82
    7810:	52800142 	mov	w2, #0xa                   	// #10
    7814:	9400153b 	bl	cd00 <strtol>
    7818:	f9403fe1 	ldr	x1, [sp, #120]
    781c:	39400021 	ldrb	w1, [x1]
    7820:	35ffe001 	cbnz	w1, 7420 <__loadlocale+0x160>
    7824:	f10e901f 	cmp	x0, #0x3a4
    7828:	54ffefc0 	b.eq	7620 <__loadlocale+0x360>  // b.none
    782c:	5400110c 	b.gt	7a4c <__loadlocale+0x78c>
    7830:	f10d881f 	cmp	x0, #0x362
    7834:	5400118c 	b.gt	7a64 <__loadlocale+0x7a4>
    7838:	f10d441f 	cmp	x0, #0x351
    783c:	54ffde2c 	b.gt	7400 <__loadlocale+0x140>
    7840:	f106d41f 	cmp	x0, #0x1b5
    7844:	54ffed00 	b.eq	75e4 <__loadlocale+0x324>  // b.none
    7848:	d10b4000 	sub	x0, x0, #0x2d0
    784c:	f100dc1f 	cmp	x0, #0x37
    7850:	54ffde88 	b.hi	7420 <__loadlocale+0x160>  // b.pmore
    7854:	d2800021 	mov	x1, #0x1                   	// #1
    7858:	f2a00041 	movk	x1, #0x2, lsl #16
    785c:	f2e01001 	movk	x1, #0x80, lsl #48
    7860:	9ac02420 	lsr	x0, x1, x0
    7864:	3707ec00 	tbnz	w0, #0, 75e4 <__loadlocale+0x324>
    7868:	17fffeee 	b	7420 <__loadlocale+0x160>
    786c:	b000005b 	adrp	x27, 10000 <_raise_r+0x40>
    7870:	9124c37b 	add	x27, x27, #0x930
    7874:	aa1b03e1 	mov	x1, x27
    7878:	aa1503e0 	mov	x0, x21
    787c:	94001761 	bl	d600 <strcasecmp>
    7880:	35ffdd00 	cbnz	w0, 7420 <__loadlocale+0x160>
    7884:	aa1b03e1 	mov	x1, x27
    7888:	aa1503e0 	mov	x0, x21
    788c:	940003bd 	bl	8780 <strcpy>
    7890:	17ffff55 	b	75e4 <__loadlocale+0x324>
    7894:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7898:	aa1503e0 	mov	x0, x21
    789c:	9127c021 	add	x1, x1, #0x9f0
    78a0:	d2800102 	mov	x2, #0x8                   	// #8
    78a4:	940017b7 	bl	d780 <strncasecmp>
    78a8:	35ffdbc0 	cbnz	w0, 7420 <__loadlocale+0x160>
    78ac:	394223e0 	ldrb	w0, [sp, #136]
    78b0:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    78b4:	91280021 	add	x1, x1, #0xa00
    78b8:	7100b41f 	cmp	w0, #0x2d
    78bc:	910283e0 	add	x0, sp, #0xa0
    78c0:	9a801400 	cinc	x0, x0, eq	// eq = none
    78c4:	d1006000 	sub	x0, x0, #0x18
    78c8:	9400174e 	bl	d600 <strcasecmp>
    78cc:	35ffdaa0 	cbnz	w0, 7420 <__loadlocale+0x160>
    78d0:	aa1503e0 	mov	x0, x21
    78d4:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    78d8:	91282021 	add	x1, x1, #0xa08
    78dc:	940003a9 	bl	8780 <strcpy>
    78e0:	17ffff41 	b	75e4 <__loadlocale+0x324>
    78e4:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    78e8:	aa1503e0 	mov	x0, x21
    78ec:	91262021 	add	x1, x1, #0x988
    78f0:	d2800062 	mov	x2, #0x3                   	// #3
    78f4:	940017a3 	bl	d780 <strncasecmp>
    78f8:	35ffd940 	cbnz	w0, 7420 <__loadlocale+0x160>
    78fc:	39420fe0 	ldrb	w0, [sp, #131]
    7900:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7904:	91264021 	add	x1, x1, #0x990
    7908:	7100b41f 	cmp	w0, #0x2d
    790c:	910283e0 	add	x0, sp, #0xa0
    7910:	9a801400 	cinc	x0, x0, eq	// eq = none
    7914:	d1007400 	sub	x0, x0, #0x1d
    7918:	9400173a 	bl	d600 <strcasecmp>
    791c:	35ffd820 	cbnz	w0, 7420 <__loadlocale+0x160>
    7920:	aa1503e0 	mov	x0, x21
    7924:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7928:	91266021 	add	x1, x1, #0x998
    792c:	94000395 	bl	8780 <strcpy>
    7930:	f0000002 	adrp	x2, a000 <_free_r+0xe0>
    7934:	b000003b 	adrp	x27, c000 <__b2d+0x40>
    7938:	913d0042 	add	x2, x2, #0xf40
    793c:	913d837b 	add	x27, x27, #0xf60
    7940:	5280007c 	mov	w28, #0x3                   	// #3
    7944:	17ffff02 	b	754c <__loadlocale+0x28c>
    7948:	aa1503e1 	mov	x1, x21
    794c:	91092ac0 	add	x0, x22, #0x24a
    7950:	f90037e2 	str	x2, [sp, #104]
    7954:	9400038b 	bl	8780 <strcpy>
    7958:	f94037e2 	ldr	x2, [sp, #104]
    795c:	a91c8adb 	stp	x27, x2, [x22, #456]
    7960:	aa1503e1 	mov	x1, x21
    7964:	390922dc 	strb	w28, [x22, #584]
    7968:	aa1603e0 	mov	x0, x22
    796c:	94001645 	bl	d280 <__set_ctype>
    7970:	35000138 	cbnz	w24, 7994 <__loadlocale+0x6d4>
    7974:	7100079f 	cmp	w28, #0x1
    7978:	52000339 	eor	w25, w25, #0x1
    797c:	1a9f07e0 	cset	w0, ne	// ne = any
    7980:	6a00033f 	tst	w25, w0
    7984:	54000080 	b.eq	7994 <__loadlocale+0x6d4>  // b.none
    7988:	394203e0 	ldrb	w0, [sp, #128]
    798c:	7101541f 	cmp	w0, #0x55
    7990:	1a9f07f8 	cset	w24, ne	// ne = any
    7994:	7100035f 	cmp	w26, #0x0
    7998:	5a9f0318 	csinv	w24, w24, wzr, eq	// eq = none
    799c:	b901dad8 	str	w24, [x22, #472]
    79a0:	17fffef2 	b	7568 <__loadlocale+0x2a8>
    79a4:	91000718 	add	x24, x24, #0x1
    79a8:	a9046bf9 	stp	x25, x26, [sp, #64]
    79ac:	17fffebb 	b	7498 <__loadlocale+0x1d8>
    79b0:	a90573fb 	stp	x27, x28, [sp, #80]
    79b4:	9100071b 	add	x27, x24, #0x1
    79b8:	aa1b03e0 	mov	x0, x27
    79bc:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    79c0:	52800018 	mov	w24, #0x0                   	// #0
    79c4:	91252021 	add	x1, x1, #0x948
    79c8:	5280003a 	mov	w26, #0x1                   	// #1
    79cc:	9400031d 	bl	8640 <strcmp>
    79d0:	2a0003f9 	mov	w25, w0
    79d4:	35000060 	cbnz	w0, 79e0 <__loadlocale+0x720>
    79d8:	a94573fb 	ldp	x27, x28, [sp, #80]
    79dc:	17fffe7e 	b	73d4 <__loadlocale+0x114>
    79e0:	aa1b03e0 	mov	x0, x27
    79e4:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    79e8:	5280001a 	mov	w26, #0x0                   	// #0
    79ec:	91256021 	add	x1, x1, #0x958
    79f0:	52800039 	mov	w25, #0x1                   	// #1
    79f4:	94000313 	bl	8640 <strcmp>
    79f8:	2a0003f8 	mov	w24, w0
    79fc:	34fffee0 	cbz	w0, 79d8 <__loadlocale+0x718>
    7a00:	aa1b03e0 	mov	x0, x27
    7a04:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7a08:	9125a021 	add	x1, x1, #0x968
    7a0c:	9400030d 	bl	8640 <strcmp>
    7a10:	7100001f 	cmp	w0, #0x0
    7a14:	52800019 	mov	w25, #0x0                   	// #0
    7a18:	a94573fb 	ldp	x27, x28, [sp, #80]
    7a1c:	1a9f17f8 	cset	w24, eq	// eq = none
    7a20:	17fffe6d 	b	73d4 <__loadlocale+0x114>
    7a24:	aa1503e0 	mov	x0, x21
    7a28:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7a2c:	91276021 	add	x1, x1, #0x9d8
    7a30:	94000354 	bl	8780 <strcpy>
    7a34:	17fffeec 	b	75e4 <__loadlocale+0x324>
    7a38:	aa1503e0 	mov	x0, x21
    7a3c:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7a40:	91278021 	add	x1, x1, #0x9e0
    7a44:	9400034f 	bl	8780 <strcpy>
    7a48:	17fffee7 	b	75e4 <__loadlocale+0x324>
    7a4c:	f111941f 	cmp	x0, #0x465
    7a50:	54ffdca0 	b.eq	75e4 <__loadlocale+0x324>  // b.none
    7a54:	d1138800 	sub	x0, x0, #0x4e2
    7a58:	f100201f 	cmp	x0, #0x8
    7a5c:	54ffdc49 	b.ls	75e4 <__loadlocale+0x324>  // b.plast
    7a60:	17fffe70 	b	7420 <__loadlocale+0x160>
    7a64:	f10da81f 	cmp	x0, #0x36a
    7a68:	54ffcdc1 	b.ne	7420 <__loadlocale+0x160>  // b.any
    7a6c:	17fffede 	b	75e4 <__loadlocale+0x324>
	...

0000000000007a80 <__get_locale_env>:
    7a80:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    7a84:	910003fd 	mov	x29, sp
    7a88:	a90153f3 	stp	x19, x20, [sp, #16]
    7a8c:	2a0103f4 	mov	w20, w1
    7a90:	aa0003f3 	mov	x19, x0
    7a94:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7a98:	9128e021 	add	x1, x1, #0xa38
    7a9c:	94000a19 	bl	a300 <_getenv_r>
    7aa0:	b4000060 	cbz	x0, 7aac <__get_locale_env+0x2c>
    7aa4:	39400001 	ldrb	w1, [x0]
    7aa8:	35000241 	cbnz	w1, 7af0 <__get_locale_env+0x70>
    7aac:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7ab0:	913ec021 	add	x1, x1, #0xfb0
    7ab4:	aa1303e0 	mov	x0, x19
    7ab8:	f874d821 	ldr	x1, [x1, w20, sxtw #3]
    7abc:	94000a11 	bl	a300 <_getenv_r>
    7ac0:	b4000060 	cbz	x0, 7acc <__get_locale_env+0x4c>
    7ac4:	39400001 	ldrb	w1, [x0]
    7ac8:	35000141 	cbnz	w1, 7af0 <__get_locale_env+0x70>
    7acc:	b0000041 	adrp	x1, 10000 <_raise_r+0x40>
    7ad0:	aa1303e0 	mov	x0, x19
    7ad4:	91290021 	add	x1, x1, #0xa40
    7ad8:	94000a0a 	bl	a300 <_getenv_r>
    7adc:	b4000060 	cbz	x0, 7ae8 <__get_locale_env+0x68>
    7ae0:	39400001 	ldrb	w1, [x0]
    7ae4:	35000061 	cbnz	w1, 7af0 <__get_locale_env+0x70>
    7ae8:	d0000040 	adrp	x0, 11000 <categories+0x50>
    7aec:	91274000 	add	x0, x0, #0x9d0
    7af0:	a94153f3 	ldp	x19, x20, [sp, #16]
    7af4:	a8c27bfd 	ldp	x29, x30, [sp], #32
    7af8:	d65f03c0 	ret
    7afc:	00000000 	udf	#0

0000000000007b00 <_setlocale_r>:
    7b00:	a9ba7bfd 	stp	x29, x30, [sp, #-96]!
    7b04:	910003fd 	mov	x29, sp
    7b08:	a90153f3 	stp	x19, x20, [sp, #16]
    7b0c:	a9025bf5 	stp	x21, x22, [sp, #32]
    7b10:	a90363f7 	stp	x23, x24, [sp, #48]
    7b14:	aa0003f7 	mov	x23, x0
    7b18:	7100183f 	cmp	w1, #0x6
    7b1c:	54000ca8 	b.hi	7cb0 <_setlocale_r+0x1b0>  // b.pmore
    7b20:	a9046bf9 	stp	x25, x26, [sp, #64]
    7b24:	aa0203f9 	mov	x25, x2
    7b28:	f9002bfb 	str	x27, [sp, #80]
    7b2c:	2a0103fb 	mov	w27, w1
    7b30:	b40012c2 	cbz	x2, 7d88 <_setlocale_r+0x288>
    7b34:	b0001fd6 	adrp	x22, 400000 <__lock___arc4random_mutex>
    7b38:	d0000055 	adrp	x21, 11000 <categories+0x50>
    7b3c:	910dc2d6 	add	x22, x22, #0x370
    7b40:	911d82b5 	add	x21, x21, #0x760
    7b44:	b0001fd8 	adrp	x24, 400000 <__lock___arc4random_mutex>
    7b48:	910d4318 	add	x24, x24, #0x350
    7b4c:	aa1603f3 	mov	x19, x22
    7b50:	aa1503f4 	mov	x20, x21
    7b54:	9103831a 	add	x26, x24, #0xe0
    7b58:	d503201f 	nop
    7b5c:	d503201f 	nop
    7b60:	aa1403e1 	mov	x1, x20
    7b64:	aa1303e0 	mov	x0, x19
    7b68:	91008273 	add	x19, x19, #0x20
    7b6c:	94000305 	bl	8780 <strcpy>
    7b70:	91008294 	add	x20, x20, #0x20
    7b74:	eb1a027f 	cmp	x19, x26
    7b78:	54ffff41 	b.ne	7b60 <_setlocale_r+0x60>  // b.any
    7b7c:	39400320 	ldrb	w0, [x25]
    7b80:	35000640 	cbnz	w0, 7c48 <_setlocale_r+0x148>
    7b84:	3500123b 	cbnz	w27, 7dc8 <_setlocale_r+0x2c8>
    7b88:	aa1603f8 	mov	x24, x22
    7b8c:	52800033 	mov	w19, #0x1                   	// #1
    7b90:	2a1303e1 	mov	w1, w19
    7b94:	aa1703e0 	mov	x0, x23
    7b98:	97ffffba 	bl	7a80 <__get_locale_env>
    7b9c:	aa0003f4 	mov	x20, x0
    7ba0:	97ffea58 	bl	2500 <strlen>
    7ba4:	aa0003e2 	mov	x2, x0
    7ba8:	aa1403e1 	mov	x1, x20
    7bac:	aa1803e0 	mov	x0, x24
    7bb0:	f1007c5f 	cmp	x2, #0x1f
    7bb4:	540007a8 	b.hi	7ca8 <_setlocale_r+0x1a8>  // b.pmore
    7bb8:	11000673 	add	w19, w19, #0x1
    7bbc:	940002f1 	bl	8780 <strcpy>
    7bc0:	91008318 	add	x24, x24, #0x20
    7bc4:	71001e7f 	cmp	w19, #0x7
    7bc8:	54fffe41 	b.ne	7b90 <_setlocale_r+0x90>  // b.any
    7bcc:	b0001fda 	adrp	x26, 400000 <__lock___arc4random_mutex>
    7bd0:	910a435a 	add	x26, x26, #0x290
    7bd4:	d0000059 	adrp	x25, 11000 <categories+0x50>
    7bd8:	aa1a03f8 	mov	x24, x26
    7bdc:	aa1603f4 	mov	x20, x22
    7be0:	911d0339 	add	x25, x25, #0x740
    7be4:	52800033 	mov	w19, #0x1                   	// #1
    7be8:	aa1503e1 	mov	x1, x21
    7bec:	aa1803e0 	mov	x0, x24
    7bf0:	940002e4 	bl	8780 <strcpy>
    7bf4:	aa1403e2 	mov	x2, x20
    7bf8:	2a1303e1 	mov	w1, w19
    7bfc:	aa1903e0 	mov	x0, x25
    7c00:	97fffdb0 	bl	72c0 <__loadlocale>
    7c04:	b4000fc0 	cbz	x0, 7dfc <_setlocale_r+0x2fc>
    7c08:	11000673 	add	w19, w19, #0x1
    7c0c:	91008318 	add	x24, x24, #0x20
    7c10:	910082b5 	add	x21, x21, #0x20
    7c14:	91008294 	add	x20, x20, #0x20
    7c18:	71001e7f 	cmp	w19, #0x7
    7c1c:	54fffe61 	b.ne	7be8 <_setlocale_r+0xe8>  // b.any
    7c20:	f9402bfb 	ldr	x27, [sp, #80]
    7c24:	aa1903e0 	mov	x0, x25
    7c28:	a94153f3 	ldp	x19, x20, [sp, #16]
    7c2c:	d0000041 	adrp	x1, 11000 <categories+0x50>
    7c30:	a9446bf9 	ldp	x25, x26, [sp, #64]
    7c34:	91208021 	add	x1, x1, #0x820
    7c38:	a9425bf5 	ldp	x21, x22, [sp, #32]
    7c3c:	a94363f7 	ldp	x23, x24, [sp, #48]
    7c40:	a8c67bfd 	ldp	x29, x30, [sp], #96
    7c44:	17fffd6f 	b	7200 <__currentlocale>
    7c48:	3400047b 	cbz	w27, 7cd4 <_setlocale_r+0x1d4>
    7c4c:	aa1903e0 	mov	x0, x25
    7c50:	97ffea2c 	bl	2500 <strlen>
    7c54:	f1007c1f 	cmp	x0, #0x1f
    7c58:	54000288 	b.hi	7ca8 <_setlocale_r+0x1a8>  // b.pmore
    7c5c:	d37b7f60 	ubfiz	x0, x27, #5, #32
    7c60:	aa1903e1 	mov	x1, x25
    7c64:	8b000318 	add	x24, x24, x0
    7c68:	aa1803e0 	mov	x0, x24
    7c6c:	940002c5 	bl	8780 <strcpy>
    7c70:	aa1803e2 	mov	x2, x24
    7c74:	d0000054 	adrp	x20, 11000 <categories+0x50>
    7c78:	911d0294 	add	x20, x20, #0x740
    7c7c:	2a1b03e1 	mov	w1, w27
    7c80:	aa1403e0 	mov	x0, x20
    7c84:	97fffd8f 	bl	72c0 <__loadlocale>
    7c88:	d0000041 	adrp	x1, 11000 <categories+0x50>
    7c8c:	aa0003f3 	mov	x19, x0
    7c90:	91208021 	add	x1, x1, #0x820
    7c94:	aa1403e0 	mov	x0, x20
    7c98:	97fffd5a 	bl	7200 <__currentlocale>
    7c9c:	f9402bfb 	ldr	x27, [sp, #80]
    7ca0:	a9446bf9 	ldp	x25, x26, [sp, #64]
    7ca4:	14000006 	b	7cbc <_setlocale_r+0x1bc>
    7ca8:	a9446bf9 	ldp	x25, x26, [sp, #64]
    7cac:	f9402bfb 	ldr	x27, [sp, #80]
    7cb0:	528002d5 	mov	w21, #0x16                  	// #22
    7cb4:	d2800013 	mov	x19, #0x0                   	// #0
    7cb8:	b90002f5 	str	w21, [x23]
    7cbc:	aa1303e0 	mov	x0, x19
    7cc0:	a94153f3 	ldp	x19, x20, [sp, #16]
    7cc4:	a9425bf5 	ldp	x21, x22, [sp, #32]
    7cc8:	a94363f7 	ldp	x23, x24, [sp, #48]
    7ccc:	a8c67bfd 	ldp	x29, x30, [sp], #96
    7cd0:	d65f03c0 	ret
    7cd4:	aa1903e0 	mov	x0, x25
    7cd8:	528005e1 	mov	w1, #0x2f                  	// #47
    7cdc:	94000219 	bl	8540 <strchr>
    7ce0:	aa0003f3 	mov	x19, x0
    7ce4:	b5000060 	cbnz	x0, 7cf0 <_setlocale_r+0x1f0>
    7ce8:	14000064 	b	7e78 <_setlocale_r+0x378>
    7cec:	91000673 	add	x19, x19, #0x1
    7cf0:	39400660 	ldrb	w0, [x19, #1]
    7cf4:	7100bc1f 	cmp	w0, #0x2f
    7cf8:	54ffffa0 	b.eq	7cec <_setlocale_r+0x1ec>  // b.none
    7cfc:	34fffd60 	cbz	w0, 7ca8 <_setlocale_r+0x1a8>
    7d00:	aa1603fa 	mov	x26, x22
    7d04:	52800034 	mov	w20, #0x1                   	// #1
    7d08:	cb190262 	sub	x2, x19, x25
    7d0c:	71007c5f 	cmp	w2, #0x1f
    7d10:	54fffccc 	b.gt	7ca8 <_setlocale_r+0x1a8>
    7d14:	11000442 	add	w2, w2, #0x1
    7d18:	aa1903e1 	mov	x1, x25
    7d1c:	aa1a03e0 	mov	x0, x26
    7d20:	11000694 	add	w20, w20, #0x1
    7d24:	93407c42 	sxtw	x2, w2
    7d28:	94001686 	bl	d740 <strlcpy>
    7d2c:	39400260 	ldrb	w0, [x19]
    7d30:	7100bc1f 	cmp	w0, #0x2f
    7d34:	540000c1 	b.ne	7d4c <_setlocale_r+0x24c>  // b.any
    7d38:	d503201f 	nop
    7d3c:	d503201f 	nop
    7d40:	38401e60 	ldrb	w0, [x19, #1]!
    7d44:	7100bc1f 	cmp	w0, #0x2f
    7d48:	54ffffc0 	b.eq	7d40 <_setlocale_r+0x240>  // b.none
    7d4c:	34000ae0 	cbz	w0, 7ea8 <_setlocale_r+0x3a8>
    7d50:	aa1303e3 	mov	x3, x19
    7d54:	d503201f 	nop
    7d58:	d503201f 	nop
    7d5c:	d503201f 	nop
    7d60:	38401c61 	ldrb	w1, [x3, #1]!
    7d64:	7100bc3f 	cmp	w1, #0x2f
    7d68:	7a401824 	ccmp	w1, #0x0, #0x4, ne	// ne = any
    7d6c:	54ffffa1 	b.ne	7d60 <_setlocale_r+0x260>  // b.any
    7d70:	9100835a 	add	x26, x26, #0x20
    7d74:	71001e9f 	cmp	w20, #0x7
    7d78:	54fff2a0 	b.eq	7bcc <_setlocale_r+0xcc>  // b.none
    7d7c:	aa1303f9 	mov	x25, x19
    7d80:	aa0303f3 	mov	x19, x3
    7d84:	17ffffe1 	b	7d08 <_setlocale_r+0x208>
    7d88:	d37b7f60 	ubfiz	x0, x27, #5, #32
    7d8c:	d0000041 	adrp	x1, 11000 <categories+0x50>
    7d90:	911d0021 	add	x1, x1, #0x740
    7d94:	7100037f 	cmp	w27, #0x0
    7d98:	8b010000 	add	x0, x0, x1
    7d9c:	d0000053 	adrp	x19, 11000 <categories+0x50>
    7da0:	91208273 	add	x19, x19, #0x820
    7da4:	9a800273 	csel	x19, x19, x0, eq	// eq = none
    7da8:	f9402bfb 	ldr	x27, [sp, #80]
    7dac:	aa1303e0 	mov	x0, x19
    7db0:	a9446bf9 	ldp	x25, x26, [sp, #64]
    7db4:	a94153f3 	ldp	x19, x20, [sp, #16]
    7db8:	a9425bf5 	ldp	x21, x22, [sp, #32]
    7dbc:	a94363f7 	ldp	x23, x24, [sp, #48]
    7dc0:	a8c67bfd 	ldp	x29, x30, [sp], #96
    7dc4:	d65f03c0 	ret
    7dc8:	2a1b03e1 	mov	w1, w27
    7dcc:	aa1703e0 	mov	x0, x23
    7dd0:	97ffff2c 	bl	7a80 <__get_locale_env>
    7dd4:	aa0003f3 	mov	x19, x0
    7dd8:	97ffe9ca 	bl	2500 <strlen>
    7ddc:	f1007c1f 	cmp	x0, #0x1f
    7de0:	54fff648 	b.hi	7ca8 <_setlocale_r+0x1a8>  // b.pmore
    7de4:	d37b7f60 	ubfiz	x0, x27, #5, #32
    7de8:	aa1303e1 	mov	x1, x19
    7dec:	8b000318 	add	x24, x24, x0
    7df0:	aa1803e0 	mov	x0, x24
    7df4:	94000263 	bl	8780 <strcpy>
    7df8:	17ffff9e 	b	7c70 <_setlocale_r+0x170>
    7dfc:	b0000040 	adrp	x0, 10000 <_raise_r+0x40>
    7e00:	b94002f5 	ldr	w21, [x23]
    7e04:	9124a018 	add	x24, x0, #0x928
    7e08:	52800034 	mov	w20, #0x1                   	// #1
    7e0c:	6b14027f 	cmp	w19, w20
    7e10:	540000e1 	b.ne	7e2c <_setlocale_r+0x32c>  // b.any
    7e14:	14000016 	b	7e6c <_setlocale_r+0x36c>
    7e18:	11000694 	add	w20, w20, #0x1
    7e1c:	910082d6 	add	x22, x22, #0x20
    7e20:	9100835a 	add	x26, x26, #0x20
    7e24:	6b13029f 	cmp	w20, w19
    7e28:	54000220 	b.eq	7e6c <_setlocale_r+0x36c>  // b.none
    7e2c:	aa1a03e1 	mov	x1, x26
    7e30:	aa1603e0 	mov	x0, x22
    7e34:	94000253 	bl	8780 <strcpy>
    7e38:	aa1603e2 	mov	x2, x22
    7e3c:	2a1403e1 	mov	w1, w20
    7e40:	aa1903e0 	mov	x0, x25
    7e44:	97fffd1f 	bl	72c0 <__loadlocale>
    7e48:	b5fffe80 	cbnz	x0, 7e18 <_setlocale_r+0x318>
    7e4c:	aa1803e1 	mov	x1, x24
    7e50:	aa1603e0 	mov	x0, x22
    7e54:	9400024b 	bl	8780 <strcpy>
    7e58:	aa1603e2 	mov	x2, x22
    7e5c:	2a1403e1 	mov	w1, w20
    7e60:	aa1903e0 	mov	x0, x25
    7e64:	97fffd17 	bl	72c0 <__loadlocale>
    7e68:	17ffffec 	b	7e18 <_setlocale_r+0x318>
    7e6c:	f9402bfb 	ldr	x27, [sp, #80]
    7e70:	a9446bf9 	ldp	x25, x26, [sp, #64]
    7e74:	17ffff90 	b	7cb4 <_setlocale_r+0x1b4>
    7e78:	aa1903e0 	mov	x0, x25
    7e7c:	97ffe9a1 	bl	2500 <strlen>
    7e80:	f1007c1f 	cmp	x0, #0x1f
    7e84:	54fff128 	b.hi	7ca8 <_setlocale_r+0x1a8>  // b.pmore
    7e88:	aa1603f3 	mov	x19, x22
    7e8c:	aa1303e0 	mov	x0, x19
    7e90:	aa1903e1 	mov	x1, x25
    7e94:	91008273 	add	x19, x19, #0x20
    7e98:	9400023a 	bl	8780 <strcpy>
    7e9c:	eb13035f 	cmp	x26, x19
    7ea0:	54ffff61 	b.ne	7e8c <_setlocale_r+0x38c>  // b.any
    7ea4:	17ffff4a 	b	7bcc <_setlocale_r+0xcc>
    7ea8:	d37b7e93 	ubfiz	x19, x20, #5, #32
    7eac:	8b130313 	add	x19, x24, x19
    7eb0:	71001e9f 	cmp	w20, #0x7
    7eb4:	54ffe8c0 	b.eq	7bcc <_setlocale_r+0xcc>  // b.none
    7eb8:	d503201f 	nop
    7ebc:	d503201f 	nop
    7ec0:	d1008261 	sub	x1, x19, #0x20
    7ec4:	aa1303e0 	mov	x0, x19
    7ec8:	11000694 	add	w20, w20, #0x1
    7ecc:	9400022d 	bl	8780 <strcpy>
    7ed0:	91008273 	add	x19, x19, #0x20
    7ed4:	71001e9f 	cmp	w20, #0x7
    7ed8:	54ffff41 	b.ne	7ec0 <_setlocale_r+0x3c0>  // b.any
    7edc:	17ffff3c 	b	7bcc <_setlocale_r+0xcc>

0000000000007ee0 <__locale_mb_cur_max>:
    7ee0:	d0000040 	adrp	x0, 11000 <categories+0x50>
    7ee4:	39662000 	ldrb	w0, [x0, #2440]
    7ee8:	d65f03c0 	ret
	...

0000000000007f00 <setlocale>:
    7f00:	d0000043 	adrp	x3, 11000 <categories+0x50>
    7f04:	aa0103e2 	mov	x2, x1
    7f08:	2a0003e1 	mov	w1, w0
    7f0c:	f9427060 	ldr	x0, [x3, #1248]
    7f10:	17fffefc 	b	7b00 <_setlocale_r>
	...

0000000000007f20 <__localeconv_l>:
    7f20:	9107a000 	add	x0, x0, #0x1e8
    7f24:	d65f03c0 	ret
	...

0000000000007f40 <_localeconv_r>:
    7f40:	d0000040 	adrp	x0, 11000 <categories+0x50>
    7f44:	9124a000 	add	x0, x0, #0x928
    7f48:	d65f03c0 	ret
	...

0000000000007f60 <localeconv>:
    7f60:	d0000040 	adrp	x0, 11000 <categories+0x50>
    7f64:	9124a000 	add	x0, x0, #0x928
    7f68:	d65f03c0 	ret
	...

0000000000007f80 <_close_r>:
    7f80:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    7f84:	910003fd 	mov	x29, sp
    7f88:	a90153f3 	stp	x19, x20, [sp, #16]
    7f8c:	b0001fd4 	adrp	x20, 400000 <__lock___arc4random_mutex>
    7f90:	aa0003f3 	mov	x19, x0
    7f94:	b9043a9f 	str	wzr, [x20, #1080]
    7f98:	2a0103e0 	mov	w0, w1
    7f9c:	97ffe26a 	bl	944 <_close>
    7fa0:	3100041f 	cmn	w0, #0x1
    7fa4:	54000080 	b.eq	7fb4 <_close_r+0x34>  // b.none
    7fa8:	a94153f3 	ldp	x19, x20, [sp, #16]
    7fac:	a8c27bfd 	ldp	x29, x30, [sp], #32
    7fb0:	d65f03c0 	ret
    7fb4:	b9443a81 	ldr	w1, [x20, #1080]
    7fb8:	34ffff81 	cbz	w1, 7fa8 <_close_r+0x28>
    7fbc:	b9000261 	str	w1, [x19]
    7fc0:	a94153f3 	ldp	x19, x20, [sp, #16]
    7fc4:	a8c27bfd 	ldp	x29, x30, [sp], #32
    7fc8:	d65f03c0 	ret
	...

0000000000007fe0 <_reclaim_reent>:
    7fe0:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    7fe4:	d0000041 	adrp	x1, 11000 <categories+0x50>
    7fe8:	910003fd 	mov	x29, sp
    7fec:	a90153f3 	stp	x19, x20, [sp, #16]
    7ff0:	aa0003f4 	mov	x20, x0
    7ff4:	f9427020 	ldr	x0, [x1, #1248]
    7ff8:	eb14001f 	cmp	x0, x20
    7ffc:	54000560 	b.eq	80a8 <_reclaim_reent+0xc8>  // b.none
    8000:	f9403681 	ldr	x1, [x20, #104]
    8004:	b4000261 	cbz	x1, 8050 <_reclaim_reent+0x70>
    8008:	f90013f5 	str	x21, [sp, #32]
    800c:	d2800015 	mov	x21, #0x0                   	// #0
    8010:	f8756833 	ldr	x19, [x1, x21]
    8014:	b4000133 	cbz	x19, 8038 <_reclaim_reent+0x58>
    8018:	d503201f 	nop
    801c:	d503201f 	nop
    8020:	aa1303e1 	mov	x1, x19
    8024:	aa1403e0 	mov	x0, x20
    8028:	f9400273 	ldr	x19, [x19]
    802c:	940007bd 	bl	9f20 <_free_r>
    8030:	b5ffff93 	cbnz	x19, 8020 <_reclaim_reent+0x40>
    8034:	f9403681 	ldr	x1, [x20, #104]
    8038:	910022b5 	add	x21, x21, #0x8
    803c:	f10802bf 	cmp	x21, #0x200
    8040:	54fffe81 	b.ne	8010 <_reclaim_reent+0x30>  // b.any
    8044:	aa1403e0 	mov	x0, x20
    8048:	940007b6 	bl	9f20 <_free_r>
    804c:	f94013f5 	ldr	x21, [sp, #32]
    8050:	f9402a81 	ldr	x1, [x20, #80]
    8054:	b4000061 	cbz	x1, 8060 <_reclaim_reent+0x80>
    8058:	aa1403e0 	mov	x0, x20
    805c:	940007b1 	bl	9f20 <_free_r>
    8060:	f9403293 	ldr	x19, [x20, #96]
    8064:	b40000d3 	cbz	x19, 807c <_reclaim_reent+0x9c>
    8068:	aa1303e1 	mov	x1, x19
    806c:	aa1403e0 	mov	x0, x20
    8070:	f9400273 	ldr	x19, [x19]
    8074:	940007ab 	bl	9f20 <_free_r>
    8078:	b5ffff93 	cbnz	x19, 8068 <_reclaim_reent+0x88>
    807c:	f9403e81 	ldr	x1, [x20, #120]
    8080:	b4000061 	cbz	x1, 808c <_reclaim_reent+0xac>
    8084:	aa1403e0 	mov	x0, x20
    8088:	940007a6 	bl	9f20 <_free_r>
    808c:	f9402681 	ldr	x1, [x20, #72]
    8090:	b40000c1 	cbz	x1, 80a8 <_reclaim_reent+0xc8>
    8094:	aa1403e0 	mov	x0, x20
    8098:	aa0103f0 	mov	x16, x1
    809c:	a94153f3 	ldp	x19, x20, [sp, #16]
    80a0:	a8c37bfd 	ldp	x29, x30, [sp], #48
    80a4:	d61f0200 	br	x16
    80a8:	a94153f3 	ldp	x19, x20, [sp, #16]
    80ac:	a8c37bfd 	ldp	x29, x30, [sp], #48
    80b0:	d65f03c0 	ret
	...

00000000000080c0 <_lseek_r>:
    80c0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    80c4:	910003fd 	mov	x29, sp
    80c8:	a90153f3 	stp	x19, x20, [sp, #16]
    80cc:	90001fd4 	adrp	x20, 400000 <__lock___arc4random_mutex>
    80d0:	aa0003f3 	mov	x19, x0
    80d4:	b9043a9f 	str	wzr, [x20, #1080]
    80d8:	2a0103e0 	mov	w0, w1
    80dc:	aa0203e1 	mov	x1, x2
    80e0:	2a0303e2 	mov	w2, w3
    80e4:	97ffe20f 	bl	920 <_lseek>
    80e8:	b100041f 	cmn	x0, #0x1
    80ec:	54000080 	b.eq	80fc <_lseek_r+0x3c>  // b.none
    80f0:	a94153f3 	ldp	x19, x20, [sp, #16]
    80f4:	a8c27bfd 	ldp	x29, x30, [sp], #32
    80f8:	d65f03c0 	ret
    80fc:	b9443a81 	ldr	w1, [x20, #1080]
    8100:	34ffff81 	cbz	w1, 80f0 <_lseek_r+0x30>
    8104:	b9000261 	str	w1, [x19]
    8108:	a94153f3 	ldp	x19, x20, [sp, #16]
    810c:	a8c27bfd 	ldp	x29, x30, [sp], #32
    8110:	d65f03c0 	ret
	...

0000000000008120 <_read_r>:
    8120:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    8124:	910003fd 	mov	x29, sp
    8128:	a90153f3 	stp	x19, x20, [sp, #16]
    812c:	90001fd4 	adrp	x20, 400000 <__lock___arc4random_mutex>
    8130:	aa0003f3 	mov	x19, x0
    8134:	2a0103e0 	mov	w0, w1
    8138:	aa0203e1 	mov	x1, x2
    813c:	b9043a9f 	str	wzr, [x20, #1080]
    8140:	aa0303e2 	mov	x2, x3
    8144:	97ffe1c7 	bl	860 <_read>
    8148:	93407c01 	sxtw	x1, w0
    814c:	3100041f 	cmn	w0, #0x1
    8150:	540000a0 	b.eq	8164 <_read_r+0x44>  // b.none
    8154:	a94153f3 	ldp	x19, x20, [sp, #16]
    8158:	aa0103e0 	mov	x0, x1
    815c:	a8c27bfd 	ldp	x29, x30, [sp], #32
    8160:	d65f03c0 	ret
    8164:	b9443a80 	ldr	w0, [x20, #1080]
    8168:	34ffff60 	cbz	w0, 8154 <_read_r+0x34>
    816c:	b9000260 	str	w0, [x19]
    8170:	aa0103e0 	mov	x0, x1
    8174:	a94153f3 	ldp	x19, x20, [sp, #16]
    8178:	a8c27bfd 	ldp	x29, x30, [sp], #32
    817c:	d65f03c0 	ret

0000000000008180 <_write_r>:
    8180:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    8184:	910003fd 	mov	x29, sp
    8188:	a90153f3 	stp	x19, x20, [sp, #16]
    818c:	90001fd4 	adrp	x20, 400000 <__lock___arc4random_mutex>
    8190:	aa0003f3 	mov	x19, x0
    8194:	2a0103e0 	mov	w0, w1
    8198:	aa0203e1 	mov	x1, x2
    819c:	b9043a9f 	str	wzr, [x20, #1080]
    81a0:	aa0303e2 	mov	x2, x3
    81a4:	97ffe1c1 	bl	8a8 <_write>
    81a8:	93407c01 	sxtw	x1, w0
    81ac:	3100041f 	cmn	w0, #0x1
    81b0:	540000a0 	b.eq	81c4 <_write_r+0x44>  // b.none
    81b4:	a94153f3 	ldp	x19, x20, [sp, #16]
    81b8:	aa0103e0 	mov	x0, x1
    81bc:	a8c27bfd 	ldp	x29, x30, [sp], #32
    81c0:	d65f03c0 	ret
    81c4:	b9443a80 	ldr	w0, [x20, #1080]
    81c8:	34ffff60 	cbz	w0, 81b4 <_write_r+0x34>
    81cc:	b9000260 	str	w0, [x19]
    81d0:	aa0103e0 	mov	x0, x1
    81d4:	a94153f3 	ldp	x19, x20, [sp, #16]
    81d8:	a8c27bfd 	ldp	x29, x30, [sp], #32
    81dc:	d65f03c0 	ret
	...

0000000000008200 <memchr>:
    8200:	d503245f 	bti	c
    8204:	b4000682 	cbz	x2, 82d4 <memchr+0xd4>
    8208:	52808025 	mov	w5, #0x401                 	// #1025
    820c:	72a80205 	movk	w5, #0x4010, lsl #16
    8210:	4e010c20 	dup	v0.16b, w1
    8214:	927be803 	and	x3, x0, #0xffffffffffffffe0
    8218:	4e040ca5 	dup	v5.4s, w5
    821c:	f2401009 	ands	x9, x0, #0x1f
    8220:	9240104a 	and	x10, x2, #0x1f
    8224:	54000200 	b.eq	8264 <memchr+0x64>  // b.none
    8228:	4cdfa061 	ld1	{v1.16b-v2.16b}, [x3], #32
    822c:	d1008124 	sub	x4, x9, #0x20
    8230:	ab040042 	adds	x2, x2, x4
    8234:	6e208c23 	cmeq	v3.16b, v1.16b, v0.16b
    8238:	6e208c44 	cmeq	v4.16b, v2.16b, v0.16b
    823c:	4e251c63 	and	v3.16b, v3.16b, v5.16b
    8240:	4e251c84 	and	v4.16b, v4.16b, v5.16b
    8244:	4e24bc66 	addp	v6.16b, v3.16b, v4.16b
    8248:	4e26bcc6 	addp	v6.16b, v6.16b, v6.16b
    824c:	4e083cc6 	mov	x6, v6.d[0]
    8250:	d37ff924 	lsl	x4, x9, #1
    8254:	9ac424c6 	lsr	x6, x6, x4
    8258:	9ac420c6 	lsl	x6, x6, x4
    825c:	54000229 	b.ls	82a0 <memchr+0xa0>  // b.plast
    8260:	b50002c6 	cbnz	x6, 82b8 <memchr+0xb8>
    8264:	4cdfa061 	ld1	{v1.16b-v2.16b}, [x3], #32
    8268:	f1008042 	subs	x2, x2, #0x20
    826c:	6e208c23 	cmeq	v3.16b, v1.16b, v0.16b
    8270:	6e208c44 	cmeq	v4.16b, v2.16b, v0.16b
    8274:	540000a9 	b.ls	8288 <memchr+0x88>  // b.plast
    8278:	4ea41c66 	orr	v6.16b, v3.16b, v4.16b
    827c:	4ee6bcc6 	addp	v6.2d, v6.2d, v6.2d
    8280:	4e083cc6 	mov	x6, v6.d[0]
    8284:	b4ffff06 	cbz	x6, 8264 <memchr+0x64>
    8288:	4e251c63 	and	v3.16b, v3.16b, v5.16b
    828c:	4e251c84 	and	v4.16b, v4.16b, v5.16b
    8290:	4e24bc66 	addp	v6.16b, v3.16b, v4.16b
    8294:	4e26bcc6 	addp	v6.16b, v6.16b, v6.16b
    8298:	4e083cc6 	mov	x6, v6.d[0]
    829c:	540000e2 	b.cs	82b8 <memchr+0xb8>  // b.hs, b.nlast
    82a0:	8b090144 	add	x4, x10, x9
    82a4:	92401084 	and	x4, x4, #0x1f
    82a8:	d1008084 	sub	x4, x4, #0x20
    82ac:	cb0407e4 	neg	x4, x4, lsl #1
    82b0:	9ac420c6 	lsl	x6, x6, x4
    82b4:	9ac424c6 	lsr	x6, x6, x4
    82b8:	dac000c6 	rbit	x6, x6
    82bc:	d1008063 	sub	x3, x3, #0x20
    82c0:	f10000df 	cmp	x6, #0x0
    82c4:	dac010c6 	clz	x6, x6
    82c8:	8b460460 	add	x0, x3, x6, lsr #1
    82cc:	9a8003e0 	csel	x0, xzr, x0, eq	// eq = none
    82d0:	d65f03c0 	ret
    82d4:	d2800000 	mov	x0, #0x0                   	// #0
    82d8:	d65f03c0 	ret
	...

0000000000008300 <memcpy>:
    8300:	d503245f 	bti	c
    8304:	8b020024 	add	x4, x1, x2
    8308:	8b020005 	add	x5, x0, x2
    830c:	f102005f 	cmp	x2, #0x80
    8310:	54000788 	b.hi	8400 <memcpy+0x100>  // b.pmore
    8314:	f100805f 	cmp	x2, #0x20
    8318:	540003c8 	b.hi	8390 <memcpy+0x90>  // b.pmore
    831c:	f100405f 	cmp	x2, #0x10
    8320:	540000c3 	b.cc	8338 <memcpy+0x38>  // b.lo, b.ul, b.last
    8324:	a9401c26 	ldp	x6, x7, [x1]
    8328:	a97f348c 	ldp	x12, x13, [x4, #-16]
    832c:	a9001c06 	stp	x6, x7, [x0]
    8330:	a93f34ac 	stp	x12, x13, [x5, #-16]
    8334:	d65f03c0 	ret
    8338:	361800c2 	tbz	w2, #3, 8350 <memcpy+0x50>
    833c:	f9400026 	ldr	x6, [x1]
    8340:	f85f8087 	ldur	x7, [x4, #-8]
    8344:	f9000006 	str	x6, [x0]
    8348:	f81f80a7 	stur	x7, [x5, #-8]
    834c:	d65f03c0 	ret
    8350:	361000c2 	tbz	w2, #2, 8368 <memcpy+0x68>
    8354:	b9400026 	ldr	w6, [x1]
    8358:	b85fc088 	ldur	w8, [x4, #-4]
    835c:	b9000006 	str	w6, [x0]
    8360:	b81fc0a8 	stur	w8, [x5, #-4]
    8364:	d65f03c0 	ret
    8368:	b4000102 	cbz	x2, 8388 <memcpy+0x88>
    836c:	d341fc4e 	lsr	x14, x2, #1
    8370:	39400026 	ldrb	w6, [x1]
    8374:	385ff08a 	ldurb	w10, [x4, #-1]
    8378:	386e6828 	ldrb	w8, [x1, x14]
    837c:	39000006 	strb	w6, [x0]
    8380:	382e6808 	strb	w8, [x0, x14]
    8384:	381ff0aa 	sturb	w10, [x5, #-1]
    8388:	d65f03c0 	ret
    838c:	d503201f 	nop
    8390:	a9401c26 	ldp	x6, x7, [x1]
    8394:	a9412428 	ldp	x8, x9, [x1, #16]
    8398:	a97e2c8a 	ldp	x10, x11, [x4, #-32]
    839c:	a97f348c 	ldp	x12, x13, [x4, #-16]
    83a0:	f101005f 	cmp	x2, #0x40
    83a4:	540000e8 	b.hi	83c0 <memcpy+0xc0>  // b.pmore
    83a8:	a9001c06 	stp	x6, x7, [x0]
    83ac:	a9012408 	stp	x8, x9, [x0, #16]
    83b0:	a93e2caa 	stp	x10, x11, [x5, #-32]
    83b4:	a93f34ac 	stp	x12, x13, [x5, #-16]
    83b8:	d65f03c0 	ret
    83bc:	d503201f 	nop
    83c0:	a9423c2e 	ldp	x14, x15, [x1, #32]
    83c4:	a9434430 	ldp	x16, x17, [x1, #48]
    83c8:	f101805f 	cmp	x2, #0x60
    83cc:	540000a9 	b.ls	83e0 <memcpy+0xe0>  // b.plast
    83d0:	a97c0c82 	ldp	x2, x3, [x4, #-64]
    83d4:	a97d1081 	ldp	x1, x4, [x4, #-48]
    83d8:	a93c0ca2 	stp	x2, x3, [x5, #-64]
    83dc:	a93d10a1 	stp	x1, x4, [x5, #-48]
    83e0:	a9001c06 	stp	x6, x7, [x0]
    83e4:	a9012408 	stp	x8, x9, [x0, #16]
    83e8:	a9023c0e 	stp	x14, x15, [x0, #32]
    83ec:	a9034410 	stp	x16, x17, [x0, #48]
    83f0:	a93e2caa 	stp	x10, x11, [x5, #-32]
    83f4:	a93f34ac 	stp	x12, x13, [x5, #-16]
    83f8:	d65f03c0 	ret
    83fc:	d503201f 	nop
    8400:	cb01000e 	sub	x14, x0, x1
    8404:	b4fffc2e 	cbz	x14, 8388 <memcpy+0x88>
    8408:	eb0201df 	cmp	x14, x2
    840c:	540004a3 	b.cc	84a0 <memcpy+0x1a0>  // b.lo, b.ul, b.last
    8410:	a940342c 	ldp	x12, x13, [x1]
    8414:	92400c0e 	and	x14, x0, #0xf
    8418:	927cec03 	and	x3, x0, #0xfffffffffffffff0
    841c:	cb0e0021 	sub	x1, x1, x14
    8420:	8b0e0042 	add	x2, x2, x14
    8424:	a9411c26 	ldp	x6, x7, [x1, #16]
    8428:	a900340c 	stp	x12, x13, [x0]
    842c:	a9422428 	ldp	x8, x9, [x1, #32]
    8430:	a9432c2a 	ldp	x10, x11, [x1, #48]
    8434:	a9c4342c 	ldp	x12, x13, [x1, #64]!
    8438:	f1024042 	subs	x2, x2, #0x90
    843c:	54000169 	b.ls	8468 <memcpy+0x168>  // b.plast
    8440:	a9011c66 	stp	x6, x7, [x3, #16]
    8444:	a9411c26 	ldp	x6, x7, [x1, #16]
    8448:	a9022468 	stp	x8, x9, [x3, #32]
    844c:	a9422428 	ldp	x8, x9, [x1, #32]
    8450:	a9032c6a 	stp	x10, x11, [x3, #48]
    8454:	a9432c2a 	ldp	x10, x11, [x1, #48]
    8458:	a984346c 	stp	x12, x13, [x3, #64]!
    845c:	a9c4342c 	ldp	x12, x13, [x1, #64]!
    8460:	f1010042 	subs	x2, x2, #0x40
    8464:	54fffee8 	b.hi	8440 <memcpy+0x140>  // b.pmore
    8468:	a97c3c8e 	ldp	x14, x15, [x4, #-64]
    846c:	a9011c66 	stp	x6, x7, [x3, #16]
    8470:	a97d1c86 	ldp	x6, x7, [x4, #-48]
    8474:	a9022468 	stp	x8, x9, [x3, #32]
    8478:	a97e2488 	ldp	x8, x9, [x4, #-32]
    847c:	a9032c6a 	stp	x10, x11, [x3, #48]
    8480:	a97f2c8a 	ldp	x10, x11, [x4, #-16]
    8484:	a904346c 	stp	x12, x13, [x3, #64]
    8488:	a93c3cae 	stp	x14, x15, [x5, #-64]
    848c:	a93d1ca6 	stp	x6, x7, [x5, #-48]
    8490:	a93e24a8 	stp	x8, x9, [x5, #-32]
    8494:	a93f2caa 	stp	x10, x11, [x5, #-16]
    8498:	d65f03c0 	ret
    849c:	d503201f 	nop
    84a0:	a97f348c 	ldp	x12, x13, [x4, #-16]
    84a4:	92400cae 	and	x14, x5, #0xf
    84a8:	cb0e0084 	sub	x4, x4, x14
    84ac:	cb0e0042 	sub	x2, x2, x14
    84b0:	a97f1c86 	ldp	x6, x7, [x4, #-16]
    84b4:	a93f34ac 	stp	x12, x13, [x5, #-16]
    84b8:	a97e2488 	ldp	x8, x9, [x4, #-32]
    84bc:	a97d2c8a 	ldp	x10, x11, [x4, #-48]
    84c0:	a9fc348c 	ldp	x12, x13, [x4, #-64]!
    84c4:	cb0e00a5 	sub	x5, x5, x14
    84c8:	f1020042 	subs	x2, x2, #0x80
    84cc:	54000169 	b.ls	84f8 <memcpy+0x1f8>  // b.plast
    84d0:	a93f1ca6 	stp	x6, x7, [x5, #-16]
    84d4:	a97f1c86 	ldp	x6, x7, [x4, #-16]
    84d8:	a93e24a8 	stp	x8, x9, [x5, #-32]
    84dc:	a97e2488 	ldp	x8, x9, [x4, #-32]
    84e0:	a93d2caa 	stp	x10, x11, [x5, #-48]
    84e4:	a97d2c8a 	ldp	x10, x11, [x4, #-48]
    84e8:	a9bc34ac 	stp	x12, x13, [x5, #-64]!
    84ec:	a9fc348c 	ldp	x12, x13, [x4, #-64]!
    84f0:	f1010042 	subs	x2, x2, #0x40
    84f4:	54fffee8 	b.hi	84d0 <memcpy+0x1d0>  // b.pmore
    84f8:	a9430c22 	ldp	x2, x3, [x1, #48]
    84fc:	a93f1ca6 	stp	x6, x7, [x5, #-16]
    8500:	a9421c26 	ldp	x6, x7, [x1, #32]
    8504:	a93e24a8 	stp	x8, x9, [x5, #-32]
    8508:	a9412428 	ldp	x8, x9, [x1, #16]
    850c:	a93d2caa 	stp	x10, x11, [x5, #-48]
    8510:	a9402c2a 	ldp	x10, x11, [x1]
    8514:	a93c34ac 	stp	x12, x13, [x5, #-64]
    8518:	a9030c02 	stp	x2, x3, [x0, #48]
    851c:	a9021c06 	stp	x6, x7, [x0, #32]
    8520:	a9012408 	stp	x8, x9, [x0, #16]
    8524:	a9002c0a 	stp	x10, x11, [x0]
    8528:	d65f03c0 	ret
	...

0000000000008540 <strchr>:
    8540:	d503245f 	bti	c
    8544:	52818064 	mov	w4, #0xc03                 	// #3075
    8548:	72b80604 	movk	w4, #0xc030, lsl #16
    854c:	4e010c20 	dup	v0.16b, w1
    8550:	927be802 	and	x2, x0, #0xffffffffffffffe0
    8554:	4e040c90 	dup	v16.4s, w4
    8558:	f2401003 	ands	x3, x0, #0x1f
    855c:	4eb08607 	add	v7.4s, v16.4s, v16.4s
    8560:	54000280 	b.eq	85b0 <strchr+0x70>  // b.none
    8564:	4cdfa041 	ld1	{v1.16b-v2.16b}, [x2], #32
    8568:	cb0303e3 	neg	x3, x3
    856c:	4e209823 	cmeq	v3.16b, v1.16b, #0
    8570:	6e208c25 	cmeq	v5.16b, v1.16b, v0.16b
    8574:	4e209844 	cmeq	v4.16b, v2.16b, #0
    8578:	6e208c46 	cmeq	v6.16b, v2.16b, v0.16b
    857c:	6ee71ca3 	bif	v3.16b, v5.16b, v7.16b
    8580:	6ee71cc4 	bif	v4.16b, v6.16b, v7.16b
    8584:	4e301c71 	and	v17.16b, v3.16b, v16.16b
    8588:	4e301c92 	and	v18.16b, v4.16b, v16.16b
    858c:	d37ff863 	lsl	x3, x3, #1
    8590:	4e32be31 	addp	v17.16b, v17.16b, v18.16b
    8594:	92800005 	mov	x5, #0xffffffffffffffff    	// #-1
    8598:	4e32be31 	addp	v17.16b, v17.16b, v18.16b
    859c:	9ac324a3 	lsr	x3, x5, x3
    85a0:	4e083e25 	mov	x5, v17.d[0]
    85a4:	8a2300a3 	bic	x3, x5, x3
    85a8:	b5000243 	cbnz	x3, 85f0 <strchr+0xb0>
    85ac:	d503201f 	nop
    85b0:	4cdfa041 	ld1	{v1.16b-v2.16b}, [x2], #32
    85b4:	6e208c25 	cmeq	v5.16b, v1.16b, v0.16b
    85b8:	6e208c46 	cmeq	v6.16b, v2.16b, v0.16b
    85bc:	6e213ca3 	cmhs	v3.16b, v5.16b, v1.16b
    85c0:	6e223cc4 	cmhs	v4.16b, v6.16b, v2.16b
    85c4:	4ea41c71 	orr	v17.16b, v3.16b, v4.16b
    85c8:	6e31a631 	umaxp	v17.16b, v17.16b, v17.16b
    85cc:	4e083e23 	mov	x3, v17.d[0]
    85d0:	b4ffff03 	cbz	x3, 85b0 <strchr+0x70>
    85d4:	6ee71ca3 	bif	v3.16b, v5.16b, v7.16b
    85d8:	6ee71cc4 	bif	v4.16b, v6.16b, v7.16b
    85dc:	4e301c71 	and	v17.16b, v3.16b, v16.16b
    85e0:	4e301c92 	and	v18.16b, v4.16b, v16.16b
    85e4:	4e32be31 	addp	v17.16b, v17.16b, v18.16b
    85e8:	4e32be31 	addp	v17.16b, v17.16b, v18.16b
    85ec:	4e083e23 	mov	x3, v17.d[0]
    85f0:	dac00063 	rbit	x3, x3
    85f4:	d1008042 	sub	x2, x2, #0x20
    85f8:	dac01063 	clz	x3, x3
    85fc:	f240007f 	tst	x3, #0x1
    8600:	8b430440 	add	x0, x2, x3, lsr #1
    8604:	9a9f0000 	csel	x0, x0, xzr, eq	// eq = none
    8608:	d65f03c0 	ret
	...

0000000000008640 <strcmp>:
    8640:	d503245f 	bti	c
    8644:	cb00002a 	sub	x10, x1, x0
    8648:	b200c3e8 	mov	x8, #0x101010101010101     	// #72340172838076673
    864c:	92400806 	and	x6, x0, #0x7
    8650:	f240095f 	tst	x10, #0x7
    8654:	54000401 	b.ne	86d4 <strcmp+0x94>  // b.any
    8658:	b50002c6 	cbnz	x6, 86b0 <strcmp+0x70>
    865c:	d503201f 	nop
    8660:	f86a6803 	ldr	x3, [x0, x10]
    8664:	f8408402 	ldr	x2, [x0], #8
    8668:	cb080044 	sub	x4, x2, x8
    866c:	b200d846 	orr	x6, x2, #0x7f7f7f7f7f7f7f7f
    8670:	ea260084 	bics	x4, x4, x6
    8674:	fa430040 	ccmp	x2, x3, #0x0, eq	// eq = none
    8678:	54ffff40 	b.eq	8660 <strcmp+0x20>  // b.none
    867c:	ca030045 	eor	x5, x2, x3
    8680:	aa0400a6 	orr	x6, x5, x4
    8684:	dac00cc6 	rev	x6, x6
    8688:	dac00c42 	rev	x2, x2
    868c:	dac00c63 	rev	x3, x3
    8690:	dac010c9 	clz	x9, x6
    8694:	9ac92042 	lsl	x2, x2, x9
    8698:	9ac92063 	lsl	x3, x3, x9
    869c:	d378fc42 	lsr	x2, x2, #56
    86a0:	cb43e040 	sub	x0, x2, x3, lsr #56
    86a4:	d65f03c0 	ret
    86a8:	d503201f 	nop
    86ac:	d503201f 	nop
    86b0:	927df000 	and	x0, x0, #0xfffffffffffffff8
    86b4:	f86a6803 	ldr	x3, [x0, x10]
    86b8:	f8408402 	ldr	x2, [x0], #8
    86bc:	cb010fe9 	neg	x9, x1, lsl #3
    86c0:	92800006 	mov	x6, #0xffffffffffffffff    	// #-1
    86c4:	9ac924c6 	lsr	x6, x6, x9
    86c8:	aa060042 	orr	x2, x2, x6
    86cc:	aa060063 	orr	x3, x3, x6
    86d0:	17ffffe6 	b	8668 <strcmp+0x28>
    86d4:	b4000106 	cbz	x6, 86f4 <strcmp+0xb4>
    86d8:	38401402 	ldrb	w2, [x0], #1
    86dc:	38401423 	ldrb	w3, [x1], #1
    86e0:	7100005f 	cmp	w2, #0x0
    86e4:	7a431040 	ccmp	w2, w3, #0x0, ne	// ne = any
    86e8:	54000421 	b.ne	876c <strcmp+0x12c>  // b.any
    86ec:	f240081f 	tst	x0, #0x7
    86f0:	54ffff41 	b.ne	86d8 <strcmp+0x98>  // b.any
    86f4:	cb010fe9 	neg	x9, x1, lsl #3
    86f8:	927df021 	and	x1, x1, #0xfffffffffffffff8
    86fc:	f8408427 	ldr	x7, [x1], #8
    8700:	9ac92506 	lsr	x6, x8, x9
    8704:	aa0600e7 	orr	x7, x7, x6
    8708:	cb0800e4 	sub	x4, x7, x8
    870c:	b200d8e6 	orr	x6, x7, #0x7f7f7f7f7f7f7f7f
    8710:	ea260084 	bics	x4, x4, x6
    8714:	540001e1 	b.ne	8750 <strcmp+0x110>  // b.any
    8718:	cb000025 	sub	x5, x1, x0
    871c:	d503201f 	nop
    8720:	f8656807 	ldr	x7, [x0, x5]
    8724:	f86a6803 	ldr	x3, [x0, x10]
    8728:	cb0800e4 	sub	x4, x7, x8
    872c:	b200d8e6 	orr	x6, x7, #0x7f7f7f7f7f7f7f7f
    8730:	f8408402 	ldr	x2, [x0], #8
    8734:	ea260084 	bics	x4, x4, x6
    8738:	fa430040 	ccmp	x2, x3, #0x0, eq	// eq = none
    873c:	54ffff20 	b.eq	8720 <strcmp+0xe0>  // b.none
    8740:	9ac92086 	lsl	x6, x4, x9
    8744:	ca030045 	eor	x5, x2, x3
    8748:	aa0600a6 	orr	x6, x5, x6
    874c:	b5fff9c6 	cbnz	x6, 8684 <strcmp+0x44>
    8750:	f9400002 	ldr	x2, [x0]
    8754:	cb0903e9 	neg	x9, x9
    8758:	9ac924e3 	lsr	x3, x7, x9
    875c:	9ac92484 	lsr	x4, x4, x9
    8760:	ca030045 	eor	x5, x2, x3
    8764:	aa0400a6 	orr	x6, x5, x4
    8768:	17ffffc7 	b	8684 <strcmp+0x44>
    876c:	cb030040 	sub	x0, x2, x3
    8770:	d65f03c0 	ret
	...

0000000000008780 <strcpy>:
    8780:	d503245f 	bti	c
    8784:	927cec22 	and	x2, x1, #0xfffffffffffffff0
    8788:	4c407040 	ld1	{v0.16b}, [x2]
    878c:	4e209801 	cmeq	v1.16b, v0.16b, #0
    8790:	d37ef425 	lsl	x5, x1, #2
    8794:	0f0c8422 	shrn	v2.8b, v1.8h, #4
    8798:	9e660044 	fmov	x4, d2
    879c:	9ac52484 	lsr	x4, x4, x5
    87a0:	b5000224 	cbnz	x4, 87e4 <strcpy+0x64>
    87a4:	3cc10c40 	ldr	q0, [x2, #16]!
    87a8:	4e209801 	cmeq	v1.16b, v0.16b, #0
    87ac:	0f0c8422 	shrn	v2.8b, v1.8h, #4
    87b0:	9e660044 	fmov	x4, d2
    87b4:	b4000464 	cbz	x4, 8840 <strcpy+0xc0>
    87b8:	dac00084 	rbit	x4, x4
    87bc:	cb010045 	sub	x5, x2, x1
    87c0:	dac01084 	clz	x4, x4
    87c4:	8b4408a4 	add	x4, x5, x4, lsr #2
    87c8:	36200144 	tbz	w4, #4, 87f0 <strcpy+0x70>
    87cc:	d1003c85 	sub	x5, x4, #0xf
    87d0:	3dc00020 	ldr	q0, [x1]
    87d4:	3ce56821 	ldr	q1, [x1, x5]
    87d8:	3d800000 	str	q0, [x0]
    87dc:	3ca56801 	str	q1, [x0, x5]
    87e0:	d65f03c0 	ret
    87e4:	dac00084 	rbit	x4, x4
    87e8:	dac01084 	clz	x4, x4
    87ec:	d342fc84 	lsr	x4, x4, #2
    87f0:	36180104 	tbz	w4, #3, 8810 <strcpy+0x90>
    87f4:	d1001c85 	sub	x5, x4, #0x7
    87f8:	f9400026 	ldr	x6, [x1]
    87fc:	f8656827 	ldr	x7, [x1, x5]
    8800:	f9000006 	str	x6, [x0]
    8804:	f8256807 	str	x7, [x0, x5]
    8808:	d65f03c0 	ret
    880c:	d503201f 	nop
    8810:	f1000c85 	subs	x5, x4, #0x3
    8814:	540000c3 	b.cc	882c <strcpy+0xac>  // b.lo, b.ul, b.last
    8818:	b9400026 	ldr	w6, [x1]
    881c:	b8656827 	ldr	w7, [x1, x5]
    8820:	b9000006 	str	w6, [x0]
    8824:	b8256807 	str	w7, [x0, x5]
    8828:	d65f03c0 	ret
    882c:	b4000064 	cbz	x4, 8838 <strcpy+0xb8>
    8830:	79400026 	ldrh	w6, [x1]
    8834:	79000006 	strh	w6, [x0]
    8838:	3824681f 	strb	wzr, [x0, x4]
    883c:	d65f03c0 	ret
    8840:	cb000025 	sub	x5, x1, x0
    8844:	3dc00021 	ldr	q1, [x1]
    8848:	cb050043 	sub	x3, x2, x5
    884c:	3d800001 	str	q1, [x0]
    8850:	3c820460 	str	q0, [x3], #32
    8854:	3dc00440 	ldr	q0, [x2, #16]
    8858:	4e209801 	cmeq	v1.16b, v0.16b, #0
    885c:	6e21a422 	umaxp	v2.16b, v1.16b, v1.16b
    8860:	9e660044 	fmov	x4, d2
    8864:	b5000104 	cbnz	x4, 8884 <strcpy+0x104>
    8868:	3c9f0060 	stur	q0, [x3, #-16]
    886c:	3cc20c40 	ldr	q0, [x2, #32]!
    8870:	4e209801 	cmeq	v1.16b, v0.16b, #0
    8874:	6e21a422 	umaxp	v2.16b, v1.16b, v1.16b
    8878:	9e660044 	fmov	x4, d2
    887c:	b4fffea4 	cbz	x4, 8850 <strcpy+0xd0>
    8880:	91004063 	add	x3, x3, #0x10
    8884:	0f0c8422 	shrn	v2.8b, v1.8h, #4
    8888:	9e660044 	fmov	x4, d2
    888c:	d1007c63 	sub	x3, x3, #0x1f
    8890:	dac00084 	rbit	x4, x4
    8894:	dac01084 	clz	x4, x4
    8898:	d342fc84 	lsr	x4, x4, #2
    889c:	8b040063 	add	x3, x3, x4
    88a0:	3ce56860 	ldr	q0, [x3, x5]
    88a4:	3d800060 	str	q0, [x3]
    88a8:	d65f03c0 	ret
	...

00000000000088c0 <frexp>:
    88c0:	9e660002 	fmov	x2, d0
    88c4:	b900001f 	str	wzr, [x0]
    88c8:	12b00204 	mov	w4, #0x7fefffff            	// #2146435071
    88cc:	d360f841 	ubfx	x1, x2, #32, #31
    88d0:	d360fc43 	lsr	x3, x2, #32
    88d4:	6b04003f 	cmp	w1, w4
    88d8:	540002e8 	b.hi	8934 <frexp+0x74>  // b.pmore
    88dc:	2a020022 	orr	w2, w1, w2
    88e0:	340002a2 	cbz	w2, 8934 <frexp+0x74>
    88e4:	52800004 	mov	w4, #0x0                   	// #0
    88e8:	f26c287f 	tst	x3, #0x7ff00000
    88ec:	54000121 	b.ne	8910 <frexp+0x50>  // b.any
    88f0:	d2e86a01 	mov	x1, #0x4350000000000000    	// #4850376798678024192
    88f4:	9e67003f 	fmov	d31, x1
    88f8:	128006a4 	mov	w4, #0xffffffca            	// #-54
    88fc:	1e7f0800 	fmul	d0, d0, d31
    8900:	9e660001 	fmov	x1, d0
    8904:	d360fc21 	lsr	x1, x1, #32
    8908:	2a0103e3 	mov	w3, w1
    890c:	12007821 	and	w1, w1, #0x7fffffff
    8910:	9e660002 	fmov	x2, d0
    8914:	12015063 	and	w3, w3, #0x800fffff
    8918:	13147c21 	asr	w1, w1, #20
    891c:	320b2063 	orr	w3, w3, #0x3fe00000
    8920:	510ff821 	sub	w1, w1, #0x3fe
    8924:	0b040021 	add	w1, w1, w4
    8928:	b9000001 	str	w1, [x0]
    892c:	b3607c62 	bfi	x2, x3, #32, #32
    8930:	9e670040 	fmov	d0, x2
    8934:	d65f03c0 	ret
	...

0000000000008940 <quorem>:
    8940:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    8944:	910003fd 	mov	x29, sp
    8948:	a90153f3 	stp	x19, x20, [sp, #16]
    894c:	a90363f7 	stp	x23, x24, [sp, #48]
    8950:	aa0003f8 	mov	x24, x0
    8954:	b9401434 	ldr	w20, [x1, #20]
    8958:	b9401400 	ldr	w0, [x0, #20]
    895c:	6b14001f 	cmp	w0, w20
    8960:	54000b8b 	b.lt	8ad0 <quorem+0x190>  // b.tstop
    8964:	51000694 	sub	w20, w20, #0x1
    8968:	91006033 	add	x19, x1, #0x18
    896c:	91006317 	add	x23, x24, #0x18
    8970:	a9025bf5 	stp	x21, x22, [sp, #32]
    8974:	937e7e8a 	sbfiz	x10, x20, #2, #32
    8978:	8b0a0276 	add	x22, x19, x10
    897c:	8b0a02e8 	add	x8, x23, x10
    8980:	b86a6a60 	ldr	w0, [x19, x10]
    8984:	b86a6ae2 	ldr	w2, [x23, x10]
    8988:	11000400 	add	w0, w0, #0x1
    898c:	1ac00855 	udiv	w21, w2, w0
    8990:	6b00005f 	cmp	w2, w0
    8994:	540004c3 	b.cc	8a2c <quorem+0xec>  // b.lo, b.ul, b.last
    8998:	aa1303e7 	mov	x7, x19
    899c:	aa1703e6 	mov	x6, x23
    89a0:	52800009 	mov	w9, #0x0                   	// #0
    89a4:	52800000 	mov	w0, #0x0                   	// #0
    89a8:	b84044e3 	ldr	w3, [x7], #4
    89ac:	b94000c4 	ldr	w4, [x6]
    89b0:	12003c65 	and	w5, w3, #0xffff
    89b4:	53107c63 	lsr	w3, w3, #16
    89b8:	12003c82 	and	w2, w4, #0xffff
    89bc:	1b1524a5 	madd	w5, w5, w21, w9
    89c0:	53107ca9 	lsr	w9, w5, #16
    89c4:	4b252042 	sub	w2, w2, w5, uxth
    89c8:	0b000042 	add	w2, w2, w0
    89cc:	12003c40 	and	w0, w2, #0xffff
    89d0:	1b152463 	madd	w3, w3, w21, w9
    89d4:	13107c42 	asr	w2, w2, #16
    89d8:	4b232042 	sub	w2, w2, w3, uxth
    89dc:	53107c69 	lsr	w9, w3, #16
    89e0:	0b444042 	add	w2, w2, w4, lsr #16
    89e4:	2a024000 	orr	w0, w0, w2, lsl #16
    89e8:	b80044c0 	str	w0, [x6], #4
    89ec:	13107c40 	asr	w0, w2, #16
    89f0:	eb0702df 	cmp	x22, x7
    89f4:	54fffda2 	b.cs	89a8 <quorem+0x68>  // b.hs, b.nlast
    89f8:	b86a6ae0 	ldr	w0, [x23, x10]
    89fc:	35000180 	cbnz	w0, 8a2c <quorem+0xec>
    8a00:	d1001100 	sub	x0, x8, #0x4
    8a04:	eb0002ff 	cmp	x23, x0
    8a08:	540000a3 	b.cc	8a1c <quorem+0xdc>  // b.lo, b.ul, b.last
    8a0c:	14000007 	b	8a28 <quorem+0xe8>
    8a10:	51000694 	sub	w20, w20, #0x1
    8a14:	eb0002ff 	cmp	x23, x0
    8a18:	54000082 	b.cs	8a28 <quorem+0xe8>  // b.hs, b.nlast
    8a1c:	b9400002 	ldr	w2, [x0]
    8a20:	d1001000 	sub	x0, x0, #0x4
    8a24:	34ffff62 	cbz	w2, 8a10 <quorem+0xd0>
    8a28:	b9001714 	str	w20, [x24, #20]
    8a2c:	aa1803e0 	mov	x0, x24
    8a30:	94000ca4 	bl	bcc0 <__mcmp>
    8a34:	37f80420 	tbnz	w0, #31, 8ab8 <quorem+0x178>
    8a38:	aa1703e4 	mov	x4, x23
    8a3c:	52800000 	mov	w0, #0x0                   	// #0
    8a40:	b8404663 	ldr	w3, [x19], #4
    8a44:	b9400082 	ldr	w2, [x4]
    8a48:	12003c41 	and	w1, w2, #0xffff
    8a4c:	4b232021 	sub	w1, w1, w3, uxth
    8a50:	0b000021 	add	w1, w1, w0
    8a54:	12003c20 	and	w0, w1, #0xffff
    8a58:	13107c21 	asr	w1, w1, #16
    8a5c:	4b434023 	sub	w3, w1, w3, lsr #16
    8a60:	0b424061 	add	w1, w3, w2, lsr #16
    8a64:	2a014000 	orr	w0, w0, w1, lsl #16
    8a68:	b8004480 	str	w0, [x4], #4
    8a6c:	13107c20 	asr	w0, w1, #16
    8a70:	eb1302df 	cmp	x22, x19
    8a74:	54fffe62 	b.cs	8a40 <quorem+0x100>  // b.hs, b.nlast
    8a78:	937e7e81 	sbfiz	x1, x20, #2, #32
    8a7c:	8b0102e0 	add	x0, x23, x1
    8a80:	b8616ae1 	ldr	w1, [x23, x1]
    8a84:	35000181 	cbnz	w1, 8ab4 <quorem+0x174>
    8a88:	d1001000 	sub	x0, x0, #0x4
    8a8c:	eb17001f 	cmp	x0, x23
    8a90:	540000a8 	b.hi	8aa4 <quorem+0x164>  // b.pmore
    8a94:	14000007 	b	8ab0 <quorem+0x170>
    8a98:	51000694 	sub	w20, w20, #0x1
    8a9c:	eb0002ff 	cmp	x23, x0
    8aa0:	54000082 	b.cs	8ab0 <quorem+0x170>  // b.hs, b.nlast
    8aa4:	b9400001 	ldr	w1, [x0]
    8aa8:	d1001000 	sub	x0, x0, #0x4
    8aac:	34ffff61 	cbz	w1, 8a98 <quorem+0x158>
    8ab0:	b9001714 	str	w20, [x24, #20]
    8ab4:	110006b5 	add	w21, w21, #0x1
    8ab8:	2a1503e0 	mov	w0, w21
    8abc:	a9425bf5 	ldp	x21, x22, [sp, #32]
    8ac0:	a94153f3 	ldp	x19, x20, [sp, #16]
    8ac4:	a94363f7 	ldp	x23, x24, [sp, #48]
    8ac8:	a8c47bfd 	ldp	x29, x30, [sp], #64
    8acc:	d65f03c0 	ret
    8ad0:	a94153f3 	ldp	x19, x20, [sp, #16]
    8ad4:	52800000 	mov	w0, #0x0                   	// #0
    8ad8:	a94363f7 	ldp	x23, x24, [sp, #48]
    8adc:	a8c47bfd 	ldp	x29, x30, [sp], #64
    8ae0:	d65f03c0 	ret
	...

0000000000008b00 <_dtoa_r>:
    8b00:	a9b47bfd 	stp	x29, x30, [sp, #-192]!
    8b04:	910003fd 	mov	x29, sp
    8b08:	a90153f3 	stp	x19, x20, [sp, #16]
    8b0c:	aa0003f3 	mov	x19, x0
    8b10:	aa0403f4 	mov	x20, x4
    8b14:	a9025bf5 	stp	x21, x22, [sp, #32]
    8b18:	a90363f7 	stp	x23, x24, [sp, #48]
    8b1c:	2a0103f7 	mov	w23, w1
    8b20:	aa0503f8 	mov	x24, x5
    8b24:	a90573fb 	stp	x27, x28, [sp, #80]
    8b28:	9e66001c 	fmov	x28, d0
    8b2c:	6d063fee 	stp	d14, d15, [sp, #96]
    8b30:	1e60400f 	fmov	d15, d0
    8b34:	f9402806 	ldr	x6, [x0, #80]
    8b38:	b9007be2 	str	w2, [sp, #120]
    8b3c:	f90043e3 	str	x3, [sp, #128]
    8b40:	b4000106 	cbz	x6, 8b60 <_dtoa_r+0x60>
    8b44:	b9405803 	ldr	w3, [x0, #88]
    8b48:	52800022 	mov	w2, #0x1                   	// #1
    8b4c:	aa0603e1 	mov	x1, x6
    8b50:	1ac32042 	lsl	w2, w2, w3
    8b54:	290108c3 	stp	w3, w2, [x6, #8]
    8b58:	940009f2 	bl	b320 <_Bfree>
    8b5c:	f9002a7f 	str	xzr, [x19, #80]
    8b60:	9e6601e0 	fmov	x0, d15
    8b64:	1e6041ee 	fmov	d14, d15
    8b68:	52800001 	mov	w1, #0x0                   	// #0
    8b6c:	d360fc00 	lsr	x0, x0, #32
    8b70:	2a0003f5 	mov	w21, w0
    8b74:	36f800a0 	tbz	w0, #31, 8b88 <_dtoa_r+0x88>
    8b78:	12007815 	and	w21, w0, #0x7fffffff
    8b7c:	52800021 	mov	w1, #0x1                   	// #1
    8b80:	b3607ebc 	bfi	x28, x21, #32, #32
    8b84:	9e67038e 	fmov	d14, x28
    8b88:	120c2aa2 	and	w2, w21, #0x7ff00000
    8b8c:	b9000281 	str	w1, [x20]
    8b90:	52affe00 	mov	w0, #0x7ff00000            	// #2146435072
    8b94:	6b00005f 	cmp	w2, w0
    8b98:	54000be0 	b.eq	8d14 <_dtoa_r+0x214>  // b.none
    8b9c:	1e6021c8 	fcmp	d14, #0.0
    8ba0:	54000241 	b.ne	8be8 <_dtoa_r+0xe8>  // b.any
    8ba4:	f94043e1 	ldr	x1, [sp, #128]
    8ba8:	52800020 	mov	w0, #0x1                   	// #1
    8bac:	b9000020 	str	w0, [x1]
    8bb0:	b4000098 	cbz	x24, 8bc0 <_dtoa_r+0xc0>
    8bb4:	90000040 	adrp	x0, 10000 <_raise_r+0x40>
    8bb8:	91244400 	add	x0, x0, #0x911
    8bbc:	f9000300 	str	x0, [x24]
    8bc0:	90000056 	adrp	x22, 10000 <_raise_r+0x40>
    8bc4:	912442d6 	add	x22, x22, #0x910
    8bc8:	a94153f3 	ldp	x19, x20, [sp, #16]
    8bcc:	aa1603e0 	mov	x0, x22
    8bd0:	a9425bf5 	ldp	x21, x22, [sp, #32]
    8bd4:	a94363f7 	ldp	x23, x24, [sp, #48]
    8bd8:	a94573fb 	ldp	x27, x28, [sp, #80]
    8bdc:	6d463fee 	ldp	d14, d15, [sp, #96]
    8be0:	a8cc7bfd 	ldp	x29, x30, [sp], #192
    8be4:	d65f03c0 	ret
    8be8:	1e6041c0 	fmov	d0, d14
    8bec:	9102e3e2 	add	x2, sp, #0xb8
    8bf0:	9102f3e1 	add	x1, sp, #0xbc
    8bf4:	aa1303e0 	mov	x0, x19
    8bf8:	a9046bf9 	stp	x25, x26, [sp, #64]
    8bfc:	94000d41 	bl	c100 <__d2b>
    8c00:	aa0003f4 	mov	x20, x0
    8c04:	b940bbe2 	ldr	w2, [sp, #184]
    8c08:	53147ea0 	lsr	w0, w21, #20
    8c0c:	35000ac0 	cbnz	w0, 8d64 <_dtoa_r+0x264>
    8c10:	b940bfe1 	ldr	w1, [sp, #188]
    8c14:	9e6601e0 	fmov	x0, d15
    8c18:	0b010041 	add	w1, w2, w1
    8c1c:	1110c823 	add	w3, w1, #0x432
    8c20:	7100807f 	cmp	w3, #0x20
    8c24:	540033ad 	b.le	9298 <_dtoa_r+0x798>
    8c28:	11104825 	add	w5, w1, #0x412
    8c2c:	52800804 	mov	w4, #0x40                  	// #64
    8c30:	4b030083 	sub	w3, w4, w3
    8c34:	1ac52400 	lsr	w0, w0, w5
    8c38:	1ac322b5 	lsl	w21, w21, w3
    8c3c:	2a0002a0 	orr	w0, w21, w0
    8c40:	1e63001f 	ucvtf	d31, w0
    8c44:	51000420 	sub	w0, w1, #0x1
    8c48:	52bfc203 	mov	w3, #0xfe100000            	// #-32505856
    8c4c:	52800035 	mov	w21, #0x1                   	// #1
    8c50:	9e6603e1 	fmov	x1, d31
    8c54:	d360fc21 	lsr	x1, x1, #32
    8c58:	0b030021 	add	w1, w1, w3
    8c5c:	4e0c1c3f 	mov	v31.s[1], w1
    8c60:	90000043 	adrp	x3, 10000 <_raise_r+0x40>
    8c64:	1e6f101a 	fmov	d26, #1.500000000000000000e+00
    8c68:	90000041 	adrp	x1, 10000 <_raise_r+0x40>
    8c6c:	fd47f47b 	ldr	d27, [x3, #4072]
    8c70:	90000043 	adrp	x3, 10000 <_raise_r+0x40>
    8c74:	1e62001c 	scvtf	d28, w0
    8c78:	fd47fc3d 	ldr	d29, [x1, #4088]
    8c7c:	1e7a3bff 	fsub	d31, d31, d26
    8c80:	fd47f87e 	ldr	d30, [x3, #4080]
    8c84:	1f5b7bff 	fmadd	d31, d31, d27, d30
    8c88:	1f5d7f9f 	fmadd	d31, d28, d29, d31
    8c8c:	1e6023f8 	fcmpe	d31, #0.0
    8c90:	1e7803fa 	fcvtzs	w26, d31
    8c94:	54001ba4 	b.mi	9008 <_dtoa_r+0x508>  // b.first
    8c98:	4b000040 	sub	w0, w2, w0
    8c9c:	51000405 	sub	w5, w0, #0x1
    8ca0:	71005b5f 	cmp	w26, #0x16
    8ca4:	540007c8 	b.hi	8d9c <_dtoa_r+0x29c>  // b.pmore
    8ca8:	b0000042 	adrp	x2, 11000 <categories+0x50>
    8cac:	9104c042 	add	x2, x2, #0x130
    8cb0:	fc7ad85f 	ldr	d31, [x2, w26, sxtw #3]
    8cb4:	1e6e23f0 	fcmpe	d31, d14
    8cb8:	54002eac 	b.gt	928c <_dtoa_r+0x78c>
    8cbc:	7100001f 	cmp	w0, #0x0
    8cc0:	5400682d 	b.le	99c4 <_dtoa_r+0xec4>
    8cc4:	0b1a00a5 	add	w5, w5, w26
    8cc8:	b9008bff 	str	wzr, [sp, #136]
    8ccc:	b90093ff 	str	wzr, [sp, #144]
    8cd0:	b900a3fa 	str	w26, [sp, #160]
    8cd4:	5280001b 	mov	w27, #0x0                   	// #0
    8cd8:	710026ff 	cmp	w23, #0x9
    8cdc:	54000788 	b.hi	8dcc <_dtoa_r+0x2cc>  // b.pmore
    8ce0:	710016ff 	cmp	w23, #0x5
    8ce4:	540019cd 	b.le	901c <_dtoa_r+0x51c>
    8ce8:	510012f7 	sub	w23, w23, #0x4
    8cec:	52800019 	mov	w25, #0x0                   	// #0
    8cf0:	710012ff 	cmp	w23, #0x4
    8cf4:	54007400 	b.eq	9b74 <_dtoa_r+0x1074>  // b.none
    8cf8:	710016ff 	cmp	w23, #0x5
    8cfc:	540037a0 	b.eq	93f0 <_dtoa_r+0x8f0>  // b.none
    8d00:	71000aff 	cmp	w23, #0x2
    8d04:	54007640 	b.eq	9bcc <_dtoa_r+0x10cc>  // b.none
    8d08:	52800077 	mov	w23, #0x3                   	// #3
    8d0c:	b900abff 	str	wzr, [sp, #168]
    8d10:	140000cd 	b	9044 <_dtoa_r+0x544>
    8d14:	f94043e1 	ldr	x1, [sp, #128]
    8d18:	5284e1e0 	mov	w0, #0x270f                	// #9999
    8d1c:	b9000020 	str	w0, [x1]
    8d20:	9e6601c0 	fmov	x0, d14
    8d24:	f240cc1f 	tst	x0, #0xfffffffffffff
    8d28:	540002c1 	b.ne	8d80 <_dtoa_r+0x280>  // b.any
    8d2c:	90000056 	adrp	x22, 10000 <_raise_r+0x40>
    8d30:	b40069f8 	cbz	x24, 9a6c <_dtoa_r+0xf6c>
    8d34:	912aa2d6 	add	x22, x22, #0xaa8
    8d38:	90000040 	adrp	x0, 10000 <_raise_r+0x40>
    8d3c:	912ac000 	add	x0, x0, #0xab0
    8d40:	f9000300 	str	x0, [x24]
    8d44:	a94153f3 	ldp	x19, x20, [sp, #16]
    8d48:	aa1603e0 	mov	x0, x22
    8d4c:	a9425bf5 	ldp	x21, x22, [sp, #32]
    8d50:	a94363f7 	ldp	x23, x24, [sp, #48]
    8d54:	a94573fb 	ldp	x27, x28, [sp, #80]
    8d58:	6d463fee 	ldp	d14, d15, [sp, #96]
    8d5c:	a8cc7bfd 	ldp	x29, x30, [sp], #192
    8d60:	d65f03c0 	ret
    8d64:	9e6601c1 	fmov	x1, d14
    8d68:	1e6041df 	fmov	d31, d14
    8d6c:	510ffc00 	sub	w0, w0, #0x3ff
    8d70:	52800015 	mov	w21, #0x0                   	// #0
    8d74:	d360cc21 	ubfx	x1, x1, #32, #20
    8d78:	320c2421 	orr	w1, w1, #0x3ff00000
    8d7c:	17ffffb8 	b	8c5c <_dtoa_r+0x15c>
    8d80:	90000056 	adrp	x22, 10000 <_raise_r+0x40>
    8d84:	b4006798 	cbz	x24, 9a74 <_dtoa_r+0xf74>
    8d88:	90000040 	adrp	x0, 10000 <_raise_r+0x40>
    8d8c:	912ae2d6 	add	x22, x22, #0xab8
    8d90:	912aec00 	add	x0, x0, #0xabb
    8d94:	f9000300 	str	x0, [x24]
    8d98:	17ffffeb 	b	8d44 <_dtoa_r+0x244>
    8d9c:	52800021 	mov	w1, #0x1                   	// #1
    8da0:	b90093e1 	str	w1, [sp, #144]
    8da4:	b9008bff 	str	wzr, [sp, #136]
    8da8:	37f81205 	tbnz	w5, #31, 8fe8 <_dtoa_r+0x4e8>
    8dac:	36f8129a 	tbz	w26, #31, 8ffc <_dtoa_r+0x4fc>
    8db0:	b9408be0 	ldr	w0, [sp, #136]
    8db4:	4b1a03fb 	neg	w27, w26
    8db8:	b900a3ff 	str	wzr, [sp, #160]
    8dbc:	4b1a0000 	sub	w0, w0, w26
    8dc0:	b9008be0 	str	w0, [sp, #136]
    8dc4:	710026ff 	cmp	w23, #0x9
    8dc8:	54fff8c9 	b.ls	8ce0 <_dtoa_r+0x1e0>  // b.plast
    8dcc:	52800017 	mov	w23, #0x0                   	// #0
    8dd0:	b9005a7f 	str	wzr, [x19, #88]
    8dd4:	aa1303e0 	mov	x0, x19
    8dd8:	52800001 	mov	w1, #0x0                   	// #0
    8ddc:	b9007be5 	str	w5, [sp, #120]
    8de0:	94000928 	bl	b280 <_Balloc>
    8de4:	aa0003f6 	mov	x22, x0
    8de8:	b9407be5 	ldr	w5, [sp, #120]
    8dec:	b4007860 	cbz	x0, 9cf8 <_dtoa_r+0x11f8>
    8df0:	b940bfe0 	ldr	w0, [sp, #188]
    8df4:	f9002a76 	str	x22, [x19, #80]
    8df8:	7100001f 	cmp	w0, #0x0
    8dfc:	7a4eab40 	ccmp	w26, #0xe, #0x0, ge	// ge = tcont
    8e00:	54006ead 	b.le	9bd4 <_dtoa_r+0x10d4>
    8e04:	35002df5 	cbnz	w21, 93c0 <_dtoa_r+0x8c0>
    8e08:	b940bbe0 	ldr	w0, [sp, #184]
    8e0c:	528006c3 	mov	w3, #0x36                  	// #54
    8e10:	12800015 	mov	w21, #0xffffffff            	// #-1
    8e14:	b9007bff 	str	wzr, [sp, #120]
    8e18:	4b000063 	sub	w3, w3, w0
    8e1c:	b9408be0 	ldr	w0, [sp, #136]
    8e20:	0b0300a5 	add	w5, w5, w3
    8e24:	b9009bf5 	str	w21, [sp, #152]
    8e28:	0b030003 	add	w3, w0, w3
    8e2c:	b900a7fb 	str	w27, [sp, #164]
    8e30:	52800021 	mov	w1, #0x1                   	// #1
    8e34:	aa1303e0 	mov	x0, x19
    8e38:	291517e3 	stp	w3, w5, [sp, #168]
    8e3c:	94000a41 	bl	b740 <__i2b>
    8e40:	b9408be1 	ldr	w1, [sp, #136]
    8e44:	aa0003f9 	mov	x25, x0
    8e48:	295517e3 	ldp	w3, w5, [sp, #168]
    8e4c:	7100003f 	cmp	w1, #0x0
    8e50:	7a4018a4 	ccmp	w5, #0x0, #0x4, ne	// ne = any
    8e54:	54005ccc 	b.gt	99ec <_dtoa_r+0xeec>
    8e58:	35005dbb 	cbnz	w27, 9a0c <_dtoa_r+0xf0c>
    8e5c:	b940a3e0 	ldr	w0, [sp, #160]
    8e60:	b900a7e0 	str	w0, [sp, #164]
    8e64:	aa1303e0 	mov	x0, x19
    8e68:	52800021 	mov	w1, #0x1                   	// #1
    8e6c:	291517e3 	stp	w3, w5, [sp, #168]
    8e70:	94000a34 	bl	b740 <__i2b>
    8e74:	aa0003fb 	mov	x27, x0
    8e78:	b940a3e0 	ldr	w0, [sp, #160]
    8e7c:	295517e3 	ldp	w3, w5, [sp, #168]
    8e80:	35005fe0 	cbnz	w0, 9a7c <_dtoa_r+0xf7c>
    8e84:	710006ff 	cmp	w23, #0x1
    8e88:	54003cac 	b.gt	961c <_dtoa_r+0xb1c>
    8e8c:	f240cf9f 	tst	x28, #0xfffffffffffff
    8e90:	54003c61 	b.ne	961c <_dtoa_r+0xb1c>  // b.any
    8e94:	d360ff80 	lsr	x0, x28, #32
    8e98:	f26c281f 	tst	x0, #0x7ff00000
    8e9c:	54003c00 	b.eq	961c <_dtoa_r+0xb1c>  // b.none
    8ea0:	11000463 	add	w3, w3, #0x1
    8ea4:	110004a5 	add	w5, w5, #0x1
    8ea8:	52800020 	mov	w0, #0x1                   	// #1
    8eac:	291403e0 	stp	w0, w0, [sp, #160]
    8eb0:	0b050000 	add	w0, w0, w5
    8eb4:	72001000 	ands	w0, w0, #0x1f
    8eb8:	540031c0 	b.eq	94f0 <_dtoa_r+0x9f0>  // b.none
    8ebc:	52800401 	mov	w1, #0x20                  	// #32
    8ec0:	4b000021 	sub	w1, w1, w0
    8ec4:	7100103f 	cmp	w1, #0x4
    8ec8:	540054ed 	b.le	9964 <_dtoa_r+0xe64>
    8ecc:	52800381 	mov	w1, #0x1c                  	// #28
    8ed0:	4b000020 	sub	w0, w1, w0
    8ed4:	b9408be1 	ldr	w1, [sp, #136]
    8ed8:	0b000063 	add	w3, w3, w0
    8edc:	0b0000a5 	add	w5, w5, w0
    8ee0:	0b000021 	add	w1, w1, w0
    8ee4:	b9008be1 	str	w1, [sp, #136]
    8ee8:	7100007f 	cmp	w3, #0x0
    8eec:	5400010d 	b.le	8f0c <_dtoa_r+0x40c>
    8ef0:	aa1403e1 	mov	x1, x20
    8ef4:	2a0303e2 	mov	w2, w3
    8ef8:	aa1303e0 	mov	x0, x19
    8efc:	b900abe5 	str	w5, [sp, #168]
    8f00:	94000b10 	bl	bb40 <__lshift>
    8f04:	aa0003f4 	mov	x20, x0
    8f08:	b940abe5 	ldr	w5, [sp, #168]
    8f0c:	710000bf 	cmp	w5, #0x0
    8f10:	540000cd 	b.le	8f28 <_dtoa_r+0x428>
    8f14:	aa1b03e1 	mov	x1, x27
    8f18:	2a0503e2 	mov	w2, w5
    8f1c:	aa1303e0 	mov	x0, x19
    8f20:	94000b08 	bl	bb40 <__lshift>
    8f24:	aa0003fb 	mov	x27, x0
    8f28:	b94093e0 	ldr	w0, [sp, #144]
    8f2c:	71000aff 	cmp	w23, #0x2
    8f30:	1a9fd7e4 	cset	w4, gt
    8f34:	35003160 	cbnz	w0, 9560 <_dtoa_r+0xa60>
    8f38:	710002bf 	cmp	w21, #0x0
    8f3c:	7a40d884 	ccmp	w4, #0x0, #0x4, le
    8f40:	54001c80 	b.eq	92d0 <_dtoa_r+0x7d0>  // b.none
    8f44:	35003075 	cbnz	w21, 9550 <_dtoa_r+0xa50>
    8f48:	52800003 	mov	w3, #0x0                   	// #0
    8f4c:	528000a2 	mov	w2, #0x5                   	// #5
    8f50:	aa1b03e1 	mov	x1, x27
    8f54:	aa1303e0 	mov	x0, x19
    8f58:	940008fa 	bl	b340 <__multadd>
    8f5c:	aa0003fb 	mov	x27, x0
    8f60:	aa1b03e1 	mov	x1, x27
    8f64:	aa1403e0 	mov	x0, x20
    8f68:	94000b56 	bl	bcc0 <__mcmp>
    8f6c:	7100001f 	cmp	w0, #0x0
    8f70:	54002f0d 	b.le	9550 <_dtoa_r+0xa50>
    8f74:	aa1603f7 	mov	x23, x22
    8f78:	1100075c 	add	w28, w26, #0x1
    8f7c:	52800620 	mov	w0, #0x31                  	// #49
    8f80:	380016e0 	strb	w0, [x23], #1
    8f84:	aa1b03e1 	mov	x1, x27
    8f88:	aa1303e0 	mov	x0, x19
    8f8c:	1100079c 	add	w28, w28, #0x1
    8f90:	940008e4 	bl	b320 <_Bfree>
    8f94:	b4000099 	cbz	x25, 8fa4 <_dtoa_r+0x4a4>
    8f98:	aa1903e1 	mov	x1, x25
    8f9c:	aa1303e0 	mov	x0, x19
    8fa0:	940008e0 	bl	b320 <_Bfree>
    8fa4:	aa1303e0 	mov	x0, x19
    8fa8:	aa1403e1 	mov	x1, x20
    8fac:	940008dd 	bl	b320 <_Bfree>
    8fb0:	390002ff 	strb	wzr, [x23]
    8fb4:	f94043e0 	ldr	x0, [sp, #128]
    8fb8:	b900001c 	str	w28, [x0]
    8fbc:	b4002278 	cbz	x24, 9408 <_dtoa_r+0x908>
    8fc0:	f9000317 	str	x23, [x24]
    8fc4:	aa1603e0 	mov	x0, x22
    8fc8:	a9446bf9 	ldp	x25, x26, [sp, #64]
    8fcc:	a94153f3 	ldp	x19, x20, [sp, #16]
    8fd0:	a9425bf5 	ldp	x21, x22, [sp, #32]
    8fd4:	a94363f7 	ldp	x23, x24, [sp, #48]
    8fd8:	a94573fb 	ldp	x27, x28, [sp, #80]
    8fdc:	6d463fee 	ldp	d14, d15, [sp, #96]
    8fe0:	a8cc7bfd 	ldp	x29, x30, [sp], #192
    8fe4:	d65f03c0 	ret
    8fe8:	52800021 	mov	w1, #0x1                   	// #1
    8fec:	4b000020 	sub	w0, w1, w0
    8ff0:	b9008be0 	str	w0, [sp, #136]
    8ff4:	52800005 	mov	w5, #0x0                   	// #0
    8ff8:	37ffedda 	tbnz	w26, #31, 8db0 <_dtoa_r+0x2b0>
    8ffc:	0b1a00a5 	add	w5, w5, w26
    9000:	b900a3fa 	str	w26, [sp, #160]
    9004:	17ffff34 	b	8cd4 <_dtoa_r+0x1d4>
    9008:	1e62035e 	scvtf	d30, w26
    900c:	1e7f23c0 	fcmp	d30, d31
    9010:	1a9f07e1 	cset	w1, ne	// ne = any
    9014:	4b01035a 	sub	w26, w26, w1
    9018:	17ffff20 	b	8c98 <_dtoa_r+0x198>
    901c:	710012ff 	cmp	w23, #0x4
    9020:	54005d00 	b.eq	9bc0 <_dtoa_r+0x10c0>  // b.none
    9024:	710016ff 	cmp	w23, #0x5
    9028:	54001de0 	b.eq	93e4 <_dtoa_r+0x8e4>  // b.none
    902c:	71000aff 	cmp	w23, #0x2
    9030:	54005c20 	b.eq	9bb4 <_dtoa_r+0x10b4>  // b.none
    9034:	b900abff 	str	wzr, [sp, #168]
    9038:	52800039 	mov	w25, #0x1                   	// #1
    903c:	71000eff 	cmp	w23, #0x3
    9040:	54ffec81 	b.ne	8dd0 <_dtoa_r+0x2d0>  // b.any
    9044:	b9407be0 	ldr	w0, [sp, #120]
    9048:	0b1a0000 	add	w0, w0, w26
    904c:	b9009be0 	str	w0, [sp, #152]
    9050:	11000415 	add	w21, w0, #0x1
    9054:	710002bf 	cmp	w21, #0x0
    9058:	1a9fc6a0 	csinc	w0, w21, wzr, gt
    905c:	93407c04 	sxtw	x4, w0
    9060:	71007c1f 	cmp	w0, #0x1f
    9064:	54006a2d 	b.le	9da8 <_dtoa_r+0x12a8>
    9068:	52800023 	mov	w3, #0x1                   	// #1
    906c:	52800082 	mov	w2, #0x4                   	// #4
    9070:	531f7842 	lsl	w2, w2, #1
    9074:	2a0303e1 	mov	w1, w3
    9078:	11000463 	add	w3, w3, #0x1
    907c:	93407c40 	sxtw	x0, w2
    9080:	91007000 	add	x0, x0, #0x1c
    9084:	eb04001f 	cmp	x0, x4
    9088:	54ffff49 	b.ls	9070 <_dtoa_r+0x570>  // b.plast
    908c:	b9005a61 	str	w1, [x19, #88]
    9090:	aa1303e0 	mov	x0, x19
    9094:	b900a7e5 	str	w5, [sp, #164]
    9098:	9400087a 	bl	b280 <_Balloc>
    909c:	aa0003f6 	mov	x22, x0
    90a0:	b940a7e5 	ldr	w5, [sp, #164]
    90a4:	b40062a0 	cbz	x0, 9cf8 <_dtoa_r+0x11f8>
    90a8:	71003abf 	cmp	w21, #0xe
    90ac:	f9002a76 	str	x22, [x19, #80]
    90b0:	1a9f87e0 	cset	w0, ls	// ls = plast
    90b4:	6a19001f 	tst	w0, w25
    90b8:	54001dc0 	b.eq	9470 <_dtoa_r+0x970>  // b.none
    90bc:	7100035f 	cmp	w26, #0x0
    90c0:	540021cd 	b.le	94f8 <_dtoa_r+0x9f8>
    90c4:	12000f41 	and	w1, w26, #0xf
    90c8:	90000042 	adrp	x2, 11000 <categories+0x50>
    90cc:	9104c042 	add	x2, x2, #0x130
    90d0:	13047f40 	asr	w0, w26, #4
    90d4:	fc61d85e 	ldr	d30, [x2, w1, sxtw #3]
    90d8:	3640277a 	tbz	w26, #8, 95c4 <_dtoa_r+0xac4>
    90dc:	90000041 	adrp	x1, 11000 <categories+0x50>
    90e0:	12000c00 	and	w0, w0, #0xf
    90e4:	52800062 	mov	w2, #0x3                   	// #3
    90e8:	fd40903f 	ldr	d31, [x1, #288]
    90ec:	1e7f19df 	fdiv	d31, d14, d31
    90f0:	34000140 	cbz	w0, 9118 <_dtoa_r+0x618>
    90f4:	90000041 	adrp	x1, 11000 <categories+0x50>
    90f8:	91040021 	add	x1, x1, #0x100
    90fc:	d503201f 	nop
    9100:	360017e0 	tbz	w0, #0, 93fc <_dtoa_r+0x8fc>
    9104:	fc40843d 	ldr	d29, [x1], #8
    9108:	11000442 	add	w2, w2, #0x1
    910c:	13017c00 	asr	w0, w0, #1
    9110:	1e7d0bde 	fmul	d30, d30, d29
    9114:	35ffff60 	cbnz	w0, 9100 <_dtoa_r+0x600>
    9118:	1e7e1bff 	fdiv	d31, d31, d30
    911c:	b94093e0 	ldr	w0, [sp, #144]
    9120:	34000080 	cbz	w0, 9130 <_dtoa_r+0x630>
    9124:	1e6e101e 	fmov	d30, #1.000000000000000000e+00
    9128:	1e7e23f0 	fcmpe	d31, d30
    912c:	54001804 	b.mi	942c <_dtoa_r+0x92c>  // b.first
    9130:	1e62005d 	scvtf	d29, w2
    9134:	1e63901e 	fmov	d30, #7.000000000000000000e+00
    9138:	52bf9801 	mov	w1, #0xfcc00000            	// #-54525952
    913c:	1f5f7bbe 	fmadd	d30, d29, d31, d30
    9140:	9e6603c0 	fmov	x0, d30
    9144:	d360fc00 	lsr	x0, x0, #32
    9148:	0b010000 	add	w0, w0, w1
    914c:	4e0c1c1e 	mov	v30.s[1], w0
    9150:	34001815 	cbz	w21, 9450 <_dtoa_r+0x950>
    9154:	2a1a03e6 	mov	w6, w26
    9158:	2a1503e3 	mov	w3, w21
    915c:	1e7803e1 	fcvtzs	w1, d31
    9160:	51000464 	sub	w4, w3, #0x1
    9164:	90000042 	adrp	x2, 11000 <categories+0x50>
    9168:	9104c042 	add	x2, x2, #0x130
    916c:	1e6043dd 	fmov	d29, d30
    9170:	910006c0 	add	x0, x22, #0x1
    9174:	fc64d85c 	ldr	d28, [x2, w4, sxtw #3]
    9178:	1e62003e 	scvtf	d30, w1
    917c:	b940abe4 	ldr	w4, [sp, #168]
    9180:	1100c021 	add	w1, w1, #0x30
    9184:	12001c21 	and	w1, w1, #0xff
    9188:	1e7e3bff 	fsub	d31, d31, d30
    918c:	340024e4 	cbz	w4, 9628 <_dtoa_r+0xb28>
    9190:	1e6c101e 	fmov	d30, #5.000000000000000000e-01
    9194:	390002c1 	strb	w1, [x22]
    9198:	1e7c1bde 	fdiv	d30, d30, d28
    919c:	1e7d3bde 	fsub	d30, d30, d29
    91a0:	1e7f23d0 	fcmpe	d30, d31
    91a4:	540055ac 	b.gt	9c58 <_dtoa_r+0x1158>
    91a8:	8b2342c3 	add	x3, x22, w3, uxtw
    91ac:	1e6e101b 	fmov	d27, #1.000000000000000000e+00
    91b0:	1e64901c 	fmov	d28, #1.000000000000000000e+01
    91b4:	1400000a 	b	91dc <_dtoa_r+0x6dc>
    91b8:	1e7c0bff 	fmul	d31, d31, d28
    91bc:	1e7c0bde 	fmul	d30, d30, d28
    91c0:	1e7803e1 	fcvtzs	w1, d31
    91c4:	1e62003d 	scvtf	d29, w1
    91c8:	1100c021 	add	w1, w1, #0x30
    91cc:	38001401 	strb	w1, [x0], #1
    91d0:	1e7d3bff 	fsub	d31, d31, d29
    91d4:	1e7e23f0 	fcmpe	d31, d30
    91d8:	54005404 	b.mi	9c58 <_dtoa_r+0x1158>  // b.first
    91dc:	1e7f3b7d 	fsub	d29, d27, d31
    91e0:	1e7e23b0 	fcmpe	d29, d30
    91e4:	54000644 	b.mi	92ac <_dtoa_r+0x7ac>  // b.first
    91e8:	eb03001f 	cmp	x0, x3
    91ec:	54fffe61 	b.ne	91b8 <_dtoa_r+0x6b8>  // b.any
    91f0:	b940bfe0 	ldr	w0, [sp, #188]
    91f4:	9e6601dc 	fmov	x28, d14
    91f8:	7100001f 	cmp	w0, #0x0
    91fc:	7a4eab40 	ccmp	w26, #0xe, #0x0, ge	// ge = tcont
    9200:	54001e8d 	b.le	95d0 <_dtoa_r+0xad0>
    9204:	510006a2 	sub	w2, w21, #0x1
    9208:	6b02037f 	cmp	w27, w2
    920c:	54005e2a 	b.ge	9dd0 <_dtoa_r+0x12d0>  // b.tcont
    9210:	4b1b0040 	sub	w0, w2, w27
    9214:	b9408bfb 	ldr	w27, [sp, #136]
    9218:	b940a3e1 	ldr	w1, [sp, #160]
    921c:	0b1500a5 	add	w5, w5, w21
    9220:	0b1b02a3 	add	w3, w21, w27
    9224:	29150be5 	stp	w5, w2, [sp, #168]
    9228:	0b000020 	add	w0, w1, w0
    922c:	52800021 	mov	w1, #0x1                   	// #1
    9230:	29140fe0 	stp	w0, w3, [sp, #160]
    9234:	aa1303e0 	mov	x0, x19
    9238:	94000942 	bl	b740 <__i2b>
    923c:	aa0003f9 	mov	x25, x0
    9240:	295497e3 	ldp	w3, w5, [sp, #164]
    9244:	b940afe2 	ldr	w2, [sp, #172]
    9248:	3400011b 	cbz	w27, 9268 <_dtoa_r+0x768>
    924c:	b9408be1 	ldr	w1, [sp, #136]
    9250:	6b05003f 	cmp	w1, w5
    9254:	1a85d020 	csel	w0, w1, w5, le
    9258:	4b000063 	sub	w3, w3, w0
    925c:	4b0000a5 	sub	w5, w5, w0
    9260:	4b000021 	sub	w1, w1, w0
    9264:	b9008be1 	str	w1, [sp, #136]
    9268:	aa1403e1 	mov	x1, x20
    926c:	aa1303e0 	mov	x0, x19
    9270:	291517e3 	stp	w3, w5, [sp, #168]
    9274:	940009e3 	bl	ba00 <__pow5mult>
    9278:	b940a3e1 	ldr	w1, [sp, #160]
    927c:	aa0003f4 	mov	x20, x0
    9280:	295517e3 	ldp	w3, w5, [sp, #168]
    9284:	b900a7e1 	str	w1, [sp, #164]
    9288:	17fffef7 	b	8e64 <_dtoa_r+0x364>
    928c:	5100075a 	sub	w26, w26, #0x1
    9290:	b90093ff 	str	wzr, [sp, #144]
    9294:	17fffec4 	b	8da4 <_dtoa_r+0x2a4>
    9298:	4b0303e3 	neg	w3, w3
    929c:	1ac32000 	lsl	w0, w0, w3
    92a0:	17fffe68 	b	8c40 <_dtoa_r+0x140>
    92a4:	eb16001f 	cmp	x0, x22
    92a8:	54004a40 	b.eq	9bf0 <_dtoa_r+0x10f0>  // b.none
    92ac:	aa0003f7 	mov	x23, x0
    92b0:	385ffc01 	ldrb	w1, [x0, #-1]!
    92b4:	7100e43f 	cmp	w1, #0x39
    92b8:	54ffff60 	b.eq	92a4 <_dtoa_r+0x7a4>  // b.none
    92bc:	11000421 	add	w1, w1, #0x1
    92c0:	12001c21 	and	w1, w1, #0xff
    92c4:	110004dc 	add	w28, w6, #0x1
    92c8:	39000001 	strb	w1, [x0]
    92cc:	17ffff36 	b	8fa4 <_dtoa_r+0x4a4>
    92d0:	b940a3e0 	ldr	w0, [sp, #160]
    92d4:	35002460 	cbnz	w0, 9760 <_dtoa_r+0xc60>
    92d8:	1100075c 	add	w28, w26, #0x1
    92dc:	d280001a 	mov	x26, #0x0                   	// #0
    92e0:	14000007 	b	92fc <_dtoa_r+0x7fc>
    92e4:	aa1403e1 	mov	x1, x20
    92e8:	aa1303e0 	mov	x0, x19
    92ec:	52800003 	mov	w3, #0x0                   	// #0
    92f0:	52800142 	mov	w2, #0xa                   	// #10
    92f4:	94000813 	bl	b340 <__multadd>
    92f8:	aa0003f4 	mov	x20, x0
    92fc:	aa1b03e1 	mov	x1, x27
    9300:	aa1403e0 	mov	x0, x20
    9304:	97fffd8f 	bl	8940 <quorem>
    9308:	1100c000 	add	w0, w0, #0x30
    930c:	383a6ac0 	strb	w0, [x22, x26]
    9310:	9100075a 	add	x26, x26, #0x1
    9314:	b9008be0 	str	w0, [sp, #136]
    9318:	6b1a02bf 	cmp	w21, w26
    931c:	54fffe4c 	b.gt	92e4 <_dtoa_r+0x7e4>
    9320:	710002bf 	cmp	w21, #0x0
    9324:	510006b5 	sub	w21, w21, #0x1
    9328:	9a9fc2b5 	csel	x21, x21, xzr, gt
    932c:	910006c0 	add	x0, x22, #0x1
    9330:	8b0002b5 	add	x21, x21, x0
    9334:	d2800003 	mov	x3, #0x0                   	// #0
    9338:	52800022 	mov	w2, #0x1                   	// #1
    933c:	aa1403e1 	mov	x1, x20
    9340:	aa1303e0 	mov	x0, x19
    9344:	f9003fe3 	str	x3, [sp, #120]
    9348:	940009fe 	bl	bb40 <__lshift>
    934c:	aa0003f4 	mov	x20, x0
    9350:	aa1b03e1 	mov	x1, x27
    9354:	94000a5b 	bl	bcc0 <__mcmp>
    9358:	f9403fe3 	ldr	x3, [sp, #120]
    935c:	7100001f 	cmp	w0, #0x0
    9360:	5400008c 	b.gt	9370 <_dtoa_r+0x870>
    9364:	140001f8 	b	9b44 <_dtoa_r+0x1044>
    9368:	eb1602bf 	cmp	x21, x22
    936c:	54003fc0 	b.eq	9b64 <_dtoa_r+0x1064>  // b.none
    9370:	aa1503f7 	mov	x23, x21
    9374:	d10006b5 	sub	x21, x21, #0x1
    9378:	385ff2e0 	ldurb	w0, [x23, #-1]
    937c:	7100e41f 	cmp	w0, #0x39
    9380:	54ffff40 	b.eq	9368 <_dtoa_r+0x868>  // b.none
    9384:	11000400 	add	w0, w0, #0x1
    9388:	390002a0 	strb	w0, [x21]
    938c:	aa1b03e1 	mov	x1, x27
    9390:	aa1303e0 	mov	x0, x19
    9394:	f9003fe3 	str	x3, [sp, #120]
    9398:	940007e2 	bl	b320 <_Bfree>
    939c:	b4ffe059 	cbz	x25, 8fa4 <_dtoa_r+0x4a4>
    93a0:	f9403fe3 	ldr	x3, [sp, #120]
    93a4:	f100007f 	cmp	x3, #0x0
    93a8:	fa591064 	ccmp	x3, x25, #0x4, ne	// ne = any
    93ac:	54ffdf60 	b.eq	8f98 <_dtoa_r+0x498>  // b.none
    93b0:	aa0303e1 	mov	x1, x3
    93b4:	aa1303e0 	mov	x0, x19
    93b8:	940007da 	bl	b320 <_Bfree>
    93bc:	17fffef7 	b	8f98 <_dtoa_r+0x498>
    93c0:	b9408be1 	ldr	w1, [sp, #136]
    93c4:	1110cc00 	add	w0, w0, #0x433
    93c8:	12800015 	mov	w21, #0xffffffff            	// #-1
    93cc:	0b0000a5 	add	w5, w5, w0
    93d0:	0b000023 	add	w3, w1, w0
    93d4:	b9007bff 	str	wzr, [sp, #120]
    93d8:	b9009bf5 	str	w21, [sp, #152]
    93dc:	b900a7fb 	str	w27, [sp, #164]
    93e0:	17fffe94 	b	8e30 <_dtoa_r+0x330>
    93e4:	52800039 	mov	w25, #0x1                   	// #1
    93e8:	b900abf9 	str	w25, [sp, #168]
    93ec:	17ffff16 	b	9044 <_dtoa_r+0x544>
    93f0:	52800020 	mov	w0, #0x1                   	// #1
    93f4:	b900abe0 	str	w0, [sp, #168]
    93f8:	17ffff13 	b	9044 <_dtoa_r+0x544>
    93fc:	13017c00 	asr	w0, w0, #1
    9400:	91002021 	add	x1, x1, #0x8
    9404:	17ffff3f 	b	9100 <_dtoa_r+0x600>
    9408:	a9446bf9 	ldp	x25, x26, [sp, #64]
    940c:	aa1603e0 	mov	x0, x22
    9410:	a94153f3 	ldp	x19, x20, [sp, #16]
    9414:	a9425bf5 	ldp	x21, x22, [sp, #32]
    9418:	a94363f7 	ldp	x23, x24, [sp, #48]
    941c:	a94573fb 	ldp	x27, x28, [sp, #80]
    9420:	6d463fee 	ldp	d14, d15, [sp, #96]
    9424:	a8cc7bfd 	ldp	x29, x30, [sp], #192
    9428:	d65f03c0 	ret
    942c:	35003e95 	cbnz	w21, 9bfc <_dtoa_r+0x10fc>
    9430:	1e62005d 	scvtf	d29, w2
    9434:	1e63901e 	fmov	d30, #7.000000000000000000e+00
    9438:	52bf9801 	mov	w1, #0xfcc00000            	// #-54525952
    943c:	1f5f7bbe 	fmadd	d30, d29, d31, d30
    9440:	9e6603c0 	fmov	x0, d30
    9444:	d360fc00 	lsr	x0, x0, #32
    9448:	0b010000 	add	w0, w0, w1
    944c:	4e0c1c1e 	mov	v30.s[1], w0
    9450:	1e62901d 	fmov	d29, #5.000000000000000000e+00
    9454:	1e7d3bff 	fsub	d31, d31, d29
    9458:	1e7e23f0 	fcmpe	d31, d30
    945c:	54000d0c 	b.gt	95fc <_dtoa_r+0xafc>
    9460:	1e6143de 	fneg	d30, d30
    9464:	1e7e23f0 	fcmpe	d31, d30
    9468:	54000364 	b.mi	94d4 <_dtoa_r+0x9d4>  // b.first
    946c:	9e6601dc 	fmov	x28, d14
    9470:	b940bfe0 	ldr	w0, [sp, #188]
    9474:	90000042 	adrp	x2, 11000 <categories+0x50>
    9478:	9104c042 	add	x2, x2, #0x130
    947c:	7100001f 	cmp	w0, #0x0
    9480:	7a4eab40 	ccmp	w26, #0xe, #0x0, ge	// ge = tcont
    9484:	54000a6d 	b.le	95d0 <_dtoa_r+0xad0>
    9488:	b940abe0 	ldr	w0, [sp, #168]
    948c:	35ffebc0 	cbnz	w0, 9204 <_dtoa_r+0x704>
    9490:	b9408bf9 	ldr	w25, [sp, #136]
    9494:	7100033f 	cmp	w25, #0x0
    9498:	7a4018a4 	ccmp	w5, #0x0, #0x4, ne	// ne = any
    949c:	540026c1 	b.ne	9974 <_dtoa_r+0xe74>  // b.any
    94a0:	350031db 	cbnz	w27, 9ad8 <_dtoa_r+0xfd8>
    94a4:	aa1303e0 	mov	x0, x19
    94a8:	52800021 	mov	w1, #0x1                   	// #1
    94ac:	b900a7e5 	str	w5, [sp, #164]
    94b0:	940008a4 	bl	b740 <__i2b>
    94b4:	aa0003fb 	mov	x27, x0
    94b8:	295417e0 	ldp	w0, w5, [sp, #160]
    94bc:	35003c00 	cbnz	w0, 9c3c <_dtoa_r+0x113c>
    94c0:	2a1903e3 	mov	w3, w25
    94c4:	52800020 	mov	w0, #0x1                   	// #1
    94c8:	d2800019 	mov	x25, #0x0                   	// #0
    94cc:	b900a7ff 	str	wzr, [sp, #164]
    94d0:	17fffe78 	b	8eb0 <_dtoa_r+0x3b0>
    94d4:	aa1303e0 	mov	x0, x19
    94d8:	d2800001 	mov	x1, #0x0                   	// #0
    94dc:	94000791 	bl	b320 <_Bfree>
    94e0:	aa1603f7 	mov	x23, x22
    94e4:	b9407be0 	ldr	w0, [sp, #120]
    94e8:	4b0003fc 	neg	w28, w0
    94ec:	17fffeae 	b	8fa4 <_dtoa_r+0x4a4>
    94f0:	52800380 	mov	w0, #0x1c                  	// #28
    94f4:	17fffe78 	b	8ed4 <_dtoa_r+0x3d4>
    94f8:	54002740 	b.eq	99e0 <_dtoa_r+0xee0>  // b.none
    94fc:	4b1a03e0 	neg	w0, w26
    9500:	90000042 	adrp	x2, 11000 <categories+0x50>
    9504:	12000c01 	and	w1, w0, #0xf
    9508:	9104c042 	add	x2, x2, #0x130
    950c:	13047c00 	asr	w0, w0, #4
    9510:	fc61d85f 	ldr	d31, [x2, w1, sxtw #3]
    9514:	1e7f09df 	fmul	d31, d14, d31
    9518:	34004440 	cbz	w0, 9da0 <_dtoa_r+0x12a0>
    951c:	90000041 	adrp	x1, 11000 <categories+0x50>
    9520:	91040021 	add	x1, x1, #0x100
    9524:	52800042 	mov	w2, #0x2                   	// #2
    9528:	360000e0 	tbz	w0, #0, 9544 <_dtoa_r+0xa44>
    952c:	fc40843e 	ldr	d30, [x1], #8
    9530:	11000442 	add	w2, w2, #0x1
    9534:	13017c00 	asr	w0, w0, #1
    9538:	1e7e0bff 	fmul	d31, d31, d30
    953c:	34ffdf00 	cbz	w0, 911c <_dtoa_r+0x61c>
    9540:	3707ff60 	tbnz	w0, #0, 952c <_dtoa_r+0xa2c>
    9544:	13017c00 	asr	w0, w0, #1
    9548:	91002021 	add	x1, x1, #0x8
    954c:	17fffff7 	b	9528 <_dtoa_r+0xa28>
    9550:	b9407be0 	ldr	w0, [sp, #120]
    9554:	aa1603f7 	mov	x23, x22
    9558:	2a2003fc 	mvn	w28, w0
    955c:	17fffe8a 	b	8f84 <_dtoa_r+0x484>
    9560:	aa1b03e1 	mov	x1, x27
    9564:	aa1403e0 	mov	x0, x20
    9568:	b90093e4 	str	w4, [sp, #144]
    956c:	940009d5 	bl	bcc0 <__mcmp>
    9570:	b94093e4 	ldr	w4, [sp, #144]
    9574:	36ffce20 	tbz	w0, #31, 8f38 <_dtoa_r+0x438>
    9578:	aa1403e1 	mov	x1, x20
    957c:	aa1303e0 	mov	x0, x19
    9580:	52800003 	mov	w3, #0x0                   	// #0
    9584:	52800142 	mov	w2, #0xa                   	// #10
    9588:	b90093e4 	str	w4, [sp, #144]
    958c:	9400076d 	bl	b340 <__multadd>
    9590:	b9409be1 	ldr	w1, [sp, #152]
    9594:	aa0003f4 	mov	x20, x0
    9598:	b940a3e0 	ldr	w0, [sp, #160]
    959c:	51000755 	sub	w21, w26, #0x1
    95a0:	b94093e4 	ldr	w4, [sp, #144]
    95a4:	7100003f 	cmp	w1, #0x0
    95a8:	7a40d884 	ccmp	w4, #0x0, #0x4, le
    95ac:	1a9f07e4 	cset	w4, ne	// ne = any
    95b0:	35000bc0 	cbnz	w0, 9728 <_dtoa_r+0xc28>
    95b4:	35003e84 	cbnz	w4, 9d84 <_dtoa_r+0x1284>
    95b8:	b9409bf5 	ldr	w21, [sp, #152]
    95bc:	2a1a03fc 	mov	w28, w26
    95c0:	17ffff47 	b	92dc <_dtoa_r+0x7dc>
    95c4:	1e6041df 	fmov	d31, d14
    95c8:	52800042 	mov	w2, #0x2                   	// #2
    95cc:	17fffec9 	b	90f0 <_dtoa_r+0x5f0>
    95d0:	b9407be0 	ldr	w0, [sp, #120]
    95d4:	fc7ad85e 	ldr	d30, [x2, w26, sxtw #3]
    95d8:	7100001f 	cmp	w0, #0x0
    95dc:	7a40baa0 	ccmp	w21, #0x0, #0x0, lt	// lt = tstop
    95e0:	5400302c 	b.gt	9be4 <_dtoa_r+0x10e4>
    95e4:	35fff795 	cbnz	w21, 94d4 <_dtoa_r+0x9d4>
    95e8:	1e62901f 	fmov	d31, #5.000000000000000000e+00
    95ec:	1e7f0bde 	fmul	d30, d30, d31
    95f0:	9e67039f 	fmov	d31, x28
    95f4:	1e7f23d0 	fcmpe	d30, d31
    95f8:	54fff6ea 	b.ge	94d4 <_dtoa_r+0x9d4>  // b.tcont
    95fc:	aa1603f7 	mov	x23, x22
    9600:	52800623 	mov	w3, #0x31                  	// #49
    9604:	aa1303e0 	mov	x0, x19
    9608:	d2800001 	mov	x1, #0x0                   	// #0
    960c:	11000b5c 	add	w28, w26, #0x2
    9610:	380016e3 	strb	w3, [x23], #1
    9614:	94000743 	bl	b320 <_Bfree>
    9618:	17fffe63 	b	8fa4 <_dtoa_r+0x4a4>
    961c:	52800020 	mov	w0, #0x1                   	// #1
    9620:	b900a3e0 	str	w0, [sp, #160]
    9624:	17fffe23 	b	8eb0 <_dtoa_r+0x3b0>
    9628:	390002c1 	strb	w1, [x22]
    962c:	1e7c0bbe 	fmul	d30, d29, d28
    9630:	7100047f 	cmp	w3, #0x1
    9634:	54003a40 	b.eq	9d7c <_dtoa_r+0x127c>  // b.none
    9638:	51000867 	sub	w7, w3, #0x2
    963c:	aa0003e4 	mov	x4, x0
    9640:	8b2342c3 	add	x3, x22, w3, uxtw
    9644:	1e64901c 	fmov	d28, #1.000000000000000000e+01
    9648:	1e7c0bff 	fmul	d31, d31, d28
    964c:	1e7803e1 	fcvtzs	w1, d31
    9650:	1e62003d 	scvtf	d29, w1
    9654:	1100c021 	add	w1, w1, #0x30
    9658:	38001481 	strb	w1, [x4], #1
    965c:	1e7d3bff 	fsub	d31, d31, d29
    9660:	eb04007f 	cmp	x3, x4
    9664:	54ffff21 	b.ne	9648 <_dtoa_r+0xb48>  // b.any
    9668:	91000401 	add	x1, x0, #0x1
    966c:	8b070021 	add	x1, x1, x7
    9670:	1e6c101d 	fmov	d29, #5.000000000000000000e-01
    9674:	1e7d2bdc 	fadd	d28, d30, d29
    9678:	1e7f2390 	fcmpe	d28, d31
    967c:	54002f44 	b.mi	9c64 <_dtoa_r+0x1164>  // b.first
    9680:	1e7e3bbd 	fsub	d29, d29, d30
    9684:	1e7f23b0 	fcmpe	d29, d31
    9688:	5400042c 	b.gt	970c <_dtoa_r+0xc0c>
    968c:	b940bfe1 	ldr	w1, [sp, #188]
    9690:	9e6601dc 	fmov	x28, d14
    9694:	7100003f 	cmp	w1, #0x0
    9698:	7a4eab40 	ccmp	w26, #0xe, #0x0, ge	// ge = tcont
    969c:	54ffefac 	b.gt	9490 <_dtoa_r+0x990>
    96a0:	fc7ad85e 	ldr	d30, [x2, w26, sxtw #3]
    96a4:	aa0003f7 	mov	x23, x0
    96a8:	1e7e19df 	fdiv	d31, d14, d30
    96ac:	510006a0 	sub	w0, w21, #0x1
    96b0:	8b0002e0 	add	x0, x23, x0
    96b4:	1e64901c 	fmov	d28, #1.000000000000000000e+01
    96b8:	1e7803e1 	fcvtzs	w1, d31
    96bc:	1e62003f 	scvtf	d31, w1
    96c0:	1100c023 	add	w3, w1, #0x30
    96c4:	390002c3 	strb	w3, [x22]
    96c8:	1f5ebbff 	fmsub	d31, d31, d30, d14
    96cc:	710006bf 	cmp	w21, #0x1
    96d0:	54000141 	b.ne	96f8 <_dtoa_r+0xbf8>  // b.any
    96d4:	14000179 	b	9cb8 <_dtoa_r+0x11b8>
    96d8:	1e7e1bfd 	fdiv	d29, d31, d30
    96dc:	1e7803a1 	fcvtzs	w1, d29
    96e0:	1e62003d 	scvtf	d29, w1
    96e4:	1100c023 	add	w3, w1, #0x30
    96e8:	380016e3 	strb	w3, [x23], #1
    96ec:	1f5effbf 	fmsub	d31, d29, d30, d31
    96f0:	eb0002ff 	cmp	x23, x0
    96f4:	54002e40 	b.eq	9cbc <_dtoa_r+0x11bc>  // b.none
    96f8:	1e7c0bff 	fmul	d31, d31, d28
    96fc:	1e6023e8 	fcmp	d31, #0.0
    9700:	54fffec1 	b.ne	96d8 <_dtoa_r+0xbd8>  // b.any
    9704:	1100075c 	add	w28, w26, #0x1
    9708:	17fffe27 	b	8fa4 <_dtoa_r+0x4a4>
    970c:	aa0103f7 	mov	x23, x1
    9710:	d1000421 	sub	x1, x1, #0x1
    9714:	385ff2e0 	ldurb	w0, [x23, #-1]
    9718:	7100c01f 	cmp	w0, #0x30
    971c:	54ffff80 	b.eq	970c <_dtoa_r+0xc0c>  // b.none
    9720:	110004dc 	add	w28, w6, #0x1
    9724:	17fffe20 	b	8fa4 <_dtoa_r+0x4a4>
    9728:	aa1903e1 	mov	x1, x25
    972c:	aa1303e0 	mov	x0, x19
    9730:	52800003 	mov	w3, #0x0                   	// #0
    9734:	52800142 	mov	w2, #0xa                   	// #10
    9738:	b900a3e4 	str	w4, [sp, #160]
    973c:	94000701 	bl	b340 <__multadd>
    9740:	b940a3e4 	ldr	w4, [sp, #160]
    9744:	2a1503fa 	mov	w26, w21
    9748:	aa0003f9 	mov	x25, x0
    974c:	b9409bf5 	ldr	w21, [sp, #152]
    9750:	35ffbfa4 	cbnz	w4, 8f44 <_dtoa_r+0x444>
    9754:	d503201f 	nop
    9758:	d503201f 	nop
    975c:	d503201f 	nop
    9760:	b9408be0 	ldr	w0, [sp, #136]
    9764:	7100001f 	cmp	w0, #0x0
    9768:	540000cd 	b.le	9780 <_dtoa_r+0xc80>
    976c:	2a0003e2 	mov	w2, w0
    9770:	aa1903e1 	mov	x1, x25
    9774:	aa1303e0 	mov	x0, x19
    9778:	940008f2 	bl	bb40 <__lshift>
    977c:	aa0003f9 	mov	x25, x0
    9780:	b940a7e0 	ldr	w0, [sp, #164]
    9784:	f9003ff9 	str	x25, [sp, #120]
    9788:	35002720 	cbnz	w0, 9c6c <_dtoa_r+0x116c>
    978c:	8b35c2c0 	add	x0, x22, w21, sxtw
    9790:	aa1603f5 	mov	x21, x22
    9794:	f9004fe0 	str	x0, [sp, #152]
    9798:	12000380 	and	w0, w28, #0x1
    979c:	b900abe0 	str	w0, [sp, #168]
    97a0:	aa1b03e1 	mov	x1, x27
    97a4:	aa1403e0 	mov	x0, x20
    97a8:	97fffc66 	bl	8940 <quorem>
    97ac:	b900a7e0 	str	w0, [sp, #164]
    97b0:	1100c000 	add	w0, w0, #0x30
    97b4:	aa1903e1 	mov	x1, x25
    97b8:	b9008be0 	str	w0, [sp, #136]
    97bc:	aa1403e0 	mov	x0, x20
    97c0:	94000940 	bl	bcc0 <__mcmp>
    97c4:	b900a3e0 	str	w0, [sp, #160]
    97c8:	f9403fe2 	ldr	x2, [sp, #120]
    97cc:	aa1b03e1 	mov	x1, x27
    97d0:	aa1303e0 	mov	x0, x19
    97d4:	94000953 	bl	bd20 <__mdiff>
    97d8:	aa0003e1 	mov	x1, x0
    97dc:	b9401000 	ldr	w0, [x0, #16]
    97e0:	35000560 	cbnz	w0, 988c <_dtoa_r+0xd8c>
    97e4:	aa1403e0 	mov	x0, x20
    97e8:	f9004be1 	str	x1, [sp, #144]
    97ec:	94000935 	bl	bcc0 <__mcmp>
    97f0:	2a0003e2 	mov	w2, w0
    97f4:	f9404be1 	ldr	x1, [sp, #144]
    97f8:	aa1303e0 	mov	x0, x19
    97fc:	b90093e2 	str	w2, [sp, #144]
    9800:	940006c8 	bl	b320 <_Bfree>
    9804:	b94093e2 	ldr	w2, [sp, #144]
    9808:	2a170040 	orr	w0, w2, w23
    980c:	35000860 	cbnz	w0, 9918 <_dtoa_r+0xe18>
    9810:	b940abe0 	ldr	w0, [sp, #168]
    9814:	340029a0 	cbz	w0, 9d48 <_dtoa_r+0x1248>
    9818:	b940a3e0 	ldr	w0, [sp, #160]
    981c:	37f80680 	tbnz	w0, #31, 98ec <_dtoa_r+0xdec>
    9820:	394223e0 	ldrb	w0, [sp, #136]
    9824:	380016a0 	strb	w0, [x21], #1
    9828:	f9404fe0 	ldr	x0, [sp, #152]
    982c:	eb0002bf 	cmp	x21, x0
    9830:	54002720 	b.eq	9d14 <_dtoa_r+0x1214>  // b.none
    9834:	aa1403e1 	mov	x1, x20
    9838:	52800003 	mov	w3, #0x0                   	// #0
    983c:	52800142 	mov	w2, #0xa                   	// #10
    9840:	aa1303e0 	mov	x0, x19
    9844:	940006bf 	bl	b340 <__multadd>
    9848:	aa0003f4 	mov	x20, x0
    984c:	f9403fe0 	ldr	x0, [sp, #120]
    9850:	aa1903e1 	mov	x1, x25
    9854:	52800003 	mov	w3, #0x0                   	// #0
    9858:	52800142 	mov	w2, #0xa                   	// #10
    985c:	eb00033f 	cmp	x25, x0
    9860:	aa1303e0 	mov	x0, x19
    9864:	54000520 	b.eq	9908 <_dtoa_r+0xe08>  // b.none
    9868:	940006b6 	bl	b340 <__multadd>
    986c:	aa0003f9 	mov	x25, x0
    9870:	f9403fe1 	ldr	x1, [sp, #120]
    9874:	aa1303e0 	mov	x0, x19
    9878:	52800003 	mov	w3, #0x0                   	// #0
    987c:	52800142 	mov	w2, #0xa                   	// #10
    9880:	940006b0 	bl	b340 <__multadd>
    9884:	f9003fe0 	str	x0, [sp, #120]
    9888:	17ffffc6 	b	97a0 <_dtoa_r+0xca0>
    988c:	aa1303e0 	mov	x0, x19
    9890:	940006a4 	bl	b320 <_Bfree>
    9894:	b940a3e0 	ldr	w0, [sp, #160]
    9898:	37f800c0 	tbnz	w0, #31, 98b0 <_dtoa_r+0xdb0>
    989c:	b940a3e0 	ldr	w0, [sp, #160]
    98a0:	1200039c 	and	w28, w28, #0x1
    98a4:	2a170000 	orr	w0, w0, w23
    98a8:	2a00039c 	orr	w28, w28, w0
    98ac:	3500047c 	cbnz	w28, 9938 <_dtoa_r+0xe38>
    98b0:	52800022 	mov	w2, #0x1                   	// #1
    98b4:	aa1403e1 	mov	x1, x20
    98b8:	aa1303e0 	mov	x0, x19
    98bc:	940008a1 	bl	bb40 <__lshift>
    98c0:	aa1b03e1 	mov	x1, x27
    98c4:	aa0003f4 	mov	x20, x0
    98c8:	940008fe 	bl	bcc0 <__mcmp>
    98cc:	7100001f 	cmp	w0, #0x0
    98d0:	5400260d 	b.le	9d90 <_dtoa_r+0x1290>
    98d4:	b9408be0 	ldr	w0, [sp, #136]
    98d8:	7100e41f 	cmp	w0, #0x39
    98dc:	54002240 	b.eq	9d24 <_dtoa_r+0x1224>  // b.none
    98e0:	b940a7e0 	ldr	w0, [sp, #164]
    98e4:	1100c400 	add	w0, w0, #0x31
    98e8:	b9008be0 	str	w0, [sp, #136]
    98ec:	aa1503f7 	mov	x23, x21
    98f0:	394223e0 	ldrb	w0, [sp, #136]
    98f4:	aa1903e3 	mov	x3, x25
    98f8:	1100075c 	add	w28, w26, #0x1
    98fc:	f9403ff9 	ldr	x25, [sp, #120]
    9900:	380016e0 	strb	w0, [x23], #1
    9904:	17fffea2 	b	938c <_dtoa_r+0x88c>
    9908:	9400068e 	bl	b340 <__multadd>
    990c:	aa0003f9 	mov	x25, x0
    9910:	f9003fe0 	str	x0, [sp, #120]
    9914:	17ffffa3 	b	97a0 <_dtoa_r+0xca0>
    9918:	b940a3e0 	ldr	w0, [sp, #160]
    991c:	37f82100 	tbnz	w0, #31, 9d3c <_dtoa_r+0x123c>
    9920:	b940abe1 	ldr	w1, [sp, #168]
    9924:	2a170000 	orr	w0, w0, w23
    9928:	2a000020 	orr	w0, w1, w0
    992c:	34002080 	cbz	w0, 9d3c <_dtoa_r+0x123c>
    9930:	7100005f 	cmp	w2, #0x0
    9934:	54fff76d 	b.le	9820 <_dtoa_r+0xd20>
    9938:	b9408be0 	ldr	w0, [sp, #136]
    993c:	7100e41f 	cmp	w0, #0x39
    9940:	54001f20 	b.eq	9d24 <_dtoa_r+0x1224>  // b.none
    9944:	aa1503f7 	mov	x23, x21
    9948:	b9408be0 	ldr	w0, [sp, #136]
    994c:	aa1903e3 	mov	x3, x25
    9950:	1100075c 	add	w28, w26, #0x1
    9954:	f9403ff9 	ldr	x25, [sp, #120]
    9958:	11000400 	add	w0, w0, #0x1
    995c:	380016e0 	strb	w0, [x23], #1
    9960:	17fffe8b 	b	938c <_dtoa_r+0x88c>
    9964:	52800781 	mov	w1, #0x3c                  	// #60
    9968:	4b000020 	sub	w0, w1, w0
    996c:	54ffabe0 	b.eq	8ee8 <_dtoa_r+0x3e8>  // b.none
    9970:	17fffd59 	b	8ed4 <_dtoa_r+0x3d4>
    9974:	b9408be1 	ldr	w1, [sp, #136]
    9978:	6b05003f 	cmp	w1, w5
    997c:	1a85d020 	csel	w0, w1, w5, le
    9980:	4b000023 	sub	w3, w1, w0
    9984:	4b0000a5 	sub	w5, w5, w0
    9988:	35000a7b 	cbnz	w27, 9ad4 <_dtoa_r+0xfd4>
    998c:	aa1303e0 	mov	x0, x19
    9990:	52800021 	mov	w1, #0x1                   	// #1
    9994:	b9008be3 	str	w3, [sp, #136]
    9998:	b900a7e5 	str	w5, [sp, #164]
    999c:	94000769 	bl	b740 <__i2b>
    99a0:	aa0003fb 	mov	x27, x0
    99a4:	b9408be3 	ldr	w3, [sp, #136]
    99a8:	295417e0 	ldp	w0, w5, [sp, #160]
    99ac:	350019c0 	cbnz	w0, 9ce4 <_dtoa_r+0x11e4>
    99b0:	d2800019 	mov	x25, #0x0                   	// #0
    99b4:	52800020 	mov	w0, #0x1                   	// #1
    99b8:	b9008be3 	str	w3, [sp, #136]
    99bc:	b900a7ff 	str	wzr, [sp, #164]
    99c0:	17fffd3c 	b	8eb0 <_dtoa_r+0x3b0>
    99c4:	52800021 	mov	w1, #0x1                   	// #1
    99c8:	2a1a03e5 	mov	w5, w26
    99cc:	4b000020 	sub	w0, w1, w0
    99d0:	b9008be0 	str	w0, [sp, #136]
    99d4:	b90093ff 	str	wzr, [sp, #144]
    99d8:	b900a3fa 	str	w26, [sp, #160]
    99dc:	17fffcbe 	b	8cd4 <_dtoa_r+0x1d4>
    99e0:	1e6041df 	fmov	d31, d14
    99e4:	52800042 	mov	w2, #0x2                   	// #2
    99e8:	17fffdcd 	b	911c <_dtoa_r+0x61c>
    99ec:	b9408be1 	ldr	w1, [sp, #136]
    99f0:	6b05003f 	cmp	w1, w5
    99f4:	1a85d020 	csel	w0, w1, w5, le
    99f8:	4b000021 	sub	w1, w1, w0
    99fc:	b9008be1 	str	w1, [sp, #136]
    9a00:	4b000063 	sub	w3, w3, w0
    9a04:	4b0000a5 	sub	w5, w5, w0
    9a08:	34ffa2bb 	cbz	w27, 8e5c <_dtoa_r+0x35c>
    9a0c:	b940a7e0 	ldr	w0, [sp, #164]
    9a10:	34001200 	cbz	w0, 9c50 <_dtoa_r+0x1150>
    9a14:	aa1903e1 	mov	x1, x25
    9a18:	2a0003e2 	mov	w2, w0
    9a1c:	29148fe0 	stp	w0, w3, [sp, #164]
    9a20:	aa1303e0 	mov	x0, x19
    9a24:	b900afe5 	str	w5, [sp, #172]
    9a28:	940007f6 	bl	ba00 <__pow5mult>
    9a2c:	aa1403e2 	mov	x2, x20
    9a30:	aa0003f9 	mov	x25, x0
    9a34:	aa1903e1 	mov	x1, x25
    9a38:	aa1303e0 	mov	x0, x19
    9a3c:	94000771 	bl	b800 <__multiply>
    9a40:	aa1403e1 	mov	x1, x20
    9a44:	aa0003f4 	mov	x20, x0
    9a48:	aa1303e0 	mov	x0, x19
    9a4c:	94000635 	bl	b320 <_Bfree>
    9a50:	29548fe0 	ldp	w0, w3, [sp, #164]
    9a54:	b940afe5 	ldr	w5, [sp, #172]
    9a58:	6b000362 	subs	w2, w27, w0
    9a5c:	b940a3e0 	ldr	w0, [sp, #160]
    9a60:	b900a7e0 	str	w0, [sp, #164]
    9a64:	54ffa000 	b.eq	8e64 <_dtoa_r+0x364>  // b.none
    9a68:	17fffe00 	b	9268 <_dtoa_r+0x768>
    9a6c:	912aa2d6 	add	x22, x22, #0xaa8
    9a70:	17fffc56 	b	8bc8 <_dtoa_r+0xc8>
    9a74:	912ae2d6 	add	x22, x22, #0xab8
    9a78:	17fffc54 	b	8bc8 <_dtoa_r+0xc8>
    9a7c:	52800020 	mov	w0, #0x1                   	// #1
    9a80:	b900a3e0 	str	w0, [sp, #160]
    9a84:	b940a7e2 	ldr	w2, [sp, #164]
    9a88:	aa1b03e1 	mov	x1, x27
    9a8c:	aa1303e0 	mov	x0, x19
    9a90:	291517e3 	stp	w3, w5, [sp, #168]
    9a94:	940007db 	bl	ba00 <__pow5mult>
    9a98:	b900a7ff 	str	wzr, [sp, #164]
    9a9c:	295517e3 	ldp	w3, w5, [sp, #168]
    9aa0:	aa0003fb 	mov	x27, x0
    9aa4:	710006ff 	cmp	w23, #0x1
    9aa8:	540003ad 	b.le	9b1c <_dtoa_r+0x101c>
    9aac:	b9401760 	ldr	w0, [x27, #20]
    9ab0:	51000400 	sub	w0, w0, #0x1
    9ab4:	8b20cb60 	add	x0, x27, w0, sxtw #2
    9ab8:	b9401800 	ldr	w0, [x0, #24]
    9abc:	291517e3 	stp	w3, w5, [sp, #168]
    9ac0:	940006b8 	bl	b5a0 <__hi0bits>
    9ac4:	52800401 	mov	w1, #0x20                  	// #32
    9ac8:	4b000020 	sub	w0, w1, w0
    9acc:	295517e3 	ldp	w3, w5, [sp, #168]
    9ad0:	17fffcf8 	b	8eb0 <_dtoa_r+0x3b0>
    9ad4:	b9008be3 	str	w3, [sp, #136]
    9ad8:	2a1b03e2 	mov	w2, w27
    9adc:	aa1403e1 	mov	x1, x20
    9ae0:	aa1303e0 	mov	x0, x19
    9ae4:	b900a7e5 	str	w5, [sp, #164]
    9ae8:	940007c6 	bl	ba00 <__pow5mult>
    9aec:	aa0003f4 	mov	x20, x0
    9af0:	52800021 	mov	w1, #0x1                   	// #1
    9af4:	aa1303e0 	mov	x0, x19
    9af8:	94000712 	bl	b740 <__i2b>
    9afc:	aa0003fb 	mov	x27, x0
    9b00:	295417e0 	ldp	w0, w5, [sp, #160]
    9b04:	350009c0 	cbnz	w0, 9c3c <_dtoa_r+0x113c>
    9b08:	b9408be3 	ldr	w3, [sp, #136]
    9b0c:	d2800019 	mov	x25, #0x0                   	// #0
    9b10:	52800020 	mov	w0, #0x1                   	// #1
    9b14:	b900a7ff 	str	wzr, [sp, #164]
    9b18:	17fffce6 	b	8eb0 <_dtoa_r+0x3b0>
    9b1c:	f240cf9f 	tst	x28, #0xfffffffffffff
    9b20:	54fffc61 	b.ne	9aac <_dtoa_r+0xfac>  // b.any
    9b24:	d360ff80 	lsr	x0, x28, #32
    9b28:	f26c281f 	tst	x0, #0x7ff00000
    9b2c:	54fffc00 	b.eq	9aac <_dtoa_r+0xfac>  // b.none
    9b30:	52800020 	mov	w0, #0x1                   	// #1
    9b34:	11000463 	add	w3, w3, #0x1
    9b38:	110004a5 	add	w5, w5, #0x1
    9b3c:	b900a7e0 	str	w0, [sp, #164]
    9b40:	17ffffdb 	b	9aac <_dtoa_r+0xfac>
    9b44:	54000061 	b.ne	9b50 <_dtoa_r+0x1050>  // b.any
    9b48:	f94047e0 	ldr	x0, [sp, #136]
    9b4c:	3707c120 	tbnz	w0, #0, 9370 <_dtoa_r+0x870>
    9b50:	aa1503f7 	mov	x23, x21
    9b54:	385ffea0 	ldrb	w0, [x21, #-1]!
    9b58:	7100c01f 	cmp	w0, #0x30
    9b5c:	54ffffa0 	b.eq	9b50 <_dtoa_r+0x1050>  // b.none
    9b60:	17fffe0b 	b	938c <_dtoa_r+0x88c>
    9b64:	52800620 	mov	w0, #0x31                  	// #49
    9b68:	1100079c 	add	w28, w28, #0x1
    9b6c:	390002c0 	strb	w0, [x22]
    9b70:	17fffe07 	b	938c <_dtoa_r+0x88c>
    9b74:	52800020 	mov	w0, #0x1                   	// #1
    9b78:	b900abe0 	str	w0, [sp, #168]
    9b7c:	b9407be0 	ldr	w0, [sp, #120]
    9b80:	7100001f 	cmp	w0, #0x0
    9b84:	540000ad 	b.le	9b98 <_dtoa_r+0x1098>
    9b88:	b9407be0 	ldr	w0, [sp, #120]
    9b8c:	b9009be0 	str	w0, [sp, #152]
    9b90:	2a0003f5 	mov	w21, w0
    9b94:	17fffd32 	b	905c <_dtoa_r+0x55c>
    9b98:	52800020 	mov	w0, #0x1                   	// #1
    9b9c:	52800001 	mov	w1, #0x0                   	// #0
    9ba0:	2a0003f5 	mov	w21, w0
    9ba4:	b9005a7f 	str	wzr, [x19, #88]
    9ba8:	b9007be0 	str	w0, [sp, #120]
    9bac:	b9009be0 	str	w0, [sp, #152]
    9bb0:	17fffd38 	b	9090 <_dtoa_r+0x590>
    9bb4:	52800039 	mov	w25, #0x1                   	// #1
    9bb8:	b900abff 	str	wzr, [sp, #168]
    9bbc:	17fffff0 	b	9b7c <_dtoa_r+0x107c>
    9bc0:	52800039 	mov	w25, #0x1                   	// #1
    9bc4:	b900abf9 	str	w25, [sp, #168]
    9bc8:	17ffffed 	b	9b7c <_dtoa_r+0x107c>
    9bcc:	b900abff 	str	wzr, [sp, #168]
    9bd0:	17ffffeb 	b	9b7c <_dtoa_r+0x107c>
    9bd4:	90000040 	adrp	x0, 11000 <categories+0x50>
    9bd8:	9104c000 	add	x0, x0, #0x130
    9bdc:	12800015 	mov	w21, #0xffffffff            	// #-1
    9be0:	fc7ad81e 	ldr	d30, [x0, w26, sxtw #3]
    9be4:	910006d7 	add	x23, x22, #0x1
    9be8:	9e67038e 	fmov	d14, x28
    9bec:	17fffeaf 	b	96a8 <_dtoa_r+0xba8>
    9bf0:	110004c6 	add	w6, w6, #0x1
    9bf4:	52800621 	mov	w1, #0x31                  	// #49
    9bf8:	17fffdb3 	b	92c4 <_dtoa_r+0x7c4>
    9bfc:	b9409be3 	ldr	w3, [sp, #152]
    9c00:	7100007f 	cmp	w3, #0x0
    9c04:	54ffc34d 	b.le	946c <_dtoa_r+0x96c>
    9c08:	11000442 	add	w2, w2, #0x1
    9c0c:	1e64901c 	fmov	d28, #1.000000000000000000e+01
    9c10:	1e63901e 	fmov	d30, #7.000000000000000000e+00
    9c14:	52bf9801 	mov	w1, #0xfcc00000            	// #-54525952
    9c18:	1e62005d 	scvtf	d29, w2
    9c1c:	1e7c0bff 	fmul	d31, d31, d28
    9c20:	51000746 	sub	w6, w26, #0x1
    9c24:	1f5d7bfe 	fmadd	d30, d31, d29, d30
    9c28:	9e6603c0 	fmov	x0, d30
    9c2c:	d360fc00 	lsr	x0, x0, #32
    9c30:	0b010000 	add	w0, w0, w1
    9c34:	4e0c1c1e 	mov	v30.s[1], w0
    9c38:	17fffd49 	b	915c <_dtoa_r+0x65c>
    9c3c:	b940a3e0 	ldr	w0, [sp, #160]
    9c40:	d2800019 	mov	x25, #0x0                   	// #0
    9c44:	b9408be3 	ldr	w3, [sp, #136]
    9c48:	291403ff 	stp	wzr, w0, [sp, #160]
    9c4c:	17ffff8e 	b	9a84 <_dtoa_r+0xf84>
    9c50:	2a1b03e2 	mov	w2, w27
    9c54:	17fffd85 	b	9268 <_dtoa_r+0x768>
    9c58:	110004dc 	add	w28, w6, #0x1
    9c5c:	aa0003f7 	mov	x23, x0
    9c60:	17fffcd1 	b	8fa4 <_dtoa_r+0x4a4>
    9c64:	aa0103e0 	mov	x0, x1
    9c68:	17fffd91 	b	92ac <_dtoa_r+0x7ac>
    9c6c:	b9400b21 	ldr	w1, [x25, #8]
    9c70:	aa1303e0 	mov	x0, x19
    9c74:	94000583 	bl	b280 <_Balloc>
    9c78:	aa0003e3 	mov	x3, x0
    9c7c:	b40009c0 	cbz	x0, 9db4 <_dtoa_r+0x12b4>
    9c80:	b9801722 	ldrsw	x2, [x25, #20]
    9c84:	91004321 	add	x1, x25, #0x10
    9c88:	91004000 	add	x0, x0, #0x10
    9c8c:	f9003fe3 	str	x3, [sp, #120]
    9c90:	91000842 	add	x2, x2, #0x2
    9c94:	d37ef442 	lsl	x2, x2, #2
    9c98:	97fff99a 	bl	8300 <memcpy>
    9c9c:	f9403fe3 	ldr	x3, [sp, #120]
    9ca0:	aa1303e0 	mov	x0, x19
    9ca4:	52800022 	mov	w2, #0x1                   	// #1
    9ca8:	aa0303e1 	mov	x1, x3
    9cac:	940007a5 	bl	bb40 <__lshift>
    9cb0:	f9003fe0 	str	x0, [sp, #120]
    9cb4:	17fffeb6 	b	978c <_dtoa_r+0xc8c>
    9cb8:	aa1703e0 	mov	x0, x23
    9cbc:	1e7f2bff 	fadd	d31, d31, d31
    9cc0:	1100075c 	add	w28, w26, #0x1
    9cc4:	1e7e23f0 	fcmpe	d31, d30
    9cc8:	540000ac 	b.gt	9cdc <_dtoa_r+0x11dc>
    9ccc:	1e7e23e0 	fcmp	d31, d30
    9cd0:	aa0003f7 	mov	x23, x0
    9cd4:	54ff9681 	b.ne	8fa4 <_dtoa_r+0x4a4>  // b.any
    9cd8:	36079661 	tbz	w1, #0, 8fa4 <_dtoa_r+0x4a4>
    9cdc:	2a1a03e6 	mov	w6, w26
    9ce0:	17fffd73 	b	92ac <_dtoa_r+0x7ac>
    9ce4:	b940a3e0 	ldr	w0, [sp, #160]
    9ce8:	d2800019 	mov	x25, #0x0                   	// #0
    9cec:	b9008be3 	str	w3, [sp, #136]
    9cf0:	291403ff 	stp	wzr, w0, [sp, #160]
    9cf4:	17ffff64 	b	9a84 <_dtoa_r+0xf84>
    9cf8:	f0000023 	adrp	x3, 10000 <_raise_r+0x40>
    9cfc:	f0000020 	adrp	x0, 10000 <_raise_r+0x40>
    9d00:	912b0063 	add	x3, x3, #0xac0
    9d04:	912b6000 	add	x0, x0, #0xad8
    9d08:	d2800002 	mov	x2, #0x0                   	// #0
    9d0c:	528035e1 	mov	w1, #0x1af                 	// #431
    9d10:	94000f7c 	bl	db00 <__assert_func>
    9d14:	aa1903e3 	mov	x3, x25
    9d18:	1100075c 	add	w28, w26, #0x1
    9d1c:	f9403ff9 	ldr	x25, [sp, #120]
    9d20:	17fffd86 	b	9338 <_dtoa_r+0x838>
    9d24:	aa1903e3 	mov	x3, x25
    9d28:	52800720 	mov	w0, #0x39                  	// #57
    9d2c:	f9403ff9 	ldr	x25, [sp, #120]
    9d30:	1100075c 	add	w28, w26, #0x1
    9d34:	380016a0 	strb	w0, [x21], #1
    9d38:	17fffd8e 	b	9370 <_dtoa_r+0x870>
    9d3c:	7100005f 	cmp	w2, #0x0
    9d40:	54ffdb8c 	b.gt	98b0 <_dtoa_r+0xdb0>
    9d44:	17fffeea 	b	98ec <_dtoa_r+0xdec>
    9d48:	b9408be1 	ldr	w1, [sp, #136]
    9d4c:	7100e43f 	cmp	w1, #0x39
    9d50:	54fffea0 	b.eq	9d24 <_dtoa_r+0x1224>  // b.none
    9d54:	295403e2 	ldp	w2, w0, [sp, #160]
    9d58:	aa1503f7 	mov	x23, x21
    9d5c:	aa1903e3 	mov	x3, x25
    9d60:	1100075c 	add	w28, w26, #0x1
    9d64:	1100c400 	add	w0, w0, #0x31
    9d68:	7100005f 	cmp	w2, #0x0
    9d6c:	f9403ff9 	ldr	x25, [sp, #120]
    9d70:	1a81c000 	csel	w0, w0, w1, gt
    9d74:	380016e0 	strb	w0, [x23], #1
    9d78:	17fffd85 	b	938c <_dtoa_r+0x88c>
    9d7c:	aa0003e1 	mov	x1, x0
    9d80:	17fffe3c 	b	9670 <_dtoa_r+0xb70>
    9d84:	2a1503fa 	mov	w26, w21
    9d88:	b9409bf5 	ldr	w21, [sp, #152]
    9d8c:	17fffc6e 	b	8f44 <_dtoa_r+0x444>
    9d90:	54ffdae1 	b.ne	98ec <_dtoa_r+0xdec>  // b.any
    9d94:	f94047e0 	ldr	x0, [sp, #136]
    9d98:	3707d9e0 	tbnz	w0, #0, 98d4 <_dtoa_r+0xdd4>
    9d9c:	17fffed4 	b	98ec <_dtoa_r+0xdec>
    9da0:	52800042 	mov	w2, #0x2                   	// #2
    9da4:	17fffcde 	b	911c <_dtoa_r+0x61c>
    9da8:	52800001 	mov	w1, #0x0                   	// #0
    9dac:	b9005a7f 	str	wzr, [x19, #88]
    9db0:	17fffcb8 	b	9090 <_dtoa_r+0x590>
    9db4:	f0000023 	adrp	x3, 10000 <_raise_r+0x40>
    9db8:	f0000020 	adrp	x0, 10000 <_raise_r+0x40>
    9dbc:	912b0063 	add	x3, x3, #0xac0
    9dc0:	912b6000 	add	x0, x0, #0xad8
    9dc4:	d2800002 	mov	x2, #0x0                   	// #0
    9dc8:	52805de1 	mov	w1, #0x2ef                 	// #751
    9dcc:	94000f4d 	bl	db00 <__assert_func>
    9dd0:	4b020360 	sub	w0, w27, w2
    9dd4:	b900a7e0 	str	w0, [sp, #164]
    9dd8:	36f800d5 	tbz	w21, #31, 9df0 <_dtoa_r+0x12f0>
    9ddc:	b9408be0 	ldr	w0, [sp, #136]
    9de0:	2a0003e3 	mov	w3, w0
    9de4:	4b150000 	sub	w0, w0, w21
    9de8:	b9008be0 	str	w0, [sp, #136]
    9dec:	17fffc11 	b	8e30 <_dtoa_r+0x330>
    9df0:	b9408be0 	ldr	w0, [sp, #136]
    9df4:	0b1500a5 	add	w5, w5, w21
    9df8:	0b0002a3 	add	w3, w21, w0
    9dfc:	17fffc0d 	b	8e30 <_dtoa_r+0x330>

0000000000009e00 <_malloc_trim_r>:
    9e00:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    9e04:	910003fd 	mov	x29, sp
    9e08:	a9025bf5 	stp	x21, x22, [sp, #32]
    9e0c:	90000056 	adrp	x22, 11000 <categories+0x50>
    9e10:	912802d6 	add	x22, x22, #0xa00
    9e14:	aa0003f5 	mov	x21, x0
    9e18:	a90153f3 	stp	x19, x20, [sp, #16]
    9e1c:	f9001bf7 	str	x23, [sp, #48]
    9e20:	aa0103f7 	mov	x23, x1
    9e24:	94000507 	bl	b240 <__malloc_lock>
    9e28:	f9400ac0 	ldr	x0, [x22, #16]
    9e2c:	f9400414 	ldr	x20, [x0, #8]
    9e30:	927ef694 	and	x20, x20, #0xfffffffffffffffc
    9e34:	913f7e93 	add	x19, x20, #0xfdf
    9e38:	cb170273 	sub	x19, x19, x23
    9e3c:	9274ce73 	and	x19, x19, #0xfffffffffffff000
    9e40:	d1400673 	sub	x19, x19, #0x1, lsl #12
    9e44:	f13ffe7f 	cmp	x19, #0xfff
    9e48:	5400010d 	b.le	9e68 <_malloc_trim_r+0x68>
    9e4c:	d2800001 	mov	x1, #0x0                   	// #0
    9e50:	aa1503e0 	mov	x0, x21
    9e54:	94000ea3 	bl	d8e0 <_sbrk_r>
    9e58:	f9400ac1 	ldr	x1, [x22, #16]
    9e5c:	8b140021 	add	x1, x1, x20
    9e60:	eb01001f 	cmp	x0, x1
    9e64:	54000120 	b.eq	9e88 <_malloc_trim_r+0x88>  // b.none
    9e68:	aa1503e0 	mov	x0, x21
    9e6c:	940004fd 	bl	b260 <__malloc_unlock>
    9e70:	f9401bf7 	ldr	x23, [sp, #48]
    9e74:	52800000 	mov	w0, #0x0                   	// #0
    9e78:	a94153f3 	ldp	x19, x20, [sp, #16]
    9e7c:	a9425bf5 	ldp	x21, x22, [sp, #32]
    9e80:	a8c47bfd 	ldp	x29, x30, [sp], #64
    9e84:	d65f03c0 	ret
    9e88:	cb1303e1 	neg	x1, x19
    9e8c:	aa1503e0 	mov	x0, x21
    9e90:	94000e94 	bl	d8e0 <_sbrk_r>
    9e94:	b100041f 	cmn	x0, #0x1
    9e98:	54000220 	b.eq	9edc <_malloc_trim_r+0xdc>  // b.none
    9e9c:	f0001fa2 	adrp	x2, 400000 <__lock___arc4random_mutex>
    9ea0:	cb130294 	sub	x20, x20, x19
    9ea4:	f9400ac3 	ldr	x3, [x22, #16]
    9ea8:	b2400294 	orr	x20, x20, #0x1
    9eac:	f9422041 	ldr	x1, [x2, #1088]
    9eb0:	aa1503e0 	mov	x0, x21
    9eb4:	f9000474 	str	x20, [x3, #8]
    9eb8:	cb130021 	sub	x1, x1, x19
    9ebc:	f9022041 	str	x1, [x2, #1088]
    9ec0:	940004e8 	bl	b260 <__malloc_unlock>
    9ec4:	f9401bf7 	ldr	x23, [sp, #48]
    9ec8:	52800020 	mov	w0, #0x1                   	// #1
    9ecc:	a94153f3 	ldp	x19, x20, [sp, #16]
    9ed0:	a9425bf5 	ldp	x21, x22, [sp, #32]
    9ed4:	a8c47bfd 	ldp	x29, x30, [sp], #64
    9ed8:	d65f03c0 	ret
    9edc:	d2800001 	mov	x1, #0x0                   	// #0
    9ee0:	aa1503e0 	mov	x0, x21
    9ee4:	94000e7f 	bl	d8e0 <_sbrk_r>
    9ee8:	f9400ac2 	ldr	x2, [x22, #16]
    9eec:	cb020001 	sub	x1, x0, x2
    9ef0:	f1007c3f 	cmp	x1, #0x1f
    9ef4:	54fffbad 	b.le	9e68 <_malloc_trim_r+0x68>
    9ef8:	90000044 	adrp	x4, 11000 <categories+0x50>
    9efc:	b2400021 	orr	x1, x1, #0x1
    9f00:	f9000441 	str	x1, [x2, #8]
    9f04:	f0001fa3 	adrp	x3, 400000 <__lock___arc4random_mutex>
    9f08:	f944f881 	ldr	x1, [x4, #2544]
    9f0c:	cb010000 	sub	x0, x0, x1
    9f10:	f9022060 	str	x0, [x3, #1088]
    9f14:	17ffffd5 	b	9e68 <_malloc_trim_r+0x68>
	...

0000000000009f20 <_free_r>:
    9f20:	b4000921 	cbz	x1, a044 <_free_r+0x124>
    9f24:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    9f28:	910003fd 	mov	x29, sp
    9f2c:	a90153f3 	stp	x19, x20, [sp, #16]
    9f30:	aa0103f3 	mov	x19, x1
    9f34:	aa0003f4 	mov	x20, x0
    9f38:	940004c2 	bl	b240 <__malloc_lock>
    9f3c:	f85f8265 	ldur	x5, [x19, #-8]
    9f40:	d1004263 	sub	x3, x19, #0x10
    9f44:	90000044 	adrp	x4, 11000 <categories+0x50>
    9f48:	91280084 	add	x4, x4, #0xa00
    9f4c:	927ff8a2 	and	x2, x5, #0xfffffffffffffffe
    9f50:	924000a7 	and	x7, x5, #0x1
    9f54:	8b020060 	add	x0, x3, x2
    9f58:	f9400886 	ldr	x6, [x4, #16]
    9f5c:	f9400401 	ldr	x1, [x0, #8]
    9f60:	927ef421 	and	x1, x1, #0xfffffffffffffffc
    9f64:	eb0000df 	cmp	x6, x0
    9f68:	54000c20 	b.eq	a0ec <_free_r+0x1cc>  // b.none
    9f6c:	8b010006 	add	x6, x0, x1
    9f70:	f9000401 	str	x1, [x0, #8]
    9f74:	f94004c6 	ldr	x6, [x6, #8]
    9f78:	924000c6 	and	x6, x6, #0x1
    9f7c:	b5000487 	cbnz	x7, a00c <_free_r+0xec>
    9f80:	f85f0267 	ldur	x7, [x19, #-16]
    9f84:	90000045 	adrp	x5, 11000 <categories+0x50>
    9f88:	912840a5 	add	x5, x5, #0xa10
    9f8c:	cb070063 	sub	x3, x3, x7
    9f90:	8b070042 	add	x2, x2, x7
    9f94:	f9400867 	ldr	x7, [x3, #16]
    9f98:	eb0500ff 	cmp	x7, x5
    9f9c:	54000960 	b.eq	a0c8 <_free_r+0x1a8>  // b.none
    9fa0:	f9400c68 	ldr	x8, [x3, #24]
    9fa4:	f9000ce8 	str	x8, [x7, #24]
    9fa8:	f9000907 	str	x7, [x8, #16]
    9fac:	b4000c86 	cbz	x6, a13c <_free_r+0x21c>
    9fb0:	b2400041 	orr	x1, x2, #0x1
    9fb4:	f9000461 	str	x1, [x3, #8]
    9fb8:	f9000002 	str	x2, [x0]
    9fbc:	f107fc5f 	cmp	x2, #0x1ff
    9fc0:	540004e8 	b.hi	a05c <_free_r+0x13c>  // b.pmore
    9fc4:	d343fc42 	lsr	x2, x2, #3
    9fc8:	d2800021 	mov	x1, #0x1                   	// #1
    9fcc:	11000440 	add	w0, w2, #0x1
    9fd0:	f9400485 	ldr	x5, [x4, #8]
    9fd4:	d37c7800 	ubfiz	x0, x0, #4, #31
    9fd8:	8b000080 	add	x0, x4, x0
    9fdc:	13027c42 	asr	w2, w2, #2
    9fe0:	9ac22021 	lsl	x1, x1, x2
    9fe4:	aa050021 	orr	x1, x1, x5
    9fe8:	f85f0402 	ldr	x2, [x0], #-16
    9fec:	f9000481 	str	x1, [x4, #8]
    9ff0:	a9010062 	stp	x2, x0, [x3, #16]
    9ff4:	f9000803 	str	x3, [x0, #16]
    9ff8:	f9000c43 	str	x3, [x2, #24]
    9ffc:	aa1403e0 	mov	x0, x20
    a000:	a94153f3 	ldp	x19, x20, [sp, #16]
    a004:	a8c27bfd 	ldp	x29, x30, [sp], #32
    a008:	14000496 	b	b260 <__malloc_unlock>
    a00c:	b50001e6 	cbnz	x6, a048 <_free_r+0x128>
    a010:	f0000025 	adrp	x5, 11000 <categories+0x50>
    a014:	8b010042 	add	x2, x2, x1
    a018:	912840a5 	add	x5, x5, #0xa10
    a01c:	f9400801 	ldr	x1, [x0, #16]
    a020:	b2400046 	orr	x6, x2, #0x1
    a024:	eb05003f 	cmp	x1, x5
    a028:	54000b00 	b.eq	a188 <_free_r+0x268>  // b.none
    a02c:	f9400c00 	ldr	x0, [x0, #24]
    a030:	f9000c20 	str	x0, [x1, #24]
    a034:	f9000801 	str	x1, [x0, #16]
    a038:	f9000466 	str	x6, [x3, #8]
    a03c:	f8226862 	str	x2, [x3, x2]
    a040:	17ffffdf 	b	9fbc <_free_r+0x9c>
    a044:	d65f03c0 	ret
    a048:	b24000a5 	orr	x5, x5, #0x1
    a04c:	f9000465 	str	x5, [x3, #8]
    a050:	f8226862 	str	x2, [x3, x2]
    a054:	f107fc5f 	cmp	x2, #0x1ff
    a058:	54fffb69 	b.ls	9fc4 <_free_r+0xa4>  // b.plast
    a05c:	d349fc40 	lsr	x0, x2, #9
    a060:	f127fc5f 	cmp	x2, #0x9ff
    a064:	54000708 	b.hi	a144 <_free_r+0x224>  // b.pmore
    a068:	d346fc40 	lsr	x0, x2, #6
    a06c:	1100e405 	add	w5, w0, #0x39
    a070:	1100e000 	add	w0, w0, #0x38
    a074:	d37c78a5 	ubfiz	x5, x5, #4, #31
    a078:	8b050085 	add	x5, x4, x5
    a07c:	f85f04a1 	ldr	x1, [x5], #-16
    a080:	eb0100bf 	cmp	x5, x1
    a084:	540000a1 	b.ne	a098 <_free_r+0x178>  // b.any
    a088:	14000045 	b	a19c <_free_r+0x27c>
    a08c:	f9400821 	ldr	x1, [x1, #16]
    a090:	eb0100bf 	cmp	x5, x1
    a094:	540000a0 	b.eq	a0a8 <_free_r+0x188>  // b.none
    a098:	f9400420 	ldr	x0, [x1, #8]
    a09c:	927ef400 	and	x0, x0, #0xfffffffffffffffc
    a0a0:	eb02001f 	cmp	x0, x2
    a0a4:	54ffff48 	b.hi	a08c <_free_r+0x16c>  // b.pmore
    a0a8:	f9400c25 	ldr	x5, [x1, #24]
    a0ac:	a9011461 	stp	x1, x5, [x3, #16]
    a0b0:	aa1403e0 	mov	x0, x20
    a0b4:	f90008a3 	str	x3, [x5, #16]
    a0b8:	f9000c23 	str	x3, [x1, #24]
    a0bc:	a94153f3 	ldp	x19, x20, [sp, #16]
    a0c0:	a8c27bfd 	ldp	x29, x30, [sp], #32
    a0c4:	14000467 	b	b260 <__malloc_unlock>
    a0c8:	b5000506 	cbnz	x6, a168 <_free_r+0x248>
    a0cc:	8b020021 	add	x1, x1, x2
    a0d0:	a9410002 	ldp	x2, x0, [x0, #16]
    a0d4:	f9000c40 	str	x0, [x2, #24]
    a0d8:	b2400024 	orr	x4, x1, #0x1
    a0dc:	f9000802 	str	x2, [x0, #16]
    a0e0:	f9000464 	str	x4, [x3, #8]
    a0e4:	f8216861 	str	x1, [x3, x1]
    a0e8:	17ffffc5 	b	9ffc <_free_r+0xdc>
    a0ec:	8b010041 	add	x1, x2, x1
    a0f0:	b50000e7 	cbnz	x7, a10c <_free_r+0x1ec>
    a0f4:	f85f0260 	ldur	x0, [x19, #-16]
    a0f8:	cb000063 	sub	x3, x3, x0
    a0fc:	8b000021 	add	x1, x1, x0
    a100:	a9410062 	ldp	x2, x0, [x3, #16]
    a104:	f9000c40 	str	x0, [x2, #24]
    a108:	f9000802 	str	x2, [x0, #16]
    a10c:	f0000020 	adrp	x0, 11000 <categories+0x50>
    a110:	b2400022 	orr	x2, x1, #0x1
    a114:	f9000462 	str	x2, [x3, #8]
    a118:	f944fc00 	ldr	x0, [x0, #2552]
    a11c:	f9000883 	str	x3, [x4, #16]
    a120:	eb01001f 	cmp	x0, x1
    a124:	54fff6c8 	b.hi	9ffc <_free_r+0xdc>  // b.pmore
    a128:	d0001fa1 	adrp	x1, 400000 <__lock___arc4random_mutex>
    a12c:	aa1403e0 	mov	x0, x20
    a130:	f9425021 	ldr	x1, [x1, #1184]
    a134:	97ffff33 	bl	9e00 <_malloc_trim_r>
    a138:	17ffffb1 	b	9ffc <_free_r+0xdc>
    a13c:	8b010042 	add	x2, x2, x1
    a140:	17ffffb7 	b	a01c <_free_r+0xfc>
    a144:	f100501f 	cmp	x0, #0x14
    a148:	54000189 	b.ls	a178 <_free_r+0x258>  // b.plast
    a14c:	f101501f 	cmp	x0, #0x54
    a150:	54000348 	b.hi	a1b8 <_free_r+0x298>  // b.pmore
    a154:	d34cfc40 	lsr	x0, x2, #12
    a158:	1101bc05 	add	w5, w0, #0x6f
    a15c:	1101b800 	add	w0, w0, #0x6e
    a160:	d37c78a5 	ubfiz	x5, x5, #4, #31
    a164:	17ffffc5 	b	a078 <_free_r+0x158>
    a168:	b2400041 	orr	x1, x2, #0x1
    a16c:	f9000461 	str	x1, [x3, #8]
    a170:	f9000002 	str	x2, [x0]
    a174:	17ffffa2 	b	9ffc <_free_r+0xdc>
    a178:	11017005 	add	w5, w0, #0x5c
    a17c:	11016c00 	add	w0, w0, #0x5b
    a180:	d37c78a5 	ubfiz	x5, x5, #4, #31
    a184:	17ffffbd 	b	a078 <_free_r+0x158>
    a188:	a9020c83 	stp	x3, x3, [x4, #32]
    a18c:	a9009466 	stp	x6, x5, [x3, #8]
    a190:	f9000c65 	str	x5, [x3, #24]
    a194:	f8226862 	str	x2, [x3, x2]
    a198:	17ffff99 	b	9ffc <_free_r+0xdc>
    a19c:	f9400486 	ldr	x6, [x4, #8]
    a1a0:	13027c00 	asr	w0, w0, #2
    a1a4:	d2800022 	mov	x2, #0x1                   	// #1
    a1a8:	9ac02040 	lsl	x0, x2, x0
    a1ac:	aa060000 	orr	x0, x0, x6
    a1b0:	f9000480 	str	x0, [x4, #8]
    a1b4:	17ffffbe 	b	a0ac <_free_r+0x18c>
    a1b8:	f105501f 	cmp	x0, #0x154
    a1bc:	540000c8 	b.hi	a1d4 <_free_r+0x2b4>  // b.pmore
    a1c0:	d34ffc40 	lsr	x0, x2, #15
    a1c4:	1101e005 	add	w5, w0, #0x78
    a1c8:	1101dc00 	add	w0, w0, #0x77
    a1cc:	d37c78a5 	ubfiz	x5, x5, #4, #31
    a1d0:	17ffffaa 	b	a078 <_free_r+0x158>
    a1d4:	f115501f 	cmp	x0, #0x554
    a1d8:	540000c8 	b.hi	a1f0 <_free_r+0x2d0>  // b.pmore
    a1dc:	d352fc40 	lsr	x0, x2, #18
    a1e0:	1101f405 	add	w5, w0, #0x7d
    a1e4:	1101f000 	add	w0, w0, #0x7c
    a1e8:	d37c78a5 	ubfiz	x5, x5, #4, #31
    a1ec:	17ffffa3 	b	a078 <_free_r+0x158>
    a1f0:	d280fe05 	mov	x5, #0x7f0                 	// #2032
    a1f4:	52800fc0 	mov	w0, #0x7e                  	// #126
    a1f8:	17ffffa0 	b	a078 <_free_r+0x158>
    a1fc:	00000000 	udf	#0

000000000000a200 <_findenv_r>:
    a200:	a9bb7bfd 	stp	x29, x30, [sp, #-80]!
    a204:	910003fd 	mov	x29, sp
    a208:	a90363f7 	stp	x23, x24, [sp, #48]
    a20c:	90000058 	adrp	x24, 12000 <__malloc_av_+0x600>
    a210:	aa0003f7 	mov	x23, x0
    a214:	a90153f3 	stp	x19, x20, [sp, #16]
    a218:	a9025bf5 	stp	x21, x22, [sp, #32]
    a21c:	aa0103f5 	mov	x21, x1
    a220:	aa0203f6 	mov	x22, x2
    a224:	94000e87 	bl	dc40 <__env_lock>
    a228:	f9410b14 	ldr	x20, [x24, #528]
    a22c:	b40003b4 	cbz	x20, a2a0 <_findenv_r+0xa0>
    a230:	394002a3 	ldrb	w3, [x21]
    a234:	aa1503f3 	mov	x19, x21
    a238:	7100f47f 	cmp	w3, #0x3d
    a23c:	7a401864 	ccmp	w3, #0x0, #0x4, ne	// ne = any
    a240:	540000a0 	b.eq	a254 <_findenv_r+0x54>  // b.none
    a244:	38401e63 	ldrb	w3, [x19, #1]!
    a248:	7100f47f 	cmp	w3, #0x3d
    a24c:	7a401864 	ccmp	w3, #0x0, #0x4, ne	// ne = any
    a250:	54ffffa1 	b.ne	a244 <_findenv_r+0x44>  // b.any
    a254:	7100f47f 	cmp	w3, #0x3d
    a258:	54000240 	b.eq	a2a0 <_findenv_r+0xa0>  // b.none
    a25c:	f9400280 	ldr	x0, [x20]
    a260:	cb150273 	sub	x19, x19, x21
    a264:	b40001e0 	cbz	x0, a2a0 <_findenv_r+0xa0>
    a268:	93407e73 	sxtw	x19, w19
    a26c:	f90023f9 	str	x25, [sp, #64]
    a270:	aa1303e2 	mov	x2, x19
    a274:	aa1503e1 	mov	x1, x21
    a278:	94000db2 	bl	d940 <strncmp>
    a27c:	350000c0 	cbnz	w0, a294 <_findenv_r+0x94>
    a280:	f9400280 	ldr	x0, [x20]
    a284:	8b130019 	add	x25, x0, x19
    a288:	38736800 	ldrb	w0, [x0, x19]
    a28c:	7100f41f 	cmp	w0, #0x3d
    a290:	54000180 	b.eq	a2c0 <_findenv_r+0xc0>  // b.none
    a294:	f8408e80 	ldr	x0, [x20, #8]!
    a298:	b5fffec0 	cbnz	x0, a270 <_findenv_r+0x70>
    a29c:	f94023f9 	ldr	x25, [sp, #64]
    a2a0:	aa1703e0 	mov	x0, x23
    a2a4:	94000e6f 	bl	dc60 <__env_unlock>
    a2a8:	d2800000 	mov	x0, #0x0                   	// #0
    a2ac:	a94153f3 	ldp	x19, x20, [sp, #16]
    a2b0:	a9425bf5 	ldp	x21, x22, [sp, #32]
    a2b4:	a94363f7 	ldp	x23, x24, [sp, #48]
    a2b8:	a8c57bfd 	ldp	x29, x30, [sp], #80
    a2bc:	d65f03c0 	ret
    a2c0:	f9410b01 	ldr	x1, [x24, #528]
    a2c4:	aa1703e0 	mov	x0, x23
    a2c8:	cb010281 	sub	x1, x20, x1
    a2cc:	9343fc21 	asr	x1, x1, #3
    a2d0:	b90002c1 	str	w1, [x22]
    a2d4:	94000e63 	bl	dc60 <__env_unlock>
    a2d8:	91000720 	add	x0, x25, #0x1
    a2dc:	f94023f9 	ldr	x25, [sp, #64]
    a2e0:	a94153f3 	ldp	x19, x20, [sp, #16]
    a2e4:	a9425bf5 	ldp	x21, x22, [sp, #32]
    a2e8:	a94363f7 	ldp	x23, x24, [sp, #48]
    a2ec:	a8c57bfd 	ldp	x29, x30, [sp], #80
    a2f0:	d65f03c0 	ret
	...

000000000000a300 <_getenv_r>:
    a300:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    a304:	910003fd 	mov	x29, sp
    a308:	910073e2 	add	x2, sp, #0x1c
    a30c:	97ffffbd 	bl	a200 <_findenv_r>
    a310:	a8c27bfd 	ldp	x29, x30, [sp], #32
    a314:	d65f03c0 	ret
	...

000000000000a320 <_malloc_r>:
    a320:	a9ba7bfd 	stp	x29, x30, [sp, #-96]!
    a324:	910003fd 	mov	x29, sp
    a328:	a90153f3 	stp	x19, x20, [sp, #16]
    a32c:	91005c34 	add	x20, x1, #0x17
    a330:	a9025bf5 	stp	x21, x22, [sp, #32]
    a334:	aa0003f6 	mov	x22, x0
    a338:	f100ba9f 	cmp	x20, #0x2e
    a33c:	54000ca8 	b.hi	a4d0 <_malloc_r+0x1b0>  // b.pmore
    a340:	f100803f 	cmp	x1, #0x20
    a344:	54001d88 	b.hi	a6f4 <_malloc_r+0x3d4>  // b.pmore
    a348:	940003be 	bl	b240 <__malloc_lock>
    a34c:	d2800414 	mov	x20, #0x20                  	// #32
    a350:	d2800a01 	mov	x1, #0x50                  	// #80
    a354:	52800080 	mov	w0, #0x4                   	// #4
    a358:	f0000035 	adrp	x21, 11000 <categories+0x50>
    a35c:	912802b5 	add	x21, x21, #0xa00
    a360:	8b0102a1 	add	x1, x21, x1
    a364:	11000800 	add	w0, w0, #0x2
    a368:	d1004021 	sub	x1, x1, #0x10
    a36c:	f9400c33 	ldr	x19, [x1, #24]
    a370:	eb01027f 	cmp	x19, x1
    a374:	540021a1 	b.ne	a7a8 <_malloc_r+0x488>  // b.any
    a378:	f94012b3 	ldr	x19, [x21, #32]
    a37c:	f0000026 	adrp	x6, 11000 <categories+0x50>
    a380:	912840c6 	add	x6, x6, #0xa10
    a384:	eb06027f 	cmp	x19, x6
    a388:	54000f40 	b.eq	a570 <_malloc_r+0x250>  // b.none
    a38c:	f9400661 	ldr	x1, [x19, #8]
    a390:	927ef421 	and	x1, x1, #0xfffffffffffffffc
    a394:	cb140022 	sub	x2, x1, x20
    a398:	f1007c5f 	cmp	x2, #0x1f
    a39c:	54002aac 	b.gt	a8f0 <_malloc_r+0x5d0>
    a3a0:	a9021aa6 	stp	x6, x6, [x21, #32]
    a3a4:	b6f81c02 	tbz	x2, #63, a724 <_malloc_r+0x404>
    a3a8:	f94006a5 	ldr	x5, [x21, #8]
    a3ac:	f107fc3f 	cmp	x1, #0x1ff
    a3b0:	540022a8 	b.hi	a804 <_malloc_r+0x4e4>  // b.pmore
    a3b4:	d343fc21 	lsr	x1, x1, #3
    a3b8:	d2800023 	mov	x3, #0x1                   	// #1
    a3bc:	11000422 	add	w2, w1, #0x1
    a3c0:	13027c21 	asr	w1, w1, #2
    a3c4:	d37c7842 	ubfiz	x2, x2, #4, #31
    a3c8:	8b0202a2 	add	x2, x21, x2
    a3cc:	9ac12061 	lsl	x1, x3, x1
    a3d0:	aa0100a5 	orr	x5, x5, x1
    a3d4:	f85f0441 	ldr	x1, [x2], #-16
    a3d8:	f90006a5 	str	x5, [x21, #8]
    a3dc:	a9010a61 	stp	x1, x2, [x19, #16]
    a3e0:	f9000853 	str	x19, [x2, #16]
    a3e4:	f9000c33 	str	x19, [x1, #24]
    a3e8:	13027c01 	asr	w1, w0, #2
    a3ec:	d2800024 	mov	x4, #0x1                   	// #1
    a3f0:	9ac12084 	lsl	x4, x4, x1
    a3f4:	eb05009f 	cmp	x4, x5
    a3f8:	54000c88 	b.hi	a588 <_malloc_r+0x268>  // b.pmore
    a3fc:	ea05009f 	tst	x4, x5
    a400:	540000c1 	b.ne	a418 <_malloc_r+0xf8>  // b.any
    a404:	121e7400 	and	w0, w0, #0xfffffffc
    a408:	d37ff884 	lsl	x4, x4, #1
    a40c:	11001000 	add	w0, w0, #0x4
    a410:	ea05009f 	tst	x4, x5
    a414:	54ffffa0 	b.eq	a408 <_malloc_r+0xe8>  // b.none
    a418:	928001e9 	mov	x9, #0xfffffffffffffff0    	// #-16
    a41c:	11000407 	add	w7, w0, #0x1
    a420:	2a0003e8 	mov	w8, w0
    a424:	531f78e7 	lsl	w7, w7, #1
    a428:	8b27cd27 	add	x7, x9, w7, sxtw #3
    a42c:	8b0702a7 	add	x7, x21, x7
    a430:	aa0703e5 	mov	x5, x7
    a434:	f9400ca1 	ldr	x1, [x5, #24]
    a438:	14000009 	b	a45c <_malloc_r+0x13c>
    a43c:	f9400422 	ldr	x2, [x1, #8]
    a440:	aa0103f3 	mov	x19, x1
    a444:	f9400c21 	ldr	x1, [x1, #24]
    a448:	927ef442 	and	x2, x2, #0xfffffffffffffffc
    a44c:	cb140043 	sub	x3, x2, x20
    a450:	f1007c7f 	cmp	x3, #0x1f
    a454:	540021cc 	b.gt	a88c <_malloc_r+0x56c>
    a458:	b6f82383 	tbz	x3, #63, a8c8 <_malloc_r+0x5a8>
    a45c:	eb0100bf 	cmp	x5, x1
    a460:	54fffee1 	b.ne	a43c <_malloc_r+0x11c>  // b.any
    a464:	7100f91f 	cmp	w8, #0x3e
    a468:	540026ec 	b.gt	a944 <_malloc_r+0x624>
    a46c:	11000908 	add	w8, w8, #0x2
    a470:	910080a5 	add	x5, x5, #0x20
    a474:	f240051f 	tst	x8, #0x3
    a478:	54fffde1 	b.ne	a434 <_malloc_r+0x114>  // b.any
    a47c:	14000005 	b	a490 <_malloc_r+0x170>
    a480:	f85f04e1 	ldr	x1, [x7], #-16
    a484:	51000400 	sub	w0, w0, #0x1
    a488:	eb07003f 	cmp	x1, x7
    a48c:	54003221 	b.ne	aad0 <_malloc_r+0x7b0>  // b.any
    a490:	f240041f 	tst	x0, #0x3
    a494:	54ffff61 	b.ne	a480 <_malloc_r+0x160>  // b.any
    a498:	f94006a0 	ldr	x0, [x21, #8]
    a49c:	8a240000 	bic	x0, x0, x4
    a4a0:	f90006a0 	str	x0, [x21, #8]
    a4a4:	d37ff884 	lsl	x4, x4, #1
    a4a8:	d1000481 	sub	x1, x4, #0x1
    a4ac:	eb00003f 	cmp	x1, x0
    a4b0:	54000083 	b.cc	a4c0 <_malloc_r+0x1a0>  // b.lo, b.ul, b.last
    a4b4:	14000035 	b	a588 <_malloc_r+0x268>
    a4b8:	d37ff884 	lsl	x4, x4, #1
    a4bc:	11001108 	add	w8, w8, #0x4
    a4c0:	ea00009f 	tst	x4, x0
    a4c4:	54ffffa0 	b.eq	a4b8 <_malloc_r+0x198>  // b.none
    a4c8:	2a0803e0 	mov	w0, w8
    a4cc:	17ffffd4 	b	a41c <_malloc_r+0xfc>
    a4d0:	927cee94 	and	x20, x20, #0xfffffffffffffff0
    a4d4:	b2407be2 	mov	x2, #0x7fffffff            	// #2147483647
    a4d8:	eb02029f 	cmp	x20, x2
    a4dc:	fa549022 	ccmp	x1, x20, #0x2, ls	// ls = plast
    a4e0:	540010a8 	b.hi	a6f4 <_malloc_r+0x3d4>  // b.pmore
    a4e4:	94000357 	bl	b240 <__malloc_lock>
    a4e8:	f107de9f 	cmp	x20, #0x1f7
    a4ec:	54002f69 	b.ls	aad8 <_malloc_r+0x7b8>  // b.plast
    a4f0:	d349fe81 	lsr	x1, x20, #9
    a4f4:	b4001101 	cbz	x1, a714 <_malloc_r+0x3f4>
    a4f8:	f100103f 	cmp	x1, #0x4
    a4fc:	54001b68 	b.hi	a868 <_malloc_r+0x548>  // b.pmore
    a500:	d346fe81 	lsr	x1, x20, #6
    a504:	1100e420 	add	w0, w1, #0x39
    a508:	1100e025 	add	w5, w1, #0x38
    a50c:	d37c7804 	ubfiz	x4, x0, #4, #31
    a510:	f0000035 	adrp	x21, 11000 <categories+0x50>
    a514:	912802b5 	add	x21, x21, #0xa00
    a518:	8b0402a4 	add	x4, x21, x4
    a51c:	d1004084 	sub	x4, x4, #0x10
    a520:	f9400c93 	ldr	x19, [x4, #24]
    a524:	eb13009f 	cmp	x4, x19
    a528:	540000e1 	b.ne	a544 <_malloc_r+0x224>  // b.any
    a52c:	17ffff93 	b	a378 <_malloc_r+0x58>
    a530:	f9400e63 	ldr	x3, [x19, #24]
    a534:	b6f815c2 	tbz	x2, #63, a7ec <_malloc_r+0x4cc>
    a538:	aa0303f3 	mov	x19, x3
    a53c:	eb03009f 	cmp	x4, x3
    a540:	54fff1c0 	b.eq	a378 <_malloc_r+0x58>  // b.none
    a544:	f9400661 	ldr	x1, [x19, #8]
    a548:	927ef421 	and	x1, x1, #0xfffffffffffffffc
    a54c:	cb140022 	sub	x2, x1, x20
    a550:	f1007c5f 	cmp	x2, #0x1f
    a554:	54fffeed 	b.le	a530 <_malloc_r+0x210>
    a558:	f94012b3 	ldr	x19, [x21, #32]
    a55c:	f0000026 	adrp	x6, 11000 <categories+0x50>
    a560:	912840c6 	add	x6, x6, #0xa10
    a564:	2a0503e0 	mov	w0, w5
    a568:	eb06027f 	cmp	x19, x6
    a56c:	54fff101 	b.ne	a38c <_malloc_r+0x6c>  // b.any
    a570:	f94006a5 	ldr	x5, [x21, #8]
    a574:	13027c01 	asr	w1, w0, #2
    a578:	d2800024 	mov	x4, #0x1                   	// #1
    a57c:	9ac12084 	lsl	x4, x4, x1
    a580:	eb05009f 	cmp	x4, x5
    a584:	54fff3c9 	b.ls	a3fc <_malloc_r+0xdc>  // b.plast
    a588:	a9046bf9 	stp	x25, x26, [sp, #64]
    a58c:	f9400ab3 	ldr	x19, [x21, #16]
    a590:	f9400662 	ldr	x2, [x19, #8]
    a594:	927ef459 	and	x25, x2, #0xfffffffffffffffc
    a598:	eb140320 	subs	x0, x25, x20
    a59c:	fa5f2804 	ccmp	x0, #0x1f, #0x4, cs	// cs = hs, nlast
    a5a0:	54000e6c 	b.gt	a76c <_malloc_r+0x44c>
    a5a4:	d0001fa1 	adrp	x1, 400000 <__lock___arc4random_mutex>
    a5a8:	a90573fb 	stp	x27, x28, [sp, #80]
    a5ac:	f000003c 	adrp	x28, 11000 <categories+0x50>
    a5b0:	f9425021 	ldr	x1, [x1, #1184]
    a5b4:	d28203e3 	mov	x3, #0x101f                	// #4127
    a5b8:	f944fb82 	ldr	x2, [x28, #2544]
    a5bc:	8b010281 	add	x1, x20, x1
    a5c0:	a90363f7 	stp	x23, x24, [sp, #48]
    a5c4:	8b030037 	add	x23, x1, x3
    a5c8:	b100045f 	cmn	x2, #0x1
    a5cc:	91008021 	add	x1, x1, #0x20
    a5d0:	9274cef7 	and	x23, x23, #0xfffffffffffff000
    a5d4:	9a8112f7 	csel	x23, x23, x1, ne	// ne = any
    a5d8:	aa1603e0 	mov	x0, x22
    a5dc:	aa1703e1 	mov	x1, x23
    a5e0:	8b190278 	add	x24, x19, x25
    a5e4:	94000cbf 	bl	d8e0 <_sbrk_r>
    a5e8:	aa0003fa 	mov	x26, x0
    a5ec:	b100041f 	cmn	x0, #0x1
    a5f0:	54000ae0 	b.eq	a74c <_malloc_r+0x42c>  // b.none
    a5f4:	eb00031f 	cmp	x24, x0
    a5f8:	54000a68 	b.hi	a744 <_malloc_r+0x424>  // b.pmore
    a5fc:	d0001fbb 	adrp	x27, 400000 <__lock___arc4random_mutex>
    a600:	f9422361 	ldr	x1, [x27, #1088]
    a604:	8b0102e1 	add	x1, x23, x1
    a608:	f9022361 	str	x1, [x27, #1088]
    a60c:	540020e0 	b.eq	aa28 <_malloc_r+0x708>  // b.none
    a610:	f944fb80 	ldr	x0, [x28, #2544]
    a614:	b100041f 	cmn	x0, #0x1
    a618:	54002160 	b.eq	aa44 <_malloc_r+0x724>  // b.none
    a61c:	cb180340 	sub	x0, x26, x24
    a620:	8b010000 	add	x0, x0, x1
    a624:	f9022360 	str	x0, [x27, #1088]
    a628:	f2400f5c 	ands	x28, x26, #0xf
    a62c:	54001b40 	b.eq	a994 <_malloc_r+0x674>  // b.none
    a630:	cb1c035a 	sub	x26, x26, x28
    a634:	d2820201 	mov	x1, #0x1010                	// #4112
    a638:	9100435a 	add	x26, x26, #0x10
    a63c:	cb1c0021 	sub	x1, x1, x28
    a640:	8b170357 	add	x23, x26, x23
    a644:	aa1603e0 	mov	x0, x22
    a648:	cb170021 	sub	x1, x1, x23
    a64c:	92402c38 	and	x24, x1, #0xfff
    a650:	aa1803e1 	mov	x1, x24
    a654:	94000ca3 	bl	d8e0 <_sbrk_r>
    a658:	b100041f 	cmn	x0, #0x1
    a65c:	54002140 	b.eq	aa84 <_malloc_r+0x764>  // b.none
    a660:	cb1a0000 	sub	x0, x0, x26
    a664:	8b180017 	add	x23, x0, x24
    a668:	f9422360 	ldr	x0, [x27, #1088]
    a66c:	f9000aba 	str	x26, [x21, #16]
    a670:	b24002f7 	orr	x23, x23, #0x1
    a674:	f9000757 	str	x23, [x26, #8]
    a678:	8b000301 	add	x1, x24, x0
    a67c:	f9022361 	str	x1, [x27, #1088]
    a680:	eb15027f 	cmp	x19, x21
    a684:	54000200 	b.eq	a6c4 <_malloc_r+0x3a4>  // b.none
    a688:	f1007f3f 	cmp	x25, #0x1f
    a68c:	54001989 	b.ls	a9bc <_malloc_r+0x69c>  // b.plast
    a690:	f9400660 	ldr	x0, [x19, #8]
    a694:	f0000023 	adrp	x3, 11000 <categories+0x50>
    a698:	d1006322 	sub	x2, x25, #0x18
    a69c:	3dc0047f 	ldr	q31, [x3, #16]
    a6a0:	927cec42 	and	x2, x2, #0xfffffffffffffff0
    a6a4:	8b020263 	add	x3, x19, x2
    a6a8:	92400000 	and	x0, x0, #0x1
    a6ac:	aa020000 	orr	x0, x0, x2
    a6b0:	f9000660 	str	x0, [x19, #8]
    a6b4:	3c80807f 	stur	q31, [x3, #8]
    a6b8:	f1007c5f 	cmp	x2, #0x1f
    a6bc:	54001548 	b.hi	a964 <_malloc_r+0x644>  // b.pmore
    a6c0:	f9400757 	ldr	x23, [x26, #8]
    a6c4:	d0001fa0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    a6c8:	f9424c02 	ldr	x2, [x0, #1176]
    a6cc:	eb01005f 	cmp	x2, x1
    a6d0:	54000042 	b.cs	a6d8 <_malloc_r+0x3b8>  // b.hs, b.nlast
    a6d4:	f9024c01 	str	x1, [x0, #1176]
    a6d8:	d0001fa0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    a6dc:	f9424802 	ldr	x2, [x0, #1168]
    a6e0:	eb01005f 	cmp	x2, x1
    a6e4:	54000042 	b.cs	a6ec <_malloc_r+0x3cc>  // b.hs, b.nlast
    a6e8:	f9024801 	str	x1, [x0, #1168]
    a6ec:	aa1a03f3 	mov	x19, x26
    a6f0:	14000019 	b	a754 <_malloc_r+0x434>
    a6f4:	52800180 	mov	w0, #0xc                   	// #12
    a6f8:	b90002c0 	str	w0, [x22]
    a6fc:	d2800013 	mov	x19, #0x0                   	// #0
    a700:	aa1303e0 	mov	x0, x19
    a704:	a94153f3 	ldp	x19, x20, [sp, #16]
    a708:	a9425bf5 	ldp	x21, x22, [sp, #32]
    a70c:	a8c67bfd 	ldp	x29, x30, [sp], #96
    a710:	d65f03c0 	ret
    a714:	d2808004 	mov	x4, #0x400                 	// #1024
    a718:	52800800 	mov	w0, #0x40                  	// #64
    a71c:	528007e5 	mov	w5, #0x3f                  	// #63
    a720:	17ffff7c 	b	a510 <_malloc_r+0x1f0>
    a724:	8b010261 	add	x1, x19, x1
    a728:	aa1603e0 	mov	x0, x22
    a72c:	91004273 	add	x19, x19, #0x10
    a730:	f9400422 	ldr	x2, [x1, #8]
    a734:	b2400042 	orr	x2, x2, #0x1
    a738:	f9000422 	str	x2, [x1, #8]
    a73c:	940002c9 	bl	b260 <__malloc_unlock>
    a740:	17fffff0 	b	a700 <_malloc_r+0x3e0>
    a744:	eb15027f 	cmp	x19, x21
    a748:	54001660 	b.eq	aa14 <_malloc_r+0x6f4>  // b.none
    a74c:	f9400ab3 	ldr	x19, [x21, #16]
    a750:	f9400677 	ldr	x23, [x19, #8]
    a754:	927ef6e0 	and	x0, x23, #0xfffffffffffffffc
    a758:	eb140000 	subs	x0, x0, x20
    a75c:	fa5f2804 	ccmp	x0, #0x1f, #0x4, cs	// cs = hs, nlast
    a760:	5400132d 	b.le	a9c4 <_malloc_r+0x6a4>
    a764:	a94363f7 	ldp	x23, x24, [sp, #48]
    a768:	a94573fb 	ldp	x27, x28, [sp, #80]
    a76c:	8b140262 	add	x2, x19, x20
    a770:	b2400294 	orr	x20, x20, #0x1
    a774:	f9000674 	str	x20, [x19, #8]
    a778:	b2400001 	orr	x1, x0, #0x1
    a77c:	f9000aa2 	str	x2, [x21, #16]
    a780:	f9000441 	str	x1, [x2, #8]
    a784:	aa1603e0 	mov	x0, x22
    a788:	91004273 	add	x19, x19, #0x10
    a78c:	940002b5 	bl	b260 <__malloc_unlock>
    a790:	aa1303e0 	mov	x0, x19
    a794:	a9446bf9 	ldp	x25, x26, [sp, #64]
    a798:	a94153f3 	ldp	x19, x20, [sp, #16]
    a79c:	a9425bf5 	ldp	x21, x22, [sp, #32]
    a7a0:	a8c67bfd 	ldp	x29, x30, [sp], #96
    a7a4:	d65f03c0 	ret
    a7a8:	a9409261 	ldp	x1, x4, [x19, #8]
    a7ac:	aa1603e0 	mov	x0, x22
    a7b0:	f9400e63 	ldr	x3, [x19, #24]
    a7b4:	927ef421 	and	x1, x1, #0xfffffffffffffffc
    a7b8:	8b010261 	add	x1, x19, x1
    a7bc:	f9400422 	ldr	x2, [x1, #8]
    a7c0:	f9000c83 	str	x3, [x4, #24]
    a7c4:	b2400042 	orr	x2, x2, #0x1
    a7c8:	f9000864 	str	x4, [x3, #16]
    a7cc:	f9000422 	str	x2, [x1, #8]
    a7d0:	91004273 	add	x19, x19, #0x10
    a7d4:	940002a3 	bl	b260 <__malloc_unlock>
    a7d8:	aa1303e0 	mov	x0, x19
    a7dc:	a94153f3 	ldp	x19, x20, [sp, #16]
    a7e0:	a9425bf5 	ldp	x21, x22, [sp, #32]
    a7e4:	a8c67bfd 	ldp	x29, x30, [sp], #96
    a7e8:	d65f03c0 	ret
    a7ec:	f9400a64 	ldr	x4, [x19, #16]
    a7f0:	8b010261 	add	x1, x19, x1
    a7f4:	aa1603e0 	mov	x0, x22
    a7f8:	f9400422 	ldr	x2, [x1, #8]
    a7fc:	f9000c83 	str	x3, [x4, #24]
    a800:	17fffff1 	b	a7c4 <_malloc_r+0x4a4>
    a804:	d349fc22 	lsr	x2, x1, #9
    a808:	f127fc3f 	cmp	x1, #0x9ff
    a80c:	540008a9 	b.ls	a920 <_malloc_r+0x600>  // b.plast
    a810:	f100505f 	cmp	x2, #0x14
    a814:	54000e48 	b.hi	a9dc <_malloc_r+0x6bc>  // b.pmore
    a818:	11017044 	add	w4, w2, #0x5c
    a81c:	11016c43 	add	w3, w2, #0x5b
    a820:	d37c7884 	ubfiz	x4, x4, #4, #31
    a824:	8b0402a4 	add	x4, x21, x4
    a828:	f85f0482 	ldr	x2, [x4], #-16
    a82c:	eb02009f 	cmp	x4, x2
    a830:	540000a1 	b.ne	a844 <_malloc_r+0x524>  // b.any
    a834:	14000052 	b	a97c <_malloc_r+0x65c>
    a838:	f9400842 	ldr	x2, [x2, #16]
    a83c:	eb02009f 	cmp	x4, x2
    a840:	540000a0 	b.eq	a854 <_malloc_r+0x534>  // b.none
    a844:	f9400443 	ldr	x3, [x2, #8]
    a848:	927ef463 	and	x3, x3, #0xfffffffffffffffc
    a84c:	eb01007f 	cmp	x3, x1
    a850:	54ffff48 	b.hi	a838 <_malloc_r+0x518>  // b.pmore
    a854:	f9400c44 	ldr	x4, [x2, #24]
    a858:	a9011262 	stp	x2, x4, [x19, #16]
    a85c:	f9000893 	str	x19, [x4, #16]
    a860:	f9000c53 	str	x19, [x2, #24]
    a864:	17fffee1 	b	a3e8 <_malloc_r+0xc8>
    a868:	f100503f 	cmp	x1, #0x14
    a86c:	54000649 	b.ls	a934 <_malloc_r+0x614>  // b.plast
    a870:	f101503f 	cmp	x1, #0x54
    a874:	54000c28 	b.hi	a9f8 <_malloc_r+0x6d8>  // b.pmore
    a878:	d34cfe81 	lsr	x1, x20, #12
    a87c:	1101bc20 	add	w0, w1, #0x6f
    a880:	1101b825 	add	w5, w1, #0x6e
    a884:	d37c7804 	ubfiz	x4, x0, #4, #31
    a888:	17ffff22 	b	a510 <_malloc_r+0x1f0>
    a88c:	f9400a64 	ldr	x4, [x19, #16]
    a890:	b2400280 	orr	x0, x20, #0x1
    a894:	f9000660 	str	x0, [x19, #8]
    a898:	8b140274 	add	x20, x19, x20
    a89c:	b2400065 	orr	x5, x3, #0x1
    a8a0:	aa1603e0 	mov	x0, x22
    a8a4:	f9000c81 	str	x1, [x4, #24]
    a8a8:	f9000824 	str	x4, [x1, #16]
    a8ac:	a90252b4 	stp	x20, x20, [x21, #32]
    a8b0:	a9009a85 	stp	x5, x6, [x20, #8]
    a8b4:	f9000e86 	str	x6, [x20, #24]
    a8b8:	f8226a63 	str	x3, [x19, x2]
    a8bc:	91004273 	add	x19, x19, #0x10
    a8c0:	94000268 	bl	b260 <__malloc_unlock>
    a8c4:	17ffff8f 	b	a700 <_malloc_r+0x3e0>
    a8c8:	8b020262 	add	x2, x19, x2
    a8cc:	aa1603e0 	mov	x0, x22
    a8d0:	f8410e64 	ldr	x4, [x19, #16]!
    a8d4:	f9400443 	ldr	x3, [x2, #8]
    a8d8:	b2400063 	orr	x3, x3, #0x1
    a8dc:	f9000443 	str	x3, [x2, #8]
    a8e0:	f9000c81 	str	x1, [x4, #24]
    a8e4:	f9000824 	str	x4, [x1, #16]
    a8e8:	9400025e 	bl	b260 <__malloc_unlock>
    a8ec:	17ffff85 	b	a700 <_malloc_r+0x3e0>
    a8f0:	8b140263 	add	x3, x19, x20
    a8f4:	b2400294 	orr	x20, x20, #0x1
    a8f8:	f9000674 	str	x20, [x19, #8]
    a8fc:	b2400044 	orr	x4, x2, #0x1
    a900:	a9020ea3 	stp	x3, x3, [x21, #32]
    a904:	aa1603e0 	mov	x0, x22
    a908:	a9009864 	stp	x4, x6, [x3, #8]
    a90c:	f9000c66 	str	x6, [x3, #24]
    a910:	f8216a62 	str	x2, [x19, x1]
    a914:	91004273 	add	x19, x19, #0x10
    a918:	94000252 	bl	b260 <__malloc_unlock>
    a91c:	17ffff79 	b	a700 <_malloc_r+0x3e0>
    a920:	d346fc22 	lsr	x2, x1, #6
    a924:	1100e444 	add	w4, w2, #0x39
    a928:	1100e043 	add	w3, w2, #0x38
    a92c:	d37c7884 	ubfiz	x4, x4, #4, #31
    a930:	17ffffbd 	b	a824 <_malloc_r+0x504>
    a934:	11017020 	add	w0, w1, #0x5c
    a938:	11016c25 	add	w5, w1, #0x5b
    a93c:	d37c7804 	ubfiz	x4, x0, #4, #31
    a940:	17fffef4 	b	a510 <_malloc_r+0x1f0>
    a944:	11000508 	add	w8, w8, #0x1
    a948:	910040a5 	add	x5, x5, #0x10
    a94c:	f240051f 	tst	x8, #0x3
    a950:	54ffda00 	b.eq	a490 <_malloc_r+0x170>  // b.none
    a954:	f9400ca1 	ldr	x1, [x5, #24]
    a958:	eb0100bf 	cmp	x5, x1
    a95c:	54ffd701 	b.ne	a43c <_malloc_r+0x11c>  // b.any
    a960:	17fffff9 	b	a944 <_malloc_r+0x624>
    a964:	91004261 	add	x1, x19, #0x10
    a968:	aa1603e0 	mov	x0, x22
    a96c:	97fffd6d 	bl	9f20 <_free_r>
    a970:	f9400aba 	ldr	x26, [x21, #16]
    a974:	f9422361 	ldr	x1, [x27, #1088]
    a978:	17ffff52 	b	a6c0 <_malloc_r+0x3a0>
    a97c:	13027c63 	asr	w3, w3, #2
    a980:	d2800021 	mov	x1, #0x1                   	// #1
    a984:	9ac32021 	lsl	x1, x1, x3
    a988:	aa0100a5 	orr	x5, x5, x1
    a98c:	f90006a5 	str	x5, [x21, #8]
    a990:	17ffffb2 	b	a858 <_malloc_r+0x538>
    a994:	8b170341 	add	x1, x26, x23
    a998:	aa1603e0 	mov	x0, x22
    a99c:	cb0103e1 	neg	x1, x1
    a9a0:	92402c38 	and	x24, x1, #0xfff
    a9a4:	aa1803e1 	mov	x1, x24
    a9a8:	94000bce 	bl	d8e0 <_sbrk_r>
    a9ac:	b100041f 	cmn	x0, #0x1
    a9b0:	54ffe581 	b.ne	a660 <_malloc_r+0x340>  // b.any
    a9b4:	d2800018 	mov	x24, #0x0                   	// #0
    a9b8:	17ffff2c 	b	a668 <_malloc_r+0x348>
    a9bc:	d2800020 	mov	x0, #0x1                   	// #1
    a9c0:	f9000740 	str	x0, [x26, #8]
    a9c4:	aa1603e0 	mov	x0, x22
    a9c8:	94000226 	bl	b260 <__malloc_unlock>
    a9cc:	a94363f7 	ldp	x23, x24, [sp, #48]
    a9d0:	a9446bf9 	ldp	x25, x26, [sp, #64]
    a9d4:	a94573fb 	ldp	x27, x28, [sp, #80]
    a9d8:	17ffff49 	b	a6fc <_malloc_r+0x3dc>
    a9dc:	f101505f 	cmp	x2, #0x54
    a9e0:	54000368 	b.hi	aa4c <_malloc_r+0x72c>  // b.pmore
    a9e4:	d34cfc22 	lsr	x2, x1, #12
    a9e8:	1101bc44 	add	w4, w2, #0x6f
    a9ec:	1101b843 	add	w3, w2, #0x6e
    a9f0:	d37c7884 	ubfiz	x4, x4, #4, #31
    a9f4:	17ffff8c 	b	a824 <_malloc_r+0x504>
    a9f8:	f105503f 	cmp	x1, #0x154
    a9fc:	54000368 	b.hi	aa68 <_malloc_r+0x748>  // b.pmore
    aa00:	d34ffe81 	lsr	x1, x20, #15
    aa04:	1101e020 	add	w0, w1, #0x78
    aa08:	1101dc25 	add	w5, w1, #0x77
    aa0c:	d37c7804 	ubfiz	x4, x0, #4, #31
    aa10:	17fffec0 	b	a510 <_malloc_r+0x1f0>
    aa14:	d0001fbb 	adrp	x27, 400000 <__lock___arc4random_mutex>
    aa18:	f9422361 	ldr	x1, [x27, #1088]
    aa1c:	8b0102e1 	add	x1, x23, x1
    aa20:	f9022361 	str	x1, [x27, #1088]
    aa24:	17fffefb 	b	a610 <_malloc_r+0x2f0>
    aa28:	f2402c1f 	tst	x0, #0xfff
    aa2c:	54ffdf21 	b.ne	a610 <_malloc_r+0x2f0>  // b.any
    aa30:	f9400aba 	ldr	x26, [x21, #16]
    aa34:	8b170337 	add	x23, x25, x23
    aa38:	b24002f7 	orr	x23, x23, #0x1
    aa3c:	f9000757 	str	x23, [x26, #8]
    aa40:	17ffff21 	b	a6c4 <_malloc_r+0x3a4>
    aa44:	f904fb9a 	str	x26, [x28, #2544]
    aa48:	17fffef8 	b	a628 <_malloc_r+0x308>
    aa4c:	f105505f 	cmp	x2, #0x154
    aa50:	54000248 	b.hi	aa98 <_malloc_r+0x778>  // b.pmore
    aa54:	d34ffc22 	lsr	x2, x1, #15
    aa58:	1101e044 	add	w4, w2, #0x78
    aa5c:	1101dc43 	add	w3, w2, #0x77
    aa60:	d37c7884 	ubfiz	x4, x4, #4, #31
    aa64:	17ffff70 	b	a824 <_malloc_r+0x504>
    aa68:	f115503f 	cmp	x1, #0x554
    aa6c:	54000248 	b.hi	aab4 <_malloc_r+0x794>  // b.pmore
    aa70:	d352fe81 	lsr	x1, x20, #18
    aa74:	1101f420 	add	w0, w1, #0x7d
    aa78:	1101f025 	add	w5, w1, #0x7c
    aa7c:	d37c7804 	ubfiz	x4, x0, #4, #31
    aa80:	17fffea4 	b	a510 <_malloc_r+0x1f0>
    aa84:	d100439c 	sub	x28, x28, #0x10
    aa88:	d2800018 	mov	x24, #0x0                   	// #0
    aa8c:	8b1c02f7 	add	x23, x23, x28
    aa90:	cb1a02f7 	sub	x23, x23, x26
    aa94:	17fffef5 	b	a668 <_malloc_r+0x348>
    aa98:	f115505f 	cmp	x2, #0x554
    aa9c:	54000148 	b.hi	aac4 <_malloc_r+0x7a4>  // b.pmore
    aaa0:	d352fc22 	lsr	x2, x1, #18
    aaa4:	1101f444 	add	w4, w2, #0x7d
    aaa8:	1101f043 	add	w3, w2, #0x7c
    aaac:	d37c7884 	ubfiz	x4, x4, #4, #31
    aab0:	17ffff5d 	b	a824 <_malloc_r+0x504>
    aab4:	d280fe04 	mov	x4, #0x7f0                 	// #2032
    aab8:	52800fe0 	mov	w0, #0x7f                  	// #127
    aabc:	52800fc5 	mov	w5, #0x7e                  	// #126
    aac0:	17fffe94 	b	a510 <_malloc_r+0x1f0>
    aac4:	d280fe04 	mov	x4, #0x7f0                 	// #2032
    aac8:	52800fc3 	mov	w3, #0x7e                  	// #126
    aacc:	17ffff56 	b	a824 <_malloc_r+0x504>
    aad0:	f94006a0 	ldr	x0, [x21, #8]
    aad4:	17fffe74 	b	a4a4 <_malloc_r+0x184>
    aad8:	d343fe80 	lsr	x0, x20, #3
    aadc:	11000401 	add	w1, w0, #0x1
    aae0:	d37c7821 	ubfiz	x1, x1, #4, #31
    aae4:	17fffe1d 	b	a358 <_malloc_r+0x38>
	...

000000000000ab00 <_mbtowc_r>:
    ab00:	f0000025 	adrp	x5, 11000 <categories+0x50>
    ab04:	f94488a5 	ldr	x5, [x5, #2320]
    ab08:	aa0503f0 	mov	x16, x5
    ab0c:	d61f0200 	br	x16
	...

000000000000ab20 <__ascii_mbtowc>:
    ab20:	d10043ff 	sub	sp, sp, #0x10
    ab24:	f100003f 	cmp	x1, #0x0
    ab28:	910033e0 	add	x0, sp, #0xc
    ab2c:	9a810001 	csel	x1, x0, x1, eq	// eq = none
    ab30:	b4000122 	cbz	x2, ab54 <__ascii_mbtowc+0x34>
    ab34:	b4000163 	cbz	x3, ab60 <__ascii_mbtowc+0x40>
    ab38:	39400040 	ldrb	w0, [x2]
    ab3c:	b9000020 	str	w0, [x1]
    ab40:	39400040 	ldrb	w0, [x2]
    ab44:	7100001f 	cmp	w0, #0x0
    ab48:	1a9f07e0 	cset	w0, ne	// ne = any
    ab4c:	910043ff 	add	sp, sp, #0x10
    ab50:	d65f03c0 	ret
    ab54:	52800000 	mov	w0, #0x0                   	// #0
    ab58:	910043ff 	add	sp, sp, #0x10
    ab5c:	d65f03c0 	ret
    ab60:	12800020 	mov	w0, #0xfffffffe            	// #-2
    ab64:	17fffffa 	b	ab4c <__ascii_mbtowc+0x2c>
	...

000000000000ab80 <__utf8_mbtowc>:
    ab80:	d10043ff 	sub	sp, sp, #0x10
    ab84:	f100003f 	cmp	x1, #0x0
    ab88:	910033e5 	add	x5, sp, #0xc
    ab8c:	9a8100a1 	csel	x1, x5, x1, eq	// eq = none
    ab90:	b40004c2 	cbz	x2, ac28 <__utf8_mbtowc+0xa8>
    ab94:	b40014c3 	cbz	x3, ae2c <__utf8_mbtowc+0x2ac>
    ab98:	b9400087 	ldr	w7, [x4]
    ab9c:	aa0003e9 	mov	x9, x0
    aba0:	350003a7 	cbnz	w7, ac14 <__utf8_mbtowc+0x94>
    aba4:	39400045 	ldrb	w5, [x2]
    aba8:	52800026 	mov	w6, #0x1                   	// #1
    abac:	340003a5 	cbz	w5, ac20 <__utf8_mbtowc+0xa0>
    abb0:	7101fcbf 	cmp	w5, #0x7f
    abb4:	5400070d 	b.le	ac94 <__utf8_mbtowc+0x114>
    abb8:	510300a8 	sub	w8, w5, #0xc0
    abbc:	71007d1f 	cmp	w8, #0x1f
    abc0:	540003a8 	b.hi	ac34 <__utf8_mbtowc+0xb4>  // b.pmore
    abc4:	39001085 	strb	w5, [x4, #4]
    abc8:	350000a7 	cbnz	w7, abdc <__utf8_mbtowc+0x5c>
    abcc:	52800020 	mov	w0, #0x1                   	// #1
    abd0:	b9000080 	str	w0, [x4]
    abd4:	f100047f 	cmp	x3, #0x1
    abd8:	540012a0 	b.eq	ae2c <__utf8_mbtowc+0x2ac>  // b.none
    abdc:	3866c842 	ldrb	w2, [x2, w6, sxtw]
    abe0:	110004c0 	add	w0, w6, #0x1
    abe4:	51020043 	sub	w3, w2, #0x80
    abe8:	7100fc7f 	cmp	w3, #0x3f
    abec:	54000fc8 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    abf0:	710304bf 	cmp	w5, #0xc1
    abf4:	54000f8d 	b.le	ade4 <__utf8_mbtowc+0x264>
    abf8:	12001442 	and	w2, w2, #0x3f
    abfc:	531a10a5 	ubfiz	w5, w5, #6, #5
    ac00:	b900009f 	str	wzr, [x4]
    ac04:	2a0200a5 	orr	w5, w5, w2
    ac08:	b9000025 	str	w5, [x1]
    ac0c:	910043ff 	add	sp, sp, #0x10
    ac10:	d65f03c0 	ret
    ac14:	39401085 	ldrb	w5, [x4, #4]
    ac18:	52800006 	mov	w6, #0x0                   	// #0
    ac1c:	35fffca5 	cbnz	w5, abb0 <__utf8_mbtowc+0x30>
    ac20:	b900003f 	str	wzr, [x1]
    ac24:	b900009f 	str	wzr, [x4]
    ac28:	52800000 	mov	w0, #0x0                   	// #0
    ac2c:	910043ff 	add	sp, sp, #0x10
    ac30:	d65f03c0 	ret
    ac34:	510380a0 	sub	w0, w5, #0xe0
    ac38:	71003c1f 	cmp	w0, #0xf
    ac3c:	54000368 	b.hi	aca8 <__utf8_mbtowc+0x128>  // b.pmore
    ac40:	39001085 	strb	w5, [x4, #4]
    ac44:	350008e7 	cbnz	w7, ad60 <__utf8_mbtowc+0x1e0>
    ac48:	52800020 	mov	w0, #0x1                   	// #1
    ac4c:	b9000080 	str	w0, [x4]
    ac50:	f100047f 	cmp	x3, #0x1
    ac54:	54000ec0 	b.eq	ae2c <__utf8_mbtowc+0x2ac>  // b.none
    ac58:	3866c840 	ldrb	w0, [x2, w6, sxtw]
    ac5c:	110004c8 	add	w8, w6, #0x1
    ac60:	710380bf 	cmp	w5, #0xe0
    ac64:	54000f60 	b.eq	ae50 <__utf8_mbtowc+0x2d0>  // b.none
    ac68:	51020006 	sub	w6, w0, #0x80
    ac6c:	2a0003e7 	mov	w7, w0
    ac70:	7100fcdf 	cmp	w6, #0x3f
    ac74:	54000b88 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    ac78:	52800046 	mov	w6, #0x2                   	// #2
    ac7c:	b9000086 	str	w6, [x4]
    ac80:	39001480 	strb	w0, [x4, #5]
    ac84:	f100087f 	cmp	x3, #0x2
    ac88:	54000d20 	b.eq	ae2c <__utf8_mbtowc+0x2ac>  // b.none
    ac8c:	2a0803e6 	mov	w6, w8
    ac90:	1400003e 	b	ad88 <__utf8_mbtowc+0x208>
    ac94:	b900009f 	str	wzr, [x4]
    ac98:	52800020 	mov	w0, #0x1                   	// #1
    ac9c:	b9000025 	str	w5, [x1]
    aca0:	910043ff 	add	sp, sp, #0x10
    aca4:	d65f03c0 	ret
    aca8:	5103c0a0 	sub	w0, w5, #0xf0
    acac:	7100101f 	cmp	w0, #0x4
    acb0:	540009a8 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    acb4:	39001085 	strb	w5, [x4, #4]
    acb8:	34000827 	cbz	w7, adbc <__utf8_mbtowc+0x23c>
    acbc:	b100047f 	cmn	x3, #0x1
    acc0:	9a830463 	cinc	x3, x3, ne	// ne = any
    acc4:	710004ff 	cmp	w7, #0x1
    acc8:	54000820 	b.eq	adcc <__utf8_mbtowc+0x24c>  // b.none
    accc:	39401488 	ldrb	w8, [x4, #5]
    acd0:	7103c0bf 	cmp	w5, #0xf0
    acd4:	54000840 	b.eq	addc <__utf8_mbtowc+0x25c>  // b.none
    acd8:	7103d0bf 	cmp	w5, #0xf4
    acdc:	528011e0 	mov	w0, #0x8f                  	// #143
    ace0:	7a400104 	ccmp	w8, w0, #0x4, eq	// eq = none
    ace4:	5400080c 	b.gt	ade4 <__utf8_mbtowc+0x264>
    ace8:	51020100 	sub	w0, w8, #0x80
    acec:	7100fc1f 	cmp	w0, #0x3f
    acf0:	540007a8 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    acf4:	39001488 	strb	w8, [x4, #5]
    acf8:	710004ff 	cmp	w7, #0x1
    acfc:	540007c0 	b.eq	adf4 <__utf8_mbtowc+0x274>  // b.none
    ad00:	b9400080 	ldr	w0, [x4]
    ad04:	b100047f 	cmn	x3, #0x1
    ad08:	9a830463 	cinc	x3, x3, ne	// ne = any
    ad0c:	7100081f 	cmp	w0, #0x2
    ad10:	540007a0 	b.eq	ae04 <__utf8_mbtowc+0x284>  // b.none
    ad14:	39401887 	ldrb	w7, [x4, #6]
    ad18:	510200e0 	sub	w0, w7, #0x80
    ad1c:	7100fc1f 	cmp	w0, #0x3f
    ad20:	54000628 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    ad24:	3866c843 	ldrb	w3, [x2, w6, sxtw]
    ad28:	110004c0 	add	w0, w6, #0x1
    ad2c:	51020062 	sub	w2, w3, #0x80
    ad30:	7100fc5f 	cmp	w2, #0x3f
    ad34:	54000588 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    ad38:	530e08a2 	ubfiz	w2, w5, #18, #3
    ad3c:	53141508 	ubfiz	w8, w8, #12, #6
    ad40:	531a14e7 	ubfiz	w7, w7, #6, #6
    ad44:	12001463 	and	w3, w3, #0x3f
    ad48:	2a080042 	orr	w2, w2, w8
    ad4c:	2a0300e7 	orr	w7, w7, w3
    ad50:	2a070042 	orr	w2, w2, w7
    ad54:	b9000022 	str	w2, [x1]
    ad58:	b900009f 	str	wzr, [x4]
    ad5c:	17ffffb4 	b	ac2c <__utf8_mbtowc+0xac>
    ad60:	b100047f 	cmn	x3, #0x1
    ad64:	9a830463 	cinc	x3, x3, ne	// ne = any
    ad68:	710004ff 	cmp	w7, #0x1
    ad6c:	54fff760 	b.eq	ac58 <__utf8_mbtowc+0xd8>  // b.none
    ad70:	39401487 	ldrb	w7, [x4, #5]
    ad74:	710380bf 	cmp	w5, #0xe0
    ad78:	540005e0 	b.eq	ae34 <__utf8_mbtowc+0x2b4>  // b.none
    ad7c:	510200e0 	sub	w0, w7, #0x80
    ad80:	7100fc1f 	cmp	w0, #0x3f
    ad84:	54000308 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    ad88:	3866c843 	ldrb	w3, [x2, w6, sxtw]
    ad8c:	110004c0 	add	w0, w6, #0x1
    ad90:	51020062 	sub	w2, w3, #0x80
    ad94:	7100fc5f 	cmp	w2, #0x3f
    ad98:	54000268 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    ad9c:	53140ca2 	ubfiz	w2, w5, #12, #4
    ada0:	531a14e7 	ubfiz	w7, w7, #6, #6
    ada4:	2a070042 	orr	w2, w2, w7
    ada8:	12001463 	and	w3, w3, #0x3f
    adac:	b900009f 	str	wzr, [x4]
    adb0:	2a030042 	orr	w2, w2, w3
    adb4:	b9000022 	str	w2, [x1]
    adb8:	17ffff9d 	b	ac2c <__utf8_mbtowc+0xac>
    adbc:	52800020 	mov	w0, #0x1                   	// #1
    adc0:	b9000080 	str	w0, [x4]
    adc4:	f100047f 	cmp	x3, #0x1
    adc8:	54000320 	b.eq	ae2c <__utf8_mbtowc+0x2ac>  // b.none
    adcc:	3866c848 	ldrb	w8, [x2, w6, sxtw]
    add0:	52800027 	mov	w7, #0x1                   	// #1
    add4:	0b0700c6 	add	w6, w6, w7
    add8:	17ffffbe 	b	acd0 <__utf8_mbtowc+0x150>
    addc:	71023d1f 	cmp	w8, #0x8f
    ade0:	54fff84c 	b.gt	ace8 <__utf8_mbtowc+0x168>
    ade4:	52801141 	mov	w1, #0x8a                  	// #138
    ade8:	12800000 	mov	w0, #0xffffffff            	// #-1
    adec:	b9000121 	str	w1, [x9]
    adf0:	17ffff8f 	b	ac2c <__utf8_mbtowc+0xac>
    adf4:	52800040 	mov	w0, #0x2                   	// #2
    adf8:	b9000080 	str	w0, [x4]
    adfc:	f100087f 	cmp	x3, #0x2
    ae00:	54000160 	b.eq	ae2c <__utf8_mbtowc+0x2ac>  // b.none
    ae04:	3866c847 	ldrb	w7, [x2, w6, sxtw]
    ae08:	110004c6 	add	w6, w6, #0x1
    ae0c:	510200e0 	sub	w0, w7, #0x80
    ae10:	7100fc1f 	cmp	w0, #0x3f
    ae14:	54fffe88 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    ae18:	52800060 	mov	w0, #0x3                   	// #3
    ae1c:	b9000080 	str	w0, [x4]
    ae20:	39001887 	strb	w7, [x4, #6]
    ae24:	f1000c7f 	cmp	x3, #0x3
    ae28:	54fff7e1 	b.ne	ad24 <__utf8_mbtowc+0x1a4>  // b.any
    ae2c:	12800020 	mov	w0, #0xfffffffe            	// #-2
    ae30:	17ffff7f 	b	ac2c <__utf8_mbtowc+0xac>
    ae34:	71027cff 	cmp	w7, #0x9f
    ae38:	54fffd69 	b.ls	ade4 <__utf8_mbtowc+0x264>  // b.plast
    ae3c:	510200e0 	sub	w0, w7, #0x80
    ae40:	7100fc1f 	cmp	w0, #0x3f
    ae44:	54fffd08 	b.hi	ade4 <__utf8_mbtowc+0x264>  // b.pmore
    ae48:	39001487 	strb	w7, [x4, #5]
    ae4c:	17ffffcf 	b	ad88 <__utf8_mbtowc+0x208>
    ae50:	71027c1f 	cmp	w0, #0x9f
    ae54:	54fff0a8 	b.hi	ac68 <__utf8_mbtowc+0xe8>  // b.pmore
    ae58:	17ffffe3 	b	ade4 <__utf8_mbtowc+0x264>
    ae5c:	00000000 	udf	#0

000000000000ae60 <__sjis_mbtowc>:
    ae60:	d10043ff 	sub	sp, sp, #0x10
    ae64:	f100003f 	cmp	x1, #0x0
    ae68:	910033e5 	add	x5, sp, #0xc
    ae6c:	9a8100a1 	csel	x1, x5, x1, eq	// eq = none
    ae70:	b40004c2 	cbz	x2, af08 <__sjis_mbtowc+0xa8>
    ae74:	b4000503 	cbz	x3, af14 <__sjis_mbtowc+0xb4>
    ae78:	aa0003e6 	mov	x6, x0
    ae7c:	b9400080 	ldr	w0, [x4]
    ae80:	39400045 	ldrb	w5, [x2]
    ae84:	35000320 	cbnz	w0, aee8 <__sjis_mbtowc+0x88>
    ae88:	510204a7 	sub	w7, w5, #0x81
    ae8c:	510380a0 	sub	w0, w5, #0xe0
    ae90:	710078ff 	cmp	w7, #0x1e
    ae94:	7a4f8800 	ccmp	w0, #0xf, #0x0, hi	// hi = pmore
    ae98:	540002c8 	b.hi	aef0 <__sjis_mbtowc+0x90>  // b.pmore
    ae9c:	52800020 	mov	w0, #0x1                   	// #1
    aea0:	b9000080 	str	w0, [x4]
    aea4:	39001085 	strb	w5, [x4, #4]
    aea8:	f100047f 	cmp	x3, #0x1
    aeac:	54000340 	b.eq	af14 <__sjis_mbtowc+0xb4>  // b.none
    aeb0:	39400445 	ldrb	w5, [x2, #1]
    aeb4:	52800040 	mov	w0, #0x2                   	// #2
    aeb8:	510100a3 	sub	w3, w5, #0x40
    aebc:	510200a2 	sub	w2, w5, #0x80
    aec0:	7100f87f 	cmp	w3, #0x3e
    aec4:	52800f83 	mov	w3, #0x7c                  	// #124
    aec8:	7a438040 	ccmp	w2, w3, #0x0, hi	// hi = pmore
    aecc:	54000288 	b.hi	af1c <__sjis_mbtowc+0xbc>  // b.pmore
    aed0:	39401082 	ldrb	w2, [x4, #4]
    aed4:	0b0220a2 	add	w2, w5, w2, lsl #8
    aed8:	b9000022 	str	w2, [x1]
    aedc:	b900009f 	str	wzr, [x4]
    aee0:	910043ff 	add	sp, sp, #0x10
    aee4:	d65f03c0 	ret
    aee8:	7100041f 	cmp	w0, #0x1
    aeec:	54fffe60 	b.eq	aeb8 <__sjis_mbtowc+0x58>  // b.none
    aef0:	b9000025 	str	w5, [x1]
    aef4:	39400040 	ldrb	w0, [x2]
    aef8:	7100001f 	cmp	w0, #0x0
    aefc:	1a9f07e0 	cset	w0, ne	// ne = any
    af00:	910043ff 	add	sp, sp, #0x10
    af04:	d65f03c0 	ret
    af08:	52800000 	mov	w0, #0x0                   	// #0
    af0c:	910043ff 	add	sp, sp, #0x10
    af10:	d65f03c0 	ret
    af14:	12800020 	mov	w0, #0xfffffffe            	// #-2
    af18:	17fffffa 	b	af00 <__sjis_mbtowc+0xa0>
    af1c:	52801141 	mov	w1, #0x8a                  	// #138
    af20:	12800000 	mov	w0, #0xffffffff            	// #-1
    af24:	b90000c1 	str	w1, [x6]
    af28:	17fffff6 	b	af00 <__sjis_mbtowc+0xa0>
	...

000000000000af40 <__eucjp_mbtowc>:
    af40:	d10043ff 	sub	sp, sp, #0x10
    af44:	f100003f 	cmp	x1, #0x0
    af48:	910033e6 	add	x6, sp, #0xc
    af4c:	9a8100c1 	csel	x1, x6, x1, eq	// eq = none
    af50:	b4000742 	cbz	x2, b038 <__eucjp_mbtowc+0xf8>
    af54:	b40007c3 	cbz	x3, b04c <__eucjp_mbtowc+0x10c>
    af58:	aa0003e5 	mov	x5, x0
    af5c:	b9400080 	ldr	w0, [x4]
    af60:	39400046 	ldrb	w6, [x2]
    af64:	350004a0 	cbnz	w0, aff8 <__eucjp_mbtowc+0xb8>
    af68:	510284c7 	sub	w7, w6, #0xa1
    af6c:	510238c0 	sub	w0, w6, #0x8e
    af70:	710174ff 	cmp	w7, #0x5d
    af74:	7a418800 	ccmp	w0, #0x1, #0x0, hi	// hi = pmore
    af78:	540004a8 	b.hi	b00c <__eucjp_mbtowc+0xcc>  // b.pmore
    af7c:	52800020 	mov	w0, #0x1                   	// #1
    af80:	b9000080 	str	w0, [x4]
    af84:	39001086 	strb	w6, [x4, #4]
    af88:	f100047f 	cmp	x3, #0x1
    af8c:	54000600 	b.eq	b04c <__eucjp_mbtowc+0x10c>  // b.none
    af90:	39400447 	ldrb	w7, [x2, #1]
    af94:	52800040 	mov	w0, #0x2                   	// #2
    af98:	510284e6 	sub	w6, w7, #0xa1
    af9c:	710174df 	cmp	w6, #0x5d
    afa0:	540005a8 	b.hi	b054 <__eucjp_mbtowc+0x114>  // b.pmore
    afa4:	39401086 	ldrb	w6, [x4, #4]
    afa8:	71023cdf 	cmp	w6, #0x8f
    afac:	540003c1 	b.ne	b024 <__eucjp_mbtowc+0xe4>  // b.any
    afb0:	52800048 	mov	w8, #0x2                   	// #2
    afb4:	93407c06 	sxtw	x6, w0
    afb8:	b9000088 	str	w8, [x4]
    afbc:	39001487 	strb	w7, [x4, #5]
    afc0:	eb0300df 	cmp	x6, x3
    afc4:	54000442 	b.cs	b04c <__eucjp_mbtowc+0x10c>  // b.hs, b.nlast
    afc8:	38666847 	ldrb	w7, [x2, x6]
    afcc:	11000400 	add	w0, w0, #0x1
    afd0:	510284e2 	sub	w2, w7, #0xa1
    afd4:	7101745f 	cmp	w2, #0x5d
    afd8:	540003e8 	b.hi	b054 <__eucjp_mbtowc+0x114>  // b.pmore
    afdc:	39401482 	ldrb	w2, [x4, #5]
    afe0:	120018e7 	and	w7, w7, #0x7f
    afe4:	0b0220e2 	add	w2, w7, w2, lsl #8
    afe8:	b9000022 	str	w2, [x1]
    afec:	b900009f 	str	wzr, [x4]
    aff0:	910043ff 	add	sp, sp, #0x10
    aff4:	d65f03c0 	ret
    aff8:	2a0603e7 	mov	w7, w6
    affc:	7100041f 	cmp	w0, #0x1
    b000:	54fffcc0 	b.eq	af98 <__eucjp_mbtowc+0x58>  // b.none
    b004:	7100081f 	cmp	w0, #0x2
    b008:	540001e0 	b.eq	b044 <__eucjp_mbtowc+0x104>  // b.none
    b00c:	b9000026 	str	w6, [x1]
    b010:	39400040 	ldrb	w0, [x2]
    b014:	7100001f 	cmp	w0, #0x0
    b018:	1a9f07e0 	cset	w0, ne	// ne = any
    b01c:	910043ff 	add	sp, sp, #0x10
    b020:	d65f03c0 	ret
    b024:	0b0620e6 	add	w6, w7, w6, lsl #8
    b028:	b9000026 	str	w6, [x1]
    b02c:	b900009f 	str	wzr, [x4]
    b030:	910043ff 	add	sp, sp, #0x10
    b034:	d65f03c0 	ret
    b038:	52800000 	mov	w0, #0x0                   	// #0
    b03c:	910043ff 	add	sp, sp, #0x10
    b040:	d65f03c0 	ret
    b044:	52800020 	mov	w0, #0x1                   	// #1
    b048:	17ffffe2 	b	afd0 <__eucjp_mbtowc+0x90>
    b04c:	12800020 	mov	w0, #0xfffffffe            	// #-2
    b050:	17fffff3 	b	b01c <__eucjp_mbtowc+0xdc>
    b054:	52801141 	mov	w1, #0x8a                  	// #138
    b058:	12800000 	mov	w0, #0xffffffff            	// #-1
    b05c:	b90000a1 	str	w1, [x5]
    b060:	17ffffef 	b	b01c <__eucjp_mbtowc+0xdc>
	...

000000000000b080 <__jis_mbtowc>:
    b080:	d10043ff 	sub	sp, sp, #0x10
    b084:	f100003f 	cmp	x1, #0x0
    b088:	910033e5 	add	x5, sp, #0xc
    b08c:	9a8100a1 	csel	x1, x5, x1, eq	// eq = none
    b090:	b4000cc2 	cbz	x2, b228 <__jis_mbtowc+0x1a8>
    b094:	b40008c3 	cbz	x3, b1ac <__jis_mbtowc+0x12c>
    b098:	39400085 	ldrb	w5, [x4]
    b09c:	d000002c 	adrp	x12, 11000 <categories+0x50>
    b0a0:	d000002b 	adrp	x11, 11000 <categories+0x50>
    b0a4:	aa0003ed 	mov	x13, x0
    b0a8:	9100818c 	add	x12, x12, #0x20
    b0ac:	9101c16b 	add	x11, x11, #0x70
    b0b0:	aa0203ef 	mov	x15, x2
    b0b4:	52800009 	mov	w9, #0x0                   	// #0
    b0b8:	d2800008 	mov	x8, #0x0                   	// #0
    b0bc:	38686847 	ldrb	w7, [x2, x8]
    b0c0:	8b08004e 	add	x14, x2, x8
    b0c4:	7100a0ff 	cmp	w7, #0x28
    b0c8:	54000b80 	b.eq	b238 <__jis_mbtowc+0x1b8>  // b.none
    b0cc:	54000388 	b.hi	b13c <__jis_mbtowc+0xbc>  // b.pmore
    b0d0:	52800006 	mov	w6, #0x0                   	// #0
    b0d4:	71006cff 	cmp	w7, #0x1b
    b0d8:	540000c0 	b.eq	b0f0 <__jis_mbtowc+0x70>  // b.none
    b0dc:	52800026 	mov	w6, #0x1                   	// #1
    b0e0:	710090ff 	cmp	w7, #0x24
    b0e4:	54000060 	b.eq	b0f0 <__jis_mbtowc+0x70>  // b.none
    b0e8:	528000c6 	mov	w6, #0x6                   	// #6
    b0ec:	350003a7 	cbnz	w7, b160 <__jis_mbtowc+0xe0>
    b0f0:	d37d1ca0 	ubfiz	x0, x5, #3, #8
    b0f4:	8b254005 	add	x5, x0, w5, uxtw
    b0f8:	8b050180 	add	x0, x12, x5
    b0fc:	8b050165 	add	x5, x11, x5
    b100:	3866c80a 	ldrb	w10, [x0, w6, sxtw]
    b104:	3866c8a5 	ldrb	w5, [x5, w6, sxtw]
    b108:	71000d5f 	cmp	w10, #0x3
    b10c:	54000420 	b.eq	b190 <__jis_mbtowc+0x110>  // b.none
    b110:	54000528 	b.hi	b1b4 <__jis_mbtowc+0x134>  // b.pmore
    b114:	7100055f 	cmp	w10, #0x1
    b118:	54000600 	b.eq	b1d8 <__jis_mbtowc+0x158>  // b.none
    b11c:	7100095f 	cmp	w10, #0x2
    b120:	54000720 	b.eq	b204 <__jis_mbtowc+0x184>  // b.none
    b124:	b900009f 	str	wzr, [x4]
    b128:	11000520 	add	w0, w9, #0x1
    b12c:	394001e2 	ldrb	w2, [x15]
    b130:	b9000022 	str	w2, [x1]
    b134:	910043ff 	add	sp, sp, #0x10
    b138:	d65f03c0 	ret
    b13c:	52800086 	mov	w6, #0x4                   	// #4
    b140:	710108ff 	cmp	w7, #0x42
    b144:	54fffd60 	b.eq	b0f0 <__jis_mbtowc+0x70>  // b.none
    b148:	528000a6 	mov	w6, #0x5                   	// #5
    b14c:	710128ff 	cmp	w7, #0x4a
    b150:	54fffd00 	b.eq	b0f0 <__jis_mbtowc+0x70>  // b.none
    b154:	52800066 	mov	w6, #0x3                   	// #3
    b158:	710100ff 	cmp	w7, #0x40
    b15c:	54fffca0 	b.eq	b0f0 <__jis_mbtowc+0x70>  // b.none
    b160:	510084e0 	sub	w0, w7, #0x21
    b164:	7101741f 	cmp	w0, #0x5d
    b168:	d37d1ca0 	ubfiz	x0, x5, #3, #8
    b16c:	8b254005 	add	x5, x0, w5, uxtw
    b170:	1a9f97e6 	cset	w6, hi	// hi = pmore
    b174:	11001cc6 	add	w6, w6, #0x7
    b178:	8b050180 	add	x0, x12, x5
    b17c:	8b050165 	add	x5, x11, x5
    b180:	3866c80a 	ldrb	w10, [x0, w6, sxtw]
    b184:	3866c8a5 	ldrb	w5, [x5, w6, sxtw]
    b188:	71000d5f 	cmp	w10, #0x3
    b18c:	54fffc21 	b.ne	b110 <__jis_mbtowc+0x90>  // b.any
    b190:	91000508 	add	x8, x8, #0x1
    b194:	8b08004f 	add	x15, x2, x8
    b198:	11000528 	add	w8, w9, #0x1
    b19c:	aa0803e9 	mov	x9, x8
    b1a0:	eb03011f 	cmp	x8, x3
    b1a4:	54fff8c3 	b.cc	b0bc <__jis_mbtowc+0x3c>  // b.lo, b.ul, b.last
    b1a8:	b9000085 	str	w5, [x4]
    b1ac:	12800020 	mov	w0, #0xfffffffe            	// #-2
    b1b0:	17ffffe1 	b	b134 <__jis_mbtowc+0xb4>
    b1b4:	7100115f 	cmp	w10, #0x4
    b1b8:	54ffff00 	b.eq	b198 <__jis_mbtowc+0x118>  // b.none
    b1bc:	7100155f 	cmp	w10, #0x5
    b1c0:	54000181 	b.ne	b1f0 <__jis_mbtowc+0x170>  // b.any
    b1c4:	b900009f 	str	wzr, [x4]
    b1c8:	52800000 	mov	w0, #0x0                   	// #0
    b1cc:	b900003f 	str	wzr, [x1]
    b1d0:	910043ff 	add	sp, sp, #0x10
    b1d4:	d65f03c0 	ret
    b1d8:	11000528 	add	w8, w9, #0x1
    b1dc:	39001087 	strb	w7, [x4, #4]
    b1e0:	aa0803e9 	mov	x9, x8
    b1e4:	eb03011f 	cmp	x8, x3
    b1e8:	54fff6a3 	b.cc	b0bc <__jis_mbtowc+0x3c>  // b.lo, b.ul, b.last
    b1ec:	17ffffef 	b	b1a8 <__jis_mbtowc+0x128>
    b1f0:	52801141 	mov	w1, #0x8a                  	// #138
    b1f4:	b90001a1 	str	w1, [x13]
    b1f8:	12800000 	mov	w0, #0xffffffff            	// #-1
    b1fc:	910043ff 	add	sp, sp, #0x10
    b200:	d65f03c0 	ret
    b204:	52800020 	mov	w0, #0x1                   	// #1
    b208:	b9000080 	str	w0, [x4]
    b20c:	39401082 	ldrb	w2, [x4, #4]
    b210:	0b000120 	add	w0, w9, w0
    b214:	394001c3 	ldrb	w3, [x14]
    b218:	0b022062 	add	w2, w3, w2, lsl #8
    b21c:	b9000022 	str	w2, [x1]
    b220:	910043ff 	add	sp, sp, #0x10
    b224:	d65f03c0 	ret
    b228:	b900009f 	str	wzr, [x4]
    b22c:	52800020 	mov	w0, #0x1                   	// #1
    b230:	910043ff 	add	sp, sp, #0x10
    b234:	d65f03c0 	ret
    b238:	52800046 	mov	w6, #0x2                   	// #2
    b23c:	17ffffad 	b	b0f0 <__jis_mbtowc+0x70>

000000000000b240 <__malloc_lock>:
    b240:	b0001fa0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    b244:	91008000 	add	x0, x0, #0x20
    b248:	17ffdc2e 	b	2300 <__retarget_lock_acquire_recursive>
	...

000000000000b260 <__malloc_unlock>:
    b260:	b0001fa0 	adrp	x0, 400000 <__lock___arc4random_mutex>
    b264:	91008000 	add	x0, x0, #0x20
    b268:	17ffdc46 	b	2380 <__retarget_lock_release_recursive>
	...

000000000000b280 <_Balloc>:
    b280:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    b284:	910003fd 	mov	x29, sp
    b288:	a90153f3 	stp	x19, x20, [sp, #16]
    b28c:	aa0003f3 	mov	x19, x0
    b290:	2a0103f4 	mov	w20, w1
    b294:	f9403402 	ldr	x2, [x0, #104]
    b298:	b4000142 	cbz	x2, b2c0 <_Balloc+0x40>
    b29c:	937d7e81 	sbfiz	x1, x20, #3, #32
    b2a0:	f8616840 	ldr	x0, [x2, x1]
    b2a4:	b40001e0 	cbz	x0, b2e0 <_Balloc+0x60>
    b2a8:	f9400003 	ldr	x3, [x0]
    b2ac:	f8216843 	str	x3, [x2, x1]
    b2b0:	f900081f 	str	xzr, [x0, #16]
    b2b4:	a94153f3 	ldp	x19, x20, [sp, #16]
    b2b8:	a8c27bfd 	ldp	x29, x30, [sp], #32
    b2bc:	d65f03c0 	ret
    b2c0:	d2800822 	mov	x2, #0x41                  	// #65
    b2c4:	d2800101 	mov	x1, #0x8                   	// #8
    b2c8:	94000a2e 	bl	db80 <_calloc_r>
    b2cc:	f9003660 	str	x0, [x19, #104]
    b2d0:	aa0003e2 	mov	x2, x0
    b2d4:	b5fffe40 	cbnz	x0, b29c <_Balloc+0x1c>
    b2d8:	d2800000 	mov	x0, #0x0                   	// #0
    b2dc:	17fffff6 	b	b2b4 <_Balloc+0x34>
    b2e0:	52800021 	mov	w1, #0x1                   	// #1
    b2e4:	aa1303e0 	mov	x0, x19
    b2e8:	1ad42033 	lsl	w19, w1, w20
    b2ec:	d2800021 	mov	x1, #0x1                   	// #1
    b2f0:	93407e62 	sxtw	x2, w19
    b2f4:	91001c42 	add	x2, x2, #0x7
    b2f8:	d37ef442 	lsl	x2, x2, #2
    b2fc:	94000a21 	bl	db80 <_calloc_r>
    b300:	b4fffec0 	cbz	x0, b2d8 <_Balloc+0x58>
    b304:	29014c14 	stp	w20, w19, [x0, #8]
    b308:	17ffffea 	b	b2b0 <_Balloc+0x30>
	...

000000000000b320 <_Bfree>:
    b320:	b40000e1 	cbz	x1, b33c <_Bfree+0x1c>
    b324:	b9800822 	ldrsw	x2, [x1, #8]
    b328:	f9403403 	ldr	x3, [x0, #104]
    b32c:	d37df040 	lsl	x0, x2, #3
    b330:	f8606862 	ldr	x2, [x3, x0]
    b334:	f9000022 	str	x2, [x1]
    b338:	f8206861 	str	x1, [x3, x0]
    b33c:	d65f03c0 	ret

000000000000b340 <__multadd>:
    b340:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    b344:	91006027 	add	x7, x1, #0x18
    b348:	d2800005 	mov	x5, #0x0                   	// #0
    b34c:	910003fd 	mov	x29, sp
    b350:	a90153f3 	stp	x19, x20, [sp, #16]
    b354:	2a0303f3 	mov	w19, w3
    b358:	a9025bf5 	stp	x21, x22, [sp, #32]
    b35c:	aa0103f5 	mov	x21, x1
    b360:	aa0003f6 	mov	x22, x0
    b364:	b9401434 	ldr	w20, [x1, #20]
    b368:	b86578e4 	ldr	w4, [x7, x5, lsl #2]
    b36c:	12003c83 	and	w3, w4, #0xffff
    b370:	53107c84 	lsr	w4, w4, #16
    b374:	1b024c63 	madd	w3, w3, w2, w19
    b378:	12003c66 	and	w6, w3, #0xffff
    b37c:	53107c63 	lsr	w3, w3, #16
    b380:	1b020c83 	madd	w3, w4, w2, w3
    b384:	0b0340c4 	add	w4, w6, w3, lsl #16
    b388:	b82578e4 	str	w4, [x7, x5, lsl #2]
    b38c:	910004a5 	add	x5, x5, #0x1
    b390:	53107c73 	lsr	w19, w3, #16
    b394:	6b05029f 	cmp	w20, w5
    b398:	54fffe8c 	b.gt	b368 <__multadd+0x28>
    b39c:	34000113 	cbz	w19, b3bc <__multadd+0x7c>
    b3a0:	b9400ea0 	ldr	w0, [x21, #12]
    b3a4:	6b14001f 	cmp	w0, w20
    b3a8:	5400014d 	b.le	b3d0 <__multadd+0x90>
    b3ac:	8b34caa0 	add	x0, x21, w20, sxtw #2
    b3b0:	11000694 	add	w20, w20, #0x1
    b3b4:	b9001813 	str	w19, [x0, #24]
    b3b8:	b90016b4 	str	w20, [x21, #20]
    b3bc:	aa1503e0 	mov	x0, x21
    b3c0:	a94153f3 	ldp	x19, x20, [sp, #16]
    b3c4:	a9425bf5 	ldp	x21, x22, [sp, #32]
    b3c8:	a8c47bfd 	ldp	x29, x30, [sp], #64
    b3cc:	d65f03c0 	ret
    b3d0:	b9400aa1 	ldr	w1, [x21, #8]
    b3d4:	aa1603e0 	mov	x0, x22
    b3d8:	f9001bf7 	str	x23, [sp, #48]
    b3dc:	11000421 	add	w1, w1, #0x1
    b3e0:	97ffffa8 	bl	b280 <_Balloc>
    b3e4:	aa0003f7 	mov	x23, x0
    b3e8:	b4000280 	cbz	x0, b438 <__multadd+0xf8>
    b3ec:	b98016a2 	ldrsw	x2, [x21, #20]
    b3f0:	910042a1 	add	x1, x21, #0x10
    b3f4:	91004000 	add	x0, x0, #0x10
    b3f8:	91000842 	add	x2, x2, #0x2
    b3fc:	d37ef442 	lsl	x2, x2, #2
    b400:	97fff3c0 	bl	8300 <memcpy>
    b404:	b9800aa0 	ldrsw	x0, [x21, #8]
    b408:	f94036c1 	ldr	x1, [x22, #104]
    b40c:	d37df000 	lsl	x0, x0, #3
    b410:	f8606822 	ldr	x2, [x1, x0]
    b414:	f90002a2 	str	x2, [x21]
    b418:	f8206835 	str	x21, [x1, x0]
    b41c:	aa1703f5 	mov	x21, x23
    b420:	8b34caa0 	add	x0, x21, w20, sxtw #2
    b424:	11000694 	add	w20, w20, #0x1
    b428:	f9401bf7 	ldr	x23, [sp, #48]
    b42c:	b9001813 	str	w19, [x0, #24]
    b430:	b90016b4 	str	w20, [x21, #20]
    b434:	17ffffe2 	b	b3bc <__multadd+0x7c>
    b438:	b0000023 	adrp	x3, 10000 <_raise_r+0x40>
    b43c:	b0000020 	adrp	x0, 10000 <_raise_r+0x40>
    b440:	912b0063 	add	x3, x3, #0xac0
    b444:	912ce000 	add	x0, x0, #0xb38
    b448:	d2800002 	mov	x2, #0x0                   	// #0
    b44c:	52801741 	mov	w1, #0xba                  	// #186
    b450:	940009ac 	bl	db00 <__assert_func>
	...

000000000000b460 <__s2b>:
    b460:	a9bb7bfd 	stp	x29, x30, [sp, #-80]!
    b464:	5291c725 	mov	w5, #0x8e39                	// #36409
    b468:	72a71c65 	movk	w5, #0x38e3, lsl #16
    b46c:	910003fd 	mov	x29, sp
    b470:	a9025bf5 	stp	x21, x22, [sp, #32]
    b474:	2a0303f5 	mov	w21, w3
    b478:	11002063 	add	w3, w3, #0x8
    b47c:	a90153f3 	stp	x19, x20, [sp, #16]
    b480:	2a0203f6 	mov	w22, w2
    b484:	aa0003f4 	mov	x20, x0
    b488:	9b257c65 	smull	x5, w3, w5
    b48c:	a90363f7 	stp	x23, x24, [sp, #48]
    b490:	aa0103f3 	mov	x19, x1
    b494:	2a0403f7 	mov	w23, w4
    b498:	52800001 	mov	w1, #0x0                   	// #0
    b49c:	9361fca5 	asr	x5, x5, #33
    b4a0:	4b837ca0 	sub	w0, w5, w3, asr #31
    b4a4:	710026bf 	cmp	w21, #0x9
    b4a8:	540000cd 	b.le	b4c0 <__s2b+0x60>
    b4ac:	52800025 	mov	w5, #0x1                   	// #1
    b4b0:	531f78a5 	lsl	w5, w5, #1
    b4b4:	11000421 	add	w1, w1, #0x1
    b4b8:	6b05001f 	cmp	w0, w5
    b4bc:	54ffffac 	b.gt	b4b0 <__s2b+0x50>
    b4c0:	aa1403e0 	mov	x0, x20
    b4c4:	97ffff6f 	bl	b280 <_Balloc>
    b4c8:	aa0003e1 	mov	x1, x0
    b4cc:	b4000580 	cbz	x0, b57c <__s2b+0x11c>
    b4d0:	52800020 	mov	w0, #0x1                   	// #1
    b4d4:	2902dc20 	stp	w0, w23, [x1, #20]
    b4d8:	710026df 	cmp	w22, #0x9
    b4dc:	540002ec 	b.gt	b538 <__s2b+0xd8>
    b4e0:	91002a73 	add	x19, x19, #0xa
    b4e4:	52800136 	mov	w22, #0x9                   	// #9
    b4e8:	6b1602bf 	cmp	w21, w22
    b4ec:	540001ad 	b.le	b520 <__s2b+0xc0>
    b4f0:	4b1602b5 	sub	w21, w21, w22
    b4f4:	8b150275 	add	x21, x19, x21
    b4f8:	d503201f 	nop
    b4fc:	d503201f 	nop
    b500:	38401663 	ldrb	w3, [x19], #1
    b504:	aa1403e0 	mov	x0, x20
    b508:	52800142 	mov	w2, #0xa                   	// #10
    b50c:	5100c063 	sub	w3, w3, #0x30
    b510:	97ffff8c 	bl	b340 <__multadd>
    b514:	aa0003e1 	mov	x1, x0
    b518:	eb15027f 	cmp	x19, x21
    b51c:	54ffff21 	b.ne	b500 <__s2b+0xa0>  // b.any
    b520:	a94153f3 	ldp	x19, x20, [sp, #16]
    b524:	aa0103e0 	mov	x0, x1
    b528:	a9425bf5 	ldp	x21, x22, [sp, #32]
    b52c:	a94363f7 	ldp	x23, x24, [sp, #48]
    b530:	a8c57bfd 	ldp	x29, x30, [sp], #80
    b534:	d65f03c0 	ret
    b538:	91002678 	add	x24, x19, #0x9
    b53c:	8b364273 	add	x19, x19, w22, uxtw
    b540:	aa1803f7 	mov	x23, x24
    b544:	f90023f9 	str	x25, [sp, #64]
    b548:	51002ad9 	sub	w25, w22, #0xa
    b54c:	384016e3 	ldrb	w3, [x23], #1
    b550:	aa1403e0 	mov	x0, x20
    b554:	52800142 	mov	w2, #0xa                   	// #10
    b558:	5100c063 	sub	w3, w3, #0x30
    b55c:	97ffff79 	bl	b340 <__multadd>
    b560:	aa0003e1 	mov	x1, x0
    b564:	eb1302ff 	cmp	x23, x19
    b568:	54ffff21 	b.ne	b54c <__s2b+0xec>  // b.any
    b56c:	8b190318 	add	x24, x24, x25
    b570:	f94023f9 	ldr	x25, [sp, #64]
    b574:	91000b13 	add	x19, x24, #0x2
    b578:	17ffffdc 	b	b4e8 <__s2b+0x88>
    b57c:	b0000023 	adrp	x3, 10000 <_raise_r+0x40>
    b580:	b0000020 	adrp	x0, 10000 <_raise_r+0x40>
    b584:	912b0063 	add	x3, x3, #0xac0
    b588:	912ce000 	add	x0, x0, #0xb38
    b58c:	d2800002 	mov	x2, #0x0                   	// #0
    b590:	52801a61 	mov	w1, #0xd3                  	// #211
    b594:	f90023f9 	str	x25, [sp, #64]
    b598:	9400095a 	bl	db00 <__assert_func>
    b59c:	00000000 	udf	#0

000000000000b5a0 <__hi0bits>:
    b5a0:	2a0003e1 	mov	w1, w0
    b5a4:	529fffe2 	mov	w2, #0xffff                	// #65535
    b5a8:	52800000 	mov	w0, #0x0                   	// #0
    b5ac:	6b02003f 	cmp	w1, w2
    b5b0:	54000068 	b.hi	b5bc <__hi0bits+0x1c>  // b.pmore
    b5b4:	53103c21 	lsl	w1, w1, #16
    b5b8:	52800200 	mov	w0, #0x10                  	// #16
    b5bc:	12bfe002 	mov	w2, #0xffffff              	// #16777215
    b5c0:	6b02003f 	cmp	w1, w2
    b5c4:	54000068 	b.hi	b5d0 <__hi0bits+0x30>  // b.pmore
    b5c8:	11002000 	add	w0, w0, #0x8
    b5cc:	53185c21 	lsl	w1, w1, #8
    b5d0:	12be0002 	mov	w2, #0xfffffff             	// #268435455
    b5d4:	6b02003f 	cmp	w1, w2
    b5d8:	540000e9 	b.ls	b5f4 <__hi0bits+0x54>  // b.plast
    b5dc:	12b80002 	mov	w2, #0x3fffffff            	// #1073741823
    b5e0:	6b02003f 	cmp	w1, w2
    b5e4:	540001c8 	b.hi	b61c <__hi0bits+0x7c>  // b.pmore
    b5e8:	37e80221 	tbnz	w1, #29, b62c <__hi0bits+0x8c>
    b5ec:	11000c00 	add	w0, w0, #0x3
    b5f0:	d65f03c0 	ret
    b5f4:	531c6c22 	lsl	w2, w1, #4
    b5f8:	11001000 	add	w0, w0, #0x4
    b5fc:	12b80003 	mov	w3, #0x3fffffff            	// #1073741823
    b600:	6b03005f 	cmp	w2, w3
    b604:	540000e8 	b.hi	b620 <__hi0bits+0x80>  // b.pmore
    b608:	531a6422 	lsl	w2, w1, #6
    b60c:	37c80101 	tbnz	w1, #25, b62c <__hi0bits+0x8c>
    b610:	37f7fee2 	tbnz	w2, #30, b5ec <__hi0bits+0x4c>
    b614:	52800400 	mov	w0, #0x20                  	// #32
    b618:	d65f03c0 	ret
    b61c:	2a0103e2 	mov	w2, w1
    b620:	2a2203e2 	mvn	w2, w2
    b624:	0b427c00 	add	w0, w0, w2, lsr #31
    b628:	d65f03c0 	ret
    b62c:	11000800 	add	w0, w0, #0x2
    b630:	d65f03c0 	ret
	...

000000000000b640 <__lo0bits>:
    b640:	b9400001 	ldr	w1, [x0]
    b644:	aa0003e2 	mov	x2, x0
    b648:	f240083f 	tst	x1, #0x7
    b64c:	54000100 	b.eq	b66c <__lo0bits+0x2c>  // b.none
    b650:	52800000 	mov	w0, #0x0                   	// #0
    b654:	370000a1 	tbnz	w1, #0, b668 <__lo0bits+0x28>
    b658:	36080541 	tbz	w1, #1, b700 <__lo0bits+0xc0>
    b65c:	53017c21 	lsr	w1, w1, #1
    b660:	52800020 	mov	w0, #0x1                   	// #1
    b664:	b9000041 	str	w1, [x2]
    b668:	d65f03c0 	ret
    b66c:	72003c3f 	tst	w1, #0xffff
    b670:	54000201 	b.ne	b6b0 <__lo0bits+0x70>  // b.any
    b674:	53107c21 	lsr	w1, w1, #16
    b678:	52800200 	mov	w0, #0x10                  	// #16
    b67c:	72001c3f 	tst	w1, #0xff
    b680:	54000061 	b.ne	b68c <__lo0bits+0x4c>  // b.any
    b684:	53087c21 	lsr	w1, w1, #8
    b688:	52800300 	mov	w0, #0x18                  	// #24
    b68c:	f2400c3f 	tst	x1, #0xf
    b690:	540002c0 	b.eq	b6e8 <__lo0bits+0xa8>  // b.none
    b694:	f240043f 	tst	x1, #0x3
    b698:	540001c0 	b.eq	b6d0 <__lo0bits+0x90>  // b.none
    b69c:	37000061 	tbnz	w1, #0, b6a8 <__lo0bits+0x68>
    b6a0:	11000400 	add	w0, w0, #0x1
    b6a4:	53017c21 	lsr	w1, w1, #1
    b6a8:	b9000041 	str	w1, [x2]
    b6ac:	d65f03c0 	ret
    b6b0:	72001c3f 	tst	w1, #0xff
    b6b4:	54000200 	b.eq	b6f4 <__lo0bits+0xb4>  // b.none
    b6b8:	f2400c3f 	tst	x1, #0xf
    b6bc:	54000321 	b.ne	b720 <__lo0bits+0xe0>  // b.any
    b6c0:	53047c21 	lsr	w1, w1, #4
    b6c4:	52800080 	mov	w0, #0x4                   	// #4
    b6c8:	f240043f 	tst	x1, #0x3
    b6cc:	54fffe81 	b.ne	b69c <__lo0bits+0x5c>  // b.any
    b6d0:	53027c23 	lsr	w3, w1, #2
    b6d4:	361001e1 	tbz	w1, #2, b710 <__lo0bits+0xd0>
    b6d8:	2a0303e1 	mov	w1, w3
    b6dc:	11000800 	add	w0, w0, #0x2
    b6e0:	b9000041 	str	w1, [x2]
    b6e4:	17fffff2 	b	b6ac <__lo0bits+0x6c>
    b6e8:	11001000 	add	w0, w0, #0x4
    b6ec:	53047c21 	lsr	w1, w1, #4
    b6f0:	17fffff6 	b	b6c8 <__lo0bits+0x88>
    b6f4:	53087c21 	lsr	w1, w1, #8
    b6f8:	52800100 	mov	w0, #0x8                   	// #8
    b6fc:	17ffffe4 	b	b68c <__lo0bits+0x4c>
    b700:	53027c21 	lsr	w1, w1, #2
    b704:	52800040 	mov	w0, #0x2                   	// #2
    b708:	b9000041 	str	w1, [x2]
    b70c:	d65f03c0 	ret
    b710:	53037c21 	lsr	w1, w1, #3
    b714:	350000e1 	cbnz	w1, b730 <__lo0bits+0xf0>
    b718:	52800400 	mov	w0, #0x20                  	// #32
    b71c:	d65f03c0 	ret
    b720:	53037c21 	lsr	w1, w1, #3
    b724:	52800060 	mov	w0, #0x3                   	// #3
    b728:	b9000041 	str	w1, [x2]
    b72c:	17ffffe0 	b	b6ac <__lo0bits+0x6c>
    b730:	11000c00 	add	w0, w0, #0x3
    b734:	b9000041 	str	w1, [x2]
    b738:	17ffffdd 	b	b6ac <__lo0bits+0x6c>
    b73c:	00000000 	udf	#0

000000000000b740 <__i2b>:
    b740:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    b744:	910003fd 	mov	x29, sp
    b748:	a90153f3 	stp	x19, x20, [sp, #16]
    b74c:	aa0003f3 	mov	x19, x0
    b750:	2a0103f4 	mov	w20, w1
    b754:	f9403402 	ldr	x2, [x0, #104]
    b758:	b4000182 	cbz	x2, b788 <__i2b+0x48>
    b75c:	f9400440 	ldr	x0, [x2, #8]
    b760:	b40002e0 	cbz	x0, b7bc <__i2b+0x7c>
    b764:	f9400001 	ldr	x1, [x0]
    b768:	f9000441 	str	x1, [x2, #8]
    b76c:	d0000021 	adrp	x1, 11000 <categories+0x50>
    b770:	b9001814 	str	w20, [x0, #24]
    b774:	fd40043f 	ldr	d31, [x1, #8]
    b778:	fd00081f 	str	d31, [x0, #16]
    b77c:	a94153f3 	ldp	x19, x20, [sp, #16]
    b780:	a8c27bfd 	ldp	x29, x30, [sp], #32
    b784:	d65f03c0 	ret
    b788:	d2800822 	mov	x2, #0x41                  	// #65
    b78c:	d2800101 	mov	x1, #0x8                   	// #8
    b790:	940008fc 	bl	db80 <_calloc_r>
    b794:	f9003660 	str	x0, [x19, #104]
    b798:	aa0003e2 	mov	x2, x0
    b79c:	b5fffe00 	cbnz	x0, b75c <__i2b+0x1c>
    b7a0:	b0000023 	adrp	x3, 10000 <_raise_r+0x40>
    b7a4:	b0000020 	adrp	x0, 10000 <_raise_r+0x40>
    b7a8:	912b0063 	add	x3, x3, #0xac0
    b7ac:	912ce000 	add	x0, x0, #0xb38
    b7b0:	d2800002 	mov	x2, #0x0                   	// #0
    b7b4:	528028a1 	mov	w1, #0x145                 	// #325
    b7b8:	940008d2 	bl	db00 <__assert_func>
    b7bc:	aa1303e0 	mov	x0, x19
    b7c0:	d2800482 	mov	x2, #0x24                  	// #36
    b7c4:	d2800021 	mov	x1, #0x1                   	// #1
    b7c8:	940008ee 	bl	db80 <_calloc_r>
    b7cc:	b4fffea0 	cbz	x0, b7a0 <__i2b+0x60>
    b7d0:	d0000021 	adrp	x1, 11000 <categories+0x50>
    b7d4:	b9001814 	str	w20, [x0, #24]
    b7d8:	fd40003f 	ldr	d31, [x1]
    b7dc:	d0000021 	adrp	x1, 11000 <categories+0x50>
    b7e0:	fd00041f 	str	d31, [x0, #8]
    b7e4:	fd40043f 	ldr	d31, [x1, #8]
    b7e8:	fd00081f 	str	d31, [x0, #16]
    b7ec:	a94153f3 	ldp	x19, x20, [sp, #16]
    b7f0:	a8c27bfd 	ldp	x29, x30, [sp], #32
    b7f4:	d65f03c0 	ret
	...

000000000000b800 <__multiply>:
    b800:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    b804:	910003fd 	mov	x29, sp
    b808:	a90153f3 	stp	x19, x20, [sp, #16]
    b80c:	aa0203f4 	mov	x20, x2
    b810:	a9025bf5 	stp	x21, x22, [sp, #32]
    b814:	aa0103f5 	mov	x21, x1
    b818:	b9401436 	ldr	w22, [x1, #20]
    b81c:	f9001bf7 	str	x23, [sp, #48]
    b820:	b9401457 	ldr	w23, [x2, #20]
    b824:	6b1702df 	cmp	w22, w23
    b828:	540000eb 	b.lt	b844 <__multiply+0x44>  // b.tstop
    b82c:	2a1703e2 	mov	w2, w23
    b830:	aa1403e1 	mov	x1, x20
    b834:	2a1603f7 	mov	w23, w22
    b838:	aa1503f4 	mov	x20, x21
    b83c:	2a0203f6 	mov	w22, w2
    b840:	aa0103f5 	mov	x21, x1
    b844:	29410a81 	ldp	w1, w2, [x20, #8]
    b848:	0b1602f3 	add	w19, w23, w22
    b84c:	6b13005f 	cmp	w2, w19
    b850:	1a81a421 	cinc	w1, w1, lt	// lt = tstop
    b854:	97fffe8b 	bl	b280 <_Balloc>
    b858:	b4000bc0 	cbz	x0, b9d0 <__multiply+0x1d0>
    b85c:	91006007 	add	x7, x0, #0x18
    b860:	8b33c8e8 	add	x8, x7, w19, sxtw #2
    b864:	aa0703e3 	mov	x3, x7
    b868:	eb0800ff 	cmp	x7, x8
    b86c:	54000082 	b.cs	b87c <__multiply+0x7c>  // b.hs, b.nlast
    b870:	b800447f 	str	wzr, [x3], #4
    b874:	eb03011f 	cmp	x8, x3
    b878:	54ffffc8 	b.hi	b870 <__multiply+0x70>  // b.pmore
    b87c:	910062a6 	add	x6, x21, #0x18
    b880:	9100628b 	add	x11, x20, #0x18
    b884:	8b36c8c9 	add	x9, x6, w22, sxtw #2
    b888:	8b37c965 	add	x5, x11, w23, sxtw #2
    b88c:	eb0900df 	cmp	x6, x9
    b890:	54000862 	b.cs	b99c <__multiply+0x19c>  // b.hs, b.nlast
    b894:	cb1400aa 	sub	x10, x5, x20
    b898:	91006694 	add	x20, x20, #0x19
    b89c:	d100654a 	sub	x10, x10, #0x19
    b8a0:	eb05029f 	cmp	x20, x5
    b8a4:	927ef54a 	and	x10, x10, #0xfffffffffffffffc
    b8a8:	9a9f914a 	csel	x10, x10, xzr, ls	// ls = plast
    b8ac:	14000007 	b	b8c8 <__multiply+0xc8>
    b8b0:	53107c63 	lsr	w3, w3, #16
    b8b4:	35000403 	cbnz	w3, b934 <__multiply+0x134>
    b8b8:	910010c6 	add	x6, x6, #0x4
    b8bc:	910010e7 	add	x7, x7, #0x4
    b8c0:	eb06013f 	cmp	x9, x6
    b8c4:	540006c9 	b.ls	b99c <__multiply+0x19c>  // b.plast
    b8c8:	b94000c3 	ldr	w3, [x6]
    b8cc:	72003c6d 	ands	w13, w3, #0xffff
    b8d0:	54ffff00 	b.eq	b8b0 <__multiply+0xb0>  // b.none
    b8d4:	aa0703ec 	mov	x12, x7
    b8d8:	aa0b03e4 	mov	x4, x11
    b8dc:	5280000e 	mov	w14, #0x0                   	// #0
    b8e0:	b8404482 	ldr	w2, [x4], #4
    b8e4:	b9400183 	ldr	w3, [x12]
    b8e8:	12003c41 	and	w1, w2, #0xffff
    b8ec:	12003c6f 	and	w15, w3, #0xffff
    b8f0:	53107c42 	lsr	w2, w2, #16
    b8f4:	53107c63 	lsr	w3, w3, #16
    b8f8:	1b0d3c21 	madd	w1, w1, w13, w15
    b8fc:	1b0d0c42 	madd	w2, w2, w13, w3
    b900:	0b0e0021 	add	w1, w1, w14
    b904:	12003c23 	and	w3, w1, #0xffff
    b908:	0b414041 	add	w1, w2, w1, lsr #16
    b90c:	2a014062 	orr	w2, w3, w1, lsl #16
    b910:	b8004582 	str	w2, [x12], #4
    b914:	53107c2e 	lsr	w14, w1, #16
    b918:	eb0400bf 	cmp	x5, x4
    b91c:	54fffe28 	b.hi	b8e0 <__multiply+0xe0>  // b.pmore
    b920:	8b0a00e1 	add	x1, x7, x10
    b924:	b900042e 	str	w14, [x1, #4]
    b928:	b94000c3 	ldr	w3, [x6]
    b92c:	53107c63 	lsr	w3, w3, #16
    b930:	34fffc43 	cbz	w3, b8b8 <__multiply+0xb8>
    b934:	b94000e1 	ldr	w1, [x7]
    b938:	aa0703ed 	mov	x13, x7
    b93c:	aa0b03e4 	mov	x4, x11
    b940:	5280000e 	mov	w14, #0x0                   	// #0
    b944:	2a0103ec 	mov	w12, w1
    b948:	79400082 	ldrh	w2, [x4]
    b94c:	12003c21 	and	w1, w1, #0xffff
    b950:	1b033842 	madd	w2, w2, w3, w14
    b954:	0b4c4042 	add	w2, w2, w12, lsr #16
    b958:	2a024021 	orr	w1, w1, w2, lsl #16
    b95c:	b80045a1 	str	w1, [x13], #4
    b960:	b8404481 	ldr	w1, [x4], #4
    b964:	b94001ac 	ldr	w12, [x13]
    b968:	53107c21 	lsr	w1, w1, #16
    b96c:	12003d8e 	and	w14, w12, #0xffff
    b970:	1b033821 	madd	w1, w1, w3, w14
    b974:	0b424021 	add	w1, w1, w2, lsr #16
    b978:	53107c2e 	lsr	w14, w1, #16
    b97c:	eb0400bf 	cmp	x5, x4
    b980:	54fffe48 	b.hi	b948 <__multiply+0x148>  // b.pmore
    b984:	8b0a00e2 	add	x2, x7, x10
    b988:	910010c6 	add	x6, x6, #0x4
    b98c:	910010e7 	add	x7, x7, #0x4
    b990:	b9000441 	str	w1, [x2, #4]
    b994:	eb06013f 	cmp	x9, x6
    b998:	54fff988 	b.hi	b8c8 <__multiply+0xc8>  // b.pmore
    b99c:	7100027f 	cmp	w19, #0x0
    b9a0:	5400008c 	b.gt	b9b0 <__multiply+0x1b0>
    b9a4:	14000005 	b	b9b8 <__multiply+0x1b8>
    b9a8:	71000673 	subs	w19, w19, #0x1
    b9ac:	54000060 	b.eq	b9b8 <__multiply+0x1b8>  // b.none
    b9b0:	b85fcd01 	ldr	w1, [x8, #-4]!
    b9b4:	34ffffa1 	cbz	w1, b9a8 <__multiply+0x1a8>
    b9b8:	f9401bf7 	ldr	x23, [sp, #48]
    b9bc:	b9001413 	str	w19, [x0, #20]
    b9c0:	a94153f3 	ldp	x19, x20, [sp, #16]
    b9c4:	a9425bf5 	ldp	x21, x22, [sp, #32]
    b9c8:	a8c47bfd 	ldp	x29, x30, [sp], #64
    b9cc:	d65f03c0 	ret
    b9d0:	b0000023 	adrp	x3, 10000 <_raise_r+0x40>
    b9d4:	b0000020 	adrp	x0, 10000 <_raise_r+0x40>
    b9d8:	912b0063 	add	x3, x3, #0xac0
    b9dc:	912ce000 	add	x0, x0, #0xb38
    b9e0:	d2800002 	mov	x2, #0x0                   	// #0
    b9e4:	52802c41 	mov	w1, #0x162                 	// #354
    b9e8:	94000846 	bl	db00 <__assert_func>
	...

000000000000ba00 <__pow5mult>:
    ba00:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    ba04:	910003fd 	mov	x29, sp
    ba08:	a90153f3 	stp	x19, x20, [sp, #16]
    ba0c:	2a0203f3 	mov	w19, w2
    ba10:	72000442 	ands	w2, w2, #0x3
    ba14:	a9025bf5 	stp	x21, x22, [sp, #32]
    ba18:	aa0003f6 	mov	x22, x0
    ba1c:	aa0103f5 	mov	x21, x1
    ba20:	54000541 	b.ne	bac8 <__pow5mult+0xc8>  // b.any
    ba24:	13027e73 	asr	w19, w19, #2
    ba28:	34000473 	cbz	w19, bab4 <__pow5mult+0xb4>
    ba2c:	f94032d4 	ldr	x20, [x22, #96]
    ba30:	b40005d4 	cbz	x20, bae8 <__pow5mult+0xe8>
    ba34:	12000260 	and	w0, w19, #0x1
    ba38:	13017e73 	asr	w19, w19, #1
    ba3c:	350000e0 	cbnz	w0, ba58 <__pow5mult+0x58>
    ba40:	f9400280 	ldr	x0, [x20]
    ba44:	b4000280 	cbz	x0, ba94 <__pow5mult+0x94>
    ba48:	aa0003f4 	mov	x20, x0
    ba4c:	12000260 	and	w0, w19, #0x1
    ba50:	13017e73 	asr	w19, w19, #1
    ba54:	34ffff60 	cbz	w0, ba40 <__pow5mult+0x40>
    ba58:	aa1403e2 	mov	x2, x20
    ba5c:	aa1503e1 	mov	x1, x21
    ba60:	aa1603e0 	mov	x0, x22
    ba64:	97ffff67 	bl	b800 <__multiply>
    ba68:	b40000f5 	cbz	x21, ba84 <__pow5mult+0x84>
    ba6c:	b9800aa1 	ldrsw	x1, [x21, #8]
    ba70:	f94036c2 	ldr	x2, [x22, #104]
    ba74:	d37df021 	lsl	x1, x1, #3
    ba78:	f8616843 	ldr	x3, [x2, x1]
    ba7c:	f90002a3 	str	x3, [x21]
    ba80:	f8216855 	str	x21, [x2, x1]
    ba84:	340001b3 	cbz	w19, bab8 <__pow5mult+0xb8>
    ba88:	aa0003f5 	mov	x21, x0
    ba8c:	f9400280 	ldr	x0, [x20]
    ba90:	b5fffdc0 	cbnz	x0, ba48 <__pow5mult+0x48>
    ba94:	aa1403e2 	mov	x2, x20
    ba98:	aa1403e1 	mov	x1, x20
    ba9c:	aa1603e0 	mov	x0, x22
    baa0:	97ffff58 	bl	b800 <__multiply>
    baa4:	f9000280 	str	x0, [x20]
    baa8:	aa0003f4 	mov	x20, x0
    baac:	f900001f 	str	xzr, [x0]
    bab0:	17ffffe7 	b	ba4c <__pow5mult+0x4c>
    bab4:	aa1503e0 	mov	x0, x21
    bab8:	a94153f3 	ldp	x19, x20, [sp, #16]
    babc:	a9425bf5 	ldp	x21, x22, [sp, #32]
    bac0:	a8c37bfd 	ldp	x29, x30, [sp], #48
    bac4:	d65f03c0 	ret
    bac8:	51000442 	sub	w2, w2, #0x1
    bacc:	d0000024 	adrp	x4, 11000 <categories+0x50>
    bad0:	9102e084 	add	x4, x4, #0xb8
    bad4:	52800003 	mov	w3, #0x0                   	// #0
    bad8:	b862d882 	ldr	w2, [x4, w2, sxtw #2]
    badc:	97fffe19 	bl	b340 <__multadd>
    bae0:	aa0003f5 	mov	x21, x0
    bae4:	17ffffd0 	b	ba24 <__pow5mult+0x24>
    bae8:	aa1603e0 	mov	x0, x22
    baec:	52800021 	mov	w1, #0x1                   	// #1
    baf0:	97fffde4 	bl	b280 <_Balloc>
    baf4:	aa0003f4 	mov	x20, x0
    baf8:	b40000e0 	cbz	x0, bb14 <__pow5mult+0x114>
    bafc:	d2800020 	mov	x0, #0x1                   	// #1
    bb00:	f2c04e20 	movk	x0, #0x271, lsl #32
    bb04:	f8014280 	stur	x0, [x20, #20]
    bb08:	f90032d4 	str	x20, [x22, #96]
    bb0c:	f900029f 	str	xzr, [x20]
    bb10:	17ffffc9 	b	ba34 <__pow5mult+0x34>
    bb14:	b0000023 	adrp	x3, 10000 <_raise_r+0x40>
    bb18:	b0000020 	adrp	x0, 10000 <_raise_r+0x40>
    bb1c:	912b0063 	add	x3, x3, #0xac0
    bb20:	912ce000 	add	x0, x0, #0xb38
    bb24:	d2800002 	mov	x2, #0x0                   	// #0
    bb28:	528028a1 	mov	w1, #0x145                 	// #325
    bb2c:	940007f5 	bl	db00 <__assert_func>
	...

000000000000bb40 <__lshift>:
    bb40:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    bb44:	910003fd 	mov	x29, sp
    bb48:	a90153f3 	stp	x19, x20, [sp, #16]
    bb4c:	aa0103f4 	mov	x20, x1
    bb50:	2a0203f3 	mov	w19, w2
    bb54:	a9025bf5 	stp	x21, x22, [sp, #32]
    bb58:	aa0003f6 	mov	x22, x0
    bb5c:	a90363f7 	stp	x23, x24, [sp, #48]
    bb60:	13057c58 	asr	w24, w2, #5
    bb64:	b9401437 	ldr	w23, [x1, #20]
    bb68:	29410c21 	ldp	w1, w3, [x1, #8]
    bb6c:	0b170317 	add	w23, w24, w23
    bb70:	110006f5 	add	w21, w23, #0x1
    bb74:	6b0302bf 	cmp	w21, w3
    bb78:	540000cd 	b.le	bb90 <__lshift+0x50>
    bb7c:	d503201f 	nop
    bb80:	531f7863 	lsl	w3, w3, #1
    bb84:	11000421 	add	w1, w1, #0x1
    bb88:	6b0302bf 	cmp	w21, w3
    bb8c:	54ffffac 	b.gt	bb80 <__lshift+0x40>
    bb90:	aa1603e0 	mov	x0, x22
    bb94:	97fffdbb 	bl	b280 <_Balloc>
    bb98:	b4000820 	cbz	x0, bc9c <__lshift+0x15c>
    bb9c:	91006005 	add	x5, x0, #0x18
    bba0:	7100031f 	cmp	w24, #0x0
    bba4:	5400016d 	b.le	bbd0 <__lshift+0x90>
    bba8:	11001b04 	add	w4, w24, #0x6
    bbac:	aa0503e3 	mov	x3, x5
    bbb0:	8b040804 	add	x4, x0, x4, lsl #2
    bbb4:	d503201f 	nop
    bbb8:	d503201f 	nop
    bbbc:	d503201f 	nop
    bbc0:	b800447f 	str	wzr, [x3], #4
    bbc4:	eb04007f 	cmp	x3, x4
    bbc8:	54ffffc1 	b.ne	bbc0 <__lshift+0x80>  // b.any
    bbcc:	8b3848a5 	add	x5, x5, w24, uxtw #2
    bbd0:	b9801686 	ldrsw	x6, [x20, #20]
    bbd4:	91006283 	add	x3, x20, #0x18
    bbd8:	72001267 	ands	w7, w19, #0x1f
    bbdc:	8b060866 	add	x6, x3, x6, lsl #2
    bbe0:	540004c0 	b.eq	bc78 <__lshift+0x138>  // b.none
    bbe4:	52800408 	mov	w8, #0x20                  	// #32
    bbe8:	aa0503e1 	mov	x1, x5
    bbec:	4b070108 	sub	w8, w8, w7
    bbf0:	52800004 	mov	w4, #0x0                   	// #0
    bbf4:	d503201f 	nop
    bbf8:	d503201f 	nop
    bbfc:	d503201f 	nop
    bc00:	b9400062 	ldr	w2, [x3]
    bc04:	1ac72042 	lsl	w2, w2, w7
    bc08:	2a040042 	orr	w2, w2, w4
    bc0c:	b8004422 	str	w2, [x1], #4
    bc10:	b8404464 	ldr	w4, [x3], #4
    bc14:	1ac82484 	lsr	w4, w4, w8
    bc18:	eb0300df 	cmp	x6, x3
    bc1c:	54ffff28 	b.hi	bc00 <__lshift+0xc0>  // b.pmore
    bc20:	cb1400c1 	sub	x1, x6, x20
    bc24:	91006682 	add	x2, x20, #0x19
    bc28:	d1006421 	sub	x1, x1, #0x19
    bc2c:	eb06005f 	cmp	x2, x6
    bc30:	927ef421 	and	x1, x1, #0xfffffffffffffffc
    bc34:	9a9f9021 	csel	x1, x1, xzr, ls	// ls = plast
    bc38:	91001021 	add	x1, x1, #0x4
    bc3c:	b82168a4 	str	w4, [x5, x1]
    bc40:	35000044 	cbnz	w4, bc48 <__lshift+0x108>
    bc44:	2a1703f5 	mov	w21, w23
    bc48:	b9800a81 	ldrsw	x1, [x20, #8]
    bc4c:	f94036c2 	ldr	x2, [x22, #104]
    bc50:	d37df021 	lsl	x1, x1, #3
    bc54:	f8616843 	ldr	x3, [x2, x1]
    bc58:	b9001415 	str	w21, [x0, #20]
    bc5c:	f9000283 	str	x3, [x20]
    bc60:	f8216854 	str	x20, [x2, x1]
    bc64:	a94153f3 	ldp	x19, x20, [sp, #16]
    bc68:	a9425bf5 	ldp	x21, x22, [sp, #32]
    bc6c:	a94363f7 	ldp	x23, x24, [sp, #48]
    bc70:	a8c47bfd 	ldp	x29, x30, [sp], #64
    bc74:	d65f03c0 	ret
    bc78:	b8404461 	ldr	w1, [x3], #4
    bc7c:	b80044a1 	str	w1, [x5], #4
    bc80:	eb0300df 	cmp	x6, x3
    bc84:	54fffe09 	b.ls	bc44 <__lshift+0x104>  // b.plast
    bc88:	b8404461 	ldr	w1, [x3], #4
    bc8c:	b80044a1 	str	w1, [x5], #4
    bc90:	eb0300df 	cmp	x6, x3
    bc94:	54ffff28 	b.hi	bc78 <__lshift+0x138>  // b.pmore
    bc98:	17ffffeb 	b	bc44 <__lshift+0x104>
    bc9c:	b0000023 	adrp	x3, 10000 <_raise_r+0x40>
    bca0:	b0000020 	adrp	x0, 10000 <_raise_r+0x40>
    bca4:	912b0063 	add	x3, x3, #0xac0
    bca8:	912ce000 	add	x0, x0, #0xb38
    bcac:	d2800002 	mov	x2, #0x0                   	// #0
    bcb0:	52803bc1 	mov	w1, #0x1de                 	// #478
    bcb4:	94000793 	bl	db00 <__assert_func>
	...

000000000000bcc0 <__mcmp>:
    bcc0:	b9401422 	ldr	w2, [x1, #20]
    bcc4:	aa0003e5 	mov	x5, x0
    bcc8:	b9401400 	ldr	w0, [x0, #20]
    bccc:	6b020000 	subs	w0, w0, w2
    bcd0:	540001e1 	b.ne	bd0c <__mcmp+0x4c>  // b.any
    bcd4:	937e7c43 	sbfiz	x3, x2, #2, #32
    bcd8:	910060a5 	add	x5, x5, #0x18
    bcdc:	91006021 	add	x1, x1, #0x18
    bce0:	8b0300a2 	add	x2, x5, x3
    bce4:	8b030021 	add	x1, x1, x3
    bce8:	14000003 	b	bcf4 <__mcmp+0x34>
    bcec:	eb0200bf 	cmp	x5, x2
    bcf0:	540000e2 	b.cs	bd0c <__mcmp+0x4c>  // b.hs, b.nlast
    bcf4:	b85fcc44 	ldr	w4, [x2, #-4]!
    bcf8:	b85fcc23 	ldr	w3, [x1, #-4]!
    bcfc:	6b03009f 	cmp	w4, w3
    bd00:	54ffff60 	b.eq	bcec <__mcmp+0x2c>  // b.none
    bd04:	12800000 	mov	w0, #0xffffffff            	// #-1
    bd08:	1a9f3400 	csinc	w0, w0, wzr, cc	// cc = lo, ul, last
    bd0c:	d65f03c0 	ret
	...

000000000000bd20 <__mdiff>:
    bd20:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    bd24:	910003fd 	mov	x29, sp
    bd28:	a90153f3 	stp	x19, x20, [sp, #16]
    bd2c:	aa0103f3 	mov	x19, x1
    bd30:	aa0203f4 	mov	x20, x2
    bd34:	f90013f5 	str	x21, [sp, #32]
    bd38:	b9401435 	ldr	w21, [x1, #20]
    bd3c:	b9401441 	ldr	w1, [x2, #20]
    bd40:	6b0102b5 	subs	w21, w21, w1
    bd44:	35000215 	cbnz	w21, bd84 <__mdiff+0x64>
    bd48:	937e7c22 	sbfiz	x2, x1, #2, #32
    bd4c:	91006265 	add	x5, x19, #0x18
    bd50:	91006283 	add	x3, x20, #0x18
    bd54:	8b0200a1 	add	x1, x5, x2
    bd58:	8b020063 	add	x3, x3, x2
    bd5c:	14000003 	b	bd68 <__mdiff+0x48>
    bd60:	eb0100bf 	cmp	x5, x1
    bd64:	54000a02 	b.cs	bea4 <__mdiff+0x184>  // b.hs, b.nlast
    bd68:	b85fcc24 	ldr	w4, [x1, #-4]!
    bd6c:	b85fcc62 	ldr	w2, [x3, #-4]!
    bd70:	6b02009f 	cmp	w4, w2
    bd74:	54ffff60 	b.eq	bd60 <__mdiff+0x40>  // b.none
    bd78:	54000a82 	b.cs	bec8 <__mdiff+0x1a8>  // b.hs, b.nlast
    bd7c:	52800035 	mov	w21, #0x1                   	// #1
    bd80:	14000004 	b	bd90 <__mdiff+0x70>
    bd84:	9a934054 	csel	x20, x2, x19, mi	// mi = first
    bd88:	1a9f57f5 	cset	w21, mi	// mi = first
    bd8c:	9a824273 	csel	x19, x19, x2, mi	// mi = first
    bd90:	b9400a81 	ldr	w1, [x20, #8]
    bd94:	97fffd3b 	bl	b280 <_Balloc>
    bd98:	b4000a00 	cbz	x0, bed8 <__mdiff+0x1b8>
    bd9c:	b9801662 	ldrsw	x2, [x19, #20]
    bda0:	9100628a 	add	x10, x20, #0x18
    bda4:	b9401689 	ldr	w9, [x20, #20]
    bda8:	91006261 	add	x1, x19, #0x18
    bdac:	9100600b 	add	x11, x0, #0x18
    bdb0:	52800003 	mov	w3, #0x0                   	// #0
    bdb4:	8b020822 	add	x2, x1, x2, lsl #2
    bdb8:	d2800305 	mov	x5, #0x18                  	// #24
    bdbc:	8b29c948 	add	x8, x10, w9, sxtw #2
    bdc0:	b9001015 	str	w21, [x0, #16]
    bdc4:	b8656a87 	ldr	w7, [x20, x5]
    bdc8:	b8656a66 	ldr	w6, [x19, x5]
    bdcc:	12003ce4 	and	w4, w7, #0xffff
    bdd0:	53107ce7 	lsr	w7, w7, #16
    bdd4:	4b262084 	sub	w4, w4, w6, uxth
    bdd8:	4b4640e6 	sub	w6, w7, w6, lsr #16
    bddc:	0b030083 	add	w3, w4, w3
    bde0:	12003c64 	and	w4, w3, #0xffff
    bde4:	0b8340c3 	add	w3, w6, w3, asr #16
    bde8:	2a034084 	orr	w4, w4, w3, lsl #16
    bdec:	b8256804 	str	w4, [x0, x5]
    bdf0:	910010a5 	add	x5, x5, #0x4
    bdf4:	13107c63 	asr	w3, w3, #16
    bdf8:	8b1300a1 	add	x1, x5, x19
    bdfc:	eb01005f 	cmp	x2, x1
    be00:	54fffe28 	b.hi	bdc4 <__mdiff+0xa4>  // b.pmore
    be04:	cb130041 	sub	x1, x2, x19
    be08:	91006673 	add	x19, x19, #0x19
    be0c:	d1006421 	sub	x1, x1, #0x19
    be10:	eb13005f 	cmp	x2, x19
    be14:	927ef421 	and	x1, x1, #0xfffffffffffffffc
    be18:	cb0a0166 	sub	x6, x11, x10
    be1c:	9a9f2021 	csel	x1, x1, xzr, cs	// cs = hs, nlast
    be20:	8b01014a 	add	x10, x10, x1
    be24:	8b0b0021 	add	x1, x1, x11
    be28:	9100114a 	add	x10, x10, #0x4
    be2c:	91001027 	add	x7, x1, #0x4
    be30:	aa0a03e2 	mov	x2, x10
    be34:	eb0a011f 	cmp	x8, x10
    be38:	54000249 	b.ls	be80 <__mdiff+0x160>  // b.plast
    be3c:	d503201f 	nop
    be40:	8b060045 	add	x5, x2, x6
    be44:	b8404441 	ldr	w1, [x2], #4
    be48:	0b030024 	add	w4, w1, w3
    be4c:	0b212063 	add	w3, w3, w1, uxth
    be50:	53107c21 	lsr	w1, w1, #16
    be54:	12003c84 	and	w4, w4, #0xffff
    be58:	0b834023 	add	w3, w1, w3, asr #16
    be5c:	2a034084 	orr	w4, w4, w3, lsl #16
    be60:	b90000a4 	str	w4, [x5]
    be64:	13107c63 	asr	w3, w3, #16
    be68:	eb02011f 	cmp	x8, x2
    be6c:	54fffea8 	b.hi	be40 <__mdiff+0x120>  // b.pmore
    be70:	d1000501 	sub	x1, x8, #0x1
    be74:	cb0a0021 	sub	x1, x1, x10
    be78:	927ef421 	and	x1, x1, #0xfffffffffffffffc
    be7c:	8b070021 	add	x1, x1, x7
    be80:	35000084 	cbnz	w4, be90 <__mdiff+0x170>
    be84:	b85fcc22 	ldr	w2, [x1, #-4]!
    be88:	51000529 	sub	w9, w9, #0x1
    be8c:	34ffffc2 	cbz	w2, be84 <__mdiff+0x164>
    be90:	b9001409 	str	w9, [x0, #20]
    be94:	f94013f5 	ldr	x21, [sp, #32]
    be98:	a94153f3 	ldp	x19, x20, [sp, #16]
    be9c:	a8c37bfd 	ldp	x29, x30, [sp], #48
    bea0:	d65f03c0 	ret
    bea4:	52800001 	mov	w1, #0x0                   	// #0
    bea8:	97fffcf6 	bl	b280 <_Balloc>
    beac:	b4000240 	cbz	x0, bef4 <__mdiff+0x1d4>
    beb0:	d2800021 	mov	x1, #0x1                   	// #1
    beb4:	f8014001 	stur	x1, [x0, #20]
    beb8:	f94013f5 	ldr	x21, [sp, #32]
    bebc:	a94153f3 	ldp	x19, x20, [sp, #16]
    bec0:	a8c37bfd 	ldp	x29, x30, [sp], #48
    bec4:	d65f03c0 	ret
    bec8:	aa1403e1 	mov	x1, x20
    becc:	aa1303f4 	mov	x20, x19
    bed0:	aa0103f3 	mov	x19, x1
    bed4:	17ffffaf 	b	bd90 <__mdiff+0x70>
    bed8:	b0000023 	adrp	x3, 10000 <_raise_r+0x40>
    bedc:	b0000020 	adrp	x0, 10000 <_raise_r+0x40>
    bee0:	912b0063 	add	x3, x3, #0xac0
    bee4:	912ce000 	add	x0, x0, #0xb38
    bee8:	d2800002 	mov	x2, #0x0                   	// #0
    beec:	528048a1 	mov	w1, #0x245                 	// #581
    bef0:	94000704 	bl	db00 <__assert_func>
    bef4:	b0000023 	adrp	x3, 10000 <_raise_r+0x40>
    bef8:	b0000020 	adrp	x0, 10000 <_raise_r+0x40>
    befc:	912b0063 	add	x3, x3, #0xac0
    bf00:	912ce000 	add	x0, x0, #0xb38
    bf04:	d2800002 	mov	x2, #0x0                   	// #0
    bf08:	528046e1 	mov	w1, #0x237                 	// #567
    bf0c:	940006fd 	bl	db00 <__assert_func>
	...

000000000000bf20 <__ulp>:
    bf20:	9e660000 	fmov	x0, d0
    bf24:	52bf9801 	mov	w1, #0xfcc00000            	// #-54525952
    bf28:	d360fc00 	lsr	x0, x0, #32
    bf2c:	120c2800 	and	w0, w0, #0x7ff00000
    bf30:	0b010000 	add	w0, w0, w1
    bf34:	52800001 	mov	w1, #0x0                   	// #0
    bf38:	7100001f 	cmp	w0, #0x0
    bf3c:	540000ad 	b.le	bf50 <__ulp+0x30>
    bf40:	2a0103e1 	mov	w1, w1
    bf44:	aa008020 	orr	x0, x1, x0, lsl #32
    bf48:	9e670000 	fmov	d0, x0
    bf4c:	d65f03c0 	ret
    bf50:	4b0003e0 	neg	w0, w0
    bf54:	13147c00 	asr	w0, w0, #20
    bf58:	71004c1f 	cmp	w0, #0x13
    bf5c:	5400010c 	b.gt	bf7c <__ulp+0x5c>
    bf60:	52a00102 	mov	w2, #0x80000               	// #524288
    bf64:	52800001 	mov	w1, #0x0                   	// #0
    bf68:	1ac02840 	asr	w0, w2, w0
    bf6c:	2a0103e1 	mov	w1, w1
    bf70:	aa008020 	orr	x0, x1, x0, lsl #32
    bf74:	9e670000 	fmov	d0, x0
    bf78:	d65f03c0 	ret
    bf7c:	51005002 	sub	w2, w0, #0x14
    bf80:	52b00001 	mov	w1, #0x80000000            	// #-2147483648
    bf84:	71007c5f 	cmp	w2, #0x1f
    bf88:	52800000 	mov	w0, #0x0                   	// #0
    bf8c:	1ac22421 	lsr	w1, w1, w2
    bf90:	1a9fb421 	csinc	w1, w1, wzr, lt	// lt = tstop
    bf94:	2a0103e1 	mov	w1, w1
    bf98:	aa008020 	orr	x0, x1, x0, lsl #32
    bf9c:	9e670000 	fmov	d0, x0
    bfa0:	d65f03c0 	ret
	...

000000000000bfc0 <__b2d>:
    bfc0:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    bfc4:	91006007 	add	x7, x0, #0x18
    bfc8:	aa0103e6 	mov	x6, x1
    bfcc:	910003fd 	mov	x29, sp
    bfd0:	b9801405 	ldrsw	x5, [x0, #20]
    bfd4:	8b0508e5 	add	x5, x7, x5, lsl #2
    bfd8:	d10010a8 	sub	x8, x5, #0x4
    bfdc:	b85fc0a4 	ldur	w4, [x5, #-4]
    bfe0:	2a0403e0 	mov	w0, w4
    bfe4:	97fffd6f 	bl	b5a0 <__hi0bits>
    bfe8:	52800401 	mov	w1, #0x20                  	// #32
    bfec:	4b000022 	sub	w2, w1, w0
    bff0:	b90000c2 	str	w2, [x6]
    bff4:	7100281f 	cmp	w0, #0xa
    bff8:	5400056d 	b.le	c0a4 <__b2d+0xe4>
    bffc:	51002c03 	sub	w3, w0, #0xb
    c000:	eb0800ff 	cmp	x7, x8
    c004:	540002a2 	b.cs	c058 <__b2d+0x98>  // b.hs, b.nlast
    c008:	b85f80a0 	ldur	w0, [x5, #-8]
    c00c:	340003e3 	cbz	w3, c088 <__b2d+0xc8>
    c010:	4b030022 	sub	w2, w1, w3
    c014:	1ac32084 	lsl	w4, w4, w3
    c018:	d2800001 	mov	x1, #0x0                   	// #0
    c01c:	d10020a6 	sub	x6, x5, #0x8
    c020:	1ac22408 	lsr	w8, w0, w2
    c024:	2a080084 	orr	w4, w4, w8
    c028:	320c2484 	orr	w4, w4, #0x3ff00000
    c02c:	1ac32000 	lsl	w0, w0, w3
    c030:	b3607c81 	bfi	x1, x4, #32, #32
    c034:	eb0600ff 	cmp	x7, x6
    c038:	540002e2 	b.cs	c094 <__b2d+0xd4>  // b.hs, b.nlast
    c03c:	b85f40a3 	ldur	w3, [x5, #-12]
    c040:	a8c17bfd 	ldp	x29, x30, [sp], #16
    c044:	1ac22462 	lsr	w2, w3, w2
    c048:	2a020000 	orr	w0, w0, w2
    c04c:	b3407c01 	bfxil	x1, x0, #0, #32
    c050:	9e670020 	fmov	d0, x1
    c054:	d65f03c0 	ret
    c058:	71002c1f 	cmp	w0, #0xb
    c05c:	54000140 	b.eq	c084 <__b2d+0xc4>  // b.none
    c060:	1ac32084 	lsl	w4, w4, w3
    c064:	320c2484 	orr	w4, w4, #0x3ff00000
    c068:	d2800001 	mov	x1, #0x0                   	// #0
    c06c:	52800000 	mov	w0, #0x0                   	// #0
    c070:	b3607c81 	bfi	x1, x4, #32, #32
    c074:	a8c17bfd 	ldp	x29, x30, [sp], #16
    c078:	b3407c01 	bfxil	x1, x0, #0, #32
    c07c:	9e670020 	fmov	d0, x1
    c080:	d65f03c0 	ret
    c084:	52800000 	mov	w0, #0x0                   	// #0
    c088:	320c2484 	orr	w4, w4, #0x3ff00000
    c08c:	d2800001 	mov	x1, #0x0                   	// #0
    c090:	b3607c81 	bfi	x1, x4, #32, #32
    c094:	b3407c01 	bfxil	x1, x0, #0, #32
    c098:	9e670020 	fmov	d0, x1
    c09c:	a8c17bfd 	ldp	x29, x30, [sp], #16
    c0a0:	d65f03c0 	ret
    c0a4:	52800163 	mov	w3, #0xb                   	// #11
    c0a8:	4b000063 	sub	w3, w3, w0
    c0ac:	d2800001 	mov	x1, #0x0                   	// #0
    c0b0:	52800002 	mov	w2, #0x0                   	// #0
    c0b4:	1ac32486 	lsr	w6, w4, w3
    c0b8:	320c24c6 	orr	w6, w6, #0x3ff00000
    c0bc:	b3607cc1 	bfi	x1, x6, #32, #32
    c0c0:	eb0800ff 	cmp	x7, x8
    c0c4:	54000062 	b.cs	c0d0 <__b2d+0x110>  // b.hs, b.nlast
    c0c8:	b85f80a2 	ldur	w2, [x5, #-8]
    c0cc:	1ac32442 	lsr	w2, w2, w3
    c0d0:	11005400 	add	w0, w0, #0x15
    c0d4:	a8c17bfd 	ldp	x29, x30, [sp], #16
    c0d8:	1ac02084 	lsl	w4, w4, w0
    c0dc:	2a020080 	orr	w0, w4, w2
    c0e0:	b3407c01 	bfxil	x1, x0, #0, #32
    c0e4:	9e670020 	fmov	d0, x1
    c0e8:	d65f03c0 	ret
	...

000000000000c100 <__d2b>:
    c100:	a9bc7bfd 	stp	x29, x30, [sp, #-64]!
    c104:	910003fd 	mov	x29, sp
    c108:	fd0013ef 	str	d15, [sp, #32]
    c10c:	1e60400f 	fmov	d15, d0
    c110:	a90153f3 	stp	x19, x20, [sp, #16]
    c114:	aa0103f4 	mov	x20, x1
    c118:	aa0203f3 	mov	x19, x2
    c11c:	52800021 	mov	w1, #0x1                   	// #1
    c120:	97fffc58 	bl	b280 <_Balloc>
    c124:	b4000780 	cbz	x0, c214 <__d2b+0x114>
    c128:	9e6601e3 	fmov	x3, d15
    c12c:	aa0003e5 	mov	x5, x0
    c130:	d374f866 	ubfx	x6, x3, #52, #11
    c134:	d360cc60 	ubfx	x0, x3, #32, #20
    c138:	320c0001 	orr	w1, w0, #0x100000
    c13c:	710000df 	cmp	w6, #0x0
    c140:	1a801020 	csel	w0, w1, w0, ne	// ne = any
    c144:	b9003fe0 	str	w0, [sp, #60]
    c148:	35000283 	cbnz	w3, c198 <__d2b+0x98>
    c14c:	9100f3e0 	add	x0, sp, #0x3c
    c150:	97fffd3c 	bl	b640 <__lo0bits>
    c154:	b9403fe1 	ldr	w1, [sp, #60]
    c158:	52800024 	mov	w4, #0x1                   	// #1
    c15c:	b90014a4 	str	w4, [x5, #20]
    c160:	11008000 	add	w0, w0, #0x20
    c164:	b90018a1 	str	w1, [x5, #24]
    c168:	34000386 	cbz	w6, c1d8 <__d2b+0xd8>
    c16c:	5110ccc6 	sub	w6, w6, #0x433
    c170:	fd4013ef 	ldr	d15, [sp, #32]
    c174:	0b0000c6 	add	w6, w6, w0
    c178:	b9000286 	str	w6, [x20]
    c17c:	528006a4 	mov	w4, #0x35                  	// #53
    c180:	4b000084 	sub	w4, w4, w0
    c184:	b9000264 	str	w4, [x19]
    c188:	aa0503e0 	mov	x0, x5
    c18c:	a94153f3 	ldp	x19, x20, [sp, #16]
    c190:	a8c47bfd 	ldp	x29, x30, [sp], #64
    c194:	d65f03c0 	ret
    c198:	9100e3e0 	add	x0, sp, #0x38
    c19c:	bd003bef 	str	s15, [sp, #56]
    c1a0:	97fffd28 	bl	b640 <__lo0bits>
    c1a4:	294707e2 	ldp	w2, w1, [sp, #56]
    c1a8:	340000c0 	cbz	w0, c1c0 <__d2b+0xc0>
    c1ac:	4b0003e3 	neg	w3, w0
    c1b0:	1ac32023 	lsl	w3, w1, w3
    c1b4:	2a030042 	orr	w2, w2, w3
    c1b8:	1ac02421 	lsr	w1, w1, w0
    c1bc:	b9003fe1 	str	w1, [sp, #60]
    c1c0:	7100003f 	cmp	w1, #0x0
    c1c4:	290304a2 	stp	w2, w1, [x5, #24]
    c1c8:	1a9f07e4 	cset	w4, ne	// ne = any
    c1cc:	11000484 	add	w4, w4, #0x1
    c1d0:	b90014a4 	str	w4, [x5, #20]
    c1d4:	35fffcc6 	cbnz	w6, c16c <__d2b+0x6c>
    c1d8:	92800061 	mov	x1, #0xfffffffffffffffc    	// #-4
    c1dc:	5110c800 	sub	w0, w0, #0x432
    c1e0:	8b244821 	add	x1, x1, w4, uxtw #2
    c1e4:	b9000280 	str	w0, [x20]
    c1e8:	8b0100a0 	add	x0, x5, x1
    c1ec:	531b6884 	lsl	w4, w4, #5
    c1f0:	b9401800 	ldr	w0, [x0, #24]
    c1f4:	97fffceb 	bl	b5a0 <__hi0bits>
    c1f8:	fd4013ef 	ldr	d15, [sp, #32]
    c1fc:	4b000084 	sub	w4, w4, w0
    c200:	b9000264 	str	w4, [x19]
    c204:	aa0503e0 	mov	x0, x5
    c208:	a94153f3 	ldp	x19, x20, [sp, #16]
    c20c:	a8c47bfd 	ldp	x29, x30, [sp], #64
    c210:	d65f03c0 	ret
    c214:	90000023 	adrp	x3, 10000 <_raise_r+0x40>
    c218:	90000020 	adrp	x0, 10000 <_raise_r+0x40>
    c21c:	912b0063 	add	x3, x3, #0xac0
    c220:	912ce000 	add	x0, x0, #0xb38
    c224:	d2800002 	mov	x2, #0x0                   	// #0
    c228:	528061e1 	mov	w1, #0x30f                 	// #783
    c22c:	94000635 	bl	db00 <__assert_func>
	...

000000000000c240 <__ratio>:
    c240:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    c244:	aa0103e9 	mov	x9, x1
    c248:	aa0003ea 	mov	x10, x0
    c24c:	910003fd 	mov	x29, sp
    c250:	910063e1 	add	x1, sp, #0x18
    c254:	97ffff5b 	bl	bfc0 <__b2d>
    c258:	1e60401f 	fmov	d31, d0
    c25c:	910073e1 	add	x1, sp, #0x1c
    c260:	aa0903e0 	mov	x0, x9
    c264:	9e66000b 	fmov	x11, d0
    c268:	97ffff56 	bl	bfc0 <__b2d>
    c26c:	b9401523 	ldr	w3, [x9, #20]
    c270:	b9401540 	ldr	w0, [x10, #20]
    c274:	29430be1 	ldp	w1, w2, [sp, #24]
    c278:	4b030000 	sub	w0, w0, w3
    c27c:	4b020021 	sub	w1, w1, w2
    c280:	0b001420 	add	w0, w1, w0, lsl #5
    c284:	7100001f 	cmp	w0, #0x0
    c288:	5400010d 	b.le	c2a8 <__ratio+0x68>
    c28c:	d360fd61 	lsr	x1, x11, #32
    c290:	0b005020 	add	w0, w1, w0, lsl #20
    c294:	a8c27bfd 	ldp	x29, x30, [sp], #32
    c298:	b3607c0b 	bfi	x11, x0, #32, #32
    c29c:	9e67017f 	fmov	d31, x11
    c2a0:	1e601be0 	fdiv	d0, d31, d0
    c2a4:	d65f03c0 	ret
    c2a8:	9e660001 	fmov	x1, d0
    c2ac:	a8c27bfd 	ldp	x29, x30, [sp], #32
    c2b0:	d360fc22 	lsr	x2, x1, #32
    c2b4:	4b005040 	sub	w0, w2, w0, lsl #20
    c2b8:	b3607c01 	bfi	x1, x0, #32, #32
    c2bc:	9e670020 	fmov	d0, x1
    c2c0:	1e601be0 	fdiv	d0, d31, d0
    c2c4:	d65f03c0 	ret
	...

000000000000c2e0 <_mprec_log10>:
    c2e0:	1e6e1000 	fmov	d0, #1.000000000000000000e+00
    c2e4:	1e64901f 	fmov	d31, #1.000000000000000000e+01
    c2e8:	71005c1f 	cmp	w0, #0x17
    c2ec:	540000ad 	b.le	c300 <_mprec_log10+0x20>
    c2f0:	1e7f0800 	fmul	d0, d0, d31
    c2f4:	71000400 	subs	w0, w0, #0x1
    c2f8:	54ffffc1 	b.ne	c2f0 <_mprec_log10+0x10>  // b.any
    c2fc:	d65f03c0 	ret
    c300:	b0000021 	adrp	x1, 11000 <categories+0x50>
    c304:	9104c021 	add	x1, x1, #0x130
    c308:	fc60d820 	ldr	d0, [x1, w0, sxtw #3]
    c30c:	d65f03c0 	ret
	...

000000000000c320 <__copybits>:
    c320:	51000421 	sub	w1, w1, #0x1
    c324:	b9801444 	ldrsw	x4, [x2, #20]
    c328:	91006045 	add	x5, x2, #0x18
    c32c:	13057c21 	asr	w1, w1, #5
    c330:	11000421 	add	w1, w1, #0x1
    c334:	8b21c803 	add	x3, x0, w1, sxtw #2
    c338:	8b0408a1 	add	x1, x5, x4, lsl #2
    c33c:	eb0100bf 	cmp	x5, x1
    c340:	54000262 	b.cs	c38c <__copybits+0x6c>  // b.hs, b.nlast
    c344:	cb020026 	sub	x6, x1, x2
    c348:	d2800001 	mov	x1, #0x0                   	// #0
    c34c:	d10064c6 	sub	x6, x6, #0x19
    c350:	d342fcc7 	lsr	x7, x6, #2
    c354:	d503201f 	nop
    c358:	d503201f 	nop
    c35c:	d503201f 	nop
    c360:	b86178a4 	ldr	w4, [x5, x1, lsl #2]
    c364:	eb07003f 	cmp	x1, x7
    c368:	b8217804 	str	w4, [x0, x1, lsl #2]
    c36c:	91000421 	add	x1, x1, #0x1
    c370:	54ffff81 	b.ne	c360 <__copybits+0x40>  // b.any
    c374:	927ef4c6 	and	x6, x6, #0xfffffffffffffffc
    c378:	91001000 	add	x0, x0, #0x4
    c37c:	8b0000c0 	add	x0, x6, x0
    c380:	eb00007f 	cmp	x3, x0
    c384:	54000089 	b.ls	c394 <__copybits+0x74>  // b.plast
    c388:	b800441f 	str	wzr, [x0], #4
    c38c:	eb00007f 	cmp	x3, x0
    c390:	54ffffc8 	b.hi	c388 <__copybits+0x68>  // b.pmore
    c394:	d65f03c0 	ret
	...

000000000000c3a0 <__any_on>:
    c3a0:	b9401402 	ldr	w2, [x0, #20]
    c3a4:	13057c24 	asr	w4, w1, #5
    c3a8:	91006003 	add	x3, x0, #0x18
    c3ac:	6b04005f 	cmp	w2, w4
    c3b0:	5400012a 	b.ge	c3d4 <__any_on+0x34>  // b.tcont
    c3b4:	8b22c862 	add	x2, x3, w2, sxtw #2
    c3b8:	14000003 	b	c3c4 <__any_on+0x24>
    c3bc:	b85fcc40 	ldr	w0, [x2, #-4]!
    c3c0:	35000220 	cbnz	w0, c404 <__any_on+0x64>
    c3c4:	eb03005f 	cmp	x2, x3
    c3c8:	54ffffa8 	b.hi	c3bc <__any_on+0x1c>  // b.pmore
    c3cc:	52800000 	mov	w0, #0x0                   	// #0
    c3d0:	d65f03c0 	ret
    c3d4:	937e7c84 	sbfiz	x4, x4, #2, #32
    c3d8:	8b040062 	add	x2, x3, x4
    c3dc:	54ffff4d 	b.le	c3c4 <__any_on+0x24>
    c3e0:	72001021 	ands	w1, w1, #0x1f
    c3e4:	54ffff00 	b.eq	c3c4 <__any_on+0x24>  // b.none
    c3e8:	b8646865 	ldr	w5, [x3, x4]
    c3ec:	52800020 	mov	w0, #0x1                   	// #1
    c3f0:	1ac124a4 	lsr	w4, w5, w1
    c3f4:	1ac12081 	lsl	w1, w4, w1
    c3f8:	6b0100bf 	cmp	w5, w1
    c3fc:	54fffe40 	b.eq	c3c4 <__any_on+0x24>  // b.none
    c400:	d65f03c0 	ret
    c404:	52800020 	mov	w0, #0x1                   	// #1
    c408:	d65f03c0 	ret
	...

000000000000c420 <_realloc_r>:
    c420:	a9ba7bfd 	stp	x29, x30, [sp, #-96]!
    c424:	910003fd 	mov	x29, sp
    c428:	a9025bf5 	stp	x21, x22, [sp, #32]
    c42c:	aa0203f5 	mov	x21, x2
    c430:	b40010e1 	cbz	x1, c64c <_realloc_r+0x22c>
    c434:	a90153f3 	stp	x19, x20, [sp, #16]
    c438:	aa0103f3 	mov	x19, x1
    c43c:	aa0003f6 	mov	x22, x0
    c440:	a90363f7 	stp	x23, x24, [sp, #48]
    c444:	d1004278 	sub	x24, x19, #0x10
    c448:	91005eb4 	add	x20, x21, #0x17
    c44c:	a9046bf9 	stp	x25, x26, [sp, #64]
    c450:	97fffb7c 	bl	b240 <__malloc_lock>
    c454:	aa1803f9 	mov	x25, x24
    c458:	f9400700 	ldr	x0, [x24, #8]
    c45c:	927ef417 	and	x23, x0, #0xfffffffffffffffc
    c460:	f100ba9f 	cmp	x20, #0x2e
    c464:	54000908 	b.hi	c584 <_realloc_r+0x164>  // b.pmore
    c468:	52800001 	mov	w1, #0x0                   	// #0
    c46c:	7100003f 	cmp	w1, #0x0
    c470:	d2800414 	mov	x20, #0x20                  	// #32
    c474:	fa550280 	ccmp	x20, x21, #0x0, eq	// eq = none
    c478:	54000943 	b.cc	c5a0 <_realloc_r+0x180>  // b.lo, b.ul, b.last
    c47c:	eb1402ff 	cmp	x23, x20
    c480:	54000b0a 	b.ge	c5e0 <_realloc_r+0x1c0>  // b.tcont
    c484:	b0000021 	adrp	x1, 11000 <categories+0x50>
    c488:	a90573fb 	stp	x27, x28, [sp, #80]
    c48c:	9128003c 	add	x28, x1, #0xa00
    c490:	8b170302 	add	x2, x24, x23
    c494:	f9400b83 	ldr	x3, [x28, #16]
    c498:	f9400441 	ldr	x1, [x2, #8]
    c49c:	eb02007f 	cmp	x3, x2
    c4a0:	54000f60 	b.eq	c68c <_realloc_r+0x26c>  // b.none
    c4a4:	927ff823 	and	x3, x1, #0xfffffffffffffffe
    c4a8:	8b030043 	add	x3, x2, x3
    c4ac:	f9400463 	ldr	x3, [x3, #8]
    c4b0:	37000c23 	tbnz	w3, #0, c634 <_realloc_r+0x214>
    c4b4:	927ef421 	and	x1, x1, #0xfffffffffffffffc
    c4b8:	8b0102e3 	add	x3, x23, x1
    c4bc:	eb03029f 	cmp	x20, x3
    c4c0:	5400084d 	b.le	c5c8 <_realloc_r+0x1a8>
    c4c4:	37000180 	tbnz	w0, #0, c4f4 <_realloc_r+0xd4>
    c4c8:	f85f027b 	ldur	x27, [x19, #-16]
    c4cc:	cb1b031b 	sub	x27, x24, x27
    c4d0:	f9400760 	ldr	x0, [x27, #8]
    c4d4:	927ef400 	and	x0, x0, #0xfffffffffffffffc
    c4d8:	8b000021 	add	x1, x1, x0
    c4dc:	8b17003a 	add	x26, x1, x23
    c4e0:	eb1a029f 	cmp	x20, x26
    c4e4:	540019ad 	b.le	c818 <_realloc_r+0x3f8>
    c4e8:	8b0002fa 	add	x26, x23, x0
    c4ec:	eb1a029f 	cmp	x20, x26
    c4f0:	5400152d 	b.le	c794 <_realloc_r+0x374>
    c4f4:	aa1503e1 	mov	x1, x21
    c4f8:	aa1603e0 	mov	x0, x22
    c4fc:	97fff789 	bl	a320 <_malloc_r>
    c500:	aa0003f5 	mov	x21, x0
    c504:	b4001de0 	cbz	x0, c8c0 <_realloc_r+0x4a0>
    c508:	f9400701 	ldr	x1, [x24, #8]
    c50c:	d1004002 	sub	x2, x0, #0x10
    c510:	927ff821 	and	x1, x1, #0xfffffffffffffffe
    c514:	8b010301 	add	x1, x24, x1
    c518:	eb02003f 	cmp	x1, x2
    c51c:	54001200 	b.eq	c75c <_realloc_r+0x33c>  // b.none
    c520:	d10022e2 	sub	x2, x23, #0x8
    c524:	f101205f 	cmp	x2, #0x48
    c528:	54001728 	b.hi	c80c <_realloc_r+0x3ec>  // b.pmore
    c52c:	f1009c5f 	cmp	x2, #0x27
    c530:	54001208 	b.hi	c770 <_realloc_r+0x350>  // b.pmore
    c534:	aa1303e1 	mov	x1, x19
    c538:	f9400022 	ldr	x2, [x1]
    c53c:	f9000002 	str	x2, [x0]
    c540:	f9400422 	ldr	x2, [x1, #8]
    c544:	f9000402 	str	x2, [x0, #8]
    c548:	f9400821 	ldr	x1, [x1, #16]
    c54c:	f9000801 	str	x1, [x0, #16]
    c550:	aa1303e1 	mov	x1, x19
    c554:	aa1603e0 	mov	x0, x22
    c558:	97fff672 	bl	9f20 <_free_r>
    c55c:	aa1603e0 	mov	x0, x22
    c560:	97fffb40 	bl	b260 <__malloc_unlock>
    c564:	aa1503e0 	mov	x0, x21
    c568:	a94573fb 	ldp	x27, x28, [sp, #80]
    c56c:	a94153f3 	ldp	x19, x20, [sp, #16]
    c570:	a94363f7 	ldp	x23, x24, [sp, #48]
    c574:	a9446bf9 	ldp	x25, x26, [sp, #64]
    c578:	a9425bf5 	ldp	x21, x22, [sp, #32]
    c57c:	a8c67bfd 	ldp	x29, x30, [sp], #96
    c580:	d65f03c0 	ret
    c584:	927cee94 	and	x20, x20, #0xfffffffffffffff0
    c588:	b2407be1 	mov	x1, #0x7fffffff            	// #2147483647
    c58c:	eb01029f 	cmp	x20, x1
    c590:	1a9f97e1 	cset	w1, hi	// hi = pmore
    c594:	7100003f 	cmp	w1, #0x0
    c598:	fa550280 	ccmp	x20, x21, #0x0, eq	// eq = none
    c59c:	54fff702 	b.cs	c47c <_realloc_r+0x5c>  // b.hs, b.nlast
    c5a0:	52800180 	mov	w0, #0xc                   	// #12
    c5a4:	d2800015 	mov	x21, #0x0                   	// #0
    c5a8:	b90002c0 	str	w0, [x22]
    c5ac:	aa1503e0 	mov	x0, x21
    c5b0:	a94153f3 	ldp	x19, x20, [sp, #16]
    c5b4:	a94363f7 	ldp	x23, x24, [sp, #48]
    c5b8:	a9446bf9 	ldp	x25, x26, [sp, #64]
    c5bc:	a9425bf5 	ldp	x21, x22, [sp, #32]
    c5c0:	a8c67bfd 	ldp	x29, x30, [sp], #96
    c5c4:	d65f03c0 	ret
    c5c8:	a9410041 	ldp	x1, x0, [x2, #16]
    c5cc:	f9000c20 	str	x0, [x1, #24]
    c5d0:	aa0303f7 	mov	x23, x3
    c5d4:	f9000801 	str	x1, [x0, #16]
    c5d8:	a94573fb 	ldp	x27, x28, [sp, #80]
    c5dc:	d503201f 	nop
    c5e0:	cb1402e0 	sub	x0, x23, x20
    c5e4:	f9400721 	ldr	x1, [x25, #8]
    c5e8:	8b170322 	add	x2, x25, x23
    c5ec:	92400021 	and	x1, x1, #0x1
    c5f0:	f1007c1f 	cmp	x0, #0x1f
    c5f4:	54000348 	b.hi	c65c <_realloc_r+0x23c>  // b.pmore
    c5f8:	aa0102e1 	orr	x1, x23, x1
    c5fc:	f9000721 	str	x1, [x25, #8]
    c600:	f9400440 	ldr	x0, [x2, #8]
    c604:	b2400000 	orr	x0, x0, #0x1
    c608:	f9000440 	str	x0, [x2, #8]
    c60c:	aa1303f5 	mov	x21, x19
    c610:	aa1603e0 	mov	x0, x22
    c614:	97fffb13 	bl	b260 <__malloc_unlock>
    c618:	aa1503e0 	mov	x0, x21
    c61c:	a94153f3 	ldp	x19, x20, [sp, #16]
    c620:	a94363f7 	ldp	x23, x24, [sp, #48]
    c624:	a9446bf9 	ldp	x25, x26, [sp, #64]
    c628:	a9425bf5 	ldp	x21, x22, [sp, #32]
    c62c:	a8c67bfd 	ldp	x29, x30, [sp], #96
    c630:	d65f03c0 	ret
    c634:	3707f600 	tbnz	w0, #0, c4f4 <_realloc_r+0xd4>
    c638:	f85f027b 	ldur	x27, [x19, #-16]
    c63c:	cb1b031b 	sub	x27, x24, x27
    c640:	f9400760 	ldr	x0, [x27, #8]
    c644:	927ef400 	and	x0, x0, #0xfffffffffffffffc
    c648:	17ffffa8 	b	c4e8 <_realloc_r+0xc8>
    c64c:	a9425bf5 	ldp	x21, x22, [sp, #32]
    c650:	aa0203e1 	mov	x1, x2
    c654:	a8c67bfd 	ldp	x29, x30, [sp], #96
    c658:	17fff732 	b	a320 <_malloc_r>
    c65c:	8b140324 	add	x4, x25, x20
    c660:	aa010281 	orr	x1, x20, x1
    c664:	f9000721 	str	x1, [x25, #8]
    c668:	b2400003 	orr	x3, x0, #0x1
    c66c:	91004081 	add	x1, x4, #0x10
    c670:	aa1603e0 	mov	x0, x22
    c674:	f9000483 	str	x3, [x4, #8]
    c678:	f9400443 	ldr	x3, [x2, #8]
    c67c:	b2400063 	orr	x3, x3, #0x1
    c680:	f9000443 	str	x3, [x2, #8]
    c684:	97fff627 	bl	9f20 <_free_r>
    c688:	17ffffe1 	b	c60c <_realloc_r+0x1ec>
    c68c:	927ef421 	and	x1, x1, #0xfffffffffffffffc
    c690:	91008283 	add	x3, x20, #0x20
    c694:	8b170022 	add	x2, x1, x23
    c698:	eb03005f 	cmp	x2, x3
    c69c:	54000e4a 	b.ge	c864 <_realloc_r+0x444>  // b.tcont
    c6a0:	3707f2a0 	tbnz	w0, #0, c4f4 <_realloc_r+0xd4>
    c6a4:	f85f027b 	ldur	x27, [x19, #-16]
    c6a8:	cb1b031b 	sub	x27, x24, x27
    c6ac:	f9400760 	ldr	x0, [x27, #8]
    c6b0:	927ef400 	and	x0, x0, #0xfffffffffffffffc
    c6b4:	8b000021 	add	x1, x1, x0
    c6b8:	8b17003a 	add	x26, x1, x23
    c6bc:	eb1a007f 	cmp	x3, x26
    c6c0:	54fff14c 	b.gt	c4e8 <_realloc_r+0xc8>
    c6c4:	aa1b03f5 	mov	x21, x27
    c6c8:	d10022e2 	sub	x2, x23, #0x8
    c6cc:	f9400f60 	ldr	x0, [x27, #24]
    c6d0:	f8410ea1 	ldr	x1, [x21, #16]!
    c6d4:	f9000c20 	str	x0, [x1, #24]
    c6d8:	f9000801 	str	x1, [x0, #16]
    c6dc:	f101205f 	cmp	x2, #0x48
    c6e0:	54001168 	b.hi	c90c <_realloc_r+0x4ec>  // b.pmore
    c6e4:	aa1503e0 	mov	x0, x21
    c6e8:	f1009c5f 	cmp	x2, #0x27
    c6ec:	54000129 	b.ls	c710 <_realloc_r+0x2f0>  // b.plast
    c6f0:	f9400260 	ldr	x0, [x19]
    c6f4:	f9000b60 	str	x0, [x27, #16]
    c6f8:	f9400660 	ldr	x0, [x19, #8]
    c6fc:	f9000f60 	str	x0, [x27, #24]
    c700:	f100dc5f 	cmp	x2, #0x37
    c704:	540010c8 	b.hi	c91c <_realloc_r+0x4fc>  // b.pmore
    c708:	91004273 	add	x19, x19, #0x10
    c70c:	91008360 	add	x0, x27, #0x20
    c710:	f9400261 	ldr	x1, [x19]
    c714:	f9000001 	str	x1, [x0]
    c718:	f9400661 	ldr	x1, [x19, #8]
    c71c:	f9000401 	str	x1, [x0, #8]
    c720:	f9400a61 	ldr	x1, [x19, #16]
    c724:	f9000801 	str	x1, [x0, #16]
    c728:	8b140362 	add	x2, x27, x20
    c72c:	cb140341 	sub	x1, x26, x20
    c730:	f9000b82 	str	x2, [x28, #16]
    c734:	b2400021 	orr	x1, x1, #0x1
    c738:	aa1603e0 	mov	x0, x22
    c73c:	f9000441 	str	x1, [x2, #8]
    c740:	f9400761 	ldr	x1, [x27, #8]
    c744:	92400021 	and	x1, x1, #0x1
    c748:	aa140021 	orr	x1, x1, x20
    c74c:	f9000761 	str	x1, [x27, #8]
    c750:	97fffac4 	bl	b260 <__malloc_unlock>
    c754:	a94573fb 	ldp	x27, x28, [sp, #80]
    c758:	17ffffb0 	b	c618 <_realloc_r+0x1f8>
    c75c:	f9400420 	ldr	x0, [x1, #8]
    c760:	a94573fb 	ldp	x27, x28, [sp, #80]
    c764:	927ef400 	and	x0, x0, #0xfffffffffffffffc
    c768:	8b0002f7 	add	x23, x23, x0
    c76c:	17ffff9d 	b	c5e0 <_realloc_r+0x1c0>
    c770:	f9400260 	ldr	x0, [x19]
    c774:	f90002a0 	str	x0, [x21]
    c778:	f9400660 	ldr	x0, [x19, #8]
    c77c:	f90006a0 	str	x0, [x21, #8]
    c780:	f100dc5f 	cmp	x2, #0x37
    c784:	540005e8 	b.hi	c840 <_realloc_r+0x420>  // b.pmore
    c788:	91004261 	add	x1, x19, #0x10
    c78c:	910042a0 	add	x0, x21, #0x10
    c790:	17ffff6a 	b	c538 <_realloc_r+0x118>
    c794:	aa1b03f5 	mov	x21, x27
    c798:	d10022e2 	sub	x2, x23, #0x8
    c79c:	f8410ea1 	ldr	x1, [x21, #16]!
    c7a0:	f9400f60 	ldr	x0, [x27, #24]
    c7a4:	f9000c20 	str	x0, [x1, #24]
    c7a8:	f9000801 	str	x1, [x0, #16]
    c7ac:	f101205f 	cmp	x2, #0x48
    c7b0:	54000408 	b.hi	c830 <_realloc_r+0x410>  // b.pmore
    c7b4:	aa1503e0 	mov	x0, x21
    c7b8:	f1009c5f 	cmp	x2, #0x27
    c7bc:	54000129 	b.ls	c7e0 <_realloc_r+0x3c0>  // b.plast
    c7c0:	f9400260 	ldr	x0, [x19]
    c7c4:	f9000b60 	str	x0, [x27, #16]
    c7c8:	f9400660 	ldr	x0, [x19, #8]
    c7cc:	f9000f60 	str	x0, [x27, #24]
    c7d0:	f100dc5f 	cmp	x2, #0x37
    c7d4:	54000648 	b.hi	c89c <_realloc_r+0x47c>  // b.pmore
    c7d8:	91004273 	add	x19, x19, #0x10
    c7dc:	91008360 	add	x0, x27, #0x20
    c7e0:	f9400261 	ldr	x1, [x19]
    c7e4:	f9000001 	str	x1, [x0]
    c7e8:	f9400661 	ldr	x1, [x19, #8]
    c7ec:	f9000401 	str	x1, [x0, #8]
    c7f0:	f9400a61 	ldr	x1, [x19, #16]
    c7f4:	f9000801 	str	x1, [x0, #16]
    c7f8:	aa1b03f9 	mov	x25, x27
    c7fc:	aa1503f3 	mov	x19, x21
    c800:	a94573fb 	ldp	x27, x28, [sp, #80]
    c804:	aa1a03f7 	mov	x23, x26
    c808:	17ffff76 	b	c5e0 <_realloc_r+0x1c0>
    c80c:	aa1303e1 	mov	x1, x19
    c810:	97ffeebc 	bl	8300 <memcpy>
    c814:	17ffff4f 	b	c550 <_realloc_r+0x130>
    c818:	a9410041 	ldp	x1, x0, [x2, #16]
    c81c:	f9000c20 	str	x0, [x1, #24]
    c820:	aa1b03f5 	mov	x21, x27
    c824:	d10022e2 	sub	x2, x23, #0x8
    c828:	f9000801 	str	x1, [x0, #16]
    c82c:	17ffffdc 	b	c79c <_realloc_r+0x37c>
    c830:	aa1303e1 	mov	x1, x19
    c834:	aa1503e0 	mov	x0, x21
    c838:	97ffeeb2 	bl	8300 <memcpy>
    c83c:	17ffffef 	b	c7f8 <_realloc_r+0x3d8>
    c840:	f9400a60 	ldr	x0, [x19, #16]
    c844:	f9000aa0 	str	x0, [x21, #16]
    c848:	f9400e60 	ldr	x0, [x19, #24]
    c84c:	f9000ea0 	str	x0, [x21, #24]
    c850:	f101205f 	cmp	x2, #0x48
    c854:	54000400 	b.eq	c8d4 <_realloc_r+0x4b4>  // b.none
    c858:	91008261 	add	x1, x19, #0x20
    c85c:	910082a0 	add	x0, x21, #0x20
    c860:	17ffff36 	b	c538 <_realloc_r+0x118>
    c864:	8b140303 	add	x3, x24, x20
    c868:	cb140041 	sub	x1, x2, x20
    c86c:	f9000b83 	str	x3, [x28, #16]
    c870:	b2400021 	orr	x1, x1, #0x1
    c874:	aa1603e0 	mov	x0, x22
    c878:	aa1303f5 	mov	x21, x19
    c87c:	f9000461 	str	x1, [x3, #8]
    c880:	f9400701 	ldr	x1, [x24, #8]
    c884:	92400021 	and	x1, x1, #0x1
    c888:	aa140021 	orr	x1, x1, x20
    c88c:	f9000701 	str	x1, [x24, #8]
    c890:	97fffa74 	bl	b260 <__malloc_unlock>
    c894:	a94573fb 	ldp	x27, x28, [sp, #80]
    c898:	17ffff60 	b	c618 <_realloc_r+0x1f8>
    c89c:	f9400a60 	ldr	x0, [x19, #16]
    c8a0:	f9001360 	str	x0, [x27, #32]
    c8a4:	f9400e60 	ldr	x0, [x19, #24]
    c8a8:	f9001760 	str	x0, [x27, #40]
    c8ac:	f101205f 	cmp	x2, #0x48
    c8b0:	54000200 	b.eq	c8f0 <_realloc_r+0x4d0>  // b.none
    c8b4:	91008273 	add	x19, x19, #0x20
    c8b8:	9100c360 	add	x0, x27, #0x30
    c8bc:	17ffffc9 	b	c7e0 <_realloc_r+0x3c0>
    c8c0:	aa1603e0 	mov	x0, x22
    c8c4:	d2800015 	mov	x21, #0x0                   	// #0
    c8c8:	97fffa66 	bl	b260 <__malloc_unlock>
    c8cc:	a94573fb 	ldp	x27, x28, [sp, #80]
    c8d0:	17ffff37 	b	c5ac <_realloc_r+0x18c>
    c8d4:	f9401260 	ldr	x0, [x19, #32]
    c8d8:	f90012a0 	str	x0, [x21, #32]
    c8dc:	9100c261 	add	x1, x19, #0x30
    c8e0:	9100c2a0 	add	x0, x21, #0x30
    c8e4:	f9401662 	ldr	x2, [x19, #40]
    c8e8:	f90016a2 	str	x2, [x21, #40]
    c8ec:	17ffff13 	b	c538 <_realloc_r+0x118>
    c8f0:	f9401260 	ldr	x0, [x19, #32]
    c8f4:	f9001b60 	str	x0, [x27, #48]
    c8f8:	9100c273 	add	x19, x19, #0x30
    c8fc:	91010360 	add	x0, x27, #0x40
    c900:	f85f8261 	ldur	x1, [x19, #-8]
    c904:	f9001f61 	str	x1, [x27, #56]
    c908:	17ffffb6 	b	c7e0 <_realloc_r+0x3c0>
    c90c:	aa1303e1 	mov	x1, x19
    c910:	aa1503e0 	mov	x0, x21
    c914:	97ffee7b 	bl	8300 <memcpy>
    c918:	17ffff84 	b	c728 <_realloc_r+0x308>
    c91c:	f9400a60 	ldr	x0, [x19, #16]
    c920:	f9001360 	str	x0, [x27, #32]
    c924:	f9400e60 	ldr	x0, [x19, #24]
    c928:	f9001760 	str	x0, [x27, #40]
    c92c:	f101205f 	cmp	x2, #0x48
    c930:	54000080 	b.eq	c940 <_realloc_r+0x520>  // b.none
    c934:	91008273 	add	x19, x19, #0x20
    c938:	9100c360 	add	x0, x27, #0x30
    c93c:	17ffff75 	b	c710 <_realloc_r+0x2f0>
    c940:	f9401260 	ldr	x0, [x19, #32]
    c944:	f9001b60 	str	x0, [x27, #48]
    c948:	9100c273 	add	x19, x19, #0x30
    c94c:	91010360 	add	x0, x27, #0x40
    c950:	f85f8261 	ldur	x1, [x19, #-8]
    c954:	f9001f61 	str	x1, [x27, #56]
    c958:	17ffff6e 	b	c710 <_realloc_r+0x2f0>
    c95c:	00000000 	udf	#0

000000000000c960 <_strtol_l.part.0>:
    c960:	b0000027 	adrp	x7, 11000 <categories+0x50>
    c964:	aa0003ea 	mov	x10, x0
    c968:	aa0103e4 	mov	x4, x1
    c96c:	910800e7 	add	x7, x7, #0x200
    c970:	aa0403e0 	mov	x0, x4
    c974:	38401485 	ldrb	w5, [x4], #1
    c978:	8b2540e6 	add	x6, x7, w5, uxtw
    c97c:	394004c6 	ldrb	w6, [x6, #1]
    c980:	371fff86 	tbnz	w6, #3, c970 <_strtol_l.part.0+0x10>
    c984:	121b7869 	and	w9, w3, #0xffffffef
    c988:	7100b4bf 	cmp	w5, #0x2d
    c98c:	540008a0 	b.eq	caa0 <_strtol_l.part.0+0x140>  // b.none
    c990:	7100acbf 	cmp	w5, #0x2b
    c994:	54000400 	b.eq	ca14 <_strtol_l.part.0+0xb4>  // b.none
    c998:	34000a09 	cbz	w9, cad8 <_strtol_l.part.0+0x178>
    c99c:	93407c6b 	sxtw	x11, w3
    c9a0:	92f00009 	mov	x9, #0x7fffffffffffffff    	// #9223372036854775807
    c9a4:	aa0903ed 	mov	x13, x9
    c9a8:	aa0403e7 	mov	x7, x4
    c9ac:	5280000c 	mov	w12, #0x0                   	// #0
    c9b0:	9acb0928 	udiv	x8, x9, x11
    c9b4:	1b0ba509 	msub	w9, w8, w11, w9
    c9b8:	52800006 	mov	w6, #0x0                   	// #0
    c9bc:	d2800000 	mov	x0, #0x0                   	// #0
    c9c0:	5100c0a4 	sub	w4, w5, #0x30
    c9c4:	7100249f 	cmp	w4, #0x9
    c9c8:	540000a9 	b.ls	c9dc <_strtol_l.part.0+0x7c>  // b.plast
    c9cc:	510104a4 	sub	w4, w5, #0x41
    c9d0:	7100649f 	cmp	w4, #0x19
    c9d4:	540003a8 	b.hi	ca48 <_strtol_l.part.0+0xe8>  // b.pmore
    c9d8:	5100dca4 	sub	w4, w5, #0x37
    c9dc:	6b03009f 	cmp	w4, w3
    c9e0:	5400040a 	b.ge	ca60 <_strtol_l.part.0+0x100>  // b.tcont
    c9e4:	eb08001f 	cmp	x0, x8
    c9e8:	3a4198c4 	ccmn	w6, #0x1, #0x4, ls	// ls = plast
    c9ec:	12800006 	mov	w6, #0xffffffff            	// #-1
    c9f0:	540000e0 	b.eq	ca0c <_strtol_l.part.0+0xac>  // b.none
    c9f4:	eb08001f 	cmp	x0, x8
    c9f8:	7a490084 	ccmp	w4, w9, #0x4, eq	// eq = none
    c9fc:	5400008c 	b.gt	ca0c <_strtol_l.part.0+0xac>
    ca00:	93407c84 	sxtw	x4, w4
    ca04:	52800026 	mov	w6, #0x1                   	// #1
    ca08:	9b0b1000 	madd	x0, x0, x11, x4
    ca0c:	384014e5 	ldrb	w5, [x7], #1
    ca10:	17ffffec 	b	c9c0 <_strtol_l.part.0+0x60>
    ca14:	39400085 	ldrb	w5, [x4]
    ca18:	91000807 	add	x7, x0, #0x2
    ca1c:	35000889 	cbnz	w9, cb2c <_strtol_l.part.0+0x1cc>
    ca20:	7100c0bf 	cmp	w5, #0x30
    ca24:	54000ee0 	b.eq	cc00 <_strtol_l.part.0+0x2a0>  // b.none
    ca28:	aa0703e4 	mov	x4, x7
    ca2c:	35000a63 	cbnz	w3, cb78 <_strtol_l.part.0+0x218>
    ca30:	b202e7e8 	mov	x8, #0xcccccccccccccccc    	// #-3689348814741910324
    ca34:	d280014b 	mov	x11, #0xa                   	// #10
    ca38:	f2e19988 	movk	x8, #0xccc, lsl #48
    ca3c:	2a0b03e3 	mov	w3, w11
    ca40:	528000e9 	mov	w9, #0x7                   	// #7
    ca44:	1400002d 	b	caf8 <_strtol_l.part.0+0x198>
    ca48:	510184a4 	sub	w4, w5, #0x61
    ca4c:	7100649f 	cmp	w4, #0x19
    ca50:	54000088 	b.hi	ca60 <_strtol_l.part.0+0x100>  // b.pmore
    ca54:	51015ca4 	sub	w4, w5, #0x57
    ca58:	6b03009f 	cmp	w4, w3
    ca5c:	54fffc4b 	b.lt	c9e4 <_strtol_l.part.0+0x84>  // b.tstop
    ca60:	310004df 	cmn	w6, #0x1
    ca64:	540000e0 	b.eq	ca80 <_strtol_l.part.0+0x120>  // b.none
    ca68:	7100019f 	cmp	w12, #0x0
    ca6c:	da800400 	cneg	x0, x0, ne	// ne = any
    ca70:	b4000062 	cbz	x2, ca7c <_strtol_l.part.0+0x11c>
    ca74:	35000586 	cbnz	w6, cb24 <_strtol_l.part.0+0x1c4>
    ca78:	f9000041 	str	x1, [x2]
    ca7c:	d65f03c0 	ret
    ca80:	52800440 	mov	w0, #0x22                  	// #34
    ca84:	b9000140 	str	w0, [x10]
    ca88:	aa0d03e0 	mov	x0, x13
    ca8c:	b4ffff82 	cbz	x2, ca7c <_strtol_l.part.0+0x11c>
    ca90:	d10004e1 	sub	x1, x7, #0x1
    ca94:	aa0d03e0 	mov	x0, x13
    ca98:	f9000041 	str	x1, [x2]
    ca9c:	17fffff8 	b	ca7c <_strtol_l.part.0+0x11c>
    caa0:	39400085 	ldrb	w5, [x4]
    caa4:	91000807 	add	x7, x0, #0x2
    caa8:	35000309 	cbnz	w9, cb08 <_strtol_l.part.0+0x1a8>
    caac:	7100c0bf 	cmp	w5, #0x30
    cab0:	540006e0 	b.eq	cb8c <_strtol_l.part.0+0x22c>  // b.none
    cab4:	35000863 	cbnz	w3, cbc0 <_strtol_l.part.0+0x260>
    cab8:	b202e7e8 	mov	x8, #0xcccccccccccccccc    	// #-3689348814741910324
    cabc:	d280014b 	mov	x11, #0xa                   	// #10
    cac0:	f2e19988 	movk	x8, #0xccc, lsl #48
    cac4:	2a0b03e3 	mov	w3, w11
    cac8:	52800109 	mov	w9, #0x8                   	// #8
    cacc:	5280002c 	mov	w12, #0x1                   	// #1
    cad0:	d2f0000d 	mov	x13, #0x8000000000000000    	// #-9223372036854775808
    cad4:	17ffffb9 	b	c9b8 <_strtol_l.part.0+0x58>
    cad8:	7100c0bf 	cmp	w5, #0x30
    cadc:	54000360 	b.eq	cb48 <_strtol_l.part.0+0x1e8>  // b.none
    cae0:	350004c3 	cbnz	w3, cb78 <_strtol_l.part.0+0x218>
    cae4:	d280014b 	mov	x11, #0xa                   	// #10
    cae8:	b202e7e8 	mov	x8, #0xcccccccccccccccc    	// #-3689348814741910324
    caec:	2a0b03e3 	mov	w3, w11
    caf0:	f2e19988 	movk	x8, #0xccc, lsl #48
    caf4:	528000e9 	mov	w9, #0x7                   	// #7
    caf8:	aa0403e7 	mov	x7, x4
    cafc:	5280000c 	mov	w12, #0x0                   	// #0
    cb00:	92f0000d 	mov	x13, #0x7fffffffffffffff    	// #9223372036854775807
    cb04:	17ffffad 	b	c9b8 <_strtol_l.part.0+0x58>
    cb08:	93407c6b 	sxtw	x11, w3
    cb0c:	d2f00004 	mov	x4, #0x8000000000000000    	// #-9223372036854775808
    cb10:	5280002c 	mov	w12, #0x1                   	// #1
    cb14:	aa0403ed 	mov	x13, x4
    cb18:	9acb0888 	udiv	x8, x4, x11
    cb1c:	9b0b9109 	msub	x9, x8, x11, x4
    cb20:	17ffffa6 	b	c9b8 <_strtol_l.part.0+0x58>
    cb24:	aa0003ed 	mov	x13, x0
    cb28:	17ffffda 	b	ca90 <_strtol_l.part.0+0x130>
    cb2c:	93407c6b 	sxtw	x11, w3
    cb30:	92f00009 	mov	x9, #0x7fffffffffffffff    	// #9223372036854775807
    cb34:	5280000c 	mov	w12, #0x0                   	// #0
    cb38:	aa0903ed 	mov	x13, x9
    cb3c:	9acb0928 	udiv	x8, x9, x11
    cb40:	1b0ba509 	msub	w9, w8, w11, w9
    cb44:	17ffff9d 	b	c9b8 <_strtol_l.part.0+0x58>
    cb48:	39400086 	ldrb	w6, [x4]
    cb4c:	121a78c6 	and	w6, w6, #0xffffffdf
    cb50:	12001cc6 	and	w6, w6, #0xff
    cb54:	710160df 	cmp	w6, #0x58
    cb58:	54000400 	b.eq	cbd8 <_strtol_l.part.0+0x278>  // b.none
    cb5c:	350006a3 	cbnz	w3, cc30 <_strtol_l.part.0+0x2d0>
    cb60:	d280010b 	mov	x11, #0x8                   	// #8
    cb64:	2a0b03e3 	mov	w3, w11
    cb68:	92f00009 	mov	x9, #0x7fffffffffffffff    	// #9223372036854775807
    cb6c:	9acb0928 	udiv	x8, x9, x11
    cb70:	1b0ba509 	msub	w9, w8, w11, w9
    cb74:	17ffffe1 	b	caf8 <_strtol_l.part.0+0x198>
    cb78:	d280020b 	mov	x11, #0x10                  	// #16
    cb7c:	92ff0008 	mov	x8, #0x7ffffffffffffff     	// #576460752303423487
    cb80:	2a0b03e3 	mov	w3, w11
    cb84:	528001e9 	mov	w9, #0xf                   	// #15
    cb88:	17ffffdc 	b	caf8 <_strtol_l.part.0+0x198>
    cb8c:	39400804 	ldrb	w4, [x0, #2]
    cb90:	121a7884 	and	w4, w4, #0xffffffdf
    cb94:	12001c84 	and	w4, w4, #0xff
    cb98:	7101609f 	cmp	w4, #0x58
    cb9c:	54000280 	b.eq	cbec <_strtol_l.part.0+0x28c>  // b.none
    cba0:	340004e3 	cbz	w3, cc3c <_strtol_l.part.0+0x2dc>
    cba4:	d280020b 	mov	x11, #0x10                  	// #16
    cba8:	2a0b03e3 	mov	w3, w11
    cbac:	d2f00008 	mov	x8, #0x8000000000000000    	// #-9223372036854775808
    cbb0:	5280002c 	mov	w12, #0x1                   	// #1
    cbb4:	aa0803ed 	mov	x13, x8
    cbb8:	9acb0908 	udiv	x8, x8, x11
    cbbc:	17ffff7f 	b	c9b8 <_strtol_l.part.0+0x58>
    cbc0:	d280020b 	mov	x11, #0x10                  	// #16
    cbc4:	d2e10008 	mov	x8, #0x800000000000000     	// #576460752303423488
    cbc8:	2a0b03e3 	mov	w3, w11
    cbcc:	5280002c 	mov	w12, #0x1                   	// #1
    cbd0:	d2f0000d 	mov	x13, #0x8000000000000000    	// #-9223372036854775808
    cbd4:	17ffff79 	b	c9b8 <_strtol_l.part.0+0x58>
    cbd8:	39400485 	ldrb	w5, [x4, #1]
    cbdc:	d280020b 	mov	x11, #0x10                  	// #16
    cbe0:	91000c04 	add	x4, x0, #0x3
    cbe4:	2a0b03e3 	mov	w3, w11
    cbe8:	17ffffe0 	b	cb68 <_strtol_l.part.0+0x208>
    cbec:	d280020b 	mov	x11, #0x10                  	// #16
    cbf0:	39400c05 	ldrb	w5, [x0, #3]
    cbf4:	2a0b03e3 	mov	w3, w11
    cbf8:	91001007 	add	x7, x0, #0x4
    cbfc:	17ffffec 	b	cbac <_strtol_l.part.0+0x24c>
    cc00:	39400804 	ldrb	w4, [x0, #2]
    cc04:	121a7884 	and	w4, w4, #0xffffffdf
    cc08:	12001c84 	and	w4, w4, #0xff
    cc0c:	7101609f 	cmp	w4, #0x58
    cc10:	540000c1 	b.ne	cc28 <_strtol_l.part.0+0x2c8>  // b.any
    cc14:	d280020b 	mov	x11, #0x10                  	// #16
    cc18:	39400c05 	ldrb	w5, [x0, #3]
    cc1c:	2a0b03e3 	mov	w3, w11
    cc20:	91001004 	add	x4, x0, #0x4
    cc24:	17ffffd1 	b	cb68 <_strtol_l.part.0+0x208>
    cc28:	aa0703e4 	mov	x4, x7
    cc2c:	34fff9a3 	cbz	w3, cb60 <_strtol_l.part.0+0x200>
    cc30:	d280020b 	mov	x11, #0x10                  	// #16
    cc34:	2a0b03e3 	mov	w3, w11
    cc38:	17ffffcc 	b	cb68 <_strtol_l.part.0+0x208>
    cc3c:	d280010b 	mov	x11, #0x8                   	// #8
    cc40:	2a0b03e3 	mov	w3, w11
    cc44:	17ffffda 	b	cbac <_strtol_l.part.0+0x24c>
	...

000000000000cc60 <_strtol_r>:
    cc60:	7100907f 	cmp	w3, #0x24
    cc64:	7a419864 	ccmp	w3, #0x1, #0x4, ls	// ls = plast
    cc68:	54000040 	b.eq	cc70 <_strtol_r+0x10>  // b.none
    cc6c:	17ffff3d 	b	c960 <_strtol_l.part.0>
    cc70:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    cc74:	910003fd 	mov	x29, sp
    cc78:	97ffd572 	bl	2240 <__errno>
    cc7c:	a8c17bfd 	ldp	x29, x30, [sp], #16
    cc80:	528002c1 	mov	w1, #0x16                  	// #22
    cc84:	b9000001 	str	w1, [x0]
    cc88:	d2800000 	mov	x0, #0x0                   	// #0
    cc8c:	d65f03c0 	ret
	...

000000000000cca0 <strtol_l>:
    cca0:	7100905f 	cmp	w2, #0x24
    cca4:	7a419844 	ccmp	w2, #0x1, #0x4, ls	// ls = plast
    cca8:	540000e0 	b.eq	ccc4 <strtol_l+0x24>  // b.none
    ccac:	b0000024 	adrp	x4, 11000 <categories+0x50>
    ccb0:	2a0203e3 	mov	w3, w2
    ccb4:	aa0103e2 	mov	x2, x1
    ccb8:	aa0003e1 	mov	x1, x0
    ccbc:	f9427080 	ldr	x0, [x4, #1248]
    ccc0:	17ffff28 	b	c960 <_strtol_l.part.0>
    ccc4:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    ccc8:	910003fd 	mov	x29, sp
    cccc:	97ffd55d 	bl	2240 <__errno>
    ccd0:	a8c17bfd 	ldp	x29, x30, [sp], #16
    ccd4:	528002c1 	mov	w1, #0x16                  	// #22
    ccd8:	b9000001 	str	w1, [x0]
    ccdc:	d2800000 	mov	x0, #0x0                   	// #0
    cce0:	d65f03c0 	ret
	...

000000000000cd00 <strtol>:
    cd00:	7100905f 	cmp	w2, #0x24
    cd04:	7a419844 	ccmp	w2, #0x1, #0x4, ls	// ls = plast
    cd08:	540000e0 	b.eq	cd24 <strtol+0x24>  // b.none
    cd0c:	b0000024 	adrp	x4, 11000 <categories+0x50>
    cd10:	2a0203e3 	mov	w3, w2
    cd14:	aa0103e2 	mov	x2, x1
    cd18:	aa0003e1 	mov	x1, x0
    cd1c:	f9427080 	ldr	x0, [x4, #1248]
    cd20:	17ffff10 	b	c960 <_strtol_l.part.0>
    cd24:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    cd28:	910003fd 	mov	x29, sp
    cd2c:	97ffd545 	bl	2240 <__errno>
    cd30:	a8c17bfd 	ldp	x29, x30, [sp], #16
    cd34:	528002c1 	mov	w1, #0x16                  	// #22
    cd38:	b9000001 	str	w1, [x0]
    cd3c:	d2800000 	mov	x0, #0x0                   	// #0
    cd40:	d65f03c0 	ret
	...

000000000000cd60 <_wctomb_r>:
    cd60:	b0000024 	adrp	x4, 11000 <categories+0x50>
    cd64:	f9448484 	ldr	x4, [x4, #2312]
    cd68:	aa0403f0 	mov	x16, x4
    cd6c:	d61f0200 	br	x16
	...

000000000000cd80 <__ascii_wctomb>:
    cd80:	aa0003e3 	mov	x3, x0
    cd84:	b4000141 	cbz	x1, cdac <__ascii_wctomb+0x2c>
    cd88:	7103fc5f 	cmp	w2, #0xff
    cd8c:	54000088 	b.hi	cd9c <__ascii_wctomb+0x1c>  // b.pmore
    cd90:	52800020 	mov	w0, #0x1                   	// #1
    cd94:	39000022 	strb	w2, [x1]
    cd98:	d65f03c0 	ret
    cd9c:	52801141 	mov	w1, #0x8a                  	// #138
    cda0:	12800000 	mov	w0, #0xffffffff            	// #-1
    cda4:	b9000061 	str	w1, [x3]
    cda8:	d65f03c0 	ret
    cdac:	52800000 	mov	w0, #0x0                   	// #0
    cdb0:	d65f03c0 	ret
	...

000000000000cdc0 <__utf8_wctomb>:
    cdc0:	aa0003e3 	mov	x3, x0
    cdc4:	b40004e1 	cbz	x1, ce60 <__utf8_wctomb+0xa0>
    cdc8:	7101fc5f 	cmp	w2, #0x7f
    cdcc:	54000349 	b.ls	ce34 <__utf8_wctomb+0x74>  // b.plast
    cdd0:	51020040 	sub	w0, w2, #0x80
    cdd4:	711dfc1f 	cmp	w0, #0x77f
    cdd8:	54000349 	b.ls	ce40 <__utf8_wctomb+0x80>  // b.plast
    cddc:	51200044 	sub	w4, w2, #0x800
    cde0:	529effe0 	mov	w0, #0xf7ff                	// #63487
    cde4:	6b00009f 	cmp	w4, w0
    cde8:	54000409 	b.ls	ce68 <__utf8_wctomb+0xa8>  // b.plast
    cdec:	51404044 	sub	w4, w2, #0x10, lsl #12
    cdf0:	12bffe00 	mov	w0, #0xfffff               	// #1048575
    cdf4:	6b00009f 	cmp	w4, w0
    cdf8:	540004e8 	b.hi	ce94 <__utf8_wctomb+0xd4>  // b.pmore
    cdfc:	53127c45 	lsr	w5, w2, #18
    ce00:	d34c4444 	ubfx	x4, x2, #12, #6
    ce04:	d3462c43 	ubfx	x3, x2, #6, #6
    ce08:	12001442 	and	w2, w2, #0x3f
    ce0c:	321c6ca5 	orr	w5, w5, #0xfffffff0
    ce10:	32196084 	orr	w4, w4, #0xffffff80
    ce14:	32196063 	orr	w3, w3, #0xffffff80
    ce18:	32196042 	orr	w2, w2, #0xffffff80
    ce1c:	52800080 	mov	w0, #0x4                   	// #4
    ce20:	39000025 	strb	w5, [x1]
    ce24:	39000424 	strb	w4, [x1, #1]
    ce28:	39000823 	strb	w3, [x1, #2]
    ce2c:	39000c22 	strb	w2, [x1, #3]
    ce30:	d65f03c0 	ret
    ce34:	52800020 	mov	w0, #0x1                   	// #1
    ce38:	39000022 	strb	w2, [x1]
    ce3c:	d65f03c0 	ret
    ce40:	53067c43 	lsr	w3, w2, #6
    ce44:	12001442 	and	w2, w2, #0x3f
    ce48:	321a6463 	orr	w3, w3, #0xffffffc0
    ce4c:	32196042 	orr	w2, w2, #0xffffff80
    ce50:	52800040 	mov	w0, #0x2                   	// #2
    ce54:	39000023 	strb	w3, [x1]
    ce58:	39000422 	strb	w2, [x1, #1]
    ce5c:	d65f03c0 	ret
    ce60:	52800000 	mov	w0, #0x0                   	// #0
    ce64:	d65f03c0 	ret
    ce68:	530c7c44 	lsr	w4, w2, #12
    ce6c:	d3462c43 	ubfx	x3, x2, #6, #6
    ce70:	12001442 	and	w2, w2, #0x3f
    ce74:	321b6884 	orr	w4, w4, #0xffffffe0
    ce78:	32196063 	orr	w3, w3, #0xffffff80
    ce7c:	32196042 	orr	w2, w2, #0xffffff80
    ce80:	52800060 	mov	w0, #0x3                   	// #3
    ce84:	39000024 	strb	w4, [x1]
    ce88:	39000423 	strb	w3, [x1, #1]
    ce8c:	39000822 	strb	w2, [x1, #2]
    ce90:	d65f03c0 	ret
    ce94:	52801141 	mov	w1, #0x8a                  	// #138
    ce98:	12800000 	mov	w0, #0xffffffff            	// #-1
    ce9c:	b9000061 	str	w1, [x3]
    cea0:	d65f03c0 	ret
	...

000000000000cec0 <__sjis_wctomb>:
    cec0:	aa0003e5 	mov	x5, x0
    cec4:	12001c44 	and	w4, w2, #0xff
    cec8:	d3483c43 	ubfx	x3, x2, #8, #8
    cecc:	b4000301 	cbz	x1, cf2c <__sjis_wctomb+0x6c>
    ced0:	34000283 	cbz	w3, cf20 <__sjis_wctomb+0x60>
    ced4:	1101fc60 	add	w0, w3, #0x7f
    ced8:	11008063 	add	w3, w3, #0x20
    cedc:	12001c00 	and	w0, w0, #0xff
    cee0:	12001c63 	and	w3, w3, #0xff
    cee4:	7100781f 	cmp	w0, #0x1e
    cee8:	7a4f8860 	ccmp	w3, #0xf, #0x0, hi	// hi = pmore
    ceec:	54000248 	b.hi	cf34 <__sjis_wctomb+0x74>  // b.pmore
    cef0:	51010080 	sub	w0, w4, #0x40
    cef4:	51020084 	sub	w4, w4, #0x80
    cef8:	12001c00 	and	w0, w0, #0xff
    cefc:	12001c84 	and	w4, w4, #0xff
    cf00:	7100f81f 	cmp	w0, #0x3e
    cf04:	52800f80 	mov	w0, #0x7c                  	// #124
    cf08:	7a408080 	ccmp	w4, w0, #0x0, hi	// hi = pmore
    cf0c:	54000148 	b.hi	cf34 <__sjis_wctomb+0x74>  // b.pmore
    cf10:	5ac00442 	rev16	w2, w2
    cf14:	52800040 	mov	w0, #0x2                   	// #2
    cf18:	79000022 	strh	w2, [x1]
    cf1c:	d65f03c0 	ret
    cf20:	52800020 	mov	w0, #0x1                   	// #1
    cf24:	39000024 	strb	w4, [x1]
    cf28:	d65f03c0 	ret
    cf2c:	52800000 	mov	w0, #0x0                   	// #0
    cf30:	d65f03c0 	ret
    cf34:	52801141 	mov	w1, #0x8a                  	// #138
    cf38:	12800000 	mov	w0, #0xffffffff            	// #-1
    cf3c:	b90000a1 	str	w1, [x5]
    cf40:	d65f03c0 	ret
	...

000000000000cf60 <__eucjp_wctomb>:
    cf60:	aa0003e4 	mov	x4, x0
    cf64:	12001c43 	and	w3, w2, #0xff
    cf68:	d3483c45 	ubfx	x5, x2, #8, #8
    cf6c:	b40003a1 	cbz	x1, cfe0 <__eucjp_wctomb+0x80>
    cf70:	34000325 	cbz	w5, cfd4 <__eucjp_wctomb+0x74>
    cf74:	11017ca0 	add	w0, w5, #0x5f
    cf78:	1101c8a6 	add	w6, w5, #0x72
    cf7c:	12001c00 	and	w0, w0, #0xff
    cf80:	12001cc6 	and	w6, w6, #0xff
    cf84:	7101741f 	cmp	w0, #0x5d
    cf88:	7a4188c0 	ccmp	w6, #0x1, #0x0, hi	// hi = pmore
    cf8c:	54000368 	b.hi	cff8 <__eucjp_wctomb+0x98>  // b.pmore
    cf90:	11017c66 	add	w6, w3, #0x5f
    cf94:	12001cc6 	and	w6, w6, #0xff
    cf98:	710174df 	cmp	w6, #0x5d
    cf9c:	54000269 	b.ls	cfe8 <__eucjp_wctomb+0x88>  // b.plast
    cfa0:	7101741f 	cmp	w0, #0x5d
    cfa4:	540002a8 	b.hi	cff8 <__eucjp_wctomb+0x98>  // b.pmore
    cfa8:	32190063 	orr	w3, w3, #0x80
    cfac:	11017c60 	add	w0, w3, #0x5f
    cfb0:	12001c00 	and	w0, w0, #0xff
    cfb4:	7101741f 	cmp	w0, #0x5d
    cfb8:	54000208 	b.hi	cff8 <__eucjp_wctomb+0x98>  // b.pmore
    cfbc:	12800e02 	mov	w2, #0xffffff8f            	// #-113
    cfc0:	52800060 	mov	w0, #0x3                   	// #3
    cfc4:	39000022 	strb	w2, [x1]
    cfc8:	39000425 	strb	w5, [x1, #1]
    cfcc:	39000823 	strb	w3, [x1, #2]
    cfd0:	d65f03c0 	ret
    cfd4:	52800020 	mov	w0, #0x1                   	// #1
    cfd8:	39000023 	strb	w3, [x1]
    cfdc:	d65f03c0 	ret
    cfe0:	52800000 	mov	w0, #0x0                   	// #0
    cfe4:	d65f03c0 	ret
    cfe8:	5ac00442 	rev16	w2, w2
    cfec:	52800040 	mov	w0, #0x2                   	// #2
    cff0:	79000022 	strh	w2, [x1]
    cff4:	d65f03c0 	ret
    cff8:	52801141 	mov	w1, #0x8a                  	// #138
    cffc:	12800000 	mov	w0, #0xffffffff            	// #-1
    d000:	b9000081 	str	w1, [x4]
    d004:	d65f03c0 	ret
	...

000000000000d020 <__jis_wctomb>:
    d020:	aa0003e6 	mov	x6, x0
    d024:	12001c45 	and	w5, w2, #0xff
    d028:	d3483c44 	ubfx	x4, x2, #8, #8
    d02c:	b40004c1 	cbz	x1, d0c4 <__jis_wctomb+0xa4>
    d030:	34000304 	cbz	w4, d090 <__jis_wctomb+0x70>
    d034:	51008484 	sub	w4, w4, #0x21
    d038:	12001c84 	and	w4, w4, #0xff
    d03c:	7101749f 	cmp	w4, #0x5d
    d040:	54000468 	b.hi	d0cc <__jis_wctomb+0xac>  // b.pmore
    d044:	510084a5 	sub	w5, w5, #0x21
    d048:	12001ca5 	and	w5, w5, #0xff
    d04c:	710174bf 	cmp	w5, #0x5d
    d050:	540003e8 	b.hi	d0cc <__jis_wctomb+0xac>  // b.pmore
    d054:	b9400064 	ldr	w4, [x3]
    d058:	52800040 	mov	w0, #0x2                   	// #2
    d05c:	35000144 	cbnz	w4, d084 <__jis_wctomb+0x64>
    d060:	aa0103e4 	mov	x4, x1
    d064:	52800020 	mov	w0, #0x1                   	// #1
    d068:	b9000060 	str	w0, [x3]
    d06c:	52848365 	mov	w5, #0x241b                	// #9243
    d070:	52800843 	mov	w3, #0x42                  	// #66
    d074:	528000a0 	mov	w0, #0x5                   	// #5
    d078:	78003485 	strh	w5, [x4], #3
    d07c:	39000823 	strb	w3, [x1, #2]
    d080:	aa0403e1 	mov	x1, x4
    d084:	5ac00442 	rev16	w2, w2
    d088:	79000022 	strh	w2, [x1]
    d08c:	d65f03c0 	ret
    d090:	b9400062 	ldr	w2, [x3]
    d094:	52800020 	mov	w0, #0x1                   	// #1
    d098:	34000122 	cbz	w2, d0bc <__jis_wctomb+0x9c>
    d09c:	aa0103e2 	mov	x2, x1
    d0a0:	b900007f 	str	wzr, [x3]
    d0a4:	52850364 	mov	w4, #0x281b                	// #10267
    d0a8:	52800843 	mov	w3, #0x42                  	// #66
    d0ac:	52800080 	mov	w0, #0x4                   	// #4
    d0b0:	78003444 	strh	w4, [x2], #3
    d0b4:	39000823 	strb	w3, [x1, #2]
    d0b8:	aa0203e1 	mov	x1, x2
    d0bc:	39000025 	strb	w5, [x1]
    d0c0:	d65f03c0 	ret
    d0c4:	52800020 	mov	w0, #0x1                   	// #1
    d0c8:	d65f03c0 	ret
    d0cc:	52801141 	mov	w1, #0x8a                  	// #138
    d0d0:	12800000 	mov	w0, #0xffffffff            	// #-1
    d0d4:	b90000c1 	str	w1, [x6]
    d0d8:	d65f03c0 	ret
    d0dc:	00000000 	udf	#0

000000000000d0e0 <_wcrtomb_r>:
    d0e0:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    d0e4:	9104f004 	add	x4, x0, #0x13c
    d0e8:	910003fd 	mov	x29, sp
    d0ec:	a90153f3 	stp	x19, x20, [sp, #16]
    d0f0:	aa0303f3 	mov	x19, x3
    d0f4:	f100027f 	cmp	x19, #0x0
    d0f8:	90000023 	adrp	x3, 11000 <categories+0x50>
    d0fc:	9a930093 	csel	x19, x4, x19, eq	// eq = none
    d100:	aa0003f4 	mov	x20, x0
    d104:	f9448464 	ldr	x4, [x3, #2312]
    d108:	aa1303e3 	mov	x3, x19
    d10c:	b4000121 	cbz	x1, d130 <_wcrtomb_r+0x50>
    d110:	d63f0080 	blr	x4
    d114:	2a0003e1 	mov	w1, w0
    d118:	93407c20 	sxtw	x0, w1
    d11c:	3100043f 	cmn	w1, #0x1
    d120:	54000160 	b.eq	d14c <_wcrtomb_r+0x6c>  // b.none
    d124:	a94153f3 	ldp	x19, x20, [sp, #16]
    d128:	a8c37bfd 	ldp	x29, x30, [sp], #48
    d12c:	d65f03c0 	ret
    d130:	910083e1 	add	x1, sp, #0x20
    d134:	52800002 	mov	w2, #0x0                   	// #0
    d138:	d63f0080 	blr	x4
    d13c:	2a0003e1 	mov	w1, w0
    d140:	93407c20 	sxtw	x0, w1
    d144:	3100043f 	cmn	w1, #0x1
    d148:	54fffee1 	b.ne	d124 <_wcrtomb_r+0x44>  // b.any
    d14c:	b900027f 	str	wzr, [x19]
    d150:	52801141 	mov	w1, #0x8a                  	// #138
    d154:	b9000281 	str	w1, [x20]
    d158:	92800000 	mov	x0, #0xffffffffffffffff    	// #-1
    d15c:	a94153f3 	ldp	x19, x20, [sp, #16]
    d160:	a8c37bfd 	ldp	x29, x30, [sp], #48
    d164:	d65f03c0 	ret
	...

000000000000d180 <wcrtomb>:
    d180:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    d184:	90000024 	adrp	x4, 11000 <categories+0x50>
    d188:	90000023 	adrp	x3, 11000 <categories+0x50>
    d18c:	910003fd 	mov	x29, sp
    d190:	f100005f 	cmp	x2, #0x0
    d194:	a90153f3 	stp	x19, x20, [sp, #16]
    d198:	f9427094 	ldr	x20, [x4, #1248]
    d19c:	9104f284 	add	x4, x20, #0x13c
    d1a0:	9a820093 	csel	x19, x4, x2, eq	// eq = none
    d1a4:	f9448464 	ldr	x4, [x3, #2312]
    d1a8:	b40001a0 	cbz	x0, d1dc <wcrtomb+0x5c>
    d1ac:	2a0103e2 	mov	w2, w1
    d1b0:	aa0003e1 	mov	x1, x0
    d1b4:	aa1303e3 	mov	x3, x19
    d1b8:	aa1403e0 	mov	x0, x20
    d1bc:	d63f0080 	blr	x4
    d1c0:	2a0003e1 	mov	w1, w0
    d1c4:	93407c20 	sxtw	x0, w1
    d1c8:	3100043f 	cmn	w1, #0x1
    d1cc:	540001a0 	b.eq	d200 <wcrtomb+0x80>  // b.none
    d1d0:	a94153f3 	ldp	x19, x20, [sp, #16]
    d1d4:	a8c37bfd 	ldp	x29, x30, [sp], #48
    d1d8:	d65f03c0 	ret
    d1dc:	910083e1 	add	x1, sp, #0x20
    d1e0:	aa1303e3 	mov	x3, x19
    d1e4:	aa1403e0 	mov	x0, x20
    d1e8:	52800002 	mov	w2, #0x0                   	// #0
    d1ec:	d63f0080 	blr	x4
    d1f0:	2a0003e1 	mov	w1, w0
    d1f4:	93407c20 	sxtw	x0, w1
    d1f8:	3100043f 	cmn	w1, #0x1
    d1fc:	54fffea1 	b.ne	d1d0 <wcrtomb+0x50>  // b.any
    d200:	b900027f 	str	wzr, [x19]
    d204:	52801141 	mov	w1, #0x8a                  	// #138
    d208:	b9000281 	str	w1, [x20]
    d20c:	92800000 	mov	x0, #0xffffffffffffffff    	// #-1
    d210:	a94153f3 	ldp	x19, x20, [sp, #16]
    d214:	a8c37bfd 	ldp	x29, x30, [sp], #48
    d218:	d65f03c0 	ret
    d21c:	00000000 	udf	#0

000000000000d220 <_wcsrtombs_r>:
    d220:	aa0403e5 	mov	x5, x4
    d224:	aa0303e4 	mov	x4, x3
    d228:	92800003 	mov	x3, #0xffffffffffffffff    	// #-1
    d22c:	140002fd 	b	de20 <_wcsnrtombs_r>
	...

000000000000d240 <wcsrtombs>:
    d240:	90000026 	adrp	x6, 11000 <categories+0x50>
    d244:	aa0003e4 	mov	x4, x0
    d248:	aa0103e5 	mov	x5, x1
    d24c:	aa0403e1 	mov	x1, x4
    d250:	f94270c0 	ldr	x0, [x6, #1248]
    d254:	aa0203e4 	mov	x4, x2
    d258:	aa0503e2 	mov	x2, x5
    d25c:	aa0303e5 	mov	x5, x3
    d260:	92800003 	mov	x3, #0xffffffffffffffff    	// #-1
    d264:	140002ef 	b	de20 <_wcsnrtombs_r>
	...

000000000000d280 <__set_ctype>:
    d280:	90000021 	adrp	x1, 11000 <categories+0x50>
    d284:	91080021 	add	x1, x1, #0x200
    d288:	f900f001 	str	x1, [x0, #480]
    d28c:	d65f03c0 	ret
	...

000000000000d2a0 <_fclose_r>:
    d2a0:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    d2a4:	910003fd 	mov	x29, sp
    d2a8:	f90013f5 	str	x21, [sp, #32]
    d2ac:	b4000661 	cbz	x1, d378 <_fclose_r+0xd8>
    d2b0:	a90153f3 	stp	x19, x20, [sp, #16]
    d2b4:	aa0103f3 	mov	x19, x1
    d2b8:	aa0003f4 	mov	x20, x0
    d2bc:	b4000060 	cbz	x0, d2c8 <_fclose_r+0x28>
    d2c0:	f9402401 	ldr	x1, [x0, #72]
    d2c4:	b4000641 	cbz	x1, d38c <_fclose_r+0xec>
    d2c8:	b940b260 	ldr	w0, [x19, #176]
    d2cc:	79c02261 	ldrsh	w1, [x19, #16]
    d2d0:	37000500 	tbnz	w0, #0, d370 <_fclose_r+0xd0>
    d2d4:	36480601 	tbz	w1, #9, d394 <_fclose_r+0xf4>
    d2d8:	aa1303e1 	mov	x1, x19
    d2dc:	aa1403e0 	mov	x0, x20
    d2e0:	97ffe370 	bl	60a0 <__sflush_r>
    d2e4:	2a0003f5 	mov	w21, w0
    d2e8:	f9402a62 	ldr	x2, [x19, #80]
    d2ec:	b40000c2 	cbz	x2, d304 <_fclose_r+0x64>
    d2f0:	f9401a61 	ldr	x1, [x19, #48]
    d2f4:	aa1403e0 	mov	x0, x20
    d2f8:	d63f0040 	blr	x2
    d2fc:	7100001f 	cmp	w0, #0x0
    d300:	5a9fa2b5 	csinv	w21, w21, wzr, ge	// ge = tcont
    d304:	79402260 	ldrh	w0, [x19, #16]
    d308:	37380600 	tbnz	w0, #7, d3c8 <_fclose_r+0x128>
    d30c:	f9402e61 	ldr	x1, [x19, #88]
    d310:	b40000e1 	cbz	x1, d32c <_fclose_r+0x8c>
    d314:	9101d260 	add	x0, x19, #0x74
    d318:	eb00003f 	cmp	x1, x0
    d31c:	54000060 	b.eq	d328 <_fclose_r+0x88>  // b.none
    d320:	aa1403e0 	mov	x0, x20
    d324:	97fff2ff 	bl	9f20 <_free_r>
    d328:	f9002e7f 	str	xzr, [x19, #88]
    d32c:	f9403e61 	ldr	x1, [x19, #120]
    d330:	b4000081 	cbz	x1, d340 <_fclose_r+0xa0>
    d334:	aa1403e0 	mov	x0, x20
    d338:	97fff2fa 	bl	9f20 <_free_r>
    d33c:	f9003e7f 	str	xzr, [x19, #120]
    d340:	97ffe548 	bl	6860 <__sfp_lock_acquire>
    d344:	7900227f 	strh	wzr, [x19, #16]
    d348:	b940b260 	ldr	w0, [x19, #176]
    d34c:	36000380 	tbz	w0, #0, d3bc <_fclose_r+0x11c>
    d350:	f9405260 	ldr	x0, [x19, #160]
    d354:	97ffd3db 	bl	22c0 <__retarget_lock_close_recursive>
    d358:	97ffe54a 	bl	6880 <__sfp_lock_release>
    d35c:	2a1503e0 	mov	w0, w21
    d360:	f94013f5 	ldr	x21, [sp, #32]
    d364:	a94153f3 	ldp	x19, x20, [sp, #16]
    d368:	a8c37bfd 	ldp	x29, x30, [sp], #48
    d36c:	d65f03c0 	ret
    d370:	35fffb41 	cbnz	w1, d2d8 <_fclose_r+0x38>
    d374:	a94153f3 	ldp	x19, x20, [sp, #16]
    d378:	52800015 	mov	w21, #0x0                   	// #0
    d37c:	2a1503e0 	mov	w0, w21
    d380:	f94013f5 	ldr	x21, [sp, #32]
    d384:	a8c37bfd 	ldp	x29, x30, [sp], #48
    d388:	d65f03c0 	ret
    d38c:	97ffe515 	bl	67e0 <__sinit>
    d390:	17ffffce 	b	d2c8 <_fclose_r+0x28>
    d394:	f9405260 	ldr	x0, [x19, #160]
    d398:	97ffd3da 	bl	2300 <__retarget_lock_acquire_recursive>
    d39c:	79c02260 	ldrsh	w0, [x19, #16]
    d3a0:	35fff9c0 	cbnz	w0, d2d8 <_fclose_r+0x38>
    d3a4:	b940b260 	ldr	w0, [x19, #176]
    d3a8:	3707fe60 	tbnz	w0, #0, d374 <_fclose_r+0xd4>
    d3ac:	f9405260 	ldr	x0, [x19, #160]
    d3b0:	97ffd3f4 	bl	2380 <__retarget_lock_release_recursive>
    d3b4:	a94153f3 	ldp	x19, x20, [sp, #16]
    d3b8:	17fffff0 	b	d378 <_fclose_r+0xd8>
    d3bc:	f9405260 	ldr	x0, [x19, #160]
    d3c0:	97ffd3f0 	bl	2380 <__retarget_lock_release_recursive>
    d3c4:	17ffffe3 	b	d350 <_fclose_r+0xb0>
    d3c8:	f9400e61 	ldr	x1, [x19, #24]
    d3cc:	aa1403e0 	mov	x0, x20
    d3d0:	97fff2d4 	bl	9f20 <_free_r>
    d3d4:	17ffffce 	b	d30c <_fclose_r+0x6c>
	...

000000000000d3e0 <fclose>:
    d3e0:	90000022 	adrp	x2, 11000 <categories+0x50>
    d3e4:	aa0003e1 	mov	x1, x0
    d3e8:	f9427040 	ldr	x0, [x2, #1248]
    d3ec:	17ffffad 	b	d2a0 <_fclose_r>
	...

000000000000d400 <__smakebuf_r>:
    d400:	a9b67bfd 	stp	x29, x30, [sp, #-160]!
    d404:	910003fd 	mov	x29, sp
    d408:	a90153f3 	stp	x19, x20, [sp, #16]
    d40c:	aa0103f3 	mov	x19, x1
    d410:	79c02022 	ldrsh	w2, [x1, #16]
    d414:	36080122 	tbz	w2, #1, d438 <__smakebuf_r+0x38>
    d418:	9101dc20 	add	x0, x1, #0x77
    d41c:	52800021 	mov	w1, #0x1                   	// #1
    d420:	f9000260 	str	x0, [x19]
    d424:	f9000e60 	str	x0, [x19, #24]
    d428:	b9002261 	str	w1, [x19, #32]
    d42c:	a94153f3 	ldp	x19, x20, [sp, #16]
    d430:	a8ca7bfd 	ldp	x29, x30, [sp], #160
    d434:	d65f03c0 	ret
    d438:	79c02421 	ldrsh	w1, [x1, #18]
    d43c:	aa0003f4 	mov	x20, x0
    d440:	f90013f5 	str	x21, [sp, #32]
    d444:	37f803c1 	tbnz	w1, #31, d4bc <__smakebuf_r+0xbc>
    d448:	9100e3e2 	add	x2, sp, #0x38
    d44c:	940000f5 	bl	d820 <_fstat_r>
    d450:	37f80340 	tbnz	w0, #31, d4b8 <__smakebuf_r+0xb8>
    d454:	b9403ff5 	ldr	w21, [sp, #60]
    d458:	aa1403e0 	mov	x0, x20
    d45c:	d2808001 	mov	x1, #0x400                 	// #1024
    d460:	97fff3b0 	bl	a320 <_malloc_r>
    d464:	79c02262 	ldrsh	w2, [x19, #16]
    d468:	b4000520 	cbz	x0, d50c <__smakebuf_r+0x10c>
    d46c:	32190042 	orr	w2, w2, #0x80
    d470:	52808001 	mov	w1, #0x400                 	// #1024
    d474:	12140eb5 	and	w21, w21, #0xf000
    d478:	f9000260 	str	x0, [x19]
    d47c:	79002262 	strh	w2, [x19, #16]
    d480:	f9000e60 	str	x0, [x19, #24]
    d484:	b9002261 	str	w1, [x19, #32]
    d488:	71400abf 	cmp	w21, #0x2, lsl #12
    d48c:	540005a1 	b.ne	d540 <__smakebuf_r+0x140>  // b.any
    d490:	79c02661 	ldrsh	w1, [x19, #18]
    d494:	aa1403e0 	mov	x0, x20
    d498:	940000fa 	bl	d880 <_isatty_r>
    d49c:	7100001f 	cmp	w0, #0x0
    d4a0:	79c02262 	ldrsh	w2, [x19, #16]
    d4a4:	52810001 	mov	w1, #0x800                 	// #2048
    d4a8:	121e7440 	and	w0, w2, #0xfffffffc
    d4ac:	32000000 	orr	w0, w0, #0x1
    d4b0:	1a821002 	csel	w2, w0, w2, ne	// ne = any
    d4b4:	14000010 	b	d4f4 <__smakebuf_r+0xf4>
    d4b8:	79c02262 	ldrsh	w2, [x19, #16]
    d4bc:	f279005f 	tst	x2, #0x80
    d4c0:	d2800800 	mov	x0, #0x40                  	// #64
    d4c4:	d2808015 	mov	x21, #0x400                 	// #1024
    d4c8:	9a8002b5 	csel	x21, x21, x0, eq	// eq = none
    d4cc:	aa1503e1 	mov	x1, x21
    d4d0:	aa1403e0 	mov	x0, x20
    d4d4:	97fff393 	bl	a320 <_malloc_r>
    d4d8:	79c02262 	ldrsh	w2, [x19, #16]
    d4dc:	b4000180 	cbz	x0, d50c <__smakebuf_r+0x10c>
    d4e0:	32190042 	orr	w2, w2, #0x80
    d4e4:	52800001 	mov	w1, #0x0                   	// #0
    d4e8:	f9000260 	str	x0, [x19]
    d4ec:	f9000e60 	str	x0, [x19, #24]
    d4f0:	b9002275 	str	w21, [x19, #32]
    d4f4:	2a010042 	orr	w2, w2, w1
    d4f8:	79002262 	strh	w2, [x19, #16]
    d4fc:	f94013f5 	ldr	x21, [sp, #32]
    d500:	a94153f3 	ldp	x19, x20, [sp, #16]
    d504:	a8ca7bfd 	ldp	x29, x30, [sp], #160
    d508:	d65f03c0 	ret
    d50c:	37480162 	tbnz	w2, #9, d538 <__smakebuf_r+0x138>
    d510:	121e7442 	and	w2, w2, #0xfffffffc
    d514:	9101de60 	add	x0, x19, #0x77
    d518:	f94013f5 	ldr	x21, [sp, #32]
    d51c:	321f0042 	orr	w2, w2, #0x2
    d520:	52800021 	mov	w1, #0x1                   	// #1
    d524:	f9000260 	str	x0, [x19]
    d528:	79002262 	strh	w2, [x19, #16]
    d52c:	f9000e60 	str	x0, [x19, #24]
    d530:	b9002261 	str	w1, [x19, #32]
    d534:	17ffffbe 	b	d42c <__smakebuf_r+0x2c>
    d538:	f94013f5 	ldr	x21, [sp, #32]
    d53c:	17ffffbc 	b	d42c <__smakebuf_r+0x2c>
    d540:	52810001 	mov	w1, #0x800                 	// #2048
    d544:	17ffffec 	b	d4f4 <__smakebuf_r+0xf4>
	...

000000000000d560 <__swhatbuf_r>:
    d560:	a9b67bfd 	stp	x29, x30, [sp, #-160]!
    d564:	910003fd 	mov	x29, sp
    d568:	a90153f3 	stp	x19, x20, [sp, #16]
    d56c:	aa0103f3 	mov	x19, x1
    d570:	aa0203f4 	mov	x20, x2
    d574:	79c02421 	ldrsh	w1, [x1, #18]
    d578:	f90013f5 	str	x21, [sp, #32]
    d57c:	aa0303f5 	mov	x21, x3
    d580:	37f80201 	tbnz	w1, #31, d5c0 <__swhatbuf_r+0x60>
    d584:	9100e3e2 	add	x2, sp, #0x38
    d588:	940000a6 	bl	d820 <_fstat_r>
    d58c:	37f801a0 	tbnz	w0, #31, d5c0 <__swhatbuf_r+0x60>
    d590:	b9403fe2 	ldr	w2, [sp, #60]
    d594:	d2808001 	mov	x1, #0x400                 	// #1024
    d598:	52810000 	mov	w0, #0x800                 	// #2048
    d59c:	12140c42 	and	w2, w2, #0xf000
    d5a0:	7140085f 	cmp	w2, #0x2, lsl #12
    d5a4:	1a9f17e2 	cset	w2, eq	// eq = none
    d5a8:	b90002a2 	str	w2, [x21]
    d5ac:	f94013f5 	ldr	x21, [sp, #32]
    d5b0:	f9000281 	str	x1, [x20]
    d5b4:	a94153f3 	ldp	x19, x20, [sp, #16]
    d5b8:	a8ca7bfd 	ldp	x29, x30, [sp], #160
    d5bc:	d65f03c0 	ret
    d5c0:	79402264 	ldrh	w4, [x19, #16]
    d5c4:	52800002 	mov	w2, #0x0                   	// #0
    d5c8:	b90002a2 	str	w2, [x21]
    d5cc:	d2808003 	mov	x3, #0x400                 	// #1024
    d5d0:	f94013f5 	ldr	x21, [sp, #32]
    d5d4:	f279009f 	tst	x4, #0x80
    d5d8:	d2800801 	mov	x1, #0x40                  	// #64
    d5dc:	9a831021 	csel	x1, x1, x3, ne	// ne = any
    d5e0:	f9000281 	str	x1, [x20]
    d5e4:	52800000 	mov	w0, #0x0                   	// #0
    d5e8:	a94153f3 	ldp	x19, x20, [sp, #16]
    d5ec:	a8ca7bfd 	ldp	x29, x30, [sp], #160
    d5f0:	d65f03c0 	ret
	...

000000000000d600 <strcasecmp>:
    d600:	90000026 	adrp	x6, 11000 <categories+0x50>
    d604:	aa0003e8 	mov	x8, x0
    d608:	910800c6 	add	x6, x6, #0x200
    d60c:	d2800003 	mov	x3, #0x0                   	// #0
    d610:	38636902 	ldrb	w2, [x8, x3]
    d614:	38636820 	ldrb	w0, [x1, x3]
    d618:	11008047 	add	w7, w2, #0x20
    d61c:	8b2240c5 	add	x5, x6, w2, uxtw
    d620:	8b2040c4 	add	x4, x6, w0, uxtw
    d624:	394004a5 	ldrb	w5, [x5, #1]
    d628:	39400484 	ldrb	w4, [x4, #1]
    d62c:	120004a5 	and	w5, w5, #0x3
    d630:	710004bf 	cmp	w5, #0x1
    d634:	12000484 	and	w4, w4, #0x3
    d638:	1a8200e2 	csel	w2, w7, w2, eq	// eq = none
    d63c:	7100049f 	cmp	w4, #0x1
    d640:	540000c0 	b.eq	d658 <strcasecmp+0x58>  // b.none
    d644:	6b000042 	subs	w2, w2, w0
    d648:	54000121 	b.ne	d66c <strcasecmp+0x6c>  // b.any
    d64c:	91000463 	add	x3, x3, #0x1
    d650:	35fffe00 	cbnz	w0, d610 <strcasecmp+0x10>
    d654:	d65f03c0 	ret
    d658:	11008000 	add	w0, w0, #0x20
    d65c:	91000463 	add	x3, x3, #0x1
    d660:	6b000040 	subs	w0, w2, w0
    d664:	54fffd60 	b.eq	d610 <strcasecmp+0x10>  // b.none
    d668:	d65f03c0 	ret
    d66c:	2a0203e0 	mov	w0, w2
    d670:	d65f03c0 	ret
	...

000000000000d680 <strcat>:
    d680:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    d684:	910003fd 	mov	x29, sp
    d688:	f9000bf3 	str	x19, [sp, #16]
    d68c:	aa0003f3 	mov	x19, x0
    d690:	f240081f 	tst	x0, #0x7
    d694:	540000a1 	b.ne	d6a8 <strcat+0x28>  // b.any
    d698:	14000027 	b	d734 <strcat+0xb4>
    d69c:	f240085f 	tst	x2, #0x7
    d6a0:	54000140 	b.eq	d6c8 <strcat+0x48>  // b.none
    d6a4:	aa0203e0 	mov	x0, x2
    d6a8:	39400003 	ldrb	w3, [x0]
    d6ac:	91000402 	add	x2, x0, #0x1
    d6b0:	35ffff63 	cbnz	w3, d69c <strcat+0x1c>
    d6b4:	97ffec33 	bl	8780 <strcpy>
    d6b8:	aa1303e0 	mov	x0, x19
    d6bc:	f9400bf3 	ldr	x19, [sp, #16]
    d6c0:	a8c27bfd 	ldp	x29, x30, [sp], #32
    d6c4:	d65f03c0 	ret
    d6c8:	39400400 	ldrb	w0, [x0, #1]
    d6cc:	34000300 	cbz	w0, d72c <strcat+0xac>
    d6d0:	f9400043 	ldr	x3, [x2]
    d6d4:	b207dbe0 	mov	x0, #0xfefefefefefefefe    	// #-72340172838076674
    d6d8:	f29fdfe0 	movk	x0, #0xfeff
    d6dc:	8b000064 	add	x4, x3, x0
    d6e0:	8a230083 	bic	x3, x4, x3
    d6e4:	f201c07f 	tst	x3, #0x8080808080808080
    d6e8:	54000121 	b.ne	d70c <strcat+0x8c>  // b.any
    d6ec:	aa0203e5 	mov	x5, x2
    d6f0:	f8408c43 	ldr	x3, [x2, #8]!
    d6f4:	8b000064 	add	x4, x3, x0
    d6f8:	8a230083 	bic	x3, x4, x3
    d6fc:	f201c07f 	tst	x3, #0x8080808080808080
    d700:	54ffff60 	b.eq	d6ec <strcat+0x6c>  // b.none
    d704:	394020a0 	ldrb	w0, [x5, #8]
    d708:	34000120 	cbz	w0, d72c <strcat+0xac>
    d70c:	aa0203e0 	mov	x0, x2
    d710:	38401c02 	ldrb	w2, [x0, #1]!
    d714:	35ffffe2 	cbnz	w2, d710 <strcat+0x90>
    d718:	97ffec1a 	bl	8780 <strcpy>
    d71c:	aa1303e0 	mov	x0, x19
    d720:	f9400bf3 	ldr	x19, [sp, #16]
    d724:	a8c27bfd 	ldp	x29, x30, [sp], #32
    d728:	d65f03c0 	ret
    d72c:	aa0203e0 	mov	x0, x2
    d730:	17ffffe1 	b	d6b4 <strcat+0x34>
    d734:	39400000 	ldrb	w0, [x0]
    d738:	aa1303e2 	mov	x2, x19
    d73c:	17ffffe4 	b	d6cc <strcat+0x4c>

000000000000d740 <strlcpy>:
    d740:	aa0103e3 	mov	x3, x1
    d744:	b50000a2 	cbnz	x2, d758 <strlcpy+0x18>
    d748:	14000007 	b	d764 <strlcpy+0x24>
    d74c:	38401464 	ldrb	w4, [x3], #1
    d750:	38001404 	strb	w4, [x0], #1
    d754:	340000c4 	cbz	w4, d76c <strlcpy+0x2c>
    d758:	f1000442 	subs	x2, x2, #0x1
    d75c:	54ffff81 	b.ne	d74c <strlcpy+0xc>  // b.any
    d760:	3900001f 	strb	wzr, [x0]
    d764:	38401460 	ldrb	w0, [x3], #1
    d768:	35ffffe0 	cbnz	w0, d764 <strlcpy+0x24>
    d76c:	cb010060 	sub	x0, x3, x1
    d770:	d1000400 	sub	x0, x0, #0x1
    d774:	d65f03c0 	ret
	...

000000000000d780 <strncasecmp>:
    d780:	aa0003e9 	mov	x9, x0
    d784:	b4000382 	cbz	x2, d7f4 <strncasecmp+0x74>
    d788:	90000027 	adrp	x7, 11000 <categories+0x50>
    d78c:	d2800004 	mov	x4, #0x0                   	// #0
    d790:	910800e7 	add	x7, x7, #0x200
    d794:	14000006 	b	d7ac <strncasecmp+0x2c>
    d798:	6b000063 	subs	w3, w3, w0
    d79c:	54000301 	b.ne	d7fc <strncasecmp+0x7c>  // b.any
    d7a0:	34000280 	cbz	w0, d7f0 <strncasecmp+0x70>
    d7a4:	eb04005f 	cmp	x2, x4
    d7a8:	54000260 	b.eq	d7f4 <strncasecmp+0x74>  // b.none
    d7ac:	38646923 	ldrb	w3, [x9, x4]
    d7b0:	38646820 	ldrb	w0, [x1, x4]
    d7b4:	91000484 	add	x4, x4, #0x1
    d7b8:	11008068 	add	w8, w3, #0x20
    d7bc:	8b2340e6 	add	x6, x7, w3, uxtw
    d7c0:	8b2040e5 	add	x5, x7, w0, uxtw
    d7c4:	394004c6 	ldrb	w6, [x6, #1]
    d7c8:	394004a5 	ldrb	w5, [x5, #1]
    d7cc:	120004c6 	and	w6, w6, #0x3
    d7d0:	710004df 	cmp	w6, #0x1
    d7d4:	120004a5 	and	w5, w5, #0x3
    d7d8:	1a830103 	csel	w3, w8, w3, eq	// eq = none
    d7dc:	710004bf 	cmp	w5, #0x1
    d7e0:	54fffdc1 	b.ne	d798 <strncasecmp+0x18>  // b.any
    d7e4:	11008000 	add	w0, w0, #0x20
    d7e8:	6b000060 	subs	w0, w3, w0
    d7ec:	54fffdc0 	b.eq	d7a4 <strncasecmp+0x24>  // b.none
    d7f0:	d65f03c0 	ret
    d7f4:	52800000 	mov	w0, #0x0                   	// #0
    d7f8:	d65f03c0 	ret
    d7fc:	2a0303e0 	mov	w0, w3
    d800:	d65f03c0 	ret
	...

000000000000d820 <_fstat_r>:
    d820:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    d824:	910003fd 	mov	x29, sp
    d828:	a90153f3 	stp	x19, x20, [sp, #16]
    d82c:	f0001f94 	adrp	x20, 400000 <__lock___arc4random_mutex>
    d830:	aa0003f3 	mov	x19, x0
    d834:	b9043a9f 	str	wzr, [x20, #1080]
    d838:	2a0103e0 	mov	w0, w1
    d83c:	aa0203e1 	mov	x1, x2
    d840:	97ffcc43 	bl	94c <_fstat>
    d844:	3100041f 	cmn	w0, #0x1
    d848:	54000080 	b.eq	d858 <_fstat_r+0x38>  // b.none
    d84c:	a94153f3 	ldp	x19, x20, [sp, #16]
    d850:	a8c27bfd 	ldp	x29, x30, [sp], #32
    d854:	d65f03c0 	ret
    d858:	b9443a81 	ldr	w1, [x20, #1080]
    d85c:	34ffff81 	cbz	w1, d84c <_fstat_r+0x2c>
    d860:	b9000261 	str	w1, [x19]
    d864:	a94153f3 	ldp	x19, x20, [sp, #16]
    d868:	a8c27bfd 	ldp	x29, x30, [sp], #32
    d86c:	d65f03c0 	ret
	...

000000000000d880 <_isatty_r>:
    d880:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    d884:	910003fd 	mov	x29, sp
    d888:	a90153f3 	stp	x19, x20, [sp, #16]
    d88c:	f0001f94 	adrp	x20, 400000 <__lock___arc4random_mutex>
    d890:	aa0003f3 	mov	x19, x0
    d894:	b9043a9f 	str	wzr, [x20, #1080]
    d898:	2a0103e0 	mov	w0, w1
    d89c:	97ffcc31 	bl	960 <_isatty>
    d8a0:	3100041f 	cmn	w0, #0x1
    d8a4:	54000080 	b.eq	d8b4 <_isatty_r+0x34>  // b.none
    d8a8:	a94153f3 	ldp	x19, x20, [sp, #16]
    d8ac:	a8c27bfd 	ldp	x29, x30, [sp], #32
    d8b0:	d65f03c0 	ret
    d8b4:	b9443a81 	ldr	w1, [x20, #1080]
    d8b8:	34ffff81 	cbz	w1, d8a8 <_isatty_r+0x28>
    d8bc:	b9000261 	str	w1, [x19]
    d8c0:	a94153f3 	ldp	x19, x20, [sp, #16]
    d8c4:	a8c27bfd 	ldp	x29, x30, [sp], #32
    d8c8:	d65f03c0 	ret
	...

000000000000d8e0 <_sbrk_r>:
    d8e0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    d8e4:	910003fd 	mov	x29, sp
    d8e8:	a90153f3 	stp	x19, x20, [sp, #16]
    d8ec:	f0001f94 	adrp	x20, 400000 <__lock___arc4random_mutex>
    d8f0:	aa0003f3 	mov	x19, x0
    d8f4:	b9043a9f 	str	wzr, [x20, #1080]
    d8f8:	aa0103e0 	mov	x0, x1
    d8fc:	97ffcc22 	bl	984 <_sbrk>
    d900:	b100041f 	cmn	x0, #0x1
    d904:	54000080 	b.eq	d914 <_sbrk_r+0x34>  // b.none
    d908:	a94153f3 	ldp	x19, x20, [sp, #16]
    d90c:	a8c27bfd 	ldp	x29, x30, [sp], #32
    d910:	d65f03c0 	ret
    d914:	b9443a81 	ldr	w1, [x20, #1080]
    d918:	34ffff81 	cbz	w1, d908 <_sbrk_r+0x28>
    d91c:	b9000261 	str	w1, [x19]
    d920:	a94153f3 	ldp	x19, x20, [sp, #16]
    d924:	a8c27bfd 	ldp	x29, x30, [sp], #32
    d928:	d65f03c0 	ret
	...

000000000000d940 <strncmp>:
    d940:	d503245f 	bti	c
    d944:	b4000d42 	cbz	x2, daec <strncmp+0x1ac>
    d948:	ca010008 	eor	x8, x0, x1
    d94c:	b200c3eb 	mov	x11, #0x101010101010101     	// #72340172838076673
    d950:	f240091f 	tst	x8, #0x7
    d954:	9240080d 	and	x13, x0, #0x7
    d958:	540004c1 	b.ne	d9f0 <strncmp+0xb0>  // b.any
    d95c:	b500030d 	cbnz	x13, d9bc <strncmp+0x7c>
    d960:	f8408403 	ldr	x3, [x0], #8
    d964:	f8408424 	ldr	x4, [x1], #8
    d968:	f1002042 	subs	x2, x2, #0x8
    d96c:	cb0b0068 	sub	x8, x3, x11
    d970:	b200d869 	orr	x9, x3, #0x7f7f7f7f7f7f7f7f
    d974:	ca040066 	eor	x6, x3, x4
    d978:	da9f80ce 	csinv	x14, x6, xzr, hi	// hi = pmore
    d97c:	ea290105 	bics	x5, x8, x9
    d980:	fa4009c0 	ccmp	x14, #0x0, #0x0, eq	// eq = none
    d984:	54fffee0 	b.eq	d960 <strncmp+0x20>  // b.none
    d988:	aa0500c7 	orr	x7, x6, x5
    d98c:	91002042 	add	x2, x2, #0x8
    d990:	dac00ce7 	rev	x7, x7
    d994:	dac00c63 	rev	x3, x3
    d998:	dac010ec 	clz	x12, x7
    d99c:	dac00c84 	rev	x4, x4
    d9a0:	9acc2063 	lsl	x3, x3, x12
    d9a4:	eb4c0c5f 	cmp	x2, x12, lsr #3
    d9a8:	9acc2084 	lsl	x4, x4, x12
    d9ac:	d378fc63 	lsr	x3, x3, #56
    d9b0:	cb44e060 	sub	x0, x3, x4, lsr #56
    d9b4:	9a9f8000 	csel	x0, x0, xzr, hi	// hi = pmore
    d9b8:	d65f03c0 	ret
    d9bc:	927df000 	and	x0, x0, #0xfffffffffffffff8
    d9c0:	927df021 	and	x1, x1, #0xfffffffffffffff8
    d9c4:	f8408403 	ldr	x3, [x0], #8
    d9c8:	cb0d0fea 	neg	x10, x13, lsl #3
    d9cc:	f8408424 	ldr	x4, [x1], #8
    d9d0:	92800009 	mov	x9, #0xffffffffffffffff    	// #-1
    d9d4:	9aca2529 	lsr	x9, x9, x10
    d9d8:	ab0d0042 	adds	x2, x2, x13
    d9dc:	da9f3042 	csinv	x2, x2, xzr, cc	// cc = lo, ul, last
    d9e0:	aa090063 	orr	x3, x3, x9
    d9e4:	aa090084 	orr	x4, x4, x9
    d9e8:	17ffffe0 	b	d968 <strncmp+0x28>
    d9ec:	d503201f 	nop
    d9f0:	f100405f 	cmp	x2, #0x10
    d9f4:	54000122 	b.cs	da18 <strncmp+0xd8>  // b.hs, b.nlast
    d9f8:	38401403 	ldrb	w3, [x0], #1
    d9fc:	38401424 	ldrb	w4, [x1], #1
    da00:	f1000442 	subs	x2, x2, #0x1
    da04:	7a418860 	ccmp	w3, #0x1, #0x0, hi	// hi = pmore
    da08:	7a442060 	ccmp	w3, w4, #0x0, cs	// cs = hs, nlast
    da0c:	54ffff60 	b.eq	d9f8 <strncmp+0xb8>  // b.none
    da10:	cb040060 	sub	x0, x3, x4
    da14:	d65f03c0 	ret
    da18:	b400016d 	cbz	x13, da44 <strncmp+0x104>
    da1c:	cb0d03ed 	neg	x13, x13
    da20:	924009ad 	and	x13, x13, #0x7
    da24:	cb0d0042 	sub	x2, x2, x13
    da28:	38401403 	ldrb	w3, [x0], #1
    da2c:	38401424 	ldrb	w4, [x1], #1
    da30:	7100047f 	cmp	w3, #0x1
    da34:	7a442060 	ccmp	w3, w4, #0x0, cs	// cs = hs, nlast
    da38:	54fffec1 	b.ne	da10 <strncmp+0xd0>  // b.any
    da3c:	f10005ad 	subs	x13, x13, #0x1
    da40:	54ffff48 	b.hi	da28 <strncmp+0xe8>  // b.pmore
    da44:	d37df02c 	lsl	x12, x1, #3
    da48:	927cec21 	and	x1, x1, #0xfffffffffffffff0
    da4c:	9280000d 	mov	x13, #0xffffffffffffffff    	// #-1
    da50:	cb0c03ef 	neg	x15, x12
    da54:	f8408403 	ldr	x3, [x0], #8
    da58:	a8c12428 	ldp	x8, x9, [x1], #16
    da5c:	9acf21ad 	lsl	x13, x13, x15
    da60:	924015ef 	and	x15, x15, #0x3f
    da64:	373001ac 	tbnz	w12, #6, da98 <strncmp+0x158>
    da68:	9acc2504 	lsr	x4, x8, x12
    da6c:	9acf2128 	lsl	x8, x9, x15
    da70:	f1002042 	subs	x2, x2, #0x8
    da74:	aa080084 	orr	x4, x4, x8
    da78:	cb0b0065 	sub	x5, x3, x11
    da7c:	ca040066 	eor	x6, x3, x4
    da80:	b200d86a 	orr	x10, x3, #0x7f7f7f7f7f7f7f7f
    da84:	da9f80ce 	csinv	x14, x6, xzr, hi	// hi = pmore
    da88:	8a2a00a5 	bic	x5, x5, x10
    da8c:	aa0501ca 	orr	x10, x14, x5
    da90:	b5fff7ca 	cbnz	x10, d988 <strncmp+0x48>
    da94:	f8408403 	ldr	x3, [x0], #8
    da98:	9acc2524 	lsr	x4, x9, x12
    da9c:	cb0b0065 	sub	x5, x3, x11
    daa0:	b200d86a 	orr	x10, x3, #0x7f7f7f7f7f7f7f7f
    daa4:	ca030086 	eor	x6, x4, x3
    daa8:	8a2a00a5 	bic	x5, x5, x10
    daac:	eb4f0c5f 	cmp	x2, x15, lsr #3
    dab0:	aa0500c7 	orr	x7, x6, x5
    dab4:	8a2d00e7 	bic	x7, x7, x13
    dab8:	da9f80ea 	csinv	x10, x7, xzr, hi	// hi = pmore
    dabc:	b5fff6aa 	cbnz	x10, d990 <strncmp+0x50>
    dac0:	a8c12428 	ldp	x8, x9, [x1], #16
    dac4:	f100205f 	cmp	x2, #0x8
    dac8:	9acf2104 	lsl	x4, x8, x15
    dacc:	ca030086 	eor	x6, x4, x3
    dad0:	aa0500c7 	orr	x7, x6, x5
    dad4:	8a0d00e7 	and	x7, x7, x13
    dad8:	da9f80ea 	csinv	x10, x7, xzr, hi	// hi = pmore
    dadc:	b5fff5aa 	cbnz	x10, d990 <strncmp+0x50>
    dae0:	f8408403 	ldr	x3, [x0], #8
    dae4:	d1002042 	sub	x2, x2, #0x8
    dae8:	17ffffe0 	b	da68 <strncmp+0x128>
    daec:	d2800000 	mov	x0, #0x0                   	// #0
    daf0:	d65f03c0 	ret
	...

000000000000db00 <__assert_func>:
    db00:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    db04:	90000024 	adrp	x4, 11000 <categories+0x50>
    db08:	aa0303e5 	mov	x5, x3
    db0c:	910003fd 	mov	x29, sp
    db10:	aa0003e3 	mov	x3, x0
    db14:	f9427087 	ldr	x7, [x4, #1248]
    db18:	aa0203e6 	mov	x6, x2
    db1c:	2a0103e4 	mov	w4, w1
    db20:	aa0503e2 	mov	x2, x5
    db24:	f9400ce0 	ldr	x0, [x7, #24]
    db28:	b40000e6 	cbz	x6, db44 <__assert_func+0x44>
    db2c:	f0000005 	adrp	x5, 10000 <_raise_r+0x40>
    db30:	912e60a5 	add	x5, x5, #0xb98
    db34:	f0000001 	adrp	x1, 10000 <_raise_r+0x40>
    db38:	912ea021 	add	x1, x1, #0xba8
    db3c:	940000e9 	bl	dee0 <fiprintf>
    db40:	940008d0 	bl	fe80 <abort>
    db44:	f0000005 	adrp	x5, 10000 <_raise_r+0x40>
    db48:	9129a0a5 	add	x5, x5, #0xa68
    db4c:	aa0503e6 	mov	x6, x5
    db50:	17fffff9 	b	db34 <__assert_func+0x34>
	...

000000000000db60 <__assert>:
    db60:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    db64:	aa0203e3 	mov	x3, x2
    db68:	d2800002 	mov	x2, #0x0                   	// #0
    db6c:	910003fd 	mov	x29, sp
    db70:	97ffffe4 	bl	db00 <__assert_func>
	...

000000000000db80 <_calloc_r>:
    db80:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    db84:	9bc27c23 	umulh	x3, x1, x2
    db88:	9b027c21 	mul	x1, x1, x2
    db8c:	910003fd 	mov	x29, sp
    db90:	f9000bf3 	str	x19, [sp, #16]
    db94:	b5000463 	cbnz	x3, dc20 <_calloc_r+0xa0>
    db98:	97fff1e2 	bl	a320 <_malloc_r>
    db9c:	aa0003f3 	mov	x19, x0
    dba0:	b4000460 	cbz	x0, dc2c <_calloc_r+0xac>
    dba4:	f85f8002 	ldur	x2, [x0, #-8]
    dba8:	927ef442 	and	x2, x2, #0xfffffffffffffffc
    dbac:	d1002042 	sub	x2, x2, #0x8
    dbb0:	f101205f 	cmp	x2, #0x48
    dbb4:	540001c8 	b.hi	dbec <_calloc_r+0x6c>  // b.pmore
    dbb8:	f1009c5f 	cmp	x2, #0x27
    dbbc:	540000c9 	b.ls	dbd4 <_calloc_r+0x54>  // b.plast
    dbc0:	4f00041f 	movi	v31.4s, #0x0
    dbc4:	91004000 	add	x0, x0, #0x10
    dbc8:	3c9f001f 	stur	q31, [x0, #-16]
    dbcc:	f100dc5f 	cmp	x2, #0x37
    dbd0:	540001a8 	b.hi	dc04 <_calloc_r+0x84>  // b.pmore
    dbd4:	a9007c1f 	stp	xzr, xzr, [x0]
    dbd8:	f900081f 	str	xzr, [x0, #16]
    dbdc:	aa1303e0 	mov	x0, x19
    dbe0:	f9400bf3 	ldr	x19, [sp, #16]
    dbe4:	a8c27bfd 	ldp	x29, x30, [sp], #32
    dbe8:	d65f03c0 	ret
    dbec:	52800001 	mov	w1, #0x0                   	// #0
    dbf0:	97ffd1f4 	bl	23c0 <memset>
    dbf4:	aa1303e0 	mov	x0, x19
    dbf8:	f9400bf3 	ldr	x19, [sp, #16]
    dbfc:	a8c27bfd 	ldp	x29, x30, [sp], #32
    dc00:	d65f03c0 	ret
    dc04:	3d80067f 	str	q31, [x19, #16]
    dc08:	91008260 	add	x0, x19, #0x20
    dc0c:	f101205f 	cmp	x2, #0x48
    dc10:	54fffe21 	b.ne	dbd4 <_calloc_r+0x54>  // b.any
    dc14:	9100c260 	add	x0, x19, #0x30
    dc18:	3d800a7f 	str	q31, [x19, #32]
    dc1c:	17ffffee 	b	dbd4 <_calloc_r+0x54>
    dc20:	97ffd188 	bl	2240 <__errno>
    dc24:	52800181 	mov	w1, #0xc                   	// #12
    dc28:	b9000001 	str	w1, [x0]
    dc2c:	d2800013 	mov	x19, #0x0                   	// #0
    dc30:	aa1303e0 	mov	x0, x19
    dc34:	f9400bf3 	ldr	x19, [sp, #16]
    dc38:	a8c27bfd 	ldp	x29, x30, [sp], #32
    dc3c:	d65f03c0 	ret

000000000000dc40 <__env_lock>:
    dc40:	f0001f80 	adrp	x0, 400000 <__lock___arc4random_mutex>
    dc44:	91006000 	add	x0, x0, #0x18
    dc48:	17ffd1ae 	b	2300 <__retarget_lock_acquire_recursive>
	...

000000000000dc60 <__env_unlock>:
    dc60:	f0001f80 	adrp	x0, 400000 <__lock___arc4random_mutex>
    dc64:	91006000 	add	x0, x0, #0x18
    dc68:	17ffd1c6 	b	2380 <__retarget_lock_release_recursive>
	...

000000000000dc80 <_wcsnrtombs_l>:
    dc80:	a9b87bfd 	stp	x29, x30, [sp, #-128]!
    dc84:	f10000bf 	cmp	x5, #0x0
    dc88:	910003fd 	mov	x29, sp
    dc8c:	a90153f3 	stp	x19, x20, [sp, #16]
    dc90:	aa0103f3 	mov	x19, x1
    dc94:	aa0603f4 	mov	x20, x6
    dc98:	a9025bf5 	stp	x21, x22, [sp, #32]
    dc9c:	aa0103f5 	mov	x21, x1
    dca0:	9101c3f6 	add	x22, sp, #0x70
    dca4:	a90363f7 	stp	x23, x24, [sp, #48]
    dca8:	aa0303f7 	mov	x23, x3
    dcac:	d2800018 	mov	x24, #0x0                   	// #0
    dcb0:	a9046bf9 	stp	x25, x26, [sp, #64]
    dcb4:	a90573fb 	stp	x27, x28, [sp, #80]
    dcb8:	aa0203fc 	mov	x28, x2
    dcbc:	f90033e0 	str	x0, [sp, #96]
    dcc0:	91051000 	add	x0, x0, #0x144
    dcc4:	9a85001b 	csel	x27, x0, x5, eq	// eq = none
    dcc8:	f100003f 	cmp	x1, #0x0
    dccc:	f940005a 	ldr	x26, [x2]
    dcd0:	da9f1099 	csinv	x25, x4, xzr, ne	// ne = any
    dcd4:	14000005 	b	dce8 <_wcsnrtombs_l+0x68>
    dcd8:	b8404740 	ldr	w0, [x26], #4
    dcdc:	d10006f7 	sub	x23, x23, #0x1
    dce0:	340004e0 	cbz	w0, dd7c <_wcsnrtombs_l+0xfc>
    dce4:	aa0303f8 	mov	x24, x3
    dce8:	eb18033f 	cmp	x25, x24
    dcec:	54000509 	b.ls	dd8c <_wcsnrtombs_l+0x10c>  // b.plast
    dcf0:	b40004f7 	cbz	x23, dd8c <_wcsnrtombs_l+0x10c>
    dcf4:	f9400360 	ldr	x0, [x27]
    dcf8:	f90037e0 	str	x0, [sp, #104]
    dcfc:	f94033e0 	ldr	x0, [sp, #96]
    dd00:	aa1b03e3 	mov	x3, x27
    dd04:	f940e685 	ldr	x5, [x20, #456]
    dd08:	aa1603e1 	mov	x1, x22
    dd0c:	b9400342 	ldr	w2, [x26]
    dd10:	d63f00a0 	blr	x5
    dd14:	3100041f 	cmn	w0, #0x1
    dd18:	540004a0 	b.eq	ddac <_wcsnrtombs_l+0x12c>  // b.none
    dd1c:	93407c0a 	sxtw	x10, w0
    dd20:	8b180143 	add	x3, x10, x24
    dd24:	eb19007f 	cmp	x3, x25
    dd28:	540005c8 	b.hi	dde0 <_wcsnrtombs_l+0x160>  // b.pmore
    dd2c:	b4fffd73 	cbz	x19, dcd8 <_wcsnrtombs_l+0x58>
    dd30:	7100001f 	cmp	w0, #0x0
    dd34:	5400018d 	b.le	dd64 <_wcsnrtombs_l+0xe4>
    dd38:	d10006a1 	sub	x1, x21, #0x1
    dd3c:	d2800027 	mov	x7, #0x1                   	// #1
    dd40:	8b0702c9 	add	x9, x22, x7
    dd44:	eb07015f 	cmp	x10, x7
    dd48:	385ff129 	ldurb	w9, [x9, #-1]
    dd4c:	38276829 	strb	w9, [x1, x7]
    dd50:	910004e7 	add	x7, x7, #0x1
    dd54:	54ffff61 	b.ne	dd40 <_wcsnrtombs_l+0xc0>  // b.any
    dd58:	910006b5 	add	x21, x21, #0x1
    dd5c:	51000400 	sub	w0, w0, #0x1
    dd60:	8b0002b5 	add	x21, x21, x0
    dd64:	f9400380 	ldr	x0, [x28]
    dd68:	d10006f7 	sub	x23, x23, #0x1
    dd6c:	91001000 	add	x0, x0, #0x4
    dd70:	f9000380 	str	x0, [x28]
    dd74:	b8404740 	ldr	w0, [x26], #4
    dd78:	35fffb60 	cbnz	w0, dce4 <_wcsnrtombs_l+0x64>
    dd7c:	b4000053 	cbz	x19, dd84 <_wcsnrtombs_l+0x104>
    dd80:	f900039f 	str	xzr, [x28]
    dd84:	d1000478 	sub	x24, x3, #0x1
    dd88:	b900037f 	str	wzr, [x27]
    dd8c:	a94153f3 	ldp	x19, x20, [sp, #16]
    dd90:	aa1803e0 	mov	x0, x24
    dd94:	a9425bf5 	ldp	x21, x22, [sp, #32]
    dd98:	a94363f7 	ldp	x23, x24, [sp, #48]
    dd9c:	a9446bf9 	ldp	x25, x26, [sp, #64]
    dda0:	a94573fb 	ldp	x27, x28, [sp, #80]
    dda4:	a8c87bfd 	ldp	x29, x30, [sp], #128
    dda8:	d65f03c0 	ret
    ddac:	f94033e1 	ldr	x1, [sp, #96]
    ddb0:	52801140 	mov	w0, #0x8a                  	// #138
    ddb4:	92800018 	mov	x24, #0xffffffffffffffff    	// #-1
    ddb8:	b9000020 	str	w0, [x1]
    ddbc:	aa1803e0 	mov	x0, x24
    ddc0:	b900037f 	str	wzr, [x27]
    ddc4:	a94153f3 	ldp	x19, x20, [sp, #16]
    ddc8:	a9425bf5 	ldp	x21, x22, [sp, #32]
    ddcc:	a94363f7 	ldp	x23, x24, [sp, #48]
    ddd0:	a9446bf9 	ldp	x25, x26, [sp, #64]
    ddd4:	a94573fb 	ldp	x27, x28, [sp, #80]
    ddd8:	a8c87bfd 	ldp	x29, x30, [sp], #128
    dddc:	d65f03c0 	ret
    dde0:	f94037e0 	ldr	x0, [sp, #104]
    dde4:	f9000360 	str	x0, [x27]
    dde8:	aa1803e0 	mov	x0, x24
    ddec:	a94153f3 	ldp	x19, x20, [sp, #16]
    ddf0:	a9425bf5 	ldp	x21, x22, [sp, #32]
    ddf4:	a94363f7 	ldp	x23, x24, [sp, #48]
    ddf8:	a9446bf9 	ldp	x25, x26, [sp, #64]
    ddfc:	a94573fb 	ldp	x27, x28, [sp, #80]
    de00:	a8c87bfd 	ldp	x29, x30, [sp], #128
    de04:	d65f03c0 	ret
	...

000000000000de20 <_wcsnrtombs_r>:
    de20:	90000020 	adrp	x0, 11000 <categories+0x50>
    de24:	90000026 	adrp	x6, 11000 <categories+0x50>
    de28:	911d00c6 	add	x6, x6, #0x740
    de2c:	f9427000 	ldr	x0, [x0, #1248]
    de30:	17ffff94 	b	dc80 <_wcsnrtombs_l>
	...

000000000000de40 <wcsnrtombs>:
    de40:	90000026 	adrp	x6, 11000 <categories+0x50>
    de44:	aa0003e8 	mov	x8, x0
    de48:	aa0103e7 	mov	x7, x1
    de4c:	aa0203e5 	mov	x5, x2
    de50:	f94270c0 	ldr	x0, [x6, #1248]
    de54:	aa0303e6 	mov	x6, x3
    de58:	aa0803e1 	mov	x1, x8
    de5c:	aa0503e3 	mov	x3, x5
    de60:	aa0703e2 	mov	x2, x7
    de64:	aa0403e5 	mov	x5, x4
    de68:	aa0603e4 	mov	x4, x6
    de6c:	90000026 	adrp	x6, 11000 <categories+0x50>
    de70:	911d00c6 	add	x6, x6, #0x740
    de74:	17ffff83 	b	dc80 <_wcsnrtombs_l>
	...

000000000000de80 <_fiprintf_r>:
    de80:	a9b07bfd 	stp	x29, x30, [sp, #-256]!
    de84:	128004e9 	mov	w9, #0xffffffd8            	// #-40
    de88:	12800fe8 	mov	w8, #0xffffff80            	// #-128
    de8c:	910003fd 	mov	x29, sp
    de90:	910343ea 	add	x10, sp, #0xd0
    de94:	910403eb 	add	x11, sp, #0x100
    de98:	a9032feb 	stp	x11, x11, [sp, #48]
    de9c:	f90023ea 	str	x10, [sp, #64]
    dea0:	290923e9 	stp	w9, w8, [sp, #72]
    dea4:	ad0287e0 	stp	q0, q1, [sp, #80]
    dea8:	ad41fffe 	ldp	q30, q31, [sp, #48]
    deac:	ad038fe2 	stp	q2, q3, [sp, #112]
    deb0:	ad0497e4 	stp	q4, q5, [sp, #144]
    deb4:	ad00fffe 	stp	q30, q31, [sp, #16]
    deb8:	ad059fe6 	stp	q6, q7, [sp, #176]
    debc:	a90d93e3 	stp	x3, x4, [sp, #216]
    dec0:	910043e3 	add	x3, sp, #0x10
    dec4:	a90e9be5 	stp	x5, x6, [sp, #232]
    dec8:	f9007fe7 	str	x7, [sp, #248]
    decc:	94000025 	bl	df60 <_vfiprintf_r>
    ded0:	a8d07bfd 	ldp	x29, x30, [sp], #256
    ded4:	d65f03c0 	ret
	...

000000000000dee0 <fiprintf>:
    dee0:	a9b07bfd 	stp	x29, x30, [sp, #-256]!
    dee4:	128005eb 	mov	w11, #0xffffffd0            	// #-48
    dee8:	12800fea 	mov	w10, #0xffffff80            	// #-128
    deec:	910003fd 	mov	x29, sp
    def0:	910403ec 	add	x12, sp, #0x100
    def4:	910343e8 	add	x8, sp, #0xd0
    def8:	90000029 	adrp	x9, 11000 <categories+0x50>
    defc:	a90333ec 	stp	x12, x12, [sp, #48]
    df00:	f90023e8 	str	x8, [sp, #64]
    df04:	aa0103e8 	mov	x8, x1
    df08:	29092beb 	stp	w11, w10, [sp, #72]
    df0c:	aa0003e1 	mov	x1, x0
    df10:	f9427120 	ldr	x0, [x9, #1248]
    df14:	ad0287e0 	stp	q0, q1, [sp, #80]
    df18:	ad41fffe 	ldp	q30, q31, [sp, #48]
    df1c:	ad038fe2 	stp	q2, q3, [sp, #112]
    df20:	ad0497e4 	stp	q4, q5, [sp, #144]
    df24:	ad00fffe 	stp	q30, q31, [sp, #16]
    df28:	ad059fe6 	stp	q6, q7, [sp, #176]
    df2c:	a90d0fe2 	stp	x2, x3, [sp, #208]
    df30:	910043e3 	add	x3, sp, #0x10
    df34:	aa0803e2 	mov	x2, x8
    df38:	a90e17e4 	stp	x4, x5, [sp, #224]
    df3c:	a90f1fe6 	stp	x6, x7, [sp, #240]
    df40:	94000008 	bl	df60 <_vfiprintf_r>
    df44:	a8d07bfd 	ldp	x29, x30, [sp], #256
    df48:	d65f03c0 	ret
	...

000000000000df60 <_vfiprintf_r>:
    df60:	d10843ff 	sub	sp, sp, #0x210
    df64:	a9007bfd 	stp	x29, x30, [sp]
    df68:	910003fd 	mov	x29, sp
    df6c:	a90153f3 	stp	x19, x20, [sp, #16]
    df70:	aa0003f3 	mov	x19, x0
    df74:	aa0303f4 	mov	x20, x3
    df78:	a9025bf5 	stp	x21, x22, [sp, #32]
    df7c:	aa0103f6 	mov	x22, x1
    df80:	a90363f7 	stp	x23, x24, [sp, #48]
    df84:	a9046bf9 	stp	x25, x26, [sp, #64]
    df88:	a90573fb 	stp	x27, x28, [sp, #80]
    df8c:	aa0203fb 	mov	x27, x2
    df90:	d2800102 	mov	x2, #0x8                   	// #8
    df94:	a9400078 	ldp	x24, x0, [x3]
    df98:	f9003fe0 	str	x0, [sp, #120]
    df9c:	b9401861 	ldr	w1, [x3, #24]
    dfa0:	9103e3e0 	add	x0, sp, #0xf8
    dfa4:	b90067e1 	str	w1, [sp, #100]
    dfa8:	52800001 	mov	w1, #0x0                   	// #0
    dfac:	97ffd105 	bl	23c0 <memset>
    dfb0:	b4000073 	cbz	x19, dfbc <_vfiprintf_r+0x5c>
    dfb4:	f9402660 	ldr	x0, [x19, #72]
    dfb8:	b400a460 	cbz	x0, f444 <_vfiprintf_r+0x14e4>
    dfbc:	b940b2c1 	ldr	w1, [x22, #176]
    dfc0:	79c022c0 	ldrsh	w0, [x22, #16]
    dfc4:	36004701 	tbz	w1, #0, e8a4 <_vfiprintf_r+0x944>
    dfc8:	37687e60 	tbnz	w0, #13, ef94 <_vfiprintf_r+0x1034>
    dfcc:	32130002 	orr	w2, w0, #0x2000
    dfd0:	12127821 	and	w1, w1, #0xffffdfff
    dfd4:	2a0203e0 	mov	w0, w2
    dfd8:	790022c2 	strh	w2, [x22, #16]
    dfdc:	b900b2c1 	str	w1, [x22, #176]
    dfe0:	36180520 	tbz	w0, #3, e084 <_vfiprintf_r+0x124>
    dfe4:	f9400ec1 	ldr	x1, [x22, #24]
    dfe8:	b40004e1 	cbz	x1, e084 <_vfiprintf_r+0x124>
    dfec:	52800341 	mov	w1, #0x1a                  	// #26
    dff0:	0a010001 	and	w1, w0, w1
    dff4:	7100283f 	cmp	w1, #0xa
    dff8:	54000580 	b.eq	e0a8 <_vfiprintf_r+0x148>  // b.none
    dffc:	910643f7 	add	x23, sp, #0x190
    e000:	f0000014 	adrp	x20, 11000 <categories+0x50>
    e004:	aa1703fc 	mov	x28, x23
    e008:	911d0294 	add	x20, x20, #0x740
    e00c:	aa1b03fa 	mov	x26, x27
    e010:	f0000000 	adrp	x0, 11000 <categories+0x50>
    e014:	52800019 	mov	w25, #0x0                   	// #0
    e018:	910c1000 	add	x0, x0, #0x304
    e01c:	f9003be0 	str	x0, [sp, #112]
    e020:	a90a7fff 	stp	xzr, xzr, [sp, #160]
    e024:	f9005bff 	str	xzr, [sp, #176]
    e028:	f9008bf7 	str	x23, [sp, #272]
    e02c:	b9011bff 	str	wzr, [sp, #280]
    e030:	f90093ff 	str	xzr, [sp, #288]
    e034:	aa1a03fb 	mov	x27, x26
    e038:	d503201f 	nop
    e03c:	d503201f 	nop
    e040:	f940ea95 	ldr	x21, [x20, #464]
    e044:	97ffe7a7 	bl	7ee0 <__locale_mb_cur_max>
    e048:	9103e3e4 	add	x4, sp, #0xf8
    e04c:	93407c03 	sxtw	x3, w0
    e050:	aa1b03e2 	mov	x2, x27
    e054:	9103d3e1 	add	x1, sp, #0xf4
    e058:	aa1303e0 	mov	x0, x19
    e05c:	d63f02a0 	blr	x21
    e060:	7100001f 	cmp	w0, #0x0
    e064:	340004e0 	cbz	w0, e100 <_vfiprintf_r+0x1a0>
    e068:	540003eb 	b.lt	e0e4 <_vfiprintf_r+0x184>  // b.tstop
    e06c:	b940f7e1 	ldr	w1, [sp, #244]
    e070:	7100943f 	cmp	w1, #0x25
    e074:	540023e0 	b.eq	e4f0 <_vfiprintf_r+0x590>  // b.none
    e078:	93407c00 	sxtw	x0, w0
    e07c:	8b00037b 	add	x27, x27, x0
    e080:	17fffff0 	b	e040 <_vfiprintf_r+0xe0>
    e084:	aa1603e1 	mov	x1, x22
    e088:	aa1303e0 	mov	x0, x19
    e08c:	97ffe3d5 	bl	6fe0 <__swsetup_r>
    e090:	3500dd60 	cbnz	w0, fc3c <_vfiprintf_r+0x1cdc>
    e094:	79c022c0 	ldrsh	w0, [x22, #16]
    e098:	52800341 	mov	w1, #0x1a                  	// #26
    e09c:	0a010001 	and	w1, w0, w1
    e0a0:	7100283f 	cmp	w1, #0xa
    e0a4:	54fffac1 	b.ne	dffc <_vfiprintf_r+0x9c>  // b.any
    e0a8:	79c026c1 	ldrsh	w1, [x22, #18]
    e0ac:	37fffa81 	tbnz	w1, #31, dffc <_vfiprintf_r+0x9c>
    e0b0:	b940b2c1 	ldr	w1, [x22, #176]
    e0b4:	37000041 	tbnz	w1, #0, e0bc <_vfiprintf_r+0x15c>
    e0b8:	3648bce0 	tbz	w0, #9, f854 <_vfiprintf_r+0x18f4>
    e0bc:	ad407e9e 	ldp	q30, q31, [x20]
    e0c0:	910303e3 	add	x3, sp, #0xc0
    e0c4:	aa1b03e2 	mov	x2, x27
    e0c8:	aa1603e1 	mov	x1, x22
    e0cc:	aa1303e0 	mov	x0, x19
    e0d0:	3d8033fe 	str	q30, [sp, #192]
    e0d4:	3d80047f 	str	q31, [x3, #16]
    e0d8:	9400072a 	bl	fd80 <__sbprintf>
    e0dc:	2a0003f9 	mov	w25, w0
    e0e0:	14000162 	b	e668 <_vfiprintf_r+0x708>
    e0e4:	9103e3e0 	add	x0, sp, #0xf8
    e0e8:	d2800102 	mov	x2, #0x8                   	// #8
    e0ec:	52800001 	mov	w1, #0x0                   	// #0
    e0f0:	97ffd0b4 	bl	23c0 <memset>
    e0f4:	d2800020 	mov	x0, #0x1                   	// #1
    e0f8:	8b00037b 	add	x27, x27, x0
    e0fc:	17ffffd1 	b	e040 <_vfiprintf_r+0xe0>
    e100:	2a0003f5 	mov	w21, w0
    e104:	cb1a0360 	sub	x0, x27, x26
    e108:	2a0003e3 	mov	w3, w0
    e10c:	34009b40 	cbz	w0, f474 <_vfiprintf_r+0x1514>
    e110:	f94093e2 	ldr	x2, [sp, #288]
    e114:	93407c61 	sxtw	x1, w3
    e118:	b9411be0 	ldr	w0, [sp, #280]
    e11c:	9100439c 	add	x28, x28, #0x10
    e120:	8b010042 	add	x2, x2, x1
    e124:	f90093e2 	str	x2, [sp, #288]
    e128:	11000400 	add	w0, w0, #0x1
    e12c:	b9011be0 	str	w0, [sp, #280]
    e130:	a93f079a 	stp	x26, x1, [x28, #-16]
    e134:	71001c1f 	cmp	w0, #0x7
    e138:	54002aac 	b.gt	e68c <_vfiprintf_r+0x72c>
    e13c:	0b030339 	add	w25, w25, w3
    e140:	340099b5 	cbz	w21, f474 <_vfiprintf_r+0x1514>
    e144:	52800007 	mov	w7, #0x0                   	// #0
    e148:	2a0703f5 	mov	w21, w7
    e14c:	39400760 	ldrb	w0, [x27, #1]
    e150:	9100077a 	add	x26, x27, #0x1
    e154:	52800006 	mov	w6, #0x0                   	// #0
    e158:	1280001b 	mov	w27, #0xffffffff            	// #-1
    e15c:	3903bfff 	strb	wzr, [sp, #239]
    e160:	9100075a 	add	x26, x26, #0x1
    e164:	51008001 	sub	w1, w0, #0x20
    e168:	7101683f 	cmp	w1, #0x5a
    e16c:	540000c8 	b.hi	e184 <_vfiprintf_r+0x224>  // b.pmore
    e170:	f9403be2 	ldr	x2, [sp, #112]
    e174:	78615841 	ldrh	w1, [x2, w1, uxtw #1]
    e178:	10000062 	adr	x2, e184 <_vfiprintf_r+0x224>
    e17c:	8b21a841 	add	x1, x2, w1, sxth #2
    e180:	d61f0020 	br	x1
    e184:	2a1503e7 	mov	w7, w21
    e188:	34009760 	cbz	w0, f474 <_vfiprintf_r+0x1514>
    e18c:	52800029 	mov	w9, #0x1                   	// #1
    e190:	9104a3e8 	add	x8, sp, #0x128
    e194:	2a0903f5 	mov	w21, w9
    e198:	5280001b 	mov	w27, #0x0                   	// #0
    e19c:	f90037ff 	str	xzr, [sp, #104]
    e1a0:	3903bfff 	strb	wzr, [sp, #239]
    e1a4:	3904a3e0 	strb	w0, [sp, #296]
    e1a8:	f94093e1 	ldr	x1, [sp, #288]
    e1ac:	5280108b 	mov	w11, #0x84                  	// #132
    e1b0:	b9411be0 	ldr	w0, [sp, #280]
    e1b4:	6a0b00cb 	ands	w11, w6, w11
    e1b8:	aa0103e4 	mov	x4, x1
    e1bc:	2a0003e2 	mov	w2, w0
    e1c0:	540006c0 	b.eq	e298 <_vfiprintf_r+0x338>  // b.none
    e1c4:	3943bfe2 	ldrb	w2, [sp, #239]
    e1c8:	35000722 	cbnz	w2, e2ac <_vfiprintf_r+0x34c>
    e1cc:	7102017f 	cmp	w11, #0x80
    e1d0:	54000c80 	b.eq	e360 <_vfiprintf_r+0x400>  // b.none
    e1d4:	4b09037b 	sub	w27, w27, w9
    e1d8:	7100037f 	cmp	w27, #0x0
    e1dc:	5400194c 	b.gt	e504 <_vfiprintf_r+0x5a4>
    e1e0:	93407d29 	sxtw	x9, w9
    e1e4:	11000400 	add	w0, w0, #0x1
    e1e8:	8b010121 	add	x1, x9, x1
    e1ec:	b9011be0 	str	w0, [sp, #280]
    e1f0:	f90093e1 	str	x1, [sp, #288]
    e1f4:	9100439c 	add	x28, x28, #0x10
    e1f8:	a93f2788 	stp	x8, x9, [x28, #-16]
    e1fc:	71001c1f 	cmp	w0, #0x7
    e200:	5400034c 	b.gt	e268 <_vfiprintf_r+0x308>
    e204:	36100086 	tbz	w6, #2, e214 <_vfiprintf_r+0x2b4>
    e208:	4b1500fb 	sub	w27, w7, w21
    e20c:	7100037f 	cmp	w27, #0x0
    e210:	54002d4c 	b.gt	e7b8 <_vfiprintf_r+0x858>
    e214:	6b1500ff 	cmp	w7, w21
    e218:	1a95a0e3 	csel	w3, w7, w21, ge	// ge = tcont
    e21c:	0b030339 	add	w25, w25, w3
    e220:	b5002081 	cbnz	x1, e630 <_vfiprintf_r+0x6d0>
    e224:	f94037e0 	ldr	x0, [sp, #104]
    e228:	b9011bff 	str	wzr, [sp, #280]
    e22c:	b4000080 	cbz	x0, e23c <_vfiprintf_r+0x2dc>
    e230:	f94037e1 	ldr	x1, [sp, #104]
    e234:	aa1303e0 	mov	x0, x19
    e238:	97ffef3a 	bl	9f20 <_free_r>
    e23c:	aa1703fc 	mov	x28, x23
    e240:	17ffff7d 	b	e034 <_vfiprintf_r+0xd4>
    e244:	5100c001 	sub	w1, w0, #0x30
    e248:	52800015 	mov	w21, #0x0                   	// #0
    e24c:	38401740 	ldrb	w0, [x26], #1
    e250:	0b150aa7 	add	w7, w21, w21, lsl #2
    e254:	0b070435 	add	w21, w1, w7, lsl #1
    e258:	5100c001 	sub	w1, w0, #0x30
    e25c:	7100243f 	cmp	w1, #0x9
    e260:	54ffff69 	b.ls	e24c <_vfiprintf_r+0x2ec>  // b.plast
    e264:	17ffffc0 	b	e164 <_vfiprintf_r+0x204>
    e268:	910443e2 	add	x2, sp, #0x110
    e26c:	aa1603e1 	mov	x1, x22
    e270:	aa1303e0 	mov	x0, x19
    e274:	b90083e7 	str	w7, [sp, #128]
    e278:	b9008be6 	str	w6, [sp, #136]
    e27c:	97ffdf71 	bl	6040 <__sprint_r>
    e280:	35001e20 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e284:	f94093e1 	ldr	x1, [sp, #288]
    e288:	aa1703fc 	mov	x28, x23
    e28c:	b94083e7 	ldr	w7, [sp, #128]
    e290:	b9408be6 	ldr	w6, [sp, #136]
    e294:	17ffffdc 	b	e204 <_vfiprintf_r+0x2a4>
    e298:	4b1500ea 	sub	w10, w7, w21
    e29c:	7100015f 	cmp	w10, #0x0
    e2a0:	540020ac 	b.gt	e6b4 <_vfiprintf_r+0x754>
    e2a4:	3943bfe2 	ldrb	w2, [sp, #239]
    e2a8:	34fff962 	cbz	w2, e1d4 <_vfiprintf_r+0x274>
    e2ac:	52800004 	mov	w4, #0x0                   	// #0
    e2b0:	91000421 	add	x1, x1, #0x1
    e2b4:	11000400 	add	w0, w0, #0x1
    e2b8:	b9011be0 	str	w0, [sp, #280]
    e2bc:	9103bfe2 	add	x2, sp, #0xef
    e2c0:	f90093e1 	str	x1, [sp, #288]
    e2c4:	d2800023 	mov	x3, #0x1                   	// #1
    e2c8:	a9000f82 	stp	x2, x3, [x28]
    e2cc:	9100439c 	add	x28, x28, #0x10
    e2d0:	71001c1f 	cmp	w0, #0x7
    e2d4:	54000e2c 	b.gt	e498 <_vfiprintf_r+0x538>
    e2d8:	34fff7a4 	cbz	w4, e1cc <_vfiprintf_r+0x26c>
    e2dc:	91000821 	add	x1, x1, #0x2
    e2e0:	11000400 	add	w0, w0, #0x1
    e2e4:	b9011be0 	str	w0, [sp, #280]
    e2e8:	9103c3e2 	add	x2, sp, #0xf0
    e2ec:	f90093e1 	str	x1, [sp, #288]
    e2f0:	d2800044 	mov	x4, #0x2                   	// #2
    e2f4:	a9001382 	stp	x2, x4, [x28]
    e2f8:	9100439c 	add	x28, x28, #0x10
    e2fc:	71001c1f 	cmp	w0, #0x7
    e300:	54fff66d 	b.le	e1cc <_vfiprintf_r+0x26c>
    e304:	910443e2 	add	x2, sp, #0x110
    e308:	aa1603e1 	mov	x1, x22
    e30c:	aa1303e0 	mov	x0, x19
    e310:	b90083e7 	str	w7, [sp, #128]
    e314:	b9008beb 	str	w11, [sp, #136]
    e318:	f9004be8 	str	x8, [sp, #144]
    e31c:	b9009be6 	str	w6, [sp, #152]
    e320:	b900bbe9 	str	w9, [sp, #184]
    e324:	97ffdf47 	bl	6040 <__sprint_r>
    e328:	350018e0 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e32c:	b9408beb 	ldr	w11, [sp, #136]
    e330:	aa1703fc 	mov	x28, x23
    e334:	f9404be8 	ldr	x8, [sp, #144]
    e338:	f94093e1 	ldr	x1, [sp, #288]
    e33c:	b94083e7 	ldr	w7, [sp, #128]
    e340:	b9409be6 	ldr	w6, [sp, #152]
    e344:	b940bbe9 	ldr	w9, [sp, #184]
    e348:	b9411be0 	ldr	w0, [sp, #280]
    e34c:	7102017f 	cmp	w11, #0x80
    e350:	54fff421 	b.ne	e1d4 <_vfiprintf_r+0x274>  // b.any
    e354:	d503201f 	nop
    e358:	d503201f 	nop
    e35c:	d503201f 	nop
    e360:	4b1500e4 	sub	w4, w7, w21
    e364:	7100009f 	cmp	w4, #0x0
    e368:	54fff36d 	b.le	e1d4 <_vfiprintf_r+0x274>
    e36c:	f000000a 	adrp	x10, 11000 <categories+0x50>
    e370:	910f014a 	add	x10, x10, #0x3c0
    e374:	7100409f 	cmp	w4, #0x10
    e378:	540005cd 	b.le	e430 <_vfiprintf_r+0x4d0>
    e37c:	aa1c03e2 	mov	x2, x28
    e380:	d280020b 	mov	x11, #0x10                  	// #16
    e384:	aa1a03fc 	mov	x28, x26
    e388:	2a0903fa 	mov	w26, w9
    e38c:	f90043f8 	str	x24, [sp, #128]
    e390:	aa0a03f8 	mov	x24, x10
    e394:	b9008be7 	str	w7, [sp, #136]
    e398:	f9004be8 	str	x8, [sp, #144]
    e39c:	b9009be6 	str	w6, [sp, #152]
    e3a0:	b900bbf5 	str	w21, [sp, #184]
    e3a4:	2a0403f5 	mov	w21, w4
    e3a8:	14000004 	b	e3b8 <_vfiprintf_r+0x458>
    e3ac:	510042b5 	sub	w21, w21, #0x10
    e3b0:	710042bf 	cmp	w21, #0x10
    e3b4:	540002ad 	b.le	e408 <_vfiprintf_r+0x4a8>
    e3b8:	91004021 	add	x1, x1, #0x10
    e3bc:	11000400 	add	w0, w0, #0x1
    e3c0:	b9011be0 	str	w0, [sp, #280]
    e3c4:	91004042 	add	x2, x2, #0x10
    e3c8:	f90093e1 	str	x1, [sp, #288]
    e3cc:	a93f2c58 	stp	x24, x11, [x2, #-16]
    e3d0:	71001c1f 	cmp	w0, #0x7
    e3d4:	54fffecd 	b.le	e3ac <_vfiprintf_r+0x44c>
    e3d8:	910443e2 	add	x2, sp, #0x110
    e3dc:	aa1603e1 	mov	x1, x22
    e3e0:	aa1303e0 	mov	x0, x19
    e3e4:	97ffdf17 	bl	6040 <__sprint_r>
    e3e8:	350012e0 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e3ec:	510042b5 	sub	w21, w21, #0x10
    e3f0:	b9411be0 	ldr	w0, [sp, #280]
    e3f4:	f94093e1 	ldr	x1, [sp, #288]
    e3f8:	aa1703e2 	mov	x2, x23
    e3fc:	d280020b 	mov	x11, #0x10                  	// #16
    e400:	710042bf 	cmp	w21, #0x10
    e404:	54fffdac 	b.gt	e3b8 <_vfiprintf_r+0x458>
    e408:	f9404be8 	ldr	x8, [sp, #144]
    e40c:	2a1503e4 	mov	w4, w21
    e410:	aa1803ea 	mov	x10, x24
    e414:	b9408be7 	ldr	w7, [sp, #136]
    e418:	f94043f8 	ldr	x24, [sp, #128]
    e41c:	2a1a03e9 	mov	w9, w26
    e420:	b9409be6 	ldr	w6, [sp, #152]
    e424:	aa1c03fa 	mov	x26, x28
    e428:	b940bbf5 	ldr	w21, [sp, #184]
    e42c:	aa0203fc 	mov	x28, x2
    e430:	93407c84 	sxtw	x4, w4
    e434:	11000400 	add	w0, w0, #0x1
    e438:	8b040021 	add	x1, x1, x4
    e43c:	b9011be0 	str	w0, [sp, #280]
    e440:	f90093e1 	str	x1, [sp, #288]
    e444:	9100439c 	add	x28, x28, #0x10
    e448:	a93f138a 	stp	x10, x4, [x28, #-16]
    e44c:	71001c1f 	cmp	w0, #0x7
    e450:	54ffec2d 	b.le	e1d4 <_vfiprintf_r+0x274>
    e454:	910443e2 	add	x2, sp, #0x110
    e458:	aa1603e1 	mov	x1, x22
    e45c:	aa1303e0 	mov	x0, x19
    e460:	b90083e7 	str	w7, [sp, #128]
    e464:	f90047e8 	str	x8, [sp, #136]
    e468:	b90093e6 	str	w6, [sp, #144]
    e46c:	b9009be9 	str	w9, [sp, #152]
    e470:	97ffdef4 	bl	6040 <__sprint_r>
    e474:	35000e80 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e478:	f94047e8 	ldr	x8, [sp, #136]
    e47c:	aa1703fc 	mov	x28, x23
    e480:	f94093e1 	ldr	x1, [sp, #288]
    e484:	b94083e7 	ldr	w7, [sp, #128]
    e488:	b94093e6 	ldr	w6, [sp, #144]
    e48c:	b9409be9 	ldr	w9, [sp, #152]
    e490:	b9411be0 	ldr	w0, [sp, #280]
    e494:	17ffff50 	b	e1d4 <_vfiprintf_r+0x274>
    e498:	910443e2 	add	x2, sp, #0x110
    e49c:	aa1603e1 	mov	x1, x22
    e4a0:	aa1303e0 	mov	x0, x19
    e4a4:	b90083e7 	str	w7, [sp, #128]
    e4a8:	b9008be4 	str	w4, [sp, #136]
    e4ac:	b90093eb 	str	w11, [sp, #144]
    e4b0:	f9004fe8 	str	x8, [sp, #152]
    e4b4:	291727e6 	stp	w6, w9, [sp, #184]
    e4b8:	97ffdee2 	bl	6040 <__sprint_r>
    e4bc:	35000c40 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e4c0:	f9404fe8 	ldr	x8, [sp, #152]
    e4c4:	aa1703fc 	mov	x28, x23
    e4c8:	f94093e1 	ldr	x1, [sp, #288]
    e4cc:	b94083e7 	ldr	w7, [sp, #128]
    e4d0:	b9408be4 	ldr	w4, [sp, #136]
    e4d4:	b94093eb 	ldr	w11, [sp, #144]
    e4d8:	295727e6 	ldp	w6, w9, [sp, #184]
    e4dc:	b9411be0 	ldr	w0, [sp, #280]
    e4e0:	17ffff7e 	b	e2d8 <_vfiprintf_r+0x378>
    e4e4:	39400340 	ldrb	w0, [x26]
    e4e8:	321c00c6 	orr	w6, w6, #0x10
    e4ec:	17ffff1d 	b	e160 <_vfiprintf_r+0x200>
    e4f0:	2a0003f5 	mov	w21, w0
    e4f4:	cb1a0360 	sub	x0, x27, x26
    e4f8:	2a0003e3 	mov	w3, w0
    e4fc:	34ffe240 	cbz	w0, e144 <_vfiprintf_r+0x1e4>
    e500:	17ffff04 	b	e110 <_vfiprintf_r+0x1b0>
    e504:	f000000a 	adrp	x10, 11000 <categories+0x50>
    e508:	910f014a 	add	x10, x10, #0x3c0
    e50c:	7100437f 	cmp	w27, #0x10
    e510:	540005cd 	b.le	e5c8 <_vfiprintf_r+0x668>
    e514:	aa1c03e2 	mov	x2, x28
    e518:	d2800204 	mov	x4, #0x10                  	// #16
    e51c:	aa1a03fc 	mov	x28, x26
    e520:	2a1503fa 	mov	w26, w21
    e524:	2a1b03f5 	mov	w21, w27
    e528:	2a0903fb 	mov	w27, w9
    e52c:	f90043f8 	str	x24, [sp, #128]
    e530:	aa0a03f8 	mov	x24, x10
    e534:	b9008be7 	str	w7, [sp, #136]
    e538:	f9004be8 	str	x8, [sp, #144]
    e53c:	b9009be6 	str	w6, [sp, #152]
    e540:	14000004 	b	e550 <_vfiprintf_r+0x5f0>
    e544:	510042b5 	sub	w21, w21, #0x10
    e548:	710042bf 	cmp	w21, #0x10
    e54c:	540002ad 	b.le	e5a0 <_vfiprintf_r+0x640>
    e550:	91004021 	add	x1, x1, #0x10
    e554:	11000400 	add	w0, w0, #0x1
    e558:	b9011be0 	str	w0, [sp, #280]
    e55c:	91004042 	add	x2, x2, #0x10
    e560:	f90093e1 	str	x1, [sp, #288]
    e564:	a93f1058 	stp	x24, x4, [x2, #-16]
    e568:	71001c1f 	cmp	w0, #0x7
    e56c:	54fffecd 	b.le	e544 <_vfiprintf_r+0x5e4>
    e570:	910443e2 	add	x2, sp, #0x110
    e574:	aa1603e1 	mov	x1, x22
    e578:	aa1303e0 	mov	x0, x19
    e57c:	97ffdeb1 	bl	6040 <__sprint_r>
    e580:	35000620 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e584:	510042b5 	sub	w21, w21, #0x10
    e588:	b9411be0 	ldr	w0, [sp, #280]
    e58c:	f94093e1 	ldr	x1, [sp, #288]
    e590:	aa1703e2 	mov	x2, x23
    e594:	d2800204 	mov	x4, #0x10                  	// #16
    e598:	710042bf 	cmp	w21, #0x10
    e59c:	54fffdac 	b.gt	e550 <_vfiprintf_r+0x5f0>
    e5a0:	f9404be8 	ldr	x8, [sp, #144]
    e5a4:	aa1803ea 	mov	x10, x24
    e5a8:	f94043f8 	ldr	x24, [sp, #128]
    e5ac:	2a1b03e9 	mov	w9, w27
    e5b0:	b9408be7 	ldr	w7, [sp, #136]
    e5b4:	2a1503fb 	mov	w27, w21
    e5b8:	b9409be6 	ldr	w6, [sp, #152]
    e5bc:	2a1a03f5 	mov	w21, w26
    e5c0:	aa1c03fa 	mov	x26, x28
    e5c4:	aa0203fc 	mov	x28, x2
    e5c8:	93407f7b 	sxtw	x27, w27
    e5cc:	11000400 	add	w0, w0, #0x1
    e5d0:	8b1b0021 	add	x1, x1, x27
    e5d4:	b9011be0 	str	w0, [sp, #280]
    e5d8:	f90093e1 	str	x1, [sp, #288]
    e5dc:	9100439c 	add	x28, x28, #0x10
    e5e0:	a93f6f8a 	stp	x10, x27, [x28, #-16]
    e5e4:	71001c1f 	cmp	w0, #0x7
    e5e8:	54ffdfcd 	b.le	e1e0 <_vfiprintf_r+0x280>
    e5ec:	910443e2 	add	x2, sp, #0x110
    e5f0:	aa1603e1 	mov	x1, x22
    e5f4:	aa1303e0 	mov	x0, x19
    e5f8:	b90083e7 	str	w7, [sp, #128]
    e5fc:	f90047e8 	str	x8, [sp, #136]
    e600:	b90093e6 	str	w6, [sp, #144]
    e604:	b9009be9 	str	w9, [sp, #152]
    e608:	97ffde8e 	bl	6040 <__sprint_r>
    e60c:	350001c0 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e610:	f94047e8 	ldr	x8, [sp, #136]
    e614:	aa1703fc 	mov	x28, x23
    e618:	f94093e1 	ldr	x1, [sp, #288]
    e61c:	b94083e7 	ldr	w7, [sp, #128]
    e620:	b94093e6 	ldr	w6, [sp, #144]
    e624:	b9409be9 	ldr	w9, [sp, #152]
    e628:	b9411be0 	ldr	w0, [sp, #280]
    e62c:	17fffeed 	b	e1e0 <_vfiprintf_r+0x280>
    e630:	910443e2 	add	x2, sp, #0x110
    e634:	aa1603e1 	mov	x1, x22
    e638:	aa1303e0 	mov	x0, x19
    e63c:	97ffde81 	bl	6040 <__sprint_r>
    e640:	34ffdf20 	cbz	w0, e224 <_vfiprintf_r+0x2c4>
    e644:	f94037e0 	ldr	x0, [sp, #104]
    e648:	b4000080 	cbz	x0, e658 <_vfiprintf_r+0x6f8>
    e64c:	f94037e1 	ldr	x1, [sp, #104]
    e650:	aa1303e0 	mov	x0, x19
    e654:	97ffee33 	bl	9f20 <_free_r>
    e658:	79c022c0 	ldrsh	w0, [x22, #16]
    e65c:	b940b2c1 	ldr	w1, [x22, #176]
    e660:	36001301 	tbz	w1, #0, e8c0 <_vfiprintf_r+0x960>
    e664:	373012a0 	tbnz	w0, #6, e8b8 <_vfiprintf_r+0x958>
    e668:	a9407bfd 	ldp	x29, x30, [sp]
    e66c:	2a1903e0 	mov	w0, w25
    e670:	a94153f3 	ldp	x19, x20, [sp, #16]
    e674:	a9425bf5 	ldp	x21, x22, [sp, #32]
    e678:	a94363f7 	ldp	x23, x24, [sp, #48]
    e67c:	a9446bf9 	ldp	x25, x26, [sp, #64]
    e680:	a94573fb 	ldp	x27, x28, [sp, #80]
    e684:	910843ff 	add	sp, sp, #0x210
    e688:	d65f03c0 	ret
    e68c:	910443e2 	add	x2, sp, #0x110
    e690:	aa1603e1 	mov	x1, x22
    e694:	aa1303e0 	mov	x0, x19
    e698:	b9006be3 	str	w3, [sp, #104]
    e69c:	97ffde69 	bl	6040 <__sprint_r>
    e6a0:	35fffdc0 	cbnz	w0, e658 <_vfiprintf_r+0x6f8>
    e6a4:	b9406be3 	ldr	w3, [sp, #104]
    e6a8:	aa1703fc 	mov	x28, x23
    e6ac:	17fffea4 	b	e13c <_vfiprintf_r+0x1dc>
    e6b0:	5280004b 	mov	w11, #0x2                   	// #2
    e6b4:	aa0403e1 	mov	x1, x4
    e6b8:	2a0203e0 	mov	w0, w2
    e6bc:	f0000004 	adrp	x4, 11000 <categories+0x50>
    e6c0:	910f4084 	add	x4, x4, #0x3d0
    e6c4:	7100415f 	cmp	w10, #0x10
    e6c8:	540005cd 	b.le	e780 <_vfiprintf_r+0x820>
    e6cc:	aa1c03e2 	mov	x2, x28
    e6d0:	d280020c 	mov	x12, #0x10                  	// #16
    e6d4:	aa1a03fc 	mov	x28, x26
    e6d8:	2a0903fa 	mov	w26, w9
    e6dc:	f90043f8 	str	x24, [sp, #128]
    e6e0:	aa0403f8 	mov	x24, x4
    e6e4:	b9008be7 	str	w7, [sp, #136]
    e6e8:	b90093eb 	str	w11, [sp, #144]
    e6ec:	f9004fe8 	str	x8, [sp, #152]
    e6f0:	291757e6 	stp	w6, w21, [sp, #184]
    e6f4:	2a0a03f5 	mov	w21, w10
    e6f8:	14000004 	b	e708 <_vfiprintf_r+0x7a8>
    e6fc:	510042b5 	sub	w21, w21, #0x10
    e700:	710042bf 	cmp	w21, #0x10
    e704:	540002ad 	b.le	e758 <_vfiprintf_r+0x7f8>
    e708:	91004021 	add	x1, x1, #0x10
    e70c:	11000400 	add	w0, w0, #0x1
    e710:	b9011be0 	str	w0, [sp, #280]
    e714:	91004042 	add	x2, x2, #0x10
    e718:	f90093e1 	str	x1, [sp, #288]
    e71c:	a93f3058 	stp	x24, x12, [x2, #-16]
    e720:	71001c1f 	cmp	w0, #0x7
    e724:	54fffecd 	b.le	e6fc <_vfiprintf_r+0x79c>
    e728:	910443e2 	add	x2, sp, #0x110
    e72c:	aa1603e1 	mov	x1, x22
    e730:	aa1303e0 	mov	x0, x19
    e734:	97ffde43 	bl	6040 <__sprint_r>
    e738:	35fff860 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e73c:	510042b5 	sub	w21, w21, #0x10
    e740:	b9411be0 	ldr	w0, [sp, #280]
    e744:	f94093e1 	ldr	x1, [sp, #288]
    e748:	aa1703e2 	mov	x2, x23
    e74c:	d280020c 	mov	x12, #0x10                  	// #16
    e750:	710042bf 	cmp	w21, #0x10
    e754:	54fffdac 	b.gt	e708 <_vfiprintf_r+0x7a8>
    e758:	f9404fe8 	ldr	x8, [sp, #152]
    e75c:	2a1503ea 	mov	w10, w21
    e760:	aa1803e4 	mov	x4, x24
    e764:	b9408be7 	ldr	w7, [sp, #136]
    e768:	f94043f8 	ldr	x24, [sp, #128]
    e76c:	2a1a03e9 	mov	w9, w26
    e770:	b94093eb 	ldr	w11, [sp, #144]
    e774:	aa1c03fa 	mov	x26, x28
    e778:	295757e6 	ldp	w6, w21, [sp, #184]
    e77c:	aa0203fc 	mov	x28, x2
    e780:	93407d4a 	sxtw	x10, w10
    e784:	11000400 	add	w0, w0, #0x1
    e788:	8b010141 	add	x1, x10, x1
    e78c:	b9011be0 	str	w0, [sp, #280]
    e790:	f90093e1 	str	x1, [sp, #288]
    e794:	a9002b84 	stp	x4, x10, [x28]
    e798:	71001c1f 	cmp	w0, #0x7
    e79c:	540055ac 	b.gt	f250 <_vfiprintf_r+0x12f0>
    e7a0:	3943bfe2 	ldrb	w2, [sp, #239]
    e7a4:	9100439c 	add	x28, x28, #0x10
    e7a8:	35003fc2 	cbnz	w2, efa0 <_vfiprintf_r+0x1040>
    e7ac:	34ffd14b 	cbz	w11, e1d4 <_vfiprintf_r+0x274>
    e7b0:	5280000b 	mov	w11, #0x0                   	// #0
    e7b4:	17fffeca 	b	e2dc <_vfiprintf_r+0x37c>
    e7b8:	f0000004 	adrp	x4, 11000 <categories+0x50>
    e7bc:	b9411be0 	ldr	w0, [sp, #280]
    e7c0:	910f4084 	add	x4, x4, #0x3d0
    e7c4:	7100437f 	cmp	w27, #0x10
    e7c8:	540004cd 	b.le	e860 <_vfiprintf_r+0x900>
    e7cc:	aa1c03e2 	mov	x2, x28
    e7d0:	d2800206 	mov	x6, #0x10                  	// #16
    e7d4:	2a1b03fc 	mov	w28, w27
    e7d8:	aa1a03fb 	mov	x27, x26
    e7dc:	2a1503fa 	mov	w26, w21
    e7e0:	aa0403f5 	mov	x21, x4
    e7e4:	b90083e7 	str	w7, [sp, #128]
    e7e8:	14000004 	b	e7f8 <_vfiprintf_r+0x898>
    e7ec:	5100439c 	sub	w28, w28, #0x10
    e7f0:	7100439f 	cmp	w28, #0x10
    e7f4:	540002ad 	b.le	e848 <_vfiprintf_r+0x8e8>
    e7f8:	91004021 	add	x1, x1, #0x10
    e7fc:	11000400 	add	w0, w0, #0x1
    e800:	b9011be0 	str	w0, [sp, #280]
    e804:	91004042 	add	x2, x2, #0x10
    e808:	f90093e1 	str	x1, [sp, #288]
    e80c:	a93f1855 	stp	x21, x6, [x2, #-16]
    e810:	71001c1f 	cmp	w0, #0x7
    e814:	54fffecd 	b.le	e7ec <_vfiprintf_r+0x88c>
    e818:	910443e2 	add	x2, sp, #0x110
    e81c:	aa1603e1 	mov	x1, x22
    e820:	aa1303e0 	mov	x0, x19
    e824:	97ffde07 	bl	6040 <__sprint_r>
    e828:	35fff0e0 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e82c:	5100439c 	sub	w28, w28, #0x10
    e830:	b9411be0 	ldr	w0, [sp, #280]
    e834:	f94093e1 	ldr	x1, [sp, #288]
    e838:	aa1703e2 	mov	x2, x23
    e83c:	d2800206 	mov	x6, #0x10                  	// #16
    e840:	7100439f 	cmp	w28, #0x10
    e844:	54fffdac 	b.gt	e7f8 <_vfiprintf_r+0x898>
    e848:	b94083e7 	ldr	w7, [sp, #128]
    e84c:	aa1503e4 	mov	x4, x21
    e850:	2a1a03f5 	mov	w21, w26
    e854:	aa1b03fa 	mov	x26, x27
    e858:	2a1c03fb 	mov	w27, w28
    e85c:	aa0203fc 	mov	x28, x2
    e860:	93407f7b 	sxtw	x27, w27
    e864:	11000400 	add	w0, w0, #0x1
    e868:	8b1b0021 	add	x1, x1, x27
    e86c:	b9011be0 	str	w0, [sp, #280]
    e870:	f90093e1 	str	x1, [sp, #288]
    e874:	a9006f84 	stp	x4, x27, [x28]
    e878:	71001c1f 	cmp	w0, #0x7
    e87c:	54ffcccd 	b.le	e214 <_vfiprintf_r+0x2b4>
    e880:	910443e2 	add	x2, sp, #0x110
    e884:	aa1603e1 	mov	x1, x22
    e888:	aa1303e0 	mov	x0, x19
    e88c:	b90083e7 	str	w7, [sp, #128]
    e890:	97ffddec 	bl	6040 <__sprint_r>
    e894:	35ffed80 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    e898:	f94093e1 	ldr	x1, [sp, #288]
    e89c:	b94083e7 	ldr	w7, [sp, #128]
    e8a0:	17fffe5d 	b	e214 <_vfiprintf_r+0x2b4>
    e8a4:	36480180 	tbz	w0, #9, e8d4 <_vfiprintf_r+0x974>
    e8a8:	366fb920 	tbz	w0, #13, dfcc <_vfiprintf_r+0x6c>
    e8ac:	366fb9a1 	tbz	w1, #13, dfe0 <_vfiprintf_r+0x80>
    e8b0:	794022c0 	ldrh	w0, [x22, #16]
    e8b4:	36487d60 	tbz	w0, #9, f860 <_vfiprintf_r+0x1900>
    e8b8:	12800019 	mov	w25, #0xffffffff            	// #-1
    e8bc:	17ffff6b 	b	e668 <_vfiprintf_r+0x708>
    e8c0:	374fed20 	tbnz	w0, #9, e664 <_vfiprintf_r+0x704>
    e8c4:	f94052c0 	ldr	x0, [x22, #160]
    e8c8:	97ffceae 	bl	2380 <__retarget_lock_release_recursive>
    e8cc:	79c022c0 	ldrsh	w0, [x22, #16]
    e8d0:	17ffff65 	b	e664 <_vfiprintf_r+0x704>
    e8d4:	f94052c0 	ldr	x0, [x22, #160]
    e8d8:	97ffce8a 	bl	2300 <__retarget_lock_acquire_recursive>
    e8dc:	79c022c0 	ldrsh	w0, [x22, #16]
    e8e0:	b940b2c1 	ldr	w1, [x22, #176]
    e8e4:	366fb740 	tbz	w0, #13, dfcc <_vfiprintf_r+0x6c>
    e8e8:	366fb7c1 	tbz	w1, #13, dfe0 <_vfiprintf_r+0x80>
    e8ec:	3607fe21 	tbz	w1, #0, e8b0 <_vfiprintf_r+0x950>
    e8f0:	12800019 	mov	w25, #0xffffffff            	// #-1
    e8f4:	17ffff5d 	b	e668 <_vfiprintf_r+0x708>
    e8f8:	2a1503e7 	mov	w7, w21
    e8fc:	37280386 	tbnz	w6, #5, e96c <_vfiprintf_r+0xa0c>
    e900:	37203566 	tbnz	w6, #4, efac <_vfiprintf_r+0x104c>
    e904:	b94067e0 	ldr	w0, [sp, #100]
    e908:	36305d66 	tbz	w6, #6, f4b4 <_vfiprintf_r+0x1554>
    e90c:	37f87220 	tbnz	w0, #31, f750 <_vfiprintf_r+0x17f0>
    e910:	91002f01 	add	x1, x24, #0xb
    e914:	aa1803e0 	mov	x0, x24
    e918:	927df038 	and	x24, x1, #0xfffffffffffffff8
    e91c:	79800015 	ldrsh	x21, [x0]
    e920:	aa1503e0 	mov	x0, x21
    e924:	b7f80340 	tbnz	x0, #63, e98c <_vfiprintf_r+0xa2c>
    e928:	7100037f 	cmp	w27, #0x0
    e92c:	54001b2b 	b.lt	ec90 <_vfiprintf_r+0xd30>  // b.tstop
    e930:	121878c6 	and	w6, w6, #0xffffff7f
    e934:	fa400aa0 	ccmp	x21, #0x0, #0x0, eq	// eq = none
    e938:	54001ac1 	b.ne	ec90 <_vfiprintf_r+0xd30>  // b.any
    e93c:	3943bfe0 	ldrb	w0, [sp, #239]
    e940:	910633e8 	add	x8, sp, #0x18c
    e944:	52800009 	mov	w9, #0x0                   	// #0
    e948:	5280001b 	mov	w27, #0x0                   	// #0
    e94c:	7100001f 	cmp	w0, #0x0
    e950:	f90037ff 	str	xzr, [sp, #104]
    e954:	1a9f07f5 	cset	w21, ne	// ne = any
    e958:	17fffe14 	b	e1a8 <_vfiprintf_r+0x248>
    e95c:	2a1503e7 	mov	w7, w21
    e960:	321c00c1 	orr	w1, w6, #0x10
    e964:	36283266 	tbz	w6, #5, efb0 <_vfiprintf_r+0x1050>
    e968:	2a0103e6 	mov	w6, w1
    e96c:	b94067e0 	ldr	w0, [sp, #100]
    e970:	37f83ac0 	tbnz	w0, #31, f0c8 <_vfiprintf_r+0x1168>
    e974:	91003f01 	add	x1, x24, #0xf
    e978:	aa1803e0 	mov	x0, x24
    e97c:	927df038 	and	x24, x1, #0xfffffffffffffff8
    e980:	f9400000 	ldr	x0, [x0]
    e984:	aa0003f5 	mov	x21, x0
    e988:	b6fffd00 	tbz	x0, #63, e928 <_vfiprintf_r+0x9c8>
    e98c:	121878c0 	and	w0, w6, #0xffffff7f
    e990:	7100037f 	cmp	w27, #0x0
    e994:	1a86a006 	csel	w6, w0, w6, ge	// ge = tcont
    e998:	cb1503f5 	neg	x21, x21
    e99c:	528005a0 	mov	w0, #0x2d                  	// #45
    e9a0:	3903bfe0 	strb	w0, [sp, #239]
    e9a4:	f10026bf 	cmp	x21, #0x9
    e9a8:	54001789 	b.ls	ec98 <_vfiprintf_r+0xd38>  // b.plast
    e9ac:	910633e3 	add	x3, sp, #0x18c
    e9b0:	b202e7e4 	mov	x4, #0xcccccccccccccccc    	// #-3689348814741910324
    e9b4:	aa1a03e5 	mov	x5, x26
    e9b8:	aa0303e1 	mov	x1, x3
    e9bc:	aa1603fa 	mov	x26, x22
    e9c0:	121600c9 	and	w9, w6, #0x400
    e9c4:	aa1303f6 	mov	x22, x19
    e9c8:	52800002 	mov	w2, #0x0                   	// #0
    e9cc:	f94057f3 	ldr	x19, [sp, #168]
    e9d0:	f29999a4 	movk	x4, #0xcccd
    e9d4:	14000007 	b	e9f0 <_vfiprintf_r+0xa90>
    e9d8:	aa1503e0 	mov	x0, x21
    e9dc:	9bc47eb5 	umulh	x21, x21, x4
    e9e0:	aa0803e1 	mov	x1, x8
    e9e4:	d343feb5 	lsr	x21, x21, #3
    e9e8:	f100241f 	cmp	x0, #0x9
    e9ec:	54000209 	b.ls	ea2c <_vfiprintf_r+0xacc>  // b.plast
    e9f0:	9bc47ea0 	umulh	x0, x21, x4
    e9f4:	11000442 	add	w2, w2, #0x1
    e9f8:	d1000428 	sub	x8, x1, #0x1
    e9fc:	d343fc00 	lsr	x0, x0, #3
    ea00:	8b000800 	add	x0, x0, x0, lsl #2
    ea04:	cb0006a0 	sub	x0, x21, x0, lsl #1
    ea08:	1100c000 	add	w0, w0, #0x30
    ea0c:	381ff020 	sturb	w0, [x1, #-1]
    ea10:	34fffe49 	cbz	w9, e9d8 <_vfiprintf_r+0xa78>
    ea14:	39400260 	ldrb	w0, [x19]
    ea18:	7103fc1f 	cmp	w0, #0xff
    ea1c:	7a421000 	ccmp	w0, w2, #0x0, ne	// ne = any
    ea20:	54fffdc1 	b.ne	e9d8 <_vfiprintf_r+0xa78>  // b.any
    ea24:	f10026bf 	cmp	x21, #0x9
    ea28:	54007368 	b.hi	f894 <_vfiprintf_r+0x1934>  // b.pmore
    ea2c:	cb080063 	sub	x3, x3, x8
    ea30:	3943bfec 	ldrb	w12, [sp, #239]
    ea34:	6b03037f 	cmp	w27, w3
    ea38:	2a0303e9 	mov	w9, w3
    ea3c:	1a83a375 	csel	w21, w27, w3, ge	// ge = tcont
    ea40:	52800004 	mov	w4, #0x0                   	// #0
    ea44:	f90057f3 	str	x19, [sp, #168]
    ea48:	aa1603f3 	mov	x19, x22
    ea4c:	aa1a03f6 	mov	x22, x26
    ea50:	aa0503fa 	mov	x26, x5
    ea54:	14000099 	b	ecb8 <_vfiprintf_r+0xd58>
    ea58:	b94067e1 	ldr	w1, [sp, #100]
    ea5c:	2a1503e7 	mov	w7, w21
    ea60:	37f83101 	tbnz	w1, #31, f080 <_vfiprintf_r+0x1120>
    ea64:	91003f02 	add	x2, x24, #0xf
    ea68:	aa1803e1 	mov	x1, x24
    ea6c:	927df058 	and	x24, x2, #0xfffffffffffffff8
    ea70:	f9400028 	ldr	x8, [x1]
    ea74:	3903bfff 	strb	wzr, [sp, #239]
    ea78:	b4004ec8 	cbz	x8, f450 <_vfiprintf_r+0x14f0>
    ea7c:	71014c1f 	cmp	w0, #0x53
    ea80:	540043a0 	b.eq	f2f4 <_vfiprintf_r+0x1394>  // b.none
    ea84:	37204386 	tbnz	w6, #4, f2f4 <_vfiprintf_r+0x1394>
    ea88:	37f8647b 	tbnz	w27, #31, f714 <_vfiprintf_r+0x17b4>
    ea8c:	aa0803e0 	mov	x0, x8
    ea90:	52800001 	mov	w1, #0x0                   	// #0
    ea94:	93407f62 	sxtw	x2, w27
    ea98:	f90043e8 	str	x8, [sp, #128]
    ea9c:	b9008be7 	str	w7, [sp, #136]
    eaa0:	b90093e6 	str	w6, [sp, #144]
    eaa4:	97ffe5d7 	bl	8200 <memchr>
    eaa8:	f90037e0 	str	x0, [sp, #104]
    eaac:	f94043e8 	ldr	x8, [sp, #128]
    eab0:	3943bfe1 	ldrb	w1, [sp, #239]
    eab4:	b9408be7 	ldr	w7, [sp, #136]
    eab8:	b94093e6 	ldr	w6, [sp, #144]
    eabc:	b40073c0 	cbz	x0, f934 <_vfiprintf_r+0x19d4>
    eac0:	f94037e0 	ldr	x0, [sp, #104]
    eac4:	cb080003 	sub	x3, x0, x8
    eac8:	2a0303e9 	mov	w9, w3
    eacc:	0aa37c75 	bic	w21, w3, w3, asr #31
    ead0:	340063a1 	cbz	w1, f744 <_vfiprintf_r+0x17e4>
    ead4:	110006b5 	add	w21, w21, #0x1
    ead8:	5280001b 	mov	w27, #0x0                   	// #0
    eadc:	f90037ff 	str	xzr, [sp, #104]
    eae0:	17fffdb2 	b	e1a8 <_vfiprintf_r+0x248>
    eae4:	2a1503e7 	mov	w7, w21
    eae8:	71010c1f 	cmp	w0, #0x43
    eaec:	54000040 	b.eq	eaf4 <_vfiprintf_r+0xb94>  // b.none
    eaf0:	36202fe6 	tbz	w6, #4, f0ec <_vfiprintf_r+0x118c>
    eaf4:	910423e0 	add	x0, sp, #0x108
    eaf8:	d2800102 	mov	x2, #0x8                   	// #8
    eafc:	52800001 	mov	w1, #0x0                   	// #0
    eb00:	b9006be7 	str	w7, [sp, #104]
    eb04:	b90083e6 	str	w6, [sp, #128]
    eb08:	97ffce2e 	bl	23c0 <memset>
    eb0c:	294c9fe0 	ldp	w0, w7, [sp, #100]
    eb10:	b94083e6 	ldr	w6, [sp, #128]
    eb14:	37f85180 	tbnz	w0, #31, f544 <_vfiprintf_r+0x15e4>
    eb18:	91002f01 	add	x1, x24, #0xb
    eb1c:	aa1803e0 	mov	x0, x24
    eb20:	927df038 	and	x24, x1, #0xfffffffffffffff8
    eb24:	b9400002 	ldr	w2, [x0]
    eb28:	9104a3fb 	add	x27, sp, #0x128
    eb2c:	910423e3 	add	x3, sp, #0x108
    eb30:	aa1b03e1 	mov	x1, x27
    eb34:	aa1303e0 	mov	x0, x19
    eb38:	b9006be7 	str	w7, [sp, #104]
    eb3c:	b90083e6 	str	w6, [sp, #128]
    eb40:	97fff968 	bl	d0e0 <_wcrtomb_r>
    eb44:	2a0003e9 	mov	w9, w0
    eb48:	b9406be7 	ldr	w7, [sp, #104]
    eb4c:	3100041f 	cmn	w0, #0x1
    eb50:	b94083e6 	ldr	w6, [sp, #128]
    eb54:	54007120 	b.eq	f978 <_vfiprintf_r+0x1a18>  // b.none
    eb58:	0aa07c15 	bic	w21, w0, w0, asr #31
    eb5c:	aa1b03e8 	mov	x8, x27
    eb60:	5280001b 	mov	w27, #0x0                   	// #0
    eb64:	f90037ff 	str	xzr, [sp, #104]
    eb68:	3903bfff 	strb	wzr, [sp, #239]
    eb6c:	17fffd8f 	b	e1a8 <_vfiprintf_r+0x248>
    eb70:	4b1503f5 	neg	w21, w21
    eb74:	aa0003f8 	mov	x24, x0
    eb78:	39400340 	ldrb	w0, [x26]
    eb7c:	321e00c6 	orr	w6, w6, #0x4
    eb80:	17fffd78 	b	e160 <_vfiprintf_r+0x200>
    eb84:	39400340 	ldrb	w0, [x26]
    eb88:	7101a01f 	cmp	w0, #0x68
    eb8c:	54002ce0 	b.eq	f128 <_vfiprintf_r+0x11c8>  // b.none
    eb90:	321a00c6 	orr	w6, w6, #0x40
    eb94:	17fffd73 	b	e160 <_vfiprintf_r+0x200>
    eb98:	b94067e0 	ldr	w0, [sp, #100]
    eb9c:	2a1503e7 	mov	w7, w21
    eba0:	321c00c1 	orr	w1, w6, #0x10
    eba4:	37f823c0 	tbnz	w0, #31, f01c <_vfiprintf_r+0x10bc>
    eba8:	91003f02 	add	x2, x24, #0xf
    ebac:	aa1803e0 	mov	x0, x24
    ebb0:	927df058 	and	x24, x2, #0xfffffffffffffff8
    ebb4:	f9400000 	ldr	x0, [x0]
    ebb8:	3903bfff 	strb	wzr, [sp, #239]
    ebbc:	12157826 	and	w6, w1, #0xfffffbff
    ebc0:	37f81b7b 	tbnz	w27, #31, ef2c <_vfiprintf_r+0xfcc>
    ebc4:	f100001f 	cmp	x0, #0x0
    ebc8:	12809006 	mov	w6, #0xfffffb7f            	// #-1153
    ebcc:	7a400b60 	ccmp	w27, #0x0, #0x0, eq	// eq = none
    ebd0:	0a060026 	and	w6, w1, w6
    ebd4:	54001ac1 	b.ne	ef2c <_vfiprintf_r+0xfcc>  // b.any
    ebd8:	12000035 	and	w21, w1, #0x1
    ebdc:	36001d21 	tbz	w1, #0, ef80 <_vfiprintf_r+0x1020>
    ebe0:	52800600 	mov	w0, #0x30                  	// #48
    ebe4:	2a1503e9 	mov	w9, w21
    ebe8:	91062fe8 	add	x8, sp, #0x18b
    ebec:	5280001b 	mov	w27, #0x0                   	// #0
    ebf0:	f90037ff 	str	xzr, [sp, #104]
    ebf4:	39062fe0 	strb	w0, [sp, #395]
    ebf8:	17fffd6c 	b	e1a8 <_vfiprintf_r+0x248>
    ebfc:	2a1503e7 	mov	w7, w21
    ec00:	321c00c0 	orr	w0, w6, #0x10
    ec04:	372802e6 	tbnz	w6, #5, ec60 <_vfiprintf_r+0xd00>
    ec08:	b94067e1 	ldr	w1, [sp, #100]
    ec0c:	37f84e81 	tbnz	w1, #31, f5dc <_vfiprintf_r+0x167c>
    ec10:	91003f02 	add	x2, x24, #0xf
    ec14:	aa1803e1 	mov	x1, x24
    ec18:	927df058 	and	x24, x2, #0xfffffffffffffff8
    ec1c:	3903bfff 	strb	wzr, [sp, #239]
    ec20:	f9400035 	ldr	x21, [x1]
    ec24:	7100037f 	cmp	w27, #0x0
    ec28:	5400306b 	b.lt	f234 <_vfiprintf_r+0x12d4>  // b.tstop
    ec2c:	12187806 	and	w6, w0, #0xffffff7f
    ec30:	fa400aa0 	ccmp	x21, #0x0, #0x0, eq	// eq = none
    ec34:	540002e1 	b.ne	ec90 <_vfiprintf_r+0xd30>  // b.any
    ec38:	3943bfec 	ldrb	w12, [sp, #239]
    ec3c:	121f00c4 	and	w4, w6, #0x2
    ec40:	910633e8 	add	x8, sp, #0x18c
    ec44:	52800015 	mov	w21, #0x0                   	// #0
    ec48:	52800009 	mov	w9, #0x0                   	// #0
    ec4c:	5280001b 	mov	w27, #0x0                   	// #0
    ec50:	1400001a 	b	ecb8 <_vfiprintf_r+0xd58>
    ec54:	2a1503e7 	mov	w7, w21
    ec58:	36281be6 	tbz	w6, #5, efd4 <_vfiprintf_r+0x1074>
    ec5c:	2a0603e0 	mov	w0, w6
    ec60:	b94067e1 	ldr	w1, [sp, #100]
    ec64:	37f82201 	tbnz	w1, #31, f0a4 <_vfiprintf_r+0x1144>
    ec68:	91003f02 	add	x2, x24, #0xf
    ec6c:	aa1803e1 	mov	x1, x24
    ec70:	927df058 	and	x24, x2, #0xfffffffffffffff8
    ec74:	3903bfff 	strb	wzr, [sp, #239]
    ec78:	f9400035 	ldr	x21, [x1]
    ec7c:	37f82ddb 	tbnz	w27, #31, f234 <_vfiprintf_r+0x12d4>
    ec80:	f10002bf 	cmp	x21, #0x0
    ec84:	12187806 	and	w6, w0, #0xffffff7f
    ec88:	7a400b60 	ccmp	w27, #0x0, #0x0, eq	// eq = none
    ec8c:	54fffd60 	b.eq	ec38 <_vfiprintf_r+0xcd8>  // b.none
    ec90:	f10026bf 	cmp	x21, #0x9
    ec94:	54ffe8c8 	b.hi	e9ac <_vfiprintf_r+0xa4c>  // b.pmore
    ec98:	7100037f 	cmp	w27, #0x0
    ec9c:	3943bfec 	ldrb	w12, [sp, #239]
    eca0:	1100c2a0 	add	w0, w21, #0x30
    eca4:	91062fe8 	add	x8, sp, #0x18b
    eca8:	1a9fc775 	csinc	w21, w27, wzr, gt
    ecac:	52800004 	mov	w4, #0x0                   	// #0
    ecb0:	52800029 	mov	w9, #0x1                   	// #1
    ecb4:	39062fe0 	strb	w0, [sp, #395]
    ecb8:	7100019f 	cmp	w12, #0x0
    ecbc:	1a9506b5 	cinc	w21, w21, ne	// ne = any
    ecc0:	340015c4 	cbz	w4, ef78 <_vfiprintf_r+0x1018>
    ecc4:	f94093e1 	ldr	x1, [sp, #288]
    ecc8:	5280108b 	mov	w11, #0x84                  	// #132
    eccc:	b9411be0 	ldr	w0, [sp, #280]
    ecd0:	11000ab5 	add	w21, w21, #0x2
    ecd4:	6a0b00cb 	ands	w11, w6, w11
    ecd8:	aa0103e4 	mov	x4, x1
    ecdc:	2a0003e2 	mov	w2, w0
    ece0:	540025e0 	b.eq	f19c <_vfiprintf_r+0x123c>  // b.none
    ece4:	f90037ff 	str	xzr, [sp, #104]
    ece8:	34ffafac 	cbz	w12, e2dc <_vfiprintf_r+0x37c>
    ecec:	52800044 	mov	w4, #0x2                   	// #2
    ecf0:	17fffd70 	b	e2b0 <_vfiprintf_r+0x350>
    ecf4:	39400340 	ldrb	w0, [x26]
    ecf8:	321b00c6 	orr	w6, w6, #0x20
    ecfc:	17fffd19 	b	e160 <_vfiprintf_r+0x200>
    ed00:	b94067e0 	ldr	w0, [sp, #100]
    ed04:	2a1503e7 	mov	w7, w21
    ed08:	37f81ac0 	tbnz	w0, #31, f060 <_vfiprintf_r+0x1100>
    ed0c:	91003f03 	add	x3, x24, #0xf
    ed10:	927df063 	and	x3, x3, #0xfffffffffffffff8
    ed14:	528f0600 	mov	w0, #0x7830                	// #30768
    ed18:	3903bfff 	strb	wzr, [sp, #239]
    ed1c:	7901e3e0 	strh	w0, [sp, #240]
    ed20:	f9400301 	ldr	x1, [x24]
    ed24:	7100037f 	cmp	w27, #0x0
    ed28:	5400380b 	b.lt	f428 <_vfiprintf_r+0x14c8>  // b.tstop
    ed2c:	121878c6 	and	w6, w6, #0xffffff7f
    ed30:	fa400820 	ccmp	x1, #0x0, #0x0, eq	// eq = none
    ed34:	321f00c6 	orr	w6, w6, #0x2
    ed38:	540025e0 	b.eq	f1f4 <_vfiprintf_r+0x1294>  // b.none
    ed3c:	d0000002 	adrp	x2, 10000 <_raise_r+0x40>
    ed40:	91236042 	add	x2, x2, #0x8d8
    ed44:	3943bfec 	ldrb	w12, [sp, #239]
    ed48:	aa0303f8 	mov	x24, x3
    ed4c:	121f00c4 	and	w4, w6, #0x2
    ed50:	910633e3 	add	x3, sp, #0x18c
    ed54:	aa0303e8 	mov	x8, x3
    ed58:	d503201f 	nop
    ed5c:	d503201f 	nop
    ed60:	92400c20 	and	x0, x1, #0xf
    ed64:	d344fc21 	lsr	x1, x1, #4
    ed68:	38606840 	ldrb	w0, [x2, x0]
    ed6c:	381ffd00 	strb	w0, [x8, #-1]!
    ed70:	b5ffff81 	cbnz	x1, ed60 <_vfiprintf_r+0xe00>
    ed74:	cb080063 	sub	x3, x3, x8
    ed78:	6b03037f 	cmp	w27, w3
    ed7c:	2a0303e9 	mov	w9, w3
    ed80:	1a83a375 	csel	w21, w27, w3, ge	// ge = tcont
    ed84:	17ffffcd 	b	ecb8 <_vfiprintf_r+0xd58>
    ed88:	2a1503e7 	mov	w7, w21
    ed8c:	37281426 	tbnz	w6, #5, f010 <_vfiprintf_r+0x10b0>
    ed90:	37201406 	tbnz	w6, #4, f010 <_vfiprintf_r+0x10b0>
    ed94:	b94067e0 	ldr	w0, [sp, #100]
    ed98:	36303b06 	tbz	w6, #6, f4f8 <_vfiprintf_r+0x1598>
    ed9c:	37f85080 	tbnz	w0, #31, f7ac <_vfiprintf_r+0x184c>
    eda0:	91002f01 	add	x1, x24, #0xb
    eda4:	aa1803e0 	mov	x0, x24
    eda8:	927df038 	and	x24, x1, #0xfffffffffffffff8
    edac:	79400000 	ldrh	w0, [x0]
    edb0:	2a0603e1 	mov	w1, w6
    edb4:	17ffff81 	b	ebb8 <_vfiprintf_r+0xc58>
    edb8:	b94067e0 	ldr	w0, [sp, #100]
    edbc:	37280166 	tbnz	w6, #5, ede8 <_vfiprintf_r+0xe88>
    edc0:	37200146 	tbnz	w6, #4, ede8 <_vfiprintf_r+0xe88>
    edc4:	37304726 	tbnz	w6, #6, f6a8 <_vfiprintf_r+0x1748>
    edc8:	36486966 	tbz	w6, #9, faf4 <_vfiprintf_r+0x1b94>
    edcc:	37f86d80 	tbnz	w0, #31, fb7c <_vfiprintf_r+0x1c1c>
    edd0:	91003f01 	add	x1, x24, #0xf
    edd4:	aa1803e0 	mov	x0, x24
    edd8:	927df038 	and	x24, x1, #0xfffffffffffffff8
    eddc:	f9400000 	ldr	x0, [x0]
    ede0:	39000019 	strb	w25, [x0]
    ede4:	17fffc94 	b	e034 <_vfiprintf_r+0xd4>
    ede8:	37f81a80 	tbnz	w0, #31, f138 <_vfiprintf_r+0x11d8>
    edec:	91003f01 	add	x1, x24, #0xf
    edf0:	aa1803e0 	mov	x0, x24
    edf4:	927df038 	and	x24, x1, #0xfffffffffffffff8
    edf8:	f9400000 	ldr	x0, [x0]
    edfc:	93407f21 	sxtw	x1, w25
    ee00:	f9000001 	str	x1, [x0]
    ee04:	17fffc8c 	b	e034 <_vfiprintf_r+0xd4>
    ee08:	39400340 	ldrb	w0, [x26]
    ee0c:	7101b01f 	cmp	w0, #0x6c
    ee10:	54001840 	b.eq	f118 <_vfiprintf_r+0x11b8>  // b.none
    ee14:	321c00c6 	orr	w6, w6, #0x10
    ee18:	17fffcd2 	b	e160 <_vfiprintf_r+0x200>
    ee1c:	52800560 	mov	w0, #0x2b                  	// #43
    ee20:	3903bfe0 	strb	w0, [sp, #239]
    ee24:	39400340 	ldrb	w0, [x26]
    ee28:	17fffcce 	b	e160 <_vfiprintf_r+0x200>
    ee2c:	39400340 	ldrb	w0, [x26]
    ee30:	321900c6 	orr	w6, w6, #0x80
    ee34:	17fffccb 	b	e160 <_vfiprintf_r+0x200>
    ee38:	aa1a03e2 	mov	x2, x26
    ee3c:	38401440 	ldrb	w0, [x2], #1
    ee40:	7100a81f 	cmp	w0, #0x2a
    ee44:	54007020 	b.eq	fc48 <_vfiprintf_r+0x1ce8>  // b.none
    ee48:	5100c001 	sub	w1, w0, #0x30
    ee4c:	aa0203fa 	mov	x26, x2
    ee50:	5280001b 	mov	w27, #0x0                   	// #0
    ee54:	7100243f 	cmp	w1, #0x9
    ee58:	54ff9868 	b.hi	e164 <_vfiprintf_r+0x204>  // b.pmore
    ee5c:	d503201f 	nop
    ee60:	38401440 	ldrb	w0, [x2], #1
    ee64:	0b1b0b7b 	add	w27, w27, w27, lsl #2
    ee68:	0b1b043b 	add	w27, w1, w27, lsl #1
    ee6c:	5100c001 	sub	w1, w0, #0x30
    ee70:	7100243f 	cmp	w1, #0x9
    ee74:	54ffff69 	b.ls	ee60 <_vfiprintf_r+0xf00>  // b.plast
    ee78:	7100037f 	cmp	w27, #0x0
    ee7c:	aa0203fa 	mov	x26, x2
    ee80:	5a9fa37b 	csinv	w27, w27, wzr, ge	// ge = tcont
    ee84:	17fffcb8 	b	e164 <_vfiprintf_r+0x204>
    ee88:	b94067e0 	ldr	w0, [sp, #100]
    ee8c:	37f80da0 	tbnz	w0, #31, f040 <_vfiprintf_r+0x10e0>
    ee90:	91002f00 	add	x0, x24, #0xb
    ee94:	927df000 	and	x0, x0, #0xfffffffffffffff8
    ee98:	b9400315 	ldr	w21, [x24]
    ee9c:	37ffe6b5 	tbnz	w21, #31, eb70 <_vfiprintf_r+0xc10>
    eea0:	aa0003f8 	mov	x24, x0
    eea4:	39400340 	ldrb	w0, [x26]
    eea8:	17fffcae 	b	e160 <_vfiprintf_r+0x200>
    eeac:	aa1303e0 	mov	x0, x19
    eeb0:	b9006be6 	str	w6, [sp, #104]
    eeb4:	97ffe423 	bl	7f40 <_localeconv_r>
    eeb8:	f9400400 	ldr	x0, [x0, #8]
    eebc:	f9005be0 	str	x0, [sp, #176]
    eec0:	97ffcd90 	bl	2500 <strlen>
    eec4:	aa0003e1 	mov	x1, x0
    eec8:	aa1303e0 	mov	x0, x19
    eecc:	f90053e1 	str	x1, [sp, #160]
    eed0:	97ffe41c 	bl	7f40 <_localeconv_r>
    eed4:	f9400801 	ldr	x1, [x0, #16]
    eed8:	f90057e1 	str	x1, [sp, #168]
    eedc:	f94053e0 	ldr	x0, [sp, #160]
    eee0:	b9406be6 	ldr	w6, [sp, #104]
    eee4:	f100001f 	cmp	x0, #0x0
    eee8:	39400340 	ldrb	w0, [x26]
    eeec:	fa401824 	ccmp	x1, #0x0, #0x4, ne	// ne = any
    eef0:	54ff9380 	b.eq	e160 <_vfiprintf_r+0x200>  // b.none
    eef4:	39400022 	ldrb	w2, [x1]
    eef8:	321600c1 	orr	w1, w6, #0x400
    eefc:	7100005f 	cmp	w2, #0x0
    ef00:	1a861026 	csel	w6, w1, w6, ne	// ne = any
    ef04:	17fffc97 	b	e160 <_vfiprintf_r+0x200>
    ef08:	39400340 	ldrb	w0, [x26]
    ef0c:	320000c6 	orr	w6, w6, #0x1
    ef10:	17fffc94 	b	e160 <_vfiprintf_r+0x200>
    ef14:	3943bfe1 	ldrb	w1, [sp, #239]
    ef18:	39400340 	ldrb	w0, [x26]
    ef1c:	35ff9221 	cbnz	w1, e160 <_vfiprintf_r+0x200>
    ef20:	52800401 	mov	w1, #0x20                  	// #32
    ef24:	3903bfe1 	strb	w1, [sp, #239]
    ef28:	17fffc8e 	b	e160 <_vfiprintf_r+0x200>
    ef2c:	910633e3 	add	x3, sp, #0x18c
    ef30:	aa0303e8 	mov	x8, x3
    ef34:	d503201f 	nop
    ef38:	d503201f 	nop
    ef3c:	d503201f 	nop
    ef40:	12000801 	and	w1, w0, #0x7
    ef44:	aa0803e2 	mov	x2, x8
    ef48:	1100c021 	add	w1, w1, #0x30
    ef4c:	381ffd01 	strb	w1, [x8, #-1]!
    ef50:	d343fc00 	lsr	x0, x0, #3
    ef54:	b5ffff60 	cbnz	x0, ef40 <_vfiprintf_r+0xfe0>
    ef58:	7100c03f 	cmp	w1, #0x30
    ef5c:	1a9f07e0 	cset	w0, ne	// ne = any
    ef60:	6a0000df 	tst	w6, w0
    ef64:	54001a41 	b.ne	f2ac <_vfiprintf_r+0x134c>  // b.any
    ef68:	cb080063 	sub	x3, x3, x8
    ef6c:	6b03037f 	cmp	w27, w3
    ef70:	2a0303e9 	mov	w9, w3
    ef74:	1a83a375 	csel	w21, w27, w3, ge	// ge = tcont
    ef78:	f90037ff 	str	xzr, [sp, #104]
    ef7c:	17fffc8b 	b	e1a8 <_vfiprintf_r+0x248>
    ef80:	910633e8 	add	x8, sp, #0x18c
    ef84:	52800009 	mov	w9, #0x0                   	// #0
    ef88:	5280001b 	mov	w27, #0x0                   	// #0
    ef8c:	f90037ff 	str	xzr, [sp, #104]
    ef90:	17fffc86 	b	e1a8 <_vfiprintf_r+0x248>
    ef94:	366f8261 	tbz	w1, #13, dfe0 <_vfiprintf_r+0x80>
    ef98:	12800019 	mov	w25, #0xffffffff            	// #-1
    ef9c:	17fffdb3 	b	e668 <_vfiprintf_r+0x708>
    efa0:	2a0b03e4 	mov	w4, w11
    efa4:	5280000b 	mov	w11, #0x0                   	// #0
    efa8:	17fffcc2 	b	e2b0 <_vfiprintf_r+0x350>
    efac:	2a0603e1 	mov	w1, w6
    efb0:	b94067e0 	ldr	w0, [sp, #100]
    efb4:	37f82fc0 	tbnz	w0, #31, f5ac <_vfiprintf_r+0x164c>
    efb8:	91003f02 	add	x2, x24, #0xf
    efbc:	aa1803e0 	mov	x0, x24
    efc0:	927df058 	and	x24, x2, #0xfffffffffffffff8
    efc4:	f9400000 	ldr	x0, [x0]
    efc8:	2a0103e6 	mov	w6, w1
    efcc:	aa0003f5 	mov	x21, x0
    efd0:	17fffe55 	b	e924 <_vfiprintf_r+0x9c4>
    efd4:	37206a26 	tbnz	w6, #4, fd18 <_vfiprintf_r+0x1db8>
    efd8:	b94067e0 	ldr	w0, [sp, #100]
    efdc:	363027c6 	tbz	w6, #6, f4d4 <_vfiprintf_r+0x1574>
    efe0:	37f83d40 	tbnz	w0, #31, f788 <_vfiprintf_r+0x1828>
    efe4:	91002f01 	add	x1, x24, #0xb
    efe8:	aa1803e0 	mov	x0, x24
    efec:	927df038 	and	x24, x1, #0xfffffffffffffff8
    eff0:	3903bfff 	strb	wzr, [sp, #239]
    eff4:	79400015 	ldrh	w21, [x0]
    eff8:	37ffe4db 	tbnz	w27, #31, ec90 <_vfiprintf_r+0xd30>
    effc:	f10002bf 	cmp	x21, #0x0
    f000:	121878c6 	and	w6, w6, #0xffffff7f
    f004:	7a400b60 	ccmp	w27, #0x0, #0x0, eq	// eq = none
    f008:	54ffe441 	b.ne	ec90 <_vfiprintf_r+0xd30>  // b.any
    f00c:	17ffff0b 	b	ec38 <_vfiprintf_r+0xcd8>
    f010:	b94067e0 	ldr	w0, [sp, #100]
    f014:	2a0603e1 	mov	w1, w6
    f018:	36ffdc80 	tbz	w0, #31, eba8 <_vfiprintf_r+0xc48>
    f01c:	b94067e0 	ldr	w0, [sp, #100]
    f020:	11002002 	add	w2, w0, #0x8
    f024:	7100005f 	cmp	w2, #0x0
    f028:	540023cd 	b.le	f4a0 <_vfiprintf_r+0x1540>
    f02c:	91003f03 	add	x3, x24, #0xf
    f030:	aa1803e0 	mov	x0, x24
    f034:	927df078 	and	x24, x3, #0xfffffffffffffff8
    f038:	b90067e2 	str	w2, [sp, #100]
    f03c:	17fffede 	b	ebb4 <_vfiprintf_r+0xc54>
    f040:	b94067e0 	ldr	w0, [sp, #100]
    f044:	11002001 	add	w1, w0, #0x8
    f048:	7100003f 	cmp	w1, #0x0
    f04c:	54002fad 	b.le	f640 <_vfiprintf_r+0x16e0>
    f050:	91002f00 	add	x0, x24, #0xb
    f054:	b90067e1 	str	w1, [sp, #100]
    f058:	927df000 	and	x0, x0, #0xfffffffffffffff8
    f05c:	17ffff8f 	b	ee98 <_vfiprintf_r+0xf38>
    f060:	b94067e0 	ldr	w0, [sp, #100]
    f064:	11002000 	add	w0, w0, #0x8
    f068:	7100001f 	cmp	w0, #0x0
    f06c:	54002f8d 	b.le	f65c <_vfiprintf_r+0x16fc>
    f070:	91003f03 	add	x3, x24, #0xf
    f074:	b90067e0 	str	w0, [sp, #100]
    f078:	927df063 	and	x3, x3, #0xfffffffffffffff8
    f07c:	17ffff26 	b	ed14 <_vfiprintf_r+0xdb4>
    f080:	b94067e1 	ldr	w1, [sp, #100]
    f084:	11002022 	add	w2, w1, #0x8
    f088:	7100005f 	cmp	w2, #0x0
    f08c:	54002d0d 	b.le	f62c <_vfiprintf_r+0x16cc>
    f090:	91003f03 	add	x3, x24, #0xf
    f094:	aa1803e1 	mov	x1, x24
    f098:	927df078 	and	x24, x3, #0xfffffffffffffff8
    f09c:	b90067e2 	str	w2, [sp, #100]
    f0a0:	17fffe74 	b	ea70 <_vfiprintf_r+0xb10>
    f0a4:	b94067e1 	ldr	w1, [sp, #100]
    f0a8:	11002022 	add	w2, w1, #0x8
    f0ac:	7100005f 	cmp	w2, #0x0
    f0b0:	54002b4d 	b.le	f618 <_vfiprintf_r+0x16b8>
    f0b4:	91003f03 	add	x3, x24, #0xf
    f0b8:	aa1803e1 	mov	x1, x24
    f0bc:	927df078 	and	x24, x3, #0xfffffffffffffff8
    f0c0:	b90067e2 	str	w2, [sp, #100]
    f0c4:	17fffeec 	b	ec74 <_vfiprintf_r+0xd14>
    f0c8:	b94067e0 	ldr	w0, [sp, #100]
    f0cc:	11002001 	add	w1, w0, #0x8
    f0d0:	7100003f 	cmp	w1, #0x0
    f0d4:	54002d2d 	b.le	f678 <_vfiprintf_r+0x1718>
    f0d8:	91003f02 	add	x2, x24, #0xf
    f0dc:	aa1803e0 	mov	x0, x24
    f0e0:	927df058 	and	x24, x2, #0xfffffffffffffff8
    f0e4:	b90067e1 	str	w1, [sp, #100]
    f0e8:	17fffe26 	b	e980 <_vfiprintf_r+0xa20>
    f0ec:	b94067e0 	ldr	w0, [sp, #100]
    f0f0:	37f83c00 	tbnz	w0, #31, f870 <_vfiprintf_r+0x1910>
    f0f4:	91002f01 	add	x1, x24, #0xb
    f0f8:	aa1803e0 	mov	x0, x24
    f0fc:	927df038 	and	x24, x1, #0xfffffffffffffff8
    f100:	b9400000 	ldr	w0, [x0]
    f104:	52800035 	mov	w21, #0x1                   	// #1
    f108:	9104a3fb 	add	x27, sp, #0x128
    f10c:	2a1503e9 	mov	w9, w21
    f110:	3904a3e0 	strb	w0, [sp, #296]
    f114:	17fffe92 	b	eb5c <_vfiprintf_r+0xbfc>
    f118:	39400740 	ldrb	w0, [x26, #1]
    f11c:	321b00c6 	orr	w6, w6, #0x20
    f120:	9100075a 	add	x26, x26, #0x1
    f124:	17fffc0f 	b	e160 <_vfiprintf_r+0x200>
    f128:	39400740 	ldrb	w0, [x26, #1]
    f12c:	321700c6 	orr	w6, w6, #0x200
    f130:	9100075a 	add	x26, x26, #0x1
    f134:	17fffc0b 	b	e160 <_vfiprintf_r+0x200>
    f138:	b94067e0 	ldr	w0, [sp, #100]
    f13c:	11002001 	add	w1, w0, #0x8
    f140:	7100003f 	cmp	w1, #0x0
    f144:	54003eed 	b.le	f920 <_vfiprintf_r+0x19c0>
    f148:	91003f02 	add	x2, x24, #0xf
    f14c:	aa1803e0 	mov	x0, x24
    f150:	927df058 	and	x24, x2, #0xfffffffffffffff8
    f154:	b90067e1 	str	w1, [sp, #100]
    f158:	17ffff28 	b	edf8 <_vfiprintf_r+0xe98>
    f15c:	b0000002 	adrp	x2, 10000 <_raise_r+0x40>
    f160:	2a1503e7 	mov	w7, w21
    f164:	9123c042 	add	x2, x2, #0x8f0
    f168:	b94067e1 	ldr	w1, [sp, #100]
    f16c:	37280266 	tbnz	w6, #5, f1b8 <_vfiprintf_r+0x1258>
    f170:	37200246 	tbnz	w6, #4, f1b8 <_vfiprintf_r+0x1258>
    f174:	363018a6 	tbz	w6, #6, f488 <_vfiprintf_r+0x1528>
    f178:	37f832c1 	tbnz	w1, #31, f7d0 <_vfiprintf_r+0x1870>
    f17c:	91002f03 	add	x3, x24, #0xb
    f180:	79400301 	ldrh	w1, [x24]
    f184:	927df063 	and	x3, x3, #0xfffffffffffffff8
    f188:	14000010 	b	f1c8 <_vfiprintf_r+0x1268>
    f18c:	b0000002 	adrp	x2, 10000 <_raise_r+0x40>
    f190:	2a1503e7 	mov	w7, w21
    f194:	91236042 	add	x2, x2, #0x8d8
    f198:	17fffff4 	b	f168 <_vfiprintf_r+0x1208>
    f19c:	4b1500ea 	sub	w10, w7, w21
    f1a0:	f90037ff 	str	xzr, [sp, #104]
    f1a4:	7100015f 	cmp	w10, #0x0
    f1a8:	54ffa84c 	b.gt	e6b0 <_vfiprintf_r+0x750>
    f1ac:	34ff898c 	cbz	w12, e2dc <_vfiprintf_r+0x37c>
    f1b0:	52800044 	mov	w4, #0x2                   	// #2
    f1b4:	17fffc3f 	b	e2b0 <_vfiprintf_r+0x350>
    f1b8:	37f802e1 	tbnz	w1, #31, f214 <_vfiprintf_r+0x12b4>
    f1bc:	91003f03 	add	x3, x24, #0xf
    f1c0:	927df063 	and	x3, x3, #0xfffffffffffffff8
    f1c4:	f9400301 	ldr	x1, [x24]
    f1c8:	f100003f 	cmp	x1, #0x0
    f1cc:	1a9f07e4 	cset	w4, ne	// ne = any
    f1d0:	3903bfff 	strb	wzr, [sp, #239]
    f1d4:	6a0400df 	tst	w6, w4
    f1d8:	540007e1 	b.ne	f2d4 <_vfiprintf_r+0x1374>  // b.any
    f1dc:	7100037f 	cmp	w27, #0x0
    f1e0:	540002eb 	b.lt	f23c <_vfiprintf_r+0x12dc>  // b.tstop
    f1e4:	12809000 	mov	w0, #0xfffffb7f            	// #-1153
    f1e8:	7a400880 	ccmp	w4, #0x0, #0x0, eq	// eq = none
    f1ec:	0a0000c6 	and	w6, w6, w0
    f1f0:	54ffdaa1 	b.ne	ed44 <_vfiprintf_r+0xde4>  // b.any
    f1f4:	3943bfec 	ldrb	w12, [sp, #239]
    f1f8:	aa0303f8 	mov	x24, x3
    f1fc:	121f00c4 	and	w4, w6, #0x2
    f200:	910633e8 	add	x8, sp, #0x18c
    f204:	52800015 	mov	w21, #0x0                   	// #0
    f208:	52800009 	mov	w9, #0x0                   	// #0
    f20c:	5280001b 	mov	w27, #0x0                   	// #0
    f210:	17fffeaa 	b	ecb8 <_vfiprintf_r+0xd58>
    f214:	b94067e1 	ldr	w1, [sp, #100]
    f218:	11002021 	add	w1, w1, #0x8
    f21c:	7100003f 	cmp	w1, #0x0
    f220:	540017cd 	b.le	f518 <_vfiprintf_r+0x15b8>
    f224:	91003f03 	add	x3, x24, #0xf
    f228:	b90067e1 	str	w1, [sp, #100]
    f22c:	927df063 	and	x3, x3, #0xfffffffffffffff8
    f230:	17ffffe5 	b	f1c4 <_vfiprintf_r+0x1264>
    f234:	2a0003e6 	mov	w6, w0
    f238:	17fffe96 	b	ec90 <_vfiprintf_r+0xd30>
    f23c:	121578c6 	and	w6, w6, #0xfffffbff
    f240:	aa0303f8 	mov	x24, x3
    f244:	121f00c4 	and	w4, w6, #0x2
    f248:	5280000c 	mov	w12, #0x0                   	// #0
    f24c:	17fffec1 	b	ed50 <_vfiprintf_r+0xdf0>
    f250:	910443e2 	add	x2, sp, #0x110
    f254:	aa1603e1 	mov	x1, x22
    f258:	aa1303e0 	mov	x0, x19
    f25c:	b90083e7 	str	w7, [sp, #128]
    f260:	b9008beb 	str	w11, [sp, #136]
    f264:	f9004be8 	str	x8, [sp, #144]
    f268:	b9009be6 	str	w6, [sp, #152]
    f26c:	b900bbe9 	str	w9, [sp, #184]
    f270:	97ffdb74 	bl	6040 <__sprint_r>
    f274:	35ff9e80 	cbnz	w0, e644 <_vfiprintf_r+0x6e4>
    f278:	3943bfe2 	ldrb	w2, [sp, #239]
    f27c:	f9404be8 	ldr	x8, [sp, #144]
    f280:	f94093e1 	ldr	x1, [sp, #288]
    f284:	b94083e7 	ldr	w7, [sp, #128]
    f288:	b9408beb 	ldr	w11, [sp, #136]
    f28c:	b9409be6 	ldr	w6, [sp, #152]
    f290:	b940bbe9 	ldr	w9, [sp, #184]
    f294:	b9411be0 	ldr	w0, [sp, #280]
    f298:	350014e2 	cbnz	w2, f534 <_vfiprintf_r+0x15d4>
    f29c:	aa1703fc 	mov	x28, x23
    f2a0:	34ff79ab 	cbz	w11, e1d4 <_vfiprintf_r+0x274>
    f2a4:	5280000b 	mov	w11, #0x0                   	// #0
    f2a8:	17fffc0d 	b	e2dc <_vfiprintf_r+0x37c>
    f2ac:	d1000842 	sub	x2, x2, #0x2
    f2b0:	52800600 	mov	w0, #0x30                  	// #48
    f2b4:	cb020063 	sub	x3, x3, x2
    f2b8:	381ff100 	sturb	w0, [x8, #-1]
    f2bc:	6b03037f 	cmp	w27, w3
    f2c0:	2a0303e9 	mov	w9, w3
    f2c4:	1a83a375 	csel	w21, w27, w3, ge	// ge = tcont
    f2c8:	aa0203e8 	mov	x8, x2
    f2cc:	f90037ff 	str	xzr, [sp, #104]
    f2d0:	17fffbb6 	b	e1a8 <_vfiprintf_r+0x248>
    f2d4:	52800604 	mov	w4, #0x30                  	// #48
    f2d8:	3903c3e4 	strb	w4, [sp, #240]
    f2dc:	3903c7e0 	strb	w0, [sp, #241]
    f2e0:	37f8179b 	tbnz	w27, #31, f5d0 <_vfiprintf_r+0x1670>
    f2e4:	12809000 	mov	w0, #0xfffffb7f            	// #-1153
    f2e8:	0a0000c0 	and	w0, w6, w0
    f2ec:	321f0006 	orr	w6, w0, #0x2
    f2f0:	17fffe95 	b	ed44 <_vfiprintf_r+0xde4>
    f2f4:	910403e0 	add	x0, sp, #0x100
    f2f8:	d2800102 	mov	x2, #0x8                   	// #8
    f2fc:	52800001 	mov	w1, #0x0                   	// #0
    f300:	f90037e8 	str	x8, [sp, #104]
    f304:	b90083e7 	str	w7, [sp, #128]
    f308:	b9008be6 	str	w6, [sp, #136]
    f30c:	f90087e8 	str	x8, [sp, #264]
    f310:	97ffcc2c 	bl	23c0 <memset>
    f314:	f94037e8 	ldr	x8, [sp, #104]
    f318:	b94083e7 	ldr	w7, [sp, #128]
    f31c:	b9408be6 	ldr	w6, [sp, #136]
    f320:	37f8125b 	tbnz	w27, #31, f568 <_vfiprintf_r+0x1608>
    f324:	d2800015 	mov	x21, #0x0                   	// #0
    f328:	52800009 	mov	w9, #0x0                   	// #0
    f32c:	f90037f6 	str	x22, [sp, #104]
    f330:	aa1503f6 	mov	x22, x21
    f334:	2a0903f5 	mov	w21, w9
    f338:	b90083e7 	str	w7, [sp, #128]
    f33c:	f90047e8 	str	x8, [sp, #136]
    f340:	b90093e6 	str	w6, [sp, #144]
    f344:	1400000d 	b	f378 <_vfiprintf_r+0x1418>
    f348:	910403e3 	add	x3, sp, #0x100
    f34c:	9104a3e1 	add	x1, sp, #0x128
    f350:	aa1303e0 	mov	x0, x19
    f354:	97fff763 	bl	d0e0 <_wcrtomb_r>
    f358:	3100041f 	cmn	w0, #0x1
    f35c:	540030c0 	b.eq	f974 <_vfiprintf_r+0x1a14>  // b.none
    f360:	0b0002a0 	add	w0, w21, w0
    f364:	6b1b001f 	cmp	w0, w27
    f368:	540000ec 	b.gt	f384 <_vfiprintf_r+0x1424>
    f36c:	910012d6 	add	x22, x22, #0x4
    f370:	54003920 	b.eq	fa94 <_vfiprintf_r+0x1b34>  // b.none
    f374:	2a0003f5 	mov	w21, w0
    f378:	f94087e0 	ldr	x0, [sp, #264]
    f37c:	b8766802 	ldr	w2, [x0, x22]
    f380:	35fffe42 	cbnz	w2, f348 <_vfiprintf_r+0x13e8>
    f384:	f94037f6 	ldr	x22, [sp, #104]
    f388:	2a1503e9 	mov	w9, w21
    f38c:	f94047e8 	ldr	x8, [sp, #136]
    f390:	b94083e7 	ldr	w7, [sp, #128]
    f394:	b94093e6 	ldr	w6, [sp, #144]
    f398:	34001349 	cbz	w9, f600 <_vfiprintf_r+0x16a0>
    f39c:	71018d3f 	cmp	w9, #0x63
    f3a0:	5400234c 	b.gt	f808 <_vfiprintf_r+0x18a8>
    f3a4:	9104a3e8 	add	x8, sp, #0x128
    f3a8:	f90037ff 	str	xzr, [sp, #104]
    f3ac:	d2800102 	mov	x2, #0x8                   	// #8
    f3b0:	52800001 	mov	w1, #0x0                   	// #0
    f3b4:	910403e0 	add	x0, sp, #0x100
    f3b8:	f90043e8 	str	x8, [sp, #128]
    f3bc:	b9008be9 	str	w9, [sp, #136]
    f3c0:	b90093e7 	str	w7, [sp, #144]
    f3c4:	b9009be6 	str	w6, [sp, #152]
    f3c8:	97ffcbfe 	bl	23c0 <memset>
    f3cc:	f94043e8 	ldr	x8, [sp, #128]
    f3d0:	910403e4 	add	x4, sp, #0x100
    f3d4:	b9408be9 	ldr	w9, [sp, #136]
    f3d8:	910423e2 	add	x2, sp, #0x108
    f3dc:	aa0803e1 	mov	x1, x8
    f3e0:	aa1303e0 	mov	x0, x19
    f3e4:	b9008be9 	str	w9, [sp, #136]
    f3e8:	93407d3b 	sxtw	x27, w9
    f3ec:	aa1b03e3 	mov	x3, x27
    f3f0:	97fff78c 	bl	d220 <_wcsrtombs_r>
    f3f4:	f94043e8 	ldr	x8, [sp, #128]
    f3f8:	eb00037f 	cmp	x27, x0
    f3fc:	b9408be9 	ldr	w9, [sp, #136]
    f400:	b94093e7 	ldr	w7, [sp, #144]
    f404:	b9409be6 	ldr	w6, [sp, #152]
    f408:	540048c1 	b.ne	fd20 <_vfiprintf_r+0x1dc0>  // b.any
    f40c:	3829c91f 	strb	wzr, [x8, w9, sxtw]
    f410:	0aa97d35 	bic	w21, w9, w9, asr #31
    f414:	3943bfe0 	ldrb	w0, [sp, #239]
    f418:	34002940 	cbz	w0, f940 <_vfiprintf_r+0x19e0>
    f41c:	110006b5 	add	w21, w21, #0x1
    f420:	5280001b 	mov	w27, #0x0                   	// #0
    f424:	17fffb61 	b	e1a8 <_vfiprintf_r+0x248>
    f428:	b0000002 	adrp	x2, 10000 <_raise_r+0x40>
    f42c:	321f00c6 	orr	w6, w6, #0x2
    f430:	aa0303f8 	mov	x24, x3
    f434:	91236042 	add	x2, x2, #0x8d8
    f438:	5280000c 	mov	w12, #0x0                   	// #0
    f43c:	52800044 	mov	w4, #0x2                   	// #2
    f440:	17fffe44 	b	ed50 <_vfiprintf_r+0xdf0>
    f444:	aa1303e0 	mov	x0, x19
    f448:	97ffdce6 	bl	67e0 <__sinit>
    f44c:	17fffadc 	b	dfbc <_vfiprintf_r+0x5c>
    f450:	71001b7f 	cmp	w27, #0x6
    f454:	528000c3 	mov	w3, #0x6                   	// #6
    f458:	1a839375 	csel	w21, w27, w3, ls	// ls = plast
    f45c:	b0000008 	adrp	x8, 10000 <_raise_r+0x40>
    f460:	2a1503e9 	mov	w9, w21
    f464:	91242108 	add	x8, x8, #0x908
    f468:	5280001b 	mov	w27, #0x0                   	// #0
    f46c:	f90037ff 	str	xzr, [sp, #104]
    f470:	17fffb4e 	b	e1a8 <_vfiprintf_r+0x248>
    f474:	f94093e0 	ldr	x0, [sp, #288]
    f478:	b5002680 	cbnz	x0, f948 <_vfiprintf_r+0x19e8>
    f47c:	79c022c0 	ldrsh	w0, [x22, #16]
    f480:	b9011bff 	str	wzr, [sp, #280]
    f484:	17fffc76 	b	e65c <_vfiprintf_r+0x6fc>
    f488:	364812e6 	tbz	w6, #9, f6e4 <_vfiprintf_r+0x1784>
    f48c:	37f82981 	tbnz	w1, #31, f9bc <_vfiprintf_r+0x1a5c>
    f490:	91002f03 	add	x3, x24, #0xb
    f494:	39400301 	ldrb	w1, [x24]
    f498:	927df063 	and	x3, x3, #0xfffffffffffffff8
    f49c:	17ffff4b 	b	f1c8 <_vfiprintf_r+0x1268>
    f4a0:	f9403fe3 	ldr	x3, [sp, #120]
    f4a4:	b94067e0 	ldr	w0, [sp, #100]
    f4a8:	b90067e2 	str	w2, [sp, #100]
    f4ac:	8b20c060 	add	x0, x3, w0, sxtw
    f4b0:	17fffdc1 	b	ebb4 <_vfiprintf_r+0xc54>
    f4b4:	36481226 	tbz	w6, #9, f6f8 <_vfiprintf_r+0x1798>
    f4b8:	37f830c0 	tbnz	w0, #31, fad0 <_vfiprintf_r+0x1b70>
    f4bc:	91002f01 	add	x1, x24, #0xb
    f4c0:	aa1803e0 	mov	x0, x24
    f4c4:	927df038 	and	x24, x1, #0xfffffffffffffff8
    f4c8:	39800015 	ldrsb	x21, [x0]
    f4cc:	aa1503e0 	mov	x0, x21
    f4d0:	17fffd15 	b	e924 <_vfiprintf_r+0x9c4>
    f4d4:	36480f86 	tbz	w6, #9, f6c4 <_vfiprintf_r+0x1764>
    f4d8:	37f82a80 	tbnz	w0, #31, fa28 <_vfiprintf_r+0x1ac8>
    f4dc:	91002f01 	add	x1, x24, #0xb
    f4e0:	aa1803e0 	mov	x0, x24
    f4e4:	927df038 	and	x24, x1, #0xfffffffffffffff8
    f4e8:	3903bfff 	strb	wzr, [sp, #239]
    f4ec:	39400015 	ldrb	w21, [x0]
    f4f0:	36ffd87b 	tbz	w27, #31, effc <_vfiprintf_r+0x109c>
    f4f4:	17fffde7 	b	ec90 <_vfiprintf_r+0xd30>
    f4f8:	36480ca6 	tbz	w6, #9, f68c <_vfiprintf_r+0x172c>
    f4fc:	37f82a80 	tbnz	w0, #31, fa4c <_vfiprintf_r+0x1aec>
    f500:	91002f01 	add	x1, x24, #0xb
    f504:	aa1803e0 	mov	x0, x24
    f508:	927df038 	and	x24, x1, #0xfffffffffffffff8
    f50c:	39400000 	ldrb	w0, [x0]
    f510:	2a0603e1 	mov	w1, w6
    f514:	17fffda9 	b	ebb8 <_vfiprintf_r+0xc58>
    f518:	f9403fe4 	ldr	x4, [sp, #120]
    f51c:	b94067e3 	ldr	w3, [sp, #100]
    f520:	b90067e1 	str	w1, [sp, #100]
    f524:	8b23c084 	add	x4, x4, w3, sxtw
    f528:	aa1803e3 	mov	x3, x24
    f52c:	aa0403f8 	mov	x24, x4
    f530:	17ffff25 	b	f1c4 <_vfiprintf_r+0x1264>
    f534:	2a0b03e4 	mov	w4, w11
    f538:	aa1703fc 	mov	x28, x23
    f53c:	5280000b 	mov	w11, #0x0                   	// #0
    f540:	17fffb5c 	b	e2b0 <_vfiprintf_r+0x350>
    f544:	b94067e0 	ldr	w0, [sp, #100]
    f548:	11002001 	add	w1, w0, #0x8
    f54c:	7100003f 	cmp	w1, #0x0
    f550:	5400112d 	b.le	f774 <_vfiprintf_r+0x1814>
    f554:	91002f02 	add	x2, x24, #0xb
    f558:	aa1803e0 	mov	x0, x24
    f55c:	927df058 	and	x24, x2, #0xfffffffffffffff8
    f560:	b90067e1 	str	w1, [sp, #100]
    f564:	17fffd70 	b	eb24 <_vfiprintf_r+0xbc4>
    f568:	910403e4 	add	x4, sp, #0x100
    f56c:	910423e2 	add	x2, sp, #0x108
    f570:	aa1303e0 	mov	x0, x19
    f574:	d2800003 	mov	x3, #0x0                   	// #0
    f578:	d2800001 	mov	x1, #0x0                   	// #0
    f57c:	b9006be7 	str	w7, [sp, #104]
    f580:	f90043e8 	str	x8, [sp, #128]
    f584:	b9008be6 	str	w6, [sp, #136]
    f588:	97fff726 	bl	d220 <_wcsrtombs_r>
    f58c:	f94043e8 	ldr	x8, [sp, #128]
    f590:	2a0003e9 	mov	w9, w0
    f594:	b9406be7 	ldr	w7, [sp, #104]
    f598:	3100041f 	cmn	w0, #0x1
    f59c:	b9408be6 	ldr	w6, [sp, #136]
    f5a0:	54001ec0 	b.eq	f978 <_vfiprintf_r+0x1a18>  // b.none
    f5a4:	f90087e8 	str	x8, [sp, #264]
    f5a8:	17ffff7c 	b	f398 <_vfiprintf_r+0x1438>
    f5ac:	b94067e0 	ldr	w0, [sp, #100]
    f5b0:	11002002 	add	w2, w0, #0x8
    f5b4:	7100005f 	cmp	w2, #0x0
    f5b8:	540011ed 	b.le	f7f4 <_vfiprintf_r+0x1894>
    f5bc:	91003f03 	add	x3, x24, #0xf
    f5c0:	aa1803e0 	mov	x0, x24
    f5c4:	927df078 	and	x24, x3, #0xfffffffffffffff8
    f5c8:	b90067e2 	str	w2, [sp, #100]
    f5cc:	17fffe7e 	b	efc4 <_vfiprintf_r+0x1064>
    f5d0:	121578c6 	and	w6, w6, #0xfffffbff
    f5d4:	321f00c6 	orr	w6, w6, #0x2
    f5d8:	17ffff1a 	b	f240 <_vfiprintf_r+0x12e0>
    f5dc:	b94067e1 	ldr	w1, [sp, #100]
    f5e0:	11002022 	add	w2, w1, #0x8
    f5e4:	7100005f 	cmp	w2, #0x0
    f5e8:	540012cd 	b.le	f840 <_vfiprintf_r+0x18e0>
    f5ec:	91003f03 	add	x3, x24, #0xf
    f5f0:	aa1803e1 	mov	x1, x24
    f5f4:	927df078 	and	x24, x3, #0xfffffffffffffff8
    f5f8:	b90067e2 	str	w2, [sp, #100]
    f5fc:	17fffd88 	b	ec1c <_vfiprintf_r+0xcbc>
    f600:	3943bfe0 	ldrb	w0, [sp, #239]
    f604:	5280001b 	mov	w27, #0x0                   	// #0
    f608:	f90037ff 	str	xzr, [sp, #104]
    f60c:	7100001f 	cmp	w0, #0x0
    f610:	1a9f07f5 	cset	w21, ne	// ne = any
    f614:	17fffae5 	b	e1a8 <_vfiprintf_r+0x248>
    f618:	f9403fe3 	ldr	x3, [sp, #120]
    f61c:	b94067e1 	ldr	w1, [sp, #100]
    f620:	b90067e2 	str	w2, [sp, #100]
    f624:	8b21c061 	add	x1, x3, w1, sxtw
    f628:	17fffd93 	b	ec74 <_vfiprintf_r+0xd14>
    f62c:	f9403fe3 	ldr	x3, [sp, #120]
    f630:	b94067e1 	ldr	w1, [sp, #100]
    f634:	b90067e2 	str	w2, [sp, #100]
    f638:	8b21c061 	add	x1, x3, w1, sxtw
    f63c:	17fffd0d 	b	ea70 <_vfiprintf_r+0xb10>
    f640:	f9403fe2 	ldr	x2, [sp, #120]
    f644:	b94067e0 	ldr	w0, [sp, #100]
    f648:	b90067e1 	str	w1, [sp, #100]
    f64c:	8b20c042 	add	x2, x2, w0, sxtw
    f650:	aa1803e0 	mov	x0, x24
    f654:	aa0203f8 	mov	x24, x2
    f658:	17fffe10 	b	ee98 <_vfiprintf_r+0xf38>
    f65c:	f9403fe2 	ldr	x2, [sp, #120]
    f660:	aa1803e3 	mov	x3, x24
    f664:	b94067e1 	ldr	w1, [sp, #100]
    f668:	b90067e0 	str	w0, [sp, #100]
    f66c:	8b21c041 	add	x1, x2, w1, sxtw
    f670:	aa0103f8 	mov	x24, x1
    f674:	17fffda8 	b	ed14 <_vfiprintf_r+0xdb4>
    f678:	f9403fe2 	ldr	x2, [sp, #120]
    f67c:	b94067e0 	ldr	w0, [sp, #100]
    f680:	b90067e1 	str	w1, [sp, #100]
    f684:	8b20c040 	add	x0, x2, w0, sxtw
    f688:	17fffcbe 	b	e980 <_vfiprintf_r+0xa20>
    f68c:	37f81f20 	tbnz	w0, #31, fa70 <_vfiprintf_r+0x1b10>
    f690:	91002f01 	add	x1, x24, #0xb
    f694:	aa1803e0 	mov	x0, x24
    f698:	927df038 	and	x24, x1, #0xfffffffffffffff8
    f69c:	b9400000 	ldr	w0, [x0]
    f6a0:	2a0603e1 	mov	w1, w6
    f6a4:	17fffd45 	b	ebb8 <_vfiprintf_r+0xc58>
    f6a8:	37f81ae0 	tbnz	w0, #31, fa04 <_vfiprintf_r+0x1aa4>
    f6ac:	91003f01 	add	x1, x24, #0xf
    f6b0:	aa1803e0 	mov	x0, x24
    f6b4:	927df038 	and	x24, x1, #0xfffffffffffffff8
    f6b8:	f9400000 	ldr	x0, [x0]
    f6bc:	79000019 	strh	w25, [x0]
    f6c0:	17fffa5d 	b	e034 <_vfiprintf_r+0xd4>
    f6c4:	37f81f40 	tbnz	w0, #31, faac <_vfiprintf_r+0x1b4c>
    f6c8:	91002f01 	add	x1, x24, #0xb
    f6cc:	aa1803e0 	mov	x0, x24
    f6d0:	927df038 	and	x24, x1, #0xfffffffffffffff8
    f6d4:	3903bfff 	strb	wzr, [sp, #239]
    f6d8:	b9400015 	ldr	w21, [x0]
    f6dc:	36ffc91b 	tbz	w27, #31, effc <_vfiprintf_r+0x109c>
    f6e0:	17fffd6c 	b	ec90 <_vfiprintf_r+0xd30>
    f6e4:	37f815a1 	tbnz	w1, #31, f998 <_vfiprintf_r+0x1a38>
    f6e8:	91002f03 	add	x3, x24, #0xb
    f6ec:	b9400301 	ldr	w1, [x24]
    f6f0:	927df063 	and	x3, x3, #0xfffffffffffffff8
    f6f4:	17fffeb5 	b	f1c8 <_vfiprintf_r+0x1268>
    f6f8:	37f81740 	tbnz	w0, #31, f9e0 <_vfiprintf_r+0x1a80>
    f6fc:	91002f01 	add	x1, x24, #0xb
    f700:	aa1803e0 	mov	x0, x24
    f704:	927df038 	and	x24, x1, #0xfffffffffffffff8
    f708:	b9800015 	ldrsw	x21, [x0]
    f70c:	aa1503e0 	mov	x0, x21
    f710:	17fffc85 	b	e924 <_vfiprintf_r+0x9c4>
    f714:	aa0803e0 	mov	x0, x8
    f718:	f90037e8 	str	x8, [sp, #104]
    f71c:	b90083e7 	str	w7, [sp, #128]
    f720:	b9008be6 	str	w6, [sp, #136]
    f724:	97ffcb77 	bl	2500 <strlen>
    f728:	3943bfe1 	ldrb	w1, [sp, #239]
    f72c:	2a0003e9 	mov	w9, w0
    f730:	f94037e8 	ldr	x8, [sp, #104]
    f734:	0aa07c15 	bic	w21, w0, w0, asr #31
    f738:	b94083e7 	ldr	w7, [sp, #128]
    f73c:	b9408be6 	ldr	w6, [sp, #136]
    f740:	35ff9ca1 	cbnz	w1, ead4 <_vfiprintf_r+0xb74>
    f744:	5280001b 	mov	w27, #0x0                   	// #0
    f748:	f90037ff 	str	xzr, [sp, #104]
    f74c:	17fffa97 	b	e1a8 <_vfiprintf_r+0x248>
    f750:	b94067e0 	ldr	w0, [sp, #100]
    f754:	11002001 	add	w1, w0, #0x8
    f758:	7100003f 	cmp	w1, #0x0
    f75c:	54001e4d 	b.le	fb24 <_vfiprintf_r+0x1bc4>
    f760:	91002f02 	add	x2, x24, #0xb
    f764:	aa1803e0 	mov	x0, x24
    f768:	927df058 	and	x24, x2, #0xfffffffffffffff8
    f76c:	b90067e1 	str	w1, [sp, #100]
    f770:	17fffc6b 	b	e91c <_vfiprintf_r+0x9bc>
    f774:	f9403fe2 	ldr	x2, [sp, #120]
    f778:	b94067e0 	ldr	w0, [sp, #100]
    f77c:	b90067e1 	str	w1, [sp, #100]
    f780:	8b20c040 	add	x0, x2, w0, sxtw
    f784:	17fffce8 	b	eb24 <_vfiprintf_r+0xbc4>
    f788:	b94067e0 	ldr	w0, [sp, #100]
    f78c:	11002001 	add	w1, w0, #0x8
    f790:	7100003f 	cmp	w1, #0x0
    f794:	54001d2d 	b.le	fb38 <_vfiprintf_r+0x1bd8>
    f798:	91002f02 	add	x2, x24, #0xb
    f79c:	aa1803e0 	mov	x0, x24
    f7a0:	927df058 	and	x24, x2, #0xfffffffffffffff8
    f7a4:	b90067e1 	str	w1, [sp, #100]
    f7a8:	17fffe12 	b	eff0 <_vfiprintf_r+0x1090>
    f7ac:	b94067e0 	ldr	w0, [sp, #100]
    f7b0:	11002001 	add	w1, w0, #0x8
    f7b4:	7100003f 	cmp	w1, #0x0
    f7b8:	54001acd 	b.le	fb10 <_vfiprintf_r+0x1bb0>
    f7bc:	91002f02 	add	x2, x24, #0xb
    f7c0:	aa1803e0 	mov	x0, x24
    f7c4:	927df058 	and	x24, x2, #0xfffffffffffffff8
    f7c8:	b90067e1 	str	w1, [sp, #100]
    f7cc:	17fffd78 	b	edac <_vfiprintf_r+0xe4c>
    f7d0:	b94067e1 	ldr	w1, [sp, #100]
    f7d4:	11002021 	add	w1, w1, #0x8
    f7d8:	7100003f 	cmp	w1, #0x0
    f7dc:	54001b8d 	b.le	fb4c <_vfiprintf_r+0x1bec>
    f7e0:	91002f03 	add	x3, x24, #0xb
    f7e4:	b90067e1 	str	w1, [sp, #100]
    f7e8:	927df063 	and	x3, x3, #0xfffffffffffffff8
    f7ec:	79400301 	ldrh	w1, [x24]
    f7f0:	17fffe76 	b	f1c8 <_vfiprintf_r+0x1268>
    f7f4:	f9403fe3 	ldr	x3, [sp, #120]
    f7f8:	b94067e0 	ldr	w0, [sp, #100]
    f7fc:	b90067e2 	str	w2, [sp, #100]
    f800:	8b20c060 	add	x0, x3, w0, sxtw
    f804:	17fffdf0 	b	efc4 <_vfiprintf_r+0x1064>
    f808:	11000521 	add	w1, w9, #0x1
    f80c:	aa1303e0 	mov	x0, x19
    f810:	b9006be9 	str	w9, [sp, #104]
    f814:	93407c21 	sxtw	x1, w1
    f818:	b90083e7 	str	w7, [sp, #128]
    f81c:	b9008be6 	str	w6, [sp, #136]
    f820:	97ffeac0 	bl	a320 <_malloc_r>
    f824:	b9406be9 	ldr	w9, [sp, #104]
    f828:	aa0003e8 	mov	x8, x0
    f82c:	b94083e7 	ldr	w7, [sp, #128]
    f830:	b9408be6 	ldr	w6, [sp, #136]
    f834:	b4000a20 	cbz	x0, f978 <_vfiprintf_r+0x1a18>
    f838:	f90037e0 	str	x0, [sp, #104]
    f83c:	17fffedc 	b	f3ac <_vfiprintf_r+0x144c>
    f840:	f9403fe3 	ldr	x3, [sp, #120]
    f844:	b94067e1 	ldr	w1, [sp, #100]
    f848:	b90067e2 	str	w2, [sp, #100]
    f84c:	8b21c061 	add	x1, x3, w1, sxtw
    f850:	17fffcf3 	b	ec1c <_vfiprintf_r+0xcbc>
    f854:	f94052c0 	ldr	x0, [x22, #160]
    f858:	97ffcaca 	bl	2380 <__retarget_lock_release_recursive>
    f85c:	17fffa18 	b	e0bc <_vfiprintf_r+0x15c>
    f860:	f94052c0 	ldr	x0, [x22, #160]
    f864:	12800019 	mov	w25, #0xffffffff            	// #-1
    f868:	97ffcac6 	bl	2380 <__retarget_lock_release_recursive>
    f86c:	17fffb7f 	b	e668 <_vfiprintf_r+0x708>
    f870:	b94067e0 	ldr	w0, [sp, #100]
    f874:	11002001 	add	w1, w0, #0x8
    f878:	7100003f 	cmp	w1, #0x0
    f87c:	5400072d 	b.le	f960 <_vfiprintf_r+0x1a00>
    f880:	91002f02 	add	x2, x24, #0xb
    f884:	aa1803e0 	mov	x0, x24
    f888:	927df058 	and	x24, x2, #0xfffffffffffffff8
    f88c:	b90067e1 	str	w1, [sp, #100]
    f890:	17fffe1c 	b	f100 <_vfiprintf_r+0x11a0>
    f894:	f94053e2 	ldr	x2, [sp, #160]
    f898:	b90083e7 	str	w7, [sp, #128]
    f89c:	f9405be1 	ldr	x1, [sp, #176]
    f8a0:	cb02010a 	sub	x10, x8, x2
    f8a4:	aa0a03e0 	mov	x0, x10
    f8a8:	f90037ea 	str	x10, [sp, #104]
    f8ac:	b9008be6 	str	w6, [sp, #136]
    f8b0:	b90093e9 	str	w9, [sp, #144]
    f8b4:	f9004fe5 	str	x5, [sp, #152]
    f8b8:	f90057e3 	str	x3, [sp, #168]
    f8bc:	97ffde29 	bl	7160 <strncpy>
    f8c0:	b202e7e0 	mov	x0, #0xcccccccccccccccc    	// #-3689348814741910324
    f8c4:	39400661 	ldrb	w1, [x19, #1]
    f8c8:	f29999a0 	movk	x0, #0xcccd
    f8cc:	b202e7e4 	mov	x4, #0xcccccccccccccccc    	// #-3689348814741910324
    f8d0:	f94037ea 	ldr	x10, [sp, #104]
    f8d4:	9bc07eb5 	umulh	x21, x21, x0
    f8d8:	7100003f 	cmp	w1, #0x0
    f8dc:	b94083e7 	ldr	w7, [sp, #128]
    f8e0:	f9404fe5 	ldr	x5, [sp, #152]
    f8e4:	d343feb5 	lsr	x21, x21, #3
    f8e8:	f94057e3 	ldr	x3, [sp, #168]
    f8ec:	9a930673 	cinc	x19, x19, ne	// ne = any
    f8f0:	9bc07ea0 	umulh	x0, x21, x0
    f8f4:	b9408be6 	ldr	w6, [sp, #136]
    f8f8:	b94093e9 	ldr	w9, [sp, #144]
    f8fc:	d1000548 	sub	x8, x10, #0x1
    f900:	52800022 	mov	w2, #0x1                   	// #1
    f904:	f29999a4 	movk	x4, #0xcccd
    f908:	d343fc00 	lsr	x0, x0, #3
    f90c:	8b000800 	add	x0, x0, x0, lsl #2
    f910:	cb0006a0 	sub	x0, x21, x0, lsl #1
    f914:	1100c000 	add	w0, w0, #0x30
    f918:	381ff140 	sturb	w0, [x10, #-1]
    f91c:	17fffc3e 	b	ea14 <_vfiprintf_r+0xab4>
    f920:	f9403fe2 	ldr	x2, [sp, #120]
    f924:	b94067e0 	ldr	w0, [sp, #100]
    f928:	b90067e1 	str	w1, [sp, #100]
    f92c:	8b20c040 	add	x0, x2, w0, sxtw
    f930:	17fffd32 	b	edf8 <_vfiprintf_r+0xe98>
    f934:	340011c1 	cbz	w1, fb6c <_vfiprintf_r+0x1c0c>
    f938:	11000775 	add	w21, w27, #0x1
    f93c:	2a1b03e9 	mov	w9, w27
    f940:	5280001b 	mov	w27, #0x0                   	// #0
    f944:	17fffa19 	b	e1a8 <_vfiprintf_r+0x248>
    f948:	aa1303e0 	mov	x0, x19
    f94c:	910443e2 	add	x2, sp, #0x110
    f950:	aa1603e1 	mov	x1, x22
    f954:	97ffd9bb 	bl	6040 <__sprint_r>
    f958:	34ffd920 	cbz	w0, f47c <_vfiprintf_r+0x151c>
    f95c:	17fffb3f 	b	e658 <_vfiprintf_r+0x6f8>
    f960:	f9403fe2 	ldr	x2, [sp, #120]
    f964:	b94067e0 	ldr	w0, [sp, #100]
    f968:	b90067e1 	str	w1, [sp, #100]
    f96c:	8b20c040 	add	x0, x2, w0, sxtw
    f970:	17fffde4 	b	f100 <_vfiprintf_r+0x11a0>
    f974:	f94037f6 	ldr	x22, [sp, #104]
    f978:	79c022c0 	ldrsh	w0, [x22, #16]
    f97c:	b940b2c1 	ldr	w1, [x22, #176]
    f980:	321a0002 	orr	w2, w0, #0x40
    f984:	790022c2 	strh	w2, [x22, #16]
    f988:	37077981 	tbnz	w1, #0, e8b8 <_vfiprintf_r+0x958>
    f98c:	364f79c0 	tbz	w0, #9, e8c4 <_vfiprintf_r+0x964>
    f990:	12800019 	mov	w25, #0xffffffff            	// #-1
    f994:	17fffb35 	b	e668 <_vfiprintf_r+0x708>
    f998:	b94067e1 	ldr	w1, [sp, #100]
    f99c:	11002021 	add	w1, w1, #0x8
    f9a0:	7100003f 	cmp	w1, #0x0
    f9a4:	5400184d 	b.le	fcac <_vfiprintf_r+0x1d4c>
    f9a8:	91002f03 	add	x3, x24, #0xb
    f9ac:	b90067e1 	str	w1, [sp, #100]
    f9b0:	927df063 	and	x3, x3, #0xfffffffffffffff8
    f9b4:	b9400301 	ldr	w1, [x24]
    f9b8:	17fffe04 	b	f1c8 <_vfiprintf_r+0x1268>
    f9bc:	b94067e1 	ldr	w1, [sp, #100]
    f9c0:	11002021 	add	w1, w1, #0x8
    f9c4:	7100003f 	cmp	w1, #0x0
    f9c8:	5400158d 	b.le	fc78 <_vfiprintf_r+0x1d18>
    f9cc:	91002f03 	add	x3, x24, #0xb
    f9d0:	b90067e1 	str	w1, [sp, #100]
    f9d4:	927df063 	and	x3, x3, #0xfffffffffffffff8
    f9d8:	39400301 	ldrb	w1, [x24]
    f9dc:	17fffdfb 	b	f1c8 <_vfiprintf_r+0x1268>
    f9e0:	b94067e0 	ldr	w0, [sp, #100]
    f9e4:	11002001 	add	w1, w0, #0x8
    f9e8:	7100003f 	cmp	w1, #0x0
    f9ec:	540017ad 	b.le	fce0 <_vfiprintf_r+0x1d80>
    f9f0:	91002f02 	add	x2, x24, #0xb
    f9f4:	aa1803e0 	mov	x0, x24
    f9f8:	927df058 	and	x24, x2, #0xfffffffffffffff8
    f9fc:	b90067e1 	str	w1, [sp, #100]
    fa00:	17ffff42 	b	f708 <_vfiprintf_r+0x17a8>
    fa04:	b94067e0 	ldr	w0, [sp, #100]
    fa08:	11002001 	add	w1, w0, #0x8
    fa0c:	7100003f 	cmp	w1, #0x0
    fa10:	540015ed 	b.le	fccc <_vfiprintf_r+0x1d6c>
    fa14:	91003f02 	add	x2, x24, #0xf
    fa18:	aa1803e0 	mov	x0, x24
    fa1c:	927df058 	and	x24, x2, #0xfffffffffffffff8
    fa20:	b90067e1 	str	w1, [sp, #100]
    fa24:	17ffff25 	b	f6b8 <_vfiprintf_r+0x1758>
    fa28:	b94067e0 	ldr	w0, [sp, #100]
    fa2c:	11002001 	add	w1, w0, #0x8
    fa30:	7100003f 	cmp	w1, #0x0
    fa34:	54000f0d 	b.le	fc14 <_vfiprintf_r+0x1cb4>
    fa38:	91002f02 	add	x2, x24, #0xb
    fa3c:	aa1803e0 	mov	x0, x24
    fa40:	927df058 	and	x24, x2, #0xfffffffffffffff8
    fa44:	b90067e1 	str	w1, [sp, #100]
    fa48:	17fffea8 	b	f4e8 <_vfiprintf_r+0x1588>
    fa4c:	b94067e0 	ldr	w0, [sp, #100]
    fa50:	11002001 	add	w1, w0, #0x8
    fa54:	7100003f 	cmp	w1, #0x0
    fa58:	54000e8d 	b.le	fc28 <_vfiprintf_r+0x1cc8>
    fa5c:	91002f02 	add	x2, x24, #0xb
    fa60:	aa1803e0 	mov	x0, x24
    fa64:	927df058 	and	x24, x2, #0xfffffffffffffff8
    fa68:	b90067e1 	str	w1, [sp, #100]
    fa6c:	17fffea8 	b	f50c <_vfiprintf_r+0x15ac>
    fa70:	b94067e0 	ldr	w0, [sp, #100]
    fa74:	11002001 	add	w1, w0, #0x8
    fa78:	7100003f 	cmp	w1, #0x0
    fa7c:	54000b8d 	b.le	fbec <_vfiprintf_r+0x1c8c>
    fa80:	91002f02 	add	x2, x24, #0xb
    fa84:	aa1803e0 	mov	x0, x24
    fa88:	927df058 	and	x24, x2, #0xfffffffffffffff8
    fa8c:	b90067e1 	str	w1, [sp, #100]
    fa90:	17ffff03 	b	f69c <_vfiprintf_r+0x173c>
    fa94:	f94037f6 	ldr	x22, [sp, #104]
    fa98:	2a1b03e9 	mov	w9, w27
    fa9c:	f94047e8 	ldr	x8, [sp, #136]
    faa0:	b94083e7 	ldr	w7, [sp, #128]
    faa4:	b94093e6 	ldr	w6, [sp, #144]
    faa8:	17fffe3c 	b	f398 <_vfiprintf_r+0x1438>
    faac:	b94067e0 	ldr	w0, [sp, #100]
    fab0:	11002001 	add	w1, w0, #0x8
    fab4:	7100003f 	cmp	w1, #0x0
    fab8:	54000f0d 	b.le	fc98 <_vfiprintf_r+0x1d38>
    fabc:	91002f02 	add	x2, x24, #0xb
    fac0:	aa1803e0 	mov	x0, x24
    fac4:	927df058 	and	x24, x2, #0xfffffffffffffff8
    fac8:	b90067e1 	str	w1, [sp, #100]
    facc:	17ffff02 	b	f6d4 <_vfiprintf_r+0x1774>
    fad0:	b94067e0 	ldr	w0, [sp, #100]
    fad4:	11002001 	add	w1, w0, #0x8
    fad8:	7100003f 	cmp	w1, #0x0
    fadc:	5400074d 	b.le	fbc4 <_vfiprintf_r+0x1c64>
    fae0:	91002f02 	add	x2, x24, #0xb
    fae4:	aa1803e0 	mov	x0, x24
    fae8:	927df058 	and	x24, x2, #0xfffffffffffffff8
    faec:	b90067e1 	str	w1, [sp, #100]
    faf0:	17fffe76 	b	f4c8 <_vfiprintf_r+0x1568>
    faf4:	37f80560 	tbnz	w0, #31, fba0 <_vfiprintf_r+0x1c40>
    faf8:	91003f01 	add	x1, x24, #0xf
    fafc:	aa1803e0 	mov	x0, x24
    fb00:	927df038 	and	x24, x1, #0xfffffffffffffff8
    fb04:	f9400000 	ldr	x0, [x0]
    fb08:	b9000019 	str	w25, [x0]
    fb0c:	17fff94a 	b	e034 <_vfiprintf_r+0xd4>
    fb10:	f9403fe2 	ldr	x2, [sp, #120]
    fb14:	b94067e0 	ldr	w0, [sp, #100]
    fb18:	b90067e1 	str	w1, [sp, #100]
    fb1c:	8b20c040 	add	x0, x2, w0, sxtw
    fb20:	17fffca3 	b	edac <_vfiprintf_r+0xe4c>
    fb24:	f9403fe2 	ldr	x2, [sp, #120]
    fb28:	b94067e0 	ldr	w0, [sp, #100]
    fb2c:	b90067e1 	str	w1, [sp, #100]
    fb30:	8b20c040 	add	x0, x2, w0, sxtw
    fb34:	17fffb7a 	b	e91c <_vfiprintf_r+0x9bc>
    fb38:	f9403fe2 	ldr	x2, [sp, #120]
    fb3c:	b94067e0 	ldr	w0, [sp, #100]
    fb40:	b90067e1 	str	w1, [sp, #100]
    fb44:	8b20c040 	add	x0, x2, w0, sxtw
    fb48:	17fffd2a 	b	eff0 <_vfiprintf_r+0x1090>
    fb4c:	f9403fe4 	ldr	x4, [sp, #120]
    fb50:	b94067e3 	ldr	w3, [sp, #100]
    fb54:	b90067e1 	str	w1, [sp, #100]
    fb58:	8b23c084 	add	x4, x4, w3, sxtw
    fb5c:	aa1803e3 	mov	x3, x24
    fb60:	aa0403f8 	mov	x24, x4
    fb64:	79400301 	ldrh	w1, [x24]
    fb68:	17fffd98 	b	f1c8 <_vfiprintf_r+0x1268>
    fb6c:	2a1b03e9 	mov	w9, w27
    fb70:	2a1b03f5 	mov	w21, w27
    fb74:	5280001b 	mov	w27, #0x0                   	// #0
    fb78:	17fff98c 	b	e1a8 <_vfiprintf_r+0x248>
    fb7c:	b94067e0 	ldr	w0, [sp, #100]
    fb80:	11002001 	add	w1, w0, #0x8
    fb84:	7100003f 	cmp	w1, #0x0
    fb88:	540003cd 	b.le	fc00 <_vfiprintf_r+0x1ca0>
    fb8c:	91003f02 	add	x2, x24, #0xf
    fb90:	aa1803e0 	mov	x0, x24
    fb94:	927df058 	and	x24, x2, #0xfffffffffffffff8
    fb98:	b90067e1 	str	w1, [sp, #100]
    fb9c:	17fffc90 	b	eddc <_vfiprintf_r+0xe7c>
    fba0:	b94067e0 	ldr	w0, [sp, #100]
    fba4:	11002001 	add	w1, w0, #0x8
    fba8:	7100003f 	cmp	w1, #0x0
    fbac:	5400016d 	b.le	fbd8 <_vfiprintf_r+0x1c78>
    fbb0:	91003f02 	add	x2, x24, #0xf
    fbb4:	aa1803e0 	mov	x0, x24
    fbb8:	927df058 	and	x24, x2, #0xfffffffffffffff8
    fbbc:	b90067e1 	str	w1, [sp, #100]
    fbc0:	17ffffd1 	b	fb04 <_vfiprintf_r+0x1ba4>
    fbc4:	f9403fe2 	ldr	x2, [sp, #120]
    fbc8:	b94067e0 	ldr	w0, [sp, #100]
    fbcc:	b90067e1 	str	w1, [sp, #100]
    fbd0:	8b20c040 	add	x0, x2, w0, sxtw
    fbd4:	17fffe3d 	b	f4c8 <_vfiprintf_r+0x1568>
    fbd8:	f9403fe2 	ldr	x2, [sp, #120]
    fbdc:	b94067e0 	ldr	w0, [sp, #100]
    fbe0:	b90067e1 	str	w1, [sp, #100]
    fbe4:	8b20c040 	add	x0, x2, w0, sxtw
    fbe8:	17ffffc7 	b	fb04 <_vfiprintf_r+0x1ba4>
    fbec:	f9403fe2 	ldr	x2, [sp, #120]
    fbf0:	b94067e0 	ldr	w0, [sp, #100]
    fbf4:	b90067e1 	str	w1, [sp, #100]
    fbf8:	8b20c040 	add	x0, x2, w0, sxtw
    fbfc:	17fffea8 	b	f69c <_vfiprintf_r+0x173c>
    fc00:	f9403fe2 	ldr	x2, [sp, #120]
    fc04:	b94067e0 	ldr	w0, [sp, #100]
    fc08:	b90067e1 	str	w1, [sp, #100]
    fc0c:	8b20c040 	add	x0, x2, w0, sxtw
    fc10:	17fffc73 	b	eddc <_vfiprintf_r+0xe7c>
    fc14:	f9403fe2 	ldr	x2, [sp, #120]
    fc18:	b94067e0 	ldr	w0, [sp, #100]
    fc1c:	b90067e1 	str	w1, [sp, #100]
    fc20:	8b20c040 	add	x0, x2, w0, sxtw
    fc24:	17fffe31 	b	f4e8 <_vfiprintf_r+0x1588>
    fc28:	f9403fe2 	ldr	x2, [sp, #120]
    fc2c:	b94067e0 	ldr	w0, [sp, #100]
    fc30:	b90067e1 	str	w1, [sp, #100]
    fc34:	8b20c040 	add	x0, x2, w0, sxtw
    fc38:	17fffe35 	b	f50c <_vfiprintf_r+0x15ac>
    fc3c:	b940b2c0 	ldr	w0, [x22, #176]
    fc40:	370763c0 	tbnz	w0, #0, e8b8 <_vfiprintf_r+0x958>
    fc44:	17fffb1b 	b	e8b0 <_vfiprintf_r+0x950>
    fc48:	b94067e0 	ldr	w0, [sp, #100]
    fc4c:	37f80540 	tbnz	w0, #31, fcf4 <_vfiprintf_r+0x1d94>
    fc50:	91002f01 	add	x1, x24, #0xb
    fc54:	927df021 	and	x1, x1, #0xfffffffffffffff8
    fc58:	b940031b 	ldr	w27, [x24]
    fc5c:	aa0103f8 	mov	x24, x1
    fc60:	b90067e0 	str	w0, [sp, #100]
    fc64:	7100037f 	cmp	w27, #0x0
    fc68:	39400740 	ldrb	w0, [x26, #1]
    fc6c:	5a9fa37b 	csinv	w27, w27, wzr, ge	// ge = tcont
    fc70:	aa0203fa 	mov	x26, x2
    fc74:	17fff93b 	b	e160 <_vfiprintf_r+0x200>
    fc78:	f9403fe4 	ldr	x4, [sp, #120]
    fc7c:	b94067e3 	ldr	w3, [sp, #100]
    fc80:	b90067e1 	str	w1, [sp, #100]
    fc84:	8b23c084 	add	x4, x4, w3, sxtw
    fc88:	aa1803e3 	mov	x3, x24
    fc8c:	aa0403f8 	mov	x24, x4
    fc90:	39400301 	ldrb	w1, [x24]
    fc94:	17fffd4d 	b	f1c8 <_vfiprintf_r+0x1268>
    fc98:	f9403fe2 	ldr	x2, [sp, #120]
    fc9c:	b94067e0 	ldr	w0, [sp, #100]
    fca0:	b90067e1 	str	w1, [sp, #100]
    fca4:	8b20c040 	add	x0, x2, w0, sxtw
    fca8:	17fffe8b 	b	f6d4 <_vfiprintf_r+0x1774>
    fcac:	f9403fe4 	ldr	x4, [sp, #120]
    fcb0:	b94067e3 	ldr	w3, [sp, #100]
    fcb4:	b90067e1 	str	w1, [sp, #100]
    fcb8:	8b23c084 	add	x4, x4, w3, sxtw
    fcbc:	aa1803e3 	mov	x3, x24
    fcc0:	aa0403f8 	mov	x24, x4
    fcc4:	b9400301 	ldr	w1, [x24]
    fcc8:	17fffd40 	b	f1c8 <_vfiprintf_r+0x1268>
    fccc:	f9403fe2 	ldr	x2, [sp, #120]
    fcd0:	b94067e0 	ldr	w0, [sp, #100]
    fcd4:	b90067e1 	str	w1, [sp, #100]
    fcd8:	8b20c040 	add	x0, x2, w0, sxtw
    fcdc:	17fffe77 	b	f6b8 <_vfiprintf_r+0x1758>
    fce0:	f9403fe2 	ldr	x2, [sp, #120]
    fce4:	b94067e0 	ldr	w0, [sp, #100]
    fce8:	b90067e1 	str	w1, [sp, #100]
    fcec:	8b20c040 	add	x0, x2, w0, sxtw
    fcf0:	17fffe86 	b	f708 <_vfiprintf_r+0x17a8>
    fcf4:	b94067e0 	ldr	w0, [sp, #100]
    fcf8:	11002000 	add	w0, w0, #0x8
    fcfc:	7100001f 	cmp	w0, #0x0
    fd00:	54fffa8c 	b.gt	fc50 <_vfiprintf_r+0x1cf0>
    fd04:	f9403fe4 	ldr	x4, [sp, #120]
    fd08:	aa1803e1 	mov	x1, x24
    fd0c:	b94067e3 	ldr	w3, [sp, #100]
    fd10:	8b23c098 	add	x24, x4, w3, sxtw
    fd14:	17ffffd1 	b	fc58 <_vfiprintf_r+0x1cf8>
    fd18:	2a0603e0 	mov	w0, w6
    fd1c:	17fffbbb 	b	ec08 <_vfiprintf_r+0xca8>
    fd20:	794022c0 	ldrh	w0, [x22, #16]
    fd24:	321a0000 	orr	w0, w0, #0x40
    fd28:	790022c0 	strh	w0, [x22, #16]
    fd2c:	17fffa46 	b	e644 <_vfiprintf_r+0x6e4>
	...

000000000000fd40 <vfiprintf>:
    fd40:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    fd44:	d0000003 	adrp	x3, 11000 <categories+0x50>
    fd48:	aa0003e5 	mov	x5, x0
    fd4c:	910003fd 	mov	x29, sp
    fd50:	ad407c5e 	ldp	q30, q31, [x2]
    fd54:	aa0103e2 	mov	x2, x1
    fd58:	f9427060 	ldr	x0, [x3, #1248]
    fd5c:	910043e3 	add	x3, sp, #0x10
    fd60:	3d8007fe 	str	q30, [sp, #16]
    fd64:	aa0503e1 	mov	x1, x5
    fd68:	3d80047f 	str	q31, [x3, #16]
    fd6c:	97fff87d 	bl	df60 <_vfiprintf_r>
    fd70:	a8c37bfd 	ldp	x29, x30, [sp], #48
    fd74:	d65f03c0 	ret
	...

000000000000fd80 <__sbprintf>:
    fd80:	d11443ff 	sub	sp, sp, #0x510
    fd84:	a9007bfd 	stp	x29, x30, [sp]
    fd88:	910003fd 	mov	x29, sp
    fd8c:	a90153f3 	stp	x19, x20, [sp, #16]
    fd90:	aa0103f3 	mov	x19, x1
    fd94:	aa0303f4 	mov	x20, x3
    fd98:	a9025bf5 	stp	x21, x22, [sp, #32]
    fd9c:	910443e3 	add	x3, sp, #0x110
    fda0:	aa0203f6 	mov	x22, x2
    fda4:	79402021 	ldrh	w1, [x1, #16]
    fda8:	52808002 	mov	w2, #0x400                 	// #1024
    fdac:	f9401a66 	ldr	x6, [x19, #48]
    fdb0:	121e7821 	and	w1, w1, #0xfffffffd
    fdb4:	f9402265 	ldr	x5, [x19, #64]
    fdb8:	aa0003f5 	mov	x21, x0
    fdbc:	79402667 	ldrh	w7, [x19, #18]
    fdc0:	9103e3e0 	add	x0, sp, #0xf8
    fdc4:	b940b264 	ldr	w4, [x19, #176]
    fdc8:	f9002fe3 	str	x3, [sp, #88]
    fdcc:	b90067e2 	str	w2, [sp, #100]
    fdd0:	7900d3e1 	strh	w1, [sp, #104]
    fdd4:	7900d7e7 	strh	w7, [sp, #106]
    fdd8:	f9003be3 	str	x3, [sp, #112]
    fddc:	b9007be2 	str	w2, [sp, #120]
    fde0:	b90083ff 	str	wzr, [sp, #128]
    fde4:	f90047e6 	str	x6, [sp, #136]
    fde8:	f9004fe5 	str	x5, [sp, #152]
    fdec:	b9010be4 	str	w4, [sp, #264]
    fdf0:	97ffc924 	bl	2280 <__retarget_lock_init_recursive>
    fdf4:	ad407e9e 	ldp	q30, q31, [x20]
    fdf8:	9100c3e3 	add	x3, sp, #0x30
    fdfc:	aa1603e2 	mov	x2, x22
    fe00:	910163e1 	add	x1, sp, #0x58
    fe04:	aa1503e0 	mov	x0, x21
    fe08:	3d800ffe 	str	q30, [sp, #48]
    fe0c:	3d80047f 	str	q31, [x3, #16]
    fe10:	97fff854 	bl	df60 <_vfiprintf_r>
    fe14:	2a0003f4 	mov	w20, w0
    fe18:	37f800c0 	tbnz	w0, #31, fe30 <__sbprintf+0xb0>
    fe1c:	910163e1 	add	x1, sp, #0x58
    fe20:	aa1503e0 	mov	x0, x21
    fe24:	97ffd91f 	bl	62a0 <_fflush_r>
    fe28:	7100001f 	cmp	w0, #0x0
    fe2c:	5a9f0294 	csinv	w20, w20, wzr, eq	// eq = none
    fe30:	7940d3e0 	ldrh	w0, [sp, #104]
    fe34:	36300080 	tbz	w0, #6, fe44 <__sbprintf+0xc4>
    fe38:	79402260 	ldrh	w0, [x19, #16]
    fe3c:	321a0000 	orr	w0, w0, #0x40
    fe40:	79002260 	strh	w0, [x19, #16]
    fe44:	f9407fe0 	ldr	x0, [sp, #248]
    fe48:	97ffc91e 	bl	22c0 <__retarget_lock_close_recursive>
    fe4c:	a9407bfd 	ldp	x29, x30, [sp]
    fe50:	2a1403e0 	mov	w0, w20
    fe54:	a94153f3 	ldp	x19, x20, [sp, #16]
    fe58:	a9425bf5 	ldp	x21, x22, [sp, #32]
    fe5c:	911443ff 	add	sp, sp, #0x510
    fe60:	d65f03c0 	ret
	...

000000000000fe80 <abort>:
    fe80:	a9bf7bfd 	stp	x29, x30, [sp, #-16]!
    fe84:	528000c0 	mov	w0, #0x6                   	// #6
    fe88:	910003fd 	mov	x29, sp
    fe8c:	940000ad 	bl	10140 <raise>
    fe90:	52800020 	mov	w0, #0x1                   	// #1
    fe94:	97ffc2c3 	bl	9a0 <_exit>
	...

000000000000fea0 <_init_signal_r>:
    fea0:	f9411801 	ldr	x1, [x0, #560]
    fea4:	b4000061 	cbz	x1, feb0 <_init_signal_r+0x10>
    fea8:	52800000 	mov	w0, #0x0                   	// #0
    feac:	d65f03c0 	ret
    feb0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    feb4:	d2802001 	mov	x1, #0x100                 	// #256
    feb8:	910003fd 	mov	x29, sp
    febc:	f9000bf3 	str	x19, [sp, #16]
    fec0:	aa0003f3 	mov	x19, x0
    fec4:	97ffe917 	bl	a320 <_malloc_r>
    fec8:	f9011a60 	str	x0, [x19, #560]
    fecc:	b4000180 	cbz	x0, fefc <_init_signal_r+0x5c>
    fed0:	91040001 	add	x1, x0, #0x100
    fed4:	d503201f 	nop
    fed8:	d503201f 	nop
    fedc:	d503201f 	nop
    fee0:	f800841f 	str	xzr, [x0], #8
    fee4:	eb01001f 	cmp	x0, x1
    fee8:	54ffffc1 	b.ne	fee0 <_init_signal_r+0x40>  // b.any
    feec:	52800000 	mov	w0, #0x0                   	// #0
    fef0:	f9400bf3 	ldr	x19, [sp, #16]
    fef4:	a8c27bfd 	ldp	x29, x30, [sp], #32
    fef8:	d65f03c0 	ret
    fefc:	12800000 	mov	w0, #0xffffffff            	// #-1
    ff00:	17fffffc 	b	fef0 <_init_signal_r+0x50>
	...

000000000000ff20 <_signal_r>:
    ff20:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
    ff24:	910003fd 	mov	x29, sp
    ff28:	a90153f3 	stp	x19, x20, [sp, #16]
    ff2c:	aa0003f4 	mov	x20, x0
    ff30:	71007c3f 	cmp	w1, #0x1f
    ff34:	54000148 	b.hi	ff5c <_signal_r+0x3c>  // b.pmore
    ff38:	2a0103f3 	mov	w19, w1
    ff3c:	f9411801 	ldr	x1, [x0, #560]
    ff40:	b40001a1 	cbz	x1, ff74 <_signal_r+0x54>
    ff44:	d37d7e73 	ubfiz	x19, x19, #3, #32
    ff48:	f8736820 	ldr	x0, [x1, x19]
    ff4c:	f8336822 	str	x2, [x1, x19]
    ff50:	a94153f3 	ldp	x19, x20, [sp, #16]
    ff54:	a8c37bfd 	ldp	x29, x30, [sp], #48
    ff58:	d65f03c0 	ret
    ff5c:	528002c0 	mov	w0, #0x16                  	// #22
    ff60:	b9000280 	str	w0, [x20]
    ff64:	a94153f3 	ldp	x19, x20, [sp, #16]
    ff68:	92800000 	mov	x0, #0xffffffffffffffff    	// #-1
    ff6c:	a8c37bfd 	ldp	x29, x30, [sp], #48
    ff70:	d65f03c0 	ret
    ff74:	d2802001 	mov	x1, #0x100                 	// #256
    ff78:	f90017e2 	str	x2, [sp, #40]
    ff7c:	97ffe8e9 	bl	a320 <_malloc_r>
    ff80:	f9011a80 	str	x0, [x20, #560]
    ff84:	f94017e2 	ldr	x2, [sp, #40]
    ff88:	aa0003e1 	mov	x1, x0
    ff8c:	b4fffec0 	cbz	x0, ff64 <_signal_r+0x44>
    ff90:	91040003 	add	x3, x0, #0x100
    ff94:	d503201f 	nop
    ff98:	d503201f 	nop
    ff9c:	d503201f 	nop
    ffa0:	f800841f 	str	xzr, [x0], #8
    ffa4:	eb03001f 	cmp	x0, x3
    ffa8:	54ffffc1 	b.ne	ffa0 <_signal_r+0x80>  // b.any
    ffac:	17ffffe6 	b	ff44 <_signal_r+0x24>
	...

000000000000ffc0 <_raise_r>:
    ffc0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
    ffc4:	910003fd 	mov	x29, sp
    ffc8:	a90153f3 	stp	x19, x20, [sp, #16]
    ffcc:	aa0003f4 	mov	x20, x0
    ffd0:	71007c3f 	cmp	w1, #0x1f
    ffd4:	54000408 	b.hi	10054 <_raise_r+0x94>  // b.pmore
    ffd8:	f9411800 	ldr	x0, [x0, #560]
    ffdc:	2a0103f3 	mov	w19, w1
    ffe0:	b40001e0 	cbz	x0, 1001c <_raise_r+0x5c>
    ffe4:	d37d7e62 	ubfiz	x2, x19, #3, #32
    ffe8:	f8626801 	ldr	x1, [x0, x2]
    ffec:	b4000181 	cbz	x1, 1001c <_raise_r+0x5c>
    fff0:	f100043f 	cmp	x1, #0x1
    fff4:	540000c0 	b.eq	1000c <_raise_r+0x4c>  // b.none
    fff8:	b100043f 	cmn	x1, #0x1
    fffc:	54000200 	b.eq	1003c <_raise_r+0x7c>  // b.none
   10000:	f822681f 	str	xzr, [x0, x2]
   10004:	2a1303e0 	mov	w0, w19
   10008:	d63f0020 	blr	x1
   1000c:	52800000 	mov	w0, #0x0                   	// #0
   10010:	a94153f3 	ldp	x19, x20, [sp, #16]
   10014:	a8c27bfd 	ldp	x29, x30, [sp], #32
   10018:	d65f03c0 	ret
   1001c:	aa1403e0 	mov	x0, x20
   10020:	94000100 	bl	10420 <_getpid_r>
   10024:	2a1303e2 	mov	w2, w19
   10028:	2a0003e1 	mov	w1, w0
   1002c:	aa1403e0 	mov	x0, x20
   10030:	a94153f3 	ldp	x19, x20, [sp, #16]
   10034:	a8c27bfd 	ldp	x29, x30, [sp], #32
   10038:	140000e2 	b	103c0 <_kill_r>
   1003c:	528002c1 	mov	w1, #0x16                  	// #22
   10040:	b9000281 	str	w1, [x20]
   10044:	52800020 	mov	w0, #0x1                   	// #1
   10048:	a94153f3 	ldp	x19, x20, [sp, #16]
   1004c:	a8c27bfd 	ldp	x29, x30, [sp], #32
   10050:	d65f03c0 	ret
   10054:	528002c1 	mov	w1, #0x16                  	// #22
   10058:	12800000 	mov	w0, #0xffffffff            	// #-1
   1005c:	b9000281 	str	w1, [x20]
   10060:	17ffffec 	b	10010 <_raise_r+0x50>
	...

0000000000010080 <__sigtramp_r>:
   10080:	71007c3f 	cmp	w1, #0x1f
   10084:	540005a8 	b.hi	10138 <__sigtramp_r+0xb8>  // b.pmore
   10088:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
   1008c:	910003fd 	mov	x29, sp
   10090:	a90153f3 	stp	x19, x20, [sp, #16]
   10094:	2a0103f3 	mov	w19, w1
   10098:	aa0003f4 	mov	x20, x0
   1009c:	f9411802 	ldr	x2, [x0, #560]
   100a0:	b4000322 	cbz	x2, 10104 <__sigtramp_r+0x84>
   100a4:	d37d7e60 	ubfiz	x0, x19, #3, #32
   100a8:	f8606841 	ldr	x1, [x2, x0]
   100ac:	b4000181 	cbz	x1, 100dc <__sigtramp_r+0x5c>
   100b0:	b100043f 	cmn	x1, #0x1
   100b4:	54000240 	b.eq	100fc <__sigtramp_r+0x7c>  // b.none
   100b8:	f100043f 	cmp	x1, #0x1
   100bc:	54000180 	b.eq	100ec <__sigtramp_r+0x6c>  // b.none
   100c0:	f820685f 	str	xzr, [x2, x0]
   100c4:	2a1303e0 	mov	w0, w19
   100c8:	d63f0020 	blr	x1
   100cc:	52800000 	mov	w0, #0x0                   	// #0
   100d0:	a94153f3 	ldp	x19, x20, [sp, #16]
   100d4:	a8c27bfd 	ldp	x29, x30, [sp], #32
   100d8:	d65f03c0 	ret
   100dc:	a94153f3 	ldp	x19, x20, [sp, #16]
   100e0:	52800020 	mov	w0, #0x1                   	// #1
   100e4:	a8c27bfd 	ldp	x29, x30, [sp], #32
   100e8:	d65f03c0 	ret
   100ec:	a94153f3 	ldp	x19, x20, [sp, #16]
   100f0:	52800060 	mov	w0, #0x3                   	// #3
   100f4:	a8c27bfd 	ldp	x29, x30, [sp], #32
   100f8:	d65f03c0 	ret
   100fc:	52800040 	mov	w0, #0x2                   	// #2
   10100:	17fffff4 	b	100d0 <__sigtramp_r+0x50>
   10104:	d2802001 	mov	x1, #0x100                 	// #256
   10108:	97ffe886 	bl	a320 <_malloc_r>
   1010c:	f9011a80 	str	x0, [x20, #560]
   10110:	aa0003e2 	mov	x2, x0
   10114:	b40000e0 	cbz	x0, 10130 <__sigtramp_r+0xb0>
   10118:	91040001 	add	x1, x0, #0x100
   1011c:	d503201f 	nop
   10120:	f800841f 	str	xzr, [x0], #8
   10124:	eb01001f 	cmp	x0, x1
   10128:	54ffffc1 	b.ne	10120 <__sigtramp_r+0xa0>  // b.any
   1012c:	17ffffde 	b	100a4 <__sigtramp_r+0x24>
   10130:	12800000 	mov	w0, #0xffffffff            	// #-1
   10134:	17ffffe7 	b	100d0 <__sigtramp_r+0x50>
   10138:	12800000 	mov	w0, #0xffffffff            	// #-1
   1013c:	d65f03c0 	ret

0000000000010140 <raise>:
   10140:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
   10144:	b0000001 	adrp	x1, 11000 <categories+0x50>
   10148:	910003fd 	mov	x29, sp
   1014c:	a90153f3 	stp	x19, x20, [sp, #16]
   10150:	f9427034 	ldr	x20, [x1, #1248]
   10154:	71007c1f 	cmp	w0, #0x1f
   10158:	540003e8 	b.hi	101d4 <raise+0x94>  // b.pmore
   1015c:	f9411a82 	ldr	x2, [x20, #560]
   10160:	2a0003f3 	mov	w19, w0
   10164:	b40001c2 	cbz	x2, 1019c <raise+0x5c>
   10168:	d37d7e63 	ubfiz	x3, x19, #3, #32
   1016c:	f8636841 	ldr	x1, [x2, x3]
   10170:	b4000161 	cbz	x1, 1019c <raise+0x5c>
   10174:	f100043f 	cmp	x1, #0x1
   10178:	540000a0 	b.eq	1018c <raise+0x4c>  // b.none
   1017c:	b100043f 	cmn	x1, #0x1
   10180:	540001e0 	b.eq	101bc <raise+0x7c>  // b.none
   10184:	f823685f 	str	xzr, [x2, x3]
   10188:	d63f0020 	blr	x1
   1018c:	52800000 	mov	w0, #0x0                   	// #0
   10190:	a94153f3 	ldp	x19, x20, [sp, #16]
   10194:	a8c27bfd 	ldp	x29, x30, [sp], #32
   10198:	d65f03c0 	ret
   1019c:	aa1403e0 	mov	x0, x20
   101a0:	940000a0 	bl	10420 <_getpid_r>
   101a4:	2a1303e2 	mov	w2, w19
   101a8:	2a0003e1 	mov	w1, w0
   101ac:	aa1403e0 	mov	x0, x20
   101b0:	a94153f3 	ldp	x19, x20, [sp, #16]
   101b4:	a8c27bfd 	ldp	x29, x30, [sp], #32
   101b8:	14000082 	b	103c0 <_kill_r>
   101bc:	528002c1 	mov	w1, #0x16                  	// #22
   101c0:	b9000281 	str	w1, [x20]
   101c4:	52800020 	mov	w0, #0x1                   	// #1
   101c8:	a94153f3 	ldp	x19, x20, [sp, #16]
   101cc:	a8c27bfd 	ldp	x29, x30, [sp], #32
   101d0:	d65f03c0 	ret
   101d4:	528002c1 	mov	w1, #0x16                  	// #22
   101d8:	12800000 	mov	w0, #0xffffffff            	// #-1
   101dc:	b9000281 	str	w1, [x20]
   101e0:	17ffffec 	b	10190 <raise+0x50>
	...

0000000000010200 <signal>:
   10200:	a9bd7bfd 	stp	x29, x30, [sp, #-48]!
   10204:	b0000002 	adrp	x2, 11000 <categories+0x50>
   10208:	910003fd 	mov	x29, sp
   1020c:	f90013f5 	str	x21, [sp, #32]
   10210:	f9427055 	ldr	x21, [x2, #1248]
   10214:	71007c1f 	cmp	w0, #0x1f
   10218:	540001a8 	b.hi	1024c <signal+0x4c>  // b.pmore
   1021c:	a90153f3 	stp	x19, x20, [sp, #16]
   10220:	aa0103f4 	mov	x20, x1
   10224:	2a0003f3 	mov	w19, w0
   10228:	f9411aa1 	ldr	x1, [x21, #560]
   1022c:	b40001c1 	cbz	x1, 10264 <signal+0x64>
   10230:	d37d7e73 	ubfiz	x19, x19, #3, #32
   10234:	f94013f5 	ldr	x21, [sp, #32]
   10238:	f8736820 	ldr	x0, [x1, x19]
   1023c:	f8336834 	str	x20, [x1, x19]
   10240:	a94153f3 	ldp	x19, x20, [sp, #16]
   10244:	a8c37bfd 	ldp	x29, x30, [sp], #48
   10248:	d65f03c0 	ret
   1024c:	528002c0 	mov	w0, #0x16                  	// #22
   10250:	b90002a0 	str	w0, [x21]
   10254:	92800000 	mov	x0, #0xffffffffffffffff    	// #-1
   10258:	f94013f5 	ldr	x21, [sp, #32]
   1025c:	a8c37bfd 	ldp	x29, x30, [sp], #48
   10260:	d65f03c0 	ret
   10264:	d2802001 	mov	x1, #0x100                 	// #256
   10268:	aa1503e0 	mov	x0, x21
   1026c:	97ffe82d 	bl	a320 <_malloc_r>
   10270:	f9011aa0 	str	x0, [x21, #560]
   10274:	aa0003e1 	mov	x1, x0
   10278:	b40000c0 	cbz	x0, 10290 <signal+0x90>
   1027c:	91040002 	add	x2, x0, #0x100
   10280:	f800841f 	str	xzr, [x0], #8
   10284:	eb00005f 	cmp	x2, x0
   10288:	54ffffc1 	b.ne	10280 <signal+0x80>  // b.any
   1028c:	17ffffe9 	b	10230 <signal+0x30>
   10290:	a94153f3 	ldp	x19, x20, [sp, #16]
   10294:	92800000 	mov	x0, #0xffffffffffffffff    	// #-1
   10298:	17fffff0 	b	10258 <signal+0x58>
   1029c:	00000000 	udf	#0

00000000000102a0 <_init_signal>:
   102a0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
   102a4:	b0000000 	adrp	x0, 11000 <categories+0x50>
   102a8:	910003fd 	mov	x29, sp
   102ac:	f9000bf3 	str	x19, [sp, #16]
   102b0:	f9427013 	ldr	x19, [x0, #1248]
   102b4:	f9411a60 	ldr	x0, [x19, #560]
   102b8:	b40000a0 	cbz	x0, 102cc <_init_signal+0x2c>
   102bc:	52800000 	mov	w0, #0x0                   	// #0
   102c0:	f9400bf3 	ldr	x19, [sp, #16]
   102c4:	a8c27bfd 	ldp	x29, x30, [sp], #32
   102c8:	d65f03c0 	ret
   102cc:	aa1303e0 	mov	x0, x19
   102d0:	d2802001 	mov	x1, #0x100                 	// #256
   102d4:	97ffe813 	bl	a320 <_malloc_r>
   102d8:	f9011a60 	str	x0, [x19, #560]
   102dc:	b40000c0 	cbz	x0, 102f4 <_init_signal+0x54>
   102e0:	91040001 	add	x1, x0, #0x100
   102e4:	f800841f 	str	xzr, [x0], #8
   102e8:	eb01001f 	cmp	x0, x1
   102ec:	54ffffc1 	b.ne	102e4 <_init_signal+0x44>  // b.any
   102f0:	17fffff3 	b	102bc <_init_signal+0x1c>
   102f4:	12800000 	mov	w0, #0xffffffff            	// #-1
   102f8:	17fffff2 	b	102c0 <_init_signal+0x20>
   102fc:	00000000 	udf	#0

0000000000010300 <__sigtramp>:
   10300:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
   10304:	b0000001 	adrp	x1, 11000 <categories+0x50>
   10308:	910003fd 	mov	x29, sp
   1030c:	a90153f3 	stp	x19, x20, [sp, #16]
   10310:	f9427034 	ldr	x20, [x1, #1248]
   10314:	71007c1f 	cmp	w0, #0x1f
   10318:	540004e8 	b.hi	103b4 <__sigtramp+0xb4>  // b.pmore
   1031c:	2a0003f3 	mov	w19, w0
   10320:	f9411a80 	ldr	x0, [x20, #560]
   10324:	b4000320 	cbz	x0, 10388 <__sigtramp+0x88>
   10328:	d37d7e62 	ubfiz	x2, x19, #3, #32
   1032c:	f8626801 	ldr	x1, [x0, x2]
   10330:	b4000181 	cbz	x1, 10360 <__sigtramp+0x60>
   10334:	b100043f 	cmn	x1, #0x1
   10338:	54000240 	b.eq	10380 <__sigtramp+0x80>  // b.none
   1033c:	f100043f 	cmp	x1, #0x1
   10340:	54000180 	b.eq	10370 <__sigtramp+0x70>  // b.none
   10344:	f822681f 	str	xzr, [x0, x2]
   10348:	2a1303e0 	mov	w0, w19
   1034c:	d63f0020 	blr	x1
   10350:	52800000 	mov	w0, #0x0                   	// #0
   10354:	a94153f3 	ldp	x19, x20, [sp, #16]
   10358:	a8c27bfd 	ldp	x29, x30, [sp], #32
   1035c:	d65f03c0 	ret
   10360:	a94153f3 	ldp	x19, x20, [sp, #16]
   10364:	52800020 	mov	w0, #0x1                   	// #1
   10368:	a8c27bfd 	ldp	x29, x30, [sp], #32
   1036c:	d65f03c0 	ret
   10370:	a94153f3 	ldp	x19, x20, [sp, #16]
   10374:	52800060 	mov	w0, #0x3                   	// #3
   10378:	a8c27bfd 	ldp	x29, x30, [sp], #32
   1037c:	d65f03c0 	ret
   10380:	52800040 	mov	w0, #0x2                   	// #2
   10384:	17fffff4 	b	10354 <__sigtramp+0x54>
   10388:	aa1403e0 	mov	x0, x20
   1038c:	d2802001 	mov	x1, #0x100                 	// #256
   10390:	97ffe7e4 	bl	a320 <_malloc_r>
   10394:	f9011a80 	str	x0, [x20, #560]
   10398:	b40000e0 	cbz	x0, 103b4 <__sigtramp+0xb4>
   1039c:	aa0003e1 	mov	x1, x0
   103a0:	91040002 	add	x2, x0, #0x100
   103a4:	f800843f 	str	xzr, [x1], #8
   103a8:	eb01005f 	cmp	x2, x1
   103ac:	54ffffc1 	b.ne	103a4 <__sigtramp+0xa4>  // b.any
   103b0:	17ffffde 	b	10328 <__sigtramp+0x28>
   103b4:	12800000 	mov	w0, #0xffffffff            	// #-1
   103b8:	17ffffe7 	b	10354 <__sigtramp+0x54>
   103bc:	00000000 	udf	#0

00000000000103c0 <_kill_r>:
   103c0:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
   103c4:	910003fd 	mov	x29, sp
   103c8:	a90153f3 	stp	x19, x20, [sp, #16]
   103cc:	90001f94 	adrp	x20, 400000 <__lock___arc4random_mutex>
   103d0:	aa0003f3 	mov	x19, x0
   103d4:	b9043a9f 	str	wzr, [x20, #1080]
   103d8:	2a0103e0 	mov	w0, w1
   103dc:	2a0203e1 	mov	w1, w2
   103e0:	97ffc178 	bl	9c0 <_kill>
   103e4:	3100041f 	cmn	w0, #0x1
   103e8:	54000080 	b.eq	103f8 <_kill_r+0x38>  // b.none
   103ec:	a94153f3 	ldp	x19, x20, [sp, #16]
   103f0:	a8c27bfd 	ldp	x29, x30, [sp], #32
   103f4:	d65f03c0 	ret
   103f8:	b9443a81 	ldr	w1, [x20, #1080]
   103fc:	34ffff81 	cbz	w1, 103ec <_kill_r+0x2c>
   10400:	b9000261 	str	w1, [x19]
   10404:	a94153f3 	ldp	x19, x20, [sp, #16]
   10408:	a8c27bfd 	ldp	x29, x30, [sp], #32
   1040c:	d65f03c0 	ret
	...

0000000000010420 <_getpid_r>:
   10420:	17ffc163 	b	9ac <_getpid>
	...

0000000000010440 <__trunctfdf2>:
   10440:	a9be7bfd 	stp	x29, x30, [sp, #-32]!
   10444:	9e660002 	fmov	x2, d0
   10448:	9eae0003 	fmov	x3, v0.d[1]
   1044c:	910003fd 	mov	x29, sp
   10450:	f9000bf3 	str	x19, [sp, #16]
   10454:	d53b4404 	mrs	x4, fpcr
   10458:	aa0303e0 	mov	x0, x3
   1045c:	d370f863 	ubfx	x3, x3, #48, #15
   10460:	91000466 	add	x6, x3, #0x1
   10464:	d37ffc01 	lsr	x1, x0, #63
   10468:	d37dbc00 	ubfiz	x0, x0, #3, #48
   1046c:	12001c27 	and	w7, w1, #0xff
   10470:	aa0103e5 	mov	x5, x1
   10474:	aa42f400 	orr	x0, x0, x2, lsr #61
   10478:	d37df041 	lsl	x1, x2, #3
   1047c:	f27f34df 	tst	x6, #0x7ffe
   10480:	540002e0 	b.eq	104dc <__trunctfdf2+0x9c>  // b.none
   10484:	92877fe6 	mov	x6, #0xffffffffffffc400    	// #-15360
   10488:	8b060066 	add	x6, x3, x6
   1048c:	f11ff8df 	cmp	x6, #0x7fe
   10490:	5400054d 	b.le	10538 <__trunctfdf2+0xf8>
   10494:	f26a0484 	ands	x4, x4, #0xc00000
   10498:	54000940 	b.eq	105c0 <__trunctfdf2+0x180>  // b.none
   1049c:	f150009f 	cmp	x4, #0x400, lsl #12
   104a0:	54001500 	b.eq	10740 <__trunctfdf2+0x300>  // b.none
   104a4:	f160009f 	cmp	x4, #0x800, lsl #12
   104a8:	1a9f17e0 	cset	w0, eq	// eq = none
   104ac:	6a0000ff 	tst	w7, w0
   104b0:	54000881 	b.ne	105c0 <__trunctfdf2+0x180>  // b.any
   104b4:	f160009f 	cmp	x4, #0x800, lsl #12
   104b8:	54001000 	b.eq	106b8 <__trunctfdf2+0x278>  // b.none
   104bc:	92f00213 	mov	x19, #0x7fefffffffffffff    	// #9218868437227405311
   104c0:	52800280 	mov	w0, #0x14                  	// #20
   104c4:	aa05fe73 	orr	x19, x19, x5, lsl #63
   104c8:	940000d6 	bl	10820 <__sfp_handle_exceptions>
   104cc:	9e670260 	fmov	d0, x19
   104d0:	f9400bf3 	ldr	x19, [sp, #16]
   104d4:	a8c27bfd 	ldp	x29, x30, [sp], #32
   104d8:	d65f03c0 	ret
   104dc:	aa010002 	orr	x2, x0, x1
   104e0:	b50001e3 	cbnz	x3, 1051c <__trunctfdf2+0xdc>
   104e4:	d34100b3 	lsl	x19, x5, #63
   104e8:	b4ffff22 	cbz	x2, 104cc <__trunctfdf2+0x8c>
   104ec:	926a0484 	and	x4, x4, #0xc00000
   104f0:	f150009f 	cmp	x4, #0x400, lsl #12
   104f4:	540013a0 	b.eq	10768 <__trunctfdf2+0x328>  // b.none
   104f8:	f160009f 	cmp	x4, #0x800, lsl #12
   104fc:	d2800001 	mov	x1, #0x0                   	// #0
   10500:	9a8100a1 	csel	x1, x5, x1, eq	// eq = none
   10504:	d2800013 	mov	x19, #0x0                   	// #0
   10508:	52800300 	mov	w0, #0x18                  	// #24
   1050c:	aa13d033 	orr	x19, x1, x19, lsl #52
   10510:	aa05fe73 	orr	x19, x19, x5, lsl #63
   10514:	940000c3 	bl	10820 <__sfp_handle_exceptions>
   10518:	17ffffed 	b	104cc <__trunctfdf2+0x8c>
   1051c:	b50005c2 	cbnz	x2, 105d4 <__trunctfdf2+0x194>
   10520:	d34100b3 	lsl	x19, x5, #63
   10524:	b24c2a73 	orr	x19, x19, #0x7ff0000000000000
   10528:	9e670260 	fmov	d0, x19
   1052c:	f9400bf3 	ldr	x19, [sp, #16]
   10530:	a8c27bfd 	ldp	x29, x30, [sp], #32
   10534:	d65f03c0 	ret
   10538:	f10000df 	cmp	x6, #0x0
   1053c:	5400068d 	b.le	1060c <__trunctfdf2+0x1cc>
   10540:	eb021fff 	cmp	xzr, x2, lsl #7
   10544:	9a9f07e2 	cset	x2, ne	// ne = any
   10548:	aa41f041 	orr	x1, x2, x1, lsr #60
   1054c:	aa001020 	orr	x0, x1, x0, lsl #4
   10550:	f240083f 	tst	x1, #0x7
   10554:	540013c0 	b.eq	107cc <__trunctfdf2+0x38c>  // b.none
   10558:	926a0484 	and	x4, x4, #0xc00000
   1055c:	52800001 	mov	w1, #0x0                   	// #0
   10560:	f150009f 	cmp	x4, #0x400, lsl #12
   10564:	54000dc0 	b.eq	1071c <__trunctfdf2+0x2dc>  // b.none
   10568:	f160009f 	cmp	x4, #0x800, lsl #12
   1056c:	54000880 	b.eq	1067c <__trunctfdf2+0x23c>  // b.none
   10570:	b5000884 	cbnz	x4, 10680 <__trunctfdf2+0x240>
   10574:	92400c02 	and	x2, x0, #0xf
   10578:	f100105f 	cmp	x2, #0x4
   1057c:	54000fe0 	b.eq	10778 <__trunctfdf2+0x338>  // b.none
   10580:	91001000 	add	x0, x0, #0x4
   10584:	92490002 	and	x2, x0, #0x80000000000000
   10588:	34000101 	cbz	w1, 105a8 <__trunctfdf2+0x168>
   1058c:	b4001182 	cbz	x2, 107bc <__trunctfdf2+0x37c>
   10590:	910004d3 	add	x19, x6, #0x1
   10594:	52800300 	mov	w0, #0x18                  	// #24
   10598:	d34c2e73 	lsl	x19, x19, #52
   1059c:	aa05fe73 	orr	x19, x19, x5, lsl #63
   105a0:	940000a0 	bl	10820 <__sfp_handle_exceptions>
   105a4:	17ffffca 	b	104cc <__trunctfdf2+0x8c>
   105a8:	b40006e2 	cbz	x2, 10684 <__trunctfdf2+0x244>
   105ac:	910004d3 	add	x19, x6, #0x1
   105b0:	f11ff8df 	cmp	x6, #0x7fe
   105b4:	54000c21 	b.ne	10738 <__trunctfdf2+0x2f8>  // b.any
   105b8:	d503201f 	nop
   105bc:	d503201f 	nop
   105c0:	d34100b3 	lsl	x19, x5, #63
   105c4:	52800280 	mov	w0, #0x14                  	// #20
   105c8:	b24c2a73 	orr	x19, x19, #0x7ff0000000000000
   105cc:	94000095 	bl	10820 <__sfp_handle_exceptions>
   105d0:	17ffffbf 	b	104cc <__trunctfdf2+0x8c>
   105d4:	93c1f013 	extr	x19, x0, x1, #60
   105d8:	d372c800 	ubfx	x0, x0, #50, #1
   105dc:	d28fffe1 	mov	x1, #0x7fff                	// #32767
   105e0:	d343fe73 	lsr	x19, x19, #3
   105e4:	52000000 	eor	w0, w0, #0x1
   105e8:	b24d2e73 	orr	x19, x19, #0x7ff8000000000000
   105ec:	eb01007f 	cmp	x3, x1
   105f0:	aa05fe73 	orr	x19, x19, x5, lsl #63
   105f4:	1a9f0000 	csel	w0, w0, wzr, eq	// eq = none
   105f8:	35fff680 	cbnz	w0, 104c8 <__trunctfdf2+0x88>
   105fc:	9e670260 	fmov	d0, x19
   10600:	f9400bf3 	ldr	x19, [sp, #16]
   10604:	a8c27bfd 	ldp	x29, x30, [sp], #32
   10608:	d65f03c0 	ret
   1060c:	b100d0df 	cmn	x6, #0x34
   10610:	54fff6eb 	b.lt	104ec <__trunctfdf2+0xac>  // b.tstop
   10614:	d28007a3 	mov	x3, #0x3d                  	// #61
   10618:	cb060068 	sub	x8, x3, x6
   1061c:	b24d0000 	orr	x0, x0, #0x8000000000000
   10620:	f100fd1f 	cmp	x8, #0x3f
   10624:	540004ec 	b.gt	106c0 <__trunctfdf2+0x280>
   10628:	11000cc2 	add	w2, w6, #0x3
   1062c:	4b060063 	sub	w3, w3, w6
   10630:	9ac22026 	lsl	x6, x1, x2
   10634:	f10000df 	cmp	x6, #0x0
   10638:	9a9f07e6 	cset	x6, ne	// ne = any
   1063c:	9ac32421 	lsr	x1, x1, x3
   10640:	aa060021 	orr	x1, x1, x6
   10644:	9ac22000 	lsl	x0, x0, x2
   10648:	aa010000 	orr	x0, x0, x1
   1064c:	f240081f 	tst	x0, #0x7
   10650:	54000c60 	b.eq	107dc <__trunctfdf2+0x39c>  // b.none
   10654:	926a0484 	and	x4, x4, #0xc00000
   10658:	52800021 	mov	w1, #0x1                   	// #1
   1065c:	d2800006 	mov	x6, #0x0                   	// #0
   10660:	f150009f 	cmp	x4, #0x400, lsl #12
   10664:	54fff821 	b.ne	10568 <__trunctfdf2+0x128>  // b.any
   10668:	b5000a85 	cbnz	x5, 107b8 <__trunctfdf2+0x378>
   1066c:	91002000 	add	x0, x0, #0x8
   10670:	d2800006 	mov	x6, #0x0                   	// #0
   10674:	92490002 	and	x2, x0, #0x80000000000000
   10678:	17ffffc5 	b	1058c <__trunctfdf2+0x14c>
   1067c:	b5000105 	cbnz	x5, 1069c <__trunctfdf2+0x25c>
   10680:	350009e1 	cbnz	w1, 107bc <__trunctfdf2+0x37c>
   10684:	d343d801 	ubfx	x1, x0, #3, #52
   10688:	52800200 	mov	w0, #0x10                  	// #16
   1068c:	aa06d026 	orr	x6, x1, x6, lsl #52
   10690:	aa05fcd3 	orr	x19, x6, x5, lsl #63
   10694:	94000063 	bl	10820 <__sfp_handle_exceptions>
   10698:	17ffff8d 	b	104cc <__trunctfdf2+0x8c>
   1069c:	91002000 	add	x0, x0, #0x8
   106a0:	92490002 	and	x2, x0, #0x80000000000000
   106a4:	35fff741 	cbnz	w1, 1058c <__trunctfdf2+0x14c>
   106a8:	b4fffee2 	cbz	x2, 10684 <__trunctfdf2+0x244>
   106ac:	910004d3 	add	x19, x6, #0x1
   106b0:	f11ff8df 	cmp	x6, #0x7fe
   106b4:	54000421 	b.ne	10738 <__trunctfdf2+0x2f8>  // b.any
   106b8:	34fff027 	cbz	w7, 104bc <__trunctfdf2+0x7c>
   106bc:	17ffffc1 	b	105c0 <__trunctfdf2+0x180>
   106c0:	11010cc2 	add	w2, w6, #0x43
   106c4:	f101011f 	cmp	x8, #0x40
   106c8:	12800043 	mov	w3, #0xfffffffd            	// #-3
   106cc:	4b060063 	sub	w3, w3, w6
   106d0:	9ac22002 	lsl	x2, x0, x2
   106d4:	aa020022 	orr	x2, x1, x2
   106d8:	9a811041 	csel	x1, x2, x1, ne	// ne = any
   106dc:	9ac32400 	lsr	x0, x0, x3
   106e0:	f100003f 	cmp	x1, #0x0
   106e4:	9a9f07e1 	cset	x1, ne	// ne = any
   106e8:	aa000020 	orr	x0, x1, x0
   106ec:	f240081f 	tst	x0, #0x7
   106f0:	54000760 	b.eq	107dc <__trunctfdf2+0x39c>  // b.none
   106f4:	926a0484 	and	x4, x4, #0xc00000
   106f8:	52800021 	mov	w1, #0x1                   	// #1
   106fc:	d2800006 	mov	x6, #0x0                   	// #0
   10700:	f150009f 	cmp	x4, #0x400, lsl #12
   10704:	54fff321 	b.ne	10568 <__trunctfdf2+0x128>  // b.any
   10708:	b5000585 	cbnz	x5, 107b8 <__trunctfdf2+0x378>
   1070c:	91002000 	add	x0, x0, #0x8
   10710:	d2800002 	mov	x2, #0x0                   	// #0
   10714:	d2800006 	mov	x6, #0x0                   	// #0
   10718:	17ffff9d 	b	1058c <__trunctfdf2+0x14c>
   1071c:	b5fffb45 	cbnz	x5, 10684 <__trunctfdf2+0x244>
   10720:	91002000 	add	x0, x0, #0x8
   10724:	b6bffb00 	tbz	x0, #55, 10684 <__trunctfdf2+0x244>
   10728:	92877fc0 	mov	x0, #0xffffffffffffc401    	// #-15359
   1072c:	8b000073 	add	x19, x3, x0
   10730:	f11ffe7f 	cmp	x19, #0x7ff
   10734:	54fff460 	b.eq	105c0 <__trunctfdf2+0x180>  // b.none
   10738:	52800200 	mov	w0, #0x10                  	// #16
   1073c:	17ffff97 	b	10598 <__trunctfdf2+0x158>
   10740:	f10000bf 	cmp	x5, #0x0
   10744:	d2effe00 	mov	x0, #0x7ff0000000000000    	// #9218868437227405312
   10748:	92e00201 	mov	x1, #0xffefffffffffffff    	// #-4503599627370497
   1074c:	9e67001f 	fmov	d31, x0
   10750:	9e67003e 	fmov	d30, x1
   10754:	52800280 	mov	w0, #0x14                  	// #20
   10758:	1e7e0fff 	fcsel	d31, d31, d30, eq	// eq = none
   1075c:	9e6603f3 	fmov	x19, d31
   10760:	94000030 	bl	10820 <__sfp_handle_exceptions>
   10764:	17ffff5a 	b	104cc <__trunctfdf2+0x8c>
   10768:	d24000a1 	eor	x1, x5, #0x1
   1076c:	52800300 	mov	w0, #0x18                  	// #24
   10770:	d2800013 	mov	x19, #0x0                   	// #0
   10774:	17ffff66 	b	1050c <__trunctfdf2+0xcc>
   10778:	d343fc02 	lsr	x2, x0, #3
   1077c:	120028c6 	and	w6, w6, #0x7ff
   10780:	d2800013 	mov	x19, #0x0                   	// #0
   10784:	350000e1 	cbnz	w1, 107a0 <__trunctfdf2+0x360>
   10788:	b340cc53 	bfxil	x19, x2, #0, #52
   1078c:	52800200 	mov	w0, #0x10                  	// #16
   10790:	b34c28d3 	bfi	x19, x6, #52, #11
   10794:	b34100f3 	bfi	x19, x7, #63, #1
   10798:	94000022 	bl	10820 <__sfp_handle_exceptions>
   1079c:	17ffff4c 	b	104cc <__trunctfdf2+0x8c>
   107a0:	b340cc53 	bfxil	x19, x2, #0, #52
   107a4:	52800300 	mov	w0, #0x18                  	// #24
   107a8:	b34c28d3 	bfi	x19, x6, #52, #11
   107ac:	b34100f3 	bfi	x19, x7, #63, #1
   107b0:	9400001c 	bl	10820 <__sfp_handle_exceptions>
   107b4:	17ffff46 	b	104cc <__trunctfdf2+0x8c>
   107b8:	d2800006 	mov	x6, #0x0                   	// #0
   107bc:	d343fc01 	lsr	x1, x0, #3
   107c0:	aa0603f3 	mov	x19, x6
   107c4:	52800300 	mov	w0, #0x18                  	// #24
   107c8:	17ffff51 	b	1050c <__trunctfdf2+0xcc>
   107cc:	d34c28c6 	ubfiz	x6, x6, #52, #11
   107d0:	aa400cc0 	orr	x0, x6, x0, lsr #3
   107d4:	aa05fc13 	orr	x19, x0, x5, lsl #63
   107d8:	17ffff3d 	b	104cc <__trunctfdf2+0x8c>
   107dc:	d343fc01 	lsr	x1, x0, #3
   107e0:	36580084 	tbz	w4, #11, 107f0 <__trunctfdf2+0x3b0>
   107e4:	d2800013 	mov	x19, #0x0                   	// #0
   107e8:	52800100 	mov	w0, #0x8                   	// #8
   107ec:	17ffff48 	b	1050c <__trunctfdf2+0xcc>
   107f0:	aa05fc33 	orr	x19, x1, x5, lsl #63
   107f4:	9e670260 	fmov	d0, x19
   107f8:	f9400bf3 	ldr	x19, [sp, #16]
   107fc:	a8c27bfd 	ldp	x29, x30, [sp], #32
   10800:	d65f03c0 	ret
	...

0000000000010820 <__sfp_handle_exceptions>:
   10820:	36000080 	tbz	w0, #0, 10830 <__sfp_handle_exceptions+0x10>
   10824:	0f00041f 	movi	v31.2s, #0x0
   10828:	1e3f1be0 	fdiv	s0, s31, s31
   1082c:	d53b4421 	mrs	x1, fpsr
   10830:	360800a0 	tbz	w0, #1, 10844 <__sfp_handle_exceptions+0x24>
   10834:	1e2e101e 	fmov	s30, #1.000000000000000000e+00
   10838:	0f00041d 	movi	v29.2s, #0x0
   1083c:	1e3d1bc0 	fdiv	s0, s30, s29
   10840:	d53b4421 	mrs	x1, fpsr
   10844:	36100100 	tbz	w0, #2, 10864 <__sfp_handle_exceptions+0x44>
   10848:	5298b5c2 	mov	w2, #0xc5ae                	// #50606
   1084c:	12b01001 	mov	w1, #0x7f7fffff            	// #2139095039
   10850:	72ae93a2 	movk	w2, #0x749d, lsl #16
   10854:	1e27003f 	fmov	s31, w1
   10858:	1e27005e 	fmov	s30, w2
   1085c:	1e3e2be0 	fadd	s0, s31, s30
   10860:	d53b4421 	mrs	x1, fpsr
   10864:	36180080 	tbz	w0, #3, 10874 <__sfp_handle_exceptions+0x54>
   10868:	0f04441c 	movi	v28.2s, #0x80, lsl #16
   1086c:	1e3c0b80 	fmul	s0, s28, s28
   10870:	d53b4421 	mrs	x1, fpsr
   10874:	362000c0 	tbz	w0, #4, 1088c <__sfp_handle_exceptions+0x6c>
   10878:	12b01000 	mov	w0, #0x7f7fffff            	// #2139095039
   1087c:	1e2e101e 	fmov	s30, #1.000000000000000000e+00
   10880:	1e27001f 	fmov	s31, w0
   10884:	1e3e3be0 	fsub	s0, s31, s30
   10888:	d53b4420 	mrs	x0, fpsr
   1088c:	d65f03c0 	ret
