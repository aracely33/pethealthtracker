#!/bin/bash

REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)
OWNER=$(echo $REPO | cut -d'/' -f1)

echo "📋 1. Creando tablero de GitHub Projects..."
PROJECT_URL=$(gh project create --owner "$OWNER" --title "Pet Health Tracker - MVP" --format json | grep -o 'https://[^"]*')
PROJECT_NUMBER=$(echo $PROJECT_URL | awk -F'/' '{print $NF}')

echo "🔗 2. Vinculando el Project #$PROJECT_NUMBER al repositorio $REPO..."
gh project link "$PROJECT_NUMBER" --owner "$OWNER" --repo "$REPO"

echo "📥 3. Agregando todos los Issues existentes al tablero Kanban..."
ISSUE_URLS=$(gh issue list -R "$REPO" --state all --limit 100 --json url -q '.[].url')

for URL in $ISSUE_URLS; do
  gh project item-add "$PROJECT_NUMBER" --owner "$OWNER" --url "$URL"
  echo "   ✅ Agregado: $URL"
done

echo "🚀 ¡Tablero Kanban listo! Ábrelo aquí: $PROJECT_URL"
