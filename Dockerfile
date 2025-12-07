FROM ubuntu:xenial

# Install build dependencies
RUN apt update

RUN apt install -y build-essential bc libfdt-dev python2.7 python2.7-dev sudo openssl xz-utils

ARG USER_ID="1001"
ARG GROUP_ID="1001"

RUN groupadd --gid ${GROUP_ID} builder
RUN useradd --uid ${USER_ID} --gid builder builder --shell /bin/bash
RUN echo "ALL        ALL = (ALL) NOPASSWD: ALL" >> /etc/sudoers

# Create python symlink
RUN ln -s /usr/bin/python2.7 /usr/bin/python

CMD ["/bin/bash"]

