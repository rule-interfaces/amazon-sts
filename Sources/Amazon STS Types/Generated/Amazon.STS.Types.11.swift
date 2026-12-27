public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import XML

extension Amazon.STS {
    public struct GetCertificateResponse: Hashable, Sendable, XML.Coded {
        public var certificate: String?
        public var certificateChain: String?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subject: String?

        public init(
            certificate: String? = nil,
            certificateChain: String? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subject: String? = nil
        ) {
            self.certificate = certificate
            self.certificateChain = certificateChain
            self.notBefore = notBefore
            self.notAfter = notAfter
            self.subject = subject
        }
    }
}

extension Amazon.STS.GetCertificateResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    certificate: try XML.Member("Certificate", String.markup).optional(in: xml),
                    certificateChain: try XML.Member("CertificateChain", String.markup).optional(in: xml),
                    notBefore: try XML.Member("NotBefore", Amazon.STS.markup(of: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    notAfter: try XML.Member("NotAfter", Amazon.STS.markup(of: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    subject: try XML.Member("Subject", String.markup).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("Certificate", String.markup).write(value.certificate, into: &xml)
                try XML.Member("CertificateChain", String.markup).write(value.certificateChain, into: &xml)
                try XML.Member("NotBefore", Amazon.STS.markup(of: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.notBefore, into: &xml)
                try XML.Member("NotAfter", Amazon.STS.markup(of: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.notAfter, into: &xml)
                try XML.Member("Subject", String.markup).write(value.subject, into: &xml)
            }
        )
    }
}
