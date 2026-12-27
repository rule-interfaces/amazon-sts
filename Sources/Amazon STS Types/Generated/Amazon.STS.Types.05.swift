public import XML

extension Amazon.STS {
    public struct AssumeRoleWithSAMLResponse: Hashable, Sendable, XML.Coded {
        public var credentials: Amazon.STS.Credentials?
        public var assumedRoleUser: Amazon.STS.AssumedRoleUser?
        public var packedPolicySize: Int32?
        public var subject: String?
        public var subjectType: String?
        public var issuer: String?
        public var audience: String?
        public var nameQualifier: String?
        public var sourceIdentity: String?
        public var sessionTokenUtilization: Int32?
        public var sessionTokenSize: Int32?
        public var trustedIdentityPropagationContext: Amazon.STS.TrustedIdentityPropagationContext?

        public init(
            credentials: Amazon.STS.Credentials? = nil,
            assumedRoleUser: Amazon.STS.AssumedRoleUser? = nil,
            packedPolicySize: Int32? = nil,
            subject: String? = nil,
            subjectType: String? = nil,
            issuer: String? = nil,
            audience: String? = nil,
            nameQualifier: String? = nil,
            sourceIdentity: String? = nil,
            sessionTokenUtilization: Int32? = nil,
            sessionTokenSize: Int32? = nil,
            trustedIdentityPropagationContext: Amazon.STS.TrustedIdentityPropagationContext? = nil
        ) {
            self.credentials = credentials
            self.assumedRoleUser = assumedRoleUser
            self.packedPolicySize = packedPolicySize
            self.subject = subject
            self.subjectType = subjectType
            self.issuer = issuer
            self.audience = audience
            self.nameQualifier = nameQualifier
            self.sourceIdentity = sourceIdentity
            self.sessionTokenUtilization = sessionTokenUtilization
            self.sessionTokenSize = sessionTokenSize
            self.trustedIdentityPropagationContext = trustedIdentityPropagationContext
        }
    }
}

extension Amazon.STS.AssumeRoleWithSAMLResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    credentials: try XML.Member("Credentials", Amazon.STS.Credentials.markup).optional(in: xml),
                    assumedRoleUser: try XML.Member("AssumedRoleUser", Amazon.STS.AssumedRoleUser.markup).optional(in: xml),
                    packedPolicySize: try XML.Member("PackedPolicySize", Int32.markup).optional(in: xml),
                    subject: try XML.Member("Subject", String.markup).optional(in: xml),
                    subjectType: try XML.Member("SubjectType", String.markup).optional(in: xml),
                    issuer: try XML.Member("Issuer", String.markup).optional(in: xml),
                    audience: try XML.Member("Audience", String.markup).optional(in: xml),
                    nameQualifier: try XML.Member("NameQualifier", String.markup).optional(in: xml),
                    sourceIdentity: try XML.Member("SourceIdentity", String.markup).optional(in: xml),
                    sessionTokenUtilization: try XML.Member("SessionTokenUtilization", Int32.markup).optional(in: xml),
                    sessionTokenSize: try XML.Member("SessionTokenSize", Int32.markup).optional(in: xml),
                    trustedIdentityPropagationContext: try XML.Member("TrustedIdentityPropagationContext", Amazon.STS.TrustedIdentityPropagationContext.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Credentials", Amazon.STS.Credentials.markup).write(value.credentials, into: &xml)
                try XML.Member("AssumedRoleUser", Amazon.STS.AssumedRoleUser.markup).write(value.assumedRoleUser, into: &xml)
                try XML.Member("PackedPolicySize", Int32.markup).write(value.packedPolicySize, into: &xml)
                try XML.Member("Subject", String.markup).write(value.subject, into: &xml)
                try XML.Member("SubjectType", String.markup).write(value.subjectType, into: &xml)
                try XML.Member("Issuer", String.markup).write(value.issuer, into: &xml)
                try XML.Member("Audience", String.markup).write(value.audience, into: &xml)
                try XML.Member("NameQualifier", String.markup).write(value.nameQualifier, into: &xml)
                try XML.Member("SourceIdentity", String.markup).write(value.sourceIdentity, into: &xml)
                try XML.Member("SessionTokenUtilization", Int32.markup).write(value.sessionTokenUtilization, into: &xml)
                try XML.Member("SessionTokenSize", Int32.markup).write(value.sessionTokenSize, into: &xml)
                try XML.Member("TrustedIdentityPropagationContext", Amazon.STS.TrustedIdentityPropagationContext.markup).write(value.trustedIdentityPropagationContext, into: &xml)
            }
        )
    }
}

extension Amazon.STS.AssumeRoleWithSAMLResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "credentials": credentials as Any,
                "assumedRoleUser": assumedRoleUser as Any,
                "packedPolicySize": packedPolicySize as Any,
                "subject": subject as Any,
                "subjectType": subjectType as Any,
                "issuer": issuer as Any,
                "audience": audience as Any,
                "nameQualifier": nameQualifier as Any,
                "sourceIdentity": sourceIdentity as Any,
                "sessionTokenUtilization": sessionTokenUtilization as Any,
                "sessionTokenSize": sessionTokenSize as Any,
                "trustedIdentityPropagationContext": trustedIdentityPropagationContext.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
