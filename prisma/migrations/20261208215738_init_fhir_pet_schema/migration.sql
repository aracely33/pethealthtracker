-- CreateEnum
CREATE TYPE "UserRole" AS ENUM ('OWNER', 'VET_CLINIC', 'SUPERADMIN');

-- CreateEnum
CREATE TYPE "AdministrativeGender" AS ENUM ('male', 'female', 'other', 'unknown');

-- CreateEnum
CREATE TYPE "ImmunizationStatus" AS ENUM ('completed', 'entered_in_error', 'not_done');

-- CreateEnum
CREATE TYPE "ObservationStatus" AS ENUM ('registered', 'preliminary', 'final', 'amended');

-- CreateEnum
CREATE TYPE "ReminderSourceType" AS ENUM ('IMMUNIZATION', 'OBSERVATION', 'NUTRITION', 'CUSTOM');

-- CreateEnum
CREATE TYPE "ReminderChannel" AS ENUM ('EMAIL', 'IN_APP');

-- CreateEnum
CREATE TYPE "ReminderStatus" AS ENUM ('PENDING', 'SENT', 'COMPLETED');

-- CreateTable
CREATE TABLE "users" (
    "id" UUID NOT NULL,
    "email" TEXT NOT NULL,
    "full_name" TEXT,
    "role" "UserRole" NOT NULL DEFAULT 'OWNER',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "users_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "patients" (
    "id" UUID NOT NULL,
    "owner_id" UUID NOT NULL,
    "active" BOOLEAN NOT NULL DEFAULT true,
    "name" TEXT NOT NULL,
    "gender" "AdministrativeGender" NOT NULL DEFAULT 'unknown',
    "birth_date" DATE,
    "species" TEXT NOT NULL,
    "breed" TEXT,
    "photo_url" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "patients_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "immunizations" (
    "id" UUID NOT NULL,
    "patient_id" UUID NOT NULL,
    "status" "ImmunizationStatus" NOT NULL DEFAULT 'completed',
    "vaccine_code" TEXT NOT NULL,
    "category" TEXT NOT NULL DEFAULT 'VACCINE',
    "occurrence_date_time" TIMESTAMP(3) NOT NULL,
    "next_due_date" DATE,
    "lot_number" TEXT,
    "note" TEXT,
    "document_url" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "immunizations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "observations" (
    "id" UUID NOT NULL,
    "patient_id" UUID NOT NULL,
    "status" "ObservationStatus" NOT NULL DEFAULT 'final',
    "code" TEXT NOT NULL,
    "display" TEXT NOT NULL,
    "effective_date_time" TIMESTAMP(3) NOT NULL,
    "value_quantity" DOUBLE PRECISION,
    "value_unit" TEXT,
    "note" TEXT,
    "document_url" TEXT,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "observations_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "nutrition_plans" (
    "id" UUID NOT NULL,
    "patient_id" UUID NOT NULL,
    "food_name" TEXT NOT NULL,
    "portion_size" TEXT NOT NULL,
    "feeding_times" TEXT NOT NULL,
    "is_active" BOOLEAN NOT NULL DEFAULT true,
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "nutrition_plans_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "reminders" (
    "id" UUID NOT NULL,
    "patient_id" UUID NOT NULL,
    "source_type" "ReminderSourceType" NOT NULL,
    "reference_id" UUID,
    "title" TEXT NOT NULL,
    "scheduled_at" TIMESTAMP(3) NOT NULL,
    "channel" "ReminderChannel" NOT NULL DEFAULT 'EMAIL',
    "status" "ReminderStatus" NOT NULL DEFAULT 'PENDING',
    "created_at" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "reminders_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "users_email_key" ON "users"("email");

-- CreateIndex
CREATE INDEX "patients_owner_id_idx" ON "patients"("owner_id");

-- CreateIndex
CREATE INDEX "immunizations_patient_id_occurrence_date_time_idx" ON "immunizations"("patient_id", "occurrence_date_time");

-- CreateIndex
CREATE INDEX "observations_patient_id_effective_date_time_idx" ON "observations"("patient_id", "effective_date_time");

-- CreateIndex
CREATE INDEX "nutrition_plans_patient_id_idx" ON "nutrition_plans"("patient_id");

-- CreateIndex
CREATE INDEX "reminders_patient_id_scheduled_at_idx" ON "reminders"("patient_id", "scheduled_at");

-- AddForeignKey
ALTER TABLE "patients" ADD CONSTRAINT "patients_owner_id_fkey" FOREIGN KEY ("owner_id") REFERENCES "users"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "immunizations" ADD CONSTRAINT "immunizations_patient_id_fkey" FOREIGN KEY ("patient_id") REFERENCES "patients"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "observations" ADD CONSTRAINT "observations_patient_id_fkey" FOREIGN KEY ("patient_id") REFERENCES "patients"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "nutrition_plans" ADD CONSTRAINT "nutrition_plans_patient_id_fkey" FOREIGN KEY ("patient_id") REFERENCES "patients"("id") ON DELETE CASCADE ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reminders" ADD CONSTRAINT "reminders_patient_id_fkey" FOREIGN KEY ("patient_id") REFERENCES "patients"("id") ON DELETE CASCADE ON UPDATE CASCADE;
