CREATE TABLE `cheatsheets` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`title` varchar(255) NOT NULL,
	`slug` varchar(255) NOT NULL,
	`category` varchar(100) NOT NULL,
	`content` text NOT NULL,
	CONSTRAINT `cheatsheets_id` PRIMARY KEY(`id`),
	CONSTRAINT `cheatsheets_slug_unique` UNIQUE(`slug`)
);
--> statement-breakpoint
CREATE TABLE `code_examples` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`lesson_id` bigint unsigned NOT NULL,
	`title` varchar(255) NOT NULL,
	`language` varchar(50) NOT NULL,
	`code` text NOT NULL,
	`output` text,
	`explanation` text,
	`is_practical` boolean NOT NULL DEFAULT false,
	`order_number` int NOT NULL,
	CONSTRAINT `code_examples_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `courses` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`learning_path_id` bigint unsigned NOT NULL,
	`title` varchar(255) NOT NULL,
	`slug` varchar(255) NOT NULL,
	`description` text,
	`level` enum('beginner','intermediate','advanced') NOT NULL,
	`estimated_hours` decimal(6,2),
	`order_number` int NOT NULL,
	`status` enum('draft','review','published','archived') NOT NULL DEFAULT 'draft',
	CONSTRAINT `courses_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `exercises` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`lesson_id` bigint unsigned NOT NULL,
	`title` varchar(255) NOT NULL,
	`description` text NOT NULL,
	`instructions` text NOT NULL,
	`starter_code` text,
	`expected_output` text,
	`solution_explanation` text,
	`difficulty` enum('easy','medium','hard') NOT NULL,
	`order_number` int NOT NULL,
	CONSTRAINT `exercises_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `glossary_terms` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`term` varchar(255) NOT NULL,
	`simple_definition` text NOT NULL,
	`technical_definition` text,
	`example` text,
	`related_terms` json,
	CONSTRAINT `glossary_terms_id` PRIMARY KEY(`id`),
	CONSTRAINT `glossary_terms_term_unique` UNIQUE(`term`)
);
--> statement-breakpoint
CREATE TABLE `learning_paths` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`title` varchar(255) NOT NULL,
	`slug` varchar(255) NOT NULL,
	`description` text,
	`level` enum('beginner','developer','professional') NOT NULL,
	`order_number` int NOT NULL,
	CONSTRAINT `learning_paths_id` PRIMARY KEY(`id`),
	CONSTRAINT `learning_paths_slug_unique` UNIQUE(`slug`)
);
--> statement-breakpoint
CREATE TABLE `lesson_sections` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`lesson_id` bigint unsigned NOT NULL,
	`section_type` varchar(30) NOT NULL,
	`title` varchar(255),
	`content` text NOT NULL,
	`order_number` int NOT NULL,
	CONSTRAINT `lesson_sections_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `lessons` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`module_id` bigint unsigned NOT NULL,
	`title` varchar(255) NOT NULL,
	`slug` varchar(255) NOT NULL,
	`lesson_number` int NOT NULL,
	`level` enum('beginner','intermediate','advanced') NOT NULL,
	`estimated_minutes` int NOT NULL,
	`prerequisites` json,
	`short_description` text,
	`simple_explanation` text NOT NULL,
	`why_important` text,
	`where_used` text,
	`analogy` text,
	`technical_explanation` text,
	`workplace_explanation` text,
	`formula` text,
	`common_mistakes` text,
	`best_practices` text,
	`interview_questions` json,
	`practice_exercise` text,
	`summary` text,
	`status` enum('draft','review','published','archived') NOT NULL DEFAULT 'draft',
	CONSTRAINT `lessons_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `modules` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`course_id` bigint unsigned NOT NULL,
	`title` varchar(255) NOT NULL,
	`slug` varchar(255) NOT NULL,
	`description` text,
	`order_number` int NOT NULL,
	CONSTRAINT `modules_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `project_steps` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`project_id` bigint unsigned NOT NULL,
	`title` varchar(255) NOT NULL,
	`description` text NOT NULL,
	`order_number` int NOT NULL,
	CONSTRAINT `project_steps_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `projects` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`title` varchar(255) NOT NULL,
	`slug` varchar(255) NOT NULL,
	`level` enum('beginner','intermediate','advanced') NOT NULL,
	`objective` text,
	`prerequisites` text,
	`dataset_details` text,
	`expected_output` text,
	`evaluation_criteria` text,
	`interview_questions` json,
	CONSTRAINT `projects_id` PRIMARY KEY(`id`),
	CONSTRAINT `projects_slug_unique` UNIQUE(`slug`)
);
--> statement-breakpoint
CREATE TABLE `quiz_options` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`question_id` bigint unsigned NOT NULL,
	`option_text` text NOT NULL,
	`is_correct` boolean NOT NULL DEFAULT false,
	`order_number` int NOT NULL,
	CONSTRAINT `quiz_options_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `quiz_questions` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`quiz_id` bigint unsigned NOT NULL,
	`question` text NOT NULL,
	`explanation` text,
	`question_type` varchar(30) NOT NULL,
	`order_number` int NOT NULL,
	CONSTRAINT `quiz_questions_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `quizzes` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`lesson_id` bigint unsigned NOT NULL,
	`title` varchar(255) NOT NULL,
	`passing_score` int NOT NULL DEFAULT 70,
	CONSTRAINT `quizzes_id` PRIMARY KEY(`id`)
);
--> statement-breakpoint
CREATE TABLE `topic_relations` (
	`id` bigint unsigned AUTO_INCREMENT NOT NULL,
	`source_lesson_id` bigint unsigned NOT NULL,
	`related_lesson_id` bigint unsigned NOT NULL,
	`relation_type` varchar(30) NOT NULL,
	CONSTRAINT `topic_relations_id` PRIMARY KEY(`id`)
);
