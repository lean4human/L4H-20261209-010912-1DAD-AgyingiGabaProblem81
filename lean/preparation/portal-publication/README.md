# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Agyingi–Gaba Problem 8.1 on least-element orbits and Smyth completeness

## Original statement

    Let $(X,d)$ be any bounded $q$-hyperconvex $T_0$ quasi-metric space that fails Smyth completeness. Use the specialization order $x\le_d y$ if and only if $d(x,y)=0$, and let $\bot$ be its least element. Does there exist a nonexpansive self-map $T:X\to X$ for which the orbit $(T^n\bot)_{n\ge0}$ is not order-Cauchy and its supremum $s=\bigvee_{n\ge0}T^n\bot$ satisfies $T(s)\ne s$?

## Source or original work

    Collins Amburo Agyingi and Yaé Ulrich Gaba, Smyth completeness and nonexpansive iteration in q-hyperconvex T₀-quasi-metric spaces, arXiv:2611.32417v2 (2026). Section 8, Problem 8.1, p. 17.

## Definitions and assumptions

    The quasi-metric takes finite nonnegative real values. Boundedness is a uniform bound on all directed distances. For every family of centers $x_i$ and nonnegative radii $r_i,s_i$ satisfying $d(x_i,x_j)\le r_i+s_j$, $q$-hyperconvexity gives a point $z$ with $d(x_i,z)\le r_i$ and $d(z,x_i)\le s_i$ for every $i$. Smyth completeness means that every left $K$-Cauchy sequence converges for $d^s(x,y)=\max\{d(x,y),d(y,x)\}$, using the equivalent sequential definition in Section 2. A sequence $(x_n)$ is left $K$-Cauchy when, for every $\varepsilon>0$, there is $N$ such that $d(x_n,x_m)<\varepsilon$ whenever $m\ge n\ge N$. Nonexpansiveness means $d(Tx,Ty)\le d(x,y)$ for every ordered pair $(x,y)$. An increasing sequence $(x_n)$ is order-Cauchy when, for every $\varepsilon>0$, $d(x_m,x_n)<\varepsilon$ for all $m\ge n$ beyond a common tail index.
