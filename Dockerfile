FROM debian:stable-slim

ENV DEBIAN_FRONTEND=noninteractive

# Argumentos de build
ARG SMB_USER=smbcamrec
ARG SMB_PASS=changeme

# Variables de entorno para el contenedor
ENV SMB_USER=${SMB_USER}
ENV SMB_PASS=${SMB_PASS}

RUN apt-get update && \
    apt-get install -y samba samba-common samba-common-bin gettext-base && \
    rm -rf /var/lib/apt/lists/*

COPY smb.conf.template /smb.conf.template
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

RUN mkdir -p /smb && chmod 0777 /smb
VOLUME ["/smb"]

EXPOSE 445 139

ENTRYPOINT ["/entrypoint.sh"]
CMD ["smbd", "--foreground", "--no-process-group"]
