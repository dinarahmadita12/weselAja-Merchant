package auth

import (
	"github.com/gin-gonic/gin"
)

// RegisterRoutes registers auth routes
func RegisterRoutes(router *gin.RouterGroup, service *Service) {
	handler := NewHandler(service)
	
	// Auth routes
	auth := router.Group("/auth")
	{
		auth.POST("/verify", handler.VerifyToken)
		auth.POST("/logout", handler.AuthMiddleware(), handler.Logout)
		auth.POST("/logout-all", handler.AuthMiddleware(), handler.LogoutAll)
	}
	
	// User profile routes
	user := router.Group("/user")
	{
		user.GET("/profile", handler.AuthMiddleware(), handler.GetProfile)
		user.PUT("/profile", handler.AuthMiddleware(), handler.UpdateProfile)
	}
	
	// Admin routes
	admin := router.Group("/admin")
	admin.Use(handler.AuthMiddleware())
	admin.Use(handler.AdminMiddleware())
	{
		admin.GET("/users/:id", handler.GetUserByID)
	}
}