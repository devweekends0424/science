# S⁶ → Dickson Half-Spin：研究横断照会（2026-12-11 ）

conversation-derived research record / not an independently accepted proof certificate.

## 保存範囲と原典

2026-12-11 の一回限りの研究横断照会について、依頼・固定問題・候補3件・具体式・検証範囲・未解決点を保存する。チャットの数学的内容の整理であり、全会話の逐語エクスポートや 原本保管先 の原データの複製ではない。過去の記録・既存ファイル・Goal は変更しない。Hodge-S2 と S6 research と Half-Spin の証明状態を混同しない。

保存時に確認した既存 Half-Spin 記録：
- [README](../README.md)
- [2026-12-11 gamma bridge and degree filters](2026-12-11-gamma-bridge-and-degree-filters.md)
- [2026-12-11 section construction and Lean audit](2026-12-11-section-construction-and-lean-audit.md) — 取得時 [内部の識別子は省略]
- 既存 SHA256SUMS（参照ファイルは未収録） — 既存ファイルの目録を保持する。今回の追加記録のハッシュは別途記録する。
- [S6 reductions](../../S6-REDUCTIONS-100.md) — 取得時 blob SHA [内部の識別子は省略]。冒頭の状態・適用条件を読み戻した。全件再監査はしていない。

照会時に原文を取得した公開資料（証明の独立再検収とは異なる）：
- [非公開の参照先は省略] — [内部の識別子は省略]
- [非公開の参照先は省略] — [内部の識別子は省略]
- [非公開の参照先は省略] — [内部の識別子は省略]
- research run COMPUTE SAFETY PROTOCOL（プロジェクト情報源、theory gate / quotient-first / 重複計算禁止）。
- science 側の research/s6/s6-research-note-v0.1.md への照会は404。math 側に同名の既存記録があるが、今回その全文を独立監査したわけではない。

## 1. 照会依頼（ユーザー提示の数学的内容）

固定 Dickson K3 曲面 S₀ から新しい半スピンペアへの代数的対応 Γ を構成する別レーンへの情報提供。過去の失敗した構成でも、その写像・恒等式・サイクル自体が正しい場合は再利用する。

固定補助模型：

$$H^2=X^3+X+1+(X+2)(V^7+V^{-7}).$$

固定断面 (X,H)=(-2,3i) を利用して二次模型へ変換した。傾き M=(H-3i)/(X+2)、P(M)=M⁴+12M²+24iM−16。

最小構成問題：

$$P(M)-4(V^7+V^{-7})=Q^2 A(a)B(b),\qquad dV\wedge dM\ne0.$$

求めるのは曲線積上の具体的な有理関数の恒等式と微分の非退化性の同時成立。

照会対象：
- Dickson 多項式の分岐、対称性、積型恒等式
- 曲線積・補助曲面・Jacobian への具体写像
- Γ 候補の方程式、奇結合、ファイバー積
- W 検出で失敗しても別のコホモロジー成分に作用し得るサイクル
- 次数不一致などで撤回された構成のうち、構成式自体は正しいもの
- 曲線積支配を経由せず直接半スピン混合成分に到達する経路

最大3候補。既証・条件付き・未証・撤回済みを区別し、S⁶で失敗した理由と今回への転用可能性を分離する。既存排除証明、N1–N9 の再計算、新規の大規模計算、Lean 再実行、ファイル変更は照会段階では不要。候補がなければ確認範囲を明記して未発見と回答する。一回限りの照会で、S⁶ 本来の Goal は変更しない。

補足（既存 section-construction record との照合）: Z=X+2 とすると
$$Z^2-(M^2+6)Z+V^7+V^{-7}+13-6iM=0.$$
その判別式が上記 D=P(M)−4(V⁷+V⁻⁷) である。D の分離と非退化を満たす写像が未構成である。

## 2. 候補1：二面体被覆の反対称対応

優先度：最優先（当時の提案。成功を保証しない）。

F(X,u)=X³+X+1+(X+2)u,
Y: H²=F(X,V⁷+V⁻⁷).

回転 r: V↦ζ₇V、反転 s: V↦V⁻¹、超楕円反転 h: H↦−H（他の座標は固定）。
p:Y⇢S₀, t=V+V⁻¹ は s による商。
sh による商の函数体模型：

$$S^{tw}: J^2=(t^2-4)F(X,D_7(t)),\quad q:Y\dashrightarrow S^{tw},\quad J=(V-V^{-1})H.$$

q の定義式は直接代入で成立。p,q は一般に次数2。滑らかな射影モデルを取り、必要に応じグラフ・共通解消を用いる。

候補の代数的対応（コホモロジー作用の記法）：

$$\Gamma_{alt}=q_*(r^*-(r^{-1})^*)p^*.$$

ω=dt∧dX/H とすると

$$p^*\omega=(1-V^{-2})\frac{dV\wedge dX}{H},$$

$$(r^*-(r^{-1})^*)p^*\omega=(\zeta_7-\zeta_7^{-1})(1+V^{-2})\frac{dV\wedge dX}{H},$$

$$q^*\left(t\frac{dt\wedge dX}{J}\right)=(1+V^{-2})\frac{dV\wedge dX}{H}.$$

従って次数2のトレース（解消・正則形式の対応を含む）を用いると、

$$\Gamma_{alt}(\omega)=2(\zeta_7-\zeta_7^{-1})t\frac{dt\wedge dX}{J}\ne0.$$

状態：
- 商模型と有理写像の恒等式：代数的導出。
- 非零の正則2形式への作用：直接導出、滑らかな射影モデル・グラフ対応を用いる。Lean未実行。
- 半スピンペアへの代数的橋：OPEN。
- 元の W の行列式類を生成する帰還対応は得られていない。
- 同じ超越 Hodge 成分の別曲面への移送である可能性があり、新しいモチーフの出現や必要な混合 equalizer への対応を保証しない。

帰属：二面体被覆・反対称成分という過去 S⁶ 会話の構成を利用。今回の照会回答で具体的な q と正則2形式への作用を追加導出した。過去の Mac 原証明書は取得できておらず、具体的な既存ファイルの所在・過去の失敗理由は報告の範囲を超えて断定しない。

## 3. 候補2：種数3 Dickson曲線の巡回被覆

優先度：高（構成素材）。

$$C_\lambda:w^2=D_7(t)+\lambda,\qquad
\widehat C_\lambda: Z^2=u^{28}+\lambda u^{14}+1.$$

有理写像：

$$t=u^2+u^{-2},\qquad w=Z/u^7.$$

Dickson 恒等式 D₇(z+z⁻¹)=z⁷+z⁻⁷ により直接確認できる。一般の λ で曲線は滑らかなモデルを取る。

固定模型への転用：q(X)=(X³+X+1)/(X+2)（候補1の写像 q とは別記号）。
X=a²−2 とし、

$$Z^2=u^{28}+q(a^2-2)u^{14}+1.$$

この補助曲面から

$$V=u^2,\quad X=a^2-2,\quad H=aZ/u^7$$

により支配的な有理写像 Y'⇢Y を得る。代入すると

$$H^2=a^2(u^{14}+u^{-14}+q(X))=(X+2)(V^7+V^{-7})+X^3+X+1.$$

一般点で dV∧dX=4au du∧da≠0。傾き M=(H−3i)/(X+2) に変更しても X は V,M 上代数的（上記二次式）なので dV∧dM≠0。

状態：
- 恒等式、支配性、微分非退化性：直接代数的導出。
- 補助曲面は曲線積ではなく変動する曲線束。
- 要求された D=Q²A(a)B(b) の分離：OPEN。
- 曲線積からの支配・必要な Jacobian 因子・半スピン混合 equalizer への写像：OPEN。

帰属：過去 S⁶ の Dickson 曲線被覆、Jacobian の実乗法と単純性／Hom 消滅研究に由来する構成素材。今回の X=a²−2, V=u², H=aZ/u⁷ の転用は照会回答での追加導出。元の Mac 証明書は未取得。過去の Hom 消滅が適用された経路の排除と写像そのものの成立を分ける。既存の非等自明曲線束に関する排除を迂回したとは主張しない。

## 4. 候補3：中間外積の位数7作用

優先度：補助的（対応が得られた後の検出器）。

原文： [非公開の参照先は省略]
取得した blob SHA：[内部の識別子は省略]。

仮定：E=ℚ(c), c³+c²−2c−1=0、dim_E T=6、E の作用の代数性・自己随伴性、Hodge群 Res SO(h)、E 値対称形式 h の行列式の平方類7。原文の M=∧³_E T(3) は E 上20、ℚ上60次元。

体積要素 Ω と誘導形式 h₃ から
$$h_3(J\alpha,\beta)=7(\alpha\wedge\beta)/\Omega,$$
$$J^2=-7I,\quad J^\dagger=-J.$$

d=2+c−c² とすると
$$d^2(4-c^2)=7,\quad d^{-1}=(6+c-2c^2)/7.$$
$$R=(cI+d^{-1}J)/2,\quad R^2-cR+I=0,\quad R^7=I,\quad R^\dagger R=I,\quad J=d(2R-cI).$$

End_Hdg(M)=E⊕EJ（仮定下）。射影済み代数的対応が A=a+bJ、b≠0 として作用すれば、転置との差と E の代数的作用により J の代数性へ還元できる。J は行列式テンソルと対応する。20次元中間外積は4次元半スピン表現と同一ではない。

既存原文の補助的条件付き Frobenius 検出器：
- U=125⁻¹φ₅³∈SO(h)、E 線形特性多項式 G(Z)=Z⁶−(3/5)Z⁵−(1/5)Z⁴+Z³−(1/5)Z²−(3/5)Z+1。
- τ=Tr(J∧³_E U), τ²=7G(1)G(−1)=441/25。
- U₃=∧³_E U, L_j=Tr_{ℚ₂}(c^j A(U₃−U₃⁻¹))=2τ Tr_{E/ℚ}(c^jb), j=0,1,2（原文の比較条件下）。
- trace matrix [[3,−1,5],[−1,5,−4],[5,−4,13]], determinant 49。三テスト同時消滅 iff b=0。
- orientation sign, same-model comparison, Tate normalization, characteristic-zero lifting are separate obligations.

状態：条件付き表現論的検出器。代数的 J、半スピン接続、実際の幾何学的交点は未証明。有限体のサイクルを無条件に標数0へ持ち上げない。原文に既存の条件付き結果として帰属し、今回の独立新定理とはしない。

## 5. 判定と終了

| 候補 | 確定した素材 | 未決事項 |
|---|---|---|
| 二面体被覆の反対称対応 | 商写像、正則2形式上の非零作用 | 半スピンペアへの接続、W の生成 |
| 種数3巡回被覆 | 支配写像、微分非退化 | 曲線積支配、平方類の分離、混合 equalizer |
| 中間外積の位数7作用 | 条件付き表現論・検出器 | 作用の代数性、具体的な代数的橋 |

EXACT_SEPARATION_IDENTITY: NOT_FOUND within checked scope
ALTERNATIVE_ALGEBRAIC_BRIDGE: DERIVED (between S₀ and twisted quotient, not to half-spin)
HALF_SPIN_BINDING: OPEN
S6 research: OPEN
COMPUTE_STATUS: COMPUTE_DEFERRED
LEAN_RUN: NONE
N1–N9_REPLAY: NONE
S6_GOAL_CHANGE: NONE
QUERY_STATUS: COMPLETED (one consultation; no automated inter-thread message sent)

注意：原照会時点では 原本保管先 の全証明書、S-rank registry、supersession/retraction の完全な監査は未達。今回の GitHub 保存もその全データ取得を意味しない。原照会と研究状態を保存するのみ。研究ファイルの移行、公開、既存 SHA256SUMS や既存状態の上書きはしない。
