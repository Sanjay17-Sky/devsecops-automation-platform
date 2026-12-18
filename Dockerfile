FROM python:3.11-slim

WORKDIR /app

#update Debian packages
RUN apt-get update && \
    apt-get upgrade -y --no-install-recommends && rm -rf /var/lib/apt/lists/*

#copy dependencies    
COPY requirements.txt .

#install application dependencies
RUN pip install --no-cache-dir -r requirements.txt

#upgrade vulnerable python packages
RUN python -m pip install --no-cache-dir --upgrade \
    "jaraco.context>=6.1.0" \
    "wheel>=0.46.2"

#copy application code    
COPY app/ ./app/

#Create a non-root user 
RUN useradd -m appuser
USER appuser

EXPOSE 5000

CMD ["gunicorn", "--bind", "0.0.0:5000", "app.main:app"]