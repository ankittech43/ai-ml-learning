USE ai_learning_hub;

INSERT INTO learning_paths (title, slug, description, level, order_number)
VALUES ('Beginner Path', 'beginner', 'Start from zero and build practical AI/ML foundations.', 'beginner', 1)
ON DUPLICATE KEY UPDATE title = VALUES(title);

INSERT INTO courses (learning_path_id, title, slug, description, level, estimated_hours, order_number, status, published_at)
SELECT id, 'Python for AI/ML', 'python-for-ai-ml', 'The programming foundation for data science and machine learning.', 'beginner', 8.00, 1, 'published', NOW()
FROM learning_paths WHERE slug = 'beginner'
ON DUPLICATE KEY UPDATE title = VALUES(title), status = 'published';

INSERT INTO modules (course_id, title, slug, description, order_number)
SELECT id, 'Python Basics', 'python-basics', 'Learn the core language concepts used throughout the platform.', 1
FROM courses WHERE slug = 'python-for-ai-ml'
ON DUPLICATE KEY UPDATE title = VALUES(title);
