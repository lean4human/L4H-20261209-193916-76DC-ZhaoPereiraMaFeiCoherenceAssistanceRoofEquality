# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhao–Pereira–Ma–Fei’s question on strict inequality between coherence roofs

## Original statement

    For a unit vector $\psi$, set $\mu(\psi)=(|\psi_i|^2)_i$ and $C_f(\psi)=f(\mu(\psi))$. Define the convex-roof coherence and the coherence of assistance by $$C_c(\rho)=\inf_{\{p_j,\psi_j\}}\sum_j p_j C_f(\psi_j),\qquad C_a(\rho)=\sup_{\{p_j,\psi_j\}}\sum_j p_j C_f(\psi_j),$$ where both extrema range over all finite pure-state decompositions of $\rho$. The paper writes these roofs using a minimum and maximum. Is it true that for every finite dimension $n$, every admissible nonzero $f$, and every mixed density matrix $\rho$, $$C_c(\rho)<C_a(\rho)?$$

## Source or original work

    Ming-Jing Zhao, Rajesh Pereira, Teng Ma and Shao-Ming Fei, Coherence of Assistance and Assisted Maximally Coherent States, arXiv:2103.08818v1 (16 March 2021). Scientific Reports 11, 5935 (2021), DOI 10.1038/s41598-021-85273-8. Printed and PDF p. 8, “Relation between the convex roof extension and the least concave majorant extension”, opening paragraph, beginning “The strict relation between the coherence of convex roof and the coherence of assistance”, and the sentence beginning “But a natural question is whether”. The class of functions is defined on p. 3, the coherence vector and convex roof in Eqs. (4)–(5), p. 5, and the coherence of assistance in Eq. (8), p. 6. Corollary 2, p. 9, treats full-rank states.

## Definitions and assumptions

    Fix a finite dimension $n$ and a reference orthonormal basis. Let $\Omega_n=\{p\in\mathbb{R}^n:p_i\ge 0,\ \sum_i p_i=1\}$. Let $f:\Omega_n\to\mathbb{R}$ be concave and invariant under coordinate permutations, vanish at each simplex vertex, and have $f(p)\ne 0$ for some $p\in\Omega_n$. Let $\rho$ be a mixed density matrix on $\mathbb{C}^n$, so $\rho\succeq 0$, $\operatorname{tr}(\rho)=1$ and $\operatorname{tr}(\rho^2)\ne 1$. Consider every finite pure-state decomposition $\rho=\sum_j p_j|\psi_j\rangle\langle\psi_j|$ with $p_j\ge 0$, $\sum_j p_j=1$ and $\sum_i|\psi_{j,i}|^2=1$ for every $j$.
