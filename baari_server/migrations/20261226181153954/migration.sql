BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "queue_room" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "name" text NOT NULL,
    "staffKey" text NOT NULL,
    "nextNumber" bigint NOT NULL,
    "nowServing" bigint NOT NULL,
    "avgServiceSeconds" double precision NOT NULL,
    "isOpen" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "lastCalledAt" timestamp without time zone
);

-- Indexes
CREATE UNIQUE INDEX "queue_room_code_idx" ON "queue_room" USING btree ("code");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "ticket" (
    "id" bigserial PRIMARY KEY,
    "roomId" bigint NOT NULL,
    "number" bigint NOT NULL,
    "name" text NOT NULL,
    "status" text NOT NULL,
    "secret" text NOT NULL,
    "joinedAt" timestamp without time zone NOT NULL,
    "calledAt" timestamp without time zone
);

-- Indexes
CREATE INDEX "ticket_room_idx" ON "ticket" USING btree ("roomId", "status");


--
-- MIGRATION VERSION FOR baari
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('baari', '20261226181153954', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261226181153954', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
