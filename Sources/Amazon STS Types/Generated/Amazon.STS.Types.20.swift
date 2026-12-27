public import XML

extension Amazon.STS {
    public struct AssumedRoleUser: Hashable, Sendable, XML.Coded {
        public var assumedRoleId: String
        public var arn: String

        public init(assumedRoleId: String, arn: String) {
            self.assumedRoleId = assumedRoleId
            self.arn = arn
        }
    }
}

extension Amazon.STS.AssumedRoleUser {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    assumedRoleId: try XML.Member("AssumedRoleId", String.markup).required(in: xml),
                    arn: try XML.Member("Arn", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("AssumedRoleId", String.markup).write(value.assumedRoleId, into: &xml)
                try XML.Member("Arn", String.markup).write(value.arn, into: &xml)
            }
        )
    }
}
