package notification

import (
	"net/http"

	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

type Handler struct {
	service Service
	db      *gorm.DB
}

func NewHandler(service Service, db *gorm.DB) *Handler {
	return &Handler{
		service: service,
		db:      db,
	}
}

// CreateNotification handles creating a new notification
func (h *Handler) CreateNotification(c *gin.Context) {
	var input Notification
	if err := c.ShouldBindJSON(&input); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	err := h.service.Create(c.Request.Context(), h.db, &input)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to create notification"})
		return
	}

	c.JSON(http.StatusCreated, gin.H{"message": "Notification created successfully"})
}

// GetNotificationByID handles retrieving notification by ID
func (h *Handler) GetNotificationByID(c *gin.Context) {
	id := c.Param("id")

	notif, err := h.service.GetByID(c.Request.Context(), h.db, id)
	if err != nil {
		c.JSON(http.StatusNotFound, gin.H{"error": "Notification not found"})
		return
	}

	c.JSON(http.StatusOK, notif)
}

// GetNotificationsByMerchant handles listing all notifications for a merchant
func (h *Handler) GetNotificationsByMerchant(c *gin.Context) {
	merchantID := c.Param("merchant_id")

	results, err := h.service.GetAllByMerchantID(c.Request.Context(), h.db, merchantID)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to get notifications"})
		return
	}

	c.JSON(http.StatusOK, results)
}

// MarkNotificationAsRead handles marking a notification as read
func (h *Handler) MarkNotificationAsRead(c *gin.Context) {
	id := c.Param("id")

	err := h.service.MarkAsRead(c.Request.Context(), h.db, id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to mark as read"})
		return
	}

	c.JSON(http.StatusOK, gin.H{"message": "Notification marked as read"})
}

// DeleteNotification handles deleting a notification
func (h *Handler) DeleteNotification(c *gin.Context) {
	id := c.Param("id")

	err := h.service.Delete(c.Request.Context(), h.db, id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "Failed to delete notification"})
		return
	}

	c.JSON(http.StatusOK, gin.H{"message": "Notification deleted"})
}
