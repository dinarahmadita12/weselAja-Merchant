package middleware

import (
	"github.com/gin-gonic/gin"
	"github.com/dindajoycehana/weselaja-backend/config"
)

// CORS middleware for handling Cross-Origin Resource Sharing
func CORS() gin.HandlerFunc {
	return func(c *gin.Context) {
		// Set CORS headers
		c.Header("Access-Control-Allow-Origin", "*")
		c.Header("Access-Control-Allow-Methods", "GET, POST, PUT, DELETE, OPTIONS")
		c.Header("Access-Control-Allow-Headers", "Origin, Content-Type, Content-Length, Accept-Encoding, X-CSRF-Token, Authorization, accept, origin, Cache-Control, X-Requested-With")
		c.Header("Access-Control-Allow-Credentials", "true")

		// Handle preflight requests
		if c.Request.Method == "OPTIONS" {
			c.AbortWithStatus(204)
			return
		}

		// In production, you might want to restrict origins
		if config.GetEnv("APP_ENV") == "production" {
			// Example: restrict to specific origins
			// allowedOrigins := []string{"https://yourdomain.com", "https://app.yourdomain.com"}
			// origin := c.Request.Header.Get("Origin")
			// if !contains(allowedOrigins, origin) {
			//     c.AbortWithStatus(403)
			//     return
			// }
		}

		c.Next()
	}
}

// Helper function to check if slice contains string
func contains(slice []string, item string) bool {
	for _, s := range slice {
		if s == item {
			return true
		}
	}
	return false
}