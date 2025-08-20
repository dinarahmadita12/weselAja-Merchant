package merchant

import (
	"context"

	"github.com/google/uuid"
	"gorm.io/gorm"
)

// Service defines the business logic for merchants
type Service interface {
	Register(ctx context.Context, db *gorm.DB, input Merchant) (*Merchant, error)
	Update(ctx context.Context, db *gorm.DB, id uuid.UUID, updates map[string]interface{}) (*Merchant, error)
	GetByID(ctx context.Context, db *gorm.DB, id uuid.UUID) (*Merchant, error)
	GetByFirebaseID(ctx context.Context, db *gorm.DB, firebaseID string) (*Merchant, error)
	Delete(ctx context.Context, db *gorm.DB, id uuid.UUID) error
}

// service is the implementation of Service
type service struct {
	repo Repository
}

// NewService creates a new merchant service
func NewService(repo Repository) Service {
	return &service{repo: repo}
}

// Register adds a new merchant
func (s *service) Register(ctx context.Context, db *gorm.DB, input Merchant) (*Merchant, error) {
	err := s.repo.Create(db, &input)
	if err != nil {
		return nil, err
	}
	return &input, nil
}

// Update updates existing merchant data
func (s *service) Update(ctx context.Context, db *gorm.DB, id uuid.UUID, updates map[string]interface{}) (*Merchant, error) {
	merchant, err := s.repo.FindByID(db, id)
	if err != nil {
		return nil, err
	}

	err = db.Model(&merchant).Updates(updates).Error
	if err != nil {
		return nil, err
	}
	return merchant, nil
}

// GetByID gets merchant by UUID
func (s *service) GetByID(ctx context.Context, db *gorm.DB, id uuid.UUID) (*Merchant, error) {
	return s.repo.FindByID(db, id)
}

// GetByFirebaseID gets merchant by Firebase UID
func (s *service) GetByFirebaseID(ctx context.Context, db *gorm.DB, firebaseID string) (*Merchant, error) {
	return s.repo.FindByFirebaseID(db, firebaseID)
}

// Delete soft-deletes a merchant
func (s *service) Delete(ctx context.Context, db *gorm.DB, id uuid.UUID) error {
	return s.repo.Delete(db, id)
}
