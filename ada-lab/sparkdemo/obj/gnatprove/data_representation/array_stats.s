	.file	"array_stats.adb"
	.text
	.align 2
	.p2align 4
	.globl	array_stats__int_vectorIP
	.type	array_stats__int_vectorIP, @function
array_stats__int_vectorIP:
.LFB2:
	.cfi_startproc
	ret
	.cfi_endproc
.LFE2:
	.size	array_stats__int_vectorIP, .-array_stats__int_vectorIP
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC2:
	.string	"failed precondition from array_stats.ads:17"
	.align 8
.LC3:
	.string	"failed precondition from array_stats.ads:18"
	.section	.rodata
	.align 8
.LC0:
	.long	1
	.long	43
	.text
	.align 2
	.p2align 4
	.globl	array_stats__safe_div
	.type	array_stats__safe_div, @function
array_stats__safe_div:
.LFB3:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	testl	%esi, %esi
	je	.L7
	cmpl	$-2147483648, %edi
	movl	%edi, %eax
	sete	%cl
	cmpl	$-1, %esi
	sete	%dl
	testb	%dl, %cl
	jne	.L8
	cltd
	idivl	%esi
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	xorl	%edi, %edi
	ret
.L7:
	.cfi_restore_state
	leaq	.LC2(%rip), %rdi
	leaq	.LC0(%rip), %rsi
	call	system__assertions__raise_assert_failure@PLT
.L8:
	leaq	.LC3(%rip), %rdi
	leaq	.LC0(%rip), %rsi
	call	system__assertions__raise_assert_failure@PLT
	.cfi_endproc
.LFE3:
	.size	array_stats__safe_div, .-array_stats__safe_div
	.section	.rodata.str1.8
	.align 8
.LC4:
	.string	"failed precondition from array_stats.ads:22"
	.align 8
.LC5:
	.string	"Loop_Invariant failed at array_stats.adb:16"
	.text
	.align 2
	.p2align 4
	.globl	array_stats__sum
	.type	array_stats__sum, @function
array_stats__sum:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %r9
	movslq	(%rsi), %rdi
	movslq	4(%rsi), %r8
	leaq	999(%rdi), %rcx
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	cmpq	%r8, %rcx
	jl	.L18
	cmpl	%r8d, %edi
	jg	.L15
	movq	%rdi, %rax
	leaq	-1(%rdi), %rdx
	xorl	%ecx, %ecx
	negq	%rax
	leaq	(%r9,%rax,4), %r9
	jmp	.L14
	.p2align 4,,10
	.p2align 3
.L19:
	negq	%rax
	cmpq	%rax, %rcx
	jg	.L12
	movslq	(%r9,%rdx,4), %rax
	addq	%rax, %rcx
	cmpq	%rdx, %r8
	je	.L9
.L14:
	addq	$1, %rdx
	movq	%rdi, %rax
	movslq	%edx, %rsi
	subq	%rsi, %rax
	salq	$31, %rax
	cmpq	%rcx, %rax
	jle	.L19
.L12:
	leaq	.LC5(%rip), %rdi
	leaq	.LC0(%rip), %rsi
	call	system__assertions__raise_assert_failure@PLT
	.p2align 4,,10
	.p2align 3
.L15:
	xorl	%ecx, %ecx
.L9:
	movq	%rcx, %rax
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	xorl	%edi, %edi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	ret
.L18:
	.cfi_restore_state
	leaq	.LC4(%rip), %rdi
	leaq	.LC0(%rip), %rsi
	call	system__assertions__raise_assert_failure@PLT
	.cfi_endproc
.LFE4:
	.size	array_stats__sum, .-array_stats__sum
	.section	.rodata.str1.8
	.align 8
.LC6:
	.string	"failed precondition from array_stats.ads:11"
	.section	.rodata
.LC7:
	.ascii	"array_stats.adb"
	.zero	1
	.section	.rodata.str1.8
	.align 8
.LC8:
	.string	"Loop_Invariant failed at array_stats.adb:32"
	.align 8
.LC9:
	.string	"failed postcondition from array_stats.ads:13"
	.align 8
.LC10:
	.string	"failed postcondition from array_stats.ads:12"
	.section	.rodata
	.align 8
.LC1:
	.long	1
	.long	44
	.text
	.align 2
	.p2align 4
	.globl	array_stats__max_element
	.type	array_stats__max_element, @function
array_stats__max_element:
.LFB5:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rdi, %rdx
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$8, %rsp
	.cfi_offset 3, -24
	movl	(%rsi), %edi
	movl	4(%rsi), %r8d
	cmpl	%r8d, %edi
	jg	.L48
	movslq	%edi, %rax
	movl	(%rdx), %ebx
	movslq	%r8d, %r10
	leaq	-1(%rax), %r11
	negq	%rax
	leaq	(%rdx,%rax,4), %rcx
	movq	%r11, %r9
	movl	%ebx, %edx
	jmp	.L33
	.p2align 4,,10
	.p2align 3
.L45:
	leal	1(%r9), %eax
	cmpl	%eax, %edi
	jl	.L28
	addq	$1, %r9
	cmpq	%r10, %r9
	je	.L49
.L33:
	cmpl	%r9d, %edi
	jle	.L22
	cmpl	%edx, %ebx
	je	.L45
.L23:
	leaq	.LC8(%rip), %rdi
	leaq	.LC0(%rip), %rsi
	call	system__assertions__raise_assert_failure@PLT
	.p2align 4,,10
	.p2align 3
.L28:
	movl	4(%rcx,%r9,4), %eax
	cmpl	%eax, %edx
	cmovl	%eax, %edx
	addq	$1, %r9
	cmpq	%r10, %r9
	jne	.L33
.L49:
	movq	%r11, %rax
	jmp	.L35
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L50:
	cmpq	%r10, %rax
	je	.L37
.L35:
	addq	$1, %rax
	cmpl	%edx, (%rcx,%rax,4)
	jle	.L50
	leaq	.LC10(%rip), %rdi
	leaq	.LC1(%rip), %rsi
	call	system__assertions__raise_assert_failure@PLT
	.p2align 4,,10
	.p2align 3
.L22:
	movq	%r11, %rax
	movslq	%r9d, %rsi
	.p2align 4
	.p2align 3
.L27:
	addq	$1, %rax
	cmpl	%eax, %edi
	jg	.L25
	cmpl	%eax, %r8d
	jge	.L51
.L25:
	movl	$32, %esi
	leaq	.LC7(%rip), %rdi
	call	__gnat_rcheck_CE_Index_Check@PLT
	.p2align 4,,10
	.p2align 3
.L51:
	cmpl	%edx, (%rcx,%rax,4)
	jg	.L23
	cmpq	%rsi, %rax
	jne	.L27
	cmpl	%edx, %ebx
	je	.L28
	movq	%r11, %rax
	.p2align 4
	.p2align 3
.L31:
	addq	$1, %rax
	cmpl	%eax, %r8d
	jl	.L39
	cmpl	%eax, %edi
	jle	.L29
.L39:
	movl	$35, %esi
	leaq	.LC7(%rip), %rdi
	call	__gnat_rcheck_CE_Index_Check@PLT
	.p2align 4,,10
	.p2align 3
.L29:
	cmpl	(%rcx,%rax,4), %edx
	je	.L28
	cmpq	%rax, %rsi
	jne	.L31
	jmp	.L23
	.p2align 4
	.p2align 4,,10
	.p2align 3
.L53:
	cmpq	%r10, %r11
	je	.L52
.L37:
	addq	$1, %r11
	cmpl	%edx, (%rcx,%r11,4)
	jne	.L53
	movl	%edx, %eax
	movq	-8(%rbp), %rbx
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	xorl	%edi, %edi
	xorl	%r8d, %r8d
	xorl	%r9d, %r9d
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	ret
.L52:
	.cfi_restore_state
	leaq	.LC9(%rip), %rdi
	leaq	.LC1(%rip), %rsi
	call	system__assertions__raise_assert_failure@PLT
.L48:
	leaq	.LC6(%rip), %rdi
	leaq	.LC0(%rip), %rsi
	call	system__assertions__raise_assert_failure@PLT
	.cfi_endproc
.LFE5:
	.size	array_stats__max_element, .-array_stats__max_element
	.globl	array_stats_E
	.data
	.align 2
	.type	array_stats_E, @object
	.size	array_stats_E, 2
array_stats_E:
	.zero	2
	.ident	"GCC: (GNU) 15.3.0"
	.section	.note.GNU-stack,"",@progbits
