# Samba Docker for Xiaomi Home

This project provides a ready-to-use Docker container to share a folder via Samba, specially for collecting all videos from the Xiaomi Home cameras without installing any service.
It allows you to define the user and password both at build time and runtime.

## Main files

- Dockerfile: Builds the image with Samba and required utilities. Uses build arguments for user and password.
- entrypoint.sh: Generates smb.conf interpolating the user, creates the user, sets the password, and checks permissions.
- smb.conf.template: Samba configuration template, uses ${SMB_USER} for the forced user.
- docker-compose.yml: Lets you define user and password via build args and environment variables.

## Quick usage

Edit docker-compose.yml and set SMB_USER and SMB_PASS in both build.args and environment as needed.

### Start the service:

The shared resource will be available on your local network in the /smb folder.

## Environment variables and build args
SMB_USER: Samba user (default: smbcamrec)
SMB_PASS: Samba password (default: changeme)
You can override these values both at build time and when starting the container.

## Shared volume
The ./smb-data volume is mounted to /smb inside the container. You can change this as needed.



Note: If you change the user name in the compose file, make sure it matches the force user directive in smb.conf.template (use ${SMB_USER} for interpolation).

