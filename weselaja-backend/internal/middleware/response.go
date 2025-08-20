package middleware

import (
	"fmt"
	"time"

	"github.com/gin-gonic/gin"
)

// ResponseFormatter middleware for formatting JSON responses
func ResponseFormatter() gin.HandlerFunc {
	return func(c *gin.Context) {
		// Add common headers
		c.Header("Content-Type", "application/json")
		c.Header("X-API-Version", "1.0")
		c.Header("X-Timestamp", time.Now().UTC().Format(time.RFC3339))
		
		// Process request
		c.Next()
	}
}

// RequestLogger middleware for logging requests
func RequestLogger() gin.HandlerFunc {
	return gin.LoggerWithFormatter(func(param gin.LogFormatterParams) string {
		return fmt.Sprintf("%s - [%s] \"%s %s %s %d %s \"%s\" %s\"\n",
			param.ClientIP,
			param.TimeStamp.Format(time.RFC1123),
			param.Method,
			param.Path,
			param.Request.Proto,
			param.StatusCode,
			param.Latency,
			param.Request.UserAgent(),
			param.ErrorMessage,
		)
	})
}