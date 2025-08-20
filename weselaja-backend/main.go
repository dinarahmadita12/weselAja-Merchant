package main

import (
	"log"
	"net/http"

	"github.com/dindajoycehana/weselaja-backend/config"
	"github.com/dindajoycehana/weselaja-backend/internal"
	"github.com/dindajoycehana/weselaja-backend/internal/middleware"

	// Models for auto-migrate
	"github.com/dindajoycehana/weselaja-backend/internal/merchant"
	"github.com/dindajoycehana/weselaja-backend/internal/transaction"
	"github.com/dindajoycehana/weselaja-backend/internal/notification"
	"github.com/dindajoycehana/weselaja-backend/internal/advertisement"
	"github.com/dindajoycehana/weselaja-backend/internal/airesult"
	"github.com/gin-gonic/gin"
)

func main() {
	// Load environment variables
	if err := config.LoadEnv(); err != nil {
		log.Fatal("Failed to load environment variables:", err)
	}

	// Initialize database connection
	db, err := config.InitDB()
	if err != nil {
		log.Fatal("Failed to connect to database:", err)
	}
	log.Println("Database connection established")

	// Run auto migration
	if err := db.AutoMigrate(
		&merchant.Merchant{}, 
		&transaction.Transaction{}, 
		&notification.Notification{},		
		&advertisement.Advertisement{},
		&airesult.AIResult{},		
		); err != nil {
		log.Fatal("Failed to auto-migrate models", err)
	}
	log.Println("Auto migration completed for Merchant")

	// Set Gin mode based on environment
	if config.GetEnv("APP_ENV") == "production" {
		gin.SetMode(gin.ReleaseMode)
	}

	// Initialize Gin router
	router := gin.New()

	// Add middleware
	router.Use(gin.Logger())
	router.Use(gin.Recovery())
	router.Use(middleware.CORS())
	router.Use(middleware.ErrorHandler())

	// Health check endpoint
	router.GET("/health", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{
			"status":  "ok",
			"message": "WeselAja Backend is running",
		})
	})

	router.GET("/", func(c *gin.Context) {
		c.JSON(http.StatusOK, gin.H{
			"message": "Welcome to WeselAja Backend",
		})
	})

	// API v1 routes
	v1 := router.Group("/api/v1")
	{
		internal.LoadRoutes(v1, db)
	}

	// Start server
	port := config.GetEnv("APP_PORT")
	if port == "" {
		port = "8080"
	}


	log.Printf("Server starting on port %s", port)
	if err := router.Run(":" + port); err != nil {
		log.Fatal("Failed to start server:", err)
	}
}
