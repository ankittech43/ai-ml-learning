# AI/ML Learning Hub — Long-Term Product Addendum

This addendum updates the original AI/ML Learning Hub plan. The original plan remains the complete product vision. This document adds the long-term architecture and product requirements needed to support continuous learning content growth after Version 1.

## 1. Long-term product goal

AI/ML Learning Hub must be built as an extensible learning-content platform, not as a one-time collection of lessons.

After the first release, the project must allow new courses, modules, lessons, projects, quizzes, glossary terms, cheatsheets, learning paths, and workplace tracks to be added without rewriting the frontend, backend, database structure, or progress system.

The initial release should provide a complete beginner journey. Later releases can add new courses such as:

- Advanced Python for data work
- SQL for data science
- Data engineering fundamentals
- Classical machine learning
- Deep learning
- Computer vision
- NLP
- Generative AI
- RAG applications
- AI agents
- MLOps
- Responsible AI
- AI for web developers
- AI for data analysts
- AI for backend developers
- Internal company-specific courses

## 2. Content must be data-driven

The frontend must not contain course-specific hardcoded lesson content. It should render content received from the backend using reusable components.

Reusable components should support:

- Course cards
- Module lists
- Lesson sections
- Code examples
- Output panels
- Formula blocks
- Tips and warnings
- Diagrams
- Exercises
- Quizzes
- Projects
- Related topics
- Prerequisite links
- Previous and next navigation

Adding a new course should normally require database content, a migration or seed update when necessary, and tests—not new page components for every course.

## 3. Future course management requirements

The system must support adding a course through a repeatable content workflow:

1. Define the learning path.
2. Create the course.
3. Add ordered modules.
4. Add ordered lessons.
5. Add lesson sections and examples.
6. Add exercises and quizzes.
7. Add projects and project steps.
8. Add prerequisites and topic relations.
9. Validate the content.
10. Preview the course.
11. Publish the course.

The initial product does not need a public admin panel. However, the architecture should leave room for a future content-authoring tool or import process.

## 4. Content lifecycle

Courses and lessons should support a lifecycle such as:

- `draft`
- `review`
- `published`
- `archived`

At minimum, add publication controls so unfinished content is not shown to learners. Future versions should support:

- Content version numbers
- `created_at`, `updated_at`, and `published_at`
- Last reviewed date
- Content owner or maintainer
- Review notes
- Archived content preservation
- Course release notes

Do not delete published learning content casually because learners may have progress connected to it.

## 5. Database extensibility changes

The database should remain normalized and generic enough for future subjects. Avoid columns that only make sense for Python, machine learning, or one specific course.

Recommended long-term additions:

- `content_versions`
- `course_reviews`
- `course_tags`
- `tags`
- `lesson_tags`
- `lesson_assets`
- `lesson_translations` if multilingual content is later required
- `content_import_batches` for bulk course imports
- `learning_path_courses` if one course can belong to multiple paths

The first version can omit these tables if they are not needed immediately, but the initial schema must not prevent their later addition.

Use stable IDs for progress tracking. Slugs may change for SEO or clarity, but IDs should remain stable. If a lesson is moved or renamed, its learner progress should remain valid.

Use scoped uniqueness where appropriate:

- `(learning_path_id, slug)`
- `(course_id, slug)`
- `(module_id, slug)`
- `(lesson_id, order_number)`
- `(quiz_id, order_number)`
- `(project_id, order_number)`

## 6. Course import and seed strategy

Do not maintain one enormous unreadable seed file for the entire curriculum.

Use one content package or seed module per course, for example:

```text
database/
  seeds/
    common/
    python-basics/
      course.ts
      modules.ts
      lessons/
        variables.ts
        conditions.ts
        loops.ts
      quizzes.ts
      projects.ts
    ml-fundamentals/
    generative-ai/
```

Each content package should be validated before insertion. Validation should check:

- Required fields are present.
- Slugs are unique within their scope.
- Order numbers do not conflict.
- Every lesson has a next or related topic where appropriate.
- Every published major lesson has an explanation, example, practice task, and quiz question.
- Referenced prerequisite and relation IDs exist.
- No empty published lessons are inserted.

Future courses should be addable through a documented content template or JSON/TypeScript content format.

## 7. Learning progress compatibility

Local progress must continue to work when new courses are added.

Progress should be keyed by stable lesson IDs or stable content keys, not by display titles. The progress model must support:

- New lessons appearing later
- Archived lessons
- Renamed lessons
- Reordered modules
- Multiple learning paths
- Course-specific completion percentages
- Overall completion percentages
- Progress export and import across releases

When a new course is added, it should automatically appear as not started. Existing learner progress must not be reset.

## 8. API requirements for long-term growth

APIs should return generic structures rather than course-specific response shapes.

The backend should eventually support:

- Filtering by learning path
- Filtering by level
- Filtering by topic or tag
- Pagination for courses, lessons, projects, glossary terms, and search results
- Published-only content by default
- Optional preview of draft content for future authoring tools
- Course metadata and progress summaries
- Related courses and recommended next courses

Future-friendly endpoint examples:

```text
GET /api/courses?path=beginner&level=beginner&status=published
GET /api/courses/:slug/outline
GET /api/courses/:slug/progress
GET /api/lessons/:slug/recommendations
GET /api/tags/:slug/courses
GET /api/content/validate
```

Do not expose quiz answers in normal GET responses. The answer-checking endpoint should return only the learner's score, correctness, and explanation.

## 9. Recommended release plan

### Release 1 — Foundation MVP

- Application shell
- Beginner learning path
- Python fundamentals course
- 30–50 high-quality lessons
- Lesson content renderer
- Code examples with simulated execution
- Exercises and quizzes
- Local progress, bookmarks, and notes
- Search
- Responsive layout
- Basic tests and documentation

### Release 2 — Practical data and ML

- NumPy and Pandas
- Visualization
- Data preprocessing
- Machine learning fundamentals
- Regression and classification projects
- Glossary and cheatsheets
- Improved progress dashboard

### Release 3 — Developer and workplace learning

- Developer Path
- AI API integration
- RAG fundamentals
- Backend AI services
- Team 12-week learning plan
- Project checklists
- Workplace examples

### Release 4 — Advanced AI/ML

- Deep learning
- Computer vision
- NLP
- Transformers
- Generative AI
- RAG applications
- AI agents

### Release 5 — Production and professional learning

- MLOps
- Deployment
- Monitoring
- Evaluation systems
- Responsible AI
- Professional Path
- Secure isolated code execution
- Optional team or organization features

## 10. New-course acceptance checklist

Before publishing a new course, verify:

- The course has a clear target learner.
- Prerequisites are listed.
- The learning outcome is measurable.
- Modules are ordered logically.
- Lessons move from simple to complex.
- Every major lesson has beginner, technical, and workplace explanations where relevant.
- Code examples have expected output.
- Exercises and quizzes are included.
- Projects include evaluation criteria.
- Links to prerequisite and next topics work.
- Search finds the new content.
- The course works on mobile.
- Progress tracking includes the new lessons.
- No unfinished content is published.
- Documentation explains how the course was added.

## 11. Product decision

The original plan should be treated as the long-term master roadmap. The first implementation should be a focused MVP, but all core entities, APIs, frontend components, and progress storage must be designed so that future courses can be added through content rather than large code changes.

The project is successful when a new course can be added without:

- Creating a new page type
- Rewriting navigation
- Changing progress logic
- Duplicating lesson components
- Rebuilding the search system
- Breaking existing courses

This approach allows AI/ML Learning Hub to grow continuously as new technologies, internal team needs, and learning topics become available.
