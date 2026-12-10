# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Jones–Aloy–Higgins–Müller conjecture on entropy constancy along fixed-difference correlation lines

## Original statement

    For an energy uncertainty bound $e\ge 0$, let $Q_e$ consist of the pairs $C=(C_0,C_1)\in[-1,1]^2$ satisfying
    
    $$\frac{\sqrt{1+C_0}\sqrt{1+C_1}+\sqrt{1-C_0}\sqrt{1-C_1}}{2}\ge \gamma(e),\qquad \gamma(e)=\begin{cases}\cos e & e<\pi/2,\\ 0 & e\ge\pi/2.\end{cases}$$
    
    For $C\in[-1,1]^2$ define the entropy in bits using the binary entropy, with $0\log_2 0=0$.
    
    $$H(C)=\frac{h_2((1+C_0)/2)+h_2((1+C_1)/2)}{2},\qquad h_2(p)=-p\log_2 p-(1-p)\log_2(1-p).$$
    
    For $E\ge0$ and $C\in Q_E$, consider the objective $\sum_i w_i H(C^{(i)})$ over all finite ensembles $(w_i,C^{(i)},e_i)_i$ with
    
    $$w_i\ge0,\qquad \sum_i w_i=1,\qquad e_i\ge0,\qquad C^{(i)}\in Q_{e_i},\qquad \sum_i w_i C^{(i)}=C,\qquad \sum_i w_i e_i=E.$$
    
    Show that there exists a real-valued function $H^\star$ whose value at every such $(C,E)$ is the attained minimum of this objective, and that every such function satisfies the following equality for all $0\le E\le\pi/2$ and all $C\in Q_E$.
    
    $$H^\star(C,E)=H^\star\left(\left(\frac{C_0-C_1}{2},-\frac{C_0-C_1}{2}\right),E\right).$$

## Source or original work

    Caroline L. Jones, Albert Aloy, Gerard Higgins and Markus P. Müller, “Certified randomness from quantum speed limits,” arXiv:2506.14526v3 (11 March 2026), PRX Quantum 7, 010349, DOI 10.1103/bnrq-sp5w. arXiv:2506.14526v3, Appendix E(ii), printed and PDF p. 16, right column, conjecture following Lemma 3 and Fig. 8, beginning “Indeed, we conjecture”. The paper restates it in Appendix E(v), p. 21, left column, first paragraph. The journal labels the lemma E3.

## Definitions and assumptions

    Use units with $\hbar=\Delta t=1$ and equiprobable inputs $x\in\{0,1\}$. The mean-energy constraint is exact. The number of hidden-variable branches may be any finite number, and each branch energy bound may be any nonnegative real number.
