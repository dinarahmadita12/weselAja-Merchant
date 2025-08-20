package auth

import (
	"net/http"
	"strconv"

	"github.com/gin-gonic/gin"
	"github.com/dindajoycehana/weselaja-backend/pkg/utils"
)

// Handler handles authentication HTTP requests
type Handler struct {
	service *Service
}

// NewHandler creates a new auth handler instance
func NewHandler(service *Service) *Handler {
	return &Handler{
		service: service,
	}
}

// VerifyToken verifies Firebase ID token
func (h *Handler) VerifyToken(c *gin.Context) {
	var req TokenValidationRequest
	if err := c.ShouldBindJSON(&req); err != nil {
		utils.ErrorResponse(c, http.StatusBadRequest, "Invalid request format")
		return
	}

	// Verify Firebase token
	token, err := h.service.VerifyFirebaseToken(c.Request.Context(), req.Token)
	if err != nil {
		utils.ErrorResponse(c, http.StatusUnauthorized, "Invalid token")
		return
	}

	// Get or create user from Firebase token
	user, err := h.service.GetOrCreateUserFromFirebase(c.Request.Context(), token)
	if err != nil {
		utils.ErrorResponse(c, http.StatusInternalServerError, "Failed to authenticate user")
		return
	}

	// Create response
	response := AuthResponse{
		User:      user,
		TokenType: "Bearer",
	}

	utils.SuccessResponse(c, http.StatusOK, "Token verified successfully", response)
}

// GetProfile retrieves user profile
func (h *Handler) GetProfile(c *gin.Context) {
	// Get user from context (set by auth middleware)
	userInterface, exists := c.Get("user")
	if !exists {
		utils.ErrorResponse(c, http.StatusUnauthorized, "User not authenticated")
		return
	}

	user, ok := userInterface.(*User)
	if !ok {
		utils.ErrorResponse(c, http.StatusInternalServerError, "Invalid user data")
		return
	}

	utils.SuccessResponse(c, http.StatusOK, "Profile retrieved successfully", user)
}

// UpdateProfile updates user profile
func (h *Handler) UpdateProfile(c *gin.Context) {
	// Get user from context
	userInterface, exists := c.Get("user")
	if !exists {
		utils.ErrorResponse(c, http.StatusUnauthorized, "User not authenticated")
		return
	}

	user, ok := userInterface.(*User)
	if !ok {
		utils.ErrorResponse(c, http.StatusInternalServerError, "Invalid user data")
		return
	}

	// Parse request body
	var updates map[string]interface{}
	if err := c.ShouldBindJSON(&updates); err != nil {
		utils.ErrorResponse(c, http.StatusBadRequest, "Invalid request format")
		return
	}

	// Remove sensitive fields that shouldn't be updated directly
	delete(updates, "id")
	delete(updates, "uid")
	delete(updates, "email")
	delete(updates, "role")
	delete(updates, "created_at")
	delete(updates, "updated_at")

	// Update user
	updatedUser, err := h.service.UpdateUser(user.ID, updates)
	if err != nil {
		utils.ErrorResponse(c, http.StatusInternalServerError, "Failed to update profile")
		return
	}

	utils.SuccessResponse(c, http.StatusOK, "Profile updated successfully", updatedUser)
}

// GetUserByID retrieves user by ID (admin only)
func (h *Handler) GetUserByID(c *gin.Context) {
	// Check if user is admin
	if !h.isAdmin(c) {
		utils.ErrorResponse(c, http.StatusForbidden, "Admin access required")
		return
	}

	// Get user ID from URL parameter
	userIDStr := c.Param("id")
	userID, err := strconv.ParseUint(userIDStr, 10, 32)
	if err != nil {
		utils.ErrorResponse(c, http.StatusBadRequest, "Invalid user ID")
		return
	}

	// Get user
	user, err := h.service.GetUserByID(uint(userID))
	if err != nil {
		utils.ErrorResponse(c, http.StatusNotFound, "User not found")
		return
	}

	utils.SuccessResponse(c, http.StatusOK, "User retrieved successfully", user)
}

// Logout revokes user session
func (h *Handler) Logout(c *gin.Context) {
	// Get authorization header
	authHeader := c.GetHeader("Authorization")
	if authHeader == "" {
		utils.ErrorResponse(c, http.StatusBadRequest, "Authorization header required")
		return
	}

	// Extract token (assuming Bearer token format)
	token := authHeader
	if len(authHeader) > 7 && authHeader[:7] == "Bearer " {
		token = authHeader[7:]
	}

	// Revoke session
	if err := h.service.RevokeSession(token); err != nil {
		utils.ErrorResponse(c, http.StatusInternalServerError, "Failed to logout")
		return
	}

	utils.SuccessResponse(c, http.StatusOK, "Logged out successfully", nil)
}

// LogoutAll revokes all user sessions
func (h *Handler) LogoutAll(c *gin.Context) {
	// Get user from context
	userInterface, exists := c.Get("user")
	if !exists {
		utils.ErrorResponse(c, http.StatusUnauthorized, "User not authenticated")
		return
	}

	user, ok := userInterface.(*User)
	if !ok {
		utils.ErrorResponse(c, http.StatusInternalServerError, "Invalid user data")
		return
	}

	// Revoke all sessions
	if err := h.service.RevokeAllUserSessions(user.ID); err != nil {
		utils.ErrorResponse(c, http.StatusInternalServerError, "Failed to logout from all devices")
		return
	}

	utils.SuccessResponse(c, http.StatusOK, "Logged out from all devices successfully", nil)
}

// Helper function to check if user is admin
func (h *Handler) isAdmin(c *gin.Context) bool {
	userInterface, exists := c.Get("user")
	if !exists {
		return false
	}

	user, ok := userInterface.(*User)
	if !ok {
		return false
	}

	return user.Role == "admin"
}

// AuthMiddleware middleware to authenticate requests
func (h *Handler) AuthMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {
		// Get authorization header
		authHeader := c.GetHeader("Authorization")
		if authHeader == "" {
			utils.ErrorResponse(c, http.StatusUnauthorized, "Authorization header required")
			c.Abort()
			return
		}

		// Extract token
		token := authHeader
		if len(authHeader) > 7 && authHeader[:7] == "Bearer " {
			token = authHeader[7:]
		}

		// Verify token with Firebase or get session
		// For now, we'll use session-based approach
		session, err := h.service.GetActiveSession(token)
		if err != nil {
			utils.ErrorResponse(c, http.StatusUnauthorized, "Invalid or expired token")
			c.Abort()
			return
		}

		// Set user in context
		c.Set("user", &session.User)
		c.Set("session", session)
		c.Next()
	}
}

// OptionalAuthMiddleware middleware for optional authentication
func (h *Handler) OptionalAuthMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {
		// Get authorization header
		authHeader := c.GetHeader("Authorization")
		if authHeader == "" {
			c.Next()
			return
		}

		// Extract token
		token := authHeader
		if len(authHeader) > 7 && authHeader[:7] == "Bearer " {
			token = authHeader[7:]
		}

		// Try to get session
		session, err := h.service.GetActiveSession(token)
		if err == nil {
			// Set user in context if valid
			c.Set("user", &session.User)
			c.Set("session", session)
		}

		c.Next()
	}
}

// AdminMiddleware middleware to check admin role
func (h *Handler) AdminMiddleware() gin.HandlerFunc {
	return func(c *gin.Context) {
		if !h.isAdmin(c) {
			utils.ErrorResponse(c, http.StatusForbidden, "Admin access required")
			c.Abort()
			return
		}
		c.Next()
	}
}