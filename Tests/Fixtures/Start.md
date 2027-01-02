`swift run --traits Generator "Amazon STS Generator" generate` writes the description and the code again, and `coverage` in the place of `generate` lists what is missing.

`Amazon.STS.client(credential:region:now:over:)` signs each call. `assumeRoleWithSAML` and `assumeRoleWithWebIdentity` need no credential, so `Amazon.STS.client(region:over:)` signs nothing.

A type that holds a secret access key, a token or an assertion that Amazon's model calls sensitive prints `hidden` in its place, and a failure holds no part of a reply it could not read. The model does not call `sessionToken` and `tokenCode` sensitive, so these two print. A value itself, once taken out, prints as any text: do not log it.
