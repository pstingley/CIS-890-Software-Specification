# CIS 890 student cookbook: Build your specification workspace

**Goal:** Start with an empty GitHub repository. Write the two files that
define a Linux development container, install Kiro inside it, and use Kiro
to draft an OpenSpec change. Commit the setup and the reviewed proposal.

**Where things run:** VS Code's window and Docker Desktop run on Windows.
VS Code connects to its server inside the Linux container, where the terminal,
Node.js, Git, OpenSpec, and Kiro CLI run. The project folder is shared between
Windows and the container. GitHub stores the files you commit.

## 1. Set up the Windows host

1. Sign in to your [GitHub account](https://github.com/). Create a **private**
   repository called `cis890-spec-workspace` and initialize it with a README.
2. Install [Docker Desktop for Windows](https://docs.docker.com/desktop/setup/install/windows-install/).
   Follow its WSL 2 prerequisites, start Docker Desktop, and use Linux containers.
3. Install [Git for Windows](https://git-scm.com/install/windows) and
   [VS Code](https://code.visualstudio.com/Download). In VS Code, install
   Microsoft's **Dev Containers** extension.

In **Windows PowerShell**, verify the host:

```powershell
wsl --status
docker version
docker run --rm hello-world
git --version
```

Docker must report a **Server** as well as a **Client**. The hello-world
container should print a greeting and exit. That verifies that Docker can pull
an image and start a container before we introduce VS Code.

In VS Code, run **Git: Clone** from the Command Palette
(`Ctrl+Shift+P`). Paste your repository's HTTPS clone URL from GitHub's
**Code** menu, complete sign-in if prompted, and open the cloned folder.

## 2. Write the container recipe

In the repository root, create **Dockerfile** (no extension):

```dockerfile
FROM node:24-bookworm

RUN apt-get update \
    && apt-get install -y --no-install-recommends git curl unzip ca-certificates \
    && rm -rf /var/lib/apt/lists/*

RUN npm install --global @fission-ai/openspec@1.16.0
```

- **FROM** starts with Debian Linux and Node.js 24. Node runs the OpenSpec CLI.
- **First RUN** installs Git, tools for downloading and unpacking the Kiro
  installer, and trusted HTTPS certificates. Removing package indexes saves space.
- **Second RUN** installs a specific OpenSpec version so the class uses the
  same command set. The base tag and Debian packages can still receive updates.

Before opening the dev container, run this in **host PowerShell**, from the
repository folder:

```powershell
docker build -t cis890-spec-dev .
docker run --rm cis890-spec-dev openspec --version
```

**Checkpoint:** The version should be 1.16.0. The Dockerfile describes an
**image**; the second command creates a temporary **container** from it.

## 3. Connect VS Code to the container

Create **.devcontainer/devcontainer.json**:

```json
{
  "name": "CIS 890 Specification Workspace",
  "build": {
    "dockerfile": "../Dockerfile",
    "context": ".."
  },
  "remoteUser": "node"
}
```

The paths point from the configuration folder back to the project root.
`remoteUser` makes VS Code and its terminal use the image's non-root
`node` account. Dev Containers mounts the repository and starts the
VS Code server. It builds from the Dockerfile; it does not require the
manual image tag you used in Step 2.

Run **Dev Containers: Reopen in Container**. Open a new VS Code terminal.
From here through Step 5, use this **Linux Bash terminal**:

```bash
whoami
pwd
node --version
git --version
openspec --version
```

Expect `node` as the username and your project as the working directory.
Create a file in VS Code and confirm that it appears in Windows Explorer
in your cloned folder. Delete that practice file. Your source files live
in the mounted checkout; packages installed interactively inside the
container may need reinstalling after a rebuild.

## 4. Install and sign in to Kiro CLI

In the **container terminal**, follow the **Linux** install command in the
[official Kiro CLI setup guide](https://kiro.dev/docs/cli/setup/). Run the
installer as `node`, without sudo. Open a fresh terminal in the same container
after installation. If the binary is not found, try
`export PATH="$HOME/.local/bin:$PATH"` and check the installer's output.

```bash
kiro-cli --version
kiro-cli login --use-device-flow
```

Open the sign-in URL shown in the terminal in your **host browser**.
Use your course-approved Kiro identity; choose AWS Builder ID if your
course uses individual Builder IDs and that option is offered. Complete the
device authorization and return to the terminal.

Your GitHub account gives you repository access. Kiro sign-in is a
separate step. This lab doesn't launch an AWS instance. Keep device codes,
credentials, and account settings out of the repository and screenshots.
Do not put sign-in commands or credentials into your Dockerfile.

## 5. Initialize OpenSpec and draft one change

From the **container terminal**, at the repository root:

```bash
openspec init --tools kiro
ls -la openspec .kiro
find .kiro -maxdepth 3 -type f | sort
kiro-cli chat
```

OpenSpec creates the project structure and Kiro integration files. Inspect
them before asking the agent to use them. In Kiro chat, paste:

> Read .kiro/skills/openspec-propose/SKILL.md. Follow it to draft an OpenSpec
> change called add-revision-approval. An authorized reviewer may approve
> someone else's revision. The author cannot approve their own revision,
> even if authorized. A denied request must leave approval state unchanged.
> Include acceptance scenarios for both decisions. Write the proposal and
> specification artifacts only. Stop for review before implementing anything.

Review the generated files. Does the denial scenario explicitly check that
state stays unchanged? Does the approval scenario identify the actor and
the observable result? Edit the specification yourself if needed. Exit Kiro
and run:

```bash
openspec list
openspec validate add-revision-approval --strict
git status --short
```

If Kiro used a different change ID, use the ID listed by `openspec list`.
Validation checks the OpenSpec artifacts; you still review their meaning.

## 6. Save the work to GitHub

Use VS Code Source Control to review, stage, and commit the Dockerfile,
devcontainer configuration, generated OpenSpec integration files, and
reviewed proposal. Check that no credentials or user-specific settings are
staged. Push or use **Sync Changes**. If container Git authentication fails,
commit and push from the same checkout in Windows, using VS Code or Git for
Windows. Verify that GitHub shows the commit and the expected files.

**Submit:** Your repository URL, the commit ID, and the output of the three
version commands (Node, OpenSpec, Kiro) plus the validation result. In two
sentences, explain what is rebuilt from the Dockerfile and what persists in
the Git checkout. Give the instructor access through the course's normal
private repository submission process.

**Rebuild check:** Run **Dev Containers: Rebuild Container**. Confirm OpenSpec
is still installed and your committed files are still present. Kiro was
installed separately as a user tool, so repeat Step 4 if the rebuild removed
the installation or session.

**Common issues:** If VS Code opens a PowerShell terminal, confirm the bottom
left status shows the dev container and open a new terminal. If the container
build fails, run the Step 2 build on the host to see the failing Dockerfile
line. If Kiro sign-in is blocked, finish through OpenSpec initialization and
report the sign-in error without sharing the device code.

References: [VS Code Dev Containers](https://code.visualstudio.com/docs/devcontainers/containers)
 · [OpenSpec CLI](https://github.com/Fission-AI/OpenSpec/blob/main/docs/cli.md)
 · [Kiro CLI setup](https://kiro.dev/docs/cli/setup/)
