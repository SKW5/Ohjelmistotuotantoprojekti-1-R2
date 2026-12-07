CREATE DATABASE IF NOT EXISTS student_timetable CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE student_timetable;

CREATE TABLE locales (
    locale_tag VARCHAR(10) PRIMARY KEY,
    locale_name VARCHAR(100) NOT NULL
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

INSERT INTO locales (locale_tag, locale_name) VALUES
    ('en-GB', 'English'),
    ('fi-FI', 'Suomi'),
    ('ar-EG', 'العربية'),
    ('ja-JP', '日本語');

CREATE TABLE users (
                       user_id INT AUTO_INCREMENT PRIMARY KEY,
                       username VARCHAR(50) NOT NULL UNIQUE,
                       email VARCHAR(100) NOT NULL UNIQUE,
                       password_hash VARCHAR(255) NOT NULL,
                       major VARCHAR(100) NULL,
                       preferred_locale VARCHAR(10) NOT NULL DEFAULT 'en-GB',
                       CONSTRAINT fk_users_preferred_locale
                           FOREIGN KEY (preferred_locale) REFERENCES locales(locale_tag)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE timetable_events (
                                  event_id INT AUTO_INCREMENT PRIMARY KEY,
                                  user_id INT NOT NULL,

                                  title VARCHAR(100) NOT NULL,
                                  event_date DATE NOT NULL,
                                  start_time TIME NOT NULL,
                                  end_time TIME NOT NULL,
                                  location VARCHAR(100),
                                  color VARCHAR(20) NOT NULL DEFAULT 'blue',

                                  FOREIGN KEY (user_id)
                                      REFERENCES users(user_id)
                                      ON DELETE CASCADE
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE TABLE reminders (
                           reminder_id INT AUTO_INCREMENT PRIMARY KEY,
                           user_id INT NOT NULL,
                           event_id INT NOT NULL,
                           reminder_time INT NOT NULL,

                           FOREIGN KEY (user_id)
                               REFERENCES users(user_id)
                               ON DELETE CASCADE,

                           FOREIGN KEY (event_id)
                               REFERENCES timetable_events(event_id)
                               ON DELETE CASCADE
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
