#if HTTPClient
    public import Amazon_STS
    public import Amazon_Signature
    import Amazon_Signature_HTTP_Client
    public import HTTP_Client
    import IETF_RFC_3986

    extension Amazon.STS {
        public static var service: String { "sts" }

        public static func client(
            credential: Amazon.Signature.Credential,
            region: String,
            now: @escaping @Sendable () -> Int,
            over client: HTTP.Client
        ) -> HTTP.Client {
            client
                .signed(by: credential, region: region, service: service, now: now)
                .origin(IETF.RFC.`3986`.URI(unchecked: Amazon.STS.origin(region: region)))
        }

        public static func client(region: String, over client: HTTP.Client) -> HTTP.Client {
            client.origin(IETF.RFC.`3986`.URI(unchecked: Amazon.STS.origin(region: region)))
        }
    }
#endif
