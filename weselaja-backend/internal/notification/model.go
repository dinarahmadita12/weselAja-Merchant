package notification

import (
	"time"

	"github.com/google/uuid"
	"gorm.io/datatypes"
)

// NotificationType enum
type NotificationType string

const (
	NotificationPaymentReceived NotificationType = "PAYMENT_RECEIVED"
	NotificationAnomaly         NotificationType = "ANOMALY"
	NotificationSalesDrop       NotificationType = "SALES_DROP"
	NotificationAds             NotificationType = "ADS"
)

// Notification represents a system notification related to a merchant
type Notification struct {
	ID           uuid.UUID       `json:"id" gorm:"type:uuid;default:gen_random_uuid();primaryKey"`
	MerchantID   uuid.UUID       `json:"merchant_id" gorm:"type:uuid;not null"`
	TransactionID *uuid.UUID     `json:"transaction_id" gorm:"type:uuid"`        // Nullable
	AIResultID   *uuid.UUID      `json:"ai_result_id" gorm:"type:uuid"`         // Nullable
	Type         NotificationType `json:"type" gorm:"type:varchar;not null"`
	Title        string          `json:"title" gorm:"type:varchar"`
	Message      string          `json:"message" gorm:"type:text"`
	IsRead       bool            `json:"is_read" gorm:"default:false"`
	Acknowledge  bool            `json:"acknowledge" gorm:"default:false"`
	Metadata     datatypes.JSON  `json:"metadata" gorm:"type:jsonb"`
	CreatedAt    time.Time       `json:"created_at"`
}

// TableName overrides the default table name
func (Notification) TableName() string {
	return "notifications"
}
