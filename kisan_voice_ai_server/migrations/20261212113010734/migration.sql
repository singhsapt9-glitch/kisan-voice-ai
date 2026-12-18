BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "farmer_query" (
    "id" bigserial PRIMARY KEY,
    "deviceId" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "language" text NOT NULL,
    "latitude" double precision,
    "longitude" double precision,
    "nitrogen" double precision NOT NULL,
    "phosphorus" double precision NOT NULL,
    "potassium" double precision NOT NULL,
    "temperature" double precision NOT NULL,
    "rainfall" double precision NOT NULL,
    "transcript" text,
    "topCrop" text NOT NULL,
    "recommendations" json NOT NULL
);

-- Indexes
CREATE INDEX "farmer_query_device_idx" ON "farmer_query" USING btree ("deviceId", "createdAt");


--
-- MIGRATION VERSION FOR kisan_voice_ai
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('kisan_voice_ai', '20261212113010734', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261212113010734', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261125164232178', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261125164232178', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20261016112140362', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112140362', "timestamp" = now();


COMMIT;
