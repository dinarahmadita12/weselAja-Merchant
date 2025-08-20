package airesult

import (
	"context"

	"github.com/google/uuid"
)

type Service interface {
	CreateAIResult(ctx context.Context, result *AIResult) error
	GetAIResultByID(ctx context.Context, id uuid.UUID) (*AIResult, error)
	GetAIResultsByMerchant(ctx context.Context, merchantID uuid.UUID) ([]AIResult, error)
	GetLatestAIResults(ctx context.Context, merchantID uuid.UUID, limit int) ([]AIResult, error)
}

type service struct {
	repo Repository
}

func NewService(repo Repository) Service {
	return &service{repo: repo}
}

func (s *service) CreateAIResult(ctx context.Context, result *AIResult) error {
	// (Optional) Validasi confidence score, dll bisa ditambahkan di sini
	return s.repo.Create(ctx, result)
}

func (s *service) GetAIResultByID(ctx context.Context, id uuid.UUID) (*AIResult, error) {
	return s.repo.FindByID(ctx, id)
}

func (s *service) GetAIResultsByMerchant(ctx context.Context, merchantID uuid.UUID) ([]AIResult, error) {
	return s.repo.FindByMerchantID(ctx, merchantID)
}

func (s *service) GetLatestAIResults(ctx context.Context, merchantID uuid.UUID, limit int) ([]AIResult, error) {
	return s.repo.FindLatestByMerchantID(ctx, merchantID, limit)
}
