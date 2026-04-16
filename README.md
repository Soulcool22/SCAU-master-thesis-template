# SCAU LaTeX Thesis Template (SCAU-LaTeX-Thesis-Template)

[![LaTeX](https://img.shields.io/badge/LaTeX-Project-blue.svg?style=flat-square&logo=latex)](https://www.latex-project.org/)
[![License](https://img.shields.io/badge/License-LPPL%201.3c-lightgrey.svg?style=flat-square)](https://www.latex-project.org/lppl.txt)
[![Maintenance](https://img.shields.io/badge/Maintained%3F-yes-blue.svg?style=flat-square)](https://github.com/Soulcool22/SCAU-LaTeX-Thesis-Template/graphs/commit-activity)

---

## 特性 (Features)

* **符合校规**：遵循《华南农业大学研究生学位论文写作指南（2019 年 12 月）》的版式要求（硕士）。
* **封面可切换**：支持 **学术硕士** / **专业硕士** 两套封面字段与排版（`master=academic|professional`）。
* **排版精美**：中英文摘要、三线表、公式、交叉引用、全自动目录。
* **代码友好**：内置 Python, JavaScript, C, C++ 等主流编程语言的高亮方案，适合理工科及信息类专业。
* **文献标准**：集成 `gbt7714` 宏包，自动生成符合 GB/T 7714-2015 标准的作者-年份制参考文献。
* **现代流程**：推荐使用 XeLaTeX 编译，支持现代中文字体系统，编译速度快。

---

## 环境准备 (Prerequisites)

1. **TeX 发行版**：安装 [TeX Live](https://tug.org/texlive/) (推荐) 或 MiKTeX。
2. **编译引擎**：必须使用 **XeLaTeX**。
3. **编辑器**：推荐 VS Code (配合 LaTeX Workshop 插件) 或 TeXstudio。

---

## 快速开始 (Quick Start)

### 1. 克隆 / 下载项目

```bash
git clone https://github.com/Soulcool22/SCAU-LaTeX-Thesis-Template.git
cd SCAU-LaTeX-Thesis-Template
```

### 2. 编译论文

使用 `latexmk` 可以自动处理交叉引用和参考文献，最为推荐：

```bash
latexmk -xelatex thesis.tex
```

*或者在 IDE 中将编译器设置为 `XeLaTeX`。*

---

## 如何自定义 (How to Customize)

大部分个人信息和内容都在 `thesis.tex` 中进行配置：

1. **选择硕士类型（学术/专业）**：在 `\documentclass` 中设置：

   ```latex
   % 专业硕士：master=professional（默认）
   \documentclass[UTF8,zihao=-4,master=professional]{SCAU}

   % 学术硕士：master=academic
   % \documentclass[UTF8,zihao=-4,master=academic]{SCAU}
   ```

2. **配置封面与个人信息**（示例见 `thesis.tex`）：

   ```latex
   % 说明：这些字段已在类文件中提供默认值，请用 \renewcommand 覆盖
   \renewcommand{\thesisTitle}{你的论文题目}
   \renewcommand{\yourDept}{学院名称}
   \renewcommand{\yourMajor}{学科专业名称（学术硕士用）}

   % 专业硕士常用字段：
   \renewcommand{\thesisTypeCN}{专业学位类别（如：农业推广硕士）}
   \renewcommand{\fieldName}{领域名称（如：农村与区域发展）}
   \renewcommand{\researchDirection}{研究方向}
   \renewcommand{\thesisNumber}{论文编号}

   % 地点与日期（Word 模版批注：上半年 3 月、下半年 9 月；以学院最终要求为准）
   \renewcommand{\thesisPlaceCN}{中国·广州}
   \renewcommand{\thesisDateCN}{2026 年 3 月}
   ```
3. **撰写正文**：直接在 `thesis.tex` 的各 `\section` 下填写内容。
4. **管理文献**：在 `references.bib` 中填入 BibTeX 格式的参考文献。

5. **附录（目录仅显示“附录”）**：按 Word 模版（ref-18/ref-19）实现为：

   ```latex
   \appendix
   \appendixsection{附录标题}
   % ...内容...
   \appendixsection{} % 附录 B（可留空）
   ```

---

## 项目结构 (Project Structure)

```text
.
├── thesis.tex          # 论文主文件（在此修改内容）
├── SCAU.cls            # 论文类样式文件（定义排版逻辑）
├── references.bib      # 参考文献数据库
├── SCAU1.png           # 学校 Logo 图片
├── Fig/                # 图片文件夹
│   ├── latex.jpg       # 图片示例
│   ├── demo-curve-1.png
│   └── demo-curve-2.png
└── README.md           # 本文件
```

---

## 鸣谢 (Acknowledgements)

* **原有贡献者**：感谢 `残橘子` 学长在 Overleaf 上发布的版本。
* **AI 辅助**：感谢 **Antigravity**、**Claude Code** 以及 **Codex** 等 AI 在板式调优、宏包冲突解决中的大力协助。
* **维护者**：[JohntanX](https://github.com/Soulcool22)。

---

## 联系与反馈 (Contact)

如果您在使用过程中遇到任何问题，欢迎：

* 在 GitHub 上提 **Issue** 或发起 **Pull Request**。
* 关注作者：[Soulcool22 (JohntanX)](https://github.com/Soulcool22)。
* 交流邮件：`1391861399@qq.com`。

---

> 如果这个模板对你有帮助，欢迎点个 **Star** 鼓励一下作者！祝同学们顺利毕业！

