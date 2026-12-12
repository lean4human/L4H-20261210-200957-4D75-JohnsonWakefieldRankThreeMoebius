# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Johnson–Wakefield Question 6.19 on J-Möbius vanishing for a rank-three connected nonmodular matroid

## Original statement

    Does there exist a finite, connected, nonmodular matroid $M$ of rank three whose J-Möbius polynomial satisfies $\mathcal M(M,-1)=0$?

## Source or original work

    John Johnson and Max Wakefield, A non-associative incidence near-ring with a generalized Möbius function, arXiv preprint version one, 14 April 2022, section six, page twenty, Question 6.19.

## Definitions and assumptions

    Write $E(M)$ for the ground set and $L(M)$ for the lattice of flats ordered by inclusion. Connectedness means that every pair of distinct elements of $E(M)$ lies in a common circuit. A matroid is modular if every pair of flats $F,G$ satisfies $r(F)+r(G)=r(F\cup G)+r(F\cap G)$.
    
    For each weakly increasing triple $x\le y\le z$ in $L(M)$, Definition 5.1 determines the integer-valued function $J$ by
    
    $$\sum_{x\le a\le y\le b\le z} J(a,y,b)=\delta_3(x,y,z),\qquad \delta_3(x,y,z)=\begin{cases}1 & x=y=z,\\0 & \text{otherwise.}\end{cases}$$
    
    In Definition 6.2, write $r(M)=r(E(M))$. The J-Möbius polynomial is
    
    $$\mathcal M(M,t)=\sum_{\substack{x,y,z\in L(M)\\x\le y\le z}} J(x,y,z)\,t^{3r(M)-r(x)-r(y)-r(z)}.$$

## Source attribution

Authors: John Johnson, Max Wakefield

Location: First preprint, section six, page twenty, Question 6.19, following the rank-four example.

John Johnson and Max Wakefield posed Question 6.19. Their Theorem 6.16 proves vanishing at minus one for modular matroids, and their Remark 6.18 gives a connected nonmodular rank-four example with that root. The fixed Trureturing theorem proves nonvanishing at minus one for every finite rank-three connected nonmodular matroid and every integer-valued function satisfying the rectangle-sum identity of Definition 5.1. This answers Question 6.19 negatively.

Previous manuscript commit: `fe471a3a613b1d51aae8f2f021c7279a8f792d3c`

## 中文题名

Johnson–Wakefield 问题 6.19：秩三连通非模拟阵的 J-默比乌斯多项式零值

## 中文题面

是否存在一个秩为三的有限、连通且非模的拟阵 $M$，使得其 J-默比乌斯多项式满足 $\mathcal M(M,-1)=0$？

## 中文假设

记 $E(M)$ 为底集，$L(M)$ 为按包含关系排序的平坦格。连通是指 $E(M)$ 中任意两个不同元素同属某个回路。模性是指任意两个平坦集 $F,G$ 都满足 $r(F)+r(G)=r(F\cup G)+r(F\cap G)$。

对 $L(M)$ 中每个弱递增三元组 $x\le y\le z$，定义 5.1 通过下式确定整数值函数 $J$。

$$\sum_{x\le a\le y\le b\le z} J(a,y,b)=\delta_3(x,y,z),\qquad \delta_3(x,y,z)=\begin{cases}1 & x=y=z,\\0 & \text{其他情形。}\end{cases}$$

在定义 6.2 中，记 $r(M)=r(E(M))$。J-默比乌斯多项式为

$$\mathcal M(M,t)=\sum_{\substack{x,y,z\in L(M)\\x\le y\le z}} J(x,y,z)\,t^{3r(M)-r(x)-r(y)-r(z)}.$$

## 中文来源说明

John Johnson 与 Max Wakefield，《A non-associative incidence near-ring with a generalized Möbius function》，arXiv:2204.07158v1（2022 年 4 月 14 日）。arXiv:2204.07158v1 第 6 节，第 20 页，问题 6.19。

## Mathematical value

The paper gives a connected nonmodular matroid of rank four whose J-Möbius polynomial vanishes at minus one. The question asks whether the same root is possible for a connected nonmodular matroid of rank three.

## 中文价值说明

原文给出一个 J-默比乌斯多项式在负一处为零的秩四连通非模拟阵。此题追问秩三的连通非模拟阵能否有同样的根。
