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

    Frederik Ravn Klausen, Spectra of generators of Markovian evolution in the thermodynamic limit: From non-Hermitian to full evolution via tridiagonal Laurent matrices, arXiv:2206.09879v3 (29 September 2025), DOI 10.48550/arXiv.2206.09879. Section Six, subsection Two, Further questions, page fourteen, fourth bullet. The question asks for spectral membership of zero under finite range, translation invariance and rank one.

## Definitions and assumptions

    There is a common radius $r\in\mathbb N$ for all matrix entries. Writing $h(x,y)=\langle\delta_x,H\delta_y\rangle$ and $\ell(k,x,y)=\langle\delta_x,L_k\delta_y\rangle$ for $k,x,y\in\mathbb Z$, assume $h(x,y)=\overline{h(y,x)}$, $g>0$, and
    $$|x-y|>r\ \Rightarrow\ h(x,y)=0,\qquad \max(|x-k|,|y-k|)>r\ \Rightarrow\ \ell(k,x,y)=0.$$
    For all indices assume $h(x+1,y+1)=h(x,y)$ and $\ell(k+1,x+1,y+1)=\ell(k,x,y)$. For each $k$ the matrix $\ell(k,\cdot,\cdot)$ is nonzero and all its $2\times2$ minors vanish, equivalently the localized operator $L_k$ has rank one. The printed (Finite Range) display in §1.2 uses the jump index in the Hamiltonian clause too. Following the registered kernel reading and the paper’s Laurent representation, the Hamiltonian range condition is bandedness. The factor $g$ multiplies the entire dissipator, as in Eq. (10). In matrix coordinates the products in the displayed formula are the corresponding entrywise sums over integer indices. Finite range makes each output entry a finite sum. The Hilbert–Schmidt norm identifies this space with the square-summable matrix kernels.

## Source attribution

Authors: Frederik Ravn Klausen

Location: Section Six, subsection Two, Further questions, page fourteen, fourth bullet. The question asks for spectral membership of zero under finite range, translation invariance and rank one.

Frederik Ravn Klausen posed the question in the fourth bullet under Further questions in the third arXiv version and proved boundedness in Proposition One dot One. The Trureturing project later proved the spectral conclusion in the registered banded model under finite range and translation invariance alone.

Previous manuscript commit: `333f8de0c2b8d2c5f5a4f768c7406b54f9efbdfa`

## 中文题面

设 $H$ 是 $\ell^2(\mathbb Z)$ 上的有界自伴哈密顿算子，$g>0$，$(L_k)_{k\in\mathbb Z}$ 是该空间上秩一的跳跃算子族。假设满足下述矩阵意义的有限程及平移不变条件。考虑复 Hilbert–Schmidt 算子空间 $\mathrm{HS}(\ell^2(\mathbb Z))$ 上的 Lindblad 生成元
$$\mathcal L(\rho)=-i(H\rho-\rho H)+g\sum_{k\in\mathbb Z}\left(L_k\rho L_k^*-\tfrac12 L_k^*L_k\rho-\tfrac12\rho L_k^*L_k\right).$$
证明在矩阵向量化下，该生成元在 $E=\ell^2(\mathbb Z\times\mathbb Z;\mathbb C)$ 上存在有界复线性实现，并且 $0\in\sigma_{\mathbb C}(\mathcal L)$。此结论补足 Klausen 定理 4.3 的附加谱条件。

## 中文来源说明

Frederik Ravn Klausen，《Spectra of generators of Markovian evolution in the thermodynamic limit: From non-Hermitian to full evolution via tridiagonal Laurent matrices》，arXiv:2206.09879v3（2025 年 9 月 29 日），DOI 10.48550/arXiv.2206.09879。 第六节第二小节“进一步的问题”，第十四页第四条。原题问有限程、平移不变且跳跃算子秩一时，生成元的谱是否包含零。
