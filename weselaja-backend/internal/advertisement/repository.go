package advertisement

import (
	"gorm.io/gorm"
	"github.com/google/uuid"
)

// Repository defines the methods to interact with the advertisement table
type Repository interface {
	Create(db *gorm.DB, ad *Advertisement) error
	FindByID(db *gorm.DB, id uuid.UUID) (*Advertisement, error)
	FindActiveByRegion(db *gorm.DB, province string, city string, category string) ([]Advertisement, error)
	Update(db *gorm.DB, ad *Advertisement) error
	Delete(db *gorm.DB, id uuid.UUID) error
}

// repository is the concrete implementation of Repository
type repository struct{}

func NewRepository() Repository {
	return &repository{}
}

func (r *repository) Create(db *gorm.DB, ad *Advertisement) error {
	return db.Create(ad).Error
}

func (r *repository) FindByID(db *gorm.DB, id uuid.UUID) (*Advertisement, error) {
	var ad Advertisement
	if err := db.First(&ad, "id = ?", id).Error; err != nil {
		return nil, err
	}
	return &ad, nil
}

func (r *repository) FindActiveByRegion(db *gorm.DB, province string, city string, category string) ([]Advertisement, error) {
	var ads []Advertisement
	err := db.Where(
		"is_active = ? AND start_date <= CURRENT_DATE AND end_date >= CURRENT_DATE AND ? = ANY(target_province) AND ? = ANY(target_cities) AND ? = ANY(business_categories)",
		true, province, city, category,
	).Find(&ads).Error
	return ads, err
}

func (r *repository) Update(db *gorm.DB, ad *Advertisement) error {
	return db.Save(ad).Error
}

func (r *repository) Delete(db *gorm.DB, id uuid.UUID) error {
	return db.Delete(&Advertisement{}, "id = ?", id).Error
}
