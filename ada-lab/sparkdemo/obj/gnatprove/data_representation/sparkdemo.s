	.file	"sparkdemo.adb"
	.text
	.section	.rodata
.LC4:
	.ascii	"sparkdemo.adb"
	.zero	1
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC5:
	.string	"All runtime assertions passed."
	.section	.rodata
	.align 8
.LC0:
	.long	1
	.long	11
	.align 8
.LC1:
	.long	1
	.long	7
	.align 8
.LC2:
	.long	1
	.long	20
	.align 8
.LC3:
	.long	1
	.long	30
	.text
	.align 2
	.p2align 4
	.globl	_ada_sparkdemo
	.type	_ada_sparkdemo, @function
_ada_sparkdemo:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%edx, %edx
	movl	$1, %esi
	movl	$1, %edi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$168, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	call	tmr_voter__vote@PLT
	testb	%al, %al
	je	.L2
	xorl	%edx, %edx
	movl	$1, %esi
	leaq	-128(%rbp), %rbx
	movl	$1, %edi
	movb	$32, -132(%rbp)
	leaq	.LC0(%rip), %r13
	movl	$1163219540, -136(%rbp)
	call	tmr_voter__count@PLT
	movq	%rbx, %rsi
	movq	%r13, %rdx
	movl	%eax, %edi
	call	system__img_int__impl__image_integer@PLT
	xorl	%edx, %edx
	movl	$4, %ecx
	movl	$24, %esi
	testl	%eax, %eax
	cmovns	%eax, %edx
	movl	$35, %eax
	movl	%edx, %r14d
	movl	$34, %edx
.L3:
	movdqa	.LC6(%rip), %xmm0
	leaq	-136(%rbp), %rdi
	addl	%edx, %r14d
	movq	%rdi, -184(%rbp)
	movaps	%xmm0, -96(%rbp)
	movl	$540876841, -81(%rbp)
	testb	$4, %cl
	jne	.L35
	testl	%ecx, %ecx
	jne	.L36
.L5:
	movabsq	$8389772277102682156, %rcx
	leaq	-96(%rbp), %r12
	movq	%rcx, -97(%rbp,%rsi)
	movl	$540876916, -90(%rbp,%rsi)
	cmpl	%edx, %r14d
	jle	.L10
	movslq	%r14d, %rdx
	leaq	-97(%rbp,%rax), %rdi
	movq	%rbx, %rsi
	subq	%rax, %rdx
	addq	$1, %rdx
	call	memcpy@PLT
	cmpl	$46, %r14d
	jg	.L37
.L10:
	leaq	-168(%rbp), %rax
	movq	%r12, %rdi
	movl	$1, -168(%rbp)
	movq	%rax, %rsi
	movl	%r14d, -164(%rbp)
	call	ada__text_io__put_line__2@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$1, %edi
	call	tmr_voter__vote@PLT
	testb	%al, %al
	jne	.L38
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$1, %edi
	movb	$69, -132(%rbp)
	movl	$1397506374, -136(%rbp)
	call	tmr_voter__count@PLT
	movq	%rbx, %rsi
	movq	%r13, %rdx
	movl	%eax, %edi
	call	system__img_int__impl__image_integer@PLT
	xorl	%edx, %edx
	movl	$5, %ecx
	movl	$25, %esi
	testl	%eax, %eax
	cmovns	%eax, %edx
	movl	$36, %eax
	movl	%edx, %r14d
	movl	$35, %edx
.L12:
	movdqa	.LC7(%rip), %xmm0
	addl	%edx, %r14d
	movaps	%xmm0, -96(%rbp)
	movl	$540876841, -81(%rbp)
	testb	$4, %cl
	jne	.L39
	testl	%ecx, %ecx
	je	.L14
	movzbl	-136(%rbp), %ecx
	movb	%cl, -77(%rbp)
.L14:
	movabsq	$8389772277102682156, %rcx
	movq	%rcx, -97(%rbp,%rsi)
	movl	$540876916, -90(%rbp,%rsi)
	cmpl	%r14d, %edx
	jge	.L19
	movslq	%r14d, %rdx
	leaq	-1(%r12,%rax), %rdi
	movq	%rbx, %rsi
	subq	%rax, %rdx
	addq	$1, %rdx
	call	memcpy@PLT
	cmpl	$46, %r14d
	jg	.L40
.L19:
	leaq	-160(%rbp), %rax
	movq	%r12, %rdi
	movl	%r14d, -156(%rbp)
	movl	$1, -160(%rbp)
	movq	%rax, %rsi
	call	ada__text_io__put_line__2@PLT
	leaq	samples.0(%rip), %rdi
	leaq	.LC1(%rip), %rsi
	call	array_stats__max_element@PLT
	leaq	samples.0(%rip), %rdi
	leaq	.LC1(%rip), %rsi
	movl	%eax, %r14d
	call	array_stats__sum@PLT
	movq	%rbx, %rsi
	movq	%r13, %rdx
	movl	%r14d, %edi
	movq	%rax, %r15
	call	system__img_int__impl__image_integer@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	leaq	-89(%rbp), %rdi
	testl	%eax, %eax
	movl	$544760141, -96(%rbp)
	cmovs	%edx, %eax
	movl	$540876832, -93(%rbp)
	leal	7(%rax), %ecx
	movslq	%ecx, %rdx
	movl	%ecx, -208(%rbp)
	subq	$7, %rdx
	call	memcpy@PLT
	movl	-208(%rbp), %ecx
	cmpl	$18, %ecx
	jg	.L41
	leaq	-152(%rbp), %rax
	movq	%r12, %rdi
	movl	%ecx, -148(%rbp)
	movl	$1, -152(%rbp)
	movq	%rax, %rsi
	call	ada__text_io__put_line__2@PLT
	movq	%rbx, %rsi
	leaq	.LC2(%rip), %rdx
	movq	%r15, %rdi
	call	system__img_lli__impl__image_integer@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	leaq	-89(%rbp), %rdi
	testl	%eax, %eax
	movl	$544044371, -96(%rbp)
	cmovs	%edx, %eax
	movl	$540876832, -93(%rbp)
	leal	7(%rax), %ecx
	movslq	%ecx, %rdx
	movl	%ecx, -208(%rbp)
	subq	$7, %rdx
	call	memcpy@PLT
	movl	-208(%rbp), %ecx
	cmpl	$27, %ecx
	jg	.L42
	leaq	-144(%rbp), %rax
	movq	%r12, %rdi
	movl	%ecx, -140(%rbp)
	movl	$1, -144(%rbp)
	movq	%rax, %rsi
	call	ada__text_io__put_line__2@PLT
	movl	$12, %esi
	movl	$144, %edi
	movq	%rbx, -208(%rbp)
	movq	$0, -200(%rbp)
	call	array_stats__safe_div@PLT
	movq	-208(%rbp), %rsi
	movq	%r13, %rdx
	movl	%eax, %edi
	call	system__img_int__impl__image_integer@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	leaq	-89(%rbp), %rdi
	testl	%eax, %eax
	movl	$544631108, -96(%rbp)
	cmovs	%edx, %eax
	movl	$540876832, -93(%rbp)
	leal	7(%rax), %r13d
	movslq	%r13d, %rdx
	subq	$7, %rdx
	call	memcpy@PLT
	cmpl	$18, %r13d
	jg	.L43
	movl	%r13d, -132(%rbp)
	movq	%r12, %rdi
	movq	-184(%rbp), %r13
	movl	$1, -136(%rbp)
	movq	%r13, %rsi
	call	ada__text_io__put_line__2@PLT
	leaq	.LC5(%rip), %rdi
	leaq	.LC3(%rip), %rsi
	call	ada__text_io__put_line__2@PLT
	addq	$168, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	xorl	%eax, %eax
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	xorl	%edi, %edi
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	.cfi_restore_state
	xorl	%edx, %edx
	movl	$1, %esi
	leaq	-128(%rbp), %rbx
	movl	$1, %edi
	movb	$69, -132(%rbp)
	leaq	.LC0(%rip), %r13
	movl	$1397506374, -136(%rbp)
	call	tmr_voter__count@PLT
	movq	%rbx, %rsi
	movq	%r13, %rdx
	movl	%eax, %edi
	call	system__img_int__impl__image_integer@PLT
	xorl	%edx, %edx
	movl	$5, %ecx
	movl	$25, %esi
	testl	%eax, %eax
	cmovns	%eax, %edx
	movl	$36, %eax
	movl	%edx, %r14d
	movl	$35, %edx
	jmp	.L3
	.p2align 4,,10
	.p2align 3
.L38:
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	$1, %edi
	movb	$32, -132(%rbp)
	movl	$1163219540, -136(%rbp)
	call	tmr_voter__count@PLT
	movq	%rbx, %rsi
	movq	%r13, %rdx
	movl	%eax, %edi
	call	system__img_int__impl__image_integer@PLT
	xorl	%edx, %edx
	movl	$4, %ecx
	movl	$24, %esi
	testl	%eax, %eax
	cmovns	%eax, %edx
	movl	$35, %eax
	movl	%edx, %r14d
	movl	$34, %edx
	jmp	.L12
	.p2align 4,,10
	.p2align 3
.L36:
	movzbl	-136(%rbp), %ecx
	movb	%cl, -77(%rbp)
	jmp	.L5
	.p2align 4,,10
	.p2align 3
.L35:
	movl	-136(%rbp), %edi
	movl	%ecx, %ecx
	movl	%edi, -77(%rbp)
	movq	-184(%rbp), %rdi
	movl	-4(%rdi,%rcx), %edi
	movl	%edi, -81(%rbp,%rcx)
	jmp	.L5
.L37:
	movl	$14, %esi
	leaq	.LC4(%rip), %rdi
	call	__gnat_rcheck_CE_Range_Check@PLT
	.p2align 4,,10
	.p2align 3
.L39:
	movl	-136(%rbp), %edi
	movl	%ecx, %ecx
	movl	%edi, -77(%rbp)
	movq	-184(%rbp), %rdi
	movl	-4(%rdi,%rcx), %edi
	movl	%edi, -81(%rbp,%rcx)
	jmp	.L14
.L40:
	movl	$17, %esi
	leaq	.LC4(%rip), %rdi
	call	__gnat_rcheck_CE_Range_Check@PLT
.L43:
	movl	$24, %esi
	leaq	.LC4(%rip), %rdi
	call	__gnat_rcheck_CE_Range_Check@PLT
.L41:
	movl	$22, %esi
	leaq	.LC4(%rip), %rdi
	call	__gnat_rcheck_CE_Range_Check@PLT
.L42:
	movl	$23, %esi
	leaq	.LC4(%rip), %rdi
	call	__gnat_rcheck_CE_Range_Check@PLT
	.cfi_endproc
.LFE1:
	.size	_ada_sparkdemo, .-_ada_sparkdemo
	.section	.rodata
	.align 16
	.type	samples.0, @object
	.size	samples.0, 28
samples.0:
	.long	10
	.long	-3
	.long	42
	.long	7
	.long	42
	.long	-99
	.long	25
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.quad	7310590648268246356
	.quad	2974113343957379104
	.align 16
.LC7:
	.quad	7310590648268246356
	.quad	2974113283827836960
	.ident	"GCC: (GNU) 15.3.0"
	.section	.note.GNU-stack,"",@progbits
