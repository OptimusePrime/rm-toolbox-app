CREATE TABLE flashcard_sets (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT NOT NULL
);

CREATE TABLE flashcards (
    id INTEGER PRIMARY KEY,
    question TEXT NOT NULL,
    answer TEXT NOT NULL,
    flashcard_set_id INTEGER NOT NULL,
    FOREIGN KEY (flashcard_set_id) REFERENCES flashcard_sets(id)
);
