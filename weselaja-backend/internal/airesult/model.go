package airesult

import (
	"time"

	"github.com/google/uuid"
	"github.com/dindajoycehana/weselaja-backend/internal/merchant"
	"github.com/dindajoycehana/weselaja-backend/internal/transaction"
)

type AIResult struct {
	ID              uuid.UUID  `gorm:"type:uuid;default:gen_random_uuid();primaryKey" json:"id"`
	MerchantID      uuid.UUID  `gorm:"type:uuid;not null" json:"merchant_id"`
	TransactionID   *uuid.UUID `gorm:"type:uuid" json:"transaction_id,omitempty"`
	AnomalyType     string     `gorm:"type:varchar(20);not null" json:"anomaly_type"` // "ANOMALY", "SALES_DROP"
	Description     string     `gorm:"type:text" json:"description,omitempty"`
	ConfidenceScore float64    `gorm:"type:numeric" json:"confidence_score"`
	PredictedValue  float64    `gorm:"type:numeric" json:"predicted_value"`
	ActualValue     float64    `gorm:"type:numeric" json:"actual_value"`
	DropRate        float64    `gorm:"type:numeric" json:"drop_rate"`
	EvaluatedDate   time.Time  `gorm:"type:date" json:"evaluated_date"`
	CreatedAt       time.Time  `gorm:"autoCreateTime" json:"created_at"`

	// Relasi opsional (bisa di-preload)
	Merchant    *merchant.Merchant         `gorm:"foreignKey:MerchantID" json:"merchant,omitempty"`
	Transaction *transaction.Transaction   `gorm:"foreignKey:TransactionID" json:"transaction,omitempty"`
}
