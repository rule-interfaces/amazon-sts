# amazon-sts

An unofficial interface for the Amazon API. Not affiliated with Amazon.

Amazon's Security Token Service (STS) as a typed Swift interface.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/amazon-sts", branch: "main")`
- `.product(name: "Amazon STS", package: "amazon-sts")`
- `.product(name: "Amazon STS HTTP Client", package: "amazon-sts")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Amazon STS Test Support", package: "amazon-sts")`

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

`swift run --traits Generator "Amazon STS Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.STS.client(credential:region:now:over:)` signs each call. `assumeRoleWithSAML` and `assumeRoleWithWebIdentity` need no credential, so `Amazon.STS.client(region:over:)` signs nothing.

A type that holds a secret access key, a token or an assertion that Amazon's model calls sensitive prints `hidden` in its place, and a failure holds no part of a reply it could not read. The model does not call `sessionToken` and `tokenCode` sensitive, so these two print. A value itself, once taken out, prints as any text: do not log it.
