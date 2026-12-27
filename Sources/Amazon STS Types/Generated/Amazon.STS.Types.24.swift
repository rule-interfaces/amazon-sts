public import XML

extension Amazon.STS {
    public struct TrustBundleEntry: Hashable, Sendable, XML.Coded {
        public var trustDomain: String
        public var bundle: String

        public init(trustDomain: String, bundle: String) {
            self.trustDomain = trustDomain
            self.bundle = bundle
        }
    }
}

extension Amazon.STS.TrustBundleEntry {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    trustDomain: try XML.Member("TrustDomain", String.markup).required(in: xml),
                    bundle: try XML.Member("Bundle", String.markup).required(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TrustDomain", String.markup).write(value.trustDomain, into: &xml)
                try XML.Member("Bundle", String.markup).write(value.bundle, into: &xml)
            }
        )
    }
}
