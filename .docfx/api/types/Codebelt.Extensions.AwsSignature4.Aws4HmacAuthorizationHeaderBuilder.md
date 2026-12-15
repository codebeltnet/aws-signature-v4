---
uid: Codebelt.Extensions.AwsSignature4.Aws4HmacAuthorizationHeaderBuilder
example:
  - *content
---

Build an AWS Signature Version 4 authorization header from an ASP.NET Core `HttpRequest`. This example uses a fixed UTC timestamp and sample credentials to sign an in-memory S3 ListObjectsV2 request.

```csharp
using System;
using Codebelt.Extensions.AwsSignature4;
using Microsoft.AspNetCore.Http;

namespace Aws4Example;

class Program
{
    static void Main()
    {
        var timestamp = new DateTime(2022, 7, 10, 12, 50, 42, DateTimeKind.Utc);
        var request = new DefaultHttpContext().Request;
        request.Method = "GET";
        request.Path = "/";
        request.QueryString = QueryString.Create("list-type", "2");
        request.Headers.Host = "cuemon.s3.amazonaws.com";
        request.Headers["x-amz-date"] = timestamp.ToAwsDateTimeString();
        // SHA-256 digest of the empty GET request body.
        request.Headers["x-amz-content-sha256"] = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855";

        var header = new Aws4HmacAuthorizationHeaderBuilder()
            .AddFromRequest(request)
            .AddClientId("AKIAIOSFODNN7EXAMPLE")
            .AddClientSecret("wJalrXUtnFEMI/K7MDENG/bPxRfiCYEXAMPLEKEY")
            .AddCredentialScope(timestamp, region: "eu-west-1", service: "s3")
            .Build();

        Console.WriteLine(header);
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="cb440dc62cec90ecbbb7d44f"><a href="~/run-actions/cb440dc62cec90ecbbb7d44f/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/cb440dc62cec90ecbbb7d44f/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

The generated header includes the `20220710/eu-west-1/s3/aws4_request` scope, the `host;x-amz-content-sha256;x-amz-date` signed headers, and the signature `3d2c4a14b38d0283bb697176ade57b2118110de0f00c387d7f0ef58c55a5b91d`.

For a complete, real-world example that demonstrates building a full AWS Signature Version 4 header from an `HttpRequest`, see the [Aws4HmacAuthorizationHeaderBuilderTest](https://github.com/codebeltnet/aws-signature-v4/blob/main/test/Codebelt.Extensions.AwsSignature4.Test/Aws4HmacAuthorizationHeaderBuilderTest.cs) unit test in the repository.
