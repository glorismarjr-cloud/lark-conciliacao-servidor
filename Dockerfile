FROM python:3.12-slim
WORKDIR /app
COPY ["Lark_Conciliacao (3).zip", "/tmp/projeto.zip"]
RUN python -c "from zipfile import ZipFile; from pathlib import Path; z=ZipFile('/tmp/projeto.zip'); [Path(n).write_bytes(z.read('LarkConciliacao/server/'+n)) for n in ('app.py','models.py','reports.py','requirements.txt')]" && rm /tmp/projeto.zip && pip install --no-cache-dir -r requirements.txt
ENV DATA_DIR=/data
EXPOSE 8000
CMD ["sh", "-c", "exec uvicorn app:app --host 0.0.0.0 --port ${PORT:-8000}"]
