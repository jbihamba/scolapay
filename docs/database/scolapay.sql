CREATE TABLE "schools" (
  "id" uuid PRIMARY KEY,
  "name" varchar(150) NOT NULL,
  "code" varchar(50) UNIQUE NOT NULL,
  "phone" varchar(30),
  "email" varchar(255),
  "address" text,
  "status" varchar(20) NOT NULL,
  "default_currency" char(3) NOT NULL DEFAULT 'CDF',
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "school_users" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "name" varchar(150) NOT NULL,
  "email" varchar(255) NOT NULL,
  "phone" varchar(30),
  "password_hash" text NOT NULL,
  "role" varchar(20) NOT NULL,
  "status" varchar(20) NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "platform_users" (
  "id" uuid PRIMARY KEY,
  "name" varchar(150) NOT NULL,
  "email" varchar(255) UNIQUE NOT NULL,
  "password_hash" text NOT NULL,
  "role" varchar(30) NOT NULL,
  "status" varchar(20) NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "academic_years" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "name" varchar(50) NOT NULL,
  "start_date" date NOT NULL,
  "end_date" date NOT NULL,
  "status" varchar(20) NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "classes" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "academic_year_id" uuid NOT NULL,
  "name" varchar(100) NOT NULL,
  "level" varchar(100),
  "status" varchar(20) NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "students" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "student_number" varchar(50) NOT NULL,
  "first_name" varchar(100) NOT NULL,
  "last_name" varchar(100) NOT NULL,
  "birth_date" date,
  "status" varchar(20) NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "families" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "name" varchar(150) NOT NULL,
  "sms_enabled" boolean NOT NULL DEFAULT true,
  "status" varchar(20) NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "guardians" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "first_name" varchar(100) NOT NULL,
  "last_name" varchar(100) NOT NULL,
  "phone" varchar(30) NOT NULL,
  "email" varchar(255),
  "status" varchar(20) NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "family_students" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "family_id" uuid NOT NULL,
  "student_id" uuid NOT NULL,
  "relationship" varchar(50),
  "created_at" timestamptz NOT NULL
);

CREATE TABLE "family_guardians" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "family_id" uuid NOT NULL,
  "guardian_id" uuid NOT NULL,
  "relationship" varchar(50),
  "is_primary_contact" boolean NOT NULL DEFAULT false,
  "can_pay" boolean NOT NULL DEFAULT false,
  "created_at" timestamptz NOT NULL
);

CREATE TABLE "enrollments" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "student_id" uuid NOT NULL,
  "class_id" uuid NOT NULL,
  "academic_year_id" uuid NOT NULL,
  "billing_family_id" uuid NOT NULL,
  "status" varchar(20) NOT NULL,
  "enrolled_at" timestamptz NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "fee_types" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "name" varchar(120) NOT NULL,
  "description" text,
  "total_amount_minor" bigint NOT NULL,
  "currency" char(3) NOT NULL,
  "is_active" boolean NOT NULL DEFAULT true,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "fee_classes" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "fee_type_id" uuid NOT NULL,
  "class_id" uuid NOT NULL,
  "created_at" timestamptz NOT NULL
);

CREATE TABLE "fee_installments" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "fee_type_id" uuid NOT NULL,
  "name" varchar(100) NOT NULL,
  "amount_minor" bigint NOT NULL,
  "due_date" date NOT NULL,
  "sequence" smallint NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "invoices" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "enrollment_id" uuid NOT NULL,
  "installment_id" uuid NOT NULL,
  "family_id" uuid NOT NULL,
  "invoice_number" varchar(60) NOT NULL,
  "amount_due_minor" bigint NOT NULL,
  "currency" char(3) NOT NULL,
  "status" varchar(20) NOT NULL,
  "issued_at" timestamptz,
  "due_date" date NOT NULL,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "payments" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "family_id" uuid NOT NULL,
  "payer_guardian_id" uuid,
  "reference" varchar(80) NOT NULL,
  "method" varchar(30) NOT NULL,
  "provider" varchar(50),
  "amount_minor" bigint NOT NULL,
  "currency" char(3) NOT NULL,
  "status" varchar(20) NOT NULL,
  "initiated_by_school_user_id" uuid,
  "provider_transaction_id" varchar(150),
  "confirmed_at" timestamptz,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "payment_allocations" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "payment_id" uuid NOT NULL,
  "family_id" uuid NOT NULL,
  "invoice_id" uuid NOT NULL,
  "amount_allocated_minor" bigint NOT NULL,
  "created_at" timestamptz NOT NULL
);

CREATE TABLE "payment_receipts" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "payment_id" uuid NOT NULL,
  "receipt_number" varchar(80) NOT NULL,
  "issued_at" timestamptz NOT NULL,
  "document_reference" text,
  "created_at" timestamptz NOT NULL
);

CREATE TABLE "payment_reversals" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "payment_id" uuid NOT NULL,
  "reference" varchar(80) NOT NULL,
  "method" varchar(30) NOT NULL,
  "amount_minor" bigint NOT NULL,
  "status" varchar(20) NOT NULL,
  "reason" text NOT NULL,
  "created_by_school_user_id" uuid,
  "created_by_platform_user_id" uuid,
  "confirmed_by_school_user_id" uuid,
  "confirmed_by_platform_user_id" uuid,
  "provider_reference" varchar(150),
  "created_at" timestamptz NOT NULL,
  "confirmed_at" timestamptz
);

CREATE TABLE "payment_reversal_allocations" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "payment_reversal_id" uuid NOT NULL,
  "payment_allocation_id" uuid NOT NULL,
  "payment_id" uuid NOT NULL,
  "amount_reversed_minor" bigint NOT NULL,
  "created_at" timestamptz NOT NULL
);

CREATE TABLE "payment_webhook_events" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "payment_id" uuid NOT NULL,
  "provider" varchar(50) NOT NULL,
  "provider_event_id" varchar(150) NOT NULL,
  "signature_valid" boolean NOT NULL,
  "payload" jsonb NOT NULL,
  "processing_status" varchar(20) NOT NULL,
  "received_at" timestamptz NOT NULL,
  "processed_at" timestamptz
);

CREATE TABLE "payment_status_checks" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "payment_id" uuid NOT NULL,
  "provider" varchar(50) NOT NULL,
  "response_status" varchar(50) NOT NULL,
  "response_payload" jsonb,
  "checked_at" timestamptz NOT NULL
);

CREATE TABLE "payment_links" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "family_id" uuid NOT NULL,
  "token_hash" varchar(255) UNIQUE NOT NULL,
  "expires_at" timestamptz NOT NULL,
  "revoked_at" timestamptz,
  "created_at" timestamptz NOT NULL
);

CREATE TABLE "payment_link_invoices" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "payment_link_id" uuid NOT NULL,
  "family_id" uuid NOT NULL,
  "invoice_id" uuid NOT NULL,
  "created_at" timestamptz NOT NULL
);

CREATE TABLE "sms_templates" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "name" varchar(100) NOT NULL,
  "content" text NOT NULL,
  "is_active" boolean NOT NULL DEFAULT true,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "reminder_rules" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "name" varchar(100) NOT NULL,
  "days_before_due" smallint,
  "days_after_due" smallint,
  "is_active" boolean NOT NULL DEFAULT true,
  "created_at" timestamptz NOT NULL,
  "updated_at" timestamptz NOT NULL
);

CREATE TABLE "reminders" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid NOT NULL,
  "invoice_id" uuid NOT NULL,
  "family_id" uuid NOT NULL,
  "guardian_id" uuid NOT NULL,
  "rule_id" uuid,
  "message" text NOT NULL,
  "status" varchar(20) NOT NULL,
  "provider_reference" varchar(150),
  "cost_minor" bigint,
  "sent_at" timestamptz,
  "delivered_at" timestamptz,
  "created_at" timestamptz NOT NULL
);

CREATE TABLE "audit_logs" (
  "id" uuid PRIMARY KEY,
  "school_id" uuid,
  "school_user_id" uuid,
  "platform_user_id" uuid,
  "action" varchar(100) NOT NULL,
  "target_type" varchar(100) NOT NULL,
  "target_id" uuid,
  "metadata" jsonb,
  "created_at" timestamptz NOT NULL
);

CREATE UNIQUE INDEX ON "school_users" ("school_id", "id");

CREATE UNIQUE INDEX ON "school_users" ("school_id", "email");

CREATE INDEX ON "school_users" ("school_id", "status");

CREATE UNIQUE INDEX ON "academic_years" ("school_id", "id");

CREATE UNIQUE INDEX ON "academic_years" ("school_id", "name");

CREATE INDEX ON "academic_years" ("school_id", "status");

CREATE UNIQUE INDEX ON "classes" ("school_id", "id", "academic_year_id");

CREATE UNIQUE INDEX ON "classes" ("school_id", "academic_year_id", "name");

CREATE UNIQUE INDEX ON "students" ("school_id", "id");

CREATE UNIQUE INDEX ON "students" ("school_id", "student_number");

CREATE INDEX ON "students" ("school_id", "last_name", "first_name");

CREATE UNIQUE INDEX ON "families" ("school_id", "id");

CREATE INDEX ON "families" ("school_id", "status");

CREATE UNIQUE INDEX ON "guardians" ("school_id", "id");

CREATE INDEX ON "guardians" ("school_id", "phone");

CREATE UNIQUE INDEX ON "family_students" ("school_id", "family_id", "student_id");

CREATE INDEX ON "family_students" ("school_id", "student_id");

CREATE UNIQUE INDEX ON "family_students" ("school_id", "id");

CREATE UNIQUE INDEX ON "family_guardians" ("school_id", "family_id", "guardian_id");

CREATE UNIQUE INDEX ON "family_guardians" ("school_id", "family_id", "id");

CREATE INDEX ON "family_guardians" ("school_id", "guardian_id");

CREATE UNIQUE INDEX ON "enrollments" ("school_id", "id");

CREATE INDEX ON "enrollments" ("school_id", "billing_family_id", "status");

CREATE INDEX ON "enrollments" ("school_id", "student_id", "academic_year_id");

CREATE INDEX ON "enrollments" ("school_id", "class_id", "status");

CREATE UNIQUE INDEX ON "fee_types" ("school_id", "id");

CREATE UNIQUE INDEX ON "fee_classes" ("school_id", "fee_type_id", "class_id");

CREATE INDEX ON "fee_classes" ("school_id", "class_id");

CREATE UNIQUE INDEX ON "fee_classes" ("school_id", "id");

CREATE UNIQUE INDEX ON "fee_installments" ("school_id", "id", "fee_type_id");

CREATE UNIQUE INDEX ON "fee_installments" ("school_id", "fee_type_id", "sequence");

CREATE INDEX ON "fee_installments" ("school_id", "fee_type_id", "due_date");

CREATE UNIQUE INDEX ON "invoices" ("school_id", "id", "family_id");

CREATE UNIQUE INDEX ON "invoices" ("school_id", "invoice_number");

CREATE UNIQUE INDEX ON "invoices" ("school_id", "enrollment_id", "installment_id");

CREATE INDEX ON "invoices" ("school_id", "family_id", "status", "due_date");

CREATE INDEX ON "invoices" ("school_id", "status", "due_date");

CREATE UNIQUE INDEX ON "payments" ("school_id", "id", "family_id");

CREATE UNIQUE INDEX ON "payments" ("school_id", "reference");

CREATE INDEX ON "payments" ("school_id", "family_id", "status", "created_at");

CREATE UNIQUE INDEX ON "payments" ("school_id", "provider", "provider_transaction_id");

CREATE UNIQUE INDEX ON "payment_allocations" ("school_id", "id", "payment_id");

CREATE UNIQUE INDEX ON "payment_allocations" ("school_id", "payment_id", "invoice_id");

CREATE INDEX ON "payment_allocations" ("school_id", "invoice_id");

CREATE UNIQUE INDEX ON "payment_receipts" ("school_id", "payment_id");

CREATE UNIQUE INDEX ON "payment_receipts" ("school_id", "receipt_number");

CREATE UNIQUE INDEX ON "payment_receipts" ("school_id", "id");

CREATE UNIQUE INDEX ON "payment_reversals" ("school_id", "id", "payment_id");

CREATE UNIQUE INDEX ON "payment_reversals" ("school_id", "reference");

CREATE INDEX ON "payment_reversals" ("school_id", "payment_id", "status");

CREATE UNIQUE INDEX ON "payment_reversal_allocations" ("school_id", "payment_reversal_id", "payment_allocation_id");

CREATE UNIQUE INDEX ON "payment_reversal_allocations" ("school_id", "id");

CREATE INDEX ON "payment_reversal_allocations" ("school_id", "payment_allocation_id");

CREATE INDEX ON "payment_reversal_allocations" ("school_id", "payment_id");

CREATE UNIQUE INDEX ON "payment_webhook_events" ("school_id", "provider", "provider_event_id");

CREATE INDEX ON "payment_webhook_events" ("school_id", "payment_id", "received_at");

CREATE INDEX ON "payment_webhook_events" ("school_id", "processing_status", "received_at");

CREATE UNIQUE INDEX ON "payment_webhook_events" ("school_id", "id");

CREATE UNIQUE INDEX ON "payment_status_checks" ("school_id", "id");

CREATE INDEX ON "payment_status_checks" ("school_id", "payment_id", "checked_at");

CREATE UNIQUE INDEX ON "payment_links" ("school_id", "id", "family_id");

CREATE INDEX ON "payment_links" ("school_id", "family_id", "expires_at");

CREATE UNIQUE INDEX ON "payment_link_invoices" ("school_id", "payment_link_id", "invoice_id");

CREATE UNIQUE INDEX ON "payment_link_invoices" ("school_id", "id");

CREATE UNIQUE INDEX ON "sms_templates" ("school_id", "name");

CREATE UNIQUE INDEX ON "sms_templates" ("school_id", "id");

CREATE UNIQUE INDEX ON "reminder_rules" ("school_id", "id");

CREATE UNIQUE INDEX ON "reminder_rules" ("school_id", "name");

CREATE UNIQUE INDEX ON "reminders" ("school_id", "id");

CREATE INDEX ON "reminders" ("school_id", "invoice_id", "created_at");

CREATE INDEX ON "reminders" ("school_id", "status", "created_at");

CREATE INDEX ON "audit_logs" ("school_id", "created_at");

CREATE INDEX ON "audit_logs" ("target_type", "target_id");

CREATE INDEX ON "audit_logs" ("platform_user_id", "created_at");

COMMENT ON COLUMN "schools"."status" IS 'pending, active, suspended';

COMMENT ON COLUMN "school_users"."role" IS 'admin, agent';

COMMENT ON COLUMN "school_users"."status" IS 'active, disabled';

COMMENT ON TABLE "family_guardians" IS 'Index unique partiel à créer dans PostgreSQL : UNIQUE(school_id, family_id) WHERE is_primary_contact = TRUE. Une famille active doit avoir exactement un contact principal.';

COMMENT ON COLUMN "fee_types"."currency" IS 'CDF ou USD';

COMMENT ON TABLE "invoices" IS 'family_id est immuable après émission. Sa cohérence avec enrollments.billing_family_id est vérifiée lors de l émission.';

COMMENT ON COLUMN "invoices"."family_id" IS 'Instantané de la famille responsable à émission';

COMMENT ON COLUMN "invoices"."status" IS 'draft, issued, partially_paid, paid, cancelled';

COMMENT ON TABLE "payments" IS 'payer_guardian_id doit être associé à family_id et avoir can_pay = true. Pour un paiement cash, initiated_by_school_user_id est obligatoire.';

COMMENT ON COLUMN "payments"."method" IS 'cash, mobile_money';

COMMENT ON COLUMN "payments"."status" IS 'pending, processing, confirmed, failed, expired';

COMMENT ON TABLE "payment_allocations" IS 'Une allocation relie un paiement à une facture de la même famille. Montant positif.';

COMMENT ON TABLE "payment_reversals" IS 'Un seul créateur et, à la confirmation, un seul confirmateur : XOR entre utilisateur école et utilisateur plateforme.';

COMMENT ON COLUMN "payment_reversals"."method" IS 'cash, mobile_money';

COMMENT ON COLUMN "payment_reversals"."status" IS 'pending, processing, confirmed, failed';

COMMENT ON TABLE "payment_reversal_allocations" IS 'payment_id permet de garantir que l allocation remboursée appartient au paiement d origine.';

COMMENT ON TABLE "payment_links" IS 'Le token en clair est envoyé au parent mais seul son hash est stocké.';

COMMENT ON TABLE "reminder_rules" IS 'Au moins un délai doit être renseigné et aucun délai ne peut être négatif.';

COMMENT ON TABLE "reminders" IS 'Le destinataire doit appartenir à la famille de la facture. La préférence SMS de la famille doit être activée.';

COMMENT ON COLUMN "reminders"."status" IS 'pending, sent, delivered, failed';

COMMENT ON TABLE "audit_logs" IS 'Auteur école XOR auteur plateforme. school_id nullable pour les actions globales. Conservation prévue : 10 ans.';

ALTER TABLE "school_users" ADD FOREIGN KEY ("school_id") REFERENCES "schools" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "academic_years" ADD FOREIGN KEY ("school_id") REFERENCES "schools" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "classes" ADD FOREIGN KEY ("school_id") REFERENCES "schools" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "students" ADD FOREIGN KEY ("school_id") REFERENCES "schools" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "families" ADD FOREIGN KEY ("school_id") REFERENCES "schools" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "guardians" ADD FOREIGN KEY ("school_id") REFERENCES "schools" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "classes" ADD FOREIGN KEY ("school_id", "academic_year_id") REFERENCES "academic_years" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "family_students" ADD FOREIGN KEY ("school_id", "family_id") REFERENCES "families" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "family_students" ADD FOREIGN KEY ("school_id", "student_id") REFERENCES "students" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "family_guardians" ADD FOREIGN KEY ("school_id", "family_id") REFERENCES "families" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "family_guardians" ADD FOREIGN KEY ("school_id", "guardian_id") REFERENCES "guardians" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "enrollments" ADD FOREIGN KEY ("school_id", "student_id") REFERENCES "students" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "enrollments" ADD FOREIGN KEY ("school_id", "class_id", "academic_year_id") REFERENCES "classes" ("school_id", "id", "academic_year_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "enrollments" ADD FOREIGN KEY ("school_id", "billing_family_id", "student_id") REFERENCES "family_students" ("school_id", "family_id", "student_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "fee_types" ADD FOREIGN KEY ("school_id") REFERENCES "schools" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "fee_classes" ADD FOREIGN KEY ("school_id", "fee_type_id") REFERENCES "fee_types" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "fee_classes" ADD FOREIGN KEY ("school_id", "class_id") REFERENCES "classes" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "fee_installments" ADD FOREIGN KEY ("school_id", "fee_type_id") REFERENCES "fee_types" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "invoices" ADD FOREIGN KEY ("school_id", "enrollment_id") REFERENCES "enrollments" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "invoices" ADD FOREIGN KEY ("school_id", "installment_id") REFERENCES "fee_installments" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "invoices" ADD FOREIGN KEY ("school_id", "family_id") REFERENCES "families" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("school_id", "family_id") REFERENCES "families" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("school_id", "family_id", "payer_guardian_id") REFERENCES "family_guardians" ("school_id", "family_id", "guardian_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payments" ADD FOREIGN KEY ("school_id", "initiated_by_school_user_id") REFERENCES "school_users" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_allocations" ADD FOREIGN KEY ("school_id", "payment_id", "family_id") REFERENCES "payments" ("school_id", "id", "family_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_allocations" ADD FOREIGN KEY ("school_id", "invoice_id", "family_id") REFERENCES "invoices" ("school_id", "id", "family_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_receipts" ADD FOREIGN KEY ("school_id", "payment_id") REFERENCES "payments" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_reversals" ADD FOREIGN KEY ("school_id", "payment_id") REFERENCES "payments" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_reversals" ADD FOREIGN KEY ("school_id", "created_by_school_user_id") REFERENCES "school_users" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_reversals" ADD FOREIGN KEY ("created_by_platform_user_id") REFERENCES "platform_users" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_reversals" ADD FOREIGN KEY ("school_id", "confirmed_by_school_user_id") REFERENCES "school_users" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_reversals" ADD FOREIGN KEY ("confirmed_by_platform_user_id") REFERENCES "platform_users" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_reversal_allocations" ADD FOREIGN KEY ("school_id", "payment_reversal_id", "payment_id") REFERENCES "payment_reversals" ("school_id", "id", "payment_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_reversal_allocations" ADD FOREIGN KEY ("school_id", "payment_allocation_id", "payment_id") REFERENCES "payment_allocations" ("school_id", "id", "payment_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_webhook_events" ADD FOREIGN KEY ("school_id", "payment_id") REFERENCES "payments" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_status_checks" ADD FOREIGN KEY ("school_id", "payment_id") REFERENCES "payments" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_links" ADD FOREIGN KEY ("school_id", "family_id") REFERENCES "families" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_link_invoices" ADD FOREIGN KEY ("school_id", "payment_link_id", "family_id") REFERENCES "payment_links" ("school_id", "id", "family_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "payment_link_invoices" ADD FOREIGN KEY ("school_id", "invoice_id", "family_id") REFERENCES "invoices" ("school_id", "id", "family_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "sms_templates" ADD FOREIGN KEY ("school_id") REFERENCES "schools" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reminder_rules" ADD FOREIGN KEY ("school_id") REFERENCES "schools" ("id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reminders" ADD FOREIGN KEY ("school_id", "invoice_id", "family_id") REFERENCES "invoices" ("school_id", "id", "family_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reminders" ADD FOREIGN KEY ("school_id", "family_id", "guardian_id") REFERENCES "family_guardians" ("school_id", "family_id", "guardian_id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "reminders" ADD FOREIGN KEY ("school_id", "rule_id") REFERENCES "reminder_rules" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "audit_logs" ADD FOREIGN KEY ("school_id", "school_user_id") REFERENCES "school_users" ("school_id", "id") DEFERRABLE INITIALLY IMMEDIATE;

ALTER TABLE "audit_logs" ADD FOREIGN KEY ("platform_user_id") REFERENCES "platform_users" ("id") DEFERRABLE INITIALLY IMMEDIATE;
