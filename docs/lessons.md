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

## 02 Measurement
**Question:** what do we see when we look?
**Idea:** one outcome per shot. Many shots reveal the probabilities.
**Math:** for a|0> + b|1>, P(0) = |a|², P(1) = |b|², and |a|² + |b|² = 1.
**Does not prove:** that one shot reveals a or b.

## 3 Gates and superposition
**Question:** is superposition just a coin toss?
**Idea:** no. Applying H twice undoes it, which tossing a coin twice cannot do.
**Math:** HH = I and HZH = X.
**Does not prove:** any speed advantage.