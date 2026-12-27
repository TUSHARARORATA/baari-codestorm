# Baari: your turn, live

**Try it in the browser:** https://tushararorata.github.io/baari-codestorm/  
**Demo video:** https://youtu.be/XHr_qMwhR9I  
_(Baari ran on Serverpod Cloud at baari-queue.serverpod.space until 27 Dec 2026; that project now hosts my follow-up CodeStorm entry, Samjho.)_

Baari (Hindi for "your turn") is a free virtual queue for the counters where India still stands in line: a doctor's OPD, a college fee office, a ration shop, a phone repair desk.

- **Customers** scan a QR code or type a 6-letter code, enter their name, and get a number. Their phone shows their place in line and an estimated wait, and flips to **"It's your turn!"** the moment they are called. No app install, no sign-up.
- **Staff** get a one-tap console: *Call next*, skip no-shows, pause new joiners, share the join link.
- **A TV board** shows *Now serving* and the next five people, with a QR code to join.

Every screen updates in real time over a **Serverpod streaming endpoint**. Nobody refreshes anything.

## How it works

```
Customer phone ─┐                         ┌─ Staff console
                │  watch(code) stream      │  callNext / skip / setOpen
TV board ───────┼──────────────────► QueueEndpoint ◄──────────────
                │                          │
                │   session.messages.postMessage('baari_room_CODE', snapshot)
                └──────── every watcher gets the new QueueSnapshot ┘
                                           │
                                     PostgreSQL (queue_room, ticket)
```

| Serverpod feature | Where it is used |
|---|---|
| Streaming endpoint (`Stream<QueueSnapshot>`) | `watch()` pushes the queue to every open screen |
| Server events (`session.messages`) | one channel per queue, so each screen gets only its own queue |
| Typed models + generated client | `QueueRoom`, `Ticket`, `QueueSnapshot`, `WaitingEntry`, `BaariException` |
| ORM + migrations | tables `queue_room`, `ticket`; column-scoped updates; an atomic `UPDATE … RETURNING` hands out numbers so two people joining at once never share one |
| Serializable exceptions | friendly errors ("This counter is paused") reach the app typed |
| Flutter web served by the Serverpod web server | one deploy on Serverpod Cloud hosts the API, database and the app |
| `serverpod_test` | integration tests run the real endpoint and stream on an embedded PostgreSQL |

**Wait estimates** learn from the counter: the time between calls feeds a rolling average (gaps under 10 s or over 30 min are ignored), and the time already spent on the person at the counter is subtracted.

**Privacy:** public screens show first name and last initial only ("Priya S."). Staff keys and ticket secrets never leave the server in a snapshot.

## Run it locally

Needs Flutter 3.44.4+ and the Serverpod CLI 4.2 (`curl -fsSL https://serverpod.dev/install.sh | sh`). No Docker: Serverpod runs an embedded PostgreSQL.

```bash
cd baari_server
serverpod run flutter_build   # builds the Flutter web app into web/app
serverpod start               # API :8080, web app :8082
```

Open http://localhost:8082, start a queue, then open the join link in a second tab or phone.

Deploy: `serverpod cloud launch` from `baari_server` (config in `scloud.yaml`).

## Tests

```bash
cd baari_server && dart test
```

11 tests: wait-estimate maths, name masking, code normalising, and full endpoint flows (create, join, live stream updates, call next, leave, wrong staff key, paused queue, wrong ticket secret, unknown code).

## Project layout

- `baari_server/lib/src/queue/`: endpoint, pure queue logic, models
- `baari_flutter/lib/screens/`: home, customer, staff console, TV board
- `baari_client/`: generated client (do not edit)

Built for CodeStorm (IGDTUW) with Flutter and Serverpod.
