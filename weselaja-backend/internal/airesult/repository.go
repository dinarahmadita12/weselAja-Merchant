package airesult

import (
	"context"

	"github.com/google/uuid"
	"gorm.io/gorm"
)

type Repository interface {
	Create(ctx context.Context, result *AIResult) error
	FindByID(ctx context.Context, id uuid.UUID) (*AIResult, error)
	FindByMerchantID(ctx context.Context, merchantID uuid.UUID) ([]AIResult, error)
	FindLatestByMerchantID(ctx context.Context, merchantID uuid.UUID, limit int) ([]AIResult, error)
}

type repository struct {
	db *gorm.DB
}

func NewRepository(db *gorm.DB) Repository {
	return &repository{db: db}
}

func (r *repository) Create(ctx context.Context, result *AIResult) error {
	return r.db.WithContext(ctx).Create(result).Error
}

func (r *repository) FindByID(ctx context.Context, id uuid.UUID) (*AIResult, error) {
	var result AIResult
	err := r.db.WithContext(ctx).
		Preload("Merchant").
		Preload("Transaction").
		First(&result, "id = ?", id).Error
	if err != nil {
		return nil, err
	}
	return &result, nil
}

func (r *repository) FindByMerchantID(ctx context.Context, merchantID uuid.UUID) ([]AIResult, error) {
	var results []AIResult
	err := r.db.WithContext(ctx).
		Where("merchant_id = ?", merchantID).
		Order("evaluated_date DESC").
		Find(&results).Error
	return results, err
}

func (r *repository) FindLatestByMerchantID(ctx context.Context, merchantID uuid.UUID, limit int) ([]AIResult, error) {
	var results []AIResult
	err := r.db.WithContext(ctx).
		Where("merchant_id = ?", merchantID).
		Order("evaluated_date DESC").
		Limit(limit).
		Find(&results).Error
	return results, err
}
