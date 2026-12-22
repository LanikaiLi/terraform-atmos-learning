# Terraform + Atmos Learning Repo

My personal repo for learning Terraform and Atmos, one lesson at a time.

Lessons 1–11 use only the `local` provider, so nothing is created in any cloud. Lessons 12 and 13 need `atmos` installed locally.

## How to learn

Each lesson has three things:

| File | Purpose |
|---|---|
| `lecture.md` | Lecture notes: read this first. Concepts explained in Chinese. |
| `slides.md` | Slides for review (Marp format). |
| `main.tf` (or `atmos.yaml` + `components/` + `stacks/`) | The code. Read it after the lecture. |

**Order:** lecture → slides → code → hands-on exercises → quiz.

Each lesson is its own folder. Work through them in numeric order.

## Lesson index

| Lesson | Folder | Topic |
|---|---|---|
| 1 | lessons/01_blocks | Blocks and arguments |
| 2 | lessons/02_variables | Variables, types, locals |
| 3 | lessons/03_interpolation | String interpolation and references |
| 4 | lessons/04_conditionals | Conditionals with `? :` |
| 5 | lessons/05_loops | Loops with `count` and `for_each` |
| 5b | lessons/05b_count_vs_for_each | When to use `count` vs `for_each` (business view) |
| 6 | lessons/06_for_expressions | `for` expressions and outputs |
| 7 | lessons/07_state | State file, renaming, and `moved` blocks |
| 7b | lessons/07b_why_state | Why state is needed (four experiments) |
| 8 | lessons/08_versions | Version constraints and the lock file |
| 9 | lessons/09_modules | Modules |
| 9b | lessons/09b_outputs | Outputs end to end: who reads them and how |
| 10 | lessons/10_read_plan | Reading plan output |
| 11 | lessons/11_remote_state | Remote state and locking (conceptual) |
| 12 | lessons/12_atmos_structure | Atmos directory structure and running it |
| 13 | lessons/13_atmos_stacks | Atmos stack inheritance and overrides |

## Viewing the slides

`slides.md` uses Marp format. In VS Code, install the Marp extension, open the file, and click Preview. You can also read it as plain Markdown without the extension.

## Old drafts

`old-drafts/` holds the first version of the lesson code. You can ignore it or delete it later.
