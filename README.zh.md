# 一般等球堆积密度上界

**janahesse580 · 预印本 v1.1.0 · 2026 年 12 月 26 日**

[正式版本](https://github.com/janahesse580-star/sphere-packing-49-128/releases/tag/v1.1.0) · [中文报告](v1.1.0/paper/report-zh.pdf) · [英文论文](v1.1.0/paper/supplement.pdf) · [精确主表](v1.1.0/bounds.csv) · [复现说明](v1.1.0/README.zh.md)

本版收紧了首版的 14 个上界，另在 129 至 279 维逐项给出低于指定 a18 未舍入目标的 151 个上界。全部适用于任意等球堆积。[覆盖表](v1.1.0/coverage.csv) 同时列明首版沿用的 66 维。Lean 定理仍对应首版端点。

以下说明及根目录的 `bounds.csv` 对应 [v1.0.0](https://github.com/janahesse580-star/sphere-packing-49-128/releases/tag/v1.0.0)，首版版本 DOI 不变。

---

# 49 至 128 维一般等球堆积上界的三壳证书

**janahesse580 · 预印本 v1.0.0 · 2026 年 12 月 26 日**  
[版本 DOI](https://doi.org/10.5281/zenodo.25654836) · [英文论文](paper/shells.pdf) · [中文报告](paper/report-zh.pdf) · [全部上界](bounds.csv) · [源文件和说明](README.md)

本版给出连续 80 个维度中任意等球堆积的体积密度上界。逐行严格小于 [JUrban/sp2 在 fcd7f658 的 a18 证书](https://github.com/JUrban/sp2/tree/fcd7f658e7b1b15bf1811608e59fe8775300dc1a/sprint/a18)所给出的未舍入目标值。最小降幅在 51 维，超过 0.022109063155%。最大降幅在 119 维，超过 0.757764347569%。72 维严格小于 5.81746354460871 × 10⁻¹¹。未断言全球首发或最优值。本文尚未经过同行评议。

## 验证范围

- 80 个维度均有两套计算机辅助证明。两套程序共用输入、Python 和 FLINT，代数展开与符号证明路线不同。51 维使用两个三壳核和一个额外的矩阵核，其他维度各用一个三壳核。
- Lean 4.37.0 证明全部 80 组目标值的严格比较，并覆盖相应的两条半轴。**本版只有 72 维完成任意堆积的端到端形式证明。** [Sharp72.lean](formal/Sharp72.lean) 的 `Shells.Example72.density_72_exact` 与 `packing_72_exact` 给出密度常数与逐堆积的结论。早期的 51 维形式证明适用于另一份证书。
- 读 [bounds.csv](bounds.csv) 时请使用整数或分数。将 `upper_e65` 与 `public_lower_e65` 分别乘以 10⁻⁶⁵，即得到新上界的严格上端和旧上界表达式的严格下端。后一列不能用作堆积密度下界。将 `reduction_pct_floor_e12` 除以 10¹² 即得保守的百分数。

## 从空目录开始

解压[正式发行包](https://github.com/janahesse580-star/sphere-packing-49-128/releases/tag/v1.0.0)，进入含 `verify.py` 的目录。用 CPython 3.12 新建虚拟环境并启用断言。以下第一组命令只用标准库。第二条按固定提交下载 80 份外部参照文件，并从公开有理数据重建 51 维角矩阵，逐份校验 SHA-256。取回数据后可离线检查。若已有原始文件，见[来源说明](proof/PROVENANCE.md)与英文入口中的 `--from-dir` 选项。

```text
python -I -S -B scripts/integrity.py
python -I -S -B scripts/fetch.py
python -I -S -B scripts/fetch.py --check
python -I -S -B scripts/endpoints.py
python -I -S -B scripts/rational.py
python -I -S -B scripts/negative.py
```

完整复算需安装指定版本的 python-flint。报告文件名必须未被使用。内存有限时可把进程数改为 1。

```text
python -m pip install -r requirements.txt
python -B compare.py
python -B verify.py -j 4 --report first.json
python -B recheck/all.py -j 4 --report second.json
python -B scripts/audit.py --primary first.json --secondary second.json
python -B scripts/adversarial.py
python -B scripts/tables.py
python -B formal/crosswalk.py
```

仅复算两个代表维度时可用 `python -B verify.py 51 72` 与 `python -B recheck/all.py 51 72`。直接调用 `scripts/audit.py` 只核对已存报告。另有一份已淘汰的 [97 维反例](proof/rejected97.json)，与[正式证书](witness/d97.json)明确分开。

## 形式证明和署名

[Lean 说明](formal/README.md)列出固定依赖、129 个模块的 72 维构建、166 个模块的全量构建及另行执行的内核重放。形式证明直接使用 Lean 源码中的整数。验证这些整数与 JSON 数据相符需另外执行上面的 `crosswalk.py`。

janahesse580 确定研究范围并授权发布。OpenAI Codex 深度参与检索、推导、计算、验证器编写、形式证明及文稿。原创论文、说明与证书采用 [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/)，原创代码及 Lean 源码采用 [Apache 2.0](LICENSE)。第三方材料保留原许可与署名，详见 [NOTICE](NOTICE)。
