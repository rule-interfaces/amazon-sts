public import XML

extension Amazon.STS {
    public struct AssumeRoleResponse: Hashable, Sendable, XML.Coded {
        public var credentials: Amazon.STS.Credentials?
        public var assumedRoleUser: Amazon.STS.AssumedRoleUser?
        public var packedPolicySize: Int32?
        public var sourceIdentity: String?
        public var sessionTokenUtilization: Int32?
        public var sessionTokenSize: Int32?

        public init(
            credentials: Amazon.STS.Credentials? = nil,
            assumedRoleUser: Amazon.STS.AssumedRoleUser? = nil,
            packedPolicySize: Int32? = nil,
            sourceIdentity: String? = nil,
            sessionTokenUtilization: Int32? = nil,
            sessionTokenSize: Int32? = nil
        ) {
            self.credentials = credentials
            self.assumedRoleUser = assumedRoleUser
            self.packedPolicySize = packedPolicySize
            self.sourceIdentity = sourceIdentity
            self.sessionTokenUtilization = sessionTokenUtilization
            self.sessionTokenSize = sessionTokenSize
        }
    }
}

extension Amazon.STS.AssumeRoleResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    credentials: try XML.Member("Credentials", Amazon.STS.Credentials.markup).optional(in: xml),
                    assumedRoleUser: try XML.Member("AssumedRoleUser", Amazon.STS.AssumedRoleUser.markup).optional(in: xml),
                    packedPolicySize: try XML.Member("PackedPolicySize", Int32.markup).optional(in: xml),
                    sourceIdentity: try XML.Member("SourceIdentity", String.markup).optional(in: xml),
                    sessionTokenUtilization: try XML.Member("SessionTokenUtilization", Int32.markup).optional(in: xml),
                    sessionTokenSize: try XML.Member("SessionTokenSize", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Credentials", Amazon.STS.Credentials.markup).write(value.credentials, into: &xml)
                try XML.Member("AssumedRoleUser", Amazon.STS.AssumedRoleUser.markup).write(value.assumedRoleUser, into: &xml)
                try XML.Member("PackedPolicySize", Int32.markup).write(value.packedPolicySize, into: &xml)
                try XML.Member("SourceIdentity", String.markup).write(value.sourceIdentity, into: &xml)
                try XML.Member("SessionTokenUtilization", Int32.markup).write(value.sessionTokenUtilization, into: &xml)
                try XML.Member("SessionTokenSize", Int32.markup).write(value.sessionTokenSize, into: &xml)
            }
        )
    }
}
