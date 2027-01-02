# amazon-sts

An unofficial interface for the Amazon API. Not affiliated with or endorsed by Amazon.

Amazon's Security Token Service (STS) as a typed Swift interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-sts", branch: "main")`
- `.product(name: "Amazon STS", package: "amazon-sts")`
- `.product(name: "Amazon STS HTTP Client", package: "amazon-sts")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon STS Test Support", package: "amazon-sts")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

Module `XML` here has the same name as the one of apple/swift-mmio, and no alias is known to build both into one app.

## Start

`swift run --traits Generator "Amazon STS Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.STS.client(credential:region:now:over:)` signs each call. `assumeRoleWithSAML` and `assumeRoleWithWebIdentity` need no credential, so `Amazon.STS.client(region:over:)` signs nothing.

A type that holds a secret access key, a token or an assertion that Amazon's model calls sensitive prints `hidden` in its place, and a failure holds no part of a reply it could not read. The model does not call `sessionToken` and `tokenCode` sensitive, so these two print. A value itself, once taken out, prints as any text: do not log it.

## Products

- `Amazon STS` (library)
- `Amazon STS HTTP Client` (library)
- `Amazon STS Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Amazon_STS

- `Amazon.STS.API` (typealias)
- `Amazon.STS.Path` (struct)
- `AmazonSTSContracts` (enum)
- `AmazonSTSContracts.API` (struct)
- `AmazonSTSContracts.API.Interface` (protocol)
- `AmazonSTSContracts.API.Request` (enum)
- `AmazonSTSContracts.API.Request.AssumeRole` (struct)
- `AmazonSTSContracts.API.Request.AssumeRoleWithSAML` (struct)
- `AmazonSTSContracts.API.Request.AssumeRoleWithWebIdentity` (struct)
- `AmazonSTSContracts.API.Request.AssumeRoot` (struct)
- `AmazonSTSContracts.API.Request.DecodeAuthorizationMessage` (struct)
- `AmazonSTSContracts.API.Request.GetAccessKeyInfo` (struct)
- `AmazonSTSContracts.API.Request.GetCallerIdentity` (struct)
- `AmazonSTSContracts.API.Request.GetCertificate` (struct)
- `AmazonSTSContracts.API.Request.GetDelegatedAccessToken` (struct)
- `AmazonSTSContracts.API.Request.GetFederationToken` (struct)
- `AmazonSTSContracts.API.Request.GetScopedCredentials` (struct)
- `AmazonSTSContracts.API.Request.GetSessionToken` (struct)
- `AmazonSTSContracts.API.Request.GetTrustBundles` (struct)
- `AmazonSTSContracts.API.Request.GetWebIdentityToken` (struct)
- `AmazonSTSContracts.API.Request.GetWebIdentityToken.SubjectMode` (enum)
- `AmazonSTSContracts.API.Request.GetWebIdentityToken.TokenType` (enum)
- `AmazonSTSContracts.API.Request.IssueWorkloadIdentityContext` (struct)

### Amazon_STS_Test_Support

- `AmazonSTSContracts.API.Laws` (enum)

### Amazon_STS_Types

- `Amazon.STS` (enum)
- `Amazon.STS.AssumeRoleResponse` (struct)
- `Amazon.STS.AssumeRoleWithSAMLResponse` (struct)
- `Amazon.STS.AssumeRoleWithWebIdentityResponse` (struct)
- `Amazon.STS.AssumeRootResponse` (struct)
- `Amazon.STS.AssumedRoleUser` (struct)
- `Amazon.STS.Choices` (struct)
- `Amazon.STS.Choices.Buffer` (typealias)
- `Amazon.STS.Choices.Failure` (typealias)
- `Amazon.STS.Choices.Input` (typealias)
- `Amazon.STS.Credentials` (struct)
- `Amazon.STS.DecodeAuthorizationMessageResponse` (struct)
- `Amazon.STS.Failure` (enum)
- `Amazon.STS.Failure.Reason` (struct)
- `Amazon.STS.Failure.Refusal` (struct)
- `Amazon.STS.Failure.Refusal.Body` (typealias)
- `Amazon.STS.Failure.Refusal.Buffer` (typealias)
- `Amazon.STS.Failure.Refusal.Failure` (typealias)
- `Amazon.STS.Failure.Refusal.Input` (typealias)
- `Amazon.STS.Failure.Refusal.Output` (typealias)
- `Amazon.STS.FederatedUser` (struct)
- `Amazon.STS.GetAccessKeyInfoResponse` (struct)
- `Amazon.STS.GetCallerIdentityResponse` (struct)
- `Amazon.STS.GetCertificateResponse` (struct)
- `Amazon.STS.GetDelegatedAccessTokenResponse` (struct)
- `Amazon.STS.GetFederationTokenResponse` (struct)
- `Amazon.STS.GetScopedCredentialsResponse` (struct)
- `Amazon.STS.GetSessionTokenResponse` (struct)
- `Amazon.STS.GetTrustBundlesResponse` (struct)
- `Amazon.STS.GetWebIdentityTokenResponse` (struct)
- `Amazon.STS.IssueWorkloadIdentityContextResponse` (struct)
- `Amazon.STS.OriginIdentity` (struct)
- `Amazon.STS.PolicyDescriptorDottedForm` (struct)
- `Amazon.STS.ProvidedContext` (struct)
- `Amazon.STS.ProvidedContextDottedForm` (struct)
- `Amazon.STS.ScopedSession` (struct)
- `Amazon.STS.TagDottedForm` (struct)
- `Amazon.STS.TransactionContext` (struct)
- `Amazon.STS.TrustBundleEntry` (struct)
- `Amazon.STS.TrustedIdentityPropagationContext` (struct)

## Operations

### `AmazonSTSContracts.API`

- `assumeRole(_:)`: `POST /`
- `assumeRoleWithSAML(_:)`: `POST /`
- `assumeRoleWithWebIdentity(_:)`: `POST /`
- `assumeRoot(_:)`: `POST /`
- `decodeAuthorizationMessage(_:)`: `POST /`
- `getAccessKeyInfo(_:)`: `POST /`
- `getCallerIdentity(_:)`: `POST /`
- `getCertificate(_:)`: `POST /`
- `getDelegatedAccessToken(_:)`: `POST /`
- `getFederationToken(_:)`: `POST /`
- `getScopedCredentials(_:)`: `POST /`
- `getSessionToken(_:)`: `POST /`
- `getTrustBundles(_:)`: `POST /`
- `getWebIdentityToken(_:)`: `POST /`
- `issueWorkloadIdentityContext(_:)`: `POST /`

## Laws

- `Amazon.STS.API.Laws.reads(_:)`

## Left out

- The addresses of Amazon's other partitions (China, GovCloud) and the global address `sts.amazonaws.com`: give `HTTP.Client.origin` an address of your own.
- Signature Version 4A, which the model also allows: requests are signed with Version 4.
- The members Amazon adds to some refusals beside the code and the message, such as `reason` and `ResourceId`: `Amazon.STS.Failure.Reason` does not hold them.
- Keeping and renewing credentials: a call gives them with the moment they expire.

## Notice

`Tests/Fixtures/smithy.json` is Amazon's own model of the service, 15 operations, copied unchanged from [aws/api-models-aws](https://github.com/aws/api-models-aws/blob/2db75858fb106a3570a7f936172e785c7b2f12c1/models/sts/service/2011-06-15/sts-2011-06-15.json). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`, with Amazon's notice in `Tests/Fixtures/NOTICE`; so does `Tests/Fixtures/openapi.json`, which [amazon-smithy](https://github.com/rule-codes/amazon-smithy) makes from it. The licences of this package cover only what we add. This package is independent of Amazon, which neither makes nor endorses it.
