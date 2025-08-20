package advertisement

import (
	"github.com/gin-gonic/gin"
	"gorm.io/gorm"
)

// RegisterRoutes registers advertisement routes
func RegisterRoutes(router *gin.RouterGroup, service Service, db *gorm.DB) {
	handler := NewHandler(service, db)

	routes := router.Group("/advertisements")
	{
		routes.POST("", handler.CreateAdvertisement) // Buat iklan baru
		routes.GET("/active", handler.GetActiveAdsByRegion) // Ambil iklan aktif berdasarkan wilayah dan kategori
		routes.PUT("/:id", handler.UpdateAdvertisement) // Update iklan
		routes.DELETE("/:id", handler.DeleteAdvertisement) // Hapus iklan
	}
}
