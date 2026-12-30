CREATE DATABASE IF NOT EXISTS ai_learning_hub CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE ai_learning_hub;

CREATE TABLE IF NOT EXISTS learning_paths (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  slug VARCHAR(255) NOT NULL UNIQUE,
  description LONGTEXT,
  level ENUM('beginner','developer','professional') NOT NULL,
  order_number INT NOT NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS courses (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  learning_path_id BIGINT UNSIGNED NOT NULL,
  title VARCHAR(255) NOT NULL,
  slug VARCHAR(255) NOT NULL,
  description LONGTEXT,
  level ENUM('beginner','intermediate','advanced') NOT NULL,
  estimated_hours DECIMAL(6,2),
  order_number INT NOT NULL,
  status ENUM('draft','review','published','archived') NOT NULL DEFAULT 'draft',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  published_at DATETIME NULL,
  UNIQUE KEY uq_courses_path_slug (learning_path_id, slug),
  KEY idx_courses_slug (slug),
  KEY idx_courses_level (level),
  CONSTRAINT fk_courses_path FOREIGN KEY (learning_path_id) REFERENCES learning_paths(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS modules (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id BIGINT UNSIGNED NOT NULL,
  title VARCHAR(255) NOT NULL,
  slug VARCHAR(255) NOT NULL,
  description LONGTEXT,
  order_number INT NOT NULL,
  UNIQUE KEY uq_modules_course_slug (course_id, slug),
  KEY idx_modules_course (course_id),
  CONSTRAINT fk_modules_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS lessons (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  module_id BIGINT UNSIGNED NOT NULL,
  title VARCHAR(255) NOT NULL,
  slug VARCHAR(255) NOT NULL,
  lesson_number INT NOT NULL,
  level ENUM('beginner','intermediate','advanced') NOT NULL,
  estimated_minutes INT NOT NULL DEFAULT 10,
  prerequisites JSON NULL,
  short_description TEXT NULL,
  simple_explanation LONGTEXT NOT NULL,
  why_important LONGTEXT NULL,
  where_used LONGTEXT NULL,
  analogy LONGTEXT NULL,
  detailed_explanation LONGTEXT NULL,
  technical_explanation LONGTEXT NULL,
  workplace_explanation LONGTEXT NULL,
  formula LONGTEXT NULL,
  common_mistakes LONGTEXT NULL,
  best_practices LONGTEXT NULL,
  interview_questions JSON NULL,
  practice_exercise LONGTEXT NULL,
  summary LONGTEXT NULL,
  order_number INT NOT NULL,
  status ENUM('draft','review','published','archived') NOT NULL DEFAULT 'draft',
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  published_at DATETIME NULL,
  UNIQUE KEY uq_lessons_module_slug (module_id, slug),
  KEY idx_lessons_module (module_id),
  KEY idx_lessons_slug (slug),
  KEY idx_lessons_level (level),
  CONSTRAINT fk_lessons_module FOREIGN KEY (module_id) REFERENCES modules(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS lesson_sections (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  lesson_id BIGINT UNSIGNED NOT NULL,
  section_type ENUM('text','heading','code','output','tip','warning','formula','example','diagram','question') NOT NULL,
  title VARCHAR(255) NULL,
  content LONGTEXT NOT NULL,
  order_number INT NOT NULL,
  KEY idx_sections_lesson (lesson_id),
  CONSTRAINT fk_sections_lesson FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS code_examples (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  lesson_id BIGINT UNSIGNED NOT NULL,
  title VARCHAR(255) NOT NULL,
  language VARCHAR(50) NOT NULL,
  code LONGTEXT NOT NULL,
  output LONGTEXT NULL,
  explanation LONGTEXT NULL,
  is_practical BOOLEAN NOT NULL DEFAULT FALSE,
  order_number INT NOT NULL,
  KEY idx_examples_lesson (lesson_id),
  CONSTRAINT fk_examples_lesson FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS exercises (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  lesson_id BIGINT UNSIGNED NOT NULL,
  title VARCHAR(255) NOT NULL,
  description LONGTEXT NOT NULL,
  instructions LONGTEXT NOT NULL,
  starter_code LONGTEXT NULL,
  expected_output LONGTEXT NULL,
  solution_explanation LONGTEXT NULL,
  difficulty ENUM('easy','medium','hard') NOT NULL DEFAULT 'easy',
  order_number INT NOT NULL,
  CONSTRAINT fk_exercises_lesson FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS quizzes (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  lesson_id BIGINT UNSIGNED NOT NULL,
  title VARCHAR(255) NOT NULL,
  passing_score INT NOT NULL DEFAULT 70,
  CONSTRAINT fk_quizzes_lesson FOREIGN KEY (lesson_id) REFERENCES lessons(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS quiz_questions (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  quiz_id BIGINT UNSIGNED NOT NULL,
  question TEXT NOT NULL,
  explanation TEXT NULL,
  question_type ENUM('single_choice','multiple_choice','true_false') NOT NULL,
  order_number INT NOT NULL,
  CONSTRAINT fk_questions_quiz FOREIGN KEY (quiz_id) REFERENCES quizzes(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS quiz_options (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  question_id BIGINT UNSIGNED NOT NULL,
  option_text TEXT NOT NULL,
  is_correct BOOLEAN NOT NULL DEFAULT FALSE,
  order_number INT NOT NULL,
  CONSTRAINT fk_options_question FOREIGN KEY (question_id) REFERENCES quiz_questions(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS projects (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  course_id BIGINT UNSIGNED NULL,
  title VARCHAR(255) NOT NULL,
  slug VARCHAR(255) NOT NULL UNIQUE,
  level ENUM('beginner','intermediate','advanced') NOT NULL,
  objective LONGTEXT,
  prerequisites LONGTEXT,
  dataset_details LONGTEXT,
  expected_output LONGTEXT,
  evaluation_criteria LONGTEXT,
  interview_questions JSON NULL,
  created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_projects_course FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE SET NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS project_steps (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  project_id BIGINT UNSIGNED NOT NULL,
  title VARCHAR(255) NOT NULL,
  description LONGTEXT NOT NULL,
  order_number INT NOT NULL,
  CONSTRAINT fk_project_steps_project FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS glossary_terms (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  term VARCHAR(255) NOT NULL UNIQUE,
  simple_definition TEXT NOT NULL,
  technical_definition LONGTEXT NULL,
  example LONGTEXT NULL,
  related_terms JSON NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS cheatsheets (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  slug VARCHAR(255) NOT NULL UNIQUE,
  category VARCHAR(100) NOT NULL,
  content LONGTEXT NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS topic_relations (
  id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  source_lesson_id BIGINT UNSIGNED NOT NULL,
  related_lesson_id BIGINT UNSIGNED NOT NULL,
  relation_type ENUM('next','previous','related','prerequisite') NOT NULL,
  UNIQUE KEY uq_topic_relation (source_lesson_id, related_lesson_id, relation_type),
  CONSTRAINT fk_relation_source FOREIGN KEY (source_lesson_id) REFERENCES lessons(id) ON DELETE CASCADE,
  CONSTRAINT fk_relation_related FOREIGN KEY (related_lesson_id) REFERENCES lessons(id) ON DELETE CASCADE
) ENGINE=InnoDB;
