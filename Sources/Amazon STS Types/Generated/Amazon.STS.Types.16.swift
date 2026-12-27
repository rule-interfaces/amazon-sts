public import XML

extension Amazon.STS {
    public struct GetTrustBundlesResponse: Hashable, Sendable, XML.Coded {
        public var trustBundles: [Amazon.STS.TrustBundleEntry]?

        public init(trustBundles: [Amazon.STS.TrustBundleEntry]? = nil) {
            self.trustBundles = trustBundles
        }
    }
}

extension Amazon.STS.GetTrustBundlesResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    trustBundles: try XML.Member("TrustBundles", XML.Coder.list("member", Amazon.STS.TrustBundleEntry.markup)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("TrustBundles", XML.Coder.list("member", Amazon.STS.TrustBundleEntry.markup)).write(value.trustBundles, into: &xml)
            }
        )
    }
}
