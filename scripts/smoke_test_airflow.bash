#!/usr/bin/env bash
set -euo pipefail

docker run --rm --network none --user 50001:0 -i "$1" bash -se <<'SMOKE'
. /etc/os-release
test "$ID:$VERSION_ID" = debian:12
for tool in curl ping nano mc; do
    command -v "$tool"
done
ping -c 1 127.0.0.1
python -m pip check
test "$(airflow version)" = "$AIRFLOW_VERSION"
airflow db migrate
airflow db check
python - <<'PY'
from importlib.metadata import version

import fastparquet
import folium
import MySQLdb
import nltk
import offline_folium
import pyodbc
import pyspark
from airflow.providers.apache.spark.operators.spark_submit import SparkSubmitOperator

assert pyspark.__version__ == version("pyspark") == version("pyspark-client")
assert folium.__version__ == "0.19.5", folium.__version__
assert "ODBC Driver 18 for SQL Server" in pyodbc.drivers(), pyodbc.drivers()
PY
SMOKE
