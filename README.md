---

# 🛠️ CryptoOps — Observabilité Crypto DevOps Stack Licence GPL v3


## 🚀 Présentation

**CryptoOps** est une stack DevOps modulaire pour la supervision et l’analyse de données crypto en temps réel.
Basée sur **Grafana**, **Prometheus**, et un **exporter Python**, elle offre une observabilité complète des cours et volumes Binance.
L’ensemble est provisionné en **IaC** (Infrastructure as Code), versionné et reproductible.


---

# ⚙️ Architecture

```
+-------------------+       +------------------+       +------------------+
|  Binance API      | --->  |  Exporter Flask  | --->  |   Prometheus     |
|  (REST JSON)      |       |  (port 8000)     |       |   (port 9090)    |
+-------------------+       +------------------+       +------------------+
                                                           |
                                                           v
                                                   +------------------+
                                                   |     Grafana      |
                                                   |  (port 3000)     |
                                                   +------------------+
```

**Stack Dockerisée :**

* `binance-exporter` → collecte et expose les métriques Binance sous format Prometheus.
* `prometheus` → scrape les métriques toutes les 10s.
* `grafana` → visualise les prix BTC/EUR, ETH/EUR, volumes et alertes.

---

## 📦 Structure du projet

```
cryptoOps/
├── grafana-iac/              # Stack Grafana complète (IaC)
│   ├── docker-compose.yml
│   ├── prometheus.yml
│   ├── provisioning/
│   │   ├── dashboards/
│   │   │   ├── dashboard.yml
│   │   │   └── main.json
│   │   └── datasources/
│   │       └── binance.yml
├── exporter/                 # Exporter Flask pour Prometheus
│   ├── Dockerfile
│   ├── app.py
│   └── requirements.txt
├── scripts/                  # Scripts DevOps
│   ├── init                  # Build + démarrage rapide
│   ├── reset.sh              # Reset complet Colima + Docker
│   └── redeploy.sh           # Reset + rebuild + lancement auto
└── terraform/                # Déploiement IaC (Docker provider)
    └── main.tf
```

---

## 🧰 Prérequis

* **macOS / Linux**
* **Homebrew**
* **Colima** (daemon Docker minimaliste)
* **Docker CLI v24+**
* **Terraform** (facultatif, pour IaC complet)
* **Python 3.11+** (si tu veux lancer l’exporter localement)

### Installation rapide

```bash
brew install colima docker jq
colima start --cpu 4 --memory 6 --disk 60
```

---

## 🧱 Mise en route

### 1️⃣ Reset complet de l’environnement Docker/Colima

```bash
./scripts/reset.sh
```

> 🔥 Supprime les anciennes VM, volumes et images, puis recrée un environnement propre.

---

### 2️⃣ Démarrage de la stack d’observabilité

```bash
cd grafana-iac
docker compose up -d --build
```

**Services accessibles :**

| Service        | URL                                                            | Port |
| -------------- | -------------------------------------------------------------- | ---- |
| Grafana        | [http://localhost:3000](http://localhost:3000)                 | 3000 |
| Prometheus     | [http://localhost:9090](http://localhost:9090)                 | 9090 |
| Exporter Flask | [http://localhost:8000/metrics](http://localhost:8000/metrics) | 8000 |

---

## 📊 Vérifications

### 🔹 Prometheus

→ Ouvre [http://localhost:9090](http://localhost:9090)
→ Recherche `binance_price` ou `binance_volume_24h`

### 🔹 Exporter

→ Ouvre [http://localhost:8000/metrics](http://localhost:8000/metrics)
Exemple de sortie :

```
binance_price{symbol="BTCEUR"} 67952.23
binance_volume_24h{symbol="ETHEUR"} 1458.87
```

### 🔹 Grafana

→ Ouvre [http://localhost:3000](http://localhost:3000)
Connexion : `admin / admin`
Dashboard : **Binance Prometheus Dashboard**

---

## 🧩 Scripts utiles

| Script                           | Description                                                 |
| -------------------------------- | ----------------------------------------------------------- |
| `scripts/init`                   | Build & lancement local de Grafana                          |
| `scripts/reset.sh`               | Réinitialisation totale de Colima + Docker                  |
| `scripts/redeploy.sh`            | Reset complet + redeploiement auto + ouverture Grafana      |
| `scripts/kill_docker_desktop.sh` | (optionnel) Ferme Docker Desktop s’il interfère avec Colima |

---

## 🔐 Sécurité et bonnes pratiques

* Toujours vérifier le **contexte Docker actif** :

  ```bash
  docker context ls
  ```

  ✅ doit être `colima *`.

* Ne pas mélanger Docker Desktop et Colima en parallèle.

* Toujours versionner ton dossier `provisioning/` pour tracer dashboards et datasources.

* Les mots de passe Grafana doivent être stockés dans un fichier `.env` ou un secret manager (Vault, Doppler…).

---

## 🧠 Maintenance & Debug

### Logs Grafana :

```bash
docker logs grafana | grep provisioning
```

### Logs Prometheus :

```bash
docker logs prometheus
```

### Logs Exporter :

```bash
docker logs binance-exporter
```

---

## 🚀 Pipeline IaC (Terraform)

Lancer un déploiement Terraform local :

```bash
cd terraform
terraform init
terraform apply -auto-approve
```

Le provider Docker instancie ton stack avec les mêmes volumes et provisioning.

---

## 🧠 À venir

* [ ] Alerte Grafana PromQL : *BTC chute >2% en 30min*
* [ ] Pipeline CI/CD GitHub Actions
* [ ] Export S3 / GCS des dashboards
* [ ] Module Terraform réutilisable

---

## 👨‍💻 Auteur

**Siegfried SEKKAI**
Ingénieur DevOps / SRE — Observabilité & Cloud Automation
💡 Passionné par la culture open source, le monitoring et la philosophie de la fiabilité.

---

Souhaites-tu que je t’ajoute **le bloc “Alerting Grafana IaC”** (PromQL + YAML de provisioning `/provisioning/alerting/`) directement prêt à versionner dans le README ?
