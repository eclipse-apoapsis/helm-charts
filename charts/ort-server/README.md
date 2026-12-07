# ort-server

![Version: 0.32.1][version-badge] <!-- x-release-please-version -->
![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square)
![AppVersion: 0.108.0](https://img.shields.io/badge/AppVersion-0.108.0-informational?style=flat-square)

A generic Helm chart for the ORT Server.

## Sizing the JVM-based components

Core, the orchestrator, the task cron jobs, and the workers run on the JVM, which sizes itself from the resource limits
of the container:

- The maximum heap size is a percentage of the memory limit, 25% by default. Change it with `-XX:MaxRAMPercentage` in the
  `javaOptions` of the component. Leave enough memory for the non-heap memory of the JVM, like metaspace, thread stacks,
  and direct buffers.
- The number of processors the JVM uses is the CPU limit rounded up. It determines the number of garbage collection and
  JIT compiler threads and the size of thread pools. If no garbage collector is configured explicitly, the JVM uses the
  Serial GC if less than 2 processors or less than 1792 MiB of memory are available. Use `-XX:ActiveProcessorCount` to
  override the number of processors.
- When a container reaches its CPU limit, it is throttled until the next scheduling period. This happens easily during
  startup, when the JIT compiler is busy, and during garbage collection, so the CPU limit should not be too low.
- Set the memory request to the same value as the memory limit. The heap is sized from the limit, so the JVM eventually
  uses this memory. If the request is lower, the node may not have enough memory for it, and pods using more memory than
  requested are the first to be evicted when the node runs low on memory.

The JVM options of a component are set in its `javaOptions` value and are appended to the `JAVA_TOOL_OPTIONS`
environment variable. Do not set `JAVA_TOOL_OPTIONS` or `JDK_JAVA_OPTIONS` via `extraEnv`: the chart sets the former, and
the latter contains options that the ORT Server images require.

### Workers

The JVM options of the workers are set in `transport.kubernetes.<worker>.javaOptions`. The worker pods inherit the
environment of the orchestrator, but not its JVM options. How large a share of the memory limit the heap can get depends
on whether the worker runs other processes:

- The advisor, config, evaluator, notifier, and reporter workers only run Java code, so the heap can get most of the
  memory: 60% by default for the small containers of the advisor and the config worker, and 70% for the others. The
  rest is needed for the non-heap memory of the JVM, for example for compiling the `.kts` scripts.
- The analyzer and the scanner run package managers and local scanners like ScanCode as separate processes, which need
  most of the memory, so they keep the default of the JVM. Other JVMs started in the container, like that of sbt, also
  read `JAVA_TOOL_OPTIONS`, so the options of the analyzer apply to them as well. With the phases of the analyzer enabled,
  the options reach the analysis container only if `JAVA_TOOL_OPTIONS` is in `phases.analysisEnvironmentAllowlist`. To
  set options only for the JVM of the analysis phase, add them to the `java` command in `phases.analysisArgs` instead.

If a worker runs out of memory:

- If it fails with `OutOfMemoryError: Java heap space`, the heap is too small. Raise the memory limit, or, for a worker
  that only runs Java code, `-XX:MaxRAMPercentage`.
- If the pod is terminated with `OOMKilled`, the container needs more memory outside the heap. Raise the memory limit,
  or lower `-XX:MaxRAMPercentage`.

No garbage collector is configured for the workers, as the choice of the JVM suits batch jobs.

## Database connection pools

The settings for the database connection pools in `database` apply to all components and can be overridden per
component in `core.database`, `orchestrator.database`, `tasks.database`, and `transport.kubernetes.database` for the
worker pods. If a maximum pool size is configured, but no minimum number of idle connections, the pool is created with a
fixed size, as recommended by [HikariCP](https://github.com/brettwooldridge/HikariCP#gear-configuration-knobs-baby).

Each instance of a component uses its own pool, so make sure that the database allows enough connections for all core
and orchestrator replicas, task cron jobs, and worker pods running in parallel.

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| containerRegistry | string | `"ghcr.io/eclipse-apoapsis"` | The container registry to pull the ORT Server images from. |
| imagePullSecret | string | `nil` | Name of the image pull secret to use for pulling the Docker images |
| nameOverride | string | `""` | String to partially override ortserver.fullname |
| fullnameOverride | string | `""` | String to fully override ortserver.fullname |
| commonLabels | object | `{}` | Map of labels to add to all deployed objects |
| podLabels | object | `{}` | Map of labels to add to all pods |
| configFileProvider.gitConfig.enabled | bool | `true` | If enabled, the Git configuration is provided via a Git repository. |
| configFileProvider.gitConfig.repositoryUrl | string | `"https://github.com/mnonnenmacher/ort-server-config.git"` | The URL of the Git repository to use for providing the configuration. The repository must be publicly accessible or references to config secrets containing the credentials must be added to the URL, for example: https://usernameSecret:tokenSecret@example.com/repo.git |
| logFileService.elasticsearch.enabled | bool | `false` | If enabled, a log file service is configured to retrieve worker logs from Elasticsearch. |
| logFileService.elasticsearch.serverUrl | string | `""` | The base URL of the Elasticsearch HTTP API. |
| logFileService.elasticsearch.index | string | `""` | The Elasticsearch index to query for log entries. |
| logFileService.elasticsearch.namespace | string | `""` | The Kubernetes namespace in which the worker pods are running. Used by Elasticsearch to filter log queries. |
| logFileService.elasticsearch.namespaceField | string | `""` | Optional field name in the Elasticsearch index that contains the Kubernetes namespace of the worker pods. If not set, the default field name is used. |
| logFileService.elasticsearch.fieldPrefix | string | `""` | Optional prefix to use for the field names extracted from the ORT Server logs, in case they are namespaced in the Elasticsearch index. This does not affec the namespaceField option. If not set, no prefix is used. |
| logFileService.elasticsearch.pageSize | string | `""` | Optional number of log entries to retrieve per Elasticsearch API call. If not set, the server default is used. |
| logFileService.elasticsearch.username | string | `""` | Optional username for Basic Auth authentication against the Elasticsearch API. |
| logFileService.elasticsearch.password | string | `""` | Optional password for Basic Auth authentication against the Elasticsearch API. |
| logFileService.elasticsearch.apiKey | string | `""` | Optional API key for authentication against the Elasticsearch API. |
| logFileService.loki.enabled | bool | `false` | If enabled, a log file service is configured to retrieve worker logs from Grafana Loki. |
| logFileService.loki.name | string | `"loki"` | The name of the log file provider to use. Currently only "loki" is supported. |
| logFileService.loki.serverUrl | string | `""` | The base URL of the Loki HTTP API. The path for the endpoint (including /loki/api/v1) is appended automatically. |
| logFileService.loki.namespace | string | `""` | The Kubernetes namespace in which the worker pods are running. Used by Loki to filter log queries. |
| logFileService.loki.queryLimit | string | `""` | Optional maximum number of log lines to retrieve per Loki API call. If more logs are available, the provider sends additional requests. |
| logFileService.loki.username | string | `""` | Optional username for Basic Auth authentication against the Loki API (via reverse proxy). |
| logFileService.loki.password | string | `""` | Optional password for Basic Auth authentication. If both username and password are set, an Authorization header is added to all Loki requests. |
| logFileService.loki.tenantId | string | `""` | Optional tenant ID to use when Loki is running in multi-tenancy mode. Adds the X-Scope-OrgID header to all requests. |
| database.host | string | `"ort-server-db.postgres.database.azure.com"` | The database host to connect to. |
| database.port | int | `5432` | The database port to connect to. |
| database.name | string | `"ort-server"` | The name of the database to connect to. |
| database.schema | string | `"ort-server"` | The database schema to use. |
| database.username | string | `"ort-server"` | The username to use for connecting to the database. |
| database.password | string | `"ort-server"` | The password to use for connecting to the database. Ignored if `existingSecret` is set. |
| database.existingSecret | string | `""` | Name of an existing secret to use for the database password, instead of setting it in plain text via `password`. |
| database.secretKeys.passwordKey | string | `"database-password"` | Name of the key in the existing secret that contains the database password. |
| database.connectionTimeout | string | `""` | Optional maximum time in milliseconds to wait for a connection from the pool. If not set, the server default is used. |
| database.idleTimeout | string | `""` | Optional maximum time in milliseconds that a connection is allowed to sit idle in the pool. If not set, the server default is used. |
| database.keepaliveTime | string | `""` | Optional interval in milliseconds in which connections are tested for aliveness. If not set, the server default is used. |
| database.maxLifetime | string | `""` | Optional maximum lifetime in milliseconds of a connection in the pool. If not set, the server default is used. |
| database.maximumPoolSize | string | `""` | Optional maximum size that the connection pool is allowed to reach. If not set, the server default is used. Can be overridden per component, see for example `core.database`. |
| database.minimumIdle | string | `""` | Optional minimum number of idle connections that the pool tries to maintain. If not set, but `maximumPoolSize` is, the same value as for `maximumPoolSize` is used to get a fixed-size pool, as recommended by HikariCP. If neither is set, the server default is used. |
| database.sslMode | string | `"require"` | The SSL mode to use for connecting to the database. Must be one of "disable", "require", "verify-ca", or "verify-full". |
| database.sslCert | string | `""` | Optional path to the client SSL certificate to use for connecting to the database. |
| database.sslKey | string | `""` | Optional path to the client SSL key to use for connecting to the database. |
| database.sslRootCert | string | `""` | Optional path to the root SSL certificate to use for connecting to the database. |
| database.initSqlStatement | string | `""` | Optional SQL statement that is executed when a new connection is created. |
| secrets.azureKeyVault.enabled | bool | `false` | If enabled, user secrets are stored in Azure Key Vault. |
| secrets.azureKeyVault.keyVaultName | string | `""` | The name of the Azure Key Vault to use. |
| secrets.database.enabled | bool | `false` | If enabled, database credentials are stored in the database. |
| secrets.database.masterPassword | string | `""` | Master password for encrypting secrets stored in the database. Must be at least 16 characters long. Ignored if `existingSecret` is set. |
| secrets.database.salt | string | `""` | Salt for encrypting secrets stored in the database. Must be a hex-encoded string of at least 32 hex characters. Ignored if `existingSecret` is set. |
| secrets.database.existingSecret | string | `""` | Name of an existing secret to use for the master password and salt, instead of setting them in plain text via `masterPassword`/`salt`. |
| secrets.database.secretKeys.masterPasswordKey | string | `"master-password"` | Name of the key in the existing secret that contains the master password. |
| secrets.database.secretKeys.saltKey | string | `"salt"` | Name of the key in the existing secret that contains the salt. |
| secrets.database.keyVersion | int | `1` | Version of the encryption key. Do not change, key rotation is not yet supported. |
| secrets.fileBased.enabled | bool | `true` | If enabled, user secrets are stored in a file. This should only be used for testing, not in production. |
| secrets.fileBased.path | string | `"/mnt/secrets/secrets"` | Path to the file where user secrets are stored. |
| secrets.scaleway.enabled | bool | `false` | If enabled, user secrets are stored in Scaleway Secret Manager. |
| secrets.scaleway.serverUrl | string | `"https://api.scaleway.com/"` | The URL of the Scaleway Secret Manager API. |
| secrets.scaleway.apiVersion | string | `"v1beta1"` | The API version of the Scaleway Secret Manager to use. |
| secrets.scaleway.region | string | `"fr-par"` | The region where the Scaleway Secret Manager is hosted. |
| secrets.scaleway.projectId | string | `""` | The ID of the Scaleway project where secrets are stored. |
| secrets.scaleway.secretKey | string | `""` | The secret key for accessing the Scaleway Secret Manager. |
| secrets.scaleway.rootPath | string | `""` | The root path in Scaleway Secret Manager where secrets are stored. |
| secrets.vault.enabled | bool | `false` | If enabled, user secrets are stored in HashiCorp Vault. |
| secrets.vault.uri | string | `""` | The URI of the Vault server. |
| secrets.vault.roleId | string | `""` | The role ID assigned to this client application. |
| secrets.vault.secretId | string | `""` | The secret ID assigned to this client application. |
| secrets.vault.rootPath | string | `""` | The path in Vault where secrets are stored. |
| secrets.vault.prefix | string | `"secret"` | The path prefix under which the secrets engine is located. |
| secrets.vault.namespace | string | `nil` | The Vault namespace to use for storing secrets. This is only relevant if Vault namespaces are enabled in the Vault server. |
| configSecrets.name | string | `"secret-file"` | The name of the config secret provider used to read secrets from the configuration. The default `secret-file` reads secrets from the files configured in `files`. |
| configSecrets.files | string | `""` | Comma-separated list of paths to files containing secrets in the format `key=value`, used by the `secret-file` provider. If a secret is defined in multiple files, the file listed first takes precedence. |
| configSecrets.allowSecretsFromConfig | bool | `true` | If enabled, secrets are read from environment variables, otherwise from the configured files. |
| storage.azureBlob.enabled | bool | `false` | If enabled, Azure Blob Storage is used for storing file archives, file lists, and reports. |
| storage.azureBlob.endpointUrl | string | `""` | The endpoint URL of the Azure Blob Storage account. Mutually exclusive with accountName. |
| storage.azureBlob.accountName | string | `""` | The name of the Azure Blob Storage account when using the default blob storage endpoint. Mutually exclusive with endpointUrl. |
| storage.azureBlob.containers.fileArchives | string | `"file-archives"` | The name of the Azure Blob Storage container to use for storing file archives. |
| storage.azureBlob.containers.fileLists | string | `"file-lists"` | The name of the Azure Blob Storage container to use for storing file lists. |
| storage.azureBlob.containers.reports | string | `"reports"` | The name of the Azure Blob Storage container to use for storing reports. |
| storage.database.enabled | bool | `true` | If enabled, the database is used for storing file archives, file lists, and reports. This is not recommended for production use. |
| storage.database.inMemoryLimit | int | `1048576` | The maximum of data to load into memory before buffering to disk. |
| storage.database.namespaces.fileArchives | string | `"fileArchives"` | The namespace to use for storing file archives in the database. |
| storage.database.namespaces.fileLists | string | `"fileLists"` | The namespace to use for storing file lists in the database. |
| storage.database.namespaces.reports | string | `"reports"` | The namespace to use for storing reports in the database. |
| storage.s3.enabled | bool | `false` | If enabled, an S3-compatible object storage is used for storing file archives, file lists, and reports. |
| storage.s3.endpointUrl | string | `""` | The endpoint URL of the S3-compatible object storage. |
| storage.s3.accessKey | string | `""` | The access key to use. |
| storage.s3.secretKey | string | `""` | The secret key to use. |
| storage.s3.region | string | `""` | The optional region of the S3-compatible object storage. |
| storage.s3.forcePathStyle | bool | `false` | If true, the S3 client will add the bucket name to the path instead of using it as a subdomain. This is required for some S3 compatible storages. |
| storage.s3.buckets.fileArchives | string | `"file-archives"` | The name of the S3 bucket to use for storing file archives. |
| storage.s3.buckets.fileLists | string | `"file-lists"` | The name of the S3 bucket to use for storing file lists. |
| storage.s3.buckets.reports | string | `"reports"` | The name of the S3 bucket to use for storing reports. |
| storage.s3.prefixes.fileArchives | string | `""` | An optional prefix to use for storing file archives in the S3 bucket. Required when sharing the bucket with file lists or reports to avoid name collisions. |
| storage.s3.prefixes.fileLists | string | `""` | An optional prefix to use for storing file lists in the S3 bucket. Required when sharing the bucket with file archives or reports to avoid name collisions. |
| storage.s3.prefixes.reports | string | `""` | An optional prefix to use for storing reports in the S3 bucket. Required when sharing the bucket with file archives or file lists to avoid name collisions. |
| transport.queues.orchestrator | string | `"orchestrator"` | Name of the queue used to send messages to the orchestrator deployment. |
| transport.kubernetes.imagePullPolicy | string | `"Always"` | The image pull policy to use for the worker pods. Must be one of "Always", "IfNotPresent", or "Never". |
| transport.kubernetes.backoffLimit | int | `0` | The backoff limit for the worker pods. This is the number of retries before marking a job as failed. |
| transport.kubernetes.restartPolicy | string | `"Never"` | The restart policy for the worker pods. Must be one of "Always", "OnFailure", or "Never". Should usually not be changed as failing worker jobs are handled by the orchestrator. |
| transport.kubernetes.userId | int | `1000` | The user ID to run the worker containers as. |
| transport.kubernetes.database.connectionTimeout | int | `nil` | Maximum time in milliseconds to wait for a connection from the pool for the worker pods. Overrides `database.connectionTimeout`. |
| transport.kubernetes.database.idleTimeout | int | `nil` | Maximum time in milliseconds that a connection is allowed to sit idle in the pool of the worker pods. Only has an effect if `minimumIdle` is lower than `maximumPoolSize`. Overrides `database.idleTimeout`. |
| transport.kubernetes.database.keepaliveTime | int | `nil` | Interval in milliseconds in which idle connections of the worker pods are tested for aliveness. Overrides `database.keepaliveTime`. |
| transport.kubernetes.database.maxLifetime | int | `nil` | Maximum lifetime in milliseconds of a connection in the pool of the worker pods. Overrides `database.maxLifetime`. |
| transport.kubernetes.database.maximumPoolSize | int | `nil` | Maximum size of the connection pool of the worker pods. Overrides `database.maximumPoolSize`. |
| transport.kubernetes.database.minimumIdle | int | `nil` | Minimum number of idle connections in the pool of the worker pods. Overrides `database.minimumIdle`. If neither is set, but a maximum pool size is, the same value as for the maximum pool size is used. |
| transport.kubernetes.advisor.cpuRequest | string | `""` | CPU request for advisor worker pods. If not set, no CPU request is defined. |
| transport.kubernetes.advisor.cpuLimit | string | `""` | CPU limit for advisor worker pods. If not set, no CPU limit is defined. |
| transport.kubernetes.advisor.memoryRequest | string | `"1Gi"` | Memory request for advisor worker pods. If not set, no memory request is defined. |
| transport.kubernetes.advisor.memoryLimit | string | `"1Gi"` | Memory limit for advisor worker pods. If not set, no memory limit is defined. |
| transport.kubernetes.advisor.javaOptions | string | `"-XX:MaxRAMPercentage=60"` | Additional options for the JVM of the advisor worker pods, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). By default, the maximum heap size is set to 60% of the memory limit, as the advisor only runs Java code and the small default container needs a larger share for the non-heap memory. |
| transport.kubernetes.advisor.mountEmptyDirs | string | `""` | EmptyDir volumes to mount into the advisor worker pods. Each entry must be in the format "name->path|subPath", where "name" is the name of the EmptyDir volume, "path" is the path inside the container to mount the volume to, and "subPath" is an optional subPath of the volume to mount. Multiple entries must be separated by whitespace. |
| transport.kubernetes.advisor.mountPvcs | string | `""` | PVCs to mount into the advisor worker pods. Each entry must be in the format "pvcName->path|subPath,access", where "pvcName" is the name of the PVC to mount, "path" is the path inside the container to mount the PVC to, "subPath" is an optional subPath of the PVC to mount, and "access" is either "R" for read-only or "W" for read-write access. Multiple entries must be separated by whitespace. |
| transport.kubernetes.advisor.mountSecrets | string | `""` | Secrets to mount into the advisor worker pods. Each entry must be in the format "secret->path|subPath", where "secret" is the name of the Secret to mount, "path" is the path inside the container to mount the Secret to, and "subPath" is an optional subPath of the Secret to mount. |
| transport.kubernetes.analyzer.phases.enabled | bool | `true` | Run preparation, analysis, and result in separate containers. This helps to limit access to infrastructure credentials in the analysis phase where package managers can execute potentially harmful build scripts. Disable to use the legacy single-container worker. See the [Securing the Analyzer](https://eclipse-apoapsis.github.io/ort-server/docs/admin-guide/guides/secure-analyzer-setup/) guide for more information. |
| transport.kubernetes.analyzer.phases.preparationVolumeMounts | list | `[]` | Names of secret or PVC mounts needed by the preparation container. Declare these mounts with a name (for example,  "secrets=my-secret->/mnt/secrets|secrets") in analyzer.mountSecrets or analyzer.mountPvcs. Unnamed mounts are shared with analysis. |
| transport.kubernetes.analyzer.phases.resultVolumeMounts | list | `[]` | Names of secret or PVC mounts needed by the result container. Declare these mounts with a name (for example,  "secrets=my-secret->/mnt/secrets|secrets") in analyzer.mountSecrets or analyzer.mountPvcs. Unnamed mounts are shared with analysis. |
| transport.kubernetes.analyzer.phases.analysisEnvironmentAllowlist | list | `[]` | Names of environment variables that should be inherited by the analysis container when phases are enabled. Use [] to inherit none. |
| transport.kubernetes.analyzer.phases.analysisCommands | string | `"/bin/sh"` | Command of the analysis container when phases are enabled. |
| transport.kubernetes.analyzer.phases.analysisArgs | string | `"-c \"exec java $JAVA_OPTS -cp $(cat /app/jib-classpath-file) @/app/jib-main-class-file analysis /mnt/exchange /mnt/exchange/sync/ready\""` | Arguments of the analysis container when phases are enabled. |
| transport.kubernetes.analyzer.cpuRequest | string | `""` | CPU request for analyzer worker pods. If not set, no CPU request is defined. |
| transport.kubernetes.analyzer.cpuLimit | string | `""` | CPU limit for analyzer worker pods. If not set, no CPU limit is defined. |
| transport.kubernetes.analyzer.memoryRequest | string | `"4Gi"` | Memory request for analyzer worker pods. If not set, no memory request is defined. |
| transport.kubernetes.analyzer.memoryLimit | string | `"4Gi"` | Memory limit for analyzer worker pods. If not set, no memory limit is defined. |
| transport.kubernetes.analyzer.javaOptions | string | `""` | Additional options for the JVM of the analyzer worker pods, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). Empty by default, as the package managers run as child processes that need most of the memory, and other JVMs started in the container, like that of sbt, also read `JAVA_TOOL_OPTIONS`. If phases are enabled, the options reach the analysis container only if `JAVA_TOOL_OPTIONS` is in `phases.analysisEnvironmentAllowlist`. To set options only for the JVM of the analysis phase, add them to the `java` command in `phases.analysisArgs` instead. |
| transport.kubernetes.analyzer.mountEmptyDirs | string | `""` | EmptyDir volumes to mount into the analyzer worker pods. Each entry must be in the format "name->path|subPath", where "name" is the name of the EmptyDir volume, "path" is the path inside the container to mount the volume to, and "subPath" is an optional subPath of the volume to mount. Multiple entries must be separated by whitespace. |
| transport.kubernetes.analyzer.mountPvcs | string | `""` | PVCs to mount into the analyzer worker pods. Each entry must be in the format "pvcName->path|subPath,access", where "pvcName" is the name of the PVC to mount, "path" is the path inside the container to mount the PVC to, "subPath" is an optional subPath of the PVC to mount, and "access" is either "R" for read-only or "W" for read-write access. Multiple entries must be separated by whitespace. Optionally prefix an entry with "mountName=" and reference that name in phases.preparationVolumeMounts or phases.resultVolumeMounts to mount it only in the selected containers. Unnamed mounts are added to all containers. |
| transport.kubernetes.analyzer.mountSecrets | string | `""` | Secrets to mount into the analyzer worker pods. Each entry must be in the format "secret->path|subPath", where "secret" is the name of the Secret to mount, "path" is the path inside the container to mount the Secret to, and "subPath" is an optional subPath of the Secret to mount. Multiple entries must be separated by whitespace. Optionally prefix an entry with "mountName=" and reference that name in phases.preparationVolumeMounts or phases.resultVolumeMounts to mount it only in the selected containers. Unnamed mounts are added to all containers. |
| transport.kubernetes.config.cpuRequest | string | `""` | CPU request for config worker pods. If not set, no CPU request is defined. |
| transport.kubernetes.config.cpuLimit | string | `""` | CPU limit for config worker pods. If not set, no CPU limit is defined. |
| transport.kubernetes.config.memoryRequest | string | `"1Gi"` | Memory request for config worker pods. If not set, no memory request is defined. |
| transport.kubernetes.config.memoryLimit | string | `"1Gi"` | Memory limit for config worker pods. If not set, no memory limit is defined. |
| transport.kubernetes.config.javaOptions | string | `"-XX:MaxRAMPercentage=60"` | Additional options for the JVM of the config worker pods, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). By default, the maximum heap size is set to 60% of the memory limit, as the config worker only runs Java code and the small default container needs a larger share for the non-heap memory. |
| transport.kubernetes.config.mountEmptyDirs | string | `""` | EmptyDir volumes to mount into the config worker pods. Each entry must be in the format "name->path|subPath", where "name" is the name of the EmptyDir volume, "path" is the path inside the container to mount the volume to, and "subPath" is an optional subPath of the volume to mount. Multiple entries must be separated by whitespace. |
| transport.kubernetes.config.mountPvcs | string | `""` | PVCs to mount into the config worker pods. Each entry must be in the format "pvcName->path|subPath,access", where "pvcName" is the name of the PVC to mount, "path" is the path inside the container to mount the PVC to, "subPath" is an optional subPath of the PVC to mount, and "access" is either "R" for read-only or "W" for read-write access. Multiple entries must be separated by whitespace. |
| transport.kubernetes.config.mountSecrets | string | `""` | Secrets to mount into the config worker pods. Each entry must be in the format "secret->path|subPath", where "secret" is the name of the Secret to mount, "path" is the path inside the container to mount the Secret to, and "subPath" is an optional subPath of the Secret to mount. |
| transport.kubernetes.evaluator.cpuRequest | string | `""` | CPU request for evaluator worker pods. If not set, no CPU request is defined. |
| transport.kubernetes.evaluator.cpuLimit | string | `""` | CPU limit for evaluator worker pods. If not set, no CPU limit is defined. |
| transport.kubernetes.evaluator.memoryRequest | string | `"4Gi"` | Memory request for evaluator worker pods. If not set, no memory request is defined. |
| transport.kubernetes.evaluator.memoryLimit | string | `"4Gi"` | Memory limit for evaluator worker pods. If not set, no memory limit is defined. |
| transport.kubernetes.evaluator.javaOptions | string | `"-XX:MaxRAMPercentage=70"` | Additional options for the JVM of the evaluator worker pods, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). By default, the maximum heap size is set to 70% of the memory limit, as the evaluator only runs Java code and holds the whole ORT result in the heap. |
| transport.kubernetes.evaluator.mountEmptyDirs | string | `""` | EmptyDir volumes to mount into the evaluator worker pods. Each entry must be in the format "name->path|subPath", where "name" is the name of the EmptyDir volume, "path" is the path inside the container to mount the volume to, and "subPath" is an optional subPath of the volume to mount. Multiple entries must be separated by whitespace. |
| transport.kubernetes.evaluator.mountPvcs | string | `""` | PVCs to mount into the evaluator worker pods. Each entry must be in the format "pvcName->path|subPath,access", where "pvcName" is the name of the PVC to mount, "path" is the path inside the container to mount the PVC to, "subPath" is an optional subPath of the PVC to mount, and "access" is either "R" for read-only or "W" for read-write access. Multiple entries must be separated by whitespace. |
| transport.kubernetes.evaluator.mountSecrets | string | `""` | Secrets to mount into the evaluator worker pods. Each entry must be in the format "secret->path|subPath", where "secret" is the name of the Secret to mount, "path" is the path inside the container to mount the Secret to, and "subPath" is an optional subPath of the Secret to mount. |
| transport.kubernetes.notifier.cpuRequest | string | `""` | CPU request for notifier worker pods. If not set, no CPU request is defined. |
| transport.kubernetes.notifier.cpuLimit | string | `""` | CPU limit for notifier worker pods. If not set, no CPU limit is defined. |
| transport.kubernetes.notifier.memoryRequest | string | `"4Gi"` | Memory request for notifier worker pods. If not set, no memory request is defined. |
| transport.kubernetes.notifier.memoryLimit | string | `"4Gi"` | Memory limit for notifier worker pods. If not set, no memory limit is defined. |
| transport.kubernetes.notifier.javaOptions | string | `"-XX:MaxRAMPercentage=70"` | Additional options for the JVM of the notifier worker pods, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). By default, the maximum heap size is set to 70% of the memory limit, as the notifier only runs Java code and holds the whole ORT result in the heap. |
| transport.kubernetes.notifier.mountEmptyDirs | string | `""` | EmptyDir volumes to mount into the notifier worker pods. Each entry must be in the format "name->path|subPath", where "name" is the name of the EmptyDir volume, "path" is the path inside the container to mount the volume to, and "subPath" is an optional subPath of the volume to mount. Multiple entries must be separated by whitespace. |
| transport.kubernetes.notifier.mountPvcs | string | `""` | PVCs to mount into the notifier worker pods. Each entry must be in the format "pvcName->path|subPath,access", where "pvcName" is the name of the PVC to mount, "path" is the path inside the container to mount the PVC to, "subPath" is an optional subPath of the PVC to mount, and "access" is either "R" for read-only or "W" for read-write access. Multiple entries must be separated by whitespace. |
| transport.kubernetes.notifier.mountSecrets | string | `""` | Secrets to mount into the notifier worker pods. Each entry must be in the format "secret->path|subPath", where "secret" is the name of the Secret to mount, "path" is the path inside the container to mount the Secret to, and "subPath" is an optional subPath of the Secret to mount. |
| transport.kubernetes.reporter.cpuRequest | string | `""` | CPU request for reporter worker pods. If not set, no CPU request is defined. |
| transport.kubernetes.reporter.cpuLimit | string | `""` | CPU limit for reporter worker pods. If not set, no CPU limit is defined. |
| transport.kubernetes.reporter.memoryRequest | string | `"4Gi"` | Memory request for reporter worker pods. If not set, no memory request is defined. |
| transport.kubernetes.reporter.memoryLimit | string | `"4Gi"` | Memory limit for reporter worker pods. If not set, no memory limit is defined. |
| transport.kubernetes.reporter.javaOptions | string | `"-XX:MaxRAMPercentage=70"` | Additional options for the JVM of the reporter worker pods, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). By default, the maximum heap size is set to 70% of the memory limit, as the reporter only runs Java code and holds the whole ORT result in the heap. |
| transport.kubernetes.reporter.mountEmptyDirs | string | `""` | EmptyDir volumes to mount into the reporter worker pods. Each entry must be in the format "name->path|subPath", where "name" is the name of the EmptyDir volume, "path" is the path inside the container to mount the volume to, and "subPath" is an optional subPath of the volume to mount. Multiple entries must be separated by whitespace. |
| transport.kubernetes.reporter.mountPvcs | string | `""` | PVCs to mount into the reporter worker pods. Each entry must be in the format "pvcName->path|subPath,access", where "pvcName" is the name of the PVC to mount, "path" is the path inside the container to mount the PVC to, "subPath" is an optional subPath of the PVC to mount, and "access" is either "R" for read-only or "W" for read-write access. Multiple entries must be separated by whitespace. |
| transport.kubernetes.reporter.mountSecrets | string | `""` | Secrets to mount into the reporter worker pods. Each entry must be in the format "secret->path|subPath", where "secret" is the name of the Secret to mount, "path" is the path inside the container to mount the Secret to, and "subPath" is an optional subPath of the Secret to mount. |
| transport.kubernetes.scanner.cpuRequest | string | `""` | CPU request for scanner worker pods. If not set, no CPU request is defined. |
| transport.kubernetes.scanner.cpuLimit | string | `""` | CPU limit for scanner worker pods. If not set, no CPU limit is defined. |
| transport.kubernetes.scanner.memoryRequest | string | `"8Gi"` | Memory request for scanner worker pods. If not set, no memory request is defined. |
| transport.kubernetes.scanner.memoryLimit | string | `"8Gi"` | Memory limit for scanner worker pods. If not set, no memory limit is defined. |
| transport.kubernetes.scanner.javaOptions | string | `""` | Additional options for the JVM of the scanner worker pods, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). Empty by default, as local scanners like ScanCode run in separate processes, one per CPU, that need most of the memory. |
| transport.kubernetes.scanner.mountEmptyDirs | string | `""` | EmptyDir volumes to mount into the scanner worker pods. Each entry must be in the format "name->path|subPath", where "name" is the name of the EmptyDir volume, "path" is the path inside the container to mount the volume to, and "subPath" is an optional subPath of the volume to mount. Multiple entries must be separated by whitespace. |
| transport.kubernetes.scanner.mountPvcs | string | `""` | PVCs to mount into the scanner worker pods. Each entry must be in the format "pvcName->path|subPath,access", where "pvcName" is the name of the PVC to mount, "path" is the path inside the container to mount the PVC to, "subPath" is an optional subPath of the PVC to mount, and "access" is either "R" for read-only or "W" for read-write access. Multiple entries must be separated by whitespace. |
| transport.kubernetes.scanner.mountSecrets | string | `""` | Secrets to mount into the scanner worker pods. Each entry must be in the format "secret->path|subPath", where "secret" is the name of the Secret to mount, "path" is the path inside the container to mount the Secret to, and "subPath" is an optional subPath of the Secret to mount. |
| transport.rabbitmq.enabled | bool | `true` | If enabled, RabbitMQ is used as the message broker. |
| transport.rabbitmq.serverUri | string | `""` | The URI of the RabbitMQ server to connect to when using RabbitMQ as the message broker. Must be in the format amqp://username:password@host:port/vhost. |
| transport.rabbitmq.username | string | `""` | The username to use for connecting to the RabbitMQ server. |
| transport.rabbitmq.password | string | `""` | The password to use for connecting to the RabbitMQ server. Ignored if `existingSecret` is set. |
| transport.rabbitmq.existingSecret | string | `""` | Name of an existing secret to use for the RabbitMQ password, instead of setting it in plain text via `password`. |
| transport.rabbitmq.secretKeys.passwordKey | string | `"rabbitmq-password"` | Name of the key in the existing secret that contains the RabbitMQ password. |
| core.strategy | object | `{"type":"RollingUpdate"}` | Deployment strategy for the core component |
| core.uiHosts | string | `"localhost:5173,localhost:8082"` | Comma-separated list of hosts that are allowed for cross-origin request sharing (CORS) when accessing the API. This should usually include the host of the UI deployment. |
| core.service.port | int | `8081` | The port to use for the core service (API). |
| core.cli.keycloakBaseUrl | string | `""` | The Keycloak base URL the ORT Server CLI should use for authentication. |
| core.cli.keycloakRealm | string | `""` | The Keycloak realm the ORT Server CLI should use for authentication. |
| core.cli.keycloakClientId | string | `""` | The Keycloak client ID the ORT Server CLI should use for authentication. |
| core.keycloak.jwtUri | string | `"https://keycloak.ortserver.org/realms/master/protocol/openid-connect/certs"` | The URI of the Keycloak server's JWKS endpoint for validating JWTs. |
| core.keycloak.jwtIssuer | string | `"https://keycloak.ortserver.org/realms/master"` | The expected issuer claim in the JWTs. |
| core.keycloak.jwtAudience | string | `"ort-server"` | The expected audience claim in the JWTs. |
| core.keycloak.jwtRealm | string | `"ort-server"` | The realm to use for token validation. |
| core.keycloak.accessTokenUrl | string | `"https://keycloak.ortserver.org/realms/master/protocol/openid-connect/token"` | The URL of the Keycloak server's token endpoint for obtaining access tokens to call the Keycloak API. |
| core.keycloak.apiUrl | string | `"https://keycloak.ortserver.org/admin/realms/master"` | The URL of the Keycloak server's admin API endpoint. |
| core.keycloak.apiUser | string | `"ort-server"` | The username to use for authenticating to the Keycloak admin API. Set to an empty string when using the client credentials flow. |
| core.keycloak.apiSecret | string | `"ort-server"` | The password to use for authenticating to the Keycloak admin API. Ignored if `existingSecret` is set. |
| core.keycloak.existingSecret | string | `""` | Name of an existing secret to use for the Keycloak admin API password, instead of setting it in plain text via `apiSecret`. |
| core.keycloak.secretKeys.apiSecretKey | string | `"keycloak-api-secret"` | Name of the key in the existing secret that contains the Keycloak admin API password. |
| core.keycloak.clientId | string | `"admin-cli"` | The client ID to use for authenticating to the Keycloak admin API. |
| core.projections.leaseDurationSeconds | int | `300` | The duration of a lease on a projection build in seconds. |
| core.projections.maxParallelBuilds | int | `2` | The maximum number of projection builds running in parallel in one core instance. |
| core.projections.recoveryIntervalSeconds | int | `30` | The interval in seconds for claiming projection builds that were not started or were abandoned. |
| core.projections.maxAttempts | int | `3` | The maximum number of attempts before a failed projection build is not retried. |
| core.projections.retryDelaySeconds | int | `60` | The delay in seconds after which a failed projection build is retried. |
| core.projections.asyncRequestWaitMillis | int | `2000` | The maximum time in milliseconds a request with `Prefer: respond-async` waits for a projection build. |
| core.projections.syncRequestWaitMillis | int | `30000` | The maximum time in milliseconds other requests wait for a projection build to finish. |
| core.rateLimit.public.maxRequests | int | `100` | The maximum number of requests a client can send to public routes within the time window. Requests are counted per client IP. |
| core.rateLimit.public.windowMs | int | `60000` | The time window in milliseconds for the rate limit of public routes. |
| core.rateLimit.authorized.maxRequests | int | `1000` | The maximum number of requests a user can send to authorized routes within the time window. Requests are counted per user. |
| core.rateLimit.authorized.windowMs | int | `60000` | The time window in milliseconds for the rate limit of authorized routes. |
| core.trustedProxies | string | `nil` | Comma-separated list of IP addresses or ranges in CIDR notation of proxies that are trusted to set the `X-Forwarded-For` header, which is used to determine the client IP for rate limiting. If not set, loopback, private, and link-local addresses are trusted. Set to an empty string to ignore the header. Clients with a trusted address can choose their IP for the rate limit of public routes, so if clients connect from a private network, set this to the addresses of the actual proxies only, for example the pod CIDR of the ingress controller. |
| core.livenessProbe.enabled | bool | `true` | Enable livenessProbe for the core deployment |
| core.livenessProbe.initialDelaySeconds | int | `60` | Initial delay before the liveness probe is initiated |
| core.livenessProbe.periodSeconds | int | `10` | Period between liveness probe checks |
| core.livenessProbe.timeoutSeconds | int | `5` | Timeout for the liveness probe |
| core.livenessProbe.successThreshold | int | `1` | Minimum consecutive successes for the liveness probe to be considered successful |
| core.livenessProbe.failureThreshold | int | `6` | Minimum consecutive failures for the liveness probe to be considered failed |
| core.readinessProbe.enabled | bool | `false` | Enable readinessProbe for the core deployment |
| core.readinessProbe.initialDelaySeconds | int | `60` | Initial delay before the readiness probe is initiated |
| core.readinessProbe.periodSeconds | int | `10` | Period between readiness probe checks |
| core.readinessProbe.timeoutSeconds | int | `5` | Timeout for the readiness probe |
| core.readinessProbe.successThreshold | int | `1` | Minimum consecutive successes for the readiness probe to be considered successful |
| core.readinessProbe.failureThreshold | int | `6` | Minimum consecutive failures for the readiness probe to be considered failed |
| core.resources | object | `{"limits":{"cpu":2,"memory":"2Gi"},"requests":{"cpu":"500m","memory":"2Gi"}}` | CPU and memory requests and limits for the core deployment. See [Sizing the JVM-based components](#sizing-the-jvm-based-components) for how they affect the JVM. |
| core.javaOptions | string | `"-XX:+UseG1GC -XX:MaxRAMPercentage=70"` | Additional options for the JVM of core, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). By default, the G1 garbage collector is used, which performs better for a server application than the Serial GC that the JVM selects for small containers, and the maximum heap size is set to 70% of the memory limit. |
| core.database.connectionTimeout | int | `nil` | Maximum time in milliseconds to wait for a connection from the pool for the core. Overrides `database.connectionTimeout`. |
| core.database.idleTimeout | int | `nil` | Maximum time in milliseconds that a connection is allowed to sit idle in the pool of the core. Only has an effect if `minimumIdle` is lower than `maximumPoolSize`. Overrides `database.idleTimeout`. |
| core.database.keepaliveTime | int | `nil` | Interval in milliseconds in which idle connections of the core are tested for aliveness. Overrides `database.keepaliveTime`. |
| core.database.maxLifetime | int | `nil` | Maximum lifetime in milliseconds of a connection in the pool of the core. Overrides `database.maxLifetime`. |
| core.database.maximumPoolSize | int | `nil` | Maximum size of the connection pool of the core. Overrides `database.maximumPoolSize`. Should be at least the number of requests that core is expected to handle in parallel. |
| core.database.minimumIdle | int | `nil` | Minimum number of idle connections in the pool of the core. Overrides `database.minimumIdle`. If neither is set, but a maximum pool size is, the same value as for the maximum pool size is used. |
| core.nodeSelector | object | `{}` | Node labels for scheduling the core pods |
| core.tolerations | list | `[]` | Tolerations for scheduling the core pods |
| core.affinity | object | `{}` | Affinity rules for scheduling the core pods |
| core.topologySpreadConstraints | list | `[]` | Topology spread constraints for scheduling the core pods |
| core.podSecurityContext | object | `{}` | Pod security context for the core deployment |
| core.certificates.path | string | `""` | Path to a directory containing PEM-encoded certificates to import into the Java keystore at startup. Each file in the directory must contain one PEM-encoded certificate. When set, the container command is overridden to run the import script before starting the application. Typical usage: mount a Kubernetes Secret (one key per certificate) via extraVolumes and extraVolumeMounts, then set this to the mount path. |
| core.extraVolumes | list | `[]` | Additional volumes for the core deployment |
| core.extraVolumeMounts | list | `[]` | Additional volume mounts for the core deployment |
| core.extraEnv | list | `[]` | Additional environment variables for the core deployment. Must not contain variables that are already set by the chart, as duplicate entries are rejected by server-side apply. |
| core.extraInitContainers | list | `[]` | Additional init containers for the core deployment |
| orchestrator.strategy | object | `{"type":"RollingUpdate"}` | Deployment strategy for the orchestrator component |
| orchestrator.resources | object | `{"limits":{"cpu":1,"memory":"1Gi"},"requests":{"cpu":"100m","memory":"1Gi"}}` | CPU and memory requests and limits for the orchestrator deployment. See [Sizing the JVM-based components](#sizing-the-jvm-based-components) for how they affect the JVM. |
| orchestrator.livenessProbe.enabled | bool | `true` | Enable livenessProbe for the orchestrator deployment |
| orchestrator.livenessProbe.initialDelaySeconds | int | `30` | Initial delay before the liveness probe is initiated |
| orchestrator.livenessProbe.periodSeconds | int | `10` | Period between liveness probe checks |
| orchestrator.livenessProbe.timeoutSeconds | int | `5` | Timeout for the liveness probe |
| orchestrator.livenessProbe.successThreshold | int | `1` | Minimum consecutive successes for the liveness probe to be considered successful |
| orchestrator.livenessProbe.failureThreshold | int | `3` | Minimum consecutive failures for the liveness probe to be considered failed |
| orchestrator.readinessProbe.enabled | bool | `false` | Enable readinessProbe for the orchestrator deployment |
| orchestrator.readinessProbe.initialDelaySeconds | int | `30` | Initial delay before the readiness probe is initiated |
| orchestrator.readinessProbe.periodSeconds | int | `10` | Period between readiness probe checks |
| orchestrator.readinessProbe.timeoutSeconds | int | `5` | Timeout for the readiness probe |
| orchestrator.readinessProbe.successThreshold | int | `1` | Minimum consecutive successes for the readiness probe to be considered successful |
| orchestrator.readinessProbe.failureThreshold | int | `3` | Minimum consecutive failures for the readiness probe to be considered failed |
| orchestrator.javaOptions | string | `"-XX:+UseG1GC -XX:MaxRAMPercentage=60"` | Additional options for the JVM of the orchestrator, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). The options are not passed on to the worker pods, although they inherit the environment of the orchestrator. By default, the G1 garbage collector is used and the maximum heap size is set to 60% of the memory limit, which leaves enough memory for the non-heap memory of the JVM in the small default container. |
| orchestrator.database.connectionTimeout | int | `nil` | Maximum time in milliseconds to wait for a connection from the pool for the orchestrator. Overrides `database.connectionTimeout`. |
| orchestrator.database.idleTimeout | int | `nil` | Maximum time in milliseconds that a connection is allowed to sit idle in the pool of the orchestrator. Only has an effect if `minimumIdle` is lower than `maximumPoolSize`. Overrides `database.idleTimeout`. |
| orchestrator.database.keepaliveTime | int | `nil` | Interval in milliseconds in which idle connections of the orchestrator are tested for aliveness. Overrides `database.keepaliveTime`. |
| orchestrator.database.maxLifetime | int | `nil` | Maximum lifetime in milliseconds of a connection in the pool of the orchestrator. Overrides `database.maxLifetime`. |
| orchestrator.database.maximumPoolSize | int | `nil` | Maximum size of the connection pool of the orchestrator. Overrides `database.maximumPoolSize`. |
| orchestrator.database.minimumIdle | int | `nil` | Minimum number of idle connections in the pool of the orchestrator. Overrides `database.minimumIdle`. If neither is set, but a maximum pool size is, the same value as for the maximum pool size is used. |
| orchestrator.nodeSelector | object | `{}` | Node labels for scheduling the orchestrator pods |
| orchestrator.tolerations | list | `[]` | Tolerations for scheduling the orchestrator pods |
| orchestrator.affinity | object | `{}` | Affinity rules for scheduling the orchestrator pods |
| orchestrator.topologySpreadConstraints | list | `[]` | Topology spread constraints for scheduling the orchestrator pods |
| orchestrator.extraVolumes | list | `[]` | Additional volumes for the orchestrator deployment |
| orchestrator.extraVolumeMounts | list | `[]` | Additional volume mounts for the orchestrator deployment |
| orchestrator.extraEnv | list | `[]` | Additional environment variables for the orchestrator deployment. Must not contain variables that are already set by the chart, as duplicate entries are rejected by server-side apply. |
| orchestrator.extraInitContainers | list | `[]` | Additional init containers for the orchestrator deployment |
| tasks.resources | object | `{"limits":{"cpu":1,"memory":"1Gi"},"requests":{"cpu":"100m","memory":"256Mi"}}` | CPU and memory requests and limits for the task cron jobs. See [Sizing the JVM-based components](#sizing-the-jvm-based-components) for how they affect the JVM. |
| tasks.certificates.path | string | `""` | Path to a directory containing PEM-encoded certificates to import into the Java keystore at startup. Each file in the directory must contain one PEM-encoded certificate. When set, the container command is overridden to run the import script before starting the application. Typical usage: mount a Kubernetes Secret (one key per certificate) via extraVolumes and extraVolumeMounts, then set this to the mount path. |
| tasks.javaOptions | string | `""` | Additional options for the JVM of the task cron jobs, which are appended to the `JAVA_TOOL_OPTIONS` environment variable. See [Sizing the JVM-based components](#sizing-the-jvm-based-components). |
| tasks.database.connectionTimeout | int | `nil` | Maximum time in milliseconds to wait for a connection from the pool for the task cron jobs. Overrides `database.connectionTimeout`. |
| tasks.database.idleTimeout | int | `nil` | Maximum time in milliseconds that a connection is allowed to sit idle in the pool of the task cron jobs. Only has an effect if `minimumIdle` is lower than `maximumPoolSize`. Overrides `database.idleTimeout`. |
| tasks.database.keepaliveTime | int | `nil` | Interval in milliseconds in which idle connections of the task cron jobs are tested for aliveness. Overrides `database.keepaliveTime`. |
| tasks.database.maxLifetime | int | `nil` | Maximum lifetime in milliseconds of a connection in the pool of the task cron jobs. Overrides `database.maxLifetime`. |
| tasks.database.maximumPoolSize | int | `nil` | Maximum size of the connection pool of the task cron jobs. Overrides `database.maximumPoolSize`. |
| tasks.database.minimumIdle | int | `nil` | Minimum number of idle connections in the pool of the task cron jobs. Overrides `database.minimumIdle`. If neither is set, but a maximum pool size is, the same value as for the maximum pool size is used. |
| tasks.nodeSelector | object | `{}` | Node labels for scheduling the task cron job pods |
| tasks.tolerations | list | `[]` | Tolerations for scheduling the task cron job pods |
| tasks.affinity | object | `{}` | Affinity rules for scheduling the task cron job pods |
| tasks.topologySpreadConstraints | list | `[]` | Topology spread constraints for scheduling the task cron job pods |
| tasks.extraVolumes | list | `[]` | Additional volumes for the task cron jobs |
| tasks.extraVolumeMounts | list | `[]` | Additional volume mounts for the task cron jobs |
| tasks.extraEnv | list | `[]` | Additional environment variables for the task cron jobs. Must not contain variables that are already set by the chart, as duplicate entries are rejected by server-side apply. |
| tasks.extraInitContainers | list | `[]` | Additional init containers for the task cron jobs |
| tasks.configs[0].name | string | `"delete-old-ort-runs"` | Name of the task, which selects the task to run. Must not be changed. |
| tasks.configs[0].schedule | string | `"15 0 * * *"` | Cron schedule of the task. |
| tasks.configs[0].dataRetention.ortRunDays | int | `90` | Number of days to keep ORT runs. Older runs are deleted together with their data. |
| tasks.configs[1].name | string | `"delete-orphaned-entities"` | Name of the task, which selects the task to run. Must not be changed. |
| tasks.configs[1].schedule | string | `"30 1 * * *"` | Cron schedule of the task. |
| tasks.configs[1].vcsInfo.limit | int | `1024` | Maximum number of orphaned VCS info entries to delete in one task run. |
| tasks.configs[1].vcsInfo.chunkSize | int | `64` | Number of orphaned VCS info entries to delete in one transaction. |
| tasks.configs[1].remoteArtifacts.limit | int | `1024` | Maximum number of orphaned remote artifacts to delete in one task run. |
| tasks.configs[1].remoteArtifacts.chunkSize | int | `64` | Number of orphaned remote artifacts to delete in one transaction. |
| tasks.configs[1].snippets.limit | int | `1048576` | Maximum number of orphaned snippets to delete in one task run. |
| tasks.configs[1].snippets.chunkSize | int | `1024` | Number of orphaned snippets to delete in one transaction. |
| tasks.configs[1].snippetFindings.limit | int | `1048576` | Maximum number of orphaned snippet findings to delete in one task run. |
| tasks.configs[1].snippetFindings.chunkSize | int | `1024` | Number of orphaned snippet findings to delete in one transaction. |
| tasks.configs[2].name | string | `"kubernetes-reaper"` | Name of the task, which selects the task to run. Must not be changed. |
| tasks.configs[2].schedule | string | `"*/5 * * * *"` | Cron schedule of the task. |
| tasks.configs[2].reaperMaxAge | int | `600` | Minimum age in seconds of completed worker jobs before they are deleted. |
| tasks.configs[3].name | string | `"kubernetes-long-running-jobs-finder"` | Name of the task, which selects the task to run. Must not be changed. |
| tasks.configs[3].schedule | string | `"*/5 * * * *"` | Cron schedule of the task. |
| tasks.configs[3].timeouts.configWorker | int | `1` | Timeout in minutes after which a running Config worker job is considered stuck and is terminated. |
| tasks.configs[3].timeouts.analyzerWorker | int | `120` | Timeout in minutes after which a running Analyzer worker job is considered stuck and is terminated. |
| tasks.configs[3].timeouts.advisorWorker | int | `2` | Timeout in minutes after which a running Advisor worker job is considered stuck and is terminated. |
| tasks.configs[3].timeouts.scannerWorker | int | `1440` | Timeout in minutes after which a running Scanner worker job is considered stuck and is terminated. |
| tasks.configs[3].timeouts.evaluatorWorker | int | `5` | Timeout in minutes after which a running Evaluator worker job is considered stuck and is terminated. |
| tasks.configs[3].timeouts.reporterWorker | int | `30` | Timeout in minutes after which a running Reporter worker job is considered stuck and is terminated. |
| tasks.configs[3].timeouts.notifierWorker | int | `10` | Timeout in minutes after which a running Notifier worker job is considered stuck and is terminated. |
| tasks.configs[4].name | string | `"kubernetes-lost-jobs-finder"` | Name of the task, which selects the task to run. Must not be changed. |
| tasks.configs[4].schedule | string | `"*/2 * * * *"` | Cron schedule of the task. |
| tasks.configs[4].lostJobsMinAge | int | `30` | Minimum age in seconds of a job in the database before it is considered lost if no matching Kubernetes job exists. |
| tasks.configs[5].name | string | `"sync-keycloak-users"` | Name of the task, which selects the task to run. Must not be changed. |
| tasks.configs[5].schedule | string | `"0 * * * *"` | Cron schedule of the task. |
| tasks.configs[5].maxDeletedUsers | int | `5` | Number of users a sync may always mark deleted, or usernames whose roles it may remove. The larger of this count and the count calculated using maxDeletedShare applies. The role removal limit is checked only after the first successful sync. |
| tasks.configs[5].maxDeletedShare | float | `0.1` | Share of stored users a sync may mark deleted, or of usernames with role assignments whose roles it may remove (0 to 1). |
| tasks.configs[5].pageSize | int | `5000` | Number of users to request from Keycloak per page. |
| tasks.configs[6].name | string | `"delete-unused-projections"` | Name of the task, which selects the task to run. Must not be changed. |
| tasks.configs[6].schedule | string | `"45 2 * * *"` | Cron schedule of the task. Running it more often than daily is not useful, because the retention is configured in days and the last access time of projections is only updated once a day. |
| tasks.configs[6].retentionDays | int | `30` | Number of days to keep projections after their last access. Deleted projections are built again on their next request. Must be at least 2. |
| ui.strategy | object | `{"type":"RollingUpdate"}` | Deployment strategy for the UI component |
| ui.url | string | `""` | The URL under which the UI is reachable. It is used as the redirect URI after login and logout. If empty, the default of the UI image is used. |
| ui.apiUrl | string | `""` | The URL of the ORT Server API that the UI connects to. If empty, the default of the UI image is used. |
| ui.authority | string | `""` | The URL of the OpenID Connect authority (the Keycloak realm URL) used by the UI for authentication. If empty, the default of the UI image is used. |
| ui.clientId | string | `""` | The OpenID Connect client ID used by the UI for authentication. If empty, the default of the UI image is used. |
| ui.service.port | int | `8082` | The port to use for the UI service. |
| ui.resources | object | `{"limits":{"cpu":"500m","memory":"256Mi"},"requests":{"cpu":"50m","memory":"64Mi"}}` | CPU and memory requests and limits for the UI deployment |
| ui.nodeSelector | object | `{}` | Node labels for scheduling the UI pods |
| ui.tolerations | list | `[]` | Tolerations for scheduling the UI pods |
| ui.affinity | object | `{}` | Affinity rules for scheduling the UI pods |
| ui.topologySpreadConstraints | list | `[]` | Topology spread constraints for scheduling the UI pods |
| ui.livenessProbe.enabled | bool | `true` | Enable livenessProbe for the UI deployment |
| ui.livenessProbe.initialDelaySeconds | int | `15` | Initial delay before the liveness probe is initiated |
| ui.livenessProbe.periodSeconds | int | `10` | Period between liveness probe checks |
| ui.livenessProbe.timeoutSeconds | int | `5` | Timeout for the liveness probe |
| ui.livenessProbe.successThreshold | int | `1` | Minimum consecutive successes for the liveness probe to be considered successful |
| ui.livenessProbe.failureThreshold | int | `6` | Minimum consecutive failures for the liveness probe to be considered failed |
| ui.readinessProbe.enabled | bool | `true` | Enable readinessProbe for the UI deployment |
| ui.readinessProbe.initialDelaySeconds | int | `15` | Initial delay before the readiness probe is initiated |
| ui.readinessProbe.periodSeconds | int | `10` | Period between readiness probe checks |
| ui.readinessProbe.timeoutSeconds | int | `5` | Timeout for the readiness probe |
| ui.readinessProbe.successThreshold | int | `1` | Minimum consecutive successes for the readiness probe to be considered successful |
| ui.readinessProbe.failureThreshold | int | `6` | Minimum consecutive failures for the readiness probe to be considered failed |
| ui.extraVolumes | list | `[]` | Additional volumes for the UI deployment |
| ui.extraVolumeMounts | list | `[]` | Additional volume mounts for the UI deployment |
| extraObjects | list | `[]` | Additional Kubernetes objects to deploy with the chart. The objects are rendered as templates, so they can reference chart values. |

<!-- x-release-please-start-version -->
[version-badge]: https://img.shields.io/badge/Version-0.32.1%2Dinformational?style=flat-square
<!-- x-release-please-end -->
