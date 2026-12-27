public import XML

extension Amazon.STS {
    public struct GetFederationTokenResponse: Hashable, Sendable, XML.Coded {
        public var credentials: Amazon.STS.Credentials?
        public var federatedUser: Amazon.STS.FederatedUser?
        public var packedPolicySize: Int32?
        public var sessionTokenUtilization: Int32?
        public var sessionTokenSize: Int32?

        public init(
            credentials: Amazon.STS.Credentials? = nil,
            federatedUser: Amazon.STS.FederatedUser? = nil,
            packedPolicySize: Int32? = nil,
            sessionTokenUtilization: Int32? = nil,
            sessionTokenSize: Int32? = nil
        ) {
            self.credentials = credentials
            self.federatedUser = federatedUser
            self.packedPolicySize = packedPolicySize
            self.sessionTokenUtilization = sessionTokenUtilization
            self.sessionTokenSize = sessionTokenSize
        }
    }
}

extension Amazon.STS.GetFederationTokenResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    credentials: try XML.Member("Credentials", Amazon.STS.Credentials.markup).optional(in: xml),
                    federatedUser: try XML.Member("FederatedUser", Amazon.STS.FederatedUser.markup).optional(in: xml),
                    packedPolicySize: try XML.Member("PackedPolicySize", Int32.markup).optional(in: xml),
                    sessionTokenUtilization: try XML.Member("SessionTokenUtilization", Int32.markup).optional(in: xml),
                    sessionTokenSize: try XML.Member("SessionTokenSize", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Credentials", Amazon.STS.Credentials.markup).write(value.credentials, into: &xml)
                try XML.Member("FederatedUser", Amazon.STS.FederatedUser.markup).write(value.federatedUser, into: &xml)
                try XML.Member("PackedPolicySize", Int32.markup).write(value.packedPolicySize, into: &xml)
                try XML.Member("SessionTokenUtilization", Int32.markup).write(value.sessionTokenUtilization, into: &xml)
                try XML.Member("SessionTokenSize", Int32.markup).write(value.sessionTokenSize, into: &xml)
            }
        )
    }
}
