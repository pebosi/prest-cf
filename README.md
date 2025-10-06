# PostgREST CloudFoundry

Running PostgREST in a CloudFoundry environment requires special environment variable naming.
This customized image exports the correct variable names to make PostgREST work with the dynamically set environment variables from CloudFoundry.

The image is based on the latest stable Alpine version, using the PostgREST binary from the latest stable PostgREST Docker image.

Versioning follows the same scheme as PostgREST, with an additional suffix for versions of this custom image.