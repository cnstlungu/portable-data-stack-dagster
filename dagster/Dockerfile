FROM python:3.12-slim

RUN apt-get update && apt-get install -y --no-install-recommends curl && rm -rf /var/lib/apt/lists/*

COPY --from=ghcr.io/astral-sh/uv:0.14.0 /uv /usr/local/bin/uv

COPY requirements.txt /tmp/requirements.txt

RUN uv pip install --no-cache --system -r /tmp/requirements.txt \
    && rm -f /tmp/requirements.txt

WORKDIR /

RUN mkdir -p /dagster_home
ENV DAGSTER_HOME=/dagster_home

COPY definitions.py /definitions.py
COPY entrypoint.sh /entrypoint.sh

RUN chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
CMD ["-h", "0.0.0.0", "-f", "/definitions.py"]
