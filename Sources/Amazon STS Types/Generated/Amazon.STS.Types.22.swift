public import XML

extension Amazon.STS {
    public struct FederatedUser: Hashable, Sendable, XML.Coded {
        public var federatedUserId: String
        public var arn: String

        public init(federatedUserId: String, arn: String) {
            self.federatedUserId = federatedUserId
            self.arn = arn
        }
    }
}

extension Amazon.STS.FederatedUser {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    federatedUserId: try XML.Member("FederatedUserId", String.markup).required(in: xml),
                    arn: try XML.Member("Arn", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("FederatedUserId", String.markup).write(value.federatedUserId, into: &xml)
                try XML.Member("Arn", String.markup).write(value.arn, into: &xml)
            }
        )
    }
}
