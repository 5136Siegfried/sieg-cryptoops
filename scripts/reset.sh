#!/usr/bin/env bash
set -euo pipefail

echo "🧹 --- CryptoOps Environment Reset ---"

# 1. Vérifie si colima est installé
if ! command -v colima &>/dev/null; then
  echo "❌ Colima n'est pas installé. Installe-le avec : brew install colima docker"
  exit 1
fi

# 2. Vérifie le contexte docker actif
CURRENT_CONTEXT=$(docker context show 2>/dev/null || echo "none")

echo "🔍 Contexte Docker actuel : $CURRENT_CONTEXT"

if [[ "$CURRENT_CONTEXT" != "colima" ]]; then
  echo "⚙️  Bascule sur le contexte Colima..."
  docker context use colima || true
fi

# 3. Arrête les conteneurs en cours
RUNNING_CONTAINERS=$(docker ps -q)
if [[ -n "$RUNNING_CONTAINERS" ]]; then
  echo "🛑 Arrêt des conteneurs en cours..."
  docker stop $RUNNING_CONTAINERS || true
else
  echo "✅ Aucun conteneur actif."
fi

# 4. Demande confirmation avant de tout supprimer
echo ""
read -p "⚠️  Cette opération va SUPPRIMER toutes les images, volumes et VM Colima. Continuer ? (oui/non) : " confirm
if [[ "$confirm" != "oui" ]]; then
  echo "🛑 Annulé."
  exit 0
fi

# 5. Purge Docker
echo "🧨 Suppression des images, volumes et caches Docker..."
docker system prune -a --volumes -f

# 6. Réinitialise Colima
echo "🔥 Suppression complète de Colima..."
colima stop || true
colima delete --force || true

# 7. Recrée un nouvel environnement Colima
echo "🚀 Démarrage d'une nouvelle VM Colima..."
colima start --cpu 4 --memory 6 --disk 60

# 8. Rebasculer sur le bon contexte
docker context use colima

# 9. Vérification finale
echo ""
docker ps
colima status

echo ""
echo "✅ Environnement Colima + Docker totalement recréé."
echo "   Tu peux maintenant relancer :"
echo "   cd grafana-iac && docker compose up -d --build"
echo ""
