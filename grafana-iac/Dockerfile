FROM grafana/grafana:latest

# Installation du plugin JSON API
RUN grafana-cli plugins install marcusolsson-json-datasource

# Copie du provisioning dans le conteneur
COPY provisioning /etc/grafana/provisioning

# Optionnel : configuration avancée (locale, thème, etc.) TODO Secret
ENV GF_SECURITY_ADMIN_USER=${GRAFANA_USER:-admin}\
    GF_SECURITY_ADMIN_PASSWORD=${GRAFANA_PASSWORD:-admin} \
    GF_USERS_ALLOW_SIGN_UP=false \
    GF_PATHS_PROVISIONING=/etc/grafana/provisioning

EXPOSE 3000
