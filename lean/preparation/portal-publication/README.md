# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Generalized Bures–Wasserstein data processing for qubits (Rajaei)

## Original statement

    Let $P,Q,R\in M_2(\mathbb C)$ be density matrices, with $R$ positive definite. Let $\Phi\colon M_2(\mathbb C)\to M_2(\mathbb C)$ be a completely positive trace-preserving linear map such that $\Phi(R)$ is positive definite. Does the following data processing inequality for the squared generalized Bures–Wasserstein distance hold for every such $P,Q,R,\Phi$?
    $$
    B_{\Phi(R)}\bigl(\Phi(P),\Phi(Q)\bigr)\le B_R(P,Q)
    $$

## Source or original work

    Reza Rajaei, Generalized Fidelity and the Data Processing Inequality, arXiv:2609.09753v1 (9 September 2026). PDF p. 1, abstract, “In dimension two, although we do not settle the DPI in full generality,” and Introduction for the definitions. The qubit channel inequality is written explicitly in Corollaries 5 and 6, pp. 8–9.

## Definitions and assumptions

    A density matrix is positive semidefinite with trace one. The states $P$ and $Q$ may be singular. The powers $1/2$ denote the positive semidefinite matrix square roots. Define
    $$
    F_R(P,Q)=\operatorname{Tr}\left(
      \bigl(R^{1/2}PR^{1/2}\bigr)^{1/2} R^{-1}
      \bigl(R^{1/2}QR^{1/2}\bigr)^{1/2}
    \right),
    $$
    $$
    B_R(P,Q)=\operatorname{Re}\operatorname{Tr}(P+Q)-2\operatorname{Re}F_R(P,Q).
    $$
    At the output, use the same definitions with reference $\Phi(R)$.
