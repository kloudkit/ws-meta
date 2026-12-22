package env

deprecated: {
	WS_APT_DISABLE_REPOS:         {use: "WS_APT_DISABLED_REPOS", since: "0.8.0", removed: "0.8.0"}
	WS_APT_DISABLE_RESTRICTIONS:  {use: "WS_APT_DISABLED_RESTRICTIONS", since: "0.8.0", removed: "0.8.0"}
	WS_APT_OVERRIDE_RESTRICTIONS: {use: "WS_APT_RESTRICTIONS_OVERRIDE", since: "0.8.0", removed: "0.8.0"}
	WS_APT_UPDATE_REPOS:          {use: "WS_APT_UPDATE_CACHE", since: "0.0.20", removed: "0.1.0"}
	WS_AUTH_DISABLE_SUDO:         {use: "WS_AUTH_SUDO_DISABLE", since: "0.8.0", removed: "0.8.0"}
	WS_AUTH_GITHUB_TOKEN_FILE: {
		use:     "WS_AUTH_GITHUB_TOKEN"
		since:   "0.3.0"
		removed: "0.3.0"
		message: """
			Set WS_AUTH_GITHUB_TOKEN=file:/path or mount the secret at
			/run/secrets/workspace/auth/github_token.
			"""
	}
	WS_AUTH_OIDC_ALLOWED_GROUPS: {
		use:     null
		since:   "0.6.0"
		removed: "0.6.0"
		message: """
			Use WS_AUTH_OIDC_ALLOWED_EMAILS; the workspace refuses to start while
			this is set.
			"""
	}
	WS_AUTH_OIDC_FORBIDDEN_MESSAGE: {use: null, since: "0.6.0", removed: "0.6.0", message: "The access-denied page text is fixed."}
	WS_AUTH_OIDC_SESSION_REFRESH: {
		use:     null
		since:   "0.6.0"
		removed: "0.6.0"
		message: """
			Sessions end after WS_AUTH_SESSION_TTL; signing in again is a silent
			IdP round trip.
			"""
	}
	WS_AUTH_PASSWORD_FILE: {
		use:     "WS_AUTH_PASSWORD"
		since:   "0.3.0"
		removed: "0.3.0"
		message: """
			Set WS_AUTH_PASSWORD=file:/path or mount the secret at
			/run/secrets/workspace/auth/password.
			"""
	}
	WS_AUTH_PASSWORD_HASHED: {
		use:     "WS_AUTH_PASSWORD"
		since:   "0.8.0"
		removed: "0.8.0"
		message: """
			Set the Argon2 hash in WS_AUTH_PASSWORD; the workspace refuses to start
			while this is set.
			"""
	}
	WS_AUTH_PASSWORD_HASHED_FILE: {
		use:     "WS_AUTH_PASSWORD"
		since:   "0.3.0"
		removed: "0.3.0"
		message: """
			Set WS_AUTH_PASSWORD=file:/path or mount the secret at
			/run/secrets/workspace/auth/password.
			"""
	}
	WS_CA_ADDITIONAL_CERT_ALLOW_INSECURE:     {use: "WS_CA_ADDITIONAL_INSECURE_CERT_ENDPOINTS", since: "0.0.22", removed: "0.1.0"}
	WS_CA_ADDITIONAL_CERT_INSECURE_ENDPOINTS: {use: "WS_CA_ADDITIONAL_INSECURE_CERT_ENDPOINTS", since: "0.8.0", removed: "0.8.0"}
	WS_CLAUDE_STATUSLINE_DISABLE:             {use: "WS_CLAUDE_STATUSLINE_HIDE", since: "0.8.0", removed: "0.8.0"}
	WS_CLONE_WORKSPACE_REPO:                  {use: "WS_GIT_CLONE_REPO", since: "0.0.20", removed: "0.1.0"}
	WS_COMMENTS_DISABLE_FONT:                 {use: "WS_EDITOR_COMMENTS_DISABLE_FONT", since: "0.0.20", removed: "0.1.0"}
	WS_CONFIGURE_DOCKER:                      {use: "WS_DOCKER_ENABLE", since: "0.0.20", removed: "0.1.0"}
	WS_CONFIGURE_HELM:                        {use: "WS_HELM_PRELOAD_CACHE", since: "0.0.20", removed: "0.1.0"}
	WS_DISABLE_SUDO:                          {use: "WS_AUTH_SUDO_DISABLE", since: "0.0.20", removed: "0.1.0"}
	WS_DOCKER_ENABLE_CLIENT:                  {use: "WS_DOCKER_ENABLE", since: "0.8.0", removed: "0.8.0"}
	WS_EDITOR_ADDITIONAL_VS_EXTENSIONS:       {use: "WS_EDITOR_ADDITIONAL_EXTENSIONS", since: "0.8.0", removed: "0.8.0"}
	WS_EDITOR_ADDITIONAL_VS_EXTENSIONS_DIR:   {use: null, since: "0.2.0", removed: "0.3.0", message: "place .vsix files in `~/.ws/extensions/` instead"}
	WS_EDITOR_DISABLE_FILE_DOWNLOADS:         {use: "WS_EDITOR_FILE_DOWNLOADS_DISABLE", since: "0.8.0", removed: "0.8.0"}
	WS_EDITOR_DISABLE_FILE_UPLOADS:           {use: "WS_EDITOR_FILE_UPLOADS_DISABLE", since: "0.8.0", removed: "0.8.0"}
	WS_EDITOR_SETTINGS_MERGE_FILE:            {use: null, since: "0.8.0", removed: "0.8.0", message: "Set WS_EDITOR_SETTINGS_MERGE=file:<path>."}
	WS_EDITOR_SETTINGS_OVERRIDE_FILE:         {use: null, since: "0.8.0", removed: "0.8.0", message: "Set WS_EDITOR_SETTINGS_OVERRIDE=file:<path>."}
	WS_EXTRA_CA_CERT_ENDPOINTS:               {use: "WS_CA_ADDITIONAL_CERT_ENDPOINTS", since: "0.0.20", removed: "0.1.0"}
	WS_EXTRA_CA_CERT_INSECURE:                {use: "WS_CA_ADDITIONAL_INSECURE_CERT_ENDPOINTS", since: "0.0.20", removed: "0.1.0"}
	WS_EXTRA_FEATURES:                        {use: "WS_FEATURES_ADDITIONAL", since: "0.0.20", removed: "0.1.0"}
	WS_EXTRA_VS_EXTENSIONS:                   {use: "WS_EDITOR_ADDITIONAL_EXTENSIONS", since: "0.0.20", removed: "0.1.0"}
	WS_EXTRA_VS_EXTENSIONS_DIR:               {use: null, since: "0.0.20", removed: "0.1.0", message: "place .vsix files in `~/.ws/extensions/` instead"}
	WS_FEATURES_ADDITIONAL_FEATURES:          {use: "WS_FEATURES_ADDITIONAL", since: "0.8.0", removed: "0.8.0"}
	WS_FEATURES_STORE_ALLOW_FALLBACK:         {use: null, since: "0.8.0", removed: "0.8.0", message: "Stores serve no APT packages."}
	WS_FEATURES_STORE_URL:                    {use: "WS_FEATURES_STORES", since: "0.8.0", removed: "0.8.0", message: "List oci:// channel URLs."}
	WS_LOGGING_AUTH_PROXY_FILE:               {use: null, since: "0.6.0", removed: "0.6.0", message: "Sign-in events are in the main workspace log."}
	WS_LOGGING_CLOUDFLARED_FILE:              {use: null, since: "0.8.0", removed: "0.8.0", message: "ws-cli names the log file; run ws-cli show path log <name>."}
	WS_LOGGING_DISABLE_CONSOLE_OUTPUT:        {use: "WS_LOGGING_CONSOLE_OUTPUT_DISABLE", since: "0.8.0", removed: "0.8.0"}
	WS_LOGGING_DOCKER_FILE:                   {use: null, since: "0.8.0", removed: "0.8.0", message: "ws-cli names the log file; run ws-cli show path log <name>."}
	WS_LOGGING_MAIN_FILE:                     {use: null, since: "0.8.0", removed: "0.8.0", message: "ws-cli names the log file; run ws-cli show path log <name>."}
	WS_LOGGING_METRICS_FILE:                  {use: null, since: "0.8.0", removed: "0.8.0", message: "ws-cli names the log file; run ws-cli show path log <name>."}
	WS_PASSWORD:                              {use: "WS_AUTH_PASSWORD", since: "0.0.20", removed: "0.1.0"}
	WS_PASSWORD_HASHED:                       {use: "WS_AUTH_PASSWORD", since: "0.0.20", removed: "0.1.0"}
	WS_PORT:                                  {use: "WS_SERVER_PORT", since: "0.0.20", removed: "0.1.0"}
	WS_PROMPT_DISABLE_DOCKER:                 {use: "WS_TERMINAL_PROMPT_HIDE_DOCKER_CONTEXT", since: "0.0.20", removed: "0.1.0"}
	WS_PROMPT_DISABLE_HOSTNAME:               {use: "WS_TERMINAL_PROMPT_HIDE_HOSTNAME", since: "0.0.20", removed: "0.1.0"}
	WS_PROMPT_DISABLE_KUBERNETES:             {use: "WS_TERMINAL_PROMPT_HIDE_KUBERNETES_CONTEXT", since: "0.0.20", removed: "0.1.0"}
	WS_PROMPT_DISABLE_NODEJS:                 {use: "WS_TERMINAL_PROMPT_HIDE_NODEJS_VERSION", since: "0.0.20", removed: "0.1.0"}
	WS_PROMPT_DISABLE_PYTHON:                 {use: "WS_TERMINAL_PROMPT_HIDE_PYTHON_VERSION", since: "0.0.20", removed: "0.1.0"}
	WS_PROMPT_DISABLE_USER:                   {use: "WS_TERMINAL_PROMPT_HIDE_USER", since: "0.0.20", removed: "0.1.0"}
	WS_PROXY_DOMAIN:                          {use: "WS_SERVER_PROXY_DOMAIN", since: "0.0.20", removed: "0.1.0"}
	WS_ROOT:                                  {use: "WS_SERVER_ROOT", since: "0.0.20", removed: "0.1.0"}
	WS_SECRETS_MASTER_KEY_FILE: {
		use:     "WS_SECRETS_MASTER_KEY"
		since:   "0.3.0"
		removed: "0.3.0"
		message: """
			Set WS_SECRETS_MASTER_KEY=file:/path or mount the secret at
			/run/secrets/workspace/secrets/master_key.
			"""
	}
	WS_SECRETS_VAULT: {
		use:     null
		since:   "0.3.0"
		removed: "0.3.0"
		message: """
			The secrets vault has been removed. Declare secrets in the seed
			manifest at `<seed.source>/.seed.yaml` *(the `secrets:` map and
			`secret: true` entries)*; see /settings/seed.
			"""
	}
	WS_SERVER_AUTH_PROXY_PORT: {use: null, since: "0.6.0", removed: "0.6.0", message: "Publish WS_SERVER_PORT instead; the editor signs users in itself."}
	WS_SERVER_SSL_ROOT: {
		use:     null
		since:   "0.3.0"
		removed: "0.5.0"
		message: """
			TLS material is no longer persisted to disk. The self-signed certificate
			and key are minted in memory by the editor and served directly; there is
			no on-disk SSL root to configure.
			"""
	}
	WS_ZSH_EXTRA_PLUGINS: {use: "WS_ZSH_ADDITIONAL_PLUGINS", since: "0.0.20", removed: "0.1.0"}
}
