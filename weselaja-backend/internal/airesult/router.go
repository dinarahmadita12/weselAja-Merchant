package airesult

import (
	"github.com/gin-gonic/gin"
)

func RegisterRoutes(router *gin.RouterGroup, handler *Handler) {
	routes := router.Group("/ai-results")
	{
		routes.POST("/", handler.CreateAIResult)
		routes.GET("/:id", handler.GetAIResultByID)
		routes.GET("/merchant/:merchant_id", handler.GetAIResultsByMerchant)
		routes.GET("/merchant/:merchant_id/latest", handler.GetLatestAIResults)
	}
}
