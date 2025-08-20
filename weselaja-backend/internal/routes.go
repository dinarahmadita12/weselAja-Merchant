package internal

import (
	"github.com/gin-gonic/gin"
	"gorm.io/gorm"

	"github.com/dindajoycehana/weselaja-backend/internal/merchant"
	"github.com/dindajoycehana/weselaja-backend/internal/transaction"
	"github.com/dindajoycehana/weselaja-backend/internal/notification"
	"github.com/dindajoycehana/weselaja-backend/internal/advertisement"
	"github.com/dindajoycehana/weselaja-backend/internal/airesult"
)

func LoadRoutes(router *gin.RouterGroup, db *gorm.DB) {
	// MERCHANT
	merchantRepo := merchant.NewRepository()
	merchantService := merchant.NewService(merchantRepo)
	merchant.RegisterRoutes(router, merchantService, db)

	// TRANSACTION
	transactionRepo := transaction.NewRepository()
	transactionService := transaction.NewService(transactionRepo)
	transaction.RegisterRoutes(router, transactionService, db)

	// NOTIFICATION
	notificationRepo := notification.NewRepository()
	notificationService := notification.NewService(notificationRepo)
	notification.RegisterRoutes(router, notificationService, db)

	// ADVERTISEMENT
	adsRepo := advertisement.NewRepository()
	adsService := advertisement.NewService(adsRepo)
	advertisement.RegisterRoutes(router, adsService, db)

	// MODULE AI RESULT
	aiResultRepo := airesult.NewRepository(db)
	aiResultService := airesult.NewService(aiResultRepo)
	aiResultHandler := airesult.NewHandler(aiResultService)
	airesult.RegisterRoutes(router, aiResultHandler)
}
