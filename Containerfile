# Scout Jeopardy - container image.
# Build and run it with ./deploy.sh (see README.md). questions.txt and images/
# are mounted from the host at /data, so edits take effect on "New game"
# without a rebuild.
FROM python:3-slim
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1 PORT=8649 \
    PUBLIC_URL= JEOPARDY_DATA=/data
RUN useradd --system --uid 10649 --no-create-home --shell /usr/sbin/nologin jeopardy
WORKDIR /app
# Built-in copy is only a fallback if the /data mount is missing.
COPY jeopardy.py questions.txt /app/
COPY images /app/images
USER jeopardy
EXPOSE 8649
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s --retries=3 \
  CMD python -c "import urllib.request,os;urllib.request.urlopen('http://127.0.0.1:%s/healthz' % os.environ.get('PORT','8649'),timeout=4)"
CMD ["python", "/app/jeopardy.py", "--no-browser"]
