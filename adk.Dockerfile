FROM python:3.13
WORKDIR /opt/adk/
RUN pip install --no-cache-dir \
    google-adk==2.16.1
COPY ./adk-samples/python/agents/ .
EXPOSE 8000
CMD ["adk", "api_server", "--host", "0.0.0.0", "--port", "8000", "./podcast_transcript_agent"]
