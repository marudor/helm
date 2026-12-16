FROM alpine:3.25

WORKDIR /usr/src

ENV BASE_URL="https://get.helm.sh"

ENV HELM_3_FILE_AMD="helm-v4.3.3-linux-amd64.tar.gz"

ENV HELM_3_FILE_ARM="helm-v4.3.3-linux-arm64.tar.gz"
ENV PYTHONPATH="/usr/lib/python3.11/site-packages/"

COPY . /usr/src/

RUN sh /usr/src/install.sh

ENTRYPOINT ["node", "/usr/src/index.js"]
