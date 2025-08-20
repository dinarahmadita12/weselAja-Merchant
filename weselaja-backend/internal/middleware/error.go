package middleware

import (
	"log"
	"net/http"

	"github.com/gin-gonic/gin"
	"github.com/dindajoycehana/weselaja-backend/pkg/utils"
)

// ErrorHandler middleware for handling errors globally
func ErrorHandler() gin.HandlerFunc {
	return func(c *gin.Context) {
		defer func() {
			if err := recover(); err != nil {
				// Log the error
				log.Printf("Panic recovered: %v", err)
				
				// Return error response
				utils.ErrorResponse(c, http.StatusInternalServerError, "Internal server error")
				c.Abort()
			}
		}()

		// Process request
		c.Next()

		// Handle any errors that occurred during request processing
		if len(c.Errors) > 0 {
			err := c.Errors.Last()
			
			// Log the error
			log.Printf("Request error: %v", err.Error())
			
			// Check if response was already sent
			if c.Writer.Written() {
				return
			}

			// Determine error type and status code
			switch err.Type {
			case gin.ErrorTypeBind:
				utils.ErrorResponse(c, http.StatusBadRequest, "Invalid request format")
			case gin.ErrorTypePublic:
				utils.ErrorResponse(c, http.StatusInternalServerError, err.Error())
			default:
				utils.ErrorResponse(c, http.StatusInternalServerError, "Internal server error")
			}
		}
	}
}

// CustomError represents a custom error with status code
type CustomError struct {
	StatusCode int
	Message    string
}

// Error implements the error interface
func (e *CustomError) Error() string {
	return e.Message
}

// NewCustomError creates a new custom error
func NewCustomError(statusCode int, message string) *CustomError {
	return &CustomError{
		StatusCode: statusCode,
		Message:    message,
	}
}

// HandleCustomError handles custom errors in handlers
func HandleCustomError(c *gin.Context, err error) {
	if customErr, ok := err.(*CustomError); ok {
		utils.ErrorResponse(c, customErr.StatusCode, customErr.Message)
		return
	}
	
	// Handle other types of errors
	utils.ErrorResponse(c, http.StatusInternalServerError, "Internal server error")
}