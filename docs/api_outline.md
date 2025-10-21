# API Outline (REST sample)

## Public
- `GET /calls?status=published&domain=&issuer=&q=`
- `GET /calls/{id}` — includes schema and attachments info

## NGO
- `POST /applications` → draft
- `PATCH /applications/{id}` → autosave fields
- `POST /applications/{id}/attachments`
- `POST /applications/{id}/submit`
- `GET /ngos/me` `PATCH /ngos/me`

## Issuer
- `POST /calls` `PATCH /calls/{id}` `POST /calls/{id}/publish` `POST /calls/{id}/close`
- `POST /calls/{id}/schema` (new version, with semver)
- `POST /calls/{id}/amendments` (breaking changes notices)
- `POST /reviews/assign` `POST /reviews/{id}/score`
- `POST /decisions/{call_id}/generate` `POST /decisions/{id}/publish`
- `POST /contracts/{application_id}/generate` `POST /contracts/{id}/sign`
- `POST /reports/{application_id}/interim` | `/final`
