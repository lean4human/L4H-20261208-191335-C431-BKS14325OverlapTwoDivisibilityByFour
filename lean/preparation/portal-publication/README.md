# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Blitvić–Kammoun–Steingrímsson §7 item 11 on divisibility by 4 for overlap-two packings of 14325

## Original statement

    For an integer $j\ge 1$, let $A(j)$ be the number of permutations $\sigma$ of $\{1,\ldots,3j+2\}$ such that each length-five window starting at $1+3t$, for $0\le t<j$, has the relative order of the consecutive pattern $14325$. With $(r_1,\ldots,r_5)=(1,4,3,2,5)$, this means that for every such $t$ and every $a,b\in\{1,\ldots,5\}$,
    $$
    \sigma_{3t+a}<\sigma_{3t+b}\quad\Longleftrightarrow\quad r_a<r_b.
    $$
    Further occurrences at other starting positions are allowed.
    
    For every $j\ge 1$ for which there are no nonnegative integers $p\le i$ with $j+1=2^i+2^p$, is $A(j)$ divisible by $4$?

## Source or original work

    Natasha Blitvić, Mohammed Slim Kammoun, Einar Steingrímsson. Permutations, Pattern Covers, Posets and Positivity: Part I: Patterns and Posets. arXiv:2610.29846v1 (2026). DOI 10.48550/arXiv.2610.29846. §7, item 11, second paragraph, p. 49. The packing definition is in §2, Definitions 2.2–2.3 and 2.6 and Remark 2.7, pp. 6–7.

## Definitions and assumptions

    The index $j$ is a positive integer. Each permutation satisfying the prescribed windows contributes once to $A(j)$. The possible exception indices include the cases $p=0$ and $p=i$.
