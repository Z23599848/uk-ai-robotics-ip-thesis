# Owning Embodied Intelligence: UK Intellectual Property Law for AI Robotics and Grounded AI-Assisted Legal Self-Education

[![Build LaTeX PDF Report](https://github.com/Z23599848/uk-ai-robotics-ip-thesis/actions/workflows/build-pdf.yml/badge.svg)](https://github.com/Z23599848/uk-ai-robotics-ip-thesis/actions/workflows/build-pdf.yml)

**Compiled PDF Report:** [`dist/UK_AI_Robotics_IP_Report.pdf`](https://github.com/Z23599848/uk-ai-robotics-ip-thesis/blob/main/dist/UK_AI_Robotics_IP_Report.pdf)

---

## Abstract & Research Scope

Asking *"how to copyright intellectual properties in AI robotics"* under United Kingdom law exposes a fundamental statutory category error: an embodied AI-robotics system is not a single copyright work, but a coupled five-layer socio-technical stack $\mathcal{R} = (\mathcal{H}, \mathcal{S}, \mathcal{M}, \mathcal{D}, \mathcal{B})$ spanning mechatronic hardware, real-time middleware, learned model weights, sensor/simulation datasets, and runtime human-robot behaviours.

This modular, doctoral-standard LaTeX monograph addresses two coupled objectives as of **December 2026**:

1. **Substantive Legal-Technical Ownership ("How to Make It Yours"):** Maps every layer of an AI-robotics stack onto governing UK statutes and appellate authorities—including *Thaler v Comptroller-General* `[2023] UKSC 49`, *THJ Systems v Sheridan* `[2023] EWCA Civ 1354`, *Getty Images v Stability AI* `[2025] EWHC 2863 (Ch)` (and pending Court of Appeal appeal `CA-2026-000007`), *Emotional Perception AI v Comptroller-General* `[2026] UKSC 3` (overruling *Aerotel* and adopting EPO `G 1/19`), and the *Data (Use and Access) Act 2025* / March 2026 UK Government Report flagging CDPA 1988 s. 9(3) for potential repeal.
2. **Pedagogical Research Question:** *How can an AI-robotics creator systematically and safely use AI systems to teach themselves UK intellectual property law in order to secure, retain, and enforce ownership over everything they create?* — answered via the **G-IRAC-V** (*Grounded Issue, Rule, Application, Conclusion, and Verification*) self-education protocol, addressing US-to-UK jurisdictional drift, citation hallucinations (*R (Ayinde) v Haringey* `[2025] EWHC 1383 (Admin)`), patent novelty destruction (Patents Act 1977 s. 2(2)), and Legal Services Act 2007 escalation boundaries.

---

## Controlled Keyword Taxonomy

| Pillar | Controlled Keywords |
| :--- | :--- |
| **Robotics** | `embodied AI`, `mechatronics`, `kinematics`, `ROS 2`, `DDS middleware`, `RTOS`, `SLAM`, `sim-to-real`, `teleoperation`, `VLA actuation` |
| **Artificial Intelligence** | `artificial neural networks (ANN)`, `model weights`, `checkpoints`, `RL reward functions`, `foundation models`, `fine-tuning`, `text and data mining (TDM)`, `memorisation`, `RAG`, `hallucination` |
| **Intellectual Property** | `copyright originality`, `computer-generated works`, `patentability`, `inventive step`, `technical contribution`, `registered & unregistered design`, `sui generis database right`, `trade secrets`, `breach of confidence`, `copyleft / OSS` |
| **United Kingdom Law** | `CDPA 1988`, `Patents Act 1977`, `Data (Use and Access) Act 2025`, `Emotional Perception AI [2026] UKSC 3`, `Getty Images [2025] EWHC 2863 (Ch)`, `Thaler [2023] UKSC 49`, `THJ v Sheridan [2023] EWCA Civ 1354`, `Robin Ray [1998] FSR 622`, `Legal Services Act 2007`, `CIPA / IPReg / SRA` |

---

## Modular Repository Structure

```text
uk-ai-robotics-ip-thesis/
├── main.tex                              # Root monograph driver (book class, 11pt A4)
├── .latexmkrc                            # Automated pdflatex + biber + makeglossaries hook
├── Makefile                              # Local build & clean targets
├── .github/workflows/build-pdf.yml       # GitHub Actions CI: compiles & commits dist PDF
├── preamble/
│   ├── packages.tex                      # Core typography, biblatex, tikz, tcolorbox, glossaries
│   ├── styling.tex                       # Academic palette, headings, semantic callout boxes
│   ├── macros.tex                        # Domain macros & shared TikZ node/edge styles
│   └── glossary.tex                      # 26 acronyms & 20 controlled glossary entries
├── frontmatter/
│   ├── titlepage.tex                     # Doctoral title page & legal currency notice
│   ├── abstract.tex                      # Structured doctoral abstract
│   ├── keywords.tex                      # Four-pillar controlled keyword taxonomy
│   ├── tables_of_authorities.tex         # OSCOLA-style Tables of Cases & Legislation
│   └── pedagogy_guide.tex                # Dual reading paths & Bloom progression guide
├── chapters/
│   ├── ch01_introduction_and_research_design.tex
│   ├── ch02_ai_robotics_technical_architecture.tex
│   ├── ch03_uk_copyright_and_ai_authorship.tex
│   ├── ch04_patents_designs_databases_and_trade_secrets.tex
│   ├── ch05_ownership_contracts_and_open_source_governance.tex
│   ├── ch06_ai_assisted_legal_pedagogy_framework.tex
│   └── ch07_ownership_playbook_and_conclusions.tex
├── figures/
│   ├── fig_robotics_ip_stack.tex         # 5-layer AI-robotics stack to UK IP mapping
│   ├── fig_uk_patent_post_epai.tex       # Post-Emotional Perception AI [2026] UKSC 3 flow
│   ├── fig_ownership_decision_tree.tex   # "How to Make It Yours" UK chain-of-title tree
│   └── fig_ai_legal_learning_loop.tex    # G-IRAC-V grounded self-education loop
├── appendices/
│   ├── app_a_ownership_audit_checklist.tex
│   ├── app_b_ai_learning_prompt_library.tex
│   └── app_c_keyword_matrix_and_syllabus.tex
├── references/
│   └── bibliography.bib                  # 66 verified primary legal & scholarly entries
└── dist/
    └── UK_AI_Robotics_IP_Report.pdf      # CI-compiled full monograph PDF
```

---

## Automated GitHub Actions PDF Pipeline & Local Build

### Continuous Integration (GitHub Actions)
Every push to `main` (excluding `dist/**` and `README.md`), pull request, or manual `workflow_dispatch` runs [`.github/workflows/build-pdf.yml`](.github/workflows/build-pdf.yml):
1. Compiles `main.tex` via `xu-cheng/latex-action@v3` (`latexmk -pdf -interaction=nonstopmode -halt-on-error -file-line-error` with `biber` and `makeglossaries` configured in `.latexmkrc`).
2. Fails if `main.pdf` is missing or if `main.log` contains undefined citation/reference warnings.
3. Uploads `dist/UK_AI_Robotics_IP_Report.pdf` as a workflow artifact and commits the updated PDF back to `dist/` with `[skip ci]`.

### Local Compilation (TeX Live Full)
```bash
make pdf
# or directly:
latexmk -pdf main.tex
```

---

*Disclaimer: This monograph is an academic and educational research treatise prepared for legal-technical literacy and IP hygiene. It does not constitute regulated legal advice under the Legal Services Act 2007.*
