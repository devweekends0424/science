# 固定 Dickson 曲面 Frobenius 3巡回検証（2026-12-07）

## 0. 提示モデルと固定 $S_0$ 正本の同一性
- 公開記録（`[internal reference omitted]`）および固定 $S_0$ 正本との同一性は未照合のため、本報告では **「提示モデル」** として扱う。

## 1. 提示モデルで確定
- **N9 整数文字和（引き継ぎ）**: $S_9 = -12,250,000$、アフィン点数 $q^2 + S_9 = 3,814,685,015,625$（`[internal reference omitted]`）。
- **Lean 集計式（引き継ぎ）**: `AntigravityN9CharSum20261207.agy20261207_n9_char_sum_bridge`、および 2本の射影直線点数 `AntigravityS2Bridge20261207.agy20261207_two_proj_lines_union_card`（$2q+1$）。
- **項目4 独立線形代数補題（Lean 4 + Mathlib）**:
  - 定理: `AntigravityS2Frob3Cycle20261207.agy20261207_poly_comp_X_pow_three_of_invariant`
  - 内容: $\zeta^3 = 1, \zeta \neq 1$ なる体 $K$ 上の多項式 $P(X)$ が $P(\zeta X) = P(X)$ を満たせば、$P(X) = g(X^3)$ となる $g \in K[X]$ が存在する（Frobenius が実三次体の3成分を巡回し特性多項式が $\zeta_3$-不変になる場合の $P(X) = g(X^3)$ 帰結）。
  - ビルド終了コード: `0`（`set -o pipefail`）
  - `#print axioms`: `[propext, Classical.choice, Quot.sound]`（`sorryAx` なし）。

## 2. 条件付き
- **4因子空間 $\langle F, O, C, P \rangle$ と 18次元側**: 標準交叉行列 $\det = -7 \neq 0$ により 4次元部分空間が張られ、直交補空間として 18次元側 $V_{18}$ が分離される（ただし定数切断 $P$ の $\mathbb{F}_5$ 還元・交点位置の陽な確認と Picard 数 4 の確定は未了）。
- **実乗法対応の標数5への移行・4因子保存・実三次体関係式**: 二面体被覆の式が一致しても、標数5への降下・特殊化、4因子空間の保存、および $V_{18}$ 上での実三次体関係式の成立は、特殊ファイバー上の対応の閉包・正則性の確認に依存する。

## 3. 未解決（停止点）
- **幾何接続の停止点**: 提示モデル上の二面体被覆対応を標数5の滑らかな射影モデルへ実際に降下させ、Frobenius が実三次体の3成分を巡回すること（すなわち $V_{18}$ 上の特性多項式が $X \mapsto \zeta_3 X$ 不変になること）を幾何的に証明する写像・等式が未接続。
