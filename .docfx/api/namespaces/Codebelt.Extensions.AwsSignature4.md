---
uid: Codebelt.Extensions.AwsSignature4
summary: *content
---
When your ASP.NET Core application needs to sign HTTP requests for AWS services using Signature Version 4, this namespace provides a fluent builder pattern and extension methods that simplify AWS4-HMAC-SHA256 authentication. Use [`Aws4HmacAuthorizationHeaderBuilder`](xref:Codebelt.Extensions.AwsSignature4.Aws4HmacAuthorizationHeaderBuilder) to construct complete authorization headers from request data and credentials, or use the `DateTime` extension methods to format timestamps in AWS's required date formats.

[!INCLUDE [availability-modern](../../includes/availability-modern.md)]

## Start Here

**For building new authorization headers:** Start with [`Aws4HmacAuthorizationHeaderBuilder`](xref:Codebelt.Extensions.AwsSignature4.Aws4HmacAuthorizationHeaderBuilder), which provides a fluent interface to construct complete AWS Signature Version 4 authorization headers from your HTTP request and AWS credentials.

**For parsing existing headers:** Use [`Aws4HmacAuthorizationHeader.Create`](https://awssignature4.codebelt.net/api/Codebelt.Extensions.AwsSignature4.Aws4HmacAuthorizationHeader.html#Codebelt_Extensions_AwsSignature4_Aws4HmacAuthorizationHeader_Create_System_String_System_Action_Cuemon_AspNetCore_Authentication_AuthorizationHeaderOptions__) to read the client identifier, credential scope, signed header names, and signature from an existing authorization header.

**For date/time formatting:** Use the `DateTime` extension methods [`ToAwsDateString`](https://awssignature4.codebelt.net/api/Codebelt.Extensions.AwsSignature4.DateTimeExtensions.html#Codebelt_Extensions_AwsSignature4_DateTimeExtensions_ToAwsDateString_System_DateTime_) and [`ToAwsDateTimeString`](https://awssignature4.codebelt.net/api/Codebelt.Extensions.AwsSignature4.DateTimeExtensions.html#Codebelt_Extensions_AwsSignature4_DateTimeExtensions_ToAwsDateTimeString_System_DateTime_) to format request timestamps in the formats required by AWS Signature Version 4.

Use the builder when you already have an ASP.NET Core `HttpRequest` and need to construct its authorization header with credentials and a scope your application supplies. For AWS service calls through an AWS SDK client, configure the client's credentials and region and let it sign the requests. See [Create a signed AWS API request](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_sigv-create-signed-request.html).

## Related

- [AWS Signature Version 4](https://docs.aws.amazon.com/general/latest/gr/reference-for-signature-version-4.html) — Official AWS Signature Version 4 documentation
- [AWS Signature Version 4 Documentation](https://docs.aws.amazon.com/AmazonS3/latest/API/sig-v4-header-based-auth.html) — Header-based authentication specification

## Extension Members

| Type | Ext | Methods |
|---:|:-:|---|
| `DateTime` | ⬇️ | `ToAwsDateString`, `ToAwsDateTimeString` |
