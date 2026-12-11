# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Arithmetic periodicity of Family B cut games

## Original statement

    Let $X$ be any nonempty set of even positive integers at least $4$, and let $Y$ be any nonempty set of odd positive integers at least $5$. Set $C=\{1\}\cup X\cup Y$. Is the single-pile nim-sequence $G_C$ of normal-play cut arithmetic-periodic for every such $C$?
    
    More precisely, for each such cut-set, do there exist positive integers $P$ and $s$, a period and its increment, such that
    $$G_C(n+P)=G_C(n)+s\qquad\text{for every integer }n\ge 1?$$
    The period and increment may depend on the cut-set.

## Source or original work

    Paul Ellis and Thotsaporn Aek Thanatipanonda, arXiv:2203.02457v1, Section 7, pages 18 and 19. The Family B paragraph and the note on arithmetic periodicity following Conjecture 2.

## Definitions and assumptions

    A player chooses one pile of size $n$ and a cut number $d\in C$, then splits the pile into $d+1$ nonempty piles. The sizes $h_0,\ldots,h_d$ are positive integers with $h_0+\cdots+h_d=n$. The last player to make a legal move wins. The nim-value of a legal option is $G_C(h_0)\oplus\cdots\oplus G_C(h_d)$, where $\oplus$ is bitwise xor. The single-pile nim-value $G_C(n)$ is the least nonnegative integer absent from the set of legal option values.
