-- Back up first and run with student_timetable selected. DDL commits implicitly.

CREATE TABLE IF NOT EXISTS locales (
    locale_tag VARCHAR(10) PRIMARY KEY,
    locale_name VARCHAR(100) NOT NULL
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

INSERT IGNORE INTO locales (locale_tag, locale_name) VALUES
    ('en-GB', 'English'),
    ('fi-FI', 'Suomi'),
    ('ar-EG', 'العربية'),
    ('ja-JP', '日本語');

SET @has_preferred_locale = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME = 'users'
      AND COLUMN_NAME = 'preferred_locale'
);
SET @ddl = IF(
    @has_preferred_locale = 0,
    'ALTER TABLE users ADD COLUMN preferred_locale VARCHAR(10) NOT NULL DEFAULT ''en-GB''',
    'SELECT 1'
);
PREPARE localization_ddl FROM @ddl;
EXECUTE localization_ddl;
DEALLOCATE PREPARE localization_ddl;

SET @has_locale_fk = (
    SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
    WHERE CONSTRAINT_SCHEMA = DATABASE()
      AND TABLE_NAME = 'users'
      AND CONSTRAINT_NAME = 'fk_users_preferred_locale'
);
SET @ddl = IF(
    @has_locale_fk = 0,
    'ALTER TABLE users ADD CONSTRAINT fk_users_preferred_locale FOREIGN KEY (preferred_locale) REFERENCES locales(locale_tag)',
    'SELECT 1'
);
PREPARE localization_ddl FROM @ddl;
EXECUTE localization_ddl;
DEALLOCATE PREPARE localization_ddl;
