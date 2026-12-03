FROM quay.io/jupyter/scipy-notebook:latest

# psycopg2 permite consultar PostgreSQL desde los notebooks
USER root
RUN pip install --no-cache-dir psycopg2-binary \
    && mkdir -p /home/jovyan/work \
    && chown -R jovyan:users /home/jovyan/work
USER jovyan

WORKDIR /home/jovyan/work
