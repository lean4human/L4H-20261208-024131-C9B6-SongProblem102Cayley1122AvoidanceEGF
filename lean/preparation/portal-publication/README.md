# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Song’s Problem 10.2 for 1122-avoiding Cayley permutations

## Original statement

    Determine the exponential generating function of the linear-order species $\operatorname{Cay}(1122)$ in Song’s Problem 10.2. If $c_n$ denotes the number of length-$n$ Cayley words avoiding $1122$, prove the following identity in $\mathbb Q[[x]]$ for all degrees, including degree zero.
    
    $$
    \sum_{n\ge0} c_n\frac{x^n}{n!}
    =\frac12\left(1+\frac{1}{1-x}\exp\left((1-x/2)\int_0^1
      \frac{x\,du}{1-x-x^2u(1-u)}\right)\right).
    $$

## Source or original work

    Sebastian Song, Length-four pattern avoidance in Cayley permutations via combinatorial species, arXiv:2612.04388v1, §10.2, Problem 10.2, printed p. 21. Song asks to determine Cay(1122), Cay(1221), and Cay(1212). This target addresses the 1122 component through its exponential generating function. Remark 8.6 gives the single count c₅ = 520.

## Definitions and assumptions

    For each $n\ge0$, a Cayley word is a surjection from the ordered positions $[n]=\{1,\ldots,n\}$ onto an initial alphabet $[k]$ for some $0\le k\le n$. The empty word has $n=k=0$. A scattered occurrence of $1122$ has four strictly increasing positions whose values are $a,a,b,b$ with $a<b$. The coefficients of the denominator and its formal inverse lie in $\mathbb Q[u]$. Its constant coefficient in $x$ is $1$. Integrate each polynomial coefficient in $u$ from $0$ to $1$ using $\int_0^1u^m\,du=1/(m+1)$. The formal exponential is composed with a series whose constant coefficient in $x$ is $0$.
