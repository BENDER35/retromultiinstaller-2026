# Multi retro utils installer

[Español](README.md) · [English](README_EN.md) · [Bable/Asturianu](README_AST.md) · [Guía ES](GUIA_DIDACTICA.md) · [Guía EN](GUIA_DIDACTICA_EN.md) · [Guía AST](GUIA_DIDACTICA_AST.md)

> Documentation available in Spanish, English and Asturian (bable).

## Description

ADVICE: THIS SCRIPT DOESN'T INCLUDE ANY ILLEGAL ROM, BIOS OR ANY QUESTIONABLE SOFTWARE.

## Main files

- `commonscripts/appimageinstaller.sh`
- `commonscripts/createshortcuts.sh`
- `commonscripts/errorlast.sh`
- `commonscripts/githubversion.sh`
- `commonscripts/gitinstaller.sh`
- `commonscripts/infogen.sh`
- `commonscripts/instalator.sh`
- `commonscripts/makeopenchangetodir.sh`
- `commonscripts/menugen.sh`
- `commonscripts/sourceforgeversion.sh`
- `commonscripts/supertouch.sh`
- `installers/1984_installer.sh`


## Requirements

- Git and a Bash terminal (Linux, macOS or WSL).
- Python 3 or PowerShell depending on the script.
- Execute permission: `chmod +x *.sh`.

## Installation

```bash
git clone https://github.com/retromultiinstaller-2026.git
cd retromultiinstaller-2026
chmod +x *.sh scripts/*.sh 2>/dev/null || true
```

## Usage

```bash
# Consulta la ayuda del script principal
chmod +x commonscripts/appimageinstaller.sh
./commonscripts/appimageinstaller.sh --help
```

Run `--help` to see the actual options.

## Automatic mirror

Bidirectional synchronization GitHub ↔ GitLab using GitHub Actions and GitLab CI. Tokens are stored as secrets (`GITLAB_TOKEN` on GitHub, `GH_TOKEN` on GitLab).

- GitHub: `retromultiinstaller-2026`
- GitLab: `cpcbegin/retromultiinstaller`

To force a manual sync, run `scripts/mirror-to-gitlab.sh` or `scripts/mirror-to-github.sh`.

## License

See the `LICENSE` file in the repository.

## Windows usage

- **WSL2 (recommended):** run `wsl --install`, open Ubuntu and use the `.sh` scripts as on Linux.
- **Native PowerShell:** the mirror scripts have `.ps1` versions in `scripts/`:

```powershell
$env:GITLAB_TOKEN = "your-gitlab-token"
.\scripts\mirror-to-gitlab.ps1
$env:GH_TOKEN = "your-github-token"
.\scripts\mirror-to-github.ps1
```

- If the main script is Bash-only, run it from WSL or Git Bash.


## Android usage

- **Termux (recommended):** install Termux from F-Droid, run `pkg update && pkg install git openssh`, then clone the repository with `git clone <url>`.
- **Termux mirror scripts:** available in `scripts/` with the `.termux.sh` suffix:

```bash
export GITLAB_TOKEN="your-gitlab-token"
./scripts/mirror-to-gitlab.termux.sh
export GH_TOKEN="your-github-token"
./scripts/mirror-to-github.termux.sh
```

- The original `.sh` scripts also work in Termux. If a tool needs a desktop environment, use `proot-distro install ubuntu`.
