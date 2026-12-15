---
uid: Codebelt.Extensions.AwsSignature4.DateTimeExtensions
example:
  - *content
---

### Converting DateTime for AWS Credential Scope

Format the same UTC timestamp for the date component of the credential scope and for the `x-amz-date` request header. Both methods use the invariant culture and format the clock value you supply. Convert local timestamps to UTC before calling either method.

```csharp
using System;
using Codebelt.Extensions.AwsSignature4;

namespace Aws4Example;

class Program
{
    static void Main()
    {
        var timestamp = new DateTime(2022, 7, 10, 12, 50, 42, DateTimeKind.Utc);

        Console.WriteLine($"Date for credential scope: {timestamp.ToAwsDateString()}");  // 20220710
        Console.WriteLine($"x-amz-date header value: {timestamp.ToAwsDateTimeString()}");  // 20220710T125042Z
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="3af5be58f95963be263e48d6"><a href="~/run-actions/3af5be58f95963be263e48d6/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/3af5be58f95963be263e48d6/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

### ToAwsDateString Extension

Use `ToAwsDateString` to format the date component of the credential scope as `yyyyMMdd`. For this UTC timestamp, the date is `20240115`.

```csharp
using System;
using Codebelt.Extensions.AwsSignature4;

namespace Aws4Example;

class Program
{
    static void Main()
    {
        var timestamp = new DateTime(2024, 1, 15, 9, 30, 45, DateTimeKind.Utc);

        // Convert to date-only format for credential scope
        var dateForScope = timestamp.ToAwsDateString();

        Console.WriteLine($"Date for credential scope: {dateForScope}");  // Output: 20240115
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="d3c33640cc03b136d4eee7dc"><a href="~/run-actions/d3c33640cc03b136d4eee7dc/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/d3c33640cc03b136d4eee7dc/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->

### ToAwsDateTimeString Extension

Use `ToAwsDateTimeString` to format a UTC timestamp as `yyyyMMddTHHmmssZ` for the `x-amz-date` header. Use the same timestamp when building the credential scope.

```csharp
using System;
using Codebelt.Extensions.AwsSignature4;

namespace Aws4Example;

class Program
{
    static void Main()
    {
        var timestamp = new DateTime(2024, 1, 15, 14, 30, 45, DateTimeKind.Utc);

        // Convert to full date-time format for x-amz-date header
        var dateTimeForHeader = timestamp.ToAwsDateTimeString();

        Console.WriteLine($"Value for x-amz-date header: {dateTimeForHeader}");  // Output: 20240115T143045Z
    }
}
```

<!-- docfx-run-actions:start -->
<div class="docfx-run-actions" data-example-id="71a937d8d16ddd0315244771"><a href="~/run-actions/71a937d8d16ddd0315244771/native.ps1" data-transport="native">View Native Script</a> · <a href="~/run-actions/71a937d8d16ddd0315244771/docker.ps1" data-transport="docker">View Docker Script</a></div>
<!-- docfx-run-actions:end -->
