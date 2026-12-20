# Dickson K3: Lean supplement / Dickson K3：Lean補遺

These source files cover selected polynomial and local geometric lemmas. They do not formalize the Hodge conjecture for the square or sixth power of the surface.

以下のファイルは多項式と局所幾何の補題を抜粋したものです。曲面の平方・6重積に対するHodge予想の形式証明ではありません。

| Source / ソース | Scope / 検証対象 |
| --- | --- |
| [Mod5DiscriminantDickson.lean](Mod5DiscriminantDickson.lean) | Degree-seven Dickson polynomial derivative identity / 7次Dickson多項式の導関数恒等式 |
| [TracePolynomialNormalization.lean](TracePolynomialNormalization.lean) | Identities for displayed rational polynomials, not identification with geometric Frobenius / 表示した有理係数多項式の恒等式。幾何的Frobeniusとの同一視は別 |
| [WeierstrassHomogeneousIdeal.lean](WeierstrassHomogeneousIdeal.lean) | Homogeneity and an affine chart of the projective Weierstrass equation / 射影Weierstrass方程式の斉次性とアフィンチャート |

| [CandidateSurfaceRees.lean](CandidateSurfaceRees.lean) | Finite generation and one chart of a specified blow-up model / 指定したブローアップ模型の有限生成と1チャート |
| [ExceptionalConicChartCoverage.lean](ExceptionalConicChartCoverage.lean) | Pointwise coverage by standard charts of an exceptional conic / 例外二次曲線の点ごとの標準チャート被覆 |
| [ComplexSectionIdentities.lean](ComplexSectionIdentities.lean) | Polynomial identities for an explicit complex section and its infinity chart / 明示した複素切断と無限遠チャートの多項式恒等式 |
| [GaussianResidueMap.lean](GaussianResidueMap.lean) | Kernel and surjectivity of the Gaussian-integer reduction to the field with five elements / ガウス整数から5元体への還元の核と全射性 |
| [ReesCenterFiniteGeneration.lean](ReesCenterFiniteGeneration.lean) | Finite generation, grading, and local charts of a specified Rees algebra / 指定したRees代数の有限生成・次数付け・局所チャート |

## Reproduction / 再現

This directory pins Lean 4.35.0 and a public Mathlib revision. Run the following from this directory. Dependency setup may download Mathlib and its caches to your own environment; they are not part of the archive.

このディレクトリで次のコマンドを実行します。Lean 4.35.0と公開Mathlibの版を固定しています。依存関係とキャッシュは各自の環境に取得されます。

```sh
lake update
lake exe cache get *.lean
lake build
```

The exported files have been statically checked for private imports and obvious placeholders. All 8 public modules were built with Lean 4.35.0 on macOS arm64. The [compiled modules](compiled/lean-4.35.0) were scanned for paths and personal identifiers, then imported in a separate smoke test. Mathlib is still required; these are version-specific build outputs, not a standalone package. SHA-256 checksums are included.

公開用コピーは非公開の依存や明示的な未証明プレースホルダーがないか静的に確認しました。公開版の8本をLean 4.35.0（macOS arm64）でビルドしました。[コンパイル済みファイル](compiled/lean-4.35.0)はパス・個人識別子の検査と、別ファイルからの読み込み確認を通過しています。Mathlibは別途必要です。SHA-256照合用ファイルを同梱しています。
