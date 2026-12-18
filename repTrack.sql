USE RepTrack;

-- ==========================================
-- STEP 1: DROP EXISTING TABLES
-- ==========================================

DROP TABLE IF EXISTS Exercise_BodyPart;
DROP TABLE IF EXISTS Exercise_Equipment;
DROP TABLE IF EXISTS Workout_Exercises;
DROP TABLE IF EXISTS Sets;
DROP TABLE IF EXISTS Performance;
DROP TABLE IF EXISTS `Session`;
DROP TABLE IF EXISTS Workout;
DROP TABLE IF EXISTS Exercise;
DROP TABLE IF EXISTS Equipment;
DROP TABLE IF EXISTS BodyPart;
DROP TABLE IF EXISTS `User`;


-- ==========================================
-- STEP 2: CREATE TABLES
-- ==========================================

-- USER

CREATE TABLE `User` (
    id INT PRIMARY KEY AUTO_INCREMENT,
    email VARCHAR(255) NOT NULL,
    username VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL
);


-- WORKOUT

CREATE TABLE Workout (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    created TIMESTAMP NOT NULL,
    user_id INT NOT NULL,
    notes VARCHAR(255),

    CONSTRAINT fk_workout_user
        FOREIGN KEY (user_id)
        REFERENCES `User`(id)
        ON DELETE CASCADE
);


-- EXERCISE

CREATE TABLE Exercise (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    notes VARCHAR(255),
    user_id INT NULL,
    is_custom BOOLEAN NOT NULL DEFAULT FALSE,

    CONSTRAINT chk_exercise_type
        CHECK (
            (is_custom = TRUE AND user_id IS NOT NULL)
            OR
            (is_custom = FALSE AND user_id IS NULL)
        ),

    CONSTRAINT fk_exercise_user
        FOREIGN KEY (user_id)
        REFERENCES `User`(id)
        ON DELETE CASCADE
);


-- BODY PART

CREATE TABLE BodyPart (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    region VARCHAR(255) NOT NULL
);


-- EQUIPMENT

CREATE TABLE Equipment (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL
);


-- SESSION

CREATE TABLE `Session` (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    workout_id INT NULL,
    notes VARCHAR(255),
    session_date DATE,

    CONSTRAINT fk_session_user
        FOREIGN KEY (user_id)
        REFERENCES `User`(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_session_workout
        FOREIGN KEY (workout_id)
        REFERENCES Workout(id)
        ON DELETE SET NULL
);


-- PERFORMANCE

CREATE TABLE Performance (
    performance_id INT PRIMARY KEY AUTO_INCREMENT,
    session_id INT NOT NULL,
    exercise_id INT NOT NULL,
    sequence INT NOT NULL,

    UNIQUE (session_id, sequence),

    CONSTRAINT fk_performance_session
        FOREIGN KEY (session_id)
        REFERENCES `Session`(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_performance_exercise
        FOREIGN KEY (exercise_id)
        REFERENCES Exercise(id)
        ON DELETE RESTRICT
);


-- SETS

CREATE TABLE Sets (
    id INT PRIMARY KEY AUTO_INCREMENT,
    performance_id INT NOT NULL,
    setSeq INT NOT NULL,
    repNum INT,
    weight DECIMAL(10,2),
    notes VARCHAR(255),
    duration INT,

    UNIQUE (performance_id, setSeq),

    CONSTRAINT fk_sets_performance
        FOREIGN KEY (performance_id)
        REFERENCES Performance(performance_id)
        ON DELETE CASCADE
);


-- WORKOUT EXERCISES

CREATE TABLE Workout_Exercises (
    id INT PRIMARY KEY AUTO_INCREMENT,
    workout_id INT NOT NULL,
    exercise_id INT NOT NULL,
    sequence INT NOT NULL,

    UNIQUE (workout_id, sequence),

    CONSTRAINT fk_workout_exercises_workout
        FOREIGN KEY (workout_id)
        REFERENCES Workout(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_workout_exercises_exercise
        FOREIGN KEY (exercise_id)
        REFERENCES Exercise(id)
        ON DELETE RESTRICT
);


-- EXERCISE EQUIPMENT

CREATE TABLE Exercise_Equipment (
    exercise_id INT NOT NULL,
    equipment_id INT NOT NULL,

    PRIMARY KEY (exercise_id, equipment_id),

    CONSTRAINT fk_exercise_equipment_exercise
        FOREIGN KEY (exercise_id)
        REFERENCES Exercise(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_exercise_equipment_equipment
        FOREIGN KEY (equipment_id)
        REFERENCES Equipment(id)
        ON DELETE CASCADE
);


-- EXERCISE BODY PART

CREATE TABLE Exercise_BodyPart (
    bodyPart_id INT NOT NULL,
    exercise_id INT NOT NULL,

    PRIMARY KEY (exercise_id, bodyPart_id),

    CONSTRAINT fk_exercise_bodypart_exercise
        FOREIGN KEY (exercise_id)
        REFERENCES Exercise(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_exercise_bodypart_bodypart
        FOREIGN KEY (bodyPart_id)
        REFERENCES BodyPart(id)
        ON DELETE CASCADE
);


-- ==========================================
-- STEP 3: VERIFY TABLE CREATION
-- ==========================================

SHOW TABLES;


-- ==========================================
-- STEP 4: INSERT SAMPLE DATA
-- ==========================================


-- USER (6 ROWS)
-- Placeholder password values for testing only.

INSERT INTO `User`
(id, email, username, password_hash)
VALUES
(1, 'max@example.com', 'maxfit', 'TEST_HASH_001'),
(2, 'jordan@example.com', 'jordanlifts', 'TEST_HASH_002'),
(3, 'alex@example.com', 'alexstrong', 'TEST_HASH_003'),
(4, 'taylor@example.com', 'taylorfit', 'TEST_HASH_004'),
(5, 'casey@example.com', 'caseygym', 'TEST_HASH_005'),
(6, 'riley@example.com', 'rileyactive', 'TEST_HASH_006');


-- WORKOUT (6 ROWS)

INSERT INTO Workout
(id, title, created, user_id, notes)
VALUES
(1, 'Push Day', '2026-11-01 09:00:00', 1,
 'Chest and triceps workout'),

(2, 'Leg Day', '2026-11-02 10:00:00', 2,
 'Lower body strength'),

(3, 'Pull Day', '2026-11-03 11:00:00', 3,
 'Back and biceps workout'),

(4, 'Shoulder Day', '2026-11-04 12:00:00', 4,
 'Shoulder strength training'),

(5, 'Full Body Workout', '2026-11-05 13:00:00', 5,
 'Full body training'),

(6, 'Core Workout', '2026-11-06 14:00:00', 6,
 'Core stability exercises');


-- EXERCISE (6 ROWS)

INSERT INTO Exercise
(id, title, notes, user_id, is_custom)
VALUES
(1, 'Bench Press',
 'Chest exercise using a barbell',
 NULL, FALSE),

(2, 'Barbell Squat',
 'Lower body strength exercise',
 NULL, FALSE),

(3, 'Dumbbell Row',
 'Back exercise using dumbbells',
 NULL, FALSE),

(4, 'Plank',
 'Core stability exercise',
 NULL, FALSE),

(5, 'Custom Incline Dumbbell Fly',
 'Custom chest exercise created by Max',
 1, TRUE),

(6, 'Paused Squat',
 'Custom squat variation',
 2, TRUE);


-- BODY PART (6 ROWS)

INSERT INTO BodyPart
(id, title, region)
VALUES
(1, 'Pectoralis Major', 'Chest'),
(2, 'Quadriceps', 'Legs'),
(3, 'Latissimus Dorsi', 'Back'),
(4, 'Deltoids', 'Shoulders'),
(5, 'Rectus Abdominis', 'Core'),
(6, 'Gluteus Maximus', 'Hips');


-- EQUIPMENT (6 ROWS)

INSERT INTO Equipment
(id, title)
VALUES
(1, 'Dumbbells'),
(2, 'Barbell'),
(3, 'Weight Bench'),
(4, 'Exercise Mat'),
(5, 'Resistance Bands'),
(6, 'Squat Rack');


-- SESSION (6 ROWS)

INSERT INTO `Session`
(id, user_id, workout_id, notes, session_date)
VALUES
(1, 1, 1, 'Completed Push Day workout', '2026-12-01'),
(2, 2, 2, 'Increased squat weight', '2026-12-02'),
(3, 3, 3, 'Completed back workout', '2026-12-03'),
(4, 4, 4, 'Focused on shoulder strength', '2026-12-04'),
(5, 5, 5, 'Completed full body workout', '2026-12-05'),
(6, 6, 6, 'Completed core training', '2026-12-06');


-- PERFORMANCE (6 ROWS)

INSERT INTO Performance
(performance_id, session_id, exercise_id, sequence)
VALUES
(1, 1, 5, 1),
(2, 2, 6, 1),
(3, 3, 3, 1),
(4, 4, 1, 1),
(5, 5, 2, 1),
(6, 6, 4, 1);


-- SETS (6 ROWS)
-- Weight values are in pounds.
-- Duration values are in seconds.

INSERT INTO Sets
(id, performance_id, setSeq, repNum, weight, notes, duration)
VALUES
(1, 1, 1, 12, 20.00, 'Incline dumbbell fly', NULL),
(2, 2, 1, 8, 135.00, 'Paused squat', NULL),
(3, 3, 1, 10, 40.00, 'Dumbbell row', NULL),
(4, 4, 1, 10, 95.00, 'Bench press', NULL),
(5, 5, 1, 8, 155.00, 'Barbell squat', NULL),
(6, 6, 1, NULL, NULL, 'Plank hold', 60);


-- WORKOUT EXERCISES (6 ROWS)

INSERT INTO Workout_Exercises
(id, workout_id, exercise_id, sequence)
VALUES
(1, 1, 5, 1),
(2, 2, 6, 1),
(3, 3, 3, 1),
(4, 4, 1, 1),
(5, 5, 2, 1),
(6, 6, 4, 1);


-- EXERCISE EQUIPMENT (6 ROWS)

INSERT INTO Exercise_Equipment
(exercise_id, equipment_id)
VALUES
(1, 2),
(2, 6),
(3, 1),
(4, 4),
(5, 1),
(6, 2);


-- EXERCISE BODY PART (6 ROWS)

INSERT INTO Exercise_BodyPart
(bodyPart_id, exercise_id)
VALUES
(1, 1),
(2, 2),
(3, 3),
(5, 4),
(1, 5),
(2, 6);


-- ==========================================
-- STEP 5: VERIFY INSERTED DATA
-- ==========================================

SELECT 'User' AS table_name, COUNT(*) AS total_rows
FROM `User`

UNION ALL

SELECT 'Workout', COUNT(*)
FROM Workout

UNION ALL

SELECT 'Exercise', COUNT(*)
FROM Exercise

UNION ALL

SELECT 'BodyPart', COUNT(*)
FROM BodyPart

UNION ALL

SELECT 'Equipment', COUNT(*)
FROM Equipment

UNION ALL

SELECT 'Session', COUNT(*)
FROM `Session`

UNION ALL

SELECT 'Performance', COUNT(*)
FROM Performance

UNION ALL

SELECT 'Sets', COUNT(*)
FROM Sets

UNION ALL

SELECT 'Workout_Exercises', COUNT(*)
FROM Workout_Exercises

UNION ALL

SELECT 'Exercise_Equipment', COUNT(*)
FROM Exercise_Equipment

UNION ALL

SELECT 'Exercise_BodyPart', COUNT(*)
FROM Exercise_BodyPart;

-- QUERY 1: USER WORKOUT HISTORY

SELECT
    U.username,
    W.title AS workout_name,
    S.session_date,
    S.notes AS session_notes

FROM `User` U

JOIN `Session` S
    ON U.id = S.user_id

LEFT JOIN Workout W
    ON S.workout_id = W.id

ORDER BY S.session_date DESC;

-- QUERY 2: EXERCISE PERFORMANCE SUMMARY

SELECT
    U.username,
    E.title AS exercise_name,

    COUNT(ST.id) AS total_sets,

    SUM(ST.repNum) AS total_reps,

    MAX(ST.weight) AS heaviest_weight

FROM `User` U

JOIN `Session` S
    ON U.id = S.user_id

JOIN Performance P
    ON S.id = P.session_id

JOIN Exercise E
    ON P.exercise_id = E.id

JOIN Sets ST
    ON P.performance_id = ST.performance_id

GROUP BY
    U.id,
    U.username,
    E.id,
    E.title

ORDER BY total_sets DESC;

-- QUERY 3: PERSONAL FITNESS RECORDS

SELECT
    PR.username,
    PR.exercise_name,
    PR.heaviest_weight,
    PR.session_date

FROM (
    SELECT
        U.username,
        E.title AS exercise_name,
        ST.weight AS heaviest_weight,
        S.session_date,

        ROW_NUMBER() OVER (
            PARTITION BY U.id, E.id
            ORDER BY
                ST.weight DESC,
                S.session_date DESC,
                ST.id DESC
        ) AS record_rank

    FROM `User` U

    JOIN `Session` S
        ON U.id = S.user_id

    JOIN Performance P
        ON S.id = P.session_id

    JOIN Exercise E
        ON P.exercise_id = E.id

    JOIN Sets ST
        ON P.performance_id = ST.performance_id

    WHERE ST.weight IS NOT NULL
) PR

WHERE PR.record_rank = 1

ORDER BY
    PR.username,
    PR.exercise_name;