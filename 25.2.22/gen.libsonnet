{
  autoscaling: {
    // Enable autoscaling for NGINX deployment
    //
    // Default: `false`
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    // Maximum number of replicas to scale out
    //
    // Default: `""`
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    // Minimum number of replicas to scale back
    //
    // Default: `""`
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    // Target CPU utilization percentage
    //
    // Default: `""`
    withTargetCPU(targetCPU): { autoscaling+: { targetCPU: targetCPU } },
    // Target Memory utilization percentage
    //
    // Default: `""`
    withTargetMemory(targetMemory): { autoscaling+: { targetMemory: targetMemory } },
  },
  backendTLSPolicy: {
    // Transforms each element using the function f.
    mapSubjectAltNames(f): { backendTLSPolicy+: { subjectAltNames: std.map(f, super.subjectAltNames) } },
    // Additional annotations for the BackendTLSPolicy resource
    withAnnotations(annotations): { backendTLSPolicy+: { annotations: annotations } },
    // Additional annotations for the BackendTLSPolicy resource
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { backendTLSPolicy+: { annotations+: annotations } },
    // Enable BackendTLSPolicy generation for NGINX. Ignored if `tls.enabled` is `false`.
    //
    // Default: `false`
    withEnabled(enabled): { backendTLSPolicy+: { enabled: enabled } },
    // SNI to connect to the backend, it must match the certificate served by the backend unless SubjectAltNames are specified.
    //
    // Default: `""`
    withHostname(hostname): { backendTLSPolicy+: { hostname: hostname } },
    // Additional labels for the BackendTLSPolicy resource
    withLabels(labels): { backendTLSPolicy+: { labels: labels } },
    // Additional labels for the BackendTLSPolicy resource
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { backendTLSPolicy+: { labels+: labels } },
    // List of Subject Alternative Names (SANs) to verify the backend certificate against.
    withSubjectAltNames(subjectAltNames): { backendTLSPolicy+: { subjectAltNames: if std.isArray(v=subjectAltNames) then subjectAltNames else [subjectAltNames] } },
    // List of Subject Alternative Names (SANs) to verify the backend certificate against.
    //
    // **Note:** This function appends passed data to existing values
    withSubjectAltNamesMixin(subjectAltNames): { backendTLSPolicy+: { subjectAltNames+: if std.isArray(v=subjectAltNames) then subjectAltNames else [subjectAltNames] } },
  },
  cloneStaticSiteFromGit: {
    fips: {
      // Configure FIPS mode for OpenSSL
      //
      // Default: `""`
      withOpenssl(openssl): { cloneStaticSiteFromGit+: { fips+: { openssl: openssl } } },
    },
    gitClone: {
      // Transforms each element using the function f.
      mapArgs(f): { cloneStaticSiteFromGit+: { gitClone+: { args: std.map(f, super.args) } } },
      // Transforms each element using the function f.
      mapCommand(f): { cloneStaticSiteFromGit+: { gitClone+: { command: std.map(f, super.command) } } },
      // Override default container args for git-clone-repository
      withArgs(args): { cloneStaticSiteFromGit+: { gitClone+: { args: if std.isArray(v=args) then args else [args] } } },
      // Override default container args for git-clone-repository
      //
      // **Note:** This function appends passed data to existing values
      withArgsMixin(args): { cloneStaticSiteFromGit+: { gitClone+: { args+: if std.isArray(v=args) then args else [args] } } },
      // Override default container command for git-clone-repository
      withCommand(command): { cloneStaticSiteFromGit+: { gitClone+: { command: if std.isArray(v=command) then command else [command] } } },
      // Override default container command for git-clone-repository
      //
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { cloneStaticSiteFromGit+: { gitClone+: { command+: if std.isArray(v=command) then command else [command] } } },
    },
    gitSync: {
      // Transforms each element using the function f.
      mapArgs(f): { cloneStaticSiteFromGit+: { gitSync+: { args: std.map(f, super.args) } } },
      // Transforms each element using the function f.
      mapCommand(f): { cloneStaticSiteFromGit+: { gitSync+: { command: std.map(f, super.command) } } },
      // Override default container args for git-repo-syncer
      withArgs(args): { cloneStaticSiteFromGit+: { gitSync+: { args: if std.isArray(v=args) then args else [args] } } },
      // Override default container args for git-repo-syncer
      //
      // **Note:** This function appends passed data to existing values
      withArgsMixin(args): { cloneStaticSiteFromGit+: { gitSync+: { args+: if std.isArray(v=args) then args else [args] } } },
      // Override default container command for git-repo-syncer
      withCommand(command): { cloneStaticSiteFromGit+: { gitSync+: { command: if std.isArray(v=command) then command else [command] } } },
      // Override default container command for git-repo-syncer
      //
      // **Note:** This function appends passed data to existing values
      withCommandMixin(command): { cloneStaticSiteFromGit+: { gitSync+: { command+: if std.isArray(v=command) then command else [command] } } },
      // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
      withResources(resources): { cloneStaticSiteFromGit+: { gitSync+: { resources: resources } } },
      // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { cloneStaticSiteFromGit+: { gitSync+: { resources+: resources } } },
      // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if cloneStaticSiteFromGit.gitSync.resources is set (cloneStaticSiteFromGit.gitSync.resources is recommended for production).
      //
      // Default: `"nano"`
      withResourcesPreset(resourcesPreset): { cloneStaticSiteFromGit+: { gitSync+: { resourcesPreset: resourcesPreset } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { cloneStaticSiteFromGit+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // Git image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { cloneStaticSiteFromGit+: { image+: { digest: digest } } },
      // Git image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { cloneStaticSiteFromGit+: { image+: { pullPolicy: pullPolicy } } },
      // Specify docker-registry secret names as an array
      withPullSecrets(pullSecrets): { cloneStaticSiteFromGit+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Specify docker-registry secret names as an array
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { cloneStaticSiteFromGit+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] Git image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { cloneStaticSiteFromGit+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/git] Git image repository
      //
      // Default: `"bitnami/git"`
      withRepository(repository): { cloneStaticSiteFromGit+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { cloneStaticSiteFromGit+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraEnvVars(f): { cloneStaticSiteFromGit+: { extraEnvVars: std.map(f, super.extraEnvVars) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { cloneStaticSiteFromGit+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Git branch to checkout
    //
    // Default: `""`
    withBranch(branch): { cloneStaticSiteFromGit+: { branch: branch } },
    // Get the server static content from a Git repository
    //
    // Default: `false`
    withEnabled(enabled): { cloneStaticSiteFromGit+: { enabled: enabled } },
    // Additional environment variables to set for the in the containers that clone static site from git
    withExtraEnvVars(extraEnvVars): { cloneStaticSiteFromGit+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Additional environment variables to set for the in the containers that clone static site from git
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvVarsMixin(extraEnvVars): { cloneStaticSiteFromGit+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } },
    // Secret with extra environment variables
    //
    // Default: `""`
    withExtraEnvVarsSecret(extraEnvVarsSecret): { cloneStaticSiteFromGit+: { extraEnvVarsSecret: extraEnvVarsSecret } },
    // Add extra volume mounts for the Git containers
    withExtraVolumeMounts(extraVolumeMounts): { cloneStaticSiteFromGit+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Add extra volume mounts for the Git containers
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { cloneStaticSiteFromGit+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    withFips(fips): { cloneStaticSiteFromGit+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { cloneStaticSiteFromGit+: { fips+: fips } },
    withGitClone(gitClone): { cloneStaticSiteFromGit+: { gitClone: gitClone } },
    // **Note:** This function merges passed data with existing values
    withGitCloneMixin(gitClone): { cloneStaticSiteFromGit+: { gitClone+: gitClone } },
    withGitSync(gitSync): { cloneStaticSiteFromGit+: { gitSync: gitSync } },
    // **Note:** This function merges passed data with existing values
    withGitSyncMixin(gitSync): { cloneStaticSiteFromGit+: { gitSync+: gitSync } },
    withImage(image): { cloneStaticSiteFromGit+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { cloneStaticSiteFromGit+: { image+: image } },
    // Interval for sidecar container pull from the Git repository
    //
    // Default: `60`
    withInterval(interval): { cloneStaticSiteFromGit+: { interval: interval } },
    // Git Repository to clone static content from
    //
    // Default: `""`
    withRepository(repository): { cloneStaticSiteFromGit+: { repository: repository } },
  },
  // Values of the `common` subchart.
  common: {
    // Default: `"common-chart"`
    withExampleValue(exampleValue): { common+: { exampleValue: exampleValue } },
  },
  containerPorts: {
    // Sets http port inside NGINX container
    //
    // Default: `8080`
    withHttp(http): { containerPorts+: { http: http } },
    // Sets https port inside NGINX container
    //
    // Default: `8443`
    withHttps(https): { containerPorts+: { https: https } },
  },
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      // List of capabilities to be dropped
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // List of capabilities to be dropped
      //
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Set container's Security Context seccomp profile
      //
      // Default: `"RuntimeDefault"`
      withType(type): { containerSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Set container's Security Context allowPrivilegeEscalation
    //
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Enabled containers' Security Context
    //
    // Default: `true`
    withEnabled(enabled): { containerSecurityContext+: { enabled: enabled } },
    // Set container's Security Context privileged
    //
    // Default: `false`
    withPrivileged(privileged): { containerSecurityContext+: { privileged: privileged } },
    // Set container's Security Context readOnlyRootFilesystem
    //
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Set containers' Security Context runAsGroup
    //
    // Default: `1001`
    withRunAsGroup(runAsGroup): { containerSecurityContext+: { runAsGroup: runAsGroup } },
    // Set container's Security Context runAsNonRoot
    //
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    // Set containers' Security Context runAsUser
    //
    // Default: `1001`
    withRunAsUser(runAsUser): { containerSecurityContext+: { runAsUser: runAsUser } },
    // [object,nullable] Set SELinux options in container
    withSeLinuxOptions(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions: seLinuxOptions } },
    // [object,nullable] Set SELinux options in container
    //
    // **Note:** This function merges passed data with existing values
    withSeLinuxOptionsMixin(seLinuxOptions): { containerSecurityContext+: { seLinuxOptions+: seLinuxOptions } },
    withSeccompProfile(seccompProfile): { containerSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { containerSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  contextIncludes: {
    // Custom configuration for the events context
    //
    // Default: `""`
    withEvents(events): { contextIncludes+: { events: events } },
    // Custom configuration for the http context
    //
    // Default: `""`
    withHttp(http): { contextIncludes+: { http: http } },
    // Custom configuration for the main context
    //
    // Default: `""`
    withMain(main): { contextIncludes+: { main: main } },
  },
  diagnosticMode: {
    // Transforms each element using the function f.
    mapArgs(f): { diagnosticMode+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapCommand(f): { diagnosticMode+: { command: std.map(f, super.command) } },
    // Args to override all containers in the the deployment(s)/statefulset(s)
    withArgs(args): { diagnosticMode+: { args: if std.isArray(v=args) then args else [args] } },
    // Args to override all containers in the the deployment(s)/statefulset(s)
    //
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { diagnosticMode+: { args+: if std.isArray(v=args) then args else [args] } },
    // Command to override all containers in the the deployment(s)/statefulset(s)
    withCommand(command): { diagnosticMode+: { command: if std.isArray(v=command) then command else [command] } },
    // Command to override all containers in the the deployment(s)/statefulset(s)
    //
    // **Note:** This function appends passed data to existing values
    withCommandMixin(command): { diagnosticMode+: { command+: if std.isArray(v=command) then command else [command] } },
    // Enable diagnostic mode (all probes will be disabled and the command will be overridden)
    //
    // Default: `false`
    withEnabled(enabled): { diagnosticMode+: { enabled: enabled } },
  },
  fips: {
    // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
    //
    // Default: `""`
    withOpenssl(openssl): { fips+: { openssl: openssl } },
  },
  global: {
    compatibility: {
      openshift: {
        // Adapt the securityContext sections of the deployment to make them compatible with Openshift restricted-v2 SCC: remove runAsUser, runAsGroup and fsGroup and let the platform use their allowed default IDs. Possible values: auto (apply if the detected running cluster is Openshift), force (perform the adaptation always), disabled (do not perform adaptation)
        //
        // Default: `"auto"`
        withAdaptSecurityContext(adaptSecurityContext): { global+: { compatibility+: { openshift+: { adaptSecurityContext: adaptSecurityContext } } } },
      },
      withOpenshift(openshift): { global+: { compatibility+: { openshift: openshift } } },
      // **Note:** This function merges passed data with existing values
      withOpenshiftMixin(openshift): { global+: { compatibility+: { openshift+: openshift } } },
    },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    security: {
      // Allows skipping image verification
      //
      // Default: `false`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    // Kubernetes cluster domain
    //
    // Default: `"cluster.local"`
    withClusterDomain(clusterDomain): { global+: { clusterDomain: clusterDomain } },
    withCompatibility(compatibility): { global+: { compatibility: compatibility } },
    // **Note:** This function merges passed data with existing values
    withCompatibilityMixin(compatibility): { global+: { compatibility+: compatibility } },
    // Default value for the FIPS configuration (allowed values: '', restricted, relaxed, off). Can be overridden by the 'fips' object
    //
    // Default: `"restricted"`
    withDefaultFips(defaultFips): { global+: { defaultFips: defaultFips } },
    // Global Docker registry secret names as an array
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Global Docker image registry
    //
    // Default: `""`
    withImageRegistry(imageRegistry): { global+: { imageRegistry: imageRegistry } },
    withSecurity(security): { global+: { security: security } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
  },
  healthIngress: {
    // Transforms each element using the function f.
    mapExtraHosts(f): { healthIngress+: { extraHosts: std.map(f, super.extraHosts) } },
    // Transforms each element using the function f.
    mapExtraPaths(f): { healthIngress+: { extraPaths: std.map(f, super.extraPaths) } },
    // Transforms each element using the function f.
    mapExtraRules(f): { healthIngress+: { extraRules: std.map(f, super.extraRules) } },
    // Transforms each element using the function f.
    mapExtraTls(f): { healthIngress+: { extraTls: std.map(f, super.extraTls) } },
    // Transforms each element using the function f.
    mapSecrets(f): { healthIngress+: { secrets: std.map(f, super.secrets) } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    withAnnotations(annotations): { healthIngress+: { annotations: annotations } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { healthIngress+: { annotations+: annotations } },
    // Set to true to enable health ingress record generation
    //
    // Default: `false`
    withEnabled(enabled): { healthIngress+: { enabled: enabled } },
    // An array with additional hostname(s) to be covered with the ingress record
    withExtraHosts(extraHosts): { healthIngress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // An array with additional hostname(s) to be covered with the ingress record
    //
    // **Note:** This function appends passed data to existing values
    withExtraHostsMixin(extraHosts): { healthIngress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // An array with additional arbitrary paths that may need to be added to the ingress under the main host
    withExtraPaths(extraPaths): { healthIngress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // An array with additional arbitrary paths that may need to be added to the ingress under the main host
    //
    // **Note:** This function appends passed data to existing values
    withExtraPathsMixin(extraPaths): { healthIngress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // The list of additional rules to be added to this ingress record. Evaluated as a template
    withExtraRules(extraRules): { healthIngress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // The list of additional rules to be added to this ingress record. Evaluated as a template
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { healthIngress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // TLS configuration for additional hostnames to be covered
    withExtraTls(extraTls): { healthIngress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // TLS configuration for additional hostnames to be covered
    //
    // **Note:** This function appends passed data to existing values
    withExtraTlsMixin(extraTls): { healthIngress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // When the health ingress is enabled, a host pointing to this will be created
    //
    // Default: `"example.local"`
    withHostname(hostname): { healthIngress+: { hostname: hostname } },
    // IngressClass that will be be used to implement the Ingress (Kubernetes 1.18+)
    //
    // Default: `""`
    withIngressClassName(ingressClassName): { healthIngress+: { ingressClassName: ingressClassName } },
    // Default path for the ingress record
    //
    // Default: `"/"`
    withPath(path): { healthIngress+: { path: path } },
    // Ingress path type
    //
    // Default: `"ImplementationSpecific"`
    withPathType(pathType): { healthIngress+: { pathType: pathType } },
    // TLS Secret configuration
    withSecrets(secrets): { healthIngress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } },
    // TLS Secret configuration
    //
    // **Note:** This function appends passed data to existing values
    withSecretsMixin(secrets): { healthIngress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } },
    // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
    //
    // Default: `false`
    withSelfSigned(selfSigned): { healthIngress+: { selfSigned: selfSigned } },
    // Enable TLS configuration for the hostname defined at `healthIngress.hostname` parameter
    //
    // Default: `false`
    withTls(tls): { healthIngress+: { tls: tls } },
  },
  httpRoute: {
    // Transforms each element using the function f.
    mapExtraRules(f): { httpRoute+: { extraRules: std.map(f, super.extraRules) } },
    // Transforms each element using the function f.
    mapFilters(f): { httpRoute+: { filters: std.map(f, super.filters) } },
    // Transforms each element using the function f.
    mapHostnames(f): { httpRoute+: { hostnames: std.map(f, super.hostnames) } },
    // Transforms each element using the function f.
    mapMatches(f): { httpRoute+: { matches: std.map(f, super.matches) } },
    // Transforms each element using the function f.
    mapParentRefs(f): { httpRoute+: { parentRefs: std.map(f, super.parentRefs) } },
    // Helpers to construct a single item of `matches`.
    //
    // [array] List of match rules applied to the HTTPRoute for the default svc backend reference
    matches: {
      path: {
        // Default: `"PathPrefix"`
        withType(type): { path+: { type: type } },
        // Default: `"/"`
        withValue(value): { path+: { value: value } },
      },
      withPath(path): { path: path },
      // **Note:** This function merges passed data with existing values
      withPathMixin(path): { path+: path },
    },
    // Additional annotations for the HTTPRoute resource
    withAnnotations(annotations): { httpRoute+: { annotations: annotations } },
    // Additional annotations for the HTTPRoute resource
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { httpRoute+: { annotations+: annotations } },
    // Enable HTTPRoute generation for NGINX
    //
    // Default: `false`
    withEnabled(enabled): { httpRoute+: { enabled: enabled } },
    // List of extra rules applied to the HTTPRoute
    withExtraRules(extraRules): { httpRoute+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // List of extra rules applied to the HTTPRoute
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { httpRoute+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // List of filter rules applied to the HTTPRoute for the default svc backend reference
    withFilters(filters): { httpRoute+: { filters: if std.isArray(v=filters) then filters else [filters] } },
    // List of filter rules applied to the HTTPRoute for the default svc backend reference
    //
    // **Note:** This function appends passed data to existing values
    withFiltersMixin(filters): { httpRoute+: { filters+: if std.isArray(v=filters) then filters else [filters] } },
    // [array] List of hostnames matching HTTP header
    withHostnames(hostnames): { httpRoute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // [array] List of hostnames matching HTTP header
    //
    // **Note:** This function appends passed data to existing values
    withHostnamesMixin(hostnames): { httpRoute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } },
    // Additional labels for the HTTPRoute resource
    withLabels(labels): { httpRoute+: { labels: labels } },
    // Additional labels for the HTTPRoute resource
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { httpRoute+: { labels+: labels } },
    // [array] List of match rules applied to the HTTPRoute for the default svc backend reference
    withMatches(matches): { httpRoute+: { matches: if std.isArray(v=matches) then matches else [matches] } },
    // [array] List of match rules applied to the HTTPRoute for the default svc backend reference
    //
    // **Note:** This function appends passed data to existing values
    withMatchesMixin(matches): { httpRoute+: { matches+: if std.isArray(v=matches) then matches else [matches] } },
    // Gateways the HTTPRoute is attached to. If unspecified, it'll be attached to Gateway named 'gateway' in the same namespace.
    withParentRefs(parentRefs): { httpRoute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
    // Gateways the HTTPRoute is attached to. If unspecified, it'll be attached to Gateway named 'gateway' in the same namespace.
    //
    // **Note:** This function appends passed data to existing values
    withParentRefsMixin(parentRefs): { httpRoute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } },
  },
  image: {
    // Transforms each element using the function f.
    mapPullSecrets(f): { image+: { pullSecrets: std.map(f, super.pullSecrets) } },
    // Set to true if you would like to see extra information on logs
    //
    // Default: `false`
    withDebug(debug): { image+: { debug: debug } },
    // NGINX image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
    //
    // Default: `""`
    withDigest(digest): { image+: { digest: digest } },
    // NGINX image pull policy
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Specify docker-registry secret names as an array
    withPullSecrets(pullSecrets): { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // Specify docker-registry secret names as an array
    //
    // **Note:** This function appends passed data to existing values
    withPullSecretsMixin(pullSecrets): { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } },
    // [default: REGISTRY_NAME] NGINX image registry
    //
    // Default: `"registry-1.docker.io"`
    withRegistry(registry): { image+: { registry: registry } },
    // [default: REPOSITORY_NAME/nginx] NGINX image repository
    //
    // Default: `"bitnami/nginx"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"latest"`
    withTag(tag): { image+: { tag: tag } },
  },
  ingress: {
    // Transforms each element using the function f.
    mapExtraHosts(f): { ingress+: { extraHosts: std.map(f, super.extraHosts) } },
    // Transforms each element using the function f.
    mapExtraPaths(f): { ingress+: { extraPaths: std.map(f, super.extraPaths) } },
    // Transforms each element using the function f.
    mapExtraRules(f): { ingress+: { extraRules: std.map(f, super.extraRules) } },
    // Transforms each element using the function f.
    mapExtraTls(f): { ingress+: { extraTls: std.map(f, super.extraTls) } },
    // Transforms each element using the function f.
    mapSecrets(f): { ingress+: { secrets: std.map(f, super.secrets) } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // Additional annotations for the Ingress resource. To enable certificate autogeneration, place here your cert-manager annotations.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Force Ingress API version (automatically detected if not set)
    //
    // Default: `""`
    withApiVersion(apiVersion): { ingress+: { apiVersion: apiVersion } },
    // Set to true to enable ingress record generation
    //
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    // The list of additional hostnames to be covered with this ingress record.
    withExtraHosts(extraHosts): { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // The list of additional hostnames to be covered with this ingress record.
    //
    // **Note:** This function appends passed data to existing values
    withExtraHostsMixin(extraHosts): { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } },
    // Any additional arbitrary paths that may need to be added to the ingress under the main host.
    withExtraPaths(extraPaths): { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // Any additional arbitrary paths that may need to be added to the ingress under the main host.
    //
    // **Note:** This function appends passed data to existing values
    withExtraPathsMixin(extraPaths): { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } },
    // The list of additional rules to be added to this ingress record. Evaluated as a template
    withExtraRules(extraRules): { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // The list of additional rules to be added to this ingress record. Evaluated as a template
    //
    // **Note:** This function appends passed data to existing values
    withExtraRulesMixin(extraRules): { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } },
    // The tls configuration for additional hostnames to be covered with this ingress record.
    withExtraTls(extraTls): { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // The tls configuration for additional hostnames to be covered with this ingress record.
    //
    // **Note:** This function appends passed data to existing values
    withExtraTlsMixin(extraTls): { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } },
    // Default host for the ingress resource
    //
    // Default: `"nginx.local"`
    withHostname(hostname): { ingress+: { hostname: hostname } },
    // Set the ingerssClassName on the ingress record for k8s 1.18+
    //
    // Default: `""`
    withIngressClassName(ingressClassName): { ingress+: { ingressClassName: ingressClassName } },
    // The Path to NGINX. You may need to set this to '/*' in order to use this with ALB ingress controllers.
    //
    // Default: `"/"`
    withPath(path): { ingress+: { path: path } },
    // Ingress path type
    //
    // Default: `"ImplementationSpecific"`
    withPathType(pathType): { ingress+: { pathType: pathType } },
    // If you're providing your own certificates, please use this to add the certificates as secrets
    withSecrets(secrets): { ingress+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } },
    // If you're providing your own certificates, please use this to add the certificates as secrets
    //
    // **Note:** This function appends passed data to existing values
    withSecretsMixin(secrets): { ingress+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } },
    // Create a TLS secret for this ingress record using self-signed certificates generated by Helm
    //
    // Default: `false`
    withSelfSigned(selfSigned): { ingress+: { selfSigned: selfSigned } },
    // Create TLS Secret
    //
    // Default: `false`
    withTls(tls): { ingress+: { tls: tls } },
    // Adds www subdomain to default cert
    //
    // Default: `false`
    withTlsWwwPrefix(tlsWwwPrefix): { ingress+: { tlsWwwPrefix: tlsWwwPrefix } },
  },
  livenessProbe: {
    // Enable livenessProbe
    //
    // Default: `true`
    withEnabled(enabled): { livenessProbe+: { enabled: enabled } },
    // Failure threshold for livenessProbe
    //
    // Default: `6`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for livenessProbe
    //
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for livenessProbe
    //
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for livenessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for livenessProbe
    //
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapArgs(f): { args: std.map(f, super.args) },
  // Transforms each element using the function f.
  mapCommand(f): { command: std.map(f, super.command) },
  // Transforms each element using the function f.
  mapExistingContextEventsConfigmaps(f): { existingContextEventsConfigmaps: std.map(f, super.existingContextEventsConfigmaps) },
  // Transforms each element using the function f.
  mapExistingContextHttpConfigmaps(f): { existingContextHttpConfigmaps: std.map(f, super.existingContextHttpConfigmaps) },
  // Transforms each element using the function f.
  mapExistingContextMainConfigmaps(f): { existingContextMainConfigmaps: std.map(f, super.existingContextMainConfigmaps) },
  // Transforms each element using the function f.
  mapExtraContainerPorts(f): { extraContainerPorts: std.map(f, super.extraContainerPorts) },
  // Transforms each element using the function f.
  mapExtraDeploy(f): { extraDeploy: std.map(f, super.extraDeploy) },
  // Transforms each element using the function f.
  mapExtraEnvVars(f): { extraEnvVars: std.map(f, super.extraEnvVars) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapInitContainers(f): { initContainers: std.map(f, super.initContainers) },
  // Transforms each element using the function f.
  mapSidecars(f): { sidecars: std.map(f, super.sidecars) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Transforms each element using the function f.
  mapTopologySpreadConstraints(f): { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) },
  metrics: {
    containerPorts: {
      // Prometheus exporter container port
      //
      // Default: `9113`
      withMetrics(metrics): { metrics+: { containerPorts+: { metrics: metrics } } },
    },
    fips: {
      // Configure Golang FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `"restricted"`
      withGolang(golang): { metrics+: { fips+: { golang: golang } } },
      // Configure OpenSSL FIPS mode: '', 'restricted', 'relaxed', 'off'. If empty (""), 'global.defaultFips' would be used
      //
      // Default: `""`
      withOpenssl(openssl): { metrics+: { fips+: { openssl: openssl } } },
    },
    image: {
      // Transforms each element using the function f.
      mapPullSecrets(f): { metrics+: { image+: { pullSecrets: std.map(f, super.pullSecrets) } } },
      // NGINX Prometheus exporter image digest in the way sha256:aa.... Please note this parameter, if set, will override the tag
      //
      // Default: `""`
      withDigest(digest): { metrics+: { image+: { digest: digest } } },
      // NGINX Prometheus exporter image pull policy
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { metrics+: { image+: { pullPolicy: pullPolicy } } },
      // Specify docker-registry secret names as an array
      withPullSecrets(pullSecrets): { metrics+: { image+: { pullSecrets: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // Specify docker-registry secret names as an array
      //
      // **Note:** This function appends passed data to existing values
      withPullSecretsMixin(pullSecrets): { metrics+: { image+: { pullSecrets+: if std.isArray(v=pullSecrets) then pullSecrets else [pullSecrets] } } },
      // [default: REGISTRY_NAME] NGINX Prometheus exporter image registry
      //
      // Default: `"registry-1.docker.io"`
      withRegistry(registry): { metrics+: { image+: { registry: registry } } },
      // [default: REPOSITORY_NAME/nginx-exporter] NGINX Prometheus exporter image repository
      //
      // Default: `"bitnami/nginx-exporter"`
      withRepository(repository): { metrics+: { image+: { repository: repository } } },
      // Default: `"latest"`
      withTag(tag): { metrics+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable livenessProbe
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { livenessProbe+: { enabled: enabled } } },
      // Failure threshold for livenessProbe
      //
      // Default: `2`
      withFailureThreshold(failureThreshold): { metrics+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for livenessProbe
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for livenessProbe
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { metrics+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for livenessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for livenessProbe
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { metrics+: { extraArgs: std.map(f, super.extraArgs) } },
    prometheusRule: {
      // Transforms each element using the function f.
      mapRules(f): { metrics+: { prometheusRule+: { rules: std.map(f, super.rules) } } },
      // Additional labels that can be used so PrometheusRule will be discovered by Prometheus
      withAdditionalLabels(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels: additionalLabels } } },
      // Additional labels that can be used so PrometheusRule will be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalLabelsMixin(additionalLabels): { metrics+: { prometheusRule+: { additionalLabels+: additionalLabels } } },
      // if `true`, creates a Prometheus Operator PrometheusRule (also requires `metrics.enabled` to be `true` and `metrics.prometheusRule.rules`)
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { prometheusRule+: { enabled: enabled } } },
      // Namespace for the PrometheusRule Resource (defaults to the Release Namespace)
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { prometheusRule+: { namespace: namespace } } },
      // Prometheus Rule definitions
      withRules(rules): { metrics+: { prometheusRule+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // Prometheus Rule definitions
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { metrics+: { prometheusRule+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    readinessProbe: {
      // Enable readinessProbe
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { readinessProbe+: { enabled: enabled } } },
      // Failure threshold for readinessProbe
      //
      // Default: `2`
      withFailureThreshold(failureThreshold): { metrics+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for readinessProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for readinessProbe
      //
      // Default: `30`
      withPeriodSeconds(periodSeconds): { metrics+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for readinessProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for readinessProbe
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    securityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { metrics+: { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        // List of capabilities to be dropped
        withDrop(drop): { metrics+: { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // List of capabilities to be dropped
        //
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { metrics+: { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Set NGINX Exporter container's Security Context seccomp profile
        //
        // Default: `"RuntimeDefault"`
        withType(type): { metrics+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Set NGINX Exporter container's Security Context allowPrivilegeEscalation
      //
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { metrics+: { securityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { metrics+: { securityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { metrics+: { securityContext+: { capabilities+: capabilities } } },
      // Enabled NGINX Exporter containers' Security Context
      //
      // Default: `true`
      withEnabled(enabled): { metrics+: { securityContext+: { enabled: enabled } } },
      // Set NGINX Exporter container's Security Context privileged
      //
      // Default: `false`
      withPrivileged(privileged): { metrics+: { securityContext+: { privileged: privileged } } },
      // Set NGINX Exporter container's Security Context readOnlyRootFilesystem
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { metrics+: { securityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Set NGINX Exporter container's Security Context runAsGroup
      //
      // Default: `1001`
      withRunAsGroup(runAsGroup): { metrics+: { securityContext+: { runAsGroup: runAsGroup } } },
      // Set NGINX Exporter container's Security Context runAsNonRoot
      //
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { metrics+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Set NGINX Exporter container's Security Context runAsUser
      //
      // Default: `1001`
      withRunAsUser(runAsUser): { metrics+: { securityContext+: { runAsUser: runAsUser } } },
      // [object,nullable] Set SELinux options in container
      withSeLinuxOptions(seLinuxOptions): { metrics+: { securityContext+: { seLinuxOptions: seLinuxOptions } } },
      // [object,nullable] Set SELinux options in container
      //
      // **Note:** This function merges passed data with existing values
      withSeLinuxOptionsMixin(seLinuxOptions): { metrics+: { securityContext+: { seLinuxOptions+: seLinuxOptions } } },
      withSeccompProfile(seccompProfile): { metrics+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { metrics+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    service: {
      // [object] Annotations for the Prometheus exporter service
      annotations: {
        // Default: `"{{ .Values.metrics.service.port }}"`
        withPrometheusIoPort(prometheusIoPort): { metrics+: { service+: { annotations+: { 'prometheus.io/port': prometheusIoPort } } } },
        // Default: `"true"`
        withPrometheusIoScrape(prometheusIoScrape): { metrics+: { service+: { annotations+: { 'prometheus.io/scrape': prometheusIoScrape } } } },
      },
      // [object] Annotations for the Prometheus exporter service
      withAnnotations(annotations): { metrics+: { service+: { annotations: annotations } } },
      // [object] Annotations for the Prometheus exporter service
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { metrics+: { service+: { annotations+: annotations } } },
      // NGINX Prometheus exporter service port
      //
      // Default: `9113`
      withPort(port): { metrics+: { service+: { port: port } } },
    },
    serviceMonitor: {
      // Transforms each element using the function f.
      mapMetricRelabelings(f): { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } },
      // Transforms each element using the function f.
      mapRelabelings(f): { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } },
      // Creates a Prometheus Operator ServiceMonitor (also requires `metrics.enabled` to be `true`)
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { serviceMonitor+: { enabled: enabled } } },
      // honorLabels chooses the metric's labels on collisions with target labels
      //
      // Default: `false`
      withHonorLabels(honorLabels): { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } },
      // Interval at which metrics should be scraped.
      //
      // Default: `""`
      withInterval(interval): { metrics+: { serviceMonitor+: { interval: interval } } },
      // The name of the label on the target service to use as the job name in prometheus.
      //
      // Default: `""`
      withJobLabel(jobLabel): { metrics+: { serviceMonitor+: { jobLabel: jobLabel } } },
      // Additional labels that can be used so PodMonitor will be discovered by Prometheus
      withLabels(labels): { metrics+: { serviceMonitor+: { labels: labels } } },
      // Additional labels that can be used so PodMonitor will be discovered by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { metrics+: { serviceMonitor+: { labels+: labels } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      withMetricRelabelings(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // MetricRelabelConfigs to apply to samples before ingestion
      //
      // **Note:** This function appends passed data to existing values
      withMetricRelabelingsMixin(metricRelabelings): { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } },
      // Namespace in which Prometheus is running
      //
      // Default: `""`
      withNamespace(namespace): { metrics+: { serviceMonitor+: { namespace: namespace } } },
      // RelabelConfigs to apply to samples before scraping
      withRelabelings(relabelings): { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // RelabelConfigs to apply to samples before scraping
      //
      // **Note:** This function appends passed data to existing values
      withRelabelingsMixin(relabelings): { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } },
      // Timeout after which the scrape is ended
      //
      // Default: `""`
      withScrapeTimeout(scrapeTimeout): { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } },
      // Prometheus instance selector labels
      withSelector(selector): { metrics+: { serviceMonitor+: { selector: selector } } },
      // Prometheus instance selector labels
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { metrics+: { serviceMonitor+: { selector+: selector } } },
      // [object] TLS configuration used for scrape endpoints used by Prometheus
      withTlsConfig(tlsConfig): { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } },
      // [object] TLS configuration used for scrape endpoints used by Prometheus
      //
      // **Note:** This function merges passed data with existing values
      withTlsConfigMixin(tlsConfig): { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } },
    },
    startupProbe: {
      // Enable startupProbe
      //
      // Default: `false`
      withEnabled(enabled): { metrics+: { startupProbe+: { enabled: enabled } } },
      // Failure threshold for startupProbe
      //
      // Default: `10`
      withFailureThreshold(failureThreshold): { metrics+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Initial delay seconds for startupProbe
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { metrics+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Period seconds for startupProbe
      //
      // Default: `5`
      withPeriodSeconds(periodSeconds): { metrics+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Success threshold for startupProbe
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { metrics+: { startupProbe+: { successThreshold: successThreshold } } },
      // Timeout seconds for startupProbe
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { metrics+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    withContainerPorts(containerPorts): { metrics+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { metrics+: { containerPorts+: containerPorts } },
    // Override default metrics liveness probe
    withCustomLivenessProbe(customLivenessProbe): { metrics+: { customLivenessProbe: customLivenessProbe } },
    // Override default metrics liveness probe
    //
    // **Note:** This function merges passed data with existing values
    withCustomLivenessProbeMixin(customLivenessProbe): { metrics+: { customLivenessProbe+: customLivenessProbe } },
    // Override default metrics readiness probe
    withCustomReadinessProbe(customReadinessProbe): { metrics+: { customReadinessProbe: customReadinessProbe } },
    // Override default metrics readiness probe
    //
    // **Note:** This function merges passed data with existing values
    withCustomReadinessProbeMixin(customReadinessProbe): { metrics+: { customReadinessProbe+: customReadinessProbe } },
    // Override default metrics startup probe
    withCustomStartupProbe(customStartupProbe): { metrics+: { customStartupProbe: customStartupProbe } },
    // Override default metrics startup probe
    //
    // **Note:** This function merges passed data with existing values
    withCustomStartupProbeMixin(customStartupProbe): { metrics+: { customStartupProbe+: customStartupProbe } },
    // Start a Prometheus exporter sidecar container
    //
    // Default: `false`
    withEnabled(enabled): { metrics+: { enabled: enabled } },
    // Extra arguments for Prometheus exporter
    withExtraArgs(extraArgs): { metrics+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Extra arguments for Prometheus exporter
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { metrics+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    withFips(fips): { metrics+: { fips: fips } },
    // **Note:** This function merges passed data with existing values
    withFipsMixin(fips): { metrics+: { fips+: fips } },
    withImage(image): { metrics+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { metrics+: { image+: image } },
    withLivenessProbe(livenessProbe): { metrics+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { metrics+: { livenessProbe+: livenessProbe } },
    // Additional annotations for NGINX Prometheus exporter pod(s)
    withPodAnnotations(podAnnotations): { metrics+: { podAnnotations: podAnnotations } },
    // Additional annotations for NGINX Prometheus exporter pod(s)
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { metrics+: { podAnnotations+: podAnnotations } },
    // NGINX Container Status Port scraped by Prometheus Exporter
    //
    // Default: `""`
    withPort(port): { metrics+: { port: port } },
    withPrometheusRule(prometheusRule): { metrics+: { prometheusRule: prometheusRule } },
    // **Note:** This function merges passed data with existing values
    withPrometheusRuleMixin(prometheusRule): { metrics+: { prometheusRule+: prometheusRule } },
    withReadinessProbe(readinessProbe): { metrics+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { metrics+: { readinessProbe+: readinessProbe } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    withResources(resources): { metrics+: { resources: resources } },
    // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { metrics+: { resources+: resources } },
    // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if metrics.resources is set (metrics.resources is recommended for production).
    //
    // Default: `"nano"`
    withResourcesPreset(resourcesPreset): { metrics+: { resourcesPreset: resourcesPreset } },
    withSecurityContext(securityContext): { metrics+: { securityContext: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { metrics+: { securityContext+: securityContext } },
    withService(service): { metrics+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { metrics+: { service+: service } },
    withServiceMonitor(serviceMonitor): { metrics+: { serviceMonitor: serviceMonitor } },
    // **Note:** This function merges passed data with existing values
    withServiceMonitorMixin(serviceMonitor): { metrics+: { serviceMonitor+: serviceMonitor } },
    withStartupProbe(startupProbe): { metrics+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { metrics+: { startupProbe+: startupProbe } },
  },
  networkPolicy: {
    // Transforms each element using the function f.
    mapExtraEgress(f): { networkPolicy+: { extraEgress: std.map(f, super.extraEgress) } },
    // Transforms each element using the function f.
    mapExtraIngress(f): { networkPolicy+: { extraIngress: std.map(f, super.extraIngress) } },
    // Don't require server label for connections
    //
    // Default: `true`
    withAllowExternal(allowExternal): { networkPolicy+: { allowExternal: allowExternal } },
    // Allow the pod to access any range of port and all destinations.
    //
    // Default: `true`
    withAllowExternalEgress(allowExternalEgress): { networkPolicy+: { allowExternalEgress: allowExternalEgress } },
    // Specifies whether a NetworkPolicy should be created
    //
    // Default: `true`
    withEnabled(enabled): { networkPolicy+: { enabled: enabled } },
    // [array] Add extra ingress rules to the NetworkPolicy (ignored if allowExternalEgress=true)
    withExtraEgress(extraEgress): { networkPolicy+: { extraEgress: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy (ignored if allowExternalEgress=true)
    //
    // **Note:** This function appends passed data to existing values
    withExtraEgressMixin(extraEgress): { networkPolicy+: { extraEgress+: if std.isArray(v=extraEgress) then extraEgress else [extraEgress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    withExtraIngress(extraIngress): { networkPolicy+: { extraIngress: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [array] Add extra ingress rules to the NetworkPolicy
    //
    // **Note:** This function appends passed data to existing values
    withExtraIngressMixin(extraIngress): { networkPolicy+: { extraIngress+: if std.isArray(v=extraIngress) then extraIngress else [extraIngress] } },
    // [object] Labels to match to allow traffic from other namespaces
    withIngressNSMatchLabels(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels: ingressNSMatchLabels } },
    // [object] Labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSMatchLabelsMixin(ingressNSMatchLabels): { networkPolicy+: { ingressNSMatchLabels+: ingressNSMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    withIngressNSPodMatchLabels(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels: ingressNSPodMatchLabels } },
    // [object] Pod labels to match to allow traffic from other namespaces
    //
    // **Note:** This function merges passed data with existing values
    withIngressNSPodMatchLabelsMixin(ingressNSPodMatchLabels): { networkPolicy+: { ingressNSPodMatchLabels+: ingressNSPodMatchLabels } },
  },
  nodeAffinityPreset: {
    // Transforms each element using the function f.
    mapValues(f): { nodeAffinityPreset+: { values: std.map(f, super.values) } },
    // Node label key to match Ignored if `affinity` is set.
    //
    // Default: `""`
    withKey(key): { nodeAffinityPreset+: { key: key } },
    // Node affinity preset type. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
    //
    // Default: `""`
    withType(type): { nodeAffinityPreset+: { type: type } },
    // Node label values to match. Ignored if `affinity` is set.
    withValues(values): { nodeAffinityPreset+: { values: if std.isArray(v=values) then values else [values] } },
    // Node label values to match. Ignored if `affinity` is set.
    //
    // **Note:** This function appends passed data to existing values
    withValuesMixin(values): { nodeAffinityPreset+: { values+: if std.isArray(v=values) then values else [values] } },
  },
  pdb: {
    // Created a PodDisruptionBudget
    //
    // Default: `true`
    withCreate(create): { pdb+: { create: create } },
    // Max number of pods that can be unavailable after the eviction.
    //
    // Default: `""`
    withMaxUnavailable(maxUnavailable): { pdb+: { maxUnavailable: maxUnavailable } },
    // Min number of pods that must still be available after the eviction.
    //
    // Default: `""`
    withMinAvailable(minAvailable): { pdb+: { minAvailable: minAvailable } },
  },
  podSecurityContext: {
    // Transforms each element using the function f.
    mapSupplementalGroups(f): { podSecurityContext+: { supplementalGroups: std.map(f, super.supplementalGroups) } },
    // Transforms each element using the function f.
    mapSysctls(f): { podSecurityContext+: { sysctls: std.map(f, super.sysctls) } },
    // Enabled NGINX pods' Security Context
    //
    // Default: `true`
    withEnabled(enabled): { podSecurityContext+: { enabled: enabled } },
    // Set NGINX pod's Security Context fsGroup
    //
    // Default: `1001`
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
    // Set filesystem group change policy
    //
    // Default: `"Always"`
    withFsGroupChangePolicy(fsGroupChangePolicy): { podSecurityContext+: { fsGroupChangePolicy: fsGroupChangePolicy } },
    // Set filesystem extra groups
    withSupplementalGroups(supplementalGroups): { podSecurityContext+: { supplementalGroups: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // Set filesystem extra groups
    //
    // **Note:** This function appends passed data to existing values
    withSupplementalGroupsMixin(supplementalGroups): { podSecurityContext+: { supplementalGroups+: if std.isArray(v=supplementalGroups) then supplementalGroups else [supplementalGroups] } },
    // sysctl settings of the NGINX pods
    withSysctls(sysctls): { podSecurityContext+: { sysctls: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
    // sysctl settings of the NGINX pods
    //
    // **Note:** This function appends passed data to existing values
    withSysctlsMixin(sysctls): { podSecurityContext+: { sysctls+: if std.isArray(v=sysctls) then sysctls else [sysctls] } },
  },
  readinessProbe: {
    // Enable readinessProbe
    //
    // Default: `true`
    withEnabled(enabled): { readinessProbe+: { enabled: enabled } },
    // Failure threshold for readinessProbe
    //
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for readinessProbe
    //
    // Default: `5`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Request path for livenessProbe
    //
    // Default: `"/"`
    withPath(path): { readinessProbe+: { path: path } },
    // Period seconds for readinessProbe
    //
    // Default: `5`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for readinessProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for readinessProbe
    //
    // Default: `3`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  service: {
    // Transforms each element using the function f.
    mapExtraPorts(f): { service+: { extraPorts: std.map(f, super.extraPorts) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    // [object] Specify the nodePort(s) value(s) for the LoadBalancer and NodePort service types.
    nodePorts: {
      // Default: `""`
      withHttp(http): { service+: { nodePorts+: { http: http } } },
      // Default: `""`
      withHttps(https): { service+: { nodePorts+: { https: https } } },
    },
    ports: {
      // Service HTTP port
      //
      // Default: `80`
      withHttp(http): { service+: { ports+: { http: http } } },
      // Service HTTPS port
      //
      // Default: `443`
      withHttps(https): { service+: { ports+: { https: https } } },
    },
    // [object] Target port reference value for the Loadbalancer service types can be specified explicitly.
    targetPort: {
      // Default: `"http"`
      withHttp(http): { service+: { targetPort+: { http: http } } },
      // Default: `"https"`
      withHttps(https): { service+: { targetPort+: { https: https } } },
    },
    // Service annotations
    withAnnotations(annotations): { service+: { annotations: annotations } },
    // Service annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { service+: { annotations+: annotations } },
    // NGINX service Cluster IP
    //
    // Default: `""`
    withClusterIP(clusterIP): { service+: { clusterIP: clusterIP } },
    // Enable client source IP preservation
    //
    // Default: `"Cluster"`
    withExternalTrafficPolicy(externalTrafficPolicy): { service+: { externalTrafficPolicy: externalTrafficPolicy } },
    // Extra ports to expose (normally used with the `sidecar` value)
    withExtraPorts(extraPorts): { service+: { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // Extra ports to expose (normally used with the `sidecar` value)
    //
    // **Note:** This function appends passed data to existing values
    withExtraPortsMixin(extraPorts): { service+: { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] } },
    // service Load Balancer class if service type is `LoadBalancer` (optional, cloud specific)
    //
    // Default: `""`
    withLoadBalancerClass(loadBalancerClass): { service+: { loadBalancerClass: loadBalancerClass } },
    // LoadBalancer service IP address
    //
    // Default: `""`
    withLoadBalancerIP(loadBalancerIP): { service+: { loadBalancerIP: loadBalancerIP } },
    // NGINX service Load Balancer sources
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // NGINX service Load Balancer sources
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // [object] Specify the nodePort(s) value(s) for the LoadBalancer and NodePort service types.
    withNodePorts(nodePorts): { service+: { nodePorts: nodePorts } },
    // [object] Specify the nodePort(s) value(s) for the LoadBalancer and NodePort service types.
    //
    // **Note:** This function merges passed data with existing values
    withNodePortsMixin(nodePorts): { service+: { nodePorts+: nodePorts } },
    withPorts(ports): { service+: { ports: ports } },
    // **Note:** This function merges passed data with existing values
    withPortsMixin(ports): { service+: { ports+: ports } },
    // Session Affinity for Kubernetes service, can be "None" or "ClientIP"
    //
    // Default: `"None"`
    withSessionAffinity(sessionAffinity): { service+: { sessionAffinity: sessionAffinity } },
    // Additional settings for the sessionAffinity. Ignored if `service.sessionAffinity` is `None`
    withSessionAffinityConfig(sessionAffinityConfig): { service+: { sessionAffinityConfig: sessionAffinityConfig } },
    // Additional settings for the sessionAffinity. Ignored if `service.sessionAffinity` is `None`
    //
    // **Note:** This function merges passed data with existing values
    withSessionAffinityConfigMixin(sessionAffinityConfig): { service+: { sessionAffinityConfig+: sessionAffinityConfig } },
    // [object] Target port reference value for the Loadbalancer service types can be specified explicitly.
    withTargetPort(targetPort): { service+: { targetPort: targetPort } },
    // [object] Target port reference value for the Loadbalancer service types can be specified explicitly.
    //
    // **Note:** This function merges passed data with existing values
    withTargetPortMixin(targetPort): { service+: { targetPort+: targetPort } },
    // Service type
    //
    // Default: `"LoadBalancer"`
    withType(type): { service+: { type: type } },
  },
  serviceAccount: {
    // Annotations for service account. Evaluated as a template.
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // Annotations for service account. Evaluated as a template.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Auto-mount the service account token in the pod
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } },
    // Enable creation of ServiceAccount for nginx pod
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // The name of the ServiceAccount to use.
    //
    // Default: `""`
    withName(name): { serviceAccount+: { name: name } },
  },
  startupProbe: {
    // Enable startupProbe
    //
    // Default: `false`
    withEnabled(enabled): { startupProbe+: { enabled: enabled } },
    // Failure threshold for startupProbe
    //
    // Default: `6`
    withFailureThreshold(failureThreshold): { startupProbe+: { failureThreshold: failureThreshold } },
    // Initial delay seconds for startupProbe
    //
    // Default: `30`
    withInitialDelaySeconds(initialDelaySeconds): { startupProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Period seconds for startupProbe
    //
    // Default: `10`
    withPeriodSeconds(periodSeconds): { startupProbe+: { periodSeconds: periodSeconds } },
    // Success threshold for startupProbe
    //
    // Default: `1`
    withSuccessThreshold(successThreshold): { startupProbe+: { successThreshold: successThreshold } },
    // Timeout seconds for startupProbe
    //
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { startupProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  tls: {
    // Auto-generate self-signed certificates
    //
    // Default: `true`
    withAutoGenerated(autoGenerated): { tls+: { autoGenerated: autoGenerated } },
    // Content of the certificate CA to be added to the secret
    //
    // Default: `""`
    withCa(ca): { tls+: { ca: ca } },
    // Content of the certificate to be added to the secret
    //
    // Default: `""`
    withCert(cert): { tls+: { cert: cert } },
    // Path of the certificate CA file when mounted as a secret
    //
    // Default: `"ca.crt"`
    withCertCAFilename(certCAFilename): { tls+: { certCAFilename: certCAFilename } },
    // Path of the certificate file when mounted as a secret
    //
    // Default: `"tls.crt"`
    withCertFilename(certFilename): { tls+: { certFilename: certFilename } },
    // Path of the certificate key file when mounted as a secret
    //
    // Default: `"tls.key"`
    withCertKeyFilename(certKeyFilename): { tls+: { certKeyFilename: certKeyFilename } },
    // Enable TLS transport
    //
    // Default: `true`
    withEnabled(enabled): { tls+: { enabled: enabled } },
    // Name of a secret containing the certificates
    //
    // Default: `""`
    withExistingSecret(existingSecret): { tls+: { existingSecret: existingSecret } },
    // Content of the certificate key to be added to the secret
    //
    // Default: `""`
    withKey(key): { tls+: { key: key } },
  },
  updateStrategy: {
    // NGINX deployment rolling update configuration parameters
    withRollingUpdate(rollingUpdate): { updateStrategy+: { rollingUpdate: rollingUpdate } },
    // NGINX deployment rolling update configuration parameters
    //
    // **Note:** This function merges passed data with existing values
    withRollingUpdateMixin(rollingUpdate): { updateStrategy+: { rollingUpdate+: rollingUpdate } },
    // NGINX deployment strategy type
    //
    // Default: `"RollingUpdate"`
    withType(type): { updateStrategy+: { type: type } },
  },
  // Affinity for pod assignment
  withAffinity(affinity): { affinity: affinity },
  // Affinity for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withAffinityMixin(affinity): { affinity+: affinity },
  // Override default container args (useful when using custom images)
  withArgs(args): { args: if std.isArray(v=args) then args else [args] },
  // Override default container args (useful when using custom images)
  //
  // **Note:** This function appends passed data to existing values
  withArgsMixin(args): { args+: if std.isArray(v=args) then args else [args] },
  // Mount Service Account token in pod
  //
  // Default: `false`
  withAutomountServiceAccountToken(automountServiceAccountToken): { automountServiceAccountToken: automountServiceAccountToken },
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  withBackendTLSPolicy(backendTLSPolicy): { backendTLSPolicy: backendTLSPolicy },
  // **Note:** This function merges passed data with existing values
  withBackendTLSPolicyMixin(backendTLSPolicy): { backendTLSPolicy+: backendTLSPolicy },
  withCloneStaticSiteFromGit(cloneStaticSiteFromGit): { cloneStaticSiteFromGit: cloneStaticSiteFromGit },
  // **Note:** This function merges passed data with existing values
  withCloneStaticSiteFromGitMixin(cloneStaticSiteFromGit): { cloneStaticSiteFromGit+: cloneStaticSiteFromGit },
  // Kubernetes Cluster Domain
  //
  // Default: `"cluster.local"`
  withClusterDomain(clusterDomain): { clusterDomain: clusterDomain },
  // Override default container command (useful when using custom images)
  withCommand(command): { command: if std.isArray(v=command) then command else [command] },
  // Override default container command (useful when using custom images)
  //
  // **Note:** This function appends passed data to existing values
  withCommandMixin(command): { command+: if std.isArray(v=command) then command else [command] },
  // Values of the `common` subchart.
  withCommon(common): { common: common },
  // Add annotations to all the deployed resources
  withCommonAnnotations(commonAnnotations): { commonAnnotations: commonAnnotations },
  // Add annotations to all the deployed resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonAnnotationsMixin(commonAnnotations): { commonAnnotations+: commonAnnotations },
  // Add labels to all the deployed resources
  withCommonLabels(commonLabels): { commonLabels: commonLabels },
  // Add labels to all the deployed resources
  //
  // **Note:** This function merges passed data with existing values
  withCommonLabelsMixin(commonLabels): { commonLabels+: commonLabels },
  // Values of the `common` subchart.
  //
  // **Note:** This function merges passed data with existing values
  withCommonMixin(common): { common+: common },
  withContainerPorts(containerPorts): { containerPorts: containerPorts },
  // **Note:** This function merges passed data with existing values
  withContainerPortsMixin(containerPorts): { containerPorts+: containerPorts },
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  withContextIncludes(contextIncludes): { contextIncludes: contextIncludes },
  // **Note:** This function merges passed data with existing values
  withContextIncludesMixin(contextIncludes): { contextIncludes+: contextIncludes },
  // Override default liveness probe
  withCustomLivenessProbe(customLivenessProbe): { customLivenessProbe: customLivenessProbe },
  // Override default liveness probe
  //
  // **Note:** This function merges passed data with existing values
  withCustomLivenessProbeMixin(customLivenessProbe): { customLivenessProbe+: customLivenessProbe },
  // Override default readiness probe
  withCustomReadinessProbe(customReadinessProbe): { customReadinessProbe: customReadinessProbe },
  // Override default readiness probe
  //
  // **Note:** This function merges passed data with existing values
  withCustomReadinessProbeMixin(customReadinessProbe): { customReadinessProbe+: customReadinessProbe },
  // Custom liveness probe for the Web component
  withCustomStartupProbe(customStartupProbe): { customStartupProbe: customStartupProbe },
  // Custom liveness probe for the Web component
  //
  // **Note:** This function merges passed data with existing values
  withCustomStartupProbeMixin(customStartupProbe): { customStartupProbe+: customStartupProbe },
  withDiagnosticMode(diagnosticMode): { diagnosticMode: diagnosticMode },
  // **Note:** This function merges passed data with existing values
  withDiagnosticModeMixin(diagnosticMode): { diagnosticMode+: diagnosticMode },
  // Allows users more control on the DNS settings for a Pod. Required if `dnsPolicy` is set to `None`
  withDnsConfig(dnsConfig): { dnsConfig: dnsConfig },
  // Allows users more control on the DNS settings for a Pod. Required if `dnsPolicy` is set to `None`
  //
  // **Note:** This function merges passed data with existing values
  withDnsConfigMixin(dnsConfig): { dnsConfig+: dnsConfig },
  // Specifies the DNS policy for the NGINX pod
  //
  // Default: `""`
  withDnsPolicy(dnsPolicy): { dnsPolicy: dnsPolicy },
  // If set to false, disable all init containers except user-defined at `initContainer`.
  //
  // Default: `true`
  withEnableDefaultInitContainers(enableDefaultInitContainers): { enableDefaultInitContainers: enableDefaultInitContainers },
  // Whether information about services should be injected into pod's environment variable
  //
  // Default: `true`
  withEnableServiceLinks(enableServiceLinks): { enableServiceLinks: enableServiceLinks },
  // List of existing ConfigMaps with custom events context configuration
  withExistingContextEventsConfigmaps(existingContextEventsConfigmaps): { existingContextEventsConfigmaps: if std.isArray(v=existingContextEventsConfigmaps) then existingContextEventsConfigmaps else [existingContextEventsConfigmaps] },
  // List of existing ConfigMaps with custom events context configuration
  //
  // **Note:** This function appends passed data to existing values
  withExistingContextEventsConfigmapsMixin(existingContextEventsConfigmaps): { existingContextEventsConfigmaps+: if std.isArray(v=existingContextEventsConfigmaps) then existingContextEventsConfigmaps else [existingContextEventsConfigmaps] },
  // List of existing ConfigMaps with custom http context configuration
  withExistingContextHttpConfigmaps(existingContextHttpConfigmaps): { existingContextHttpConfigmaps: if std.isArray(v=existingContextHttpConfigmaps) then existingContextHttpConfigmaps else [existingContextHttpConfigmaps] },
  // List of existing ConfigMaps with custom http context configuration
  //
  // **Note:** This function appends passed data to existing values
  withExistingContextHttpConfigmapsMixin(existingContextHttpConfigmaps): { existingContextHttpConfigmaps+: if std.isArray(v=existingContextHttpConfigmaps) then existingContextHttpConfigmaps else [existingContextHttpConfigmaps] },
  // List of existing ConfigMaps with custom main context configuration
  withExistingContextMainConfigmaps(existingContextMainConfigmaps): { existingContextMainConfigmaps: if std.isArray(v=existingContextMainConfigmaps) then existingContextMainConfigmaps else [existingContextMainConfigmaps] },
  // List of existing ConfigMaps with custom main context configuration
  //
  // **Note:** This function appends passed data to existing values
  withExistingContextMainConfigmapsMixin(existingContextMainConfigmaps): { existingContextMainConfigmaps+: if std.isArray(v=existingContextMainConfigmaps) then existingContextMainConfigmaps else [existingContextMainConfigmaps] },
  // ConfigMap with custom server block to be added to NGINX configuration
  //
  // Default: `""`
  withExistingServerBlockConfigmap(existingServerBlockConfigmap): { existingServerBlockConfigmap: existingServerBlockConfigmap },
  // ConfigMap with custom stream server block to be added to NGINX configuration
  //
  // Default: `""`
  withExistingStreamServerBlockConfigmap(existingStreamServerBlockConfigmap): { existingStreamServerBlockConfigmap: existingStreamServerBlockConfigmap },
  // Array of additional container ports for the NGINX container
  withExtraContainerPorts(extraContainerPorts): { extraContainerPorts: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] },
  // Array of additional container ports for the NGINX container
  //
  // **Note:** This function appends passed data to existing values
  withExtraContainerPortsMixin(extraContainerPorts): { extraContainerPorts+: if std.isArray(v=extraContainerPorts) then extraContainerPorts else [extraContainerPorts] },
  // Extra objects to deploy (value evaluated as a template)
  withExtraDeploy(extraDeploy): { extraDeploy: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Extra objects to deploy (value evaluated as a template)
  //
  // **Note:** This function appends passed data to existing values
  withExtraDeployMixin(extraDeploy): { extraDeploy+: if std.isArray(v=extraDeploy) then extraDeploy else [extraDeploy] },
  // Extra environment variables to be set on NGINX containers
  withExtraEnvVars(extraEnvVars): { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] },
  // ConfigMap with extra environment variables
  //
  // Default: `""`
  withExtraEnvVarsCM(extraEnvVarsCM): { extraEnvVarsCM: extraEnvVarsCM },
  // Extra environment variables to be set on NGINX containers
  //
  // **Note:** This function appends passed data to existing values
  withExtraEnvVarsMixin(extraEnvVars): { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] },
  // Secret with extra environment variables
  //
  // Default: `""`
  withExtraEnvVarsSecret(extraEnvVarsSecret): { extraEnvVarsSecret: extraEnvVarsSecret },
  // Array to add extra mount
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Array to add extra mount
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // Array to add extra volumes
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Array to add extra volumes
  //
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  withFips(fips): { fips: fips },
  // **Note:** This function merges passed data with existing values
  withFipsMixin(fips): { fips+: fips },
  // String to fully override nginx.fullname template
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withHealthIngress(healthIngress): { healthIngress: healthIngress },
  // **Note:** This function merges passed data with existing values
  withHealthIngressMixin(healthIngress): { healthIngress+: healthIngress },
  // Deployment pod host aliases
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Deployment pod host aliases
  //
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Specify if host IPC should be enabled for NGINX pod
  //
  // Default: `false`
  withHostIPC(hostIPC): { hostIPC: hostIPC },
  // Specify if host network should be enabled for NGINX pod
  //
  // Default: `false`
  withHostNetwork(hostNetwork): { hostNetwork: hostNetwork },
  withHttpRoute(httpRoute): { httpRoute: httpRoute },
  // **Note:** This function merges passed data with existing values
  withHttpRouteMixin(httpRoute): { httpRoute+: httpRoute },
  withImage(image): { image: image },
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // Extra init containers
  withInitContainers(initContainers): { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Extra init containers
  //
  // **Note:** This function appends passed data to existing values
  withInitContainersMixin(initContainers): { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] },
  // Force target Kubernetes version (using Helm capabilities if not set)
  //
  // Default: `""`
  withKubeVersion(kubeVersion): { kubeVersion: kubeVersion },
  // Optional lifecycleHooks for the NGINX container
  withLifecycleHooks(lifecycleHooks): { lifecycleHooks: lifecycleHooks },
  // Optional lifecycleHooks for the NGINX container
  //
  // **Note:** This function merges passed data with existing values
  withLifecycleHooksMixin(lifecycleHooks): { lifecycleHooks+: lifecycleHooks },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  withMetrics(metrics): { metrics: metrics },
  // **Note:** This function merges passed data with existing values
  withMetricsMixin(metrics): { metrics+: metrics },
  // String to partially override nginx.fullname template (will maintain the release name)
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // String to fully override common.names.namespace
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNetworkPolicy(networkPolicy): { networkPolicy: networkPolicy },
  // **Note:** This function merges passed data with existing values
  withNetworkPolicyMixin(networkPolicy): { networkPolicy+: networkPolicy },
  withNodeAffinityPreset(nodeAffinityPreset): { nodeAffinityPreset: nodeAffinityPreset },
  // **Note:** This function merges passed data with existing values
  withNodeAffinityPresetMixin(nodeAffinityPreset): { nodeAffinityPreset+: nodeAffinityPreset },
  // Node labels for pod assignment. Evaluated as a template.
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment. Evaluated as a template.
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPdb(pdb): { pdb: pdb },
  // **Note:** This function merges passed data with existing values
  withPdbMixin(pdb): { pdb+: pdb },
  // Pod affinity preset. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
  //
  // Default: `""`
  withPodAffinityPreset(podAffinityPreset): { podAffinityPreset: podAffinityPreset },
  // Annotations for NGINX pods
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotations for NGINX pods
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Pod anti-affinity preset. Ignored if `affinity` is set. Allowed values: `soft` or `hard`
  //
  // Default: `"soft"`
  withPodAntiAffinityPreset(podAntiAffinityPreset): { podAntiAffinityPreset: podAntiAffinityPreset },
  // Additional labels for NGINX pods
  withPodLabels(podLabels): { podLabels: podLabels },
  // Additional labels for NGINX pods
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  // NGINX pods' priorityClassName
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Number of NGINX replicas to deploy
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
  withResources(resources): { resources: resources },
  // Set container requests and limits for different resources like CPU or memory (essential for production workloads)
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Set container resources according to one common preset (allowed values: none, nano, micro, small, medium, large, xlarge, 2xlarge). This is ignored if resources is set (resources is recommended for production).
  //
  // Default: `"nano"`
  withResourcesPreset(resourcesPreset): { resourcesPreset: resourcesPreset },
  // The number of old history to retain to allow rollback
  //
  // Default: `10`
  withRevisionHistoryLimit(revisionHistoryLimit): { revisionHistoryLimit: revisionHistoryLimit },
  // Name of the runtime class to be used by pod(s)
  //
  // Default: `""`
  withRuntimeClassName(runtimeClassName): { runtimeClassName: runtimeClassName },
  // Name of the k8s scheduler (other than default)
  //
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  // Custom server block to be added to NGINX configuration
  //
  // Default: `""`
  withServerBlock(serverBlock): { serverBlock: serverBlock },
  withService(service): { service: service },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // Enable sharing the process namespace with sidecars
  //
  // Default: `false`
  withSidecarSingleProcessNamespace(sidecarSingleProcessNamespace): { sidecarSingleProcessNamespace: sidecarSingleProcessNamespace },
  // Sidecar parameters
  withSidecars(sidecars): { sidecars: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  // Sidecar parameters
  //
  // **Note:** This function appends passed data to existing values
  withSidecarsMixin(sidecars): { sidecars+: if std.isArray(v=sidecars) then sidecars else [sidecars] },
  withStartupProbe(startupProbe): { startupProbe: startupProbe },
  // **Note:** This function merges passed data with existing values
  withStartupProbeMixin(startupProbe): { startupProbe+: startupProbe },
  // Name of existing ConfigMap with the server static site content
  //
  // Default: `""`
  withStaticSiteConfigmap(staticSiteConfigmap): { staticSiteConfigmap: staticSiteConfigmap },
  // Name of existing PVC with the server static site content
  //
  // Default: `""`
  withStaticSitePVC(staticSitePVC): { staticSitePVC: staticSitePVC },
  // Custom stream server block to be added to NGINX configuration
  //
  // Default: `""`
  withStreamServerBlock(streamServerBlock): { streamServerBlock: streamServerBlock },
  // In seconds, time the given to the NGINX pod needs to terminate gracefully
  //
  // Default: `""`
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  withTls(tls): { tls: tls },
  // **Note:** This function merges passed data with existing values
  withTlsMixin(tls): { tls+: tls },
  // Tolerations for pod assignment. Evaluated as a template.
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for pod assignment. Evaluated as a template.
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Topology Spread Constraints for pod assignment
  withTopologySpreadConstraints(topologySpreadConstraints): { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  // Topology Spread Constraints for pod assignment
  //
  // **Note:** This function appends passed data to existing values
  withTopologySpreadConstraintsMixin(topologySpreadConstraints): { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] },
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
}
