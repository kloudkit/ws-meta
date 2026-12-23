# Changelog

## [Unreleased]

### Added

- ✨ Admit an OIDC user by ID token `sub` with a `sub:<value>` entry in `WS_AUTH_OIDC_ALLOWED_EMAILS` *(ws-server)*
- ✨ Mark the level a portal may set each setting at with `scope:` *(`platform`, `org`, `project`)* in the env reference
- ✨ Install features from one or more OCI feature stores listed in `WS_FEATURES_STORES`, first channel wins
- ✨ Sign in to private feature stores with `WS_FEATURES_STORES_CREDENTIALS`, kept in `/run/workspace`
- ✨ Install a feature the image does not ship from a `ws-feature-<name>` package in the stores *(ws-cli)*
- ✨ List store features with `ws-cli feature list --store` and `show --store` *(ws-cli)*
- ✨ Run the pixi install step as `kloud` without `sudo`; `gh`, `glab`, `rclone`, `sops`, `gcloud` and `dotnet` need no `sudo`
- ✨ Abort the boot on a failed `WS_FEATURES_ADDITIONAL` install when `WS_STARTUP_FAIL_ON_ERROR` is set
- ✨ Point installed features at the current `WS_FEATURES_STORES` at boot, so `pixi global update` follows a moved store
- ✨ Run one shared `ws-cli serve mcp` on `127.0.0.1:7180` with `WS_AI_MCP_ENABLE`, behind the `WS_AI_MCP_TOKEN` bearer token
- ✨ Generate the MCP token at boot when `WS_AI_MCP_TOKEN` is unset; editor terminals see it in `WS_AI_MCP_TOKEN`
- ✨ Register the shared MCP server as `ws` with Claude Code, Codex, OpenCode and Copilot CLI at startup
- ✨ Read the MCP server's log with `ws-cli logs --target mcp` *(ws-cli)*

### Fixed

- 🐛 Run boot-time feature installs again: component loggers no longer leave the console non-blocking for Ansible
- 🐛 Finish `0000-init-directories` cleanly when the server root is not root-owned, so `WS_STARTUP_FAIL_ON_ERROR` boots

### Breaking

- 💥 Ship OpenCode and its `sst-dev.opencode` extension in the image; the `opencode` feature is gone
- 💥 Drop `yarn`, `pylint`, and the Go tools gopls replaces *(`go-outline`, `gotests`, `gomodifytags`)*
- 💥 Serve feature stores over OCI only; `WS_FEATURES_STORE_URL` is removed, list `oci://` channels in `WS_FEATURES_STORES`
- 💥 Remove `WS_FEATURES_STORE_ALLOW_FALLBACK`; stores serve no APT packages
- 💥 Show the configured stores and whether each answers in `ws-cli feature stores` *(ws-cli)*
- 💥 Install `cpp` from conda: its `gcc`, `g++` and `cc` take over every build, and apt `-dev` libraries are not seen
- 💥 Offer `cpp` versions 14, 15 and 16, and `dotnet` 10.0 and 11.0; .NET 8.0 and 9.0 are gone
- 💥 Install `rust` from conda with `rust-src`; `rustup` and the `profile` and `toolchain` options are gone
- 💥 Install `bun`, `gh`, `glab`, `jf`, `oc`, `rclone`, `restic`, `sops` and `terraform` with pixi into `~/.local/pixi`
- 💥 Move `image-extras` (`syft`, `grype`, `dive`, `osv-scanner`), `gcloud` (`google-cloud-sdk`), `conan`'s `cmake` to pixi
- 💥 Drop the `install_url` and `version` options of the pixi-installed features, `skip_repository` of `dotnet` and `gcloud`
- 💥 Drop `skip_completion` (`--skip-completion`) of `bun`, `gh`, `glab` and `rclone`; pixi links their completions
- 💥 Need the internet for npm and pip features, `tshark` and `additional-apt`, store or not
- 💥 Point `RATTLER_AUTH_FILE` at `/run/workspace/rattler-auth.json`
- 💥 Drop the Charm apt source and the Microsoft, Google and Charm keys; `gum` and `glow` no longer resolve with apt
- 💥 Read settings with `ws-cli config get`, `check` and `show`, not `show env`; fix your `~/.ws/startup.d` scripts *(ws-cli)*
- 💥 Rename `ws-cli show path` and `show ip` to `info path` and `info ip`, and `feature info` to `feature show` *(ws-cli)*
- 💥 Rename `ws-cli info env` to `config list`, `port clear` to `port prune` and `seed ls` to `seed list` *(ws-cli)*
- 💥 Rename `ws-cli serve current` to `serve dir`, and `feature store` to `feature stores` *(ws-cli)*
- 💥 Rename `ws-cli secrets generate master` to `secrets new-key` and `generate login` to `hash-password` *(ws-cli)*
- 💥 Print JSON from the `ws-cli editor` commands with `--json`; their `--raw` flag is gone *(ws-cli)*
- 💥 Show every version in `ws-cli info version`; `--all` is gone, and scripts read `--json` *(ws-cli)*
- 💥 Write `ws-cli` flags in full, after the subcommand; `log -i`, `-s`, `-p`, `logs -t`, `-l`, `serve -p` are gone *(ws-cli)*
- 💥 Write file modes as `0o644`; `ws-cli seed` skips an entry with any other form, and `secrets --mode` refuses it *(ws-cli)*
- 💥 Rename the MCP tools with their commands, such as `show_env` to `config_show` *(ws-cli)*
- 💥 Ignore old tool names in `WS_AI_MCP_TOOLS` with a warning; a list of only old names serves no tools *(ws-cli)*
- 💥 Ship the prompt template at `/etc/starship/config.toml`, beside the other tools' configs; `/etc/workspace/starship` is gone

## [0.7.0] — 2026-12-16

### Added

- ✨ Run Docker and Podman nested in privileged, Sysbox or user-namespace Kubernetes pods *(#913)*
- ✨ Keep Docker's containers under the workspace's memory limit with `WS_DOCKER_MEMORY_HEADROOM` *(#913)*
- ✨ Give every shell, `sudo`, SSH session, startup script and the editor one environment, `/etc/workspace/env` *(#916)*
- ✨ Carry a `-e` value for a workspace variable, such as `EDITOR`, into SSH and `sudo` shells too *(#916)*
- ✨ Give root shells the workspace prompt, with `root` in red, and their own history in `/root/.ws` *(#916)*
- ✨ Link mounts from outside the root into `/workspace/.mounts` with `WS_SERVER_ROOT_MOUNTS` *(#940)*
- ✨ Name the extra-mounts folder with `WS_SERVER_ROOT_MOUNTS_NAME`
- ✨ Put `~/.ws/bin` first on `PATH` for your own executables
- ✨ List each feature option with its default in `ws-cli feature info` *(#917, ws-cli)*
- ✨ Wait longer for the editor with `--timeout` on `ws-cli editor open`, `reveal` and `terminal` *(ws-cli)*
- ✨ Warn at startup about a zsh plugin in `WS_ZSH_PLUGINS` that is not installed *(#940)*

### Breaking

- 💥 Remove `pre-commit`; `prek` runs the same hooks
- 💥 Give a bare `docker exec` only `PATH`; tool homes such as `CARGO_HOME` need a shell, as in `bash -c` *(#916)*
- 💥 Run `sudo -E` with root's `HOME`, so tool homes resolve under `/root`; run `cargo` as `kloud` *(#916)*
- 💥 Point the CA variables at the system bundle; `workspace-bundle.crt` and `ca-bundle.env` are gone *(#916)*
- 💥 Set `YAMLLINT_CONFIG_FILE`, so `~/.config/yamllint/config` is ignored; use a project `.yamllint` *(#941)*
- 💥 Rename the `helm-extras` and `image-extras` URL options to `install_url_<tool>`; old names are ignored *(#917)*
- 💥 Rename the `dotnet` feature's `dotnet_version` option to `version` *(#917)*
- 💥 Match `binary_member` by file name in custom playbooks; `binary_archive` is no longer read *(#915)*

### Changed

- ♻️ Load zsh plugins in the order given; the merged list is now `$WS__ZSH_PLUGINS` *(#916)*
- ♻️ Ship the prompt config in `/etc/workspace/starship`, copied to `~/.config` only when missing *(#916)*
- ♻️ Always show `root` in the prompt, even with `WS_TERMINAL_PROMPT_HIDE_USER` *(#916)*
- ♻️ Put `kloud`'s tool folders on every user's `PATH`, so `sudo -i` and `su -` find them *(#916)*
- ♻️ Write interactive bash history to the shared file in `~/.ws/history` *(#916)*
- ♻️ Contain Docker's cgroups under the workspace's own in a privileged pod or with `--cgroupns=host` *(#913)*
- ♻️ Skip a feature binary already installed, and name it when its archive holds no single match *(#915)*
- ♻️ Serve the fonts and telemetry off as editor defaults, so they hold under `WS_EDITOR_SETTINGS_OVERRIDE` *(ws-server)*
- 🔧 Move the markdownlint and yamllint defaults to `/etc`, and shellcheck's to `SHELLCHECK_OPTS` *(#941)*
- 🔧 Point the markdownlint extension at `/etc/markdownlint/config` *(#941)*
- 🔧 Copy the markdownlint and yamllint templates of `ws-cli template` from `/etc` *(ws-cli)*
- 🔧 Stop shipping the `~/.gitconfig`, hadolint and cspell stubs; git defaults live in `/etc/gitconfig` *(#941)*
- 🔧 Drop the editor settings that do nothing in a browser from the user `settings.json`
- 💄 Theme `eza`, OpenCode and `gh`'s Markdown in Catppuccin Frappé, and sync vim, bat and fzf with upstream

### Dependencies

- ⬆️ Bump VS Code to 1.150 and the editor's Node.js to 26.15.0 *(ws-server)*
- ⬆️ Bump the editor server's h3 to 2.1.1, jose to 6.3.1 and pnpm to 12.29.0 *(ws-server)*
- ⬆️ Bump base-image to v0.1.10, s6-overlay to 3.2.3.2, Node.js to 24.24.0 and Go to 1.27.5
- ⬆️ Bump claude-code to 2.1.347, kubernetes.core to 7.0.0, ansible-core to 2.22.1 and k9s to 0.60.0
- ⬆️ Bump starship to 1.28.0, ShellCheck to 0.12.0, hadolint to 2.16.1, fzf to 0.76.0 and Taskfile to 3.55.0
- ⬆️ Bump uv to 0.13.15, pnpm to 12.29.0, pixi to 0.87.0, prek to 0.6.1, helm to 4.3.3 and jq to 1.8.2
- ⬆️ Bump the bun, cloudflared, doctl, gh, glab, helm-extras, jf, rclone, talos and terraform features
- ⬆️ Install OpenCode from its renamed `@opencode/cli` package
- ⬆️ Bump ws-cli to `d7aa4a2`

### Fixed

- 🐛 Warn about the Docker socket's group only when `kloud` is not in it *(#909)*
- 🐛 Use `file:` in the `WS_SERVER_SSL_CERT` and `WS_SERVER_SSL_KEY` examples *(#909)*
- 🐛 Stamp a release image's env reference with its version instead of `next` *(#910)*
- 🐛 Keep a prompt module your starship config hides hidden under `WS_TERMINAL_PROMPT_HIDE_*` *(#916)*
- 🐛 Restore the prompt when `~/.config` is mounted empty *(#916)*
- 🐛 Give SSH sessions `LANG`, the tool homes and `ws-cli` on `PATH` *(#916)*
- 🐛 Trust a CA added after boot in every new shell, and keep the CA variables under `sudo` *(#916)*
- 🐛 Make every file in `/etc/sudoers.d` mode 0440, so `sudo visudo -c` passes *(#916)*
- 🐛 Show oh-my-zsh's warning about insecure completion folders again *(#940)*
- 🐛 Run the image's own ShellCheck in the ShellCheck extension on arm64 too
- 🐛 Theme IPython 9.18+ without crashing IPython 9 at startup
- 🐛 Take ownership of a root-owned `/workspace` at startup, so a fresh Kubernetes volume is writable
- 🐛 Say the port is private again when `ws-cli port share` stops on Ctrl+C *(ws-cli)*
- 🐛 Leave the editor's own ports out of `ws-cli port list` *(ws-cli)*

### Performance

- ⚡️ Open new terminals faster by auditing and recompiling completions only when needed *(#940)*
- ⚡️ Install the `dotnet` feature without gathering every Ansible fact *(#917)*
- ⚡️ Drop vscode-xml's unversioned duplicate jar from the image *(#914)*

### Removed

- 🔥 Stop registering a service worker; browsers still install the workspace as an app *(ws-server)*
- 🔥 Keep one browser storage per host, not per URL path; serve one workspace per host *(ws-server)*

### Security

- 🔒 Move to base-image v0.1.10 for its openssl fixes
- 🔒 Patch the k9s and kube-linter CVEs
- 🔒 Raise the editor server's tar, ws and zod past high-severity advisories *(ws-server)*
- 🔒 Check the package names passed to `additional-apt` with `--opt packages=` *(#917)*
- 🔒 Run `ws-cli feature install` on the image's own Ansible, ignoring `ANSIBLE_*` and `PYTHONPATH` *(ws-cli)*

## [0.6.2] — 2026-12-01

### Added

- ✨ Make a forwarded port public from the Ports view or with `ws-cli port share` *(#860, #881, ws-cli, ws-server)*
- ✨ Allow public ports with `WS_SERVER_PROXY_ALLOW_PUBLIC`; a restart makes every port private *(#860)*
- ✨ End a share with `ws-cli port unshare`, or a minute after its window disconnects *(ws-cli, ws-server)*
- ✨ List ports, their visibility and public URLs with `ws-cli port list`, and close them with `port clear` *(ws-cli)*
- ✨ Serve the current folder and make it public in one step with `ws-cli serve current --share` *(ws-cli)*
- ✨ Serve the workspace's tools to AI agents over MCP with `ws-cli serve mcp` *(#859, ws-cli)*
- ✨ Let the MCP server act on the workspace with `WS_AI_MCP_ALLOW_WRITE`; it is read-only by default *(#859)*
- ✨ Narrow the MCP tools to named groups or tools with `WS_AI_MCP_TOOLS` *(#859)*
- ✨ Run Docker in the workspace, kind clusters included; mount a volume at `/var/lib/docker` *(#883)*
- ✨ Pass flags to dockerd with `WS_DOCKER_DAEMON_ARGS`, and its `daemon.json` with `WS_DOCKER_DAEMON_CONFIG` *(#883)*
- ✨ Run rootless Podman as `kloud`, with DNS between containers on a Podman network *(#883)*
- ✨ Keep Podman's images with a volume at `~/.local/share/containers`; startup hands it to `kloud` *(#884)*
- ✨ Cap a password session at `WS_AUTH_SESSION_MAX_TTL` *(7 days)* after sign-in, however active *(ws-server)*
- ✨ Show the signed-in account in the status bar, and sign out from it *(ws-server)*
- ✨ Add prek beside pre-commit, running on the image's uv

### Breaking

- 💥 Publish image layers zstd-compressed; pulling needs a runtime and registry mirror that read zstd *(#882)*
- 💥 Sign in once more after the upgrade, in password mode and for any editor served over HTTPS *(ws-server)*
- 💥 Refuse a forwarded port's requests to the editor, `/proxy/<port>/` and `/absproxy/<port>/` *(#884, ws-server)*
- 💥 Drop the `language-pack` APT restriction; naming it in `WS_APT_DISABLE_RESTRICTIONS` now warns

### Changed

- ♻️ Check dockerd's options first, and leave it down with one error instead of restarting in a loop *(#883)*
- ♻️ Give Podman's default network `10.87.0.0/16` *(#883)*
- ♻️ Take `--port` and `--bind` on `ws-cli serve current` and `serve metrics`, not on `ws-cli serve` *(ws-cli)*
- 💄 Redesign the sign-in page; it no longer blocks pinch zoom *(ws-server)*

### Dependencies

- ⬆️ Bump VS Code to 1.148 *(#884, ws-server)*
- ⬆️ Bump base-image to v0.1.8 *(Debian 13.8)*, Node.js to 24.23.0, Go to 1.27.4 and claude-code to 2.1.333
- ⬆️ Bump ripgrep to 16.0.0, bat to 0.27.0, fzf to 0.75.0, uv to 0.13.10, ruff to 0.17.6 and pixi to 0.85.0
- ⬆️ Bump docker to 29.10.0, buildx to 0.39.1, compose to 5.8.1, pnpm to 12.25.1 and `op` to 2.43.0
- ⬆️ Bump the cloudflared, dagger, doctl, gh, glab, helm-extras and image-extras features
- ⬆️ Bump the jf, rclone, restic, talos and terraform features
- ⬆️ Bump ws-cli to `a74f896` *(#881, #884)*

### Fixed

- 🐛 Keep focus on the terminal `ws-cli editor terminal` opens *(ws-cli, ws-server)*
- 🐛 Stop waiting on `nvidia-smi` after 5 seconds in `ws-cli info metrics --gpu` *(ws-cli)*

### Performance

- ⚡️ Stop running argon2 on every request in password mode *(ws-server)*
- ⚡️ Download less on upgrades that change only the editor

### Removed

- 🔥 Ship no Go module or build cache; the first `go build` downloads its modules *(#882)*
- 🔥 Leave out podman-testing and GCC's lto-dump, also from later apt installs *(#882)*

### Security

- 🔒 Ask before opening a link to a domain outside `WS_EDITOR_TRUSTED_DOMAINS` *(ws-server)*
- 🔒 Give an HTTPS editor its own `__Host-` cookie, so a forwarded port cannot sign it in or out *(#884, ws-server)*
- 🔒 Strip the workspace's auth cookies from traffic to and from forwarded ports *(#884, ws-server)*
- 🔒 Store a sealed password session, not the hash, and end every session when the password changes *(ws-server)*
- 🔒 Refuse the editor's WebSocket from another origin *(ws-server)*
- 🔒 Let only the workspace frame the editor, sign-in and error pages *(#884, ws-server)*
- 🔒 Answer sign-out only from the workspace's own pages or a URL opened directly *(#884, ws-server)*
- 🔒 Bump http-proxy-3 to 2.0.2, closing three follow-redirects advisories *(ws-server)*
- 🔒 Map only IDs from 1001 up into rootless containers under `WS_AUTH_DISABLE_SUDO` *(#883)*

## [0.6.1] — 2026-11-08

### Added

- ✨ Download a file or a zipped folder through the browser with `ws-cli editor download` *(ws-cli, ws-server)*
- ✨ Reveal a file or folder in the Explorer with `ws-cli editor reveal` *(ws-cli, ws-server)*
- ✨ Open an editor terminal with `ws-cli editor terminal` *(ws-cli, ws-server)*
- ✨ Open a file in a centered overlay with `ws-cli editor open --modal` *(ws-cli, ws-server)*

### Fixed

- 🐛 Keep the default editor settings when `WS_EDITOR_SETTINGS_OVERRIDE` holds invalid JSON *(#842)*
- 🐛 Warn when `WS_EDITOR_SETTINGS_OVERRIDE_FILE` or `WS_EDITOR_SETTINGS_MERGE_FILE` is missing *(#842)*
- 🐛 Install clippy with the Rust feature, so rust-analyzer's checks run *(#842)*
- 🐛 Start the cloudflared tunnel after `ws-cli feature install cloudflared` in a running workspace *(#842)*
- 🐛 Fix `ws-cli feature store`, which returned 404 *(ws-cli)*
- 🐛 Correct env reference descriptions, such as the inverted `WS_FEATURES_STORE_ALLOW_FALLBACK` *(#842)*
- 🐛 Print one-line startup log messages, such as the seed's, at column 0 *(ws-cli)*

### Security

- 🔒 Stop the container when a built-in startup script fails under `WS_STARTUP_FAIL_ON_ERROR` *(#842)*

### Dependencies

- ⬆️ Bump ws-cli to `7438ab3`

## [0.6.0] — 2026-11-05

### Added

- ✨ Sign in with OIDC in the editor itself, limited to `WS_AUTH_OIDC_ALLOWED_EMAILS` *(ws-server)*
- ✨ Take one `WS_AUTH_OIDC_REDIRECT_URL` per proxy domain *(ws-server)*
- ✨ Add `pixi`, with its global installs and credentials under `~/.local/pixi`

### Breaking

- 💥 Publish `WS_SERVER_PORT` *(8080)* in OIDC mode; the sign-in proxy on 38080 and `WS_SERVER_AUTH_PROXY_PORT` are gone
- 💥 Require `WS_AUTH_OIDC_ALLOWED_EMAILS` in OIDC mode, and refuse to start while `WS_AUTH_OIDC_ALLOWED_GROUPS` is set
- 💥 End an OIDC session `WS_AUTH_SESSION_TTL` *(24 hours by default)* after sign-in, instead of after 7 days
- 💥 Drop `WS_AUTH_OIDC_FORBIDDEN_MESSAGE`, `WS_AUTH_OIDC_SESSION_REFRESH` and `WS_LOGGING_AUTH_PROXY_FILE`
- 💥 Drop `ws-cli logs --target auth_proxy`

### Changed

- ♻️ Let a signed-in forwarded port serve its own `/login` and `/logout`, in both auth modes *(ws-server)*
- ♻️ Honour `?to=` and set `Secure` behind a TLS terminator in both auth modes *(ws-server)*
- ♻️ Share the session cookie across a templated proxy domain, using the most specific matching domain *(ws-server)*

### Dependencies

- ⬆️ Bump community.general to 14.0.0, doctl to 2.3.0, jf to 2.131.0, glab to 1.128.0 and syft to 1.56.0
- ⬆️ Bump grype to 0.121.1, pyrefly to 1.4.1, buildx to 0.38.2 and claude-code to 2.1.318
- ⬆️ Bump `op` to 2.42.0, ansible-lint to 26.11.0, the Ruff extension to 2026.92.0 and ws-cli to `2217c04`

### Removed

- 🔥 Remove oauth2-proxy, its access-denied page, logout helper and s6 service *(#835)*

### Security

- 🔒 Refuse `/\` and control characters in login return targets, closing an open redirect *(ws-server)*

## [0.5.4] — 2026-11-03

### Changed

- ⌨️ Let Ctrl+G reach the terminal on Windows and Linux, instead of opening Go to Recent Directory
- 🔧 Enable Python Environments so the Ansible extension stops prompting

### Dependencies

- 🔒 Build k9s, kube-linter, gotests, impl and task from source to clear their high and critical CVEs
- 🔒 Raise VS Code's bundled undici to 7.30.1 *(ws-server)*
- ⬆️ Bump ansible-core to 2.22.0
- ⬆️ Bump claude-code to 2.1.317, uv to 0.13.7, buildx to 0.38.1, compose to 5.7.0, helm to 4.3.1 and starship to 1.27.0

## [0.5.3] — 2026-11-01

### Added

- 🔁 Re-check OIDC sessions with the IdP via `WS_AUTH_OIDC_SESSION_REFRESH`, so users disabled there lose access *(opt-in)*

### Changed

- 🚪 End the IdP session on OIDC sign-out, through the IdP's `end_session_endpoint`
- 🚫 Tell OIDC access denials apart from failed sign-ins, and offer "Sign in as a different user" when denied
- 🎨 Make ws-cli output pipe-safe and consistent across every command *(#799)*
- 📄 Keep the startup console colored and write `workspace.log` as plain text *(#799)*
- 🐚 Run startup scripts with the terminal's zsh environment *(#782)*
- ⚡️ Open new terminals faster by loading `fzf-history` settings on the first search
- 🔥 Drop the `yarn` plugin, and its `y` alias, from the default `WS_ZSH_PLUGINS`
- 🔒️ Refuse changed SSH host keys outside private networks *(#801)*
- ⚡️ Expire idle SSH control connections after 10 minutes and detect dead hosts *(#801)*

### Dependencies

- 🔼 Bump VS Code to 1.144.0 *(ws-server#35, ws-server#36)*
- ⬆️ Bump http-proxy-3 to 2.0.1 *(ws-server#34)*
- ⬆️ Sweep Renovate updates, including uv 0.13 and the Kubernetes Python client 37 *(#800)*
- ⬆️ Bump Node.js to 24.22.2 and sweep Renovate updates, including Go 1.27.3 and Rust 1.99.1 *(#801)*

### Fixed

- 🔒 Stop forwarding the workspace session cookies to forwarded ports on websocket upgrades *(ws-server#34)*
- 🧩 Load TypeScript server plugin extensions on the workspace host *(ws-server#35)*
- 📜 Fix `ws logs` filtering with `--level`, `--tail` and `--follow` *(#799)*
- ⏱️ Time out `ws info extensions` instead of hanging
- 🏠 Own `~/.ws` for `kloud` when it is a mounted volume *(#782)*
- 🧷 Render a `&` in `WS_AUTH_OIDC_FORBIDDEN_MESSAGE` literally

## [0.5.2] — 2026-10-07

### Breaking

- ✂️ Separate `WS_SERVER_PROXY_DOMAIN` and `WS_SERVER_SSL_HOSTS` entries with spaces only; commas no longer split
- 📦 Drop the gh, cloudflared, hashicorp and jfrog apt sources; install those tools through their features

### Added

- 🐍 Build `pet` from source for the Python extensions

### Changed

- 🔗 Resolve forwarded-port links from the host the editor is viewed at; terminals no longer get `VSCODE_PROXY_URI`
- 🧰 Install the vendor-apt CLIs from static release binaries
- 🚚 Fetch `sops` and `talos` from the `<name>/<arch>` store path
- 👷 Build each image once: promote the tested PR image to `:dev`, release on native arm64 *(#780)*

### Dependencies

- ⬆️ Sweep Renovate dependency updates *(#778)*

### Fixed

- 💪 Ship arm64-native `kube-linter` and `starship`; earlier arm64 images had wrong-arch builds *(#781)*
- 🍪 Scope OIDC cookie domains the way ws-server parses proxy domains *(#779)*
- 🔐 Fix startup feature installs and `WS_NPM_ADDITIONAL_PACKAGES` failing TLS behind a custom root CA *(#777)*
- 🤖 Point Renovate at the features.d playbook pins

## [0.5.1] — 2026-10-05

### Dependencies

- 🤖 Bump claude-code to 2.1.289
- 🐍 Bump uv to 0.12.23 and ruff to 0.16.10
- 🐹 Build on Go 1.27.1
- 📦 Bump pnpm to 11.28.4
- 🐳 Bump docker compose to 5.6.0 and the docker Python SDK to 7.2.0
- ☸️ Bump helm to 4.3.0 and the kubernetes.core collection to 6.6.0
- 🔎 Bump fzf to 0.74.4
- 📋 Bump go-task to 3.54.0
- ⚡ Bump ws-cli to Go 1.27.1 and its latest modules

## [0.5.0] — 2026-10-05

### Breaking

- 🚚 Move editor settings and extensions to `~/.local/share/ws-server/`; existing volumes are not migrated
- 🛒 Read the extension gallery from the `WS_MARKETPLACE_*` variables; `EXTENSIONS_GALLERY` is ignored
- 🗑️ Remove `/etc/workspace/config.yaml`; the editor is configured through `WS_*` variables only
- 🔐 Remove `WS_SERVER_SSL_ROOT`; self-signed certificates are minted in memory
- 🔤 Remove `ws serve font`; install fonts from their upstream projects

### Added

- 🆙 Ship VS Code 1.140.0
- 🎨 Rebrand the editor and docs with the Kloud Workspace icons
- 🚪 Add a Sign out action to the editor, overridable via `WS_EDITOR_LOGOUT_URL`
- 📁 Add `WS_EDITOR_DISABLE_FILE_DOWNLOADS` and `WS_EDITOR_DISABLE_FILE_UPLOADS`
- 🐞 Enable .NET debugging + revive terminal-link remap on the live workbench bundle *(#735)*
- 🌱 Seed files from a durable source directory on startup *(#727)*
- 📡 Add editor-state IPC routes + ws-cli editor; rewire open/openn
- ⌨️ Add ws completion via compdef ws=ws-cli
- 🤖 Agent-consumable documentation: `llms.txt`, `llms-full.txt`, per-page raw Markdown, and AI-crawler hints

### Changed

- 🌐 Treat a leading `*.` in `WS_SERVER_PROXY_DOMAIN` as the bare suffix instead of rejecting it
- 🔖 Single-source the workspace version through manifest.json
- 🫙 Swap to the `ws-cli` seed engine, retire the `vault` + seed tier *(#728)*
- 👷 Adopt shared ws-meta CI actions for changelog + PR emoji check
- 📜 Propagate CHANGELOG.md to ws-meta for the public surface *(#723)*

### Dependencies

- 🐍 Bump pylint to 4.1.2
- 🔑 Bump ansible-lint to 26.9.0 and op to 2.40.0
- 🧰 Bump deps: setup-node v6, claude-code, delve, uv, starship
- ⚡ Bump ws-cli to 0.0.69
- ⚡ Bump ws-cli to 0.0.68
- 📦 Bump claude-code, uv, pnpm, ruff
- 🐧 Bump base-image v0.1.2 (Debian 13.5) & ws-cli v0.0.65

### Fixed

- 🐳 Skip dockerd when CAP_NET_ADMIN is missing instead of restart-looping
- 🔗 Make `file://` terminal links clickable in browser *(#725)*

### Removed

- ✂️ Remove the `openn` alias

### Security

- 🛡️ Trust custom CAs in git, cargo & aws via CA-bundle env vars
- 🐋 Install `docker compose`/`buildx` from upstream releases *(#724)*

## [0.4.0] — 2026-06-23

### Breaking

- 💥 Reject wildcard proxy domains instead of silently stripping the `*.` prefix
- 💥 Move shell/REPL history to `~/.ws/history`; history at the previous paths is not migrated *(#704)*

### Added

- ✨ dotnet: Debian 13 trixie + selectable version bands (8.0/9.0/10.0)
- ✨ Install additional pip packages and uv tools via env vars *(#703)*
- ✨ Install additional npm packages via `WS_NPM_ADDITIONAL_PACKAGES`
- ✨ Run `cloudflared` as a supervised s6 tunnel daemon *(#700)*
- ✨ Skip feature-install sections via `--skip-*` flags *(#698)*
- ✨ Enable built-in Markdown features and markdownlint parity *(#697)*
- ✨ Add user feature playbooks under `~/.ws/features.d` *(#696)*
- ✨ Query `show env` by canonical dotted keys, retire WS_* query form *(#693)*
- ✨ Enforce WS_* value validation via declared patterns
- ✨ Retire common.sh env wrappers into `ws-cli show env`
- ✨ Add in-workspace OIDC auth via oauth2-proxy *(#690)*
- ✨ Add fonts.yaml manifest and render to fonts.sh *(#683)*

### Changed

- 🏗️ Automate release tagging and changelog from a WS_VERSION literal *(#722)*
- ♻️ dotnet: DRY the version var, trim zshenv comments
- 🚚 Move shell/REPL history to `~/.ws/history` and consolidate env into `zshenv` *(#704)*
- ♻️ Extract `github_binary` role task and sweep feature playbooks *(#701)*
- 🚚 Replace `dumb-init` with `s6-overlay` v3 daemon supervision *(#699)*
- 🏗️ Audit image build: isolate code-server into a cache-stable stage *(#695)*
- 🏗️ Audit dependency manifest: sudo PATH parity + Renovate hygiene *(#694)*
- 🚀 Swap jedi for pyrefly LSP *(#689)*

### Fixed

- 🐛 Fixed renovate syntax
- 🐛 Own proxy-domain {{port}} prefix in startup, reject wildcards

## [0.3.0] — 2026-06-01

### Added

- ✨ Add a `--target` flag to `ws-cli logs` for the metrics and `dockerd` components
- ✨ Add the `ripgrep` fast recursive search tool
- ✨ Add the `tshark` terminal network-protocol analyzer
- ✨ Add GitHub authentication support
- ✨ Bundle the `syft`, `grype`, `dive`, and `osv-scanner` SBOM and vulnerability tools as an `image-extras` feature
- ✨ Add a `version` option to the `cpp` feature and support offline installation
- ✨ Add a `WS_APT_DISABLE_RESTRICTIONS` toggle

### Changed

- 🏗️ Slim the dev image and install `pnpm` from npm
- 🏗️ Render `extensions.sh` from a new `extensions.yaml` manifest
- 🏗️ Harden the `~/.ws/` convention: add `ca.d/` and drop the override environment variables
- 🏗️ Resolve the pip and npm registries from the environment or user config
- 🏗️ Add a drift-safe APT resolver for `ws-feature-store` drift
- 🏗️ Route additional APT installs through a feature playbook
- 🚚 Move `dive` to an opt-in feature
- ♻️ Migrate secret-shaped and path-shaped `WS_*` variables to the `secret: true` and `type: path` schema flags
- ♻️ Read every `WS_*` variable through `ws-cli show env`, dropping `check_env_set` and `resolve_secret`
- 🏗️ Add `server.ssl_root` and an absolute `secrets.vault` default

### Removed

- 🔥 Trim dead-weight bundled assets from the VSCode extensions

### Fixed

- 🐛 Fix a prompt-hide regression and harden the zsh shell-init layer
- 🐛 Harden the workspace startup scripts for first boot
- 🐛 Fix the Claude statusline ahead/behind icons to match starship
- 🐛 Fix web-font loading and cache the static assets
- 🐛 Rename `server.root_dir` to `server.root` to match the runtime environment variable
- 🐛 Stamp debug "Skipped" lines from the `common.sh` environment helpers

### Security

- 🔒 Deny CNI plugins by default

### Dependencies

- ⬆️ Bump the `base-image` to `v0.1.1`
- ⬆️ Bump `ws-cli`
- ⬆️ Bump `ansible-core` to `v2.21.0`

## [0.2.1] — 2026-05-05

### Dependencies

- ⬆️ Bump `kubectl`

## [0.2.0] — 2026-04-27

### Added

- ✨ Add the GitLab CLI
- ✨ Add the `claude-code` CLI
- ✨ Add the `bun` JavaScript runtime as a feature
- ✨ Add a `notify` endpoint to the IPC interface
- ✨ Add an opt-in open-code (`oc`) environment
- ✨ Support a custom `.ws` configuration directory

### Changed

- 🚚 Move `oc` into a feature
- 🚚 Migrate to `uv` for Python package management
- 🚚 Move delimited parsing to the `dilimit` helper
- 🏗️ Source features from `ws-feature-store`
- 🏗️ Package build artifacts as well

### Fixed

- 🐛 Fix `fzf` history search

### Dependencies

- ⬆️ Update Helm to v4
