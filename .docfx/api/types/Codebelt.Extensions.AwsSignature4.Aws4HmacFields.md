---
uid: Codebelt.Extensions.AwsSignature4.Aws4HmacFields
example:
  - *content
---

Use the `Aws4HmacFields` constants when you need the scheme, timestamp, or credential scope for signing diagnostics. This example formats a UTC timestamp with the invariant culture and shows the scope for S3 in `us-east-1`. Use `Aws4HmacAuthorizationHeaderBuilder` to assemble the scope and generate a signed authorization header.

```csharp
using System;
using System.Globalization;
using Codebelt.Extensions.AwsSignature4;

namespace Aws4Example;

class Program
{
    static void Main()
    {
        var timestamp = new DateTime(2022, 7, 10, 12, 50, 42, DateTimeKind.Utc);
        const string region = "us-east-1";
        const string service = "s3";

        var dateStamp = timestamp.ToString(Aws4HmacFields.DateStampFormat, CultureInfo.InvariantCulture);
        var dateTimeStamp = timestamp.ToString(Aws4HmacFields.DateTimeStampFormat, CultureInfo.InvariantCulture);
        var credentialScope = $"{dateStamp}/{region}/{service}/{Aws4HmacFields.Aws4Request}";

        Console.WriteLine($"Scheme: {Aws4HmacFields.Scheme}");
        Console.WriteLine($"Date-time stamp: {dateTimeStamp}");
        Console.WriteLine($"Credential scope: {credentialScope}");
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="6cb5200a76f8c7624a0f4ea9"><a href="~/run-actions/6cb5200a76f8c7624a0f4ea9/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/6cb5200a76f8c7624a0f4ea9/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
