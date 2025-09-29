	.text
	.file	"main.sy"
	.globl	array_average                   # -- Begin function array_average
	.p2align	4, 0x90
	.type	array_average,@function
array_average:                          # @array_average
	.cfi_startproc
# %bb.0:                                # %entry
	movl	$0, -4(%rsp)
	movl	$0, -8(%rsp)
	cmpl	%esi, -8(%rsp)
	jge	.LBB0_3
	.p2align	4, 0x90
.LBB0_2:                                # %loop.body
                                        # =>This Inner Loop Header: Depth=1
	movslq	-8(%rsp), %rax
	movl	(%rdi,%rax,4), %ecx
	addl	%ecx, -4(%rsp)
	incl	%eax
	movl	%eax, -8(%rsp)
	cmpl	%esi, -8(%rsp)
	jl	.LBB0_2
.LBB0_3:                                # %loop.end
	movl	-4(%rsp), %eax
	cltd
	idivl	%esi
	retq
.Lfunc_end0:
	.size	array_average, .Lfunc_end0-array_average
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:                                # %entry
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movabsq	$85899345930, %rax              # imm = 0x140000000A
	movq	%rax, 20(%rsp)
	movabsq	$171798691870, %rax             # imm = 0x280000001E
	movq	%rax, 28(%rsp)
	movl	$50, 36(%rsp)
	leaq	20(%rsp), %rdi
	movl	$5, %esi
	callq	array_average@PLT
	movl	%eax, 12(%rsp)
	callq	getint@PLT
	movl	%eax, 16(%rsp)
	cmpl	12(%rsp), %eax
	jle	.LBB1_2
# %bb.1:                                # %if.greater
	movl	$62, %edi
	jmp	.LBB1_5
.LBB1_2:                                # %if.not.greater
	jge	.LBB1_4
# %bb.3:                                # %if.less
	movl	$60, %edi
	jmp	.LBB1_5
.LBB1_4:                                # %if.equal
	movl	$61, %edi
.LBB1_5:                                # %if.end
	callq	putch@PLT
	movl	$10, %edi
	callq	putch@PLT
	xorl	%eax, %eax
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function
	.section	".note.GNU-stack","",@progbits
