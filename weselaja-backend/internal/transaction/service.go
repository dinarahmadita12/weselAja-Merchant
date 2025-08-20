package transaction

import (
	"context"
	"encoding/json"
	"fmt"
	"time"

	"gorm.io/gorm"
)

// Service interface
type Service interface {
	HandleWebhook(ctx context.Context, db *gorm.DB, payload WebhookPayload) error
}

// service implementasi dari interface
type service struct {
	repo Repository
}

// NewService buat service baru
func NewService(repo Repository) Service {
	return &service{repo: repo}
}

// HandleWebhook proses payload dari webhook
func (s *service) HandleWebhook(ctx context.Context, db *gorm.DB, payload WebhookPayload) error {
	// Cek apakah transaksi dengan invoice sama sudah pernah diproses (optional)
	existing, err := s.repo.FindByInvoice(db, payload.Order.InvoiceNumber)
	if err != nil {
		return err
	}
	if existing != nil {
		return fmt.Errorf("transaction with invoice %s already exists", payload.Order.InvoiceNumber)
	}

	// Simpan raw JSON sebagai backup log
	rawData, _ := json.Marshal(payload)

	// Mapping payload ke entitas Transaction
	tx := &Transaction{
		InvoiceNumber:     payload.Order.InvoiceNumber,
		Amount:            payload.Order.Amount,
		Status:            Status(payload.Transaction.Status),
		TransactionDate:   payload.Transaction.Date,
		WebhookReceivedAt: time.Now(),

		ServiceID:         payload.Service.ID,
		ServiceName:       payload.Service.Name,
		AcquirerID:        payload.Acquirer.ID,
		AcquirerName:      payload.Acquirer.Name,
		ChannelID:         payload.Channel.ID,
		ChannelName:       payload.Channel.Name,

		CustomerName:      payload.Customer.Name,
		CustomerEmail:     payload.Customer.Email,
		CustomerPhone:     payload.Customer.Phone,

		EpayAccountID:     payload.EmoneyPayment.AccountID,
		EpayApprovalCode:  payload.EmoneyPayment.ApprovalCode,

		RawWebhookData:    string(rawData),
	}

	// Simpan ke database
	return s.repo.Create(db, tx)
}
 