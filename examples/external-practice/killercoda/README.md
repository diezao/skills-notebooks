# Killercoda scenarios

Synthetic-data practice scenarios for Diezao Skills Lab. When the owner connects this repository to a Killercoda creator account (every push to the connected branch updates the scenarios), they appear under the creator profile. Nothing here needs credentials, and the only outbound traffic is package or image downloads the exercise needs.

## Layout

- Each scenario is a folder with an `index.json`, an `intro/` folder (`text.md`, `background.sh`, `foreground.sh`), one `stepN/` folder per step (`text.md`, `verify.sh`) and a `finish/` folder, the same shape as Killercoda's own examples.
- The `background.sh` script creates the synthetic data and, last, the file `/tmp/skills-lab-ready`. The `foreground.sh` script only waits for that file and prints a short message. Killercoda runs both when the learner opens the scenario, not before.
- `verify.sh` runs when the learner clicks CHECK and passes with exit code 0. It reads the learner's result, so it is deterministic and needs no answer key in the repository.
- The scenarios live in a nested folder, so the repository root has a [`structure.json`](../../../structure.json) that lists each scenario by path. Per Killercoda's group examples, once a `structure.json` exists only what it lists is used, so notebooks and other folders are ignored by Killercoda.
- `validate.test.mjs` checks the schema and file references (`node --test examples/external-practice/killercoda/validate.test.mjs`). Scripts also pass `bash -n` and `shellcheck`.

## Documentation used

- Creator documentation: <https://killercoda.com/creators> (repository sync, `index.json` fields, backend images, verify scripts, foreground and background scripts, `structure.json`).
- Examples: <https://github.com/killercoda/scenario-examples> (`index.json` with `intro`, `steps[].verify`, `foreground`, `background`, `backend.imageid`).
- Groups and `structure.json`: <https://github.com/killercoda/scenario-examples-groups> (items by `path`, nested and cross-directory references, "only the information from that file will be used").
- Free plan limit: <https://killercoda.com/pricing> (about one hour per environment), so each scenario is planned for 45 minutes or less.

## Scenarios

| Folder | Backend | Skills | Time |
| --- | --- | --- | --- |
| `linux-log` | ubuntu | awk, log evidence | 10 min |
| `kubernetes-readiness` | kubernetes-kubeadm-1node | ready replicas | 15 min |
| `linux-files-permissions` | ubuntu | find, chmod, groups, setgid | 20 min |
| `linux-processes` | ubuntu | ps, kill, signals | 20 min |
| `linux-shell-script` | ubuntu | scripting, exit codes, awk | 25 min |
| `network-basics` | ubuntu | ss, /etc/hosts, curl, subnets | 25 min |
| `docker-containers` | ubuntu | docker run, build, env, logs | 25 min |
| `kubernetes-config-service` | kubernetes-kubeadm-1node | ConfigMap, readiness, Service | 30 min |
| `git-history-merge` | ubuntu | git log -S, branches, conflicts | 25 min |
| `slurm-job-array` | ubuntu | Slurm install, sbatch arrays, squeue, sacct | 35 min |

## Not checked until the account is connected

Hosted behaviour cannot be tested from this repository: the exact scenario and group URLs, that the root `structure.json` is read as described, that `foreground.sh` shows its messages, the Docker Hub pulls, and the Slurm install (`slurm-wlm`, `slurmdbd`, `mariadb-server` on the ubuntu image). Each verify script was run locally against fixtures; the Docker, Kubernetes and Slurm ones against stub commands.
