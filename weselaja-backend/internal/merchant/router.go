package merchant

import (
	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

func RegisterRoutes(router *gin.RouterGroup, service Service, db *gorm.DB) {
	handler := NewHandler(service, db)

	routes := router.Group("/merchants")
	{
		routes.POST("", handler.CreateMerchant)
		routes.GET("/:id", handler.GetMerchantByID)
		routes.PUT("/:id", handler.UpdateMerchant)
	}
}
