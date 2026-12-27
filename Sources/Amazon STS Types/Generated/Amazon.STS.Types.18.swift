public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import XML

extension Amazon.STS {
    public struct IssueWorkloadIdentityContextResponse: Hashable, Sendable, XML.Coded {
        public var providedContext: Amazon.STS.ProvidedContext
        public var subject: String
        public var audience: String?
        public var expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sessionExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            providedContext: Amazon.STS.ProvidedContext,
            subject: String,
            audience: String? = nil,
            expiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sessionExpiration: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.providedContext = providedContext
            self.subject = subject
            self.audience = audience
            self.expiration = expiration
            self.sessionExpiration = sessionExpiration
        }
    }
}

extension Amazon.STS.IssueWorkloadIdentityContextResponse {
    public static var markup: XML.Coder<Self> {
        .init(
            read: { (xml: XML) throws(XML.Error) in
                Self(
                    providedContext: try XML.Member("ProvidedContext", Amazon.STS.ProvidedContext.markup).required(in: xml),
                    subject: try XML.Member("Subject", String.markup).required(in: xml),
                    audience: try XML.Member("Audience", String.markup).optional(in: xml),
                    expiration: try XML.Member("Expiration", Amazon.STS.markup(of: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml),
                    sessionExpiration: try XML.Member("SessionExpiration", Amazon.STS.markup(of: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).optional(in: xml)
                )
            },
            write: { (value: Self, xml: inout XML) throws(XML.Error) in
                try XML.Member("ProvidedContext", Amazon.STS.ProvidedContext.markup).write(value.providedContext, into: &xml)
                try XML.Member("Subject", String.markup).write(value.subject, into: &xml)
                try XML.Member("Audience", String.markup).write(value.audience, into: &xml)
                try XML.Member("Expiration", Amazon.STS.markup(of: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.expiration, into: &xml)
                try XML.Member("SessionExpiration", Amazon.STS.markup(of: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.self)).write(value.sessionExpiration, into: &xml)
            }
        )
    }
}
