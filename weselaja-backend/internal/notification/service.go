package notification

import (
	"context"

	"gorm.io/gorm"
)

type Service interface {
	Create(ctx context.Context, db *gorm.DB, notif *Notification) error
	GetByID(ctx context.Context, db *gorm.DB, id string) (*Notification, error)
	GetAllByMerchantID(ctx context.Context, db *gorm.DB, merchantID string) ([]Notification, error)
	MarkAsRead(ctx context.Context, db *gorm.DB, id string) error
	Delete(ctx context.Context, db *gorm.DB, id string) error
}

type service struct {
	repo Repository
}

func NewService(repo Repository) Service {
	return &service{repo: repo}
}

func (s *service) Create(ctx context.Context, db *gorm.DB, notif *Notification) error {
	return s.repo.Create(db, notif)
}

func (s *service) GetByID(ctx context.Context, db *gorm.DB, id string) (*Notification, error) {
	return s.repo.FindByID(db, id)
}

func (s *service) GetAllByMerchantID(ctx context.Context, db *gorm.DB, merchantID string) ([]Notification, error) {
	return s.repo.FindAllByMerchantID(db, merchantID)
}

func (s *service) MarkAsRead(ctx context.Context, db *gorm.DB, id string) error {
	return s.repo.MarkAsRead(db, id)
}

func (s *service) Delete(ctx context.Context, db *gorm.DB, id string) error {
	return s.repo.Delete(db, id)
}
