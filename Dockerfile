FROM python:3.15-alpine AS build
COPY --from=ghcr.io/astral-sh/uv:0.11.26 /uv /usr/local/bin/uv
WORKDIR /app
COPY pyproject.toml uv.lock LICENSE ./
COPY src src
RUN uv sync --frozen --no-dev --no-editable --no-build
FROM python:3.15-alpine
COPY --from=build /app/.venv /app/.venv
COPY LICENSE /usr/share/licenses/hypermesh-contract-authority/
ARG SOURCE_REVISION
ENV CONTRACT_AUTHORITY_SOURCE_REVISION=$SOURCE_REVISION
USER 10001:10001
ENTRYPOINT ["/app/.venv/bin/hypermesh-contract-authority"]
