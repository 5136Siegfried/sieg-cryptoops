FROM python:3.11-slim
RUN pip install prometheus_client requests
WORKDIR /app
COPY app.py /app/
EXPOSE 8000
CMD ["python", "app.py"]
