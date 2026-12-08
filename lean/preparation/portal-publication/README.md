# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Power-sum monotonicity for star targets (Eagles et al., Conjecture 79)

## Original statement

    For every finite undirected graph $G$ and every integer $L\ge 2$, let $H=S_L=K_{1,L-1}$ be the loopless star on $L$ vertices. Prove that $\omega(X_G^H)$ is $p$-monotone. In other words, for each fixed pair $(G,L)$, the coefficients of $\omega(X_G^H)$ in the rational power-sum basis $p_\lambda$ are either all nonnegative or all nonpositive.

## Source or original work

    Nancy Mae Eagles, Angèle M. Foley, Alice Huang, Elene Karangozishvili, Annan Yu, H-Chromatic Symmetric Functions, Electronic Journal of Combinatorics 29(1), #P1.28 (2022), DOI 10.37236/10011. Journal §9.4, Conjecture 79, p. 38. arXiv:2011.06063v2, §9.4, Conjecture 9.6, p. 36. Definition 1.1, §2, and Lemma 3.1 give the coloring sum, graph conventions, and monomial coefficients.

## Definitions and assumptions

    Use the $H$-chromatic symmetric function of Definition 1.1: sum the monomial $\prod_{v\in V(G)}x_{\phi(f(v))}$ over every graph homomorphism $f:G\to H$ and every bijective labeling $\phi:V(H)\to[L]$. Extend this polynomial in $L$ variables by retaining its ordinary monomial-symmetric coefficients and setting coefficients for partitions of length greater than $L$ to zero. For $N=|V(G)|$ and a partition $\lambda\vdash N$, the standard involution satisfies $\omega(p_\lambda)=(-1)^{N-\ell(\lambda)}p_\lambda$. The sign may depend on $G,L$ but must be common to all partitions, and zero is permitted. The Lean target uses all finite simple graphs, including disconnected, edgeless and empty graphs, with $l=L-1\ge1$. In the paper’s wider coloring convention, a loop in $G$ precludes a homomorphism to a loopless star and gives zero, while parallel edges repeat an adjacency condition and can be suppressed. Thus the same conclusion covers the wider finite-graph convention.
