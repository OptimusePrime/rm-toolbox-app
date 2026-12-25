package services

const (
	_                             = iota
	CreateFlashcardSetMessageType = 1 << (10 * iota)
	GetFlashcardSetByIDMessageType
	GetAllFlashcardSetsMessageType
	DeleteFlashcardSetByIDMessageType
	UpdateFlashcardSetByIDMessageType

	CreateFlashcardMessageType
	GetFlashcardByIDMessageType
	DeleteFlashcardByIDMessageType
	UpdateFlashcardByIDMessageType
)
