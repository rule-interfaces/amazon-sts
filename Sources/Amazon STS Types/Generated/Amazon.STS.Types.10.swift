public import XML

extension Amazon.STS {
    public struct GetCallerIdentityResponse: Hashable, Sendable, XML.Coded {
        public var userId: String?
        public var account: String?
        public var arn: String?

        public init(userId: String? = nil, account: String? = nil, arn: String? = nil) {
            self.userId = userId
            self.account = account
            self.arn = arn
        }
    }
}

extension Amazon.STS.GetCallerIdentityResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    userId: try XML.Member("UserId", String.markup).optional(in: xml),
                    account: try XML.Member("Account", String.markup).optional(in: xml),
                    arn: try XML.Member("Arn", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("UserId", String.markup).write(value.userId, into: &xml)
                try XML.Member("Account", String.markup).write(value.account, into: &xml)
                try XML.Member("Arn", String.markup).write(value.arn, into: &xml)
            }
        )
    }
}
