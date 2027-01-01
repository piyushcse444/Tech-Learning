# linux-lab base image: disposable synthetic Ubuntu server for the 7-day sprint.
# Synthetic data only. Rebuild = fresh baseline (equivalent of a fresh VM snapshot).
FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      sudo lsof procps bsdutils acl file python3 curl ca-certificates \
 && rm -rf /var/lib/apt/lists/*

COPY provision.sh provision-lab-b.sh /usr/local/sbin/
RUN chmod +x /usr/local/sbin/provision.sh /usr/local/sbin/provision-lab-b.sh && /usr/local/sbin/provision.sh

CMD ["sleep", "infinity"]