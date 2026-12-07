	.file	"tmr_voter.adb"
	.text
	.align 2
	.p2align 4
	.globl	tmr_voter__count
	.type	tmr_voter__count, @function
tmr_voter__count:
.LFB2:
	.cfi_startproc
	movzbl	%sil, %esi
	movzbl	%dil, %edi
	movzbl	%dl, %edx
	addl	%esi, %edi
	leal	(%rdi,%rdx), %eax
	xorl	%edx, %edx
	xorl	%esi, %esi
	xorl	%edi, %edi
	ret
	.cfi_endproc
.LFE2:
	.size	tmr_voter__count, .-tmr_voter__count
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC2:
	.string	"failed postcondition from tmr_voter.ads:7"
	.section	.rodata
	.align 8
.LC1:
	.long	1
	.long	41
	.text
	.align 2
	.p2align 4
	.globl	tmr_voter__vote
	.type	tmr_voter__vote, @function
tmr_voter__vote:
.LFB4:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	.cfi_offset 13, -24
	movl	%edi, %r13d
	movzbl	%dil, %edi
	pushq	%r12
	.cfi_offset 12, -32
	movl	%esi, %r12d
	movzbl	%sil, %esi
	pushq	%rbx
	.cfi_offset 3, -40
	movl	%edx, %ebx
	movzbl	%dl, %edx
	subq	$8, %rsp
	call	tmr_voter__count@PLT
	cmpl	$1, %eax
	movl	%ebx, %eax
	setg	%dl
	orl	%r12d, %eax
	andl	%r12d, %ebx
	andl	%r13d, %eax
	orl	%ebx, %eax
	cmpb	%dl, %al
	jne	.L6
	addq	$8, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	xorl	%edx, %edx
	xorl	%esi, %esi
	xorl	%edi, %edi
	ret
.L6:
	.cfi_restore_state
	leaq	.LC2(%rip), %rdi
	leaq	.LC1(%rip), %rsi
	call	system__assertions__raise_assert_failure@PLT
	.cfi_endproc
.LFE4:
	.size	tmr_voter__vote, .-tmr_voter__vote
	.globl	tmr_voter_E
	.data
	.align 2
	.type	tmr_voter_E, @object
	.size	tmr_voter_E, 2
tmr_voter_E:
	.zero	2
	.ident	"GCC: (GNU) 15.3.0"
	.section	.note.GNU-stack,"",@progbits
