package env

envs: ai: {
	name:      "AI"
	reference: "/ai/mcp"
	properties: {
		mcp_allow_write: {
			anchor:      "allow-tools-that-act-on-the-workspace"
			type:        "boolean"
			since:       "0.6.2"
			description: "Enables the MCP tools that act on the workspace."
			longDescription: """
				When `true`, `ws-cli serve mcp` also serves the tools that change
				the workspace *(open a file in the editor, apply a template)*.

				When unset, only the read-only tools are served.
				"""
		}
		mcp_tools: {
			anchor:      "narrow-the-tool-list"
			type:        "list"
			default:     "*"
			delimiter:   ","
			since:       "0.6.2"
			example:     "info,show_env,editor"
			description: "Comma-separated list of MCP tools to serve."
			longDescription: """
				Accepts a **comma-delimited** list of tool groups and tool names
				*(`show_env`)*.

				**Available groups:**

				| Group      | Description                                  |
				| ---------- | -------------------------------------------- |
				| `editor`   | Editor diagnostics, open tabs and selection  |
				| `feature`  | Available features and the feature store     |
				| `info`     | Version, uptime, metrics and extensions      |
				| `logs`     | Workspace logs                               |
				| `port`     | Listening ports and which are public         |
				| `seed`     | Seed destinations                            |
				| `show`     | Settings, IP addresses and locations         |
				| `template` | Configuration templates                      |

				When unset or `*`, all tools are served. An entry that names no
				group or tool is ignored, and the tools that act on the workspace
				also need `WS_AI_MCP_ALLOW_WRITE`.
				"""
		}
	}
}

envs: apt: {
	name:      "APT"
	reference: "/tools/apt"
	properties: {
		additional_gpg_keys: {
			anchor:      "add-their-gpg-keys"
			type:        "list"
			since:       "0.0.1"
			scope:       "org"
			example:     "name1:keys.example.com/key1.asc name2:keys.example.com/key2.gpg"
			description: "List of trusted GPG pairs."
			longDescription: """
				Accepts a **space-delimited** list of `name:url` pairs installed to
				`/etc/apt/keyrings`.

				The key file is downloaded and saved as `/etc/apt/keyrings/<name>.gpg`.
				If you list more than one URL, separate them with **spaces**.
				"""
		}
		additional_insecure_gpg_keys: {
			anchor:      "add-their-gpg-keys"
			type:        "list"
			scope:       "org"
			since:       "0.1.0"
			example:     "name1:http://keys.example.com/key1.asc name2:https://untrusted.com/key2.gpg"
			description: "List of trusted GPG pairs *(HTTP or insecure HTTPS)*."
			longDescription: """
				Accepts a **space-delimited** list of `name:url` pairs installed to
				`/etc/apt/keyrings`.

				Supports both HTTP and HTTPS URLs. For HTTPS URLs, certificate
				validation is bypassed using insecure connections.

				The key file is downloaded and saved as `/etc/apt/keyrings/<name>.gpg`.
				If you list more than one URL, separate them with **spaces**.

				**Use only in fully trusted network environments.**
				"""
		}
		additional_packages: {
			anchor:      "install-packages"
			type:        "list"
			since:       "0.0.1"
			example:     "cmake nano"
			description: "Additional APT packages installed during startup."
			longDescription: """
				Accepts a **space-delimited** package list.
				"""
		}
		additional_repos: {
			anchor:      "add-repositories"
			type:        "list"
			since:       "0.0.1"
			delimiter:   ";"
			scope:       "org"
			pattern:     #"[a-zA-Z0-9 ./:_=~+[\]-]+"#
			example:     "deb http://one.test trixie main; deb http://two.test trixie main"
			description: "Appends additional repository lines to `/etc/apt/sources.list`."
			longDescription: """
				Accepts a **semicolon-delimited** list of full `deb` entries.

				Each entry is copied as is, you're responsible for correct suite
				*(`trixie`)* and component names *(`main`, `contrib`, ...)*.
				"""
		}
		disable_repos: {
			anchor:      "disable-repositories"
			type:        "list"
			example:     "debian additional"
			description: "Disables specified APT repositories or all repositories."
			scope:       "org"
			since:       "0.0.22"
			longDescription: """
				This is useful when you rely exclusively on a private mirror.

				Accepts either:
				- A **space-delimited** list of repository names *(`debian`, `additional`)*.
				- A boolean `true` or `*` value to disable all repositories.
				"""
		}
		disable_restrictions: {
			anchor:      "restricted-packages"
			type:        "list"
			scope:       "org"
			since:       "0.3.0"
			example:     "x11 mail"
			description: "Disables specified APT install restrictions or all restrictions."
			longDescription: """
				The workspace ships with a set of preference files that block
				GUI/desktop and other packages that have no use inside a headless
				container *(`x11`, `desktop`, `mail`, `printing`, `daemons`,
				`cni`, `obsolete`)*.

				Accepts either:
				- A **space-delimited** list of restriction names.
				- A boolean `true` or `*` value to disable all restrictions.
				"""
		}
		override_restrictions: {
			anchor:      "override-for-a-single-install"
			type:        "boolean"
			scope:       "org"
			since:       "0.3.0"
			example:     "true"
			description: "Temporarily lifts all APT install restrictions for `additional_packages`."
			longDescription: """
				Distinct from `disable_restrictions`, which **permanently** lifts
				restrictions at startup. This flag applies **only** to the
				`additional_packages` install step: every active
				`/etc/apt/preferences.d/99-deny-*` pin is renamed to `.disabled`
				immediately before the install and restored when it completes
				*(including on failure)*.

				Set to `true` when an entry in `additional_packages` is blocked by
				a shipped restriction and a permanent lift is undesirable.
				"""
		}
		update_cache: {
			anchor:      "update-the-package-lists"
			type:        "boolean"
			since:       "0.0.20"
			description: "Runs `apt-get update` when a new container starts, before `WS_APT_ADDITIONAL_PACKAGES` installs."
		}
	}
}

envs: auth: {
	reference: "/editor/authentication"
	properties: {
		disable_sudo: {
			reference:   null
			type:        "boolean"
			scope:       "project"
			since:       "0.0.2"
			description: "Disables password-less `sudo`."
		}
		github_token: {
			reference:   "/tools/github-cli"
			anchor:      "sign-in-with-a-token"
			type:        "string"
			secret:      true
			since:       "0.3.0"
			example:     "ghp_xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
			description: "GitHub personal access token for the workspace and `gh`."
			longDescription: """
				Authenticates the workspace's GitHub provider and, when the
				opt-in `gh` feature is installed, runs `gh auth login --with-token`.
				Terminal `git` HTTPS auth is not wired, use SSH or a credential
				helper.

				**Resolution chain:**

				1. Env literal: `WS_AUTH_GITHUB_TOKEN=ghp_...`.
				2. `file:` env value: `WS_AUTH_GITHUB_TOKEN=file:/path/to/token`.
				3. Convention default: file mounted at
				   `/run/secrets/workspace/auth/github_token`.
				4. Schema default *(unset)*.
				"""
		}
		mode: {
			anchor:      "oidc-authentication"
			type:        "string"
			default:     "password"
			scope:       "platform"
			since:       "0.4.0"
			example:     "oidc"
			description: "Web authentication mode, either `password` or `oidc`."
			longDescription: """
				- `password` *(default)*: the editor's built-in password login via
				  `WS_AUTH_PASSWORD` / `WS_AUTH_PASSWORD_HASHED`.
				- `oidc`: the editor signs users in with OpenID Connect on
				  `WS_SERVER_PORT`. Requires `WS_AUTH_OIDC_ISSUER`,
				  `WS_AUTH_OIDC_CLIENT_ID`, `WS_AUTH_OIDC_CLIENT_SECRET` and
				  `WS_AUTH_OIDC_ALLOWED_EMAILS`, and refuses to start without them
				  or alongside a password.

				Any other value is treated as `password`.
				"""
		}
		oidc_allowed_emails: {
			anchor:      "oidc-authentication"
			type:        "list"
			scope:       "platform"
			since:       "0.4.0"
			example:     "alice@corp.com *@team.corp.com"
			description: "Emails and `sub:` IDs allowed to sign in with OIDC."
			longDescription: """
				A **space-delimited** list of addresses, `*@domain` and `sub:<value>`
				entries, mixed freely. Addresses and `*@domain` entries match the
				IdP's `email` claim case-insensitively; a `sub:<value>` entry admits
				the user whose ID token `sub` claim equals `<value>` exactly
				*(case-sensitive)*. A list of only `sub:` entries needs no `email`
				claim. Required when `WS_AUTH_MODE=oidc`; any other entry refuses
				start.
				"""
		}
		oidc_client_id: {
			anchor:      "oidc-authentication"
			type:        "string"
			scope:       "platform"
			since:       "0.4.0"
			example:     "workspace"
			description: "OIDC client ID. Required when `WS_AUTH_MODE=oidc`."
		}
		oidc_client_secret: {
			anchor:      "oidc-authentication"
			type:        "string"
			secret:      true
			scope:       "platform"
			since:       "0.4.0"
			description: "OIDC client secret. Required when `WS_AUTH_MODE=oidc`."
			longDescription: """
				Register the workspace with the IdP as a confidential client and
				supply its secret here, per deployment.

				**Resolution chain:**

				1. Env literal: `WS_AUTH_OIDC_CLIENT_SECRET=...`.
				2. `file:` env value: `WS_AUTH_OIDC_CLIENT_SECRET=file:/path/to/secret`.
				3. Convention default: file mounted at
				   `/run/secrets/workspace/auth/oidc_client_secret`.
				4. Schema default *(unset)*.
				"""
		}
		oidc_cookie_secret: {
			anchor:      "sessions"
			type:        "string"
			secret:      true
			scope:       "platform"
			since:       "0.4.0"
			description: "Secret that seals the OIDC session cookie."
			longDescription: """
				At least 16 bytes. When unset it is generated once under `~/.ws/state`,
				so sessions survive restarts and redeploys that keep that volume; set
				a shared value for several replicas. Only used when
				`WS_AUTH_MODE=oidc`.

				**Resolution chain:**

				1. Env literal: `WS_AUTH_OIDC_COOKIE_SECRET=...`.
				2. `file:` env value: `WS_AUTH_OIDC_COOKIE_SECRET=file:/path/to/secret`.
				3. Convention default: file mounted at
				   `/run/secrets/workspace/auth/oidc_cookie_secret`.
				4. Generated and persisted *(unset)*.
				"""
		}
		oidc_issuer: {
			anchor:      "oidc-authentication"
			type:        "string"
			scope:       "platform"
			since:       "0.4.0"
			example:     "https://idp.example.com"
			description: "OIDC issuer URL. Required when `WS_AUTH_MODE=oidc`."
			longDescription: """
				The OpenID Connect issuer *(discovery base URL)*. For Active Directory,
				point at an OIDC-fronting issuer *(Entra ID, Keycloak, dex)* rather than
				raw LDAP.
				"""
		}
		oidc_redirect_url: {
			anchor:      "registering-the-workspace"
			type:        "list"
			scope:       "platform"
			since:       "0.4.0"
			example:     "https://ws.example.com/oauth2/callback https://ws.other.dev/oauth2/callback"
			description: "OIDC callback URLs, one per domain."
			longDescription: """
				A **space-delimited** list of `https://<host>/oauth2/callback` URLs.
				Each sign-in uses the entry on its host, else one in the same proxy
				domain, else a lone entry; unset, the callback is derived from the
				request host. Only used when `WS_AUTH_MODE=oidc`.
				"""
		}
		oidc_scopes: {
			anchor:      "registering-the-workspace"
			type:        "list"
			default:     "openid email profile"
			scope:       "platform"
			since:       "0.4.0"
			example:     "openid email profile"
			description: "OAuth scopes requested at login."
			longDescription: """
				A **space-delimited** scope list requested from the IdP; `openid` is
				added when missing. Only used when `WS_AUTH_MODE=oidc`.
				"""
		}
		password: {
			anchor:      "password-authentication"
			type:        "string"
			secret:      true
			scope:       "platform"
			since:       "0.0.20"
			example:     "super_duper_secret"
			description: "Plaintext password for web login."
			longDescription: """
				Use only in ephemeral or local environments, never in shared or
				production deployments.

				**Resolution chain:**

				1. Env literal: `WS_AUTH_PASSWORD=mySecret`.
				2. `file:` env value: `WS_AUTH_PASSWORD=file:/path/to/password`.
				3. Convention default: file mounted at
				   `/run/secrets/workspace/auth/password`.
				4. Schema default *(unset)*.

				`WS_AUTH_PASSWORD_HASHED` takes precedence over this when both
				resolve to a non-empty value.
				"""
		}
		password_hashed: {
			anchor:      "password-authentication"
			type:        "string"
			secret:      true
			scope:       "platform"
			since:       "0.0.20"
			example:     "$argon2i$v=19$m=4096,t=3,p=1$...$..."
			description: "Argon2 hash used for web login."
			longDescription: """
				Takes precedence over plaintext password when both are set.

				**Resolution chain:**

				1. Env literal: `WS_AUTH_PASSWORD_HASHED=<argon2-hash>`.
				2. `file:` env value: `WS_AUTH_PASSWORD_HASHED=file:/path/to/hash`.
				3. Convention default: file mounted at
				   `/run/secrets/workspace/auth/password_hashed`.
				4. Schema default *(unset)*.
				"""
		}
		session_max_ttl: {
			anchor:      "password-sessions"
			type:        "integer"
			default:     604800
			scope:       "platform"
			since:       "0.6.2"
			description: "Longest a password session lasts *(seconds)* from sign-in, however active."
			longDescription: """
				A password session renews while in use, so without a cap a copied
				session cookie that stays in use never expires. Past this many
				seconds after sign-in the password is asked for again. A missing
				or malformed value falls back to the default.
				"""
		}
		session_ttl: {
			anchor:      "password-sessions"
			type:        "integer"
			default:     86400
			scope:       "platform"
			since:       "0.5.0"
			description: "Lifetime *(seconds)* of an authenticated web session."
			longDescription: """
				A password session renews on each authenticated request, so an
				actively-used session never drops, up to `WS_AUTH_SESSION_MAX_TTL`
				after sign-in. An OIDC session ends this long after sign-in and
				signs in again silently while the IdP session lasts. A missing or
				malformed value falls back to the default.
				"""
		}
	}
}

envs: ca: {
	name:      "Enterprise CA"
	reference: "/settings/tls"
	properties: {
		additional_cert_endpoints: {
			anchor:      "download-from-an-https-endpoint"
			type:        "list"
			scope:       "org"
			since:       "0.0.20"
			example:     "https://corp.com/ca.pem https://alt.com/root.crt"
			description: "URLs of additional CA certificates to trust *(HTTPS only)*."
			longDescription: """
				Accepts a **space-delimited** URL list pointing to a PEM-encoded
				certificate. Only HTTPS URLs are supported for secure certificate
				retrieval.
				"""
		}
		additional_cert_insecure_endpoints: {
			anchor:      "download-from-an-insecure-endpoint"
			type:        "list"
			scope:       "org"
			since:       "0.0.22"
			example:     "http://corp.com/ca.pem https://untrusted.com/root.crt"
			description: "URLs of additional CA certificates to trust *(HTTP or insecure HTTPS)*."
			longDescription: """
				Accepts a **space-delimited** URL list pointing to a PEM-encoded
				certificate. Supports both HTTP and HTTPS URLs. For HTTPS URLs,
				certificate validation is bypassed using insecure connections.

				**Use only in fully trusted network environments.**
				"""
		}
	}
}

envs: claude: {
	reference: "/ai/claude-code"
	properties: {
		statusline_hide: {
			type:        "boolean"
			since:       "0.8.0"
			description: "Hides the Claude Code statusline."
		}
		statusline_hide_context_bar: {
			anchor:      "statusline"
			type:        "boolean"
			since:       "0.2.0"
			description: "Hides the context usage bar in the Claude statusline."
		}
		statusline_hide_git: {
			anchor:      "statusline"
			type:        "boolean"
			since:       "0.2.0"
			description: "Hides git branch and status in the Claude statusline."
		}
		statusline_hide_lines_changed: {
			anchor:      "statusline"
			type:        "boolean"
			since:       "0.2.0"
			description: "Hides lines added/removed in the Claude statusline."
		}
		statusline_hide_model: {
			anchor:      "statusline"
			type:        "boolean"
			since:       "0.2.0"
			description: "Hides the model name in the Claude statusline."
		}
		statusline_script: {
			anchor:      "statusline"
			type:        "path"
			default:     "/etc/claude-code/statusline.zsh"
			since:       "0.2.0"
			description: "Path to the statusline script."
		}
		statusline_shell: {
			anchor:      "statusline"
			type:        "string"
			default:     "zsh"
			since:       "0.2.0"
			description: "Shell used to execute the statusline script."
		}
	}
}

envs: cloudflared: {
	reference: "/tools/cloudflared"
	properties: {
		tunnel_token: {
			anchor:      "running-a-tunnel"
			type:        "string"
			secret:      true
			scope:       "org"
			since:       "0.4.0"
			description: "Cloudflare tunnel connector token."
			longDescription: """
				Connector credential for a remotely-managed *(dashboard or API
				created)* Cloudflare named tunnel. When set, and the opt-in
				`cloudflared` feature is installed, the tunnel starts automatically
				under s6 supervision *(`cloudflared tunnel --no-autoupdate run`)* and
				restarts on death. When unset, the tunnel stays dormant. Never baked
				or shared, provide it per deployment via the resolution chain below.

				**Resolution chain:**

				1. Env literal: `WS_CLOUDFLARED_TUNNEL_TOKEN=...`.
				2. `file:` env value: `WS_CLOUDFLARED_TUNNEL_TOKEN=file:/path/to/token`.
				3. Convention default: file mounted at
				   `/run/secrets/workspace/cloudflared/tunnel_token`.
				4. Schema default *(unset)*.
				"""
		}
	}
}

envs: docker: {
	reference: "/tools/docker"
	properties: {
		daemon_args: {
			anchor:      "daemon-options"
			type:        "string"
			scope:       "project"
			since:       "0.6.2"
			example:     "--mtu=1400 --registry-mirror=https://mirror.gcr.io"
			description: "Extra arguments appended to the in-container `dockerd`."
			longDescription: """
				Words are split on whitespace, newlines included, so one argument
				cannot contain a space. Any option `dockerd --validate` rejects (an
				unknown flag, or one also set in `WS_DOCKER_DAEMON_CONFIG`) logs one
				error and leaves the daemon down.
				"""
		}
		daemon_config: {
			anchor:      "daemon-options"
			type:        "string"
			scope:       "project"
			since:       "0.6.2"
			example:     #"{"mtu": 1400}"#
			description: "JSON object written to `/etc/docker/daemon.json` before `dockerd` starts."
			longDescription: """
				Replaces any existing `/etc/docker/daemon.json`; a value that is not
				exactly one JSON object is ignored with a warning. Any option
				`dockerd --validate` rejects (an unknown key, or one also set in
				`WS_DOCKER_DAEMON_ARGS`) logs one error and leaves the daemon down.
				"""
		}
		enable_client: {
			anchor:      "enable-docker"
			type:        "boolean"
			since:       "0.0.20"
			description: "Enables Docker inside the container."
		}
		memory_headroom: {
			anchor:      "memory-limit"
			type:        "string"
			default:     "10%"
			scope:       "project"
			since:       "0.7.0"
			example:     "1Gi"
			description: "Memory kept for the workspace when the container has a memory limit."
			longDescription: """
				The in-container `dockerd` puts its containers under a memory ceiling
				of the container's limit less this headroom, so an inner container
				that runs out of memory is killed alone instead of taking the
				workspace with it. Accepts a percentage of the limit (`10%`, never
				less than 512 MiB), a size in binary units (`1Gi`, `512Mi`), or
				`none` to set no ceiling. An invalid value logs one warning and
				uses the default. Without a memory limit nothing is set.
				"""
		}
	}
}

envs: editor: {
	reference: "/editor/settings"
	properties: {
		additional_vs_extensions: {
			reference:   "/editor/extensions"
			anchor:      "install-at-boot"
			type:        "list"
			since:       "0.0.20"
			example:     "dbaeumer.vscode-eslint esbenp.prettier-vscode"
			description: "Installs these Marketplace extension IDs at startup."
			longDescription: """
				Accepts a **space-delimited** list of extensions.
				"""
		}
		comments_disable_font: {
			reference:   "/editor/theme-and-fonts"
			anchor:      "opting-out"
			type:        "boolean"
			since:       "0.0.20"
			description: "Disables the custom font used for code comments."
		}
		disable_file_downloads: {
			anchor:      "file-transfers"
			type:        "boolean"
			scope:       "project"
			since:       "0.5.0"
			description: "Disables downloading files from the editor to the browser."
			longDescription: """
				Hides the Explorer's `Download…` action and refuses `ws editor download`. It does not
				stop the editor from serving workspace files to the browser, so it is not a data-loss
				control.
				"""
		}
		disable_file_uploads: {
			anchor:      "file-transfers"
			type:        "boolean"
			scope:       "project"
			since:       "0.5.0"
			description: "Disables uploading files from the browser into the editor."
		}
		logout_url: {
			reference:   "/editor/authentication"
			anchor:      "signing-out"
			type:        "string"
			scope:       "org"
			since:       "0.5.0"
			example:     "/logout"
			description: "Overrides the URL the in-IDE sign-out action navigates to."
			longDescription: """
				The editor shows a **Sign out** action *(Command Palette and Home menu)*
				only when a logout URL is known. It is derived automatically and needs
				no configuration:

				- `WS_AUTH_MODE=oidc`: `/logout`, which also ends the IdP session
				  when the IdP advertises an `end_session_endpoint`.
				- `WS_AUTH_MODE=password`: `/logout`, but only when a password is
				  actually configured, an auth-less workspace shows no sign-out
				  action rather than a dead one.

				Set this to override the derived value. A relative path is resolved by
				the browser against the current origin, so it keeps working behind a
				proxy domain or base path; an absolute URL is used verbatim.
				"""
		}
		scrollbar_size: {
			anchor:      "scrollbar-size"
			type:        "string"
			default:     "2px"
			since:       "0.0.21"
			description: "Editor's scrollbar size."
			longDescription: """
				You may pass either a bare number *(`6`, becomes `6px`)* or
				the full CSS value with the `px` suffix *(i.e. `6px`)*.
				"""
		}
		settings_merge: {
			anchor:      "available-variables"
			type:        "string"
			since:       "0.1.2"
			description: "JSON object to deep merge into VSCode `settings.json`."
			longDescription: """
				Values are merged recursively, existing settings not specified are preserved.

				For large configs, use `WS_EDITOR_SETTINGS_MERGE_FILE`.
				"""
			example: #"{"editor.fontSize": 16, "[python]": {"editor.tabSize": 4}}"#
		}
		settings_merge_file: {
			anchor:      "available-variables"
			type:        "path"
			since:       "0.1.2"
			description: "Path to a JSON file to deep merge into VSCode `settings.json`."
			longDescription: """
				Alternative to `WS_EDITOR_SETTINGS_MERGE` for larger configurations.
				"""
			example: "/workspace/.settings-override.json"
		}
		settings_override: {
			anchor:      "available-variables"
			type:        "string"
			since:       "0.1.2"
			description: "JSON object to completely replace VSCode settings.json."
			longDescription: """
				**WARNING:** Removes all of Kloud Workspace's default user settings,
				including the theme and fonts.

				Use `WS_EDITOR_SETTINGS_MERGE` for partial updates.
				"""
			example: #"{"editor.fontSize": 16}"#
		}
		settings_override_file: {
			anchor:      "available-variables"
			type:        "path"
			since:       "0.1.2"
			description: "Path to a JSON file to completely replace VSCode `settings.json`."
			longDescription: """
				Alternative to `WS_EDITOR_SETTINGS_OVERRIDE` for larger configurations.
				"""
			example: "/workspace/.settings.json"
		}
		trusted_domains: {
			anchor:      "trusted-link-domains"
			type:        "list"
			delimiter:   ","
			pattern:     "[a-zA-Z0-9.:/_~?#=&%+-]+"
			scope:       "project"
			since:       "0.2.0"
			example:     "https://github.com,https://stackoverflow.com"
			description: "Comma-separated list of trusted domains that bypass link confirmation prompts."
			longDescription: """
				When a link matching one of these domains is clicked in the editor,
				it opens directly in the browser without prompting for user
				confirmation.

				Accepts a **comma-delimited** list of domain URL patterns.

				The editor ships with `https://open-vsx.org` trusted by default
				*(via `product.json`)*; entries from this variable are added on top.
				"""
		}
	}
}

envs: features: {
	reference: "/tools/features"
	properties: {
		additional_features: {
			anchor:      "install-at-boot"
			type:        "list"
			since:       "0.0.20"
			example:     "dotnet jupyter"
			description: "Installs additional features when a new container starts."
			longDescription: """
				Accepts a **space-delimited** list of features.
				"""
		}
		dir: {
			anchor:      "features-directory"
			type:        "path"
			default:     "/usr/share/workspace/features.d"
			scope:       "project"
			since:       "0.0.20"
			description: "Directory path where additional features are located."
			longDescription: """
				Specify the full path to the directory containing the features
				to be loaded or referenced at startup.
				"""
		}
		store_allow_fallback: {
			reference:   "/tools/feature-store"
			anchor:      "drift-resolution"
			type:        "boolean"
			scope:       "org"
			since:       "0.3.0"
			description: "Allow upstream Debian fallback on older-drift detection."
			longDescription: """
				When the ws-feature-store serves a package strictly older than what
				the workspace already has installed, or cannot satisfy the install,
				opt into temporarily re-enabling `debian.sources` for this install.
				Only effective when `WS_APT_DISABLE_REPOS` covers `debian`. In
				air-gapped deployments *(no path to `deb.debian.org`)* this knob has
				no effect, the install proceeds via the per-install Pin fragment
				regardless.
				"""
		}
		store_url: {
			reference:   "/tools/feature-store"
			anchor:      "point-the-workspace-at-it"
			type:        "string"
			scope:       "org"
			since:       "0.2.0"
			example:     "http://feature-store.local:8080"
			description: "URL of a ws-feature-store instance used as a local mirror."
			longDescription: """
				When set, workspace features that require third-party APT repositories
				*(e.g. dotnet, gcloud, php, etc.)* will fetch packages from
				this URL instead of enabling individual vendor repositories.
				Features that install static binaries download them from the
				store's artifacts as well.
				"""
		}
	}
}

envs: git: {
	reference: "/tools/git"
	properties: {
		clear_notebook_output: {
			anchor:      "jupyter-notebook-outputs"
			type:        "boolean"
			since:       "0.0.22"
			description: "Clears outputs from Jupyter notebooks during git operations."
			longDescription: """
				When `true`, the git filter removes execution outputs and execution
				counts from `.ipynb` files when they are staged for commit.
				This helps keep repository history clean by excluding dynamic
				output data.
				"""
		}
		clone_repo: {
			anchor:      "environment-variables"
			type:        "string"
			since:       "0.0.20"
			example:     "https://github.com/example/repo.git"
			description: "Clones this repository into `${WS_SERVER_ROOT}` at startup."
			longDescription: """
				The clone happens only if the target directory is empty.
				Supports HTTPS and SSH URLs *(requires configured SSH keys)*.
				"""
		}
		credential_cache_timeout: {
			anchor:      "environment-variables"
			type:        "integer"
			default:     3600
			since:       "0.0.1"
			description: "Lifetime *(seconds)* of cached Git credentials."
			longDescription: """
				Providing a value of `-1` will set the cache timeout to 1
				year *(31536000 seconds)*.
				"""
		}
	}
}

envs: helm: {
	reference: "/tools/helm"
	properties: {
		preload_cache: {
			anchor:      "persisting-configurations"
			type:        "boolean"
			since:       "0.0.20"
			description: "Runs `helm repo update` when a new container starts."
		}
	}
}

envs: logging: {
	properties: {
		cloudflared_file: {
			type:        "string"
			default:     "cloudflared.log"
			description: "Log file for the Cloudflared tunnel."
			since:       "0.4.0"
		}
		dir: {
			type:        "path"
			default:     "/var/log/workspace"
			description: "Base directory for all workspace logs."
			since:       "0.0.21"
		}
		disable_console_output: {
			type:        "boolean"
			description: "Disable console logging."
			longDescription: """
				When `true`, console logging will not be redirected to
				`stdout/stderr`, however, logs will still be stored on disk at
				`"${WS_LOGGING_DIR}/${WS_LOGGING_MAIN_FILE}"`.
				"""
			scope: "org"
			since: "0.0.22"
		}
		docker_file: {
			type:        "string"
			default:     "dockerd.log"
			description: "Log file for the in-container Docker daemon."
			since:       "0.3.0"
		}
		main_file: {
			type:        "string"
			default:     "workspace.log"
			description: "Combined log file for `stdout` and `stderr`."
			since:       "0.0.21"
		}
		metrics_file: {
			type:        "string"
			default:     "metrics.log"
			description: "Log file for the metrics exporter."
			since:       "0.3.0"
		}
	}
}

envs: marketplace: {
	reference: "/editor/extensions"
	properties: {
		control_url: {
			anchor:      "self-hosted-open-vsx"
			type:        "string"
			scope:       "org"
			since:       "0.5.0"
			example:     "https://vsx.example.com/vscode/control"
			description: "URL of the gallery's extension control manifest *(`controlUrl`)*."
			longDescription: """
				The control manifest lists malicious and deprecated extensions. The
				baked Open VSX gallery has none, so leave this unset unless your
				gallery serves one.
				"""
		}
		extension_url_template: {
			anchor:      "self-hosted-open-vsx"
			type:        "string"
			scope:       "org"
			since:       "0.5.0"
			example:     "https://vsx.example.com/vscode/gallery/{publisher}/{name}/latest"
			description: "URL template for a single extension's latest metadata *(`extensionUrlTemplate`)*."
		}
		gallery: {
			anchor: "any-other-gallery"
			type:   "string"
			scope:  "org"
			since:  "0.5.0"
			example: """
				{
				  "serviceUrl": "https://vsx.example.com/vscode/gallery",
				  "itemUrl": "https://vsx.example.com/vscode/item"
				}

				"""
			description: "Replaces the whole extension gallery with a JSON object *(`extensionsGallery`)*."
			longDescription: """
				Use this for a gallery whose layout differs from Open VSX. The
				object replaces the baked Open VSX gallery; any per-key
				`WS_MARKETPLACE_*_URL` variable that is also set overrides its key.
				Malformed JSON is ignored and the baked gallery is kept.
				"""
		}
		item_url: {
			anchor:      "self-hosted-open-vsx"
			type:        "string"
			scope:       "org"
			since:       "0.5.0"
			example:     "https://vsx.example.com/vscode/item"
			description: "URL of the extension details page *(`itemUrl`)*."
		}
		resource_url_template: {
			anchor:      "self-hosted-open-vsx"
			type:        "string"
			scope:       "org"
			since:       "0.5.0"
			example:     "https://vsx.example.com/vscode/asset/{publisher}/{name}/{version}/Microsoft.VisualStudio.Code.WebResources/{path}"
			description: "URL template for an extension's web resources *(`resourceUrlTemplate`)*."
		}
		service_url: {
			anchor:      "self-hosted-open-vsx"
			type:        "string"
			scope:       "org"
			since:       "0.5.0"
			example:     "https://vsx.example.com/vscode/gallery"
			description: "URL of the gallery API used to search and install extensions *(`serviceUrl`)*."
		}
	}
}

envs: metrics: {
	reference: "/editor/metrics"
	properties: {
		collectors: {
			anchor:      "configuration"
			type:        "list"
			default:     "*"
			delimiter:   ","
			scope:       "platform"
			since:       "0.1.2"
			example:     "workspace,container.cpu,gpu"
			description: "Comma-separated list of metric collectors to enable."
			longDescription: """
				Accepts a **comma-delimited** list of collectors with dot-notation
				for granularity.

				**Available collectors:**

				| Collector              | Description                         |
				| ---------------------- | ----------------------------------- |
				| `workspace`            | All workspace metrics               |
				| `workspace.info`       | Workspace build info                |
				| `workspace.session`    | Session timestamp and uptime        |
				| `workspace.extensions` | Installed extensions count          |
				| `container`            | All container metrics               |
				| `container.cpu`        | CPU usage metrics                   |
				| `container.memory`     | Memory usage metrics                |
				| `container.fs`         | Filesystem usage metrics            |
				| `container.fd`         | File descriptor metrics             |
				| `container.pids`       | Process metrics                     |
				| `pressure`             | All pressure metrics                |
				| `pressure.cpu`         | CPU pressure metrics                |
				| `pressure.memory`      | Memory pressure metrics             |
				| `pressure.io`          | IO pressure metrics                 |
				| `network`              | Network metrics                     |
				| `sockets`              | Socket metrics                      |
				| `io`                   | IO metrics                          |
				| `gpu`                  | GPU metrics *(requires nvidia-smi)* |

				When unset or `*`, all collectors are enabled *(gpu, if available)*.
				"""
		}
		enable: {
			anchor:      "enabling-metrics"
			type:        "boolean"
			scope:       "platform"
			since:       "0.1.2"
			description: "Enables the Prometheus metrics exporter."
			longDescription: """
				When `true`, starts a metrics server that exposes Prometheus-compatible
				metrics at `/` on the configured port.

				Metrics include workspace info, session data, extensions count,
				and container resource usage *(CPU, memory, disk, file descriptors)*.
				"""
		}
		port: {
			anchor:      "configuration"
			type:        "integer"
			default:     9100
			scope:       "platform"
			since:       "0.1.2"
			description: "Port on which the metrics endpoint listens."
			longDescription: """
				The metrics server exposes a `/` endpoint on this port.
				Default port `9100` follows the `node_exporter` convention.
				"""
		}
	}
}

envs: nodejs: {
	name:      "Node.js"
	reference: "/tools/nodejs"
	properties: {
		additional_versions: {
			anchor:      "additional-nodejs-versions"
			type:        "list"
			since:       "0.8.0"
			example:     "22 24"
			description: "Additional Node.js major versions installed during startup."
			longDescription: """
				Accepts a **space-delimited** list of major versions. Each one runs
				as `node<major>` *(`node22`)* for every user, and `node` stays the
				baked default.
				"""
		}
	}
}

envs: npm: {
	name:      "npm"
	reference: "/tools/nodejs"
	properties: {
		additional_packages: {
			anchor:      "additional-global-packages"
			type:        "list"
			since:       "0.4.0"
			example:     "prettier@3.2.5 @angular/cli"
			description: "Additional global npm packages installed during startup."
			longDescription: """
				Accepts a **space-delimited** package list. Each entry is a full npm
				spec, so `@version` pins *(`prettier@3.2.5`)* and scoped packages
				*(`@angular/cli`)* are supported.
				"""
		}
		additional_packages_allow_scripts: {
			anchor:      "additional-global-packages"
			type:        "boolean"
			default:     true
			since:       "0.8.0"
			description: "Runs the install scripts of the packages listed in `WS_NPM_ADDITIONAL_PACKAGES`."
			longDescription: """
				npm 12 skips install scripts unless a package is allowed. Only the
				listed packages are allowed, never their dependencies.
				"""
		}
	}
}

envs: pip: {
	name:      "pip"
	reference: "/tools/python"
	properties: {
		additional_packages: {
			anchor:      "additional-packages-tools"
			type:        "list"
			since:       "0.4.0"
			example:     "httpx==0.27.0 rich"
			description: "Additional global Python packages installed during startup."
			longDescription: """
				Accepts a **space-delimited** package list. Each entry is a full pip
				spec, so `==` pins *(`httpx==0.27.0`)* and extras *(`rich[jupyter]`)*
				are supported. For installable CLI tools prefer
				`WS_UV_ADDITIONAL_TOOLS`.
				"""
		}
	}
}

envs: python: {
	name:      "Python"
	reference: "/tools/python"
	properties: {
		additional_versions: {
			anchor:      "additional-python-versions"
			type:        "list"
			since:       "0.8.0"
			example:     "3.12 3.13"
			description: "Additional Python versions installed during startup."
			longDescription: """
				Accepts a **space-delimited** list of minor versions. Each one runs
				as `python3.<minor>` *(`python3.12`)* for every user, and `python3`
				stays the baked default.
				"""
		}
	}
}

envs: secrets: {
	reference: "/settings/secrets"
	properties: {
		master_key: {
			anchor:      "master-key-lookup"
			type:        "string"
			secret:      true
			example:     "dGhpcyBpcyBhIHNlY3JldCBrZXkgZXhhbXBsZQ=="
			scope:       "platform"
			since:       "0.1.1"
			description: "Master encryption key for seed secrets."
			longDescription: """
				Used to encrypt and decrypt secrets projected by the seed engine.
				Can be provided as:

				- A base64-encoded string.
				- A plaintext string.

				**Resolution chain:**

				1. CLI `--master` flag *(if provided)*.
				2. Env literal: `WS_SECRETS_MASTER_KEY=<key>`.
				3. `file:` env value: `WS_SECRETS_MASTER_KEY=file:/path/to/key`.
				4. Convention default: file mounted at
				   `/run/secrets/workspace/secrets/master_key`.
				5. Schema default *(unset)*.
				"""
		}
	}
}

envs: seed: {
	reference: "/settings/seed"
	properties: {
		source: {
			anchor:      "seed"
			type:        "path"
			default:     "~/.ws/seed.d"
			scope:       "project"
			since:       "0.5.0"
			example:     "/mnt/seed"
			description: "Directory projected onto the filesystem at startup."
			longDescription: """
				Bare files mirror the filesystem tree; a hidden `.seed.yaml` manifest
				overlays declarative behaviors *(merge/append/prepend/block,
				templating, whole-file secrets)*. Projected when a new container
				starts, not on restarts; empty or absent is a no-op.
				"""
		}
	}
}

envs: server: {
	reference: "/settings/tls"
	properties: {
		host: {
			reference:   null
			type:        "string"
			default:     "0.0.0.0"
			scope:       "org"
			since:       "0.5.0"
			description: "Address on which the web server listens."
			longDescription: """
				Binds all interfaces by default so Docker-published traffic reaches
				the editor. Set to `127.0.0.1` to restrict the listener to loopback
				when a front proxy on the same host terminates external traffic.
				"""
		}
		port: {
			reference:   null
			type:        "integer"
			default:     8080
			scope:       "platform"
			since:       "0.0.20"
			description: "Port on which the web server listens."
		}
		proxy_allow_public: {
			reference:   "/editor/port-forwarding"
			anchor:      "public-ports"
			type:        "boolean"
			scope:       "project"
			since:       "0.6.2"
			example:     "true"
			description: "Allows forwarded ports to be shared without sign-in."
			longDescription: """
				When `true`, `ws-cli port share <port>` and the Ports view's
				**Port Visibility** menu can make a forwarded port public: it then
				answers on `<port>.<suffix>` of `WS_SERVER_PROXY_DOMAIN` without
				the workspace sign-in, for as long as the share is held.

				`/proxy/<port>/` and `/absproxy/<port>/` always need sign-in. A
				restart makes every port private again.
				"""
		}
		proxy_domain: {
			reference:       "/editor/port-forwarding"
			anchor:          "subdomain-access"
			type:            "list"
			pattern:         #"(\*\.)?[a-zA-Z0-9.{}_-]+"#
			scope:           "platform"
			since:           "0.0.20"
			example:         "ws.dev *.local.ws.dev"
			description:     "Domain suffix used to expose server's forwarded ports."
			longDescription: "Accepts either a single domain suffix or multiple **space-delimited** suffixes. Each suffix is exposed as `{{port}}.<suffix>`; the `{{port}}.` prefix is added automatically unless the suffix already contains a `{{port}}` placeholder *(e.g. `{{port}}-project.ws.dev`)*. A leading `*.` is ignored, so `*.ws.dev` is the same as `ws.dev`. > Multiple domain support was added in `v0.0.22`."
		}
		root: {
			reference:   null
			type:        "path"
			default:     "/workspace"
			scope:       "org"
			since:       "0.0.20"
			description: "Root directory for the workspace."
			longDescription: """
				**This should only be overridden in extreme cases.**
				"""
		}
		root_mounts: {
			reference:       "/editor/storage"
			anchor:          "extra-mounts"
			type:            "list"
			scope:           "project"
			since:           "0.7.0"
			example:         "/data models=/mnt/models"
			description:     "Extra mounts linked into the `.mounts` folder of the workspace root."
			longDescription: "Accepts a **space-delimited** list of `/path` or `name=/path` items. Each item becomes a link at `.mounts/<name>`, named after the path's last segment unless a name is given. The folder is named by `WS_SERVER_ROOT_MOUNTS_NAME`."
		}
		root_mounts_name: {
			reference:   "/editor/storage"
			anchor:      "extra-mounts"
			type:        "string"
			default:     ".mounts"
			pattern:     #"\.?[a-zA-Z0-9_-][a-zA-Z0-9._-]*"#
			scope:       "project"
			since:       "0.7.0"
			example:     "mnt"
			description: "Name of the folder under the workspace root that holds the extra mounts."
		}
		ssl_cert: {
			anchor:      "workspace-managed-tls"
			type:        "path"
			secret:      true
			example:     "file:/etc/workspace/ssl/server.crt"
			scope:       "org"
			since:       "0.0.21"
			description: "Inline PEM or `file:` path for the server certificate."
			longDescription: """
				Accepts either:
				- Literal certificate body starting with `-----BEGIN CERTIFICATE-----`
				    *(newline characters may be provided as `\\n` escapes)*.
				- A `file:` env value: `WS_SERVER_SSL_CERT=file:/path/to/server.crt`.

				**Resolution chain:**

				1. Env literal *(inline PEM)*.
				2. `file:` env value *(reads the file at the given path)*.
				3. Convention default: file mounted at
				   `/run/secrets/workspace/server/ssl_cert`.
				4. Schema default *(unset)*.

				When this is unset but `WS_SERVER_SSL_KEY` is provided, the
				key is reused to mint a self-signed certificate for
				`WS_SERVER_SSL_HOSTS` *(or `localhost`)*.
				"""
		}
		ssl_hosts: {
			anchor:      "workspace-managed-tls"
			type:        "string"
			example:     "ws.dev *.ws.dev"
			scope:       "org"
			since:       "0.0.21"
			description: "Space-delimited DNS names for self-signed certificate."
		}
		ssl_key: {
			anchor:      "workspace-managed-tls"
			type:        "path"
			secret:      true
			scope:       "org"
			since:       "0.0.21"
			example:     "file:/etc/workspace/ssl/server.key"
			description: "Inline PEM or `file:` path for the private key."
			longDescription: """
				Accepts either:
				- Literal key body starting with `-----BEGIN PRIVATE KEY-----`
				    *(newline characters may be provided as `\\n` escapes)*.
				- A `file:` env value: `WS_SERVER_SSL_KEY=file:/path/to/server.key`.

				**Resolution chain:**

				1. Env literal *(inline PEM)*.
				2. `file:` env value *(reads the file at the given path)*.
				3. Convention default: file mounted at
				   `/run/secrets/workspace/server/ssl_key`.
				4. Schema default *(unset)*.
				"""
		}
	}
}

envs: startup: {
	reference: "/settings/autoload-scripts"
	properties: {
		fail_on_error: {
			anchor:      "when-a-script-fails"
			type:        "boolean"
			scope:       "project"
			since:       "0.0.21"
			description: "Fail fast if any startup script exits non-zero."
			longDescription: """
				When `true`, the autoloader stops at the first failing startup
				or entrypoint and the container startup exits non-zero.
				"""
		}
	}
}

envs: terminal: {
	reference: "/editor/terminal"
	properties: {
		prompt_hide_docker_context: {
			anchor:      "prompt"
			type:        "boolean"
			since:       "0.0.20"
			description: "Hides Docker context info in the prompt."
		}
		prompt_hide_hostname: {
			anchor:      "prompt"
			type:        "boolean"
			since:       "0.0.20"
			description: "Hides the container hostname in the prompt."
		}
		prompt_hide_kubernetes_context: {
			anchor:      "prompt"
			type:        "boolean"
			since:       "0.0.20"
			description: "Hides current Kubernetes context in the prompt."
		}
		prompt_hide_nodejs_version: {
			anchor:      "prompt"
			type:        "boolean"
			since:       "0.0.20"
			description: "Hides active Node.js version in the prompt."
		}
		prompt_hide_python_version: {
			anchor:      "prompt"
			type:        "boolean"
			since:       "0.0.20"
			description: "Hides active Python version in the prompt."
		}
		prompt_hide_user: {
			anchor:      "prompt"
			type:        "boolean"
			since:       "0.0.20"
			description: "Hides the current user in the prompt."
		}
	}
}

envs: uv: {
	name:      "uv"
	reference: "/tools/python"
	properties: {
		additional_tools: {
			anchor:      "additional-packages-tools"
			type:        "list"
			since:       "0.4.0"
			example:     "ruff poetry==1.8.0"
			description: "Additional global Python CLI tools installed during startup."
			longDescription: """
				Accepts a **space-delimited** package list. Each entry is a full uv
				spec, so `==` pins *(`poetry==1.8.0`)* are supported. Installs global
				CLI tools only, for importable libraries use
				`WS_PIP_ADDITIONAL_PACKAGES`.
				"""
		}
	}
}

envs: zsh: {
	reference: "/editor/terminal"
	properties: {
		additional_plugins: {
			anchor:      "zsh-and-plugins"
			type:        "list"
			pattern:     "[a-zA-Z0-9_-]+"
			since:       "0.0.20"
			example:     "php"
			description: "Loads additional `oh-my-zsh` plugins."
			longDescription: """
				Accepts a **space-delimited** list of plugin names appended to the
				built-in `oh-my-zsh` plugin set.
				"""
		}
		fzf_history_args: {
			anchor:      "history-search"
			type:        "string"
			default:     "+s +m -x -e --preview-window=hidden"
			since:       "0.1.1"
			description: "Default arguments passed to `fzf` for history search."
		}
		fzf_history_bind: {
			anchor:      "history-search"
			type:        "string"
			default:     "^r"
			since:       "0.1.1"
			description: "Key binding that triggers fzf history search."
		}
		fzf_history_dates_in_search: {
			anchor:      "history-search"
			type:        "boolean"
			since:       "0.1.1"
			description: "Includes ISO 8601 date timestamps in search results."
		}
		fzf_history_end_of_line: {
			anchor:      "history-search"
			type:        "string"
			since:       "0.1.1"
			description: "Moves cursor to end-of-line after selecting a history entry."
		}
		fzf_history_event_numbers: {
			anchor:      "history-search"
			type:        "boolean"
			since:       "0.1.1"
			description: "Shows event numbers in history search results."
		}
		fzf_history_extra_args: {
			anchor:      "history-search"
			type:        "string"
			since:       "0.1.1"
			description: "Additional arguments appended to the default `fzf` arguments."
		}
		fzf_history_query_prefix: {
			anchor:      "history-search"
			type:        "string"
			since:       "0.1.1"
			description: "Prefix prepended to the fzf query when the buffer is non-empty."
		}
		fzf_history_remove_duplicates: {
			anchor:      "history-search"
			type:        "boolean"
			default:     true
			since:       "0.1.1"
			description: "Removes duplicate entries from history search results."
		}
		plugins: {
			anchor:      "zsh-and-plugins"
			type:        "list"
			default:     "1password auto-venv docker encode64 fzf-history git golang helm kubectl npm python pip ssh-agent zsh-autosuggestions"
			since:       "0.0.1"
			pattern:     "[a-zA-Z0-9_-]+"
			example:     "kubectl npm python pip"
			description: "Enables built-in `oh-my-zsh` plugins."
			longDescription: """
				Accepts a **space-delimited** list of plugin names. Replaces the
				default plugin set; use `WS_ZSH_ADDITIONAL_PLUGINS` to extend it
				instead.
				"""
		}
	}
}
