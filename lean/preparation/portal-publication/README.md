# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lindblad embeddability of the noisy qutrit Werner–Holevo channel

## Original statement

    For each real $x\in[0,2/3]$, consider the complex-linear channel on $M_3(\mathbb C)$ given by
    
    $$
    \Lambda_x(X)=(1-x)X-\frac{x}{2}X^{\mathsf T}+\frac{x}{2}\operatorname{tr}(X)I_3.
    $$
    
    For which values of $x$ does there exist a time-independent Gorini–Kossakowski–Sudarshan–Lindblad (GKSL) generator $G$ on this space with $\exp(G)=\Lambda_x$? Is $x=0$ the only such value?

## Source or original work

    Shayan Roofeh and Vahid Karimipour, The noisy Werner-Holevo channel and its properties, Phys. Rev. A 109, 052620 (2024), DOI 10.1103/PhysRevA.109.052620, arXiv:2310.15353v7. arXiv:2310.15353v7, §3.1 “Spectral properties of the channel”, p. 4, final paragraph after Eq. (21). The channel is defined in §1, p. 2, Eq. (5).
    
    > The question remains whether, within the range of $0\leq x\leq \frac{2}{3}$, the channel can be described as the exponential of Lindbladian dynamics. We will explore this question in our future work.

## Definitions and assumptions

    Here $X^{\mathsf T}$ is the ordinary transpose, $\operatorname{tr}$ is the ordinary matrix trace, $I_3$ is the identity matrix, and $V^\dagger$ is the conjugate transpose of $V$. A GKSL generator is a complex-linear endomorphism $G$ of $M_3(\mathbb C)$ for which there exist $m\in\mathbb N$, a Hermitian $H\in M_3(\mathbb C)$, and $V_1,\ldots,V_m\in M_3(\mathbb C)$ such that, for every $X\in M_3(\mathbb C)$,
    
    $$
    G(X)=-i(HX-XH)+\sum_{k=1}^{m}
    \left(V_kXV_k^\dagger-\frac12\left(V_k^\dagger V_kX+XV_k^\dagger V_k\right)\right).
    $$
    
    The family may be empty. The exponential is the ordinary exponential of the $9\times9$ matrix representing $G$ in the matrix-unit basis, transported back to an endomorphism. The embedding is an equality of maps on all of $M_3(\mathbb C)$.
