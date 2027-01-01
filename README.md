# Xplore_Quantum-Computing-Step-by-Step

> I'm learning quantum computing in public, coming from infrastructure.
> These are small local simulations, and corrections are welcome.

Small lessons, run with SeriStack or Terraform. Everything is simulated locally.
Each lesson is one file, `stacks/lessonNN.yaml`.
See [the lessons in pictures](docs/pictures.md).

## Run

    python3 -m venv .venv && source .venv/bin/activate
    pip install -r requirements.txt

    seristack trigger -c stacks/lesson1.yaml -s CREATE   # one lesson
    terraform init && terraform apply              

Tested on Linux. Requires SeriStack CLI 0.4.13, or Terraform 1.14+ with the `TechXploreLabs/opsy` provider 2.0.3.

## Read

- [Lesson notes](docs/lessons.md) and [pictures](docs/pictures.md)
- [Triggering on change with Terraform](examples/triggers)

Check all lessons: `python tests/check.py`

## Lessons

| Lesson | Topic | Look for | Does not show |
|---|---|---|---|
| 1 | Vectors and probability | H turns state 0 into a 50/50 split | Anything about hardware |
| 2 | Measurement | Ratios follow the squared amplitudes | A single shot reveals the state |
| 3 | Gates | HH returns 0, HZH acts like X | Superposition is just a random coin |


## Inputs

    terraform apply -var shots=2000 -var 'lessons=[1]'
    terraform apply
    seristack trigger -c stacks/lesson1.yaml -s CREATE 

All settings are optional; see `terraform.tfvars.example`.
Changing inputs can change the results, and `tests/check.py` checks the defaults only.

## Notes

- Use local Terraform state: result files live on the machine that made them.
- Terraform writes `results/lessonNN.json`; updates overwrite it.
- Editing a lesson file reruns only that lesson on the next apply.

## Credits

[opsy provider](https://github.com/TechXploreLabs/terraform-provider-opsy) and
[SeriStack](https://github.com/TechXploreLabs/seristack) by TechXploreLabs;
[Qiskit](https://github.com/Qiskit/qiskit).

## License

MIT, see [LICENSE](LICENSE).

## Sources and further reading

The lesson code was written with AI assistance from standard textbook constructions.

- [Basics of quantum information](https://quantum.cloud.ibm.com/learning/en/courses/basics-of-quantum-information.md), IBM Quantum Learning.


Post-quantum cryptography standards from NIST: ML-KEM (FIPS 203), ML-DSA (FIPS 204), SLH-DSA (FIPS 205).

## HTTP, MCP and a local workflow (SeriStack 0.4.13)

    seristack run -c serve.yaml          # HTTP on 127.0.0.1:8080
    curl -X POST localhost:8080/run -H 'Content-Type: application/json' -d '{"lesson":"lesson1"}'
    seristack mcp -c serve.yaml          # MCP over stdio
    ./ci.sh                              # workflow in pipeline.yaml, fails if a step fails

- Run these from the repository root.
- `dependsOn` applies to the whole workflow, not to a single HTTP or MCP call.
- There is no authentication here. Keep it on 127.0.0.1, or put a proxy with TLS and login in front.
- A rejected input still returns HTTP 200; check the `success` field.
