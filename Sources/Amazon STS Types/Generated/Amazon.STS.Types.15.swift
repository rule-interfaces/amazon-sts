public import XML

extension Amazon.STS {
    public struct GetSessionTokenResponse: Hashable, Sendable, XML.Coded {
        public var credentials: Amazon.STS.Credentials?
        public var sessionTokenUtilization: Int32?
        public var sessionTokenSize: Int32?

        public init(credentials: Amazon.STS.Credentials? = nil, sessionTokenUtilization: Int32? = nil, sessionTokenSize: Int32? = nil) {
            self.credentials = credentials
            self.sessionTokenUtilization = sessionTokenUtilization
            self.sessionTokenSize = sessionTokenSize
        }
    }
}

extension Amazon.STS.GetSessionTokenResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    credentials: try XML.Member("Credentials", Amazon.STS.Credentials.markup).optional(in: xml),
                    sessionTokenUtilization: try XML.Member("SessionTokenUtilization", Int32.markup).optional(in: xml),
                    sessionTokenSize: try XML.Member("SessionTokenSize", Int32.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Credentials", Amazon.STS.Credentials.markup).write(value.credentials, into: &xml)
                try XML.Member("SessionTokenUtilization", Int32.markup).write(value.sessionTokenUtilization, into: &xml)
                try XML.Member("SessionTokenSize", Int32.markup).write(value.sessionTokenSize, into: &xml)
            }
        )
    }
}
