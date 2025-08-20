package merchant

import (
	"time"

	"github.com/google/uuid"
	"github.com/dindajoycehana/weselaja-backend/internal/transaction"
	"github.com/dindajoycehana/weselaja-backend/internal/notification"
	"github.com/dindajoycehana/weselaja-backend/internal/airesult"
	"github.com/dindajoycehana/weselaja-backend/internal/merchant_ads"
)

// Merchant represents a merchant/business in the system
type Merchant struct {
	ID             uuid.UUID      `json:"id" gorm:"type:uuid;default:gen_random_uuid();primaryKey"`
	FirebaseID     string         `json:"firebase_id" gorm:"type:varchar;not null"`
	OwnerName      string         `json:"owner_name" gorm:"type:varchar;not null"`
	Email          string         `json:"email" gorm:"type:varchar;not null"`
	Phone          string         `json:"phone" gorm:"type:varchar;not null"`
	MerchantName   string         `json:"merchant_name" gorm:"type:varchar;not null"`
	BusinessCategory string       `json:"business_category" gorm:"type:varchar;not null"`
	OpenTime       *time.Time     `json:"open_time"`
	CloseTime      *time.Time     `json:"close_time"`
	Address        string         `json:"address" gorm:"type:text"`
	Province       string         `json:"province" gorm:"type:varchar"`
	City           string         `json:"city" gorm:"type:varchar"`
	MapsURL        string         `json:"maps_url" gorm:"type:text"`
	QRISMID        string         `json:"qris_mmid" gorm:"type:varchar"`
	QRISImageURL   string         `json:"qris_image_url" gorm:"type:varchar"`
	CreatedAt      time.Time      `json:"created_at"`
	CreatedBy      string         `json:"created_by" gorm:"type:varchar"`
	UpdatedAt      time.Time      `json:"updated_at"`
	UpdatedBy      string         `json:"updated_by" gorm:"type:varchar"`

	// Relasi One-to-Many
	Transactions []transaction.Transaction `json:"transactions,omitempty" gorm:"foreignKey:MerchantID"`
	Notifications []notification.Notification `json:"notifications,omitempty" gorm:"foreignKey:MerchantID"`
	AIResults []airesult.AIResult `json:"ai_results,omitempty" gorm:"foreignKey:MerchantID"`

	// Relasi Many-to-Many (via merchant_ads)
	MerchantAds []merchant_ads.MerchantAd `json:"merchant_ads,omitempty" gorm:"foreignKey:MerchantID"`
}

// TableName specifies the table name for Merchant model
func (Merchant) TableName() string {
	return "merchants"
}
