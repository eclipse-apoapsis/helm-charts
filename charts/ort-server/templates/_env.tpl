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
{{- with .Values.database.connectionTimeout }}
- name: DB_CONNECTION_TIMEOUT
  value: {{ include "ortserver.formatNumber" . | quote }}
{{- end }}
{{- with .Values.database.idleTimeout }}
- name: DB_IDLE_TIMEOUT
  value: {{ include "ortserver.formatNumber" . | quote }}
{{- end }}
{{- with .Values.database.keepaliveTime }}
- name: DB_KEEPALIVE_TIME
  value: {{ include "ortserver.formatNumber" . | quote }}
{{- end }}
{{- with .Values.database.maxLifetime }}
- name: DB_MAX_LIFETIME
  value: {{ include "ortserver.formatNumber" . | quote }}
{{- end }}
{{- with .Values.database.maximumPoolSize }}
- name: DB_MAXIMUM_POOL_SIZE
  value: {{ include "ortserver.formatNumber" . | quote }}
{{- end }}
{{- with .Values.database.minimumIdle }}
- name: DB_MINIMUM_IDLE
  value: {{ include "ortserver.formatNumber" . | quote }}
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
Environment variables of the orchestrator that override settings for the worker pods. The Kubernetes transport passes
the whole environment of the orchestrator to the worker pods, where variables prefixed with the uppercase name of the
worker, for example `ANALYZER_`, replace the variables without the prefix. This is used to keep the JVM options of the
orchestrator out of the worker pods, because the workers start child processes in the same container, which would
inherit options like the maximum heap size.
*/}}
{{- define "ortserver.env.workerOverrides" -}}
{{- $javaToolOptions := include "ortserver.javaToolOptions" .Values.orchestrator.javaOptions -}}
{{- range $worker := list "ADVISOR" "ANALYZER" "CONFIG" "EVALUATOR" "NOTIFIER" "REPORTER" "SCANNER" }}
{{- if ne $javaToolOptions (include "ortserver.javaToolOptions" "") }}
- name: {{ $worker }}_JAVA_TOOL_OPTIONS
  value: {{ include "ortserver.javaToolOptions" "" | quote }}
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
