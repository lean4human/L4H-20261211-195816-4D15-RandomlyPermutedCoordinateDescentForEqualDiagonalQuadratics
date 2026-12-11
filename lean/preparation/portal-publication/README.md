# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Conjectured rate of randomly permuted coordinate descent for equal-diagonal quadratics

## Original statement

    Is there a universal constant $C>0$ such that, for every instance above and every $0<\varepsilon<1$, some integer $k\ge 0$ satisfies both
    $$
    \bigl\lVert\mathbb E[x^k]-x^\ast\bigr\rVert_2
    \le \varepsilon\,\lVert x^0-x^\ast\rVert_2,
    \qquad
    n^2 k\le C n^2\kappa_{\rm CD}\bigl(1+\log(1/\varepsilon)\bigr)?
    $$
    The paper counts each epoch using the dense residual update, whose arithmetic cost is of order $n^2$. The bound expresses the conjectured worst-case work of $O(n^2\kappa_{\rm CD}\log(1/\varepsilon))$. The additive one makes the estimate uniform as $\varepsilon$ approaches one.

## Source or original work

    Ruoyu Sun, Zhi-Quan Luo, and Yinyu Ye, On the Efficiency of Random Permutation for ADMM and Coordinate Descent, third arXiv version, 2019. Section Three, subsection Two, Table One and footnotes Six and Seven, on PDF page eighteen. See also the remark after Equation Fifty-four in Section Four, subsection Three, on PDF page twenty-four.

## Definitions and assumptions

    Let $n\ge 1$, let $A\in\mathbb R^{n\times n}$ be nonsingular, and suppose the Hessian $H=A^\top A$ has $H_{ii}=1$ for every $i$. For arbitrary $b,x^0\in\mathbb R^n$, consider $f(x)=\tfrac12\lVert Ax-b\rVert_2^2$ and its unique minimizer $x^\ast=A^{-1}b$. Set $\kappa_{\rm CD}=\lambda_{\mathrm{avg}}(H)/\lambda_{\min}(H)=1/\lambda_{\min}(H)$, where $\lambda_{\mathrm{avg}}(H)$ and $\lambda_{\min}(H)$ are the average and smallest eigenvalues.
    
    In each epoch, draw a fresh uniform permutation of the $n$ coordinates, independently of earlier epochs. In that order, exactly minimize $f$ in each coordinate with the others held fixed. With $e=x-x^\ast$ and $u_i$ the $i$th standard basis vector, the update in coordinate $i$ is $e\leftarrow e-(He)_i u_i$. Write $x^k$ for the random iterate after $k$ epochs and take expectation over all the permutations drawn through that epoch.
