FROM python:3.15-alpine AS build
COPY --from=ghcr.io/astral-sh/uv:0.13.17@sha256:8378047194bd6f361220fb1a9af9cebb3f348ae967f2c7d5997d47fc3dd64fe9 /uv /usr/local/bin/uv
WORKDIR /app
COPY pyproject.toml uv.lock LICENSE ./
COPY src src
# Locked dependencies install from wheels only; only this project is built.
RUN uv sync --frozen --no-dev --no-install-project --no-build \
 && uv build --wheel --out-dir /tmp/dist \
 && uv pip install --python /app/.venv/bin/python --no-deps --no-build /tmp/dist/*.whl
FROM python:3.15-alpine
COPY --from=build /app/.venv /app/.venv
COPY LICENSE /usr/share/licenses/hypermesh-contract-authority/
ARG SOURCE_REVISION
ENV CONTRACT_AUTHORITY_SOURCE_REVISION=$SOURCE_REVISION
USER 10001:10001
ENTRYPOINT ["/app/.venv/bin/hypermesh-contract-authority"]
# Allow peers on the private container network to reach the service.
CMD ["--bind-host", "0.0.0.0"]
