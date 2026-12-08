FROM quay.io/jupyter/scipy-notebook:2026-11-30

# psycopg2 permite consultar PostgreSQL desde los notebooks
USER root
RUN pip install --no-cache-dir psycopg2-binary \
    && mkdir -p /home/jovyan/work \
    && chown -R jovyan:users /home/jovyan/work
USER jovyan

WORKDIR /home/jovyan/work
