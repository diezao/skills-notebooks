# Killercoda scenarios for Skills Lab labs

Prepared [Killercoda](https://killercoda.com) scenarios for the Linux, Bash, Git, containers, networking, security, OpenTofu and Kubernetes labs of Diezao Skills Lab. A learner opens a scenario and finds the lab's synthetic files and task already loaded in a disposable terminal. All data is synthetic. Do not type passwords, tokens or personal data.

**Skills Lab stays the grader.** Killercoda's **Check** button only tests the learner's work on that machine. The last page of each scenario tells the learner what to copy back into the lab in Skills Lab (the lab's own check prompt).

This folder supersedes [`examples/external-practice/killercoda`](../examples/external-practice/killercoda) for the course labs. The older examples are left unchanged.

## Scenarios

Each folder is named `<course>-<lab-id>`. The machine-readable map from `<course>/<lab-id>` to folder, for the Skills Lab site, is [`index.json`](index.json).

| Course | Lab id | Folder | Image | Future URL (`<creator>` is a placeholder) |
| --- | --- | --- | --- | --- |
| bash | `bash-pipefail` | [`bash-bash-pipefail`](bash-bash-pipefail) | `ubuntu` | `https://killercoda.com/<creator>/scenario/bash-bash-pipefail` |
| bash | `bash-spaces` | [`bash-bash-spaces`](bash-bash-spaces) | `ubuntu` | `https://killercoda.com/<creator>/scenario/bash-bash-spaces` |
| cicd | `cicd-artifact-hash` | [`cicd-cicd-artifact-hash`](cicd-cicd-artifact-hash) | `ubuntu` | `https://killercoda.com/<creator>/scenario/cicd-cicd-artifact-hash` |
| cloud | `containers-run` | [`cloud-containers-run`](cloud-containers-run) | `ubuntu` | `https://killercoda.com/<creator>/scenario/cloud-containers-run` |
| cloud | `containers-build` | [`cloud-containers-build`](cloud-containers-build) | `ubuntu` | `https://killercoda.com/<creator>/scenario/cloud-containers-build` |
| cloud | `containers-network` | [`cloud-containers-network`](cloud-containers-network) | `ubuntu` | `https://killercoda.com/<creator>/scenario/cloud-containers-network` |
| defensive-security | `defensive-failed-logins` | [`defensive-security-defensive-failed-logins`](defensive-security-defensive-failed-logins) | `ubuntu` | `https://killercoda.com/<creator>/scenario/defensive-security-defensive-failed-logins` |
| git | `git-log-messages` | [`git-git-log-messages`](git-git-log-messages) | `ubuntu` | `https://killercoda.com/<creator>/scenario/git-git-log-messages` |
| git | `git-merge-conflict` | [`git-git-merge-conflict`](git-git-merge-conflict) | `ubuntu` | `https://killercoda.com/<creator>/scenario/git-git-merge-conflict` |
| linux | `linux-modes` | [`linux-linux-modes`](linux-linux-modes) | `ubuntu` | `https://killercoda.com/<creator>/scenario/linux-linux-modes` |
| linux | `linux-log-count` | [`linux-linux-log-count`](linux-linux-log-count) | `ubuntu` | `https://killercoda.com/<creator>/scenario/linux-linux-log-count` |
| linux | `linux-process-state` | [`linux-linux-process-state`](linux-linux-process-state) | `ubuntu` | `https://killercoda.com/<creator>/scenario/linux-linux-process-state` |
| network | `network-resolve` | [`network-network-resolve`](network-network-resolve) | `ubuntu` | `https://killercoda.com/<creator>/scenario/network-network-resolve` |
| network | `network-pcap-count` | [`network-network-pcap-count`](network-network-pcap-count) | `ubuntu` | `https://killercoda.com/<creator>/scenario/network-network-pcap-count` |
| tofu | `tofu-plan` | [`tofu-tofu-plan`](tofu-tofu-plan) | `ubuntu` | `https://killercoda.com/<creator>/scenario/tofu-tofu-plan` |
| tofu | `tofu-state` | [`tofu-tofu-state`](tofu-tofu-state) | `ubuntu` | `https://killercoda.com/<creator>/scenario/tofu-tofu-state` |
| tofu | `tofu-typed-variable` | [`tofu-tofu-typed-variable`](tofu-tofu-typed-variable) | `ubuntu` | `https://killercoda.com/<creator>/scenario/tofu-tofu-typed-variable` |
| kubernetes-ops | `kube-three-replicas` | [`kubernetes-ops-kube-three-replicas`](kubernetes-ops-kube-three-replicas) | `kubernetes-kubeadm-1node` | `https://killercoda.com/<creator>/scenario/kubernetes-ops-kube-three-replicas` |
| kubernetes-ops | `kube-requests` | [`kubernetes-ops-kube-requests`](kubernetes-ops-kube-requests) | `kubernetes-kubeadm-1node` | `https://killercoda.com/<creator>/scenario/kubernetes-ops-kube-requests` |
| kubernetes-ops | `kube-rollback` | [`kubernetes-ops-kube-rollback`](kubernetes-ops-kube-rollback) | `kubernetes-kubeadm-1node` | `https://killercoda.com/<creator>/scenario/kubernetes-ops-kube-rollback` |

The URL form `https://killercoda.com/<creator>/scenario/<folder>` is the documented pattern for a scenario at the root of a synced repository. Killercoda groups scenarios that sit in a sub-directory, so the real URLs may differ (for example a `course` path) because these folders live under `killercoda/`. After the first sync, open **Creator Scenarios** in the Killercoda account, copy the real URLs and put the correct pattern into the `url_template` field of [`index.json`](index.json). Do not publish links before that check.

## What is in each scenario

```
index.json        title, description, steps, image (see "Format used")
intro.md          goal and how the scenario works
background.sh     creates the synthetic files and state in /root/lab (hidden from the learner)
foreground.sh     waits until background.sh has finished, then says Ready
step1/text.md     the task, written so the learner works the answer out
step1/verify.sh   runs when the learner presses Check; exit code 0 means done
finish.md         what to copy back into Skills Lab
```

- Setup is idempotent: running `background.sh` again rebuilds the lab folder from scratch. It downloads nothing and holds no secrets or personal data. The network is used only where the lab itself is about the network or about pulling a container image or installing OpenTofu.
- Scripts read `LAB_ROOT` (default `/root/lab`) so they can be tested in a scratch directory.
- Learners save their answer into `/root/lab/result.txt` (the SHA-256 lab uses `build/app.tar.sha256`), and `finish.md` shows it with `cat`, ready to paste.
- `verify.sh` is deterministic: it re-derives the expected value from the lab files or the live cluster and compares it with what the learner saved.

## Format used

Taken from the Killercoda creator documentation on 5 December 2026 (not from memory):

- Creator documentation, https://killercoda.com/creators (sections Get Started, Environments, Foreground and Background Scripts, Verification Scripts, Scenario Groups, Scenario Lifetimes and Limitations).
- Public examples repository, https://github.com/killercoda/scenario-examples: `ubuntu-simple`, `foreground-background-scripts` (intro `text`, `foreground`, `background` fields; the foreground script waits for a file created by the background script) and `kubernetes-2node-multi-step-verification` (step `title`, `text`, `verify`; `finish`).
- Image ids: `ubuntu` (Ubuntu 24.04 with Docker and Podman, 2 GB) for Linux labs and `kubernetes-kubeadm-1node` (Kubeadm cluster with one control plane, taint removed, 2 GB) for the Kubernetes labs. The documentation recommends the smaller images for faster start. The Skills Lab text for these labs mentions two nodes; the scenarios do not need a second node. `kubernetes-kubeadm-2nodes` is the alternative if a lab ever does.
- Killercoda updates its Kubernetes images on a release cycle (1.37 from 2026-10-25). The `rapid` images exist to test the next version in advance. Re-run the Kubernetes scenarios after each release.

## One-time sync steps for the owner

Source: Killercoda "Get Started as a Creator" page. The Killercoda pages need the owner's login, so the exact button names may differ slightly.

1. Create or sign in to a Killercoda account (the free plan is enough) and choose the creator name. That name replaces `<creator>` in the URLs above.
2. In the Killercoda account open **Creator Repository** and add the repository name `diezao/skills-notebooks` and the branch `main`.
3. Copy the **Deploy Key** shown there. In the GitHub repository open Settings, Deploy keys, and add it (read access is enough). Killercoda needs read access.
4. Copy the **Payload URL** and **Secret** shown there. In GitHub open Settings, Webhooks, add a webhook with that URL and secret, and set the content type to JSON. After this, every push to the branch updates the scenarios.
5. Open **Creator Scenarios** and check that the 20 scenarios in the table are listed. Open each URL once and press **Check** before and after doing the task (see the test report in the pull request).
6. Put the real creator name and URL pattern into [`index.json`](index.json) (`url_template`) in a follow-up change, then link the scenarios from Skills Lab.

Do not put secrets in this repository. The deploy key and the webhook secret stay in Killercoda and GitHub settings.

## Free plan, accounts and age

Consistent with the [root README](../README.md#accounts-eligibility-and-free-limits):

- Learners use their own Killercoda account where one is requested. A sign-in or a bot check may be shown before the machine starts.
- Free sessions last at most one hour, after which the machine is deleted and the page must be reloaded for a new one. On the free plan only one scenario can run at a time. The limit depends on the learner, not the creator.
- Access URLs are public and not password protected. Never type secrets or personal data.
- Check Killercoda's [terms](https://killercoda.com/agb.html) for age and account eligibility and its [privacy](https://killercoda.com/datenschutz.html) and [pricing](https://killercoda.com/pricing) pages. Pulled container images may be cached by Killercoda's public mirrors.

## Test status

Tested before the pull request was opened, outside Killercoda, by running the scripts against a scratch directory:

- *Executed*: setup run twice (idempotent), check fails before the task, check passes after a reference solution, and the saved answer matches the lab's Skills Lab rule.
- *Stub*: Docker, OpenTofu and kubectl are not available in the build environment. Only the check scripts were exercised, against stand-ins or hand-made results. The real commands were not executed.
- *Partial*: `network-pcap-count` creates a valid capture and the check counts it in Python, but `tcpdump` was not available to read it.

| Status | Scenarios |
| --- | --- |
| Executed | bash-pipefail, bash-spaces, cicd-artifact-hash, defensive-failed-logins, git-log-messages, git-merge-conflict, linux-modes, linux-log-count, linux-process-state, network-resolve |
| Partial | network-pcap-count |
| Stub only, run on a real Killercoda machine before announcing | containers-run, containers-build, containers-network, tofu-plan, tofu-state, tofu-typed-variable, kube-three-replicas, kube-requests, kube-rollback |
