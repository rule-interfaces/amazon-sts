public import XML

extension Amazon.STS {
    public struct GetDelegatedAccessTokenResponse: Hashable, Sendable, XML.Coded {
        public var credentials: Amazon.STS.Credentials?
        public var packedPolicySize: Int32?
        public var assumedPrincipal: String?

        public init(credentials: Amazon.STS.Credentials? = nil, packedPolicySize: Int32? = nil, assumedPrincipal: String? = nil) {
            self.credentials = credentials
            self.packedPolicySize = packedPolicySize
            self.assumedPrincipal = assumedPrincipal
        }
    }
}

extension Amazon.STS.GetDelegatedAccessTokenResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    credentials: try XML.Member("Credentials", Amazon.STS.Credentials.markup).optional(in: xml),
                    packedPolicySize: try XML.Member("PackedPolicySize", Int32.markup).optional(in: xml),
                    assumedPrincipal: try XML.Member("AssumedPrincipal", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Credentials", Amazon.STS.Credentials.markup).write(value.credentials, into: &xml)
                try XML.Member("PackedPolicySize", Int32.markup).write(value.packedPolicySize, into: &xml)
                try XML.Member("AssumedPrincipal", String.markup).write(value.assumedPrincipal, into: &xml)
            }
        )
    }
}
