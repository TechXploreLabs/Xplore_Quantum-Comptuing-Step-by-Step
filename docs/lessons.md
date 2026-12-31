# Lesson notes

Each lesson: question, idea, math, run it, and what it does not prove.
Run any lesson with `seristack trigger -c stacks/lessonNN.yaml -s CREATE`.
Change an input with `--vars name=value`; the inputs are listed in each file.
Diagrams are in [pictures.md](pictures.md).

## 1 Vectors and probability
**Question:** how is a quantum state written down?
**Idea:** as a list of numbers called amplitudes. Gates are matrices that change the list.
**Math:** H|0> = (|0> + |1>)/√2, and probability = |amplitude|².
**Does not prove:** anything about hardware. This is plain NumPy.
