package merchant

import (
	"github.com/google/uuid"
	"gorm.io/gorm"
)

// Repository defines the merchant repository interface
type Repository interface {
	Create(db *gorm.DB, merchant *Merchant) error
	Update(db *gorm.DB, merchant *Merchant) error
	FindByID(db *gorm.DB, id uuid.UUID) (*Merchant, error)
	FindByFirebaseID(db *gorm.DB, firebaseID string) (*Merchant, error)
	Delete(db *gorm.DB, id uuid.UUID) error
}

// repository is the concrete implementation of Repository
type repository struct{}

// NewRepository returns a new merchant repository
func NewRepository() Repository {
	return &repository{}
}

// Create inserts a new merchant into the database
func (r *repository) Create(db *gorm.DB, merchant *Merchant) error {
	return db.Create(merchant).Error
}

// Update updates an existing merchant
func (r *repository) Update(db *gorm.DB, merchant *Merchant) error {
	return db.Save(merchant).Error
}

// FindByID retrieves a merchant by its ID
func (r *repository) FindByID(db *gorm.DB, id uuid.UUID) (*Merchant, error) {
	var merchant Merchant
	if err := db.First(&merchant, "id = ?", id).Error; err != nil {
		return nil, err
	}
	return &merchant, nil
}

// FindByFirebaseID retrieves a merchant by Firebase UID
func (r *repository) FindByFirebaseID(db *gorm.DB, firebaseID string) (*Merchant, error) {
	var merchant Merchant
	if err := db.First(&merchant, "firebase_id = ?", firebaseID).Error; err != nil {
		return nil, err
	}
	return &merchant, nil
}

// Delete soft deletes a merchant
func (r *repository) Delete(db *gorm.DB, id uuid.UUID) error {
	return db.Delete(&Merchant{}, "id = ?", id).Error
}
