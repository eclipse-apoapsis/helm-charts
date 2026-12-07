{{/* Environment variables to configure the database. */}}
{{- define "ortserver.env.database" -}}
- name: DB_HOST
  value: {{ .Values.database.host | quote }}
- name: DB_PORT
  value: {{ include "ortserver.formatNumber" .Values.database.port | quote }}
- name: DB_NAME
  value: {{ .Values.database.name | quote }}
- name: DB_SCHEMA
  value: {{ .Values.database.schema | quote }}
- name: DB_USERNAME
  value: {{ .Values.database.username | quote }}
- name: DB_PASSWORD
{{- if .Values.database.existingSecret }}
  valueFrom:
    secretKeyRef:
      name: {{ .Values.database.existingSecret }}
      key: {{ .Values.database.secretKeys.passwordKey }}
{{- else }}
  value: {{ .Values.database.password | quote }}
{{- end }}
- name: DB_SSL_MODE
  value: {{ .Values.database.sslMode | quote }}
{{- with .Values.database.sslCert }}
- name: DB_SSL_CERT
  value: {{ . | quote }}
{{- end }}
{{- with .Values.database.sslKey }}
- name: DB_SSL_KEY
  value: {{ . | quote }}
{{- end }}
{{- with .Values.database.sslRootCert }}
- name: DB_SSL_ROOT_CERT
  value: {{ . | quote }}
{{- end }}
{{- with .Values.database.initSqlStatement }}
- name: DB_INIT_SQL_STATEMENT
  value: {{ . | quote }}
{{- end }}
{{- end -}}

{{/*
Environment variable entry for a RabbitMQ password (used for CONFIG_FORCE_* overrides). Expects a dict with:
  - root: the root template context (.)
  - envName: the name of the environment variable to set
*/}}
{{- define "ortserver.env.rabbitmqPassword" -}}
- name: {{ .envName }}
{{- if .root.Values.transport.rabbitmq.existingSecret }}
  valueFrom:
    secretKeyRef:
      name: {{ .root.Values.transport.rabbitmq.existingSecret }}
      key: {{ .root.Values.transport.rabbitmq.secretKeys.passwordKey }}
{{- else }}
  value: {{ .root.Values.transport.rabbitmq.password | quote }}
{{- end }}
{{- end -}}

{{/* Environment variables to configure the provider for admin secrets. */}}
{{- define "ortserver.env.adminSecrets" -}}
- name: ALLOW_SECRETS_FROM_CONFIG
  value: "{{ .Values.configSecrets.allowSecretsFromConfig }}"
{{- end -}}

{{/* Environment variables to configure the provider for user secrets. */}}
{{- define "ortserver.env.userSecrets" -}}
{{- if .Values.secrets.azureKeyVault.enabled }}
- name: SECRETS_PROVIDER_NAME
  value: azure-keyvault
- name: AZURE_KEY_VAULT_NAME
  value: {{ .Values.secrets.azureKeyVault.keyVaultName | quote }}
{{- else if .Values.secrets.database.enabled }}
- name: SECRETS_PROVIDER_NAME
  value: database
- name: DATABASE_SECRETS_MASTER_PASSWORD
{{- if .Values.secrets.database.existingSecret }}
  valueFrom:
    secretKeyRef:
      name: {{ .Values.secrets.database.existingSecret }}
      key: {{ .Values.secrets.database.secretKeys.masterPasswordKey }}
{{- else }}
  value: {{ .Values.secrets.database.masterPassword | quote }}
{{- end }}
- name: DATABASE_SECRETS_SALT
{{- if .Values.secrets.database.existingSecret }}
  valueFrom:
    secretKeyRef:
      name: {{ .Values.secrets.database.existingSecret }}
      key: {{ .Values.secrets.database.secretKeys.saltKey }}
{{- else }}
  value: {{ .Values.secrets.database.salt | quote }}
{{- end }}
- name: DATABASE_SECRETS_KEY_VERSION
  value: {{ include "ortserver.formatNumber" .Values.secrets.database.keyVersion | quote }}
{{- else if .Values.secrets.fileBased.enabled }}
- name: SECRETS_PROVIDER_NAME
  value: fileBased
- name: FILE_BASED_PATH
  value: {{ .Values.secrets.fileBased.path | quote }}
{{- else if .Values.secrets.scaleway.enabled }}
- name: SECRETS_PROVIDER_NAME
  value: scaleway
- name: SCW_SERVER_URL
  value: {{ .Values.secrets.scaleway.serverUrl | quote }}
- name: SCW_API_VERSION
  value: {{ .Values.secrets.scaleway.apiVersion | quote }}
- name: SCW_REGION
  value: {{ .Values.secrets.scaleway.region | quote }}
- name: SCW_PROJECT_ID
  value: {{ .Values.secrets.scaleway.projectId | quote }}
- name: SCW_SECRET_KEY
  value: {{ .Values.secrets.scaleway.secretKey | quote }}
- name: SCW_ROOT_PATH
  value: {{ .Values.secrets.scaleway.rootPath | quote }}
{{- else if .Values.secrets.vault.enabled }}
- name: SECRETS_PROVIDER_NAME
  value: vault
- name: VAULT_URI
  value: {{ .Values.secrets.vault.uri | quote }}
- name: VAULT_ROLE_ID
  value: {{ .Values.secrets.vault.roleId | quote }}
- name: VAULT_SECRET_ID
  value: {{ .Values.secrets.vault.secretId | quote }}
- name: VAULT_ROOT_PATH
  value: {{ .Values.secrets.vault.rootPath | quote }}
- name: VAULT_PREFIX
  value: {{ .Values.secrets.vault.prefix | quote }}
- name: VAULT_NAMESPACE
  value: {{ .Values.secrets.vault.namespace | quote }}
{{- end }}
{{- end -}}

{{/* Environment variables to configure the logFile. */}}
{{- define "ortserver.env.logFileService" -}}
{{- if .Values.logFileService.elasticsearch.enabled }}
- name: LOG_FILE_PROVIDER_NAME
  value: "elasticsearch"
- name: ELASTICSEARCH_SERVER_URL
  value: {{ .Values.logFileService.elasticsearch.serverUrl | quote }}
- name: ELASTICSEARCH_INDEX
  value: {{ .Values.logFileService.elasticsearch.index | quote }}
- name: ELASTICSEARCH_NAMESPACE
  value: {{ .Values.logFileService.elasticsearch.namespace | quote }}
{{- with .Values.logFileService.elasticsearch.namespaceField }}
- name: ELASTICSEARCH_NAMESPACE_FIELD
  value: {{ . | quote }}
{{- end }}
{{- with .Values.logFileService.elasticsearch.fieldPrefix }}
- name: ELASTICSEARCH_FIELD_PREFIX
  value: {{ . | quote }}
{{- end }}
{{- with .Values.logFileService.elasticsearch.pageSize }}
- name: ELASTICSEARCH_PAGE_SIZE
  value: {{ include "ortserver.formatNumber" . | quote }}
{{- end }}
{{- with .Values.logFileService.elasticsearch.username }}
- name: ELASTICSEARCH_USERNAME
  value: {{ . | quote }}
{{- end }}
{{- with .Values.logFileService.elasticsearch.password }}
- name: ELASTICSEARCH_PASSWORD
  value: {{ . | quote }}
{{- end }}
{{- with .Values.logFileService.elasticsearch.apiKey }}
- name: ELASTICSEARCH_API_KEY
  value: {{ . | quote }}
{{- end }}
{{- else if .Values.logFileService.loki.enabled }}
- name: LOG_FILE_PROVIDER_NAME
  value: {{ .Values.logFileService.loki.name | quote }}
- name: LOKI_SERVER_URL
  value: {{ .Values.logFileService.loki.serverUrl | quote }}
- name: LOKI_NAMESPACE
  value: {{ .Values.logFileService.loki.namespace | quote }}
{{- with .Values.logFileService.loki.queryLimit }}
- name: LOKI_QUERY_LIMIT
  value: {{ include "ortserver.formatNumber" . | quote }}
{{- end }}
{{- with .Values.logFileService.loki.username }}
- name: LOKI_USERNAME
  value: {{ . | quote }}
{{- end }}
{{- with .Values.logFileService.loki.password }}
- name: LOKI_PASSWORD
  value: {{ . | quote }}
{{- end }}
{{- with .Values.logFileService.loki.tenantId }}
- name: LOKI_TENANT_ID
  value: {{ . | quote }}
{{- end }}
{{- end }}
{{- end -}}

{{/*
Environment variable for the options of the JVM. The option `-Dconfig.override_with_env_vars=true` is always set, because
not all config properties have environment variable substitutions configured, so they need to be set with environment
variables. Expects the additional JVM options as string, which may be empty.
*/}}
{{- define "ortserver.env.javaToolOptions" -}}
- name: JAVA_TOOL_OPTIONS
  value: {{ include "ortserver.javaToolOptions" . | quote }}
{{- end -}}

{{/* The value of the JAVA_TOOL_OPTIONS environment variable. Expects the additional JVM options as string. */}}
{{- define "ortserver.javaToolOptions" -}}
{{- list "-Dconfig.override_with_env_vars=true" (toString (. | default "") | trim) | compact | join " " -}}
{{- end -}}

{{/*
Mapping from the names of the database connection pool settings to the environment variables that configure them.
*/}}
{{- define "ortserver.databasePoolEnvNames" -}}
connectionTimeout: DB_CONNECTION_TIMEOUT
idleTimeout: DB_IDLE_TIMEOUT
keepaliveTime: DB_KEEPALIVE_TIME
maxLifetime: DB_MAX_LIFETIME
maximumPoolSize: DB_MAXIMUM_POOL_SIZE
minimumIdle: DB_MINIMUM_IDLE
{{- end -}}

{{/*
The effective database connection pool settings of a component as YAML map from setting names to string values. Settings
of the component take precedence over the global settings in `database`. Settings that are set in neither are omitted,
so that the defaults of ORT Server apply. If `maximumPoolSize` is set but `minimumIdle` is not, `minimumIdle` is set to
the same value to get a fixed-size pool, as recommended by HikariCP. Expects a dict with:
  - root: the root template context (.)
  - overrides: the database settings of the component, may be empty
*/}}
{{- define "ortserver.databasePool" -}}
{{- $global := .root.Values.database | default dict -}}
{{- $overrides := .overrides | default dict -}}
{{- $result := dict -}}
{{- range $key, $_ := include "ortserver.databasePoolEnvNames" . | fromYaml -}}
  {{- if include "ortserver.isSet" (get $overrides $key) -}}
    {{- $_ := set $result $key (include "ortserver.formatNumber" (get $overrides $key)) -}}
  {{- else if include "ortserver.isSet" (get $global $key) -}}
    {{- $_ := set $result $key (include "ortserver.formatNumber" (get $global $key)) -}}
  {{- end -}}
{{- end -}}
{{- if and (hasKey $result "maximumPoolSize") (not (hasKey $result "minimumIdle")) -}}
  {{- $_ := set $result "minimumIdle" $result.maximumPoolSize -}}
{{- end -}}
{{- toYaml $result -}}
{{- end -}}

{{/*
Environment variables to configure the database connection pool of a component. Expects the same dict as
"ortserver.databasePool".
*/}}
{{- define "ortserver.env.databasePool" -}}
{{- $pool := include "ortserver.databasePool" . | fromYaml -}}
{{- range $key, $envName := include "ortserver.databasePoolEnvNames" . | fromYaml }}
{{- if hasKey $pool $key }}
- name: {{ $envName }}
  value: {{ get $pool $key | quote }}
{{- end }}
{{- end }}
{{- end -}}

{{/*
Environment variables of the orchestrator that override settings for the worker pods. The Kubernetes transport passes
the whole environment of the orchestrator to the worker pods, where variables prefixed with the uppercase name of the
worker, for example `ANALYZER_`, replace the variables without the prefix. This is used to apply the JVM options and the
database connection pool settings of the workers instead of those of the orchestrator:
  - The JVM options of a worker replace those of the orchestrator if they differ. The options of the orchestrator are
    never applied to the workers, because they start child processes in the same container, which would inherit options
    like the maximum heap size.
  - The database connection pool settings of the workers are applied if they differ from those of the orchestrator.
*/}}
{{- define "ortserver.env.workerOverrides" -}}
{{- $orchestratorPool := include "ortserver.databasePool" (dict "root" . "overrides" .Values.orchestrator.database) | fromYaml -}}
{{- $workerPool := include "ortserver.databasePool" (dict "root" . "overrides" .Values.transport.kubernetes.database) | fromYaml -}}
{{- $poolEnvNames := include "ortserver.databasePoolEnvNames" . | fromYaml -}}
{{- $orchestratorJavaToolOptions := include "ortserver.javaToolOptions" .Values.orchestrator.javaOptions -}}
{{- range $worker := list "advisor" "analyzer" "config" "evaluator" "notifier" "reporter" "scanner" }}
{{- $prefix := upper $worker -}}
{{- $workerValues := get $.Values.transport.kubernetes $worker | default dict -}}
{{- $javaToolOptions := include "ortserver.javaToolOptions" $workerValues.javaOptions -}}
{{- if ne $javaToolOptions $orchestratorJavaToolOptions }}
- name: {{ $prefix }}_JAVA_TOOL_OPTIONS
  value: {{ $javaToolOptions | quote }}
{{- end }}
{{- range $key, $envName := $poolEnvNames }}
{{- if and (hasKey $workerPool $key) (ne (get $workerPool $key) (get $orchestratorPool $key | toString)) }}
- name: {{ $prefix }}_{{ $envName }}
  value: {{ get $workerPool $key | quote }}
{{- end }}
{{- end }}
{{- end }}
{{- end -}}

{{/* Environment variables to configure the file archive storage. */}}
{{- define "ortserver.env.fileArchiveStorage" -}}
{{- if .Values.storage.azureBlob.enabled }}
- name: FILE_ARCHIVE_STORAGE_NAME
  value: azure-blob
{{- with .Values.storage.azureBlob.endpointUrl }}
- name: FILE_ARCHIVE_STORAGE_ENDPOINT_URL
  value: {{ . | quote }}
{{- end }}
{{- with .Values.storage.azureBlob.accountName }}
- name: FILE_ARCHIVE_STORAGE_STORAGE_ACCOUNT_NAME
  value: {{ . | quote }}
{{- end }}
- name: FILE_ARCHIVE_STORAGE_CONTAINER_NAME
  value: {{ .Values.storage.azureBlob.containers.fileArchives | quote }}
{{- else if .Values.storage.database.enabled }}
- name: FILE_ARCHIVE_STORAGE_NAME
  value: database
- name: FILE_ARCHIVE_STORAGE_NAMESPACE
  value: {{ .Values.storage.database.namespaces.fileArchives }}
- name: FILE_ARCHIVE_STORAGE_IN_MEMORY_LIMIT
  value: {{ include "ortserver.formatNumber" .Values.storage.database.inMemoryLimit | quote }}
{{- else if .Values.storage.s3.enabled }}
- name: FILE_ARCHIVE_STORAGE_NAME
  value: s3
- name: FILE_ARCHIVE_STORAGE_ENDPOINT_URL
  value: {{ .Values.storage.s3.endpointUrl | quote }}
- name: FILE_ARCHIVE_STORAGE_ACCESS_KEY
  value: {{ .Values.storage.s3.accessKey | quote }}
- name: FILE_ARCHIVE_STORAGE_SECRET_KEY
  value: {{ .Values.storage.s3.secretKey | quote }}
{{- with .Values.storage.s3.region }}
- name: FILE_ARCHIVE_STORAGE_REGION
  value: {{ . | quote }}
{{- end }}
{{- with .Values.storage.s3.forcePathStyle }}
- name: FILE_ARCHIVE_STORAGE_FORCE_PATH_STYLE
  value: "{{ . }}"
{{- end }}
- name: FILE_ARCHIVE_STORAGE_BUCKET_NAME
  value: {{ .Values.storage.s3.buckets.fileArchives | quote }}
{{- with .Values.storage.s3.prefixes.fileArchives }}
- name: FILE_ARCHIVE_STORAGE_KEY_PREFIX
  value: {{ . | quote }}
{{- end }}
{{- end }}
{{- end -}}

{{/* Environment variables to configure the file list storage. */}}
{{- define "ortserver.env.fileListStorage" -}}
{{- if .Values.storage.azureBlob.enabled }}
- name: FILE_LIST_STORAGE_NAME
  value: azure-blob
{{- with .Values.storage.azureBlob.endpointUrl }}
- name: FILE_LIST_STORAGE_ENDPOINT_URL
  value: {{ . | quote }}
{{- end }}
{{- with .Values.storage.azureBlob.accountName }}
- name: FILE_LIST_STORAGE_STORAGE_ACCOUNT_NAME
  value: {{ . | quote }}
{{- end }}
- name: FILE_LIST_STORAGE_CONTAINER_NAME
  value: {{ .Values.storage.azureBlob.containers.fileLists | quote }}
{{- else if .Values.storage.database.enabled }}
- name: FILE_LIST_STORAGE_NAME
  value: database
- name: FILE_LIST_STORAGE_NAMESPACE
  value: {{ .Values.storage.database.namespaces.fileLists }}
- name: FILE_LIST_STORAGE_IN_MEMORY_LIMIT
  value: {{ include "ortserver.formatNumber" .Values.storage.database.inMemoryLimit | quote }}
{{- else if .Values.storage.s3.enabled }}
- name: FILE_LIST_STORAGE_NAME
  value: s3
- name: FILE_LIST_STORAGE_ENDPOINT_URL
  value: {{ .Values.storage.s3.endpointUrl | quote }}
- name: FILE_LIST_STORAGE_ACCESS_KEY
  value: {{ .Values.storage.s3.accessKey | quote }}
- name: FILE_LIST_STORAGE_SECRET_KEY
  value: {{ .Values.storage.s3.secretKey | quote }}
{{- with .Values.storage.s3.region }}
- name: FILE_LIST_STORAGE_REGION
  value: {{ . | quote }}
{{- end }}
{{- with .Values.storage.s3.forcePathStyle }}
- name: FILE_LIST_STORAGE_FORCE_PATH_STYLE
  value: "{{ . }}"
{{- end }}
- name: FILE_LIST_STORAGE_BUCKET_NAME
  value: {{ .Values.storage.s3.buckets.fileLists | quote }}
{{- with .Values.storage.s3.prefixes.fileLists }}
- name: FILE_LIST_STORAGE_KEY_PREFIX
  value: {{ . | quote }}
{{- end }}
{{- end }}
{{- end -}}

{{/* Environment variables to configure the report storage. */}}
{{- define "ortserver.env.reportStorage" -}}
{{- if .Values.storage.azureBlob.enabled }}
- name: REPORT_STORAGE_NAME
  value: azure-blob
{{- with .Values.storage.azureBlob.endpointUrl }}
- name: REPORT_STORAGE_ENDPOINT_URL
  value: {{ . | quote }}
{{- end }}
{{- with .Values.storage.azureBlob.accountName }}
- name: REPORT_STORAGE_STORAGE_ACCOUNT_NAME
  value: {{ . | quote }}
{{- end }}
- name: REPORT_STORAGE_CONTAINER_NAME
  value: {{ .Values.storage.azureBlob.containers.reports | quote }}
{{- else if .Values.storage.database.enabled }}
- name: REPORT_STORAGE_NAME
  value: database
- name: REPORT_STORAGE_NAMESPACE
  value: {{ .Values.storage.database.namespaces.reports }}
- name: REPORT_STORAGE_IN_MEMORY_LIMIT
  value: {{ include "ortserver.formatNumber" .Values.storage.database.inMemoryLimit | quote }}
{{- else if .Values.storage.s3.enabled }}
- name: REPORT_STORAGE_NAME
  value: s3
- name: REPORT_STORAGE_ENDPOINT_URL
  value: {{ .Values.storage.s3.endpointUrl | quote }}
- name: REPORT_STORAGE_ACCESS_KEY
  value: {{ .Values.storage.s3.accessKey | quote }}
- name: REPORT_STORAGE_SECRET_KEY
  value: {{ .Values.storage.s3.secretKey | quote }}
{{- with .Values.storage.s3.region }}
- name: REPORT_STORAGE_REGION
  value: {{ . | quote }}
{{- end }}
- name: REPORT_STORAGE_BUCKET_NAME
  value: {{ .Values.storage.s3.buckets.reports | quote }}
{{- with .Values.storage.s3.prefixes.reports }}
- name: REPORT_STORAGE_KEY_PREFIX
  value: {{ . | quote }}
{{- end }}
{{- with .Values.storage.s3.forcePathStyle }}
- name: REPORT_STORAGE_FORCE_PATH_STYLE
  value: "{{ . }}"
{{- end }}
{{- end }}
{{- end -}}
