# Development Workflows

This fork of ULO Thesis supports three development workflows: local Linux development with `mise`, VS Code Dev Containers, and running the development container directly from a terminal.

## Choosing a Workflow

| Workflow                    | Best for                                    | Requirements                                        |
| --------------------------- | ------------------------------------------- | --------------------------------------------------- |
| Local Linux with `mise`     | Native development                          | Linux and `mise`                                    |
| VS Code Dev Container       | Preconfigured editor and isolated toolchain | VS Code, Dev Containers extension, Docker or Podman |
| Container from the terminal | Isolated builds without VS Code             | Docker or Podman and `mise`                         |

The VS Code Dev Container is a convenient default for users who already use VS Code. All workflows share consistent task names through `mise`.

Container images require less than 2 GB of disk space, considerably less than a full local LaTeX installation.

## 1. Local Development on Linux with `mise`

This workflow builds the thesis directly on the host using TinyTeX.

### Setup

Install [`mise`](https://mise.jdx.dev/), clone the repository, and enter its directory:

```sh
git clone https://github.com/patinhooh/ULO-thesis.git
cd ULO-thesis
```

Create your local configuration:

```sh
cp .miserc.toml .miserc.local.toml
```

Set the environment in `.miserc.local.toml`:

```toml
env = ['native']
```

Install tools and dependencies, then build:

```sh
mise install
mise run setup
```

```sh
mise run build
```

### Common tasks

```sh
mise run build
mise run clean
mise run rebuild
mise run watch
```

The task definitions are available in `mise.native.toml`. The main document is `ULOMain.tex`.

## 2. VS Code with a Dev Container

This workflow provides an isolated development environment with the recommended VS Code extensions.

### Requirements

- [Visual Studio Code](https://code.visualstudio.com/)
- Dev Containers extension
- Docker or Podman

### Setup

Install Docker or Podman and the required VS Code extensions. Then clone the repository and enter its directory:

```sh
git clone https://github.com/patinhooh/ULO-thesis.git
cd ULO-thesis
```

Create your local configuration:

```sh
cp .miserc.toml .miserc.local.toml
```

Set the container environment in `.miserc.local.toml`:

```toml
env = ['docker'] # Or ['podman']
```

Open the repository in VS Code and run **Dev Containers: Reopen in Container** from the Command Palette. Wait for the container to initialize.

### Building the thesis

LaTeX Workshop is configured to use `mise run build`. Automatic building is enabled on save.

You can also build manually using LaTeX Workshop's **Build LaTeX project** command.

## 3. Running a Container from the Terminal

This workflow uses the repository's `Containerfile` and the Docker or Podman tasks defined in the corresponding mise configuration.

### Setup

Create your local configuration if you have not already:

```sh
cp .miserc.toml .miserc.local.toml
```

Select the container engine in `.miserc.local.toml`:

```toml
env = ['docker'] # Or ['podman']
```

### Build the container image

```sh
mise run build-image
```

### Build the thesis

```sh
mise run build
```

The repository is mounted into the container, so generated files remain available on the host.

If you modify the `Containerfile`, rebuild the image using `mise run build-image`.

> [!note]
> Podman tasks use `--userns=keep-id` and the `:Z` volume option to handle user permissions and SELinux labeling.

