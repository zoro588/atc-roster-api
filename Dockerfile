FROM python:3.12-slim

WORKDIR /app
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PORT=80

COPY source.zip ./
RUN python -c "import zipfile; zipfile.ZipFile('source.zip').extractall('.')"
RUN pip install --no-cache-dir -i https://mirrors.cloud.tencent.com/pypi/simple -r requirements.txt || pip install --no-cache-dir -r requirements.txt

EXPOSE 80
CMD ["python", "app.py"]
