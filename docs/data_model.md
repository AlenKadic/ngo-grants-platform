# Data Model (Mermaid)

```mermaid
erDiagram
  ISSUER ||--o{ CALL : owns
  NGO ||--o{ APPLICATION : submits
  CALL ||--o{ CALL_SCHEMA_VERSION : has
  APPLICATION ||--o{ ATTACHMENT : includes
  APPLICATION ||--o{ WORKPLAN : defines
  APPLICATION ||--o{ BUDGET : contains
  APPLICATION ||--o{ REVIEW : receives
  CALL ||--o{ DECISION : results_in
  APPLICATION ||--o{ CONTRACT : leads_to
  CONTRACT ||--o{ DISBURSEMENT : schedules
  APPLICATION ||--o{ REPORT : produces

  ISSUER {{string name}}
  CALL {{string title}}
  CALL_SCHEMA_VERSION {{json schema}}
  NGO {{string name; string oib; string iban}}
  APPLICATION {{enum status; datetime submitted_at}}
  WORKPLAN {{json objectives; json activities; json indicators}}
  BUDGET {{enum category; money amount; number vat_pct; money cofin}}
  ATTACHMENT {{enum type; string file_key; string checksum}}
  REVIEW {{json scores; number total; bool coi_flag; text comments}}
  DECISION {{json payload; file file_key; datetime published_at}}
  CONTRACT {{json vars; file signed_file_key; date start; date end}}
  DISBURSEMENT {{int tranche; money amount; date paid_on}}
  REPORT {{enum kind; json narrative; json financial; enum status}}
```
