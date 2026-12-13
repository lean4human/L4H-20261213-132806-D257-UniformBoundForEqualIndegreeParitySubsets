# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A uniform bound for equal in-degree parity subsets in tournaments

## Original statement

    Does there exist an absolute constant $C>0$ such that for every fixed positive odd integer $m$ and every real $\varepsilon>0$, there is an integer $N$ such that for every integer $n\ge N$ and every tournament $T$ on $n$ vertices, the following inequality holds?
    
    $$
    |E_m(T)|\le C\,2^{1-m}\binom{n}{m}+\varepsilon n^m.
    $$
    
    For the chosen $C$, the threshold $N$ may depend on $m$ and $\varepsilon$ and must work for all tournaments of every order $n\ge N$.

## Source or original work

    Witold Sikora and Piotr Kuc. A Parity Identity for Tournaments and the Inducibility of Carousels. arXiv:2612.14000v1, 8 December 2026. Conjecture 9.1 on PDF page 14. Section 1.2 on PDF page 2 defines the counted sets.

## Definitions and assumptions

    A tournament $T$ on a finite vertex set $V$ has no loops and has exactly one directed arc between each pair of distinct vertices. For $X\subseteq V$ and $u\in X$, let $d_X(u)=|\{v\in X\mid v\to u\}|$ be the in-degree of $u$ within $X$. For $m\ge 1$, let $E_m(T)$ be the family of $m$-element subsets $X$ of $V$ for which the values $d_X(u)$, with $u\in X$, all have the same parity.
