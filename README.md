<!--
yaml_schema_version: "2.2"
document_version: "2.9"
document_last_updated_date: "2026-12-15"
doctument_last_updated_time: "21:56:54 CST"
-->

<br>

<div align="center">
 <strong>🏫 Active Course Repositories:</strong> &nbsp;
 🏗️ <a href="https://github.com/kddresearch/course-architecture-base">Architecture Base</a> &nbsp;|&nbsp;
 🤖 CIS 530/730 &nbsp;|&nbsp;
 📊 <a href="https://github.com/kddresearch/cis531-731-2026_fall">CIS 531/731</a> &nbsp;|&nbsp;
 📈 CIS 732 &nbsp;|&nbsp;
 🎨 <a href="https://github.com/kddresearch/cis536-736-2026_fall">CIS 536/736</a> &nbsp;|&nbsp;
 👁️ CIS 798 X &nbsp;|&nbsp;
 🧠 CIS 830
</div>

---

<h1 align="center">🗃️ Template Repository for KDD Lab Courses 📚</h1>

---

<div align="center">
 <h1>🧪 {{COURSE_NUMBER}} - {{COURSE_TITLE}}</h1>
 <p>
 <strong>Semester:</strong> {{SEMESTER}} | <strong>Principal Investigator / Instructor:</strong> William H. Hsu, Ph.D.<br>
 <strong>Status:</strong> {{ACTIVE / ARCHIVED}} | <strong>Canvas LMS:</strong> <a href="{{CANVAS_URL}}">Closed SSO Portal</a>
 </p>
</div>

<hr>

## 📖 Overview

{{COURSE_DESCRIPTION}}

> **⚠️ Single Source of Truth (SSOT) Notice**
> This repository is the designated SSOT for all public-facing course materials, assignments, and infrastructure. While grades and closed discussions occur in the Canvas SSO environment, all operational state, Machine Problems (MPs), codebases, and structural rubrics MUST be committed here before being mirrored. A non-paywalled HTML mirror of Canvas content is derived from this repository.

<hr>

## 🗂️ Repository Structure

| Directory / File | Description |
| :--- | :--- |
| [`.github/`](.github/) | CI/CD workflows and sync configurations (e.g., `sync_architecture_template.yml`). |
| [`admin/`](admin/) | Course policies and syllabus resources. |
| [`assignments/`](assignments/) | Problem sets (PSs), machine problems (MPs), project milestones, and labs. |
| [`exams_quizzes/`](exams_quizzes/) | Quizzes, exams, and other assessments **that are *taken*, not submitted.** |
| [`lectures/`](lectures/) | Core lecture materials and related assets. |
| [`modules/`](modules/) | Weekly/topic-based module directories (`module_00` to `module_13`). |
| [`phases/`](phases/) | High-level course progression phase wrappers (`phase_01` to `phase_05`). |
| [`platforms/`](platforms/) | Platform-specific configurations and assets (Canvas, Gemini, Piazza). |
| [`reading_materials/`](reading_materials/) | Assigned papers, texts, and supplementary reading. |
| [`slides/`](slides/) | Slide decks and archived presentations. |
| [`templates/`](templates/) | HTML and Markdown templates for Canvas and other learning management systems. |
| [`term_project/`](term_project/) | Rubrics, sprint specs, and `docker` compute configs for the term project. |
| [`README.md`](README.md) | This file. |

<hr>

## 🚀 Quick Start & Execution

**1. Prerequisites**
* {{DEPENDENCY_1}}
* {{DEPENDENCY_2}}

**2. Initialization**
```bash
git clone {{REPO_URL}}
cd {{REPO_NAME}}
# Setup commands
```

## 📂 Repository Structure (Full Tree)

<details>
<summary><b>Click to expand: Course Repository Template Directory Tree</b></summary>

```
Folder PATH listing for volume OS
Volume serial number is DC87-33C6
C:.
|   .gitignore
|   LICENSE
|   propagation_log_G.txt
|   propagation_log_H.txt
|   propagation_log_I.txt
|   propagation_log_OLD.txt
|   README.md
|   structure_dump.txt
|   
+---.github
|   \---workflows
|           sync_architecture_template.yml
|           
+---admin
|   +---policies
|   |       .gitkeep
|   |       
|   \---syllabus
|           .gitkeep
|           
+---assignments
|   |   .gitkeep
|   |   assignment_template.md
|   |   
|   +---homework
|   |       .gitkeep
|   |       
|   +---machine_problems
|   |       .gitkeep
|   |       
|   \---project_sprints
|           .gitkeep
|           
+---docs
|       .gitkeep
|       
+---exams_quizzes
|       ,gitkeep
|       
+---lectures
|       .gitkeep
|       lecture_10_slide_template.md
|       lecture_template.md
|       README.md
|       
+---modules
|   |   module_template.md
|   |   README.md
|   |   
|   +---module_00
|   |       .gitkeep
|   |       
|   +---module_01
|   |       .gitkeep
|   |       
|   +---module_02
|   |       .gitkeep
|   |       
|   +---module_03
|   |       .gitkeep
|   |       
|   +---module_04
|   |       .gitkeep
|   |       
|   +---module_05
|   |       .gitkeep
|   |       
|   +---module_06
|   |       .gitkeep
|   |       
|   +---module_07
|   |       .gitkeep
|   |       
|   +---module_08
|   |       .gitkeep
|   |       
|   +---module_09
|   |       .gitkeep
|   |       
|   +---module_10
|   |       .gitkeep
|   |       
|   +---module_11
|   |       .gitkeep
|   |       
|   +---module_12
|   |       .gitkeep
|   |       
|   \---module_13
|           .gitkeep
|           
+---phases
|   |   phase_template.md
|   |   README.md
|   |   
|   +---phase_01
|   |       .gitkeep
|   |       
|   +---phase_02
|   |       .gitkeep
|   |       
|   +---phase_03
|   |       .gitkeep
|   |       
|   +---phase_04
|   |       .gitkeep
|   |       
|   \---phase_05
|           .gitkeep
|           
+---platforms
|   |   .gitkeep
|   |   
|   +---canvas
|   |       .gitkeep
|   |       
|   +---gemini
|   |       .gitkeep
|   |       
|   +---github
|   |       github_intro.md
|   |       
|   +---moodle
|   |       .gitkeep
|   |       
|   \---piazza
|           .gitkeep
|           
+---reading_materials
|       .gitkeep
|       README.md
|       
+---slides
|   |   README.md
|   |   
|   \---archive
|           .gitkeep
|           
+---templates
|   +---html_layouts
|   |       golden_template.html
|   |       golden_template_universal_assignment_index_page.html
|   |       golden_template_universal_assignment_page.html
|   |       golden_template_universal_grading_rubric.html
|   |       golden_template_universal_lecture_index_page.html
|   |       golden_template_universal_lecture_page.html
|   |       golden_template_universal_module_index_page.html
|   |       golden_template_universal_module_page.html
|   |       golden_template_universal_phase_index_page.html
|   |       golden_template_universal_phase_page.html
|   |       golden_template_universal_syllabus.html
|   |       golden_template_universal_term_project_proposal_page.html
|   |       README.md
|   |       
|   \---repo_structures
|           directory_README_academic_template.md
|           modules_index_README_template.md
|           module_README_template.md
|           phases_index_README_template.md
|           phase_README_template.md
|           syllabus_README_template.md
|           
\---term_project
    |   .gitkeep
    |   
    \---docker
            .gitkeep
            
```
</details>
