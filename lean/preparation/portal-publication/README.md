# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Meeussen's Conjecture 3.3 on Hermite values in the first beta column

## Original statement

    Prove Meeussen's conjecture that for every natural number $n$, including $0$, the first column of the beta triangle satisfies
    $$
    \beta_{n,0}=H_n\!\left(\frac{1}{2}\right)
    $$
    Here $H_n$ is the physicists' Hermite polynomial.

## Source or original work

    Suresh Govindarajan, Notes on higher-dimensional partitions, arXiv:1203.4419v1 (20 March 2012). §3.1, Conjecture 3.3 (Meeussen) and equation (3.4), printed p. 17 (PDF p. 18).

## Definitions and assumptions

    For natural numbers $r,m$, let $A_m(r)=a_{m+r+1,r}$ count finite coordinatewise lower ideals in $\mathbb{N}^r$ with the origin, all $r$ labelled unit vectors, and exactly $m$ additional nodes. Axis labels are retained.
    
    In equation (3.1), the normalized row is the rational polynomial $g_m$ of degree at most $2m$ whose values at all natural $r$ satisfy
    $$
    g_m(r)=2^m m!\,A_m(r)=\sum_{z=0}^{2m}\alpha_{m,z}\,r^{2m-z}
    $$
    Set $\alpha_{m,z}=0$ for $z>2m$. Equation (3.4) at column $0$ gives
    $$
    \beta_{n,0}=\sum_{m=0}^{n}(-1)^{m+n}\binom{n}{m}\alpha_{m,n}
    $$
    The Hermite convention is
    $$
    H_n(x)=\sum_{k=0}^{\lfloor n/2\rfloor}\frac{(-1)^k n!}{k!(n-2k)!}(2x)^{n-2k}
    $$
