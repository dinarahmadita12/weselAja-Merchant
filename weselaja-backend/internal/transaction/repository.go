package transaction

import (
	"errors"

	"gorm.io/gorm"
)

// Repository interface
type Repository interface {
	Create(db *gorm.DB, tx *Transaction) error
	FindByInvoice(db *gorm.DB, invoice string) (*Transaction, error)
}

// repository struct
type repository struct{}

// NewRepository instantiates the repository
func NewRepository() Repository {
	return &repository{}
}

// Create inserts a new transaction record
func (r *repository) Create(db *gorm.DB, tx *Transaction) error {
	return db.Create(tx).Error
}

// FindByInvoiceNumber checks if a transaction with given invoice exists
func (r *repository) FindByInvoice(db *gorm.DB, invoice string) (*Transaction, error) {
	var tx Transaction
	err := db.Where("invoice_number = ?", invoice).First(&tx).Error
	if errors.Is(err, gorm.ErrRecordNotFound) {
		return nil, nil // invoice belum ada, boleh buat baru
	}
	return &tx, err
}
