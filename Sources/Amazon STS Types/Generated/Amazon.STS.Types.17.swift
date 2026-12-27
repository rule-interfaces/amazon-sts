public import Coder
import Form_IETF_RFC_3339
import Form_XML
public import IETF_RFC_3339
public import XML

extension Amazon.STS {
    public struct GetWebIdentityTokenResponse: Hashable, Sendable, XML.Coded {
        public var webIdentityToken: String?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(webIdentityToken: String? = nil, expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.webIdentityToken = webIdentityToken
            self.expiration = expiration
        }
    }
}

extension Amazon.STS.GetWebIdentityTokenResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    webIdentityToken: try XML.Member("WebIdentityToken", String.markup).optional(in: xml),
                    expiration: try XML.Member("Expiration", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("WebIdentityToken", String.markup).write(value.webIdentityToken, into: &xml)
                try XML.Member("Expiration", XML.Coder(form: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.expiration, into: &xml)
            }
        )
    }
}

extension Amazon.STS.GetWebIdentityTokenResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "webIdentityToken": webIdentityToken.map { _ in "hidden" } as Any,
                "expiration": expiration as Any,
            ],
            displayStyle: .struct
        )
    }
}
