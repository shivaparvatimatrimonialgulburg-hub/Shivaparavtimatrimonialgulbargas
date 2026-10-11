SET local check_function_bodies = off;

CREATE TABLE "public"."blocked_profiles" (
  "id"              uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"         uuid                     NOT NULL,
  "blocked_user_id" uuid                     NOT NULL,
  "created_at"      timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "blocked_profiles_check" CHECK ((user_id <> blocked_user_id)),
  CONSTRAINT "blocked_profiles_pkey" PRIMARY KEY (id),
  CONSTRAINT "blocked_profiles_user_id_blocked_user_id_key" UNIQUE (user_id, blocked_user_id)
);

ALTER TABLE "public"."blocked_profiles"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."castes" (
  "id"         uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "name"       text                     NOT NULL,
  "created_at" timestamp with time zone DEFAULT now(),
  CONSTRAINT "castes_name_key" UNIQUE (name),
  CONSTRAINT "castes_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."castes"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."conversations" (
  "id"                uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user1_id"          uuid                     NOT NULL,
  "user2_id"          uuid                     NOT NULL,
  "created_at"        timestamp with time zone DEFAULT now(),
  "deleted_for_user1" boolean                  DEFAULT false,
  "deleted_for_user2" boolean                  DEFAULT false,
  CONSTRAINT "conversations_pkey" PRIMARY KEY (id),
  CONSTRAINT "different_users" CHECK ((user1_id <> user2_id))
);

ALTER TABLE "public"."conversations"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."education_details" (
  "id"                    uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"               uuid                     NOT NULL,
  "highest_qualification" character varying(100),
  "specialization"        character varying(100),
  "college_name"          character varying(150),
  "university_name"       character varying(150),
  "profession"            character varying(100),
  "company_name"          character varying(150),
  "job_title"             character varying(100),
  "employment_type"       character varying(50),
  "work_location"         character varying(100),
  "annual_income"         character varying(50),
  "created_at"            timestamp with time zone DEFAULT now(),
  "updated_at"            timestamp with time zone DEFAULT now(),
  "job_experience"        character varying(100),
  "certificate"           text,
  "years_of_experience"   integer,
  CONSTRAINT "education_details_pkey" PRIMARY KEY (id),
  CONSTRAINT "education_details_user_id_key" UNIQUE (user_id)
);

ALTER TABLE "public"."education_details"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."family_details" (
  "id"                uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"           uuid                     NOT NULL,
  "father_name"       character varying(100),
  "father_occupation" character varying(100),
  "mother_name"       character varying(100),
  "mother_occupation" character varying(100),
  "brothers"          integer,
  "sisters"           integer,
  "family_type"       character varying(50),
  "family_status"     character varying(50),
  "family_values"     character varying(50),
  "created_at"        timestamp with time zone DEFAULT now(),
  "updated_at"        timestamp with time zone DEFAULT now(),
  "about_family"      text,
  CONSTRAINT "family_details_pkey" PRIMARY KEY (id),
  CONSTRAINT "family_details_user_id_key" UNIQUE (user_id)
);

ALTER TABLE "public"."family_details"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."hidden_profiles" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"        uuid                     NOT NULL,
  "hidden_user_id" uuid                     NOT NULL,
  "created_at"     timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "hidden_profiles_pkey" PRIMARY KEY (id),
  CONSTRAINT "hidden_profiles_user_id_hidden_user_id_key" UNIQUE (user_id, hidden_user_id)
);

ALTER TABLE "public"."hidden_profiles"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."interests" (
  "id"          uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "sender_id"   uuid                     NOT NULL,
  "receiver_id" uuid                     NOT NULL,
  "status"      character varying(20)    NOT NULL DEFAULT 'pending'::character varying,
  "created_at"  timestamp with time zone DEFAULT now(),
  "updated_at"  timestamp with time zone DEFAULT now(),
  "is_read"     boolean                  NOT NULL DEFAULT false,
  CONSTRAINT "different_users" CHECK ((sender_id <> receiver_id)),
  CONSTRAINT "interests_pkey" PRIMARY KEY (id),
  CONSTRAINT "unique_interest" UNIQUE (sender_id, receiver_id)
);

ALTER TABLE "public"."interests"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."lifestyle_preferences" (
  "id"                 uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"            uuid                     NOT NULL,
  "diet"               character varying(50),
  "smoking"            character varying(30),
  "drinking"           character varying(30),
  "hobbies"            text,
  "interests"          text,
  "partner_age_from"   integer,
  "partner_age_to"     integer,
  "partner_education"  character varying(100),
  "partner_profession" character varying(100),
  "partner_religion"   character varying(50),
  "partner_location"   character varying(150),
  "created_at"         timestamp with time zone DEFAULT now(),
  "updated_at"         timestamp with time zone DEFAULT now(),
  CONSTRAINT "lifestyle_preferences_pkey" PRIMARY KEY (id),
  CONSTRAINT "lifestyle_preferences_user_id_key" UNIQUE (user_id)
);

ALTER TABLE "public"."lifestyle_preferences"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."marriage_finalization_requests" (
  "id"           uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user1_id"     uuid                     NOT NULL,
  "user2_id"     uuid                     NOT NULL,
  "requested_by" uuid                     NOT NULL,
  "status"       text                     NOT NULL DEFAULT 'Pending'::text,
  "admin_note"   text,
  "requested_at" timestamp with time zone DEFAULT now(),
  "reviewed_at"  timestamp with time zone,
  "reviewed_by"  uuid,
  "created_at"   timestamp with time zone DEFAULT now(),
  CONSTRAINT "marriage_finalization_requests_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."marriage_finalization_requests"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."matrimonial_profiles" (
  "id"              uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"         uuid                     NOT NULL,
  "profile_for"     character varying(30),
  "gender"          character varying(20),
  "birth_date"      date,
  "birth_time"      time without time zone,
  "birth_place"     character varying(100),
  "marital_status"  character varying(30),
  "address"         text,
  "religion"        character varying(50),
  "caste"           character varying(50),
  "sub_caste"       character varying(50),
  "mother_tongue"   character varying(50),
  "state"           character varying(100),
  "native_place"    character varying(100),
  "education"       character varying(100),
  "profession"      character varying(100),
  "annual_income"   character varying(50),
  "employment_type" character varying(50),
  "job_details"     text,
  "created_at"      timestamp with time zone DEFAULT now(),
  "updated_at"      timestamp with time zone DEFAULT now(),
  CONSTRAINT "matrimonial_profiles_pkey" PRIMARY KEY (id),
  CONSTRAINT "matrimonial_profiles_user_id_key" UNIQUE (user_id)
);

ALTER TABLE "public"."matrimonial_profiles"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."memberships" (
  "id"         uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"    uuid,
  "plan_name"  text                     NOT NULL,
  "duration"   text                     NOT NULL,
  "amount"     integer                  NOT NULL,
  "payment_id" uuid,
  "start_date" timestamp with time zone DEFAULT now(),
  "end_date"   timestamp with time zone,
  "status"     text                     DEFAULT 'ACTIVE'::text,
  "created_at" timestamp with time zone DEFAULT now(),
  CONSTRAINT "memberships_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."memberships"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."messages" (
  "id"                   uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "conversation_id"      uuid                     NOT NULL,
  "sender_id"            uuid                     NOT NULL,
  "receiver_id"          uuid                     NOT NULL,
  "message"              text,
  "is_read"              boolean                  DEFAULT false,
  "created_at"           timestamp with time zone DEFAULT now(),
  "image_url"            text,
  "deleted_for_sender"   boolean                  DEFAULT false,
  "deleted_for_receiver" boolean                  DEFAULT false,
  "deleted_for_everyone" boolean                  DEFAULT false,
  CONSTRAINT "messages_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."messages"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."notifications" (
  "id"              uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"         uuid                     NOT NULL,
  "type"            text                     NOT NULL,
  "title"           text                     NOT NULL,
  "message"         text                     NOT NULL,
  "related_user_id" uuid,
  "is_read"         boolean                  DEFAULT false,
  "created_at"      timestamp with time zone DEFAULT now(),
  CONSTRAINT "notifications_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."notifications"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."payments" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"        uuid                     NOT NULL,
  "plan_name"      character varying(50)    NOT NULL,
  "amount"         numeric(10,2)            NOT NULL,
  "currency"       character varying(10)    NOT NULL DEFAULT 'INR'::character varying,
  "payment_status" character varying(20)    NOT NULL DEFAULT 'pending'::character varying,
  "transaction_id" character varying(150),
  "payment_method" character varying(50),
  "started_at"     timestamp with time zone DEFAULT now(),
  "paid_at"        timestamp with time zone,
  "expires_at"     timestamp with time zone,
  "created_at"     timestamp with time zone DEFAULT now(),
  "updated_at"     timestamp with time zone DEFAULT now(),
  "order_id"       character varying(150),
  CONSTRAINT "payments_order_id_key" UNIQUE (order_id),
  CONSTRAINT "payments_pkey" PRIMARY KEY (id),
  CONSTRAINT "payments_transaction_id_key" UNIQUE (transaction_id)
);

ALTER TABLE "public"."payments"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."profile_documents" (
  "id"                  uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"             uuid                     NOT NULL,
  "aadhar_card"         text,
  "photo_1"             text,
  "photo_2"             text,
  "photo_3"             text,
  "created_at"          timestamp with time zone DEFAULT now(),
  "updated_at"          timestamp with time zone DEFAULT now(),
  "verification_status" text                     DEFAULT 'Pending'::text,
  "verification_note"   text,
  "verified_at"         timestamp with time zone,
  "passport"            text,
  "pan_card"            text,
  "driving_license"     text,
  "voter_id"            text,
  CONSTRAINT "profile_documents_pkey" PRIMARY KEY (id),
  CONSTRAINT "profile_documents_user_id_key" UNIQUE (user_id)
);

ALTER TABLE "public"."profile_documents"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."profile_reports" (
  "id"               uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "reporter_id"      uuid                     NOT NULL,
  "reported_user_id" uuid                     NOT NULL,
  "reason"           character varying(100)   NOT NULL,
  "explanation"      text,
  "status"           character varying(30)    NOT NULL DEFAULT 'Pending'::character varying,
  "admin_note"       text,
  "created_at"       timestamp with time zone NOT NULL DEFAULT now(),
  "updated_at"       timestamp with time zone NOT NULL DEFAULT now(),
  CONSTRAINT "profile_reports_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."profile_reports"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."profile_views" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "viewer_id"      uuid                     NOT NULL,
  "viewed_user_id" uuid                     NOT NULL,
  "viewed_at"      timestamp with time zone DEFAULT now(),
  "created_at"     timestamp with time zone DEFAULT now(),
  CONSTRAINT "profile_views_pkey" PRIMARY KEY (id),
  CONSTRAINT "unique_profile_view" UNIQUE (viewer_id, viewed_user_id)
);

ALTER TABLE "public"."profile_views"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."profiles" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"        uuid                     NOT NULL,
  "profile_for"    character varying(30)    NOT NULL DEFAULT 'Self'::character varying,
  "gender"         character varying(20),
  "date_of_birth"  date,
  "religion"       character varying(50),
  "caste"          character varying(100),
  "mother_tongue"  character varying(50),
  "marital_status" character varying(30)    DEFAULT 'Never Married'::character varying,
  "height"         character varying(20),
  "city"           character varying(100),
  "state"          character varying(100),
  "country"        character varying(100)   DEFAULT 'India'::character varying,
  "education"      character varying(150),
  "profession"     character varying(150),
  "company"        character varying(150),
  "income"         character varying(100),
  "about"          text,
  "profile_photo"  text,
  "created_at"     timestamp with time zone DEFAULT now(),
  "updated_at"     timestamp with time zone DEFAULT now(),
  CONSTRAINT "profiles_pkey" PRIMARY KEY (id),
  CONSTRAINT "profiles_user_id_key" UNIQUE (user_id)
);

ALTER TABLE "public"."profiles"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."shortlists" (
  "id"              uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"         uuid                     NOT NULL,
  "profile_user_id" uuid                     NOT NULL,
  "created_at"      timestamp with time zone DEFAULT now(),
  CONSTRAINT "different_shortlist_users" CHECK ((user_id <> profile_user_id)),
  CONSTRAINT "shortlists_pkey" PRIMARY KEY (id),
  CONSTRAINT "unique_shortlist" UNIQUE (user_id, profile_user_id)
);

ALTER TABLE "public"."shortlists"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."sub_castes" (
  "id"         uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "caste_id"   uuid                     NOT NULL,
  "name"       text                     NOT NULL,
  "created_at" timestamp with time zone DEFAULT now(),
  CONSTRAINT "sub_castes_caste_id_name_key" UNIQUE (caste_id, name),
  CONSTRAINT "sub_castes_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."sub_castes"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."successful_matches" (
  "id"           uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user1_id"     uuid                     NOT NULL,
  "user2_id"     uuid                     NOT NULL,
  "status"       text                     DEFAULT 'Marriage Finalized'::text,
  "finalized_at" timestamp with time zone DEFAULT now(),
  "created_at"   timestamp with time zone DEFAULT now(),
  CONSTRAINT "successful_matches_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."successful_matches"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."testimonials" (
  "id"          uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "user_id"     uuid,
  "name"        text                     NOT NULL,
  "location"    text,
  "message"     text                     NOT NULL,
  "rating"      integer                  DEFAULT 5,
  "is_approved" boolean                  DEFAULT false,
  "created_at"  timestamp with time zone DEFAULT now(),
  CONSTRAINT "testimonials_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."testimonials"
  ENABLE ROW LEVEL SECURITY;

CREATE TABLE "public"."users" (
  "id"             uuid                     NOT NULL DEFAULT gen_random_uuid(),
  "full_name"      character varying(100)   NOT NULL,
  "email"          character varying(150)   NOT NULL,
  "mobile"         character varying(15),
  "password"       text                     NOT NULL,
  "role"           character varying(20)    NOT NULL DEFAULT 'user'::character varying,
  "is_active"      boolean                  NOT NULL DEFAULT true,
  "created_at"     timestamp with time zone DEFAULT now(),
  "updated_at"     timestamp with time zone DEFAULT now(),
  "profile_photo"  text,
  "profile_status" character varying(20)    NOT NULL DEFAULT 'Pending'::character varying,
  CONSTRAINT "users_email_key" UNIQUE (email),
  CONSTRAINT "users_mobile_key" UNIQUE (mobile),
  CONSTRAINT "users_pkey" PRIMARY KEY (id)
);

ALTER TABLE "public"."users"
  ENABLE ROW LEVEL SECURITY;

CREATE OR REPLACE FUNCTION public.rls_auto_enable()
  RETURNS event_trigger
  LANGUAGE plpgsql
  SECURITY DEFINER
  SET search_path TO 'pg_catalog'
  AS $function$
DECLARE
  cmd record;
BEGIN
  FOR cmd IN
    SELECT *
    FROM pg_event_trigger_ddl_commands()
    WHERE command_tag IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
      AND object_type IN ('table','partitioned table')
  LOOP
     IF cmd.schema_name IS NOT NULL AND cmd.schema_name IN ('public') AND cmd.schema_name NOT IN ('pg_catalog','information_schema') AND cmd.schema_name NOT LIKE 'pg_toast%' AND cmd.schema_name NOT LIKE 'pg_temp%' THEN
      BEGIN
        EXECUTE format('alter table if exists %s enable row level security', cmd.object_identity);
        RAISE LOG 'rls_auto_enable: enabled RLS on %', cmd.object_identity;
      EXCEPTION
        WHEN OTHERS THEN
          RAISE LOG 'rls_auto_enable: failed to enable RLS on %', cmd.object_identity;
      END;
     ELSE
        RAISE LOG 'rls_auto_enable: skip % (either system schema or not in enforced list: %.)', cmd.object_identity, cmd.schema_name;
     END IF;
  END LOOP;
END;
$function$;

ALTER TABLE "public"."messages"
  ADD CONSTRAINT "messages_conversation_id_fkey" FOREIGN KEY (conversation_id) REFERENCES public.conversations(id) ON DELETE CASCADE;

ALTER TABLE "public"."memberships"
  ADD CONSTRAINT "memberships_payment_id_fkey" FOREIGN KEY (payment_id) REFERENCES public.payments(id) ON DELETE SET NULL;

ALTER TABLE "public"."sub_castes"
  ADD CONSTRAINT "sub_castes_caste_id_fkey" FOREIGN KEY (caste_id) REFERENCES public.castes(id) ON DELETE CASCADE;

ALTER TABLE "public"."blocked_profiles"
  ADD CONSTRAINT "blocked_profiles_blocked_user_id_fkey" FOREIGN KEY (blocked_user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."blocked_profiles"
  ADD CONSTRAINT "blocked_profiles_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."conversations"
  ADD CONSTRAINT "conversations_user1_id_fkey" FOREIGN KEY (user1_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."conversations"
  ADD CONSTRAINT "conversations_user2_id_fkey" FOREIGN KEY (user2_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."education_details"
  ADD CONSTRAINT "education_details_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."family_details"
  ADD CONSTRAINT "family_details_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."hidden_profiles"
  ADD CONSTRAINT "hidden_profiles_hidden_user_id_fkey" FOREIGN KEY (hidden_user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."hidden_profiles"
  ADD CONSTRAINT "hidden_profiles_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."interests"
  ADD CONSTRAINT "interests_receiver_id_fkey" FOREIGN KEY (receiver_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."interests"
  ADD CONSTRAINT "interests_sender_id_fkey" FOREIGN KEY (sender_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."lifestyle_preferences"
  ADD CONSTRAINT "lifestyle_preferences_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."marriage_finalization_requests"
  ADD CONSTRAINT "marriage_finalization_requests_requested_by_fkey" FOREIGN KEY (requested_by) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."marriage_finalization_requests"
  ADD CONSTRAINT "marriage_finalization_requests_reviewed_by_fkey" FOREIGN KEY (reviewed_by) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE "public"."marriage_finalization_requests"
  ADD CONSTRAINT "marriage_finalization_requests_user1_id_fkey" FOREIGN KEY (user1_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."marriage_finalization_requests"
  ADD CONSTRAINT "marriage_finalization_requests_user2_id_fkey" FOREIGN KEY (user2_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."matrimonial_profiles"
  ADD CONSTRAINT "matrimonial_profiles_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."memberships"
  ADD CONSTRAINT "memberships_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."messages"
  ADD CONSTRAINT "messages_receiver_id_fkey" FOREIGN KEY (receiver_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."messages"
  ADD CONSTRAINT "messages_sender_id_fkey" FOREIGN KEY (sender_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."notifications"
  ADD CONSTRAINT "notifications_related_user_id_fkey" FOREIGN KEY (related_user_id) REFERENCES public.users(id) ON DELETE SET NULL;

ALTER TABLE "public"."notifications"
  ADD CONSTRAINT "notifications_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."payments"
  ADD CONSTRAINT "payments_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."profile_documents"
  ADD CONSTRAINT "profile_documents_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."profile_reports"
  ADD CONSTRAINT "profile_reports_reported_user_id_fkey" FOREIGN KEY (reported_user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."profile_reports"
  ADD CONSTRAINT "profile_reports_reporter_id_fkey" FOREIGN KEY (reporter_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."profile_views"
  ADD CONSTRAINT "profile_views_viewed_user_id_fkey" FOREIGN KEY (viewed_user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."profile_views"
  ADD CONSTRAINT "profile_views_viewer_id_fkey" FOREIGN KEY (viewer_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."profiles"
  ADD CONSTRAINT "profiles_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."shortlists"
  ADD CONSTRAINT "shortlists_profile_user_id_fkey" FOREIGN KEY (profile_user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."shortlists"
  ADD CONSTRAINT "shortlists_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."successful_matches"
  ADD CONSTRAINT "successful_matches_user1_id_fkey" FOREIGN KEY (user1_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."successful_matches"
  ADD CONSTRAINT "successful_matches_user2_id_fkey" FOREIGN KEY (user2_id) REFERENCES public.users(id) ON DELETE CASCADE;

ALTER TABLE "public"."testimonials"
  ADD CONSTRAINT "testimonials_user_id_fkey" FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE SET NULL;

CREATE INDEX idx_messages_conversation_created_at ON public.messages USING btree (conversation_id, created_at);

CREATE INDEX idx_messages_receiver_id ON public.messages USING btree (receiver_id);

CREATE INDEX idx_messages_sender_id ON public.messages USING btree (sender_id);

CREATE INDEX idx_profile_views_viewed_at ON public.profile_views USING btree (viewed_at);

CREATE INDEX idx_profile_views_viewed_user ON public.profile_views USING btree (viewed_user_id);

CREATE INDEX idx_profile_views_viewer ON public.profile_views USING btree (viewer_id);

CREATE POLICY "Users can read their own chat messages" ON "public"."messages"
  FOR SELECT
  TO PUBLIC
  USING (((((current_setting('request.jwt.claims'::text, true))::json ->> 'id'::text) IS
    NOT NULL) AND
    (((sender_id)::text = ((current_setting('request.jwt.claims'::text, true))::json ->> 'id'::text)) OR ((receiver_id)::text = ((current_setting('request.jwt.claims'::text,
    true))::json ->> 'id'::text)))));

CREATE EVENT TRIGGER "ensure_rls"
  ON ddl_command_end
  WHEN TAG IN ('CREATE TABLE', 'CREATE TABLE AS', 'SELECT INTO')
  EXECUTE FUNCTION "public"."rls_auto_enable"();

ALTER PUBLICATION "supabase_realtime" ADD TABLE "public"."messages";

GRANT EXECUTE ON FUNCTION "public"."rls_auto_enable"() TO PUBLIC, "anon", "authenticated";

REVOKE ALL ON FUNCTION "public"."rls_auto_enable"() FROM "postgres";

GRANT EXECUTE ON FUNCTION "public"."rls_auto_enable"() TO "postgres";

GRANT EXECUTE ON FUNCTION "public"."rls_auto_enable"() TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."blocked_profiles" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."blocked_profiles" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."blocked_profiles" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."blocked_profiles" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."castes" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."castes" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."castes" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."castes" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."conversations" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."conversations" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."conversations" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."conversations" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."education_details" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."education_details" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."education_details" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."education_details" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."family_details" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."family_details" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."family_details" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."family_details" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."hidden_profiles" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."hidden_profiles" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."hidden_profiles" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."hidden_profiles" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."interests" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."interests" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."interests" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."interests" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."lifestyle_preferences" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."lifestyle_preferences" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."lifestyle_preferences" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."lifestyle_preferences" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."marriage_finalization_requests" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."marriage_finalization_requests" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."marriage_finalization_requests" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."marriage_finalization_requests" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."matrimonial_profiles" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."matrimonial_profiles" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."matrimonial_profiles" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."matrimonial_profiles" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."memberships" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."memberships" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."memberships" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."memberships" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."messages" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."messages" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."messages" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."messages" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."notifications" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."notifications" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."notifications" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."notifications" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."payments" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."payments" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."payments" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."payments" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profile_documents" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."profile_documents" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profile_documents" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profile_documents" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profile_reports" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."profile_reports" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profile_reports" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profile_reports" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profile_views" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."profile_views" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profile_views" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profile_views" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profiles" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."profiles" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profiles" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."profiles" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."shortlists" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."shortlists" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."shortlists" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."shortlists" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."sub_castes" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."sub_castes" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."sub_castes" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."sub_castes" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."successful_matches" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."successful_matches" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."successful_matches" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."successful_matches" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."testimonials" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."testimonials" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."testimonials" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."testimonials" TO "service_role";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."users" TO "anon", "authenticated";

REVOKE ALL ON TABLE "public"."users" FROM "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."users" TO "postgres";

GRANT DELETE, INSERT, MAINTAIN, REFERENCES, SELECT, TRIGGER, TRUNCATE, UPDATE ON TABLE "public"."users" TO "service_role";

