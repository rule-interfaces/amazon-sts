public import Amazon_STS_Types

extension Amazon.STS {
    public struct Path: Sendable {
        package let contract: AmazonSTSContracts.API

        public init(_ api: AmazonSTSContracts.API) { contract = api }
    }
}

extension Amazon.STS.Path {
    public func assumeRole(
        roleArn: String,
        roleSessionName: String,
        policyArns: [Amazon.STS.PolicyDescriptorDottedForm]? = nil,
        policy: String? = nil,
        durationSeconds: Int32? = nil,
        tags: [Amazon.STS.TagDottedForm]? = nil,
        transitiveTagKeys: [String]? = nil,
        externalId: String? = nil,
        serialNumber: String? = nil,
        tokenCode: String? = nil,
        sourceIdentity: String? = nil,
        providedContexts: [Amazon.STS.ProvidedContextDottedForm]? = nil,
        minimumSessionTokenSize: Int32? = nil
    ) async throws(Amazon.STS.Failure) -> Amazon.STS.AssumeRoleResponse {
        try await self.contract.assumeRole(
            AmazonSTSContracts.API.Request.AssumeRole(
                roleArn: roleArn,
                roleSessionName: roleSessionName,
                policyArns: policyArns,
                policy: policy,
                durationSeconds: durationSeconds,
                tags: tags,
                transitiveTagKeys: transitiveTagKeys,
                externalId: externalId,
                serialNumber: serialNumber,
                tokenCode: tokenCode,
                sourceIdentity: sourceIdentity,
                providedContexts: providedContexts,
                minimumSessionTokenSize: minimumSessionTokenSize
            )
        )
    }

    public func assumeRoleWithSAML(
        roleArn: String,
        principalArn: String,
        samlAssertion: String,
        policyArns: [Amazon.STS.PolicyDescriptorDottedForm]? = nil,
        policy: String? = nil,
        durationSeconds: Int32? = nil,
        minimumSessionTokenSize: Int32? = nil
    ) async throws(Amazon.STS.Failure) -> Amazon.STS.AssumeRoleWithSAMLResponse {
        try await self.contract.assumeRoleWithSAML(
            AmazonSTSContracts.API.Request.AssumeRoleWithSAML(
                roleArn: roleArn,
                principalArn: principalArn,
                samlAssertion: samlAssertion,
                policyArns: policyArns,
                policy: policy,
                durationSeconds: durationSeconds,
                minimumSessionTokenSize: minimumSessionTokenSize
            )
        )
    }

    public func assumeRoleWithWebIdentity(
        roleArn: String,
        webIdentityToken: String,
        roleSessionName: String? = nil,
        providerId: String? = nil,
        policyArns: [Amazon.STS.PolicyDescriptorDottedForm]? = nil,
        policy: String? = nil,
        durationSeconds: Int32? = nil,
        minimumSessionTokenSize: Int32? = nil
    ) async throws(Amazon.STS.Failure) -> Amazon.STS.AssumeRoleWithWebIdentityResponse {
        try await self.contract.assumeRoleWithWebIdentity(
            AmazonSTSContracts.API.Request.AssumeRoleWithWebIdentity(
                roleArn: roleArn,
                webIdentityToken: webIdentityToken,
                roleSessionName: roleSessionName,
                providerId: providerId,
                policyArns: policyArns,
                policy: policy,
                durationSeconds: durationSeconds,
                minimumSessionTokenSize: minimumSessionTokenSize
            )
        )
    }

    public func assumeRoot(
        targetPrincipal: String,
        taskPolicyArn: Amazon.STS.PolicyDescriptorDottedForm,
        durationSeconds: Int32? = nil,
        minimumSessionTokenSize: Int32? = nil
    ) async throws(Amazon.STS.Failure) -> Amazon.STS.AssumeRootResponse {
        try await self.contract.assumeRoot(
            AmazonSTSContracts.API.Request.AssumeRoot(
                targetPrincipal: targetPrincipal,
                taskPolicyArn: taskPolicyArn,
                durationSeconds: durationSeconds,
                minimumSessionTokenSize: minimumSessionTokenSize
            )
        )
    }

    public func decodeAuthorizationMessage(encodedMessage: String) async throws(Amazon.STS.Failure) -> Amazon.STS.DecodeAuthorizationMessageResponse {
        try await self.contract.decodeAuthorizationMessage(AmazonSTSContracts.API.Request.DecodeAuthorizationMessage(encodedMessage: encodedMessage))
    }

    public func getAccessKeyInfo(accessKeyId: String) async throws(Amazon.STS.Failure) -> Amazon.STS.GetAccessKeyInfoResponse {
        try await self.contract.getAccessKeyInfo(AmazonSTSContracts.API.Request.GetAccessKeyInfo(accessKeyId: accessKeyId))
    }

    public func getCallerIdentity() async throws(Amazon.STS.Failure) -> Amazon.STS.GetCallerIdentityResponse {
        try await self.contract.getCallerIdentity(AmazonSTSContracts.API.Request.GetCallerIdentity())
    }

    public func getCertificate(certificateSigningRequest: String, maxDurationSeconds: Int32? = nil) async throws(Amazon.STS.Failure) -> Amazon.STS.GetCertificateResponse {
        try await self.contract.getCertificate(AmazonSTSContracts.API.Request.GetCertificate(certificateSigningRequest: certificateSigningRequest, maxDurationSeconds: maxDurationSeconds))
    }

    public func getDelegatedAccessToken(tradeInToken: String) async throws(Amazon.STS.Failure) -> Amazon.STS.GetDelegatedAccessTokenResponse {
        try await self.contract.getDelegatedAccessToken(AmazonSTSContracts.API.Request.GetDelegatedAccessToken(tradeInToken: tradeInToken))
    }

    public func getFederationToken(
        name: String,
        policy: String? = nil,
        policyArns: [Amazon.STS.PolicyDescriptorDottedForm]? = nil,
        durationSeconds: Int32? = nil,
        tags: [Amazon.STS.TagDottedForm]? = nil,
        minimumSessionTokenSize: Int32? = nil
    ) async throws(Amazon.STS.Failure) -> Amazon.STS.GetFederationTokenResponse {
        try await self.contract.getFederationToken(
            AmazonSTSContracts.API.Request.GetFederationToken(
                name: name,
                policy: policy,
                policyArns: policyArns,
                durationSeconds: durationSeconds,
                tags: tags,
                minimumSessionTokenSize: minimumSessionTokenSize
            )
        )
    }

    public func getScopedCredentials(
        policy: String? = nil,
        durationSeconds: Int32? = nil,
        minimumSessionTokenSize: Int32? = nil,
        scopedSessionDescription: String? = nil
    ) async throws(Amazon.STS.Failure) -> Amazon.STS.GetScopedCredentialsResponse {
        try await self.contract.getScopedCredentials(
            AmazonSTSContracts.API.Request.GetScopedCredentials(
                policy: policy,
                durationSeconds: durationSeconds,
                minimumSessionTokenSize: minimumSessionTokenSize,
                scopedSessionDescription: scopedSessionDescription
            )
        )
    }

    public func getSessionToken(
        durationSeconds: Int32? = nil,
        serialNumber: String? = nil,
        tokenCode: String? = nil,
        minimumSessionTokenSize: Int32? = nil
    ) async throws(Amazon.STS.Failure) -> Amazon.STS.GetSessionTokenResponse {
        try await self.contract.getSessionToken(
            AmazonSTSContracts.API.Request.GetSessionToken(durationSeconds: durationSeconds, serialNumber: serialNumber, tokenCode: tokenCode, minimumSessionTokenSize: minimumSessionTokenSize)
        )
    }

    public func getTrustBundles(providerArn: String) async throws(Amazon.STS.Failure) -> Amazon.STS.GetTrustBundlesResponse {
        try await self.contract.getTrustBundles(AmazonSTSContracts.API.Request.GetTrustBundles(providerArn: providerArn))
    }

    public func getWebIdentityToken(
        audience: [String],
        signingAlgorithm: String,
        durationSeconds: Int32? = nil,
        scope: String? = nil,
        subjectMode: AmazonSTSContracts.API.Request.GetWebIdentityToken.SubjectMode? = nil,
        tags: [Amazon.STS.TagDottedForm]? = nil,
        tokenType: AmazonSTSContracts.API.Request.GetWebIdentityToken.TokenType? = nil
    ) async throws(Amazon.STS.Failure) -> Amazon.STS.GetWebIdentityTokenResponse {
        try await self.contract.getWebIdentityToken(
            AmazonSTSContracts.API.Request.GetWebIdentityToken(
                audience: audience,
                signingAlgorithm: signingAlgorithm,
                durationSeconds: durationSeconds,
                scope: scope,
                subjectMode: subjectMode,
                tags: tags,
                tokenType: tokenType
            )
        )
    }

    public func issueWorkloadIdentityContext(
        attestationDocument: String,
        workloadIdentityTemplateArn: String? = nil,
        targetRoleArn: String? = nil,
        durationSeconds: Int32? = nil,
        sessionDurationSeconds: Int32? = nil
    ) async throws(Amazon.STS.Failure) -> Amazon.STS.IssueWorkloadIdentityContextResponse {
        try await self.contract.issueWorkloadIdentityContext(
            AmazonSTSContracts.API.Request.IssueWorkloadIdentityContext(
                attestationDocument: attestationDocument,
                workloadIdentityTemplateArn: workloadIdentityTemplateArn,
                targetRoleArn: targetRoleArn,
                durationSeconds: durationSeconds,
                sessionDurationSeconds: sessionDurationSeconds
            )
        )
    }
}
