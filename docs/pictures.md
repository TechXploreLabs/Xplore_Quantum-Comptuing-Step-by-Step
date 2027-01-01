# The lessons in pictures

In the circuits, time runs left to right, `M` is a measurement,
`●` is a control and `⊕` flips the target if the control is 1.

## 1 Vectors and probability

```mermaid
flowchart LR
  A["state 0 = (1, 0)"] -->|"multiply by H"| B["(0.707, 0.707)"]
  B -->|"square the size"| C["50% gives 0, 50% gives 1"]
```

## 2 Measurement

```mermaid
flowchart LR
  A["qubit: a·0 + b·1"] --> M{Measure}
  M -->|"probability |a|²"| Z["0"]
  M -->|"probability |b|²"| O["1"]
```

## 3 Gates

```
0 ──X──M          always 1
0 ──H──M          0 or 1, half each
0 ──H──H──M       always 0
0 ──H──Z──H──M    always 1
```