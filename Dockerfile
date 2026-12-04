FROM python:3.12-slim
RUN apt-get update && apt-get install -y --no-install-recommends openssh-client \
 && rm -rf /var/lib/apt/lists/* \
 && pip install --no-cache-dir "ansible-core==2.18.*"
WORKDIR /ansible
COPY requirements.yml .
RUN ansible-galaxy collection install -r requirements.yml
COPY . .
ENTRYPOINT ["ansible-playbook"]
