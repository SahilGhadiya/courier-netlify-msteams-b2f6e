FROM python:3.12-slim

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
      gcc \
      libmariadb-dev \
      pkg-config \
  && rm -rf /var/lib/apt/lists/*

COPY pyproject.toml README.md /app/
COPY pyproject.toml pdm.lock* ./
COPY . /app
ENV PYTHONPATH=/app/src
RUN pip3 install . && pip3 list && echo "Installed package"

EXPOSE 8001

CMD ["uvicorn", "src.main:app", "--host", "0.0.0.0", "--port", "8001"]
