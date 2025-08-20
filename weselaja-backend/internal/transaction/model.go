package transaction

import (
	"time"

	"github.com/google/uuid"
)

type Status string

const (
	StatusPending   Status = "PENDING"
	StatusSuccess   Status = "SUCCESS"
	StatusFailed    Status = "FAILED"
	StatusCancelled Status = "CANCELLED"
)

// Transaction mewakili data transaksi QRIS yang disimpan di database
type Transaction struct {
	ID                uuid.UUID `gorm:"type:uuid;default:gen_random_uuid();primaryKey" json:"id"`
	MerchantID        uuid.UUID `gorm:"type:uuid;not null" json:"merchant_id"`

	InvoiceNumber     string    `gorm:"type:varchar(100);not null" json:"invoice_number"`
	Amount            float64   `gorm:"type:decimal(20,2);not null" json:"amount"`
	Status            Status    `gorm:"type:varchar(20);not null" json:"status"`

	ServiceID         string    `gorm:"type:varchar(100)" json:"service_id"`
	ServiceName       string    `gorm:"type:varchar(100)" json:"service_name"`
	AcquirerID        string    `gorm:"type:varchar(100)" json:"acquirer_id"`
	AcquirerName      string    `gorm:"type:varchar(100)" json:"acquirer_name"`
	ChannelID         string    `gorm:"type:varchar(100)" json:"channel_id"`
	ChannelName       string    `gorm:"type:varchar(100)" json:"channel_name"`

	CustomerName      string    `gorm:"type:varchar(100)" json:"customer_name"`
	CustomerEmail     string    `gorm:"type:varchar(100)" json:"customer_email"`
	CustomerPhone     string    `gorm:"type:varchar(20)" json:"customer_phone"`

	EpayAccountID     string    `gorm:"type:varchar(100)" json:"epay_account_id"`
	EpayApprovalCode  string    `gorm:"type:varchar(100)" json:"epay_approval_code"`

	TransactionDate   time.Time `json:"transaction_date"`
	WebhookReceivedAt time.Time `json:"webhook_received_at"`
	RawWebhookData    string    `gorm:"type:text" json:"raw_webhook_data"`

	CreatedAt         time.Time `json:"created_at"`
	UpdatedAt         time.Time `json:"updated_at"`
}

// TableName memastikan nama tabelnya `transactions`
func (Transaction) TableName() string {
	return "transactions"
}

// WebhookPayload mewakili struktur JSON dari DOKU QRIS webhook
type WebhookPayload struct {
	Service struct {
		ID   string `json:"id"`
		Name string `json:"name"`
	} `json:"service"`

	Acquirer struct {
		ID   string `json:"id"`
		Name string `json:"name"`
	} `json:"acquirer"`

	Channel struct {
		ID   string `json:"id"`
		Name string `json:"name"`
	} `json:"channel"`

	Customer struct {
		Name  string `json:"name"`
		Email string `json:"email"`
		Phone string `json:"phone"`
	} `json:"customer"`

	Order struct {
		InvoiceNumber string  `json:"invoice_number"`
		Amount        float64 `json:"amount"`
	} `json:"order"`

	EmoneyPayment struct {
		AccountID    string `json:"account_id"`
		ApprovalCode string `json:"approval_code"`
	} `json:"emoney_payment"`

	Transaction struct {
		Status string    `json:"status"`
		Date   time.Time `json:"date"`
	} `json:"transaction"`
}
