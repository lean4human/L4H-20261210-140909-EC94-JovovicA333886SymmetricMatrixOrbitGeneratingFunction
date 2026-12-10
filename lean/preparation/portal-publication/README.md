# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Vladeta Jovovic’s generating-function conjecture for OEIS A333886

## Original statement

    For each nonnegative integer $n$, let $M_n$ be the set of $4\times4$ matrices with nonnegative integer entries whose row sums and column sums are all $n$. Two matrices $A,B\in M_n$ lie in the same orbit if there are permutations $\sigma,\tau\in S_4$, chosen independently, with $B_{ij}=A_{\sigma(i),\tau(j)}$ for all $i,j\in\{1,2,3,4\}$. Let $a(n)$ be the number of these orbits containing at least one matrix $B$ with $B_{ij}=B_{ji}$ for every $i,j$. Is the following ordinary generating-function identity true?
    
    $$
    \sum_{n=0}^{\infty}a(n)x^n=\frac{1-2x+4x^{2}-x^{3}+9x^{4}+x^{5}+12x^{6}+6x^{8}-x^{9}+x^{10}}{(1-x)^3(1-x^2)(1-x^3)^2(1-x^4)}.
    $$

## Source or original work

    The On-Line Encyclopedia of Integer Sequences, A333886. Andrew Howroyd defined the sequence on April 8, 2020. Vladeta Jovovic proposed the generating function in the FORMULA entry dated November 25, 2026. The entry title defines the matrices and OFFSET gives the first index.

## Definitions and assumptions

    The range of $n$ includes $0$. The identity is interpreted in the rational formal power series ring $\mathbb{Q}[[x]]$. The denominator has constant coefficient $1$, so its inverse exists in that ring.
