# Pin the official multi-platform manifest. Renovate proposes deliberate digest updates.
FROM python:3.13-slim@sha256:168d3a5d10f2152f8e8d77b6843ac82c22a846cfefeef7afdf9aa630404e82a7

WORKDIR /app
COPY src/ /app/src/
COPY pyproject.toml /app/
RUN useradd --create-home --uid 10001 appuser \
    && python -m compileall -q /app/src \
    && chown -R appuser:appuser /app
USER 10001
ENV PYTHONPATH=/app/src
ENTRYPOINT ["python", "-m", "soup_cli.cli"]
