-- harvest_power.sql
-- COS10026 Applied Web Project Part 2 – Group 03 (Harvest Power)
-- Import in phpMyAdmin: Import -> choose this file -> Go.
-- Creates the database, the four tables and starting data.

CREATE DATABASE IF NOT EXISTS harvest_power
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE harvest_power;
SET NAMES utf8mb4;   -- read this file as UTF-8 (Vietnamese names)

-- ---------------------------------------------------------------
-- jobs: one row per job, fields match the Part 1 jobs page.
-- List fields (responsibilities, essential, preferable) store one
-- item per line; jobs.php can split them with explode("\n", ...).
-- ---------------------------------------------------------------
DROP TABLE IF EXISTS jobs;
CREATE TABLE jobs (
  job_ref           CHAR(5)      NOT NULL,
  title             VARCHAR(100) NOT NULL,
  short_description TEXT         NOT NULL,
  salary            VARCHAR(60)  NOT NULL,
  reports_to        VARCHAR(100) NOT NULL,
  responsibilities  TEXT         NOT NULL,
  responsibilities_ordered TINYINT(1) NOT NULL DEFAULT 0,  -- 1 = show as <ol>, 0 = <ul>
  essential         TEXT         NOT NULL,
  preferable        TEXT         NOT NULL,
  PRIMARY KEY (job_ref)
) ENGINE=InnoDB;

INSERT INTO jobs VALUES
('RE109', 'Renewable Energy Systems Engineer',
 'We are looking for a skilled engineer to build, optimize, and evaluate commercial solar and wind infrastructure platforms while maintaining clean system data workflows.',
 '$95,000 - $112,000 AUD per annum',
 'Principal Projects Director',
 'Design and test operational models for commercial clean energy integration.\nCollaborate with web developers to present real-time performance analytics on community portals.\nReview public safety protocols and system security updates systematically.',
 1,
 'Bachelor’s degree in Engineering or Renewable Technologies, and 2+ years of grid-modeling experience.',
 'Familiarity with smart-grid monitoring tools and collaborative project management spaces like Jira.'),
('CO482', 'Digital Engagement Content Officer',
 'Drive public engagement initiatives by maintaining our suite of client-facing platforms, writing clean environmental impact copy, and managing accessible campaign data structures.',
 '$72,000 - $81,000 AUD per annum',
 'Communications Strategy Manager',
 'Author accessible web copy detailing our latest project landmarks and carbon-neutral targets.\nLiaise directly with front-end technical groups to maintain structural page elements without broken links.\nCoordinate public community webinars focused on neighborhood green solutions.',
 0,
 'Proven baseline background in corporate communications, clear writing mechanics, and fundamental awareness of web layout structures.',
 'Prior work experience inside a sustainable energy environment, or working knowledge of basic WCAG web readability strategies.');

-- ---------------------------------------------------------------
-- eoi: one row per application. One field for every input on the
-- Part 1 apply form, plus status (New / Current / Final, default New).
-- process_eoi.php must also create this table if it does not exist.
-- ---------------------------------------------------------------
DROP TABLE IF EXISTS eoi;
CREATE TABLE eoi (
  EOInumber    INT UNSIGNED NOT NULL AUTO_INCREMENT,
  job_ref      CHAR(5)      NOT NULL,
  first_name   VARCHAR(20)  NOT NULL,
  last_name    VARCHAR(20)  NOT NULL,
  dob          DATE         NOT NULL,
  gender       ENUM('female','male','other') NOT NULL,
  street       VARCHAR(40)  NOT NULL,
  suburb       VARCHAR(40)  NOT NULL,
  state        ENUM('VIC','NSW','QLD','NT','WA','SA','TAS','ACT') NOT NULL,
  postcode     CHAR(4)      NOT NULL,
  email        VARCHAR(100) NOT NULL,
  phone        VARCHAR(12)  NOT NULL,
  skill_html   TINYINT(1)   NOT NULL DEFAULT 0,
  skill_css    TINYINT(1)   NOT NULL DEFAULT 0,
  skill_solar  TINYINT(1)   NOT NULL DEFAULT 0,
  skill_data   TINYINT(1)   NOT NULL DEFAULT 0,
  skill_other  TINYINT(1)   NOT NULL DEFAULT 0,
  other_skills TEXT         NULL,
  status       ENUM('New','Current','Final') NOT NULL DEFAULT 'New',
  created_at   TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (EOInumber)
) ENGINE=InnoDB;

-- Sample applications (EOIs) so the manage page has data to show.
INSERT INTO `eoi` (`EOInumber`, `job_ref`, `first_name`, `last_name`, `dob`, `gender`, `street`, `suburb`, `state`, `postcode`, `email`, `phone`, `skill_html`, `skill_css`, `skill_solar`, `skill_data`, `skill_other`, `other_skills`, `status`, `created_at`) VALUES
(1, 'RE109', 'Anna', 'Lee', '1998-03-14', 'female', '12 Collins St', 'Melbourne', 'VIC', '3000', 'anna@example.com', '0412 345 678', 1, 0, 0, 1, 0, NULL, 'Current', '2026-12-06 10:23:50'),
(2, 'CO482', 'Minh', 'Tran', '2001-07-02', 'male', '5 George St', 'Sydney', 'NSW', '2000', 'minh@example.com', '0412 345 678', 1, 0, 0, 1, 0, NULL, 'New', '2026-12-06 10:23:50'),
(3, 'RE109', 'Sarah', 'Nguyen', '1995-11-21', 'female', '8 Queen St', 'Brisbane', 'QLD', '4000', 'sarah@example.com', '0412 345 678', 1, 0, 0, 1, 0, NULL, 'Final', '2026-12-06 10:23:50'),
(4, 'CO482', 'David', 'Smith', '1999-05-30', 'male', '3 King St', 'Perth', 'WA', '6000', 'david@example.com', '0412 345 678', 1, 0, 0, 1, 0, NULL, 'New', '2026-12-06 10:23:50'),
(5, 'RE109', 'Huy', 'Phan', '2006-11-27', 'male', '12 Le Loi', 'Melbourne', 'VIC', '3000', 'huy@example.com', '0412 345 678', 1, 1, 0, 0, 0, NULL, 'New', '2026-12-06 10:23:50'),
(6, 'RE109', 'Emily', 'Wong', '1997-02-08', 'female', '21 Elizabeth St', 'Hobart', 'TAS', '7000', 'emily@example.com', '0456 111 222', 0, 0, 1, 1, 0, NULL, 'Current', '2026-12-06 10:23:50'),
(7, 'CO482', 'James', 'Brown', '1993-09-17', 'male', '40 King William St', 'Adelaide', 'SA', '5000', 'james@example.com', '0467 333 444', 1, 1, 0, 0, 1, 'Copywriting', 'New', '2026-12-06 10:23:50'),
(8, 'CO482', 'Olivia', 'Taylor', '2000-12-03', 'female', '7 Chapel St', 'Richmond', 'VIC', '3121', 'olivia@example.com', '0478 555 666', 1, 1, 0, 0, 0, NULL, 'Final', '2026-12-06 10:23:50'),
(9, 'RE109', 'Khoa', 'Do', '1996-06-25', 'male', '15 Church St', 'Parramatta', 'NSW', '2150', 'khoa@example.com', '0489 777 888', 0, 0, 1, 0, 1, 'Wind turbine maintenance', 'New', '2026-12-06 10:23:50'),
(10, 'RE109', 'Grace', 'Martin', '1994-04-11', 'other', '9 Mitchell St', 'Darwin', 'NT', '0800', 'grace@example.com', '0491 999 000', 0, 1, 1, 1, 0, NULL, 'New', '2026-12-06 10:23:50');

-- ---------------------------------------------------------------
-- users: HR managers who may open manage.php.
-- Passwords are stored as password_hash() values, never as plain text.
-- The account below is admin / admin (required for the marker).
-- ---------------------------------------------------------------
DROP TABLE IF EXISTS users;
CREATE TABLE users (
  user_id       INT UNSIGNED NOT NULL AUTO_INCREMENT,
  username      VARCHAR(30)  NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  PRIMARY KEY (user_id),
  UNIQUE KEY (username)
) ENGINE=InnoDB;

INSERT INTO users (username, password_hash) VALUES
('admin', '$2y$10$WLVUS7VPlVrrMWDWiWqHeukq3KdQ2jUB.luPuKraX58GQJKYMQOJ6');

-- ---------------------------------------------------------------
-- about: team members, what each one did in Part 1 and Part 2,
-- their quote (first language + English) and fun facts. Shown on about.php.
-- ---------------------------------------------------------------
DROP TABLE IF EXISTS about;
CREATE TABLE about (
  member_id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  member_name        VARCHAR(60)  NOT NULL,
  student_id         VARCHAR(12)  NOT NULL,
  part1_contribution TEXT         NOT NULL,
  part2_contribution TEXT         NOT NULL,
  quote_vi           VARCHAR(255) NULL,   -- quote in the member's first language
  quote_en           VARCHAR(255) NULL,   -- English translation
  hobby              VARCHAR(100) NULL,
  favourite_food     VARCHAR(100) NULL,
  fun_fact           VARCHAR(255) NULL,
  PRIMARY KEY (member_id)
) ENGINE=InnoDB;

-- NULL = not provided yet. Fill in with UPDATE about SET ... WHERE member_id = ...;
INSERT INTO about (member_name, student_id, part1_contribution, part2_contribution,
                   quote_vi, quote_en, hobby, favourite_food, fun_fact) VALUES
('Phan Quang Huy', '106219394', 'Developed the Home and Apply pages; set up GitHub, Jira and Discord.',
 'Set up the Part 2 structure (include files, settings and database script); developed process_eoi.php and manage.php; loaded the About page from the database; coordinated GitHub, Jira and Discord.',
 'Cười thật lớn, chạy thật nhanh, sống tử tế.', 'Laugh hard, run fast, be kind.', 'Watching F1', 'Nem Nướng', 'I like black coffee'),
('Trần Tấn Nghĩa', '106394660', 'Developed the Jobs page.',
 'Loaded the Jobs page from the database and added the job search bar.',
 'Bạn bỏ lỡ 100% những cú sút mà bạn không thực hiện. – Wayne Gretzky', 'You miss 100% of the shots you don''t take. – Wayne Gretzky',
 'Playing badminton', 'Pizza', 'I tend to forget things easily'),
('Lê Phạm Hoàng Hải', '105997220', 'Developed the About Us page.',
 'Developed the manager login with hashed passwords (login.php).',
 'Không bao giờ là quá muộn để học hỏi. Học tập là một hành trình suốt đời.',
 'It is never too late to learn. Learning is a lifelong journey.',
 'Watching NBA', 'Beef Wellington', 'I like sugar cane');
