# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cork and Disney-Hogg’s Remark 13 conjecture on positivity of the Jackiw–Nohl–Rebbi triple sum

## Original statement

    For every configuration in the assumptions, define
    
    $$
    \rho(0)=\sum_{\ell=0}^{N}\frac{\lambda_\ell^2}{\lVert y_\ell\rVert^2},
    \qquad
    S=\frac{1}{\rho(0)}
      \sum_{i,j,k=0}^{N}
      \frac{\lambda_i^2\lambda_j^2\lambda_k^2
        \langle y_j-y_i,\,y_j-y_k\rangle}
        {(\lVert y_i\rVert^2+\mu^2)(\lVert y_j\rVert^2+\mu^2)
         \lVert y_j\rVert^2\lVert y_k\rVert^2}.
    $$
    
    The triple sum ranges over all ordered triples, including repeated indices. Prove that $S>0$.

## Source or original work

    Josh Cork and Linden Disney-Hogg, Locations of JNR skyrmions, arXiv:2505.00075v2 (2025). Appendix A, Remark 13, equation (18), printed p. 19 (PDF p. 20).

## Definitions and assumptions

    Let $N\ge 1$ be an integer and let $a_0,\ldots,a_N\in\mathbb{R}^3$ be pairwise distinct Jackiw–Nohl–Rebbi poles. Take weights $\lambda_i>0$ for all $i=0,\ldots,N$, a parameter $\mu>0$, and any $x_*\in\mathbb{R}^3\setminus\{a_0,\ldots,a_N\}$. Write $y_i=a_i-x_*$. The norm and inner product are Euclidean.
