# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dinov’s Equipartition Duality Conjecture: uncertainty minimization for two degrees of freedom

## Original statement

    Consider the minimum clause of Dinov's Equipartition Duality Conjecture 3.22(ii) for two degrees of freedom. Write $x=(q_1,p_1,q_2,p_2)$ and use the action–angle map $\Psi_2$ obtained by applying
    $$
    \Psi(\theta,J)=(\sqrt{2J}\sin\theta,\sqrt{2J}\cos\theta)
    $$
    to each pair, with $\theta\in\mathbb R/(2\pi\mathbb Z)$ and $J>0$. For a Cartesian density $H$, write $\widetilde H=H\circ\Psi_2$, let $S(H)=-\int H(x)\log H(x)\,dx$, and let $u_j(H)=\sqrt{\det\Sigma_{jj}(H)}$, where $\Sigma_{jj}(H)$ is the $(q_j,p_j)$ block of the covariance matrix under the law with density $H$.
    
    For every entropy threshold $s\in\mathbb R$ and every joint action density $r$ on $(0,\infty)^2$ that factors almost everywhere as $r_1(J_1)r_2(J_2)$ for probability densities $r_1,r_2$, consider any two admissible densities $F,G$ with common joint action marginal $r$ and $S(F),S(G)\ge s$. Suppose $G$ is phase-equipartitioned, so $\widetilde G=r(J_1,J_2)/(2\pi)^2$ almost everywhere. Must $u_j(G)\le u_j(F)$ hold for both $j=1,2$?

## Source or original work

    Ivo D. Dinov, Kime-Representation Formulations of Three Open Problems in the Foundations of Classical Mechanics: Uncertainty, Invariant Entropy, and Directional Degrees of Freedom, arXiv:2607.07851v1 (2026). DOI 10.48550/arXiv.2607.07851. §3.5, Conjecture 3.22(ii), p. 13.

## Definitions and assumptions

    For $H=F,G$, the function $H$ is measurable and nonnegative and has integral one with respect to Cartesian Lebesgue measure. Its four coordinates are square integrable under the law with density $H$, and the full covariance matrix is positive definite. Both $H\log H$ and $\widetilde H\log\widetilde H$ are integrable and their integrals agree, with $0\log 0=0$. The torus density uses the product of angular length measures of mass $2\pi$ and Lebesgue measures on the positive action axes. The torus law with density $\widetilde H$ pushes forward under $\Psi_2$ to the Cartesian law with density $H$.
    
    For almost every positive action pair, the angular fiber of $\widetilde H$ is integrable and its integral is $r(J_1,J_2)$. For both states, the action projection on the torus and the Cartesian radial action map $J_j=(q_j^2+p_j^2)/2$ each push the corresponding law forward to the law with density $r$.

## Source attribution

Authors: Ivo D. Dinov

Location: §3.5, Conjecture 3.22(ii), printed and PDF p. 13, specialized to two degrees of freedom and a product action marginal. Lemma 2.3 and Definition 2.4 (p. 4) give the action–angle map and phase equipartition. Theorem 3.16 (p. 10) defines the within-degree-of-freedom uncertainty.

Ivo D. Dinov posed the joint conjecture in arXiv:2607.07851v1. The TrureTuring team formalized a counterexample to its minimum clause at two degrees of freedom, with a product action marginal and both states satisfying the same entropy threshold. The counterexample violates both required comparisons and refutes the full joint conjecture.

Previous manuscript commit: `5e37697e81c158b0dbf28735f83628ef9c5cd28c`

## 中文题面

考虑 Dinov 等分对偶猜想 3.22(ii) 中两个自由度的最小性断言。记 $x=(q_1,p_1,q_2,p_2)$，分别对两个自由度应用作用量–角度映射
$$
\Psi(\theta,J)=(\sqrt{2J}\sin\theta,\sqrt{2J}\cos\theta),
\qquad \theta\in\mathbb R/(2\pi\mathbb Z),\quad J>0,
$$
得到 $\Psi_2$。对直角坐标下的密度 $H$，记 $\widetilde H=H\circ\Psi_2$，定义熵 $S(H)=-\int H(x)\log H(x)\,dx$，并令 $u_j(H)=\sqrt{\det\Sigma_{jj}(H)}$，其中 $\Sigma_{jj}(H)$ 是密度 $H$ 所定义的概率律的协方差矩阵中对应 $(q_j,p_j)$ 的块。

任取熵下界 $s\in\mathbb R$ 和 $(0,\infty)^2$ 上的作用量联合密度 $r$，其中 $r$ 几乎处处可分解为两个概率密度的乘积 $r_1(J_1)r_2(J_2)$。任取满足下列条件的密度 $F,G$，要求二者的作用量联合边缘密度均为 $r$，且 $S(F),S(G)\ge s$。设 $G$ 是相位均分的比较态，即 $\widetilde G=r(J_1,J_2)/(2\pi)^2$ 几乎处处成立。是否必有 $u_j(G)\le u_j(F)$ 对 $j=1,2$ 同时成立？
