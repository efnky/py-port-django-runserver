This is a RUNTIME-VERSION mismatch, NOT an application build error. The buildpack installed Python 3.11, but `django==6.0.6` requires Python >=3.12 (`Requires-Python >=3.12`). A Dockerfile starting FROM `python:3.12-slim` resolves it.

```dockerfile
FROM python:3.12-slim AS builder
WORKDIR /app
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

FROM python:3.12-slim
ENV PYTHONUNBUFFERED=1
ENV PATH="/opt/venv/bin:$PATH"
WORKDIR /app
COPY --from=builder /opt/venv /opt/venv
COPY . .
EXPOSE 8001
USER 1001
CMD ["python", "manage.py", "runserver", "0.0.0.0:8001"]
```