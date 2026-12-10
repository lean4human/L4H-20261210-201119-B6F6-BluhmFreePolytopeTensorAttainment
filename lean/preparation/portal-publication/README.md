# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Finite-dimensional attainment of the tensor optimum for a free polytope

## Original statement

    Does every bounded free polytope $D_A$ admit positive integers $n,m$ and tuples $X\in D_A(n)$ and $Y\in D_A^\square(m)$ such that
    $$
    \lambda_{\max}\!\left(\sum_{i=1}^g X_i\otimes Y_i\right)
    =
    \sup_{\substack{n',m'\ge1\\ X'\in D_A(n'),\ Y'\in D_A^\square(m')}}
    \lambda_{\max}\!\left(\sum_{i=1}^g X_i'\otimes Y_i'\right)?
    $$
    The supremum runs over all positive integer pairs of matrix sizes. Here $\otimes$ is the Kronecker product and $\lambda_{\max}$ is the largest eigenvalue of a Hermitian matrix.

## Source or original work

    Andreas Bluhm, Eric Evert, Igor Klep, Victor Magron, and Ion Nechita. Inclusion constants for free spectrahedra with applications to quantum incompatibility. arXiv:2512.17706v1 (2025). DOI 10.48550/arXiv.2512.17706. §3.3.1, opening paragraph, p. 19. Equation (14) is in §3.3, p. 18. The discussion after Propositions 3.12 and 3.13 continues on p. 20.

## Definitions and assumptions

    Let $D_A$ be a bounded free polytope in $g$ variables. By simultaneous diagonalization, its defining matrices can be written as $A_i=\operatorname{diag}(a_{1i},\ldots,a_{di})$ with real coefficients. Its level at each positive integer $n$ is
    $$
    D_A(n)=\left\{X\in\operatorname{Herm}_n(\mathbb C)^g:\ I_n-\sum_{i=1}^g a_{ri}X_i\succeq0\quad(1\le r\le d)\right\}.
    $$
    Here $\operatorname{Herm}_n(\mathbb C)$ denotes the Hermitian $n\times n$ matrices and $\succeq0$ denotes positive semidefiniteness. Write $P=D_A(1)\subset\mathbb R^g$. Its classical polar is $P^\bullet=\{y\in\mathbb R^g:\langle x,y\rangle\le1\text{ for all }x\in P\}$.
    
    The dual free polytope is $D_A^\square=W^{\max}(P^\bullet)$. Equivalently, at each positive integer $m$ its level is
    $$
    D_A^\square(m)=\left\{Y\in\operatorname{Herm}_m(\mathbb C)^g:\ I_m-\sum_{i=1}^g x_iY_i\succeq0\quad\text{for every }x\in P\right\}.
    $$
