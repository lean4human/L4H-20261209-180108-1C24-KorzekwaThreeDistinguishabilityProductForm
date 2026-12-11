# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Korzekwa et al.’s product-form conjecture for three-distinguishability in dimension four

## Original statement

    Let $\mathcal A_4^3$ be the set of probability vectors that occur as the common diagonal, in a fixed orthonormal basis of $\mathbb C^4$, of three perfectly distinguishable quantum states. For $j=1,\ldots,4$, let $f^j$ be the face centre whose $j$-th coordinate is zero and whose other coordinates are $1/3$.
    
    Is there a single permutation $\sigma$ of the four face centres such that for every $p\in\mathcal A_4^3$ there exist $a,b\in[0,1]$ with
    
    $$p=ab f^{\sigma(1)}+a(1-b) f^{\sigma(2)}+(1-a)b f^{\sigma(3)}+(1-a)(1-b) f^{\sigma(4)}.$$

## Source or original work

    Korzekwa, Czachórski, Puchała and Życzkowski, “Distinguishing classically indistinguishable states and channels”, arXiv:1812.09083v3 (2019), § III.B, Eq. (30), p. 6. The paper denotes $(1,1,1,0)/3$ by $f^1$. The target indexes each face centre by the location of its zero and makes the common ordering explicit with $\sigma$.

## Definitions and assumptions

    A probability vector has real entries $p_k\ge 0$ and $\sum_{k=1}^4p_k=1$. Each state is a positive semidefinite complex $4\times 4$ density matrix $\rho_i$ of trace one, with no rank restriction. Perfect distinguishability means that the three supports are pairwise orthogonal, equivalently $\rho_i\rho_j=0$ for all $i\ne j$. The common diagonal condition is $(\rho_i)_{kk}=p_k$ for every $i,k$.

## Source attribution

Authors: Kamil Korzekwa, Stanisław Czachórski, Zbigniew Puchała, Karol Życzkowski

Location: arXiv:1812.09083v3, § III.B, p. 6, Eq. (30), in the paragraph beginning “Moreover, based on numerical evidence”. See also Fig. 2(c), p. 7, and Appendix C.3, p. 20. The edge-membership result after Eq. (35), p. 7, and Appendix C.1, pp. 18–19, give the written refutation.

Registration kind: `written-result`

Korzekwa, Czachórski, Puchała and Życzkowski proposed Eq. (30) based on numerical evidence. Their edge-membership result after Eq. (35) on page 7, also supported by Appendix C.1, directly implies the refutation of the fixed-labelling necessity claim. Trureturing’s D5.S3.Quantum.Measurements.ThreeDistinguishabilityProductRefutation.result at 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5 formalizes the refutation with one point that excludes every fixed labelling.

Previous manuscript commit: `f987b828d6e0438c6ca83f7920330bd85551e71f`

## 中文题面

固定 $\mathbb C^4$ 的一组标准正交基。令 $\mathcal A_4^3$ 为所有能作为三个可完美区分的量子态在该基下的共同对角线的概率向量。对 $j=1,\ldots,4$，令 $f^j$ 为第 $j$ 个坐标为零、其余坐标均为 $1/3$ 的面心。

是否存在一种统一的面心排列 $\sigma$，使每个 $p\in\mathcal A_4^3$ 都有相应的 $a,b\in[0,1]$ 满足

$$p=ab f^{\sigma(1)}+a(1-b) f^{\sigma(2)}+(1-a)b f^{\sigma(3)}+(1-a)(1-b) f^{\sigma(4)}.$$
