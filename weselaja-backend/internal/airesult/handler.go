package airesult

import (
	"net/http"
	"strconv"

	"github.com/gin-gonic/gin"
	"github.com/google/uuid"
)

type Handler struct {
	service Service
}

func NewHandler(service Service) *Handler {
	return &Handler{service: service}
}

// POST /ai-results
func (h *Handler) CreateAIResult(c *gin.Context) {
	var input AIResult
	if err := c.ShouldBindJSON(&input); err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "invalid input: " + err.Error()})
		return
	}

	// ID tidak perlu di-set manual, karena pakai default gen_random_uuid()
	if err := h.service.CreateAIResult(c.Request.Context(), &input); err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "failed to create AI result"})
		return
	}

	c.JSON(http.StatusCreated, input)
}

// GET /ai-results/:id
func (h *Handler) GetAIResultByID(c *gin.Context) {
	idParam := c.Param("id")
	id, err := uuid.Parse(idParam)
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "invalid UUID"})
		return
	}

	result, err := h.service.GetAIResultByID(c.Request.Context(), id)
	if err != nil {
		c.JSON(http.StatusNotFound, gin.H{"error": "AI result not found"})
		return
	}

	c.JSON(http.StatusOK, result)
}

// GET /ai-results/merchant/:merchant_id
func (h *Handler) GetAIResultsByMerchant(c *gin.Context) {
	merchantIDParam := c.Param("merchant_id")
	merchantID, err := uuid.Parse(merchantIDParam)
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "invalid merchant UUID"})
		return
	}

	results, err := h.service.GetAIResultsByMerchant(c.Request.Context(), merchantID)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "failed to retrieve AI results"})
		return
	}

	c.JSON(http.StatusOK, results)
}

// GET /ai-results/merchant/:merchant_id/latest?limit=3
func (h *Handler) GetLatestAIResults(c *gin.Context) {
	merchantIDParam := c.Param("merchant_id")
	merchantID, err := uuid.Parse(merchantIDParam)
	if err != nil {
		c.JSON(http.StatusBadRequest, gin.H{"error": "invalid merchant UUID"})
		return
	}

	limitStr := c.DefaultQuery("limit", "3")
	limit, err := strconv.Atoi(limitStr)
	if err != nil || limit <= 0 {
		c.JSON(http.StatusBadRequest, gin.H{"error": "invalid limit value"})
		return
	}

	results, err := h.service.GetLatestAIResults(c.Request.Context(), merchantID, limit)
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": "failed to retrieve latest AI results"})
		return
	}

	c.JSON(http.StatusOK, results)
}
