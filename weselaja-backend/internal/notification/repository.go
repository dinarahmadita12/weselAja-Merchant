package notification

import (
	"errors"

	"gorm.io/gorm"
)

type Repository interface {
	Create(db *gorm.DB, notif *Notification) error
	FindByID(db *gorm.DB, id string) (*Notification, error)
	FindAllByMerchantID(db *gorm.DB, merchantID string) ([]Notification, error)
	MarkAsRead(db *gorm.DB, id string) error
	Delete(db *gorm.DB, id string) error
}

type repository struct{}

func NewRepository() Repository {
	return &repository{}
}

// Create inserts a new notification into the database
func (r *repository) Create(db *gorm.DB, notif *Notification) error {
	return db.Create(notif).Error
}

// FindByID retrieves a notification by its ID
func (r *repository) FindByID(db *gorm.DB, id string) (*Notification, error) {
	var notif Notification
	if err := db.First(&notif, "id = ?", id).Error; err != nil {
		if errors.Is(err, gorm.ErrRecordNotFound) {
			return nil, nil
		}
		return nil, err
	}
	return &notif, nil
}

// FindAllByMerchantID retrieves all notifications for a merchant
func (r *repository) FindAllByMerchantID(db *gorm.DB, merchantID string) ([]Notification, error) {
	var notifs []Notification
	if err := db.Where("merchant_id = ?", merchantID).Order("created_at DESC").Find(&notifs).Error; err != nil {
		return nil, err
	}
	return notifs, nil
}

// MarkAsRead sets the is_read field to true
func (r *repository) MarkAsRead(db *gorm.DB, id string) error {
	return db.Model(&Notification{}).Where("id = ?", id).Update("is_read", true).Error
}

// Delete removes a notification by ID
func (r *repository) Delete(db *gorm.DB, id string) error {
	return db.Delete(&Notification{}, "id = ?", id).Error
}
