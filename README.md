
# PythonDockerImages

[![Docker Pulls](https://badgen.net/docker/pulls/bral1488/python_docker_builder?icon=docker&label=pulls)](https://hub.docker.com/repository/docker/bral1488/python_docker_builder/)
[![Docker Stars](https://badgen.net/docker/stars/bral1488/python_docker_builder?icon=docker&label=stars)](https://hub.docker.com/repository/docker/bral1488/python_docker_builder/)


***A special repository for building docker images and artifacts for 214 cabinet.***


## Rebuild an image

Open [Actions → Rebuild Docker image](https://github.com/bralbral/PythonDockerImages/actions/workflows/docker-image.yml),
click **Run workflow**, and select `airflow` or `spark`. The run builds, tests,
and publishes only the selected image. Pushes and pull requests do not rebuild
or publish either image.

To rebuild only Airflow from the default branch with the GitHub CLI:

```sh
gh workflow run docker-image.yml --ref main -f image=airflow
```

After the smoke tests pass, the image is published to [Docker Hub](https://hub.docker.com/r/bral1488/python_docker_builder/tags)
with the tag `3.12-<image>-<run-id>-<attempt>`. The selected image's Python
downloads are attached to the workflow run under **Artifacts**.

The Airflow image uses Debian 12 Bookworm with Python 3.12. It includes `curl`,
`ping`, `nano`, and `mc`; compilers and development headers are kept out of the
runtime image. PySpark stays on 4.1.1 to match Spark, and Folium stays on 0.19.5
for `offline_folium`. The runtime does not bundle NLTK or the Google Cloud,
Azure, and Snowflake Airflow providers. FAB OAuth remains available.

