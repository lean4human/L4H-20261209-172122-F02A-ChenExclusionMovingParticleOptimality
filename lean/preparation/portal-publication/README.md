# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Chen’s finite-graph optimality conjecture for the exclusion-process moving particle lemma

## Original statement

    Let $V$ be a finite vertex set and $c\colon V\times V\to\mathbb{R}$ a symmetric nonnegative conductance function. A configuration is $\zeta\in\{0,1\}^{V}$. Write $\zeta^{uw}$ for the configuration obtained by exchanging the occupations at $u$ and $w$, and put $\nabla_{uw}f(\zeta)=f(\zeta^{uw})-f(\zeta)$. Let $\nu_\alpha$ be the product Bernoulli law with occupation probability $\alpha$ at each vertex and write $\nu_\alpha[g]$ for the expectation of $g$ under this law. Define
    $$
    \mathcal{E}^{\mathrm{el}}_c(h)=\frac{1}{2}\sum_{u,w\in V}c(u,w)(h(u)-h(w))^2,
    $$
    
    $$
    C_c(x,y)=\inf\{\mathcal{E}^{\mathrm{el}}_c(h)\mid h\colon V\to\mathbb{R},\ h(x)=1,\ h(y)=0\},
    $$
    and
    $$
    \mathcal{E}^{\mathrm{EX}}_{c,\alpha}(f)=\frac{1}{4}\sum_{u,w\in V}c(u,w)\,\nu_\alpha[(\nabla_{uw}f)^2].
    $$
    Both sums run over ordered pairs.
    
    For every pair of distinct vertices $x,y$ and every $0<\alpha<1$, prove that any $k\in\mathbb{R}$ satisfying
    $$
    \frac{1}{2}\nu_\alpha[(\nabla_{xy}f)^2]\le k\,\mathcal{E}^{\mathrm{EX}}_{c,\alpha}(f)
    \qquad\text{for every } f\colon\{0,1\}^{V}\to\mathbb{R}
    $$
    must satisfy $1\le k\,C_c(x,y)$. When $C_c(x,y)>0$, this gives $k\ge R_{\mathrm{eff}}(x,y)=1/C_c(x,y)$, the sharpness direction of Chen’s conjecture.

## Source or original work

    Joe P. Chen posed the finite-graph optimality conjecture in §1 of arXiv:1606.01577v4, immediately after (1.9). Theorem 1 supplies the matching upper bound in the connected setting of the paper.

## Definitions and assumptions

    The vertex set is finite, $c(u,w)=c(w,u)\ge 0$, $x\ne y$, and $0<\alpha<1$. Zero conductance is allowed and the inequality must hold for every real-valued observable on $\{0,1\}^{V}$ under the same product law $\nu_\alpha$.
