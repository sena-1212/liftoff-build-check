FROM alpine/git:2.49.1
WORKDIR /src
COPY . .
RUN git config --global --add safe.directory /src && git status --short --branch && git describe --tags --always && printf 'CLOUDVERIFY-%s-OK\n' GIT-HISTORY
