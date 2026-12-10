# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Klausen’s question on zero in the spectrum of rank-one lattice Lindbladians

## Original statement

    Let $H$ be a bounded self-adjoint Hamiltonian on $\ell^2(\mathbb Z)$, let $g>0$, and let $(L_k)_{k\in\mathbb Z}$ be a family of rank-one jump operators on that space. Assume finite range and translation invariance, in the matrix sense specified below. Consider the Lindblad generator on the complex Hilbert–Schmidt operators $\mathrm{HS}(\ell^2(\mathbb Z))$, given by
    $$\mathcal L(\rho)=-i(H\rho-\rho H)+g\sum_{k\in\mathbb Z}\left(L_k\rho L_k^*-\tfrac12 L_k^*L_k\rho-\tfrac12\rho L_k^*L_k\right).$$
    Prove that this generator has a bounded complex-linear realization on $E=\ell^2(\mathbb Z\times\mathbb Z;\mathbb C)$ under matrix vectorization and that $0\in\sigma_{\mathbb C}(\mathcal L)$ there. The spectral membership supplies the additional hypothesis in Klausen’s Theorem 4.3.

## Source or original work

    Frederik Ravn Klausen, Spectra of generators of Markovian evolution in the thermodynamic limit: From non-Hermitian to full evolution via tridiagonal Laurent matrices, arXiv:2206.09879v3 (29 September 2025), DOI 10.48550/arXiv.2206.09879. arXiv:2206.09879v3, §6.2, printed and PDF p. 14, fourth bullet: “Prove that if L is (Finite Range), (TransInv), and (Rank 1) then 0 ∈ σ(L), thereby strengthening Theorem 4.3.”

## Definitions and assumptions

    There is a common radius $r\in\mathbb N$ for all matrix entries. Writing $h(x,y)=\langle\delta_x,H\delta_y\rangle$ and $\ell(k,x,y)=\langle\delta_x,L_k\delta_y\rangle$ for $k,x,y\in\mathbb Z$, assume $h(x,y)=\overline{h(y,x)}$, $g>0$, and
    $$|x-y|>r\ \Rightarrow\ h(x,y)=0,\qquad \max(|x-k|,|y-k|)>r\ \Rightarrow\ \ell(k,x,y)=0.$$
    For all indices assume $h(x+1,y+1)=h(x,y)$ and $\ell(k+1,x+1,y+1)=\ell(k,x,y)$. For each $k$ the matrix $\ell(k,\cdot,\cdot)$ is nonzero and all its $2\times2$ minors vanish, equivalently the localized operator $L_k$ has rank one. The printed (Finite Range) display in §1.2 uses the jump index in the Hamiltonian clause too. Following the registered kernel reading and the paper’s Laurent representation, the Hamiltonian range condition is bandedness. The factor $g$ multiplies the entire dissipator, as in Eq. (10). In matrix coordinates the products in the displayed formula are the corresponding entrywise sums over integer indices. Finite range makes each output entry a finite sum. The Hilbert–Schmidt norm identifies this space with the square-summable matrix kernels.
