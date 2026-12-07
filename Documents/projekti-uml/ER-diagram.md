# Student Timetable database ER diagram

Database text uses `utf8mb4`. User-authored text remains unchanged; UI strings
and stable color labels are translated by the application resource bundles.
`preferred_locale` stores the locale selection for each registered user.

```mermaid
erDiagram
    locales ||--o{ users : selects
    users ||--o{ timetable_events : owns
    users ||--o{ reminders : receives
    timetable_events ||--o{ reminders : triggers
    locales {
        VARCHAR_10 locale_tag PK
        VARCHAR_100 locale_name
    }
    users {
        INT user_id PK
        VARCHAR_50 username UK
        VARCHAR_100 email UK
        VARCHAR_255 password_hash
        VARCHAR_100 major "nullable user-entered text"
        VARCHAR_10 preferred_locale FK
    }
    timetable_events {
        INT event_id PK
        INT user_id FK
        VARCHAR_100 title "user-entered text"
        DATE event_date
        TIME start_time
        TIME end_time
        VARCHAR_100 location "nullable user-entered text"
        VARCHAR_20 color "stable key translated by UI"
    }
    reminders {
        INT reminder_id PK
        INT user_id FK
        INT event_id FK
        INT reminder_time
    }
```

Event and reminder relationships retain their `ON DELETE CASCADE` behavior.
Locale tags are restricted to the values in `locales`.
