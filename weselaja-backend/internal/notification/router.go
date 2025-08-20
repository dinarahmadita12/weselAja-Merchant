package notification

import (
	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)
// RegisterRoutes registers the notification routes to the main router
func RegisterRoutes(router *gin.RouterGroup, service Service, db *gorm.DB) {
	handler := NewHandler(service, db)

	routes := router.Group("/notifications")
	{
		routes.POST("", handler.CreateNotification) // Create a new notification
		routes.GET("/:id", handler.GetNotificationByID) // Get a notification by ID
		routes.GET("/merchant/:merchant_id", handler.GetNotificationsByMerchant) // Get all notifications for a merchant
		routes.PATCH("/:id/read", handler.MarkNotificationAsRead) // Mark a notification as read
		routes.DELETE("/:id", handler.DeleteNotification) // Delete a notification
	}
}
