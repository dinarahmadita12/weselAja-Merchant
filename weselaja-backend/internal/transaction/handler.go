package transaction

import (
	"net/http"

	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

type Handler struct {
	service Service
	db      *gorm.DB
}

// NewHandler membuat handler baru
func NewHandler(service Service, db *gorm.DB) *Handler {
	return &Handler{service: service, db: db}
}

// HandleWebhook menerima webhook dari DOKU
func (h *Handler) HandleWebhook(c *gin.Context) {
	var payload WebhookPayload

	// Bind JSON dari request ke struct
	if err := c.ShouldBindJSON(&payload); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid payload", "details": err.Error()})
		return
	}

	// Proses payload
	if err := h.service.HandleWebhook(c.Request.Context(), h.db, payload); err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to process webhook", "details": err.Error()})
		return
	}

	c.JSON(http.StatusOK, gin.H{"message": "Webhook processed successfully"})
}
