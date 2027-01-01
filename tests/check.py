"""Run lessons and check key results. Usage: python tests/check.py [first last]"""
import json, math, os, subprocess, sys, tempfile, yaml

CHECKS = {
    "lesson1": lambda r: (abs(r["ones_ratio"] - 0.5) < 0.05),
    "lesson2": lambda r: (r["zero_state"] == {"0": 4000}),
    "lesson3": lambda r: (r["hh"] == {"0": 4000}),
}

out = {}
results = tempfile.mkdtemp()
first, last = (int(a) for a in (sys.argv[1:3] or (1, 3)))
for path in [f"stacks/lesson{i}.yaml" for i in range(first, last + 1)]:
    name = os.path.splitext(os.path.basename(path))[0]
    create = next(s for s in yaml.safe_load(open(path))["stacks"] if s["name"] == "CREATE")
    code = create["cmds"][0].replace("{{.Vars.results_dir}}", results)
    for var in create["vars"]:
        code = code.replace("{{.Vars.%s}}" % var["name"], var.get("value", ""))
    p = subprocess.run([sys.executable, "-W", "ignore", "-c", code],
                       capture_output=True, text=True, timeout=240)
    assert p.returncode == 0, f"{name}: {p.stderr}"
    out[name] = json.loads(json.loads(p.stdout)["output"]["result_json"])
    print(name, out[name])

assert set(out) <= set(CHECKS), "lesson without a check"
failed = [name for name, result in out.items() if not CHECKS[name](result)]
assert not failed, f"failed: {failed}"
print(f"{len(out)} lessons passed")
