public import XML

extension Amazon.STS {
    public struct GetAccessKeyInfoResponse: Hashable, Sendable, XML.Coded {
        public var account: String?

        public init(account: String? = nil) {
            self.account = account
        }
    }
}

extension Amazon.STS.GetAccessKeyInfoResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    account: try XML.Member("Account", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Account", String.markup).write(value.account, into: &xml)
            }
        )
    }
}
