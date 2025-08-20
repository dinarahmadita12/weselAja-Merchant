package transaction

import (
	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

// RegisterRoutes menambahkan rute modul transaksi
func RegisterRoutes(router *gin.RouterGroup, service Service, db *gorm.DB) {
	handler := NewHandler(service, db)

	routes := router.Group("/transactions")
	{
		routes.POST("/webhook", handler.HandleWebhook)
	}
}
