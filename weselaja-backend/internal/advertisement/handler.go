package advertisement

import (
	"net/http"
	"time"

	"github.com/gin-gonic/gin"
	"github.com/google/uuid"
	"gorm.io/gorm"
)

type Handler struct {
	service Service
	db      *gorm.DB
}

func NewHandler(service Service, db *gorm.DB) *Handler {
	return &Handler{service: service, db: db}
}

// CreateAdvertisement handles the creation of a new ad
func (h *Handler) CreateAdvertisement(c *gin.Context) {
	var input Advertisement
	if err := c.ShouldBindJSON(&input); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	input.CreatedAt = time.Now()
	input.UpdatedAt = time.Now()
	result, err := h.service.Create(c.Request.Context(), h.db, &input)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	c.JSON(http.StatusCreated, result)
}

// GetActiveAdsByRegion handles retrieval of active ads filtered by province, city, and category
func (h *Handler) GetActiveAdsByRegion(c *gin.Context) {
	province := c.Query("province")
	city := c.Query("city")
	category := c.Query("category")

	ads, err := h.service.GetActiveAdsByRegion(c.Request.Context(), h.db, province, city, category)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}
	c.JSON(http.StatusOK, ads)
}

// UpdateAdvertisement updates an existing ad
func (h *Handler) UpdateAdvertisement(c *gin.Context) {
	idStr := c.Param("id")
	id, err := uuid.Parse(idStr)
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid UUID"})
		return
	}

	var update Advertisement
	if err := c.ShouldBindJSON(&update); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": err.Error()})
		return
	}

	update.ID = id
	update.UpdatedAt = time.Now()

	result, err := h.service.Update(c.Request.Context(), h.db, &update)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}
	c.JSON(http.StatusOK, result)
}

// DeleteAdvertisement deletes an ad by ID
func (h *Handler) DeleteAdvertisement(c *gin.Context) {
	idStr := c.Param("id")
	id, err := uuid.Parse(idStr)
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "Invalid UUID"})
		return
	}

	err = h.service.Delete(c.Request.Context(), h.db, id)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}

	c.JSON(http.StatusOK, gin.H{"message": "Advertisement deleted successfully"})
}
