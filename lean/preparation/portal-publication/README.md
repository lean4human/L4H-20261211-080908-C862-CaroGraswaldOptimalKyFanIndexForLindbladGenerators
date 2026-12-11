# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Caro and Graswald’s optimal Ky Fan index for a Lindblad generator

## Original statement

    For every positive integer $d$ and every matrix $L\in\mathbb{C}^{d\times d}$, consider the purely dissipative Lindblad generator with a single Lindblad operator $L$, given by
    $$
    \mathcal{D}_{L}(X)=LXL^\dagger-\tfrac12\bigl(L^\dagger LX+XL^\dagger L\bigr).
    $$
    The matrix of $\mathcal{D}_{L}+\mathcal{D}_{L}^{*}$ in column vectorization is
    $$
    B(L)=\overline{L}\otimes L+\overline{L^\dagger}\otimes L^\dagger
    -I_d\otimes (L^\dagger L)-\overline{L^\dagger L}\otimes I_d.
    $$
    Determine the largest index $k_\ast(d)\in\{0,\ldots,d^2\}$ for which
    $$
    \|B(L)\|_{(k_\ast(d))}\le 2d\|L\|_F^2
    \qquad\text{for every }L\in\mathbb{C}^{d\times d}.
    $$
    Give an exact formula or an exact algorithm for $k_\ast(d)$ with proof of the bound at the returned index and failure of the universal bound at every larger allowed index.

## Source or original work

    Matthias C. Caro and Benedikt R. Graswald, Necessary Criteria for Markovian Divisibility of Linear Maps. Remark Four dot Eighteen, page eighteen of the third arXiv version.

## Definitions and assumptions

    Here $L^\dagger$ is the conjugate transpose, the overline means entrywise complex conjugation, $I_d$ is the identity matrix, and $\otimes$ is the Kronecker product. The adjoint of $\mathcal{D}_{L}$ is taken for the Hilbert–Schmidt inner product. Define
    $$
    \|A\|_{(k)}=\sum_{i=1}^{k}s_i^\downarrow(A),
    \qquad
    \|L\|_F^2=\sum_{i,j=1}^{d}|L_{ij}|^2.
    $$
    The singular values are ordered nonincreasingly and counted with multiplicity. The prefix of length zero has sum zero.
