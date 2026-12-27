public import XML

extension Amazon.STS {
    public struct GetScopedCredentialsResponse: Hashable, Sendable, XML.Coded {
        public var credentials: Amazon.STS.Credentials?
        public var sessionInfo: Amazon.STS.ScopedSession?
        public var sessionTokenUtilization: Int32?
        public var sessionTokenSize: Int32?
        public var scopedPoliciesCount: Int32?
        public var sourceIdentity: String?

        public init(
            credentials: Amazon.STS.Credentials? = nil,
            sessionInfo: Amazon.STS.ScopedSession? = nil,
            sessionTokenUtilization: Int32? = nil,
            sessionTokenSize: Int32? = nil,
            scopedPoliciesCount: Int32? = nil,
            sourceIdentity: String? = nil
        ) {
            self.credentials = credentials
            self.sessionInfo = sessionInfo
            self.sessionTokenUtilization = sessionTokenUtilization
            self.sessionTokenSize = sessionTokenSize
            self.scopedPoliciesCount = scopedPoliciesCount
            self.sourceIdentity = sourceIdentity
        }
    }
}

extension Amazon.STS.GetScopedCredentialsResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    credentials: try XML.Member("Credentials", Amazon.STS.Credentials.markup).optional(in: xml),
                    sessionInfo: try XML.Member("SessionInfo", Amazon.STS.ScopedSession.markup).optional(in: xml),
                    sessionTokenUtilization: try XML.Member("SessionTokenUtilization", Int32.markup).optional(in: xml),
                    sessionTokenSize: try XML.Member("SessionTokenSize", Int32.markup).optional(in: xml),
                    scopedPoliciesCount: try XML.Member("ScopedPoliciesCount", Int32.markup).optional(in: xml),
                    sourceIdentity: try XML.Member("SourceIdentity", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Credentials", Amazon.STS.Credentials.markup).write(value.credentials, into: &xml)
                try XML.Member("SessionInfo", Amazon.STS.ScopedSession.markup).write(value.sessionInfo, into: &xml)
                try XML.Member("SessionTokenUtilization", Int32.markup).write(value.sessionTokenUtilization, into: &xml)
                try XML.Member("SessionTokenSize", Int32.markup).write(value.sessionTokenSize, into: &xml)
                try XML.Member("ScopedPoliciesCount", Int32.markup).write(value.scopedPoliciesCount, into: &xml)
                try XML.Member("SourceIdentity", String.markup).write(value.sourceIdentity, into: &xml)
            }
        )
    }
}
