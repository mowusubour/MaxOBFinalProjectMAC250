RepTrack is an app where users can create workout templates, 
record their sessions, and view a calendar summary of them. 
Users can select from preset exercises or log in a custom exercise if need be.
Everything that they create and log will be saved to their account.

RepTrack is a workout-tracking app concept supported by a MySQL database. It is designed to let users create reusable workout templates, record completed workout sessions, and review their exercise history by date.

- **User accounts:** Store account information and associate workout records with users.
- **Workout templates:** Create named workout routines and organize exercises in a chosen sequence.
- **Exercise library:** Choose from preset exercises available to everyone or create personal, custom exercises.
- **Exercise details:** Associate exercises with equipment and body parts using junction tables.
- **Workout sessions:** Record the date and notes for each workout. A session can reference a template or be logged without one.
- **Performance tracking:** Record exercises performed during a session, including sets, repetitions, weights, durations, and notes.
- **Calendar-ready history:** Session dates support displaying completed workouts on a calendar. The database does not itself implement a calendar interface.


The schema contains 11 tables:

The tables and their purposes:

`User` : Stores account details and password-hash fields. 
`Workout` : Stores user-created workout templates. 
`Exercise` : Stores preset and user-created exercises. 
`BodyPart` : Lists body parts associated with exercises. 
`Equipment` : Lists exercise equipment. 
`Session` : Stores dated workout sessions and optional template references. 
`Performance` : Links exercises performed to workout sessions. 
`Sets` : Records individual sets and their measurements. 
`Workout_Exercises` : Connects templates to ordered exercises. 
`Exercise_Equipment` : Connects exercises to equipment. 
`Exercise_BodyPart` : Connects exercises to body parts. 

- Each workout template and session belongs to a user.
- Preset exercises have `is_custom = FALSE` and no `user_id`; custom exercises have `is_custom = TRUE` and a user owner. A `CHECK` constraint enforces this combination.
- A session may have no workout template. Deleting a template sets its session reference to `NULL`, preserving the session.
- Deleting a session cascades to its recorded performances and sets.
- Exercises referenced by templates or performances cannot be deleted while those references remain (`RESTRICT`).
- Composite unique constraints prevent duplicate exercise positions within a template, exercise positions within a session, and set numbers within a performance.