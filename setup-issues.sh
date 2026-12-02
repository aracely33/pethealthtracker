#!/bin/bash

REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)

echo "🏷️ 1. Creando etiquetas (Labels)..."
gh label create "backend" --color "0E8A16" --description "API Routes, Services, Prisma" -R $REPO 2>/dev/null
gh label create "frontend" --color "1D76DB" --description "UI, Shadcn, Mobile-first views" -R $REPO 2>/dev/null
gh label create "devops" --color "5319E7" --description "Deploy, CI/CD, Supabase, Cron" -R $REPO 2>/dev/null
gh label create "mvp-critical" --color "D93F0B" --description "Flujo crítico para el demo" -R $REPO 2>/dev/null

echo "📅 2. Creando Milestones (Sprints desde el 30 de Noviembre)..."
# Nota: Las fechas due_on están en formato ISO 8601 (UTC)
gh api repos/$REPO/milestones -f title="Sprint 0: Setup & Despliegue Temprano (30 Nov - 6 Dic)" -f description="Configuración de DB, Auth, CI/CD en Vercel y primer despliegue productivo antes de iniciar la simulación." -f due_on="2026-12-06T23:59:59Z"
gh api repos/$REPO/milestones -f title="Sprint 1: Auth & Perfiles de Mascotas (7 Dic - 11 Dic)" -f description="Gestión de usuarios y CRUD completo de mascotas con subida de fotos." -f due_on="2026-12-11T23:59:59Z"
gh api repos/$REPO/milestones -f title="Sprint 2: Registro de Salud & Documentos (14 Dic - 18 Dic)" -f description="Historial de vacunas, desparasitación, citas veterinarias y adjuntos." -f due_on="2026-12-18T23:59:59Z"
gh api repos/$REPO/milestones -f title="Sprint 3: Nutrición, Alertas & Dashboard (21 Dic - 25 Dic)" -f description="Planes de alimentación, cron jobs de recordatorios por email y dashboard resumen." -f due_on="2026-12-25T23:59:59Z"
gh api repos/$REPO/milestones -f title="Sprint 4: QA, Flujo Demo & Entrega Final (28 Dic - 31 Dic)" -f description="Pruebas E2E del recorrido feliz, validaciones estrictas y pulido UI." -f due_on="2026-12-31T23:59:59Z"

echo "📝 3. Creando Issues por Sprint..."

# --- SPRINT 0 (30 Nov - 6 Dic: Adelanto y Despliegue Temprano) ---
gh issue create -R $REPO -m "Sprint 0: Setup & Despliegue Temprano (30 Nov - 6 Dic)" -l "devops,backend" \
  --title "[DevOps] Configurar proyecto en Supabase (PostgreSQL + Auth + Storage Buckets)" \
  --body "Crear proyecto en Supabase, obtener credenciales para .env.local y crear buckets públicos/privados para 'pet-photos' y 'health-docs'."

gh issue create -R $REPO -m "Sprint 0: Setup & Despliegue Temprano (30 Nov - 6 Dic)" -l "backend" \
  --title "[DB] Definir schema.prisma completo y ejecutar primera migración" \
  --body "Implementar modelos User (con campo role), Pet, HealthRecord, NutritionPlan y Reminder según el ERD."

gh issue create -R $REPO -m "Sprint 0: Setup & Despliegue Temprano (30 Nov - 6 Dic)" -l "devops,mvp-critical" \
  --title "[DevOps] Despliegue temprano en Vercel + variables de entorno" \
  --body "Conectar repositorio de GitHub a Vercel, configurar variables de Supabase y verificar despliegue continuo en rama main."

gh issue create -R $REPO -m "Sprint 0: Setup & Despliegue Temprano (30 Nov - 6 Dic)" -l "frontend" \
  --title "[UI] Crear Layout Base Mobile-First y barra de navegación inferior" \
  --body "Diseñar shell responsivo con navegación rápida entre Dashboard, Mascotas, Calendario y Perfil."

# --- SPRINT 1 (7 Dic - 11 Dic) ---
gh issue create -R $REPO -m "Sprint 1: Auth & Perfiles de Mascotas (7 Dic - 11 Dic)" -l "backend,frontend,mvp-critical" \
  --title "[Auth] Implementar Registro, Login y Recuperación de contraseña con Supabase Auth" \
  --body "Conectar vistas en (auth)/ con Supabase Auth, validar con Zod y sincronizar creación de registro en tabla User."

gh issue create -R $REPO -m "Sprint 1: Auth & Perfiles de Mascotas (7 Dic - 11 Dic)" -l "backend" \
  --title "[API] Crear endpoints y pet.service.ts para CRUD de Mascotas" \
  --body "Desarrollar GET/POST /api/pets y PUT/DELETE /api/pets/[id] con validación de sesión y propietario."

gh issue create -R $REPO -m "Sprint 1: Auth & Perfiles de Mascotas (7 Dic - 11 Dic)" -l "frontend,mvp-critical" \
  --title "[UI] Pantallas de Creación, Edición y Lista de Mascotas con subida de foto" \
  --body "Formulario mobile-first (nombre, especie, raza, edad, peso, foto) conectado a Supabase Storage y TanStack Query."

# --- SPRINT 2 (14 Dic - 18 Dic) ---
gh issue create -R $REPO -m "Sprint 2: Registro de Salud & Documentos (14 Dic - 18 Dic)" -l "backend" \
  --title "[API] Crear endpoints y health.service.ts para historial médico" \
  --body "Endpoints GET/POST /api/health-records para vacunas, desparasitación y visitas veterinarias. Generar recordatorio automático si hay next_due_date."

gh issue create -R $REPO -m "Sprint 2: Registro de Salud & Documentos (14 Dic - 18 Dic)" -l "frontend,mvp-critical" \
  --title "[UI] Formulario de registro de vacuna/evento médico + adjunto de documentos" \
  --body "Permitir cargar PDF o imagen opcional al registrar una vacuna o consulta veterinaria."

gh issue create -R $REPO -m "Sprint 2: Registro de Salud & Documentos (14 Dic - 18 Dic)" -l "frontend" \
  --title "[UI] Vista de línea de tiempo del historial clínico por mascota" \
  --body "Mostrar historial filtrado por tipo (vacunas, visitas, desparasitación) con descarga/vista previa de adjuntos."

# --- SPRINT 3 (21 Dic - 25 Dic) ---
gh issue create -R $REPO -m "Sprint 3: Nutrición, Alertas & Dashboard (21 Dic - 25 Dic)" -l "backend,frontend" \
  --title "[FullStack] Módulo de Seguimiento Nutricional (dietas y horarios)" \
  --body "Crear nutrition.service.ts, endpoints /api/nutrition y vista para registrar alimento, porción y horarios de comida."

gh issue create -R $REPO -m "Sprint 3: Nutrición, Alertas & Dashboard (21 Dic - 25 Dic)" -l "backend,devops,mvp-critical" \
  --title "[Backend] Configurar Vercel Cron + Resend para recordatorios automáticos por correo" \
  --body "Crear endpoint /api/reminders/cron ejecutado diariamente para enviar alertas de vacunas próximas y horarios."

gh issue create -R $REPO -m "Sprint 3: Nutrición, Alertas & Dashboard (21 Dic - 25 Dic)" -l "frontend,mvp-critical" \
  --title "[UI] Construir Dashboard principal y Calendario de eventos próximos" \
  --body "Vista consolidada con resumen de salud de la mascota activa, próximas vacunas y alertas activas."

# --- SPRINT 4 (28 Dic - 31 Dic) ---
gh issue create -R $REPO -m "Sprint 4: QA, Flujo Demo & Entrega Final (28 Dic - 31 Dic)" -l "frontend,backend,mvp-critical" \
  --title "[QA] Prueba E2E del recorrido crítico del Demo y manejo de errores" \
  --body "Validar flujo completo: Registro -> Crear mascota -> Añadir vacuna -> Ver recordatorio en Dashboard y correo."

gh issue create -R $REPO -m "Sprint 4: QA, Flujo Demo & Entrega Final (28 Dic - 31 Dic)" -l "backend,frontend" \
  --title "[Security & UX] Auditoría de validaciones Zod, estados de carga (Skeletons) y responsive" \
  --body "Revisar que ningún endpoint acepte datos sin validar y optimizar visualización en pantallas móviles."

echo "🎉 ¡Todos los Milestones e Issues han sido creados en GitHub!"
