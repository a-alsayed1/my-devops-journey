# Stage 1: build stage
FROM python:3.12-slim-bookworm AS build
WORKDIR /app
RUN apt-get update && apt-get install -y gcc python3-dev libmariadb-dev pkg-config
COPY . .
RUN pip install flask mysqlclient

# Stage 2: production stage
FROM python:3.12-slim-bookworm
WORKDIR /app
RUN apt-get update && apt-get install -y libmariadb3
COPY --from=build /usr/local/lib/python3.12/site-packages /usr/local/lib/python3.12/site-packages
COPY --from=build /app /app
EXPOSE 5002
CMD ["python", "app.py"]