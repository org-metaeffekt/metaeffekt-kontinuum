# Fetch - Download Asset

This processor downloads a remote asset from a specified URL into a target directory.

## Properties

The different properties are sorted into three different groups which are explained in the top level [README](../../README.md)
of this repository.

### Input / Output
| Parameter        | Required | Description                                       |
|------------------|----------|---------------------------------------------------|
| output.asset.dir | yes      | The target directory to download the asset into.  |

### Parameters
| Parameter           | Required | Description                                                                               |
|---------------------|----------|-------------------------------------------------------------------------------------------|
| param.asset.url     | yes      | The URL of the remote asset to download.                                                  |
| param.username      | no       | Username for HTTP Basic Authentication. No default. |
| param.password      | no       | Password for HTTP Basic Authentication. No default. |
| param.token         | no       | Bearer token or token value for HTTP authentication. No default. Without `param.header.name` it is sent as `Authorization: Bearer <token>`. |
| param.header.name   | no       | Custom HTTP header name for token authentication (e.g. `PRIVATE-TOKEN`, `JOB-TOKEN`). No default. |
| param.header.value  | no       | Custom HTTP header value when custom header name is specified. No default. |

### Environment
None.
