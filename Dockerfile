ARG UBUNTU_IMAGE=ubuntu:24.04
FROM ${UBUNTU_IMAGE}

ARG DEBIAN_FRONTEND=noninteractive
RUN apt-get update \
    && apt-get install -y --no-install-recommends \
       ca-certificates python3 make \
       libstdc++6 zlib1g libffi8 libedit2 libtinfo6 libxml2 \
       texlive-latex-extra texlive-pictures texlive-fonts-recommended \
    && rm -rf /var/lib/apt/lists/*

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8 \
    PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    HOME=/tmp \
    TEXMFVAR=/tmp/texmf-var \
    TEXMFCONFIG=/tmp/texmf-config

WORKDIR /opt/aether
COPY . /opt/aether/
RUN test "$(uname -m)" = x86_64 \
    && mkdir -p results \
    && chmod -R a+rX /opt/aether \
    && python3 scripts/verify_files.py \
    && bin/kernel-opt --version \
    && bin/application-opt --version \
    && bin/mlir-translate --version \
    && bin/clang14/clang++ --version \
    && dpkg-query -W > /opt/aether/container-packages.tsv

LABEL org.opencontainers.image.title="Aether Artifact Evaluation" \
      org.opencontainers.image.description="Reproduce Figures 7, 8, 9 and 12"

ENTRYPOINT ["python3", "/opt/aether/scripts/container_entrypoint.py"]
CMD ["reproduce"]
