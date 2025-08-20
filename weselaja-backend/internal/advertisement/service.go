package advertisement

import (
	"context"

	"github.com/google/uuid"
	"gorm.io/gorm"
)

// Service interface defines use case methods for advertisements
type Service interface {
	Create(ctx context.Context, db *gorm.DB, ad *Advertisement) (*Advertisement, error)
	GetByID(ctx context.Context, db *gorm.DB, id uuid.UUID) (*Advertisement, error)
	GetActiveAdsByRegion(ctx context.Context, db *gorm.DB, province, city, category string) ([]Advertisement, error)
	Update(ctx context.Context, db *gorm.DB, ad *Advertisement) (*Advertisement, error)
	Delete(ctx context.Context, db *gorm.DB, id uuid.UUID) error
}

// service struct implements Service interface
type service struct {
	repo Repository
}

// NewService creates a new instance of advertisement service
func NewService(repo Repository) Service {
	return &service{repo: repo}
}

func (s *service) Create(ctx context.Context, db *gorm.DB, ad *Advertisement) (*Advertisement, error) {
	err := s.repo.Create(db, ad)
	if err != nil {
		return nil, err
	}
	return ad, nil
}

func (s *service) GetByID(ctx context.Context, db *gorm.DB, id uuid.UUID) (*Advertisement, error) {
	return s.repo.FindByID(db, id)
}

func (s *service) GetActiveAdsByRegion(ctx context.Context, db *gorm.DB, province, city, category string) ([]Advertisement, error) {
	return s.repo.FindActiveByRegion(db, province, city, category)
}

func (s *service) Update(ctx context.Context, db *gorm.DB, ad *Advertisement) (*Advertisement, error) {
	err := s.repo.Update(db, ad)
	if err != nil {
		return nil, err
	}
	return ad, nil
}

func (s *service) Delete(ctx context.Context, db *gorm.DB, id uuid.UUID) error {
	return s.repo.Delete(db, id)
}
