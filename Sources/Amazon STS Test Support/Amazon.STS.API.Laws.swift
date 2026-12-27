public import Amazon_STS

extension Amazon.STS.API {
    public enum Laws {}
}

extension Amazon.STS.API.Laws {
    public static func reads(_ call: Amazon.STS.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Amazon.STS.API.router)
    }
}
