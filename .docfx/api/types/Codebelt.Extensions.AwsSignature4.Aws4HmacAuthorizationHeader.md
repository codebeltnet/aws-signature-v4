---
uid: Codebelt.Extensions.AwsSignature4.Aws4HmacAuthorizationHeader
example:
  - *content
---

Use `Aws4HmacAuthorizationHeader.Create` to inspect the fields of an existing AWS Signature Version 4 authorization header. The example prints the access key ID, credential scope, three signed header names, and signature from a sample header.

```csharp
using System;
using Codebelt.Extensions.AwsSignature4;

namespace Aws4Example;

class Program
{
    static void Main()
    {
        var headerString = "AWS4-HMAC-SHA256 Credential=AKIAIOSFODNN7EXAMPLE/20220710/eu-west-1/s3/aws4_request, SignedHeaders=host;x-amz-content-sha256;x-amz-date, Signature=3d2c4a14b38d0283bb697176ade57b2118110de0f00c387d7f0ef58c55a5b91d";

        var header = Aws4HmacAuthorizationHeader.Create(headerString);

        Console.WriteLine($"Client ID: {header.ClientId}");
        Console.WriteLine($"Credential Scope: {header.CredentialScope}");
        Console.WriteLine($"Signed Headers: {string.Join(";", header.SignedHeaders)}");
        Console.WriteLine($"Signature: {header.Signature}");
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="b58175b920507cf4e2c21bfb"><a href="~/run-actions/b58175b920507cf4e2c21bfb/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/b58175b920507cf4e2c21bfb/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
