-- name: GetFlashcardByID :one
SELECT * FROM flashcards WHERE id = ? LIMIT 1;

-- name: GetFlashcardsBySetID :many
SELECT * FROM flashcards WHERE flashcard_set_id = ?;

-- name: CreateFlashcard :one
INSERT INTO flashcards (question, answer, flashcard_set_id) VALUES (?, ?, ?) RETURNING *;

-- name: DeleteFlashcard :exec
DELETE FROM flashcards WHERE id = ?;

-- name: GetFlashcardSetByID :one
SELECT * FROM flashcard_sets WHERE id = ? LIMIT 1;

-- name: CreateFlashcardSet :one
INSERT INTO flashcard_sets (name, description) VALUES (?, ?) RETURNING *;

-- name: GetAllFlashcardSets :many
SELECT * FROM flashcard_sets;
