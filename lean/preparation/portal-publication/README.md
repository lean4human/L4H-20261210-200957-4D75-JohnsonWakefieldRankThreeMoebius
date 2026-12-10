# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Johnson–Wakefield Question 6.19 on J-Möbius vanishing for a rank-three connected nonmodular matroid

## Original statement

    Does there exist a finite, connected, nonmodular matroid $M$ of rank three whose J-Möbius polynomial satisfies $\mathcal M(M,-1)=0$?

## Source or original work

    John Johnson and Max Wakefield, A non-associative incidence near-ring with a generalized Möbius function, arXiv:2204.07158v1 (14 April 2022). Question 6.19, §6, p. 20, arXiv:2204.07158v1. “Is there a rank 3 non-modular connected matroid M such that 𝓜(M, −1) = 0?”

## Definitions and assumptions

    Write $E(M)$ for the ground set and $L(M)$ for the lattice of flats ordered by inclusion. Connectedness means that every pair of distinct elements of $E(M)$ lies in a common circuit. A matroid is modular if every pair of flats $F,G$ satisfies $r(F)+r(G)=r(F\cup G)+r(F\cap G)$.
    
    For each weakly increasing triple $x\le y\le z$ in $L(M)$, Definition 5.1 determines the integer-valued function $J$ by
    
    $$\sum_{x\le a\le y\le b\le z} J(a,y,b)=\delta_3(x,y,z),\qquad \delta_3(x,y,z)=\begin{cases}1 & x=y=z,\\0 & \text{otherwise.}\end{cases}$$
    
    In Definition 6.2, write $r(M)=r(E(M))$. The J-Möbius polynomial is
    
    $$\mathcal M(M,t)=\sum_{\substack{x,y,z\in L(M)\\x\le y\le z}} J(x,y,z)\,t^{3r(M)-r(x)-r(y)-r(z)}.$$
