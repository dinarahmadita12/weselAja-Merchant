package auth

import (
	"context"
	"fmt"
	"time"

	"gorm.io/gorm"
	"firebase.google.com/go/v4/auth"
)

// Service handles authentication business logic
type Service struct {
	db          *gorm.DB
	firebaseApp *auth.Client
}

// NewService creates a new auth service instance
func NewService(db *gorm.DB) *Service {
	return &Service{
		db: db,
		// firebaseApp: initializeFirebase(), // Initialize Firebase client
	}
}

// VerifyFirebaseToken verifies Firebase ID token
func (s *Service) VerifyFirebaseToken(ctx context.Context, idToken string) (*auth.Token, error) {
	if s.firebaseApp == nil {
		return nil, fmt.Errorf("Firebase client not initialized")
	}
	
	token, err := s.firebaseApp.VerifyIDToken(ctx, idToken)
	if err != nil {
		return nil, fmt.Errorf("failed to verify Firebase token: %w", err)
	}
	
	return token, nil
}

// GetOrCreateUserFromFirebase gets or creates user from Firebase token
func (s *Service) GetOrCreateUserFromFirebase(ctx context.Context, token *auth.Token) (*User, error) {
	var user User
	
	// Try to find existing user by Firebase UID
	if err := s.db.Where("uid = ?", token.UID).First(&user).Error; err != nil {
		if err == gorm.ErrRecordNotFound {
			// Create new user if not found
			user = User{
				UID:         token.UID,
				Email:       token.Claims["email"].(string),
				Name:        getStringFromClaims(token.Claims, "name", ""),
				PhoneNumber: getStringFromClaims(token.Claims, "phone_number", ""),
				Role:        "user",
				IsActive:    true,
			}
			
			if err := s.db.Create(&user).Error; err != nil {
				return nil, fmt.Errorf("failed to create user: %w", err)
			}
		} else {
			return nil, fmt.Errorf("failed to query user: %w", err)
		}
	}
	
	return &user, nil
}

// GetUserByID retrieves user by ID
func (s *Service) GetUserByID(userID uint) (*User, error) {
	var user User
	if err := s.db.First(&user, userID).Error; err != nil {
		if err == gorm.ErrRecordNotFound {
			return nil, fmt.Errorf("user not found")
		}
		return nil, fmt.Errorf("failed to get user: %w", err)
	}
	return &user, nil
}

// GetUserByUID retrieves user by Firebase UID
func (s *Service) GetUserByUID(uid string) (*User, error) {
	var user User
	if err := s.db.Where("uid = ?", uid).First(&user).Error; err != nil {
		if err == gorm.ErrRecordNotFound {
			return nil, fmt.Errorf("user not found")
		}
		return nil, fmt.Errorf("failed to get user: %w", err)
	}
	return &user, nil
}

// GetUserByEmail retrieves user by email
func (s *Service) GetUserByEmail(email string) (*User, error) {
	var user User
	if err := s.db.Where("email = ?", email).First(&user).Error; err != nil {
		if err == gorm.ErrRecordNotFound {
			return nil, fmt.Errorf("user not found")
		}
		return nil, fmt.Errorf("failed to get user: %w", err)
	}
	return &user, nil
}

// UpdateUser updates user information
func (s *Service) UpdateUser(userID uint, updates map[string]interface{}) (*User, error) {
	var user User
	if err := s.db.First(&user, userID).Error; err != nil {
		return nil, fmt.Errorf("user not found")
	}
	
	if err := s.db.Model(&user).Updates(updates).Error; err != nil {
		return nil, fmt.Errorf("failed to update user: %w", err)
	}
	
	return &user, nil
}

// CreateUserSession creates a new user session
func (s *Service) CreateUserSession(userID uint, token string, expiresAt time.Time) (*UserSession, error) {
	session := UserSession{
		UserID:    userID,
		Token:     token,
		ExpiresAt: expiresAt,
		IsActive:  true,
	}
	
	if err := s.db.Create(&session).Error; err != nil {
		return nil, fmt.Errorf("failed to create session: %w", err)
	}
	
	return &session, nil
}

// GetActiveSession retrieves active session by token
func (s *Service) GetActiveSession(token string) (*UserSession, error) {
	var session UserSession
	if err := s.db.Preload("User").Where("token = ? AND is_active = ? AND expires_at > ?", 
		token, true, time.Now()).First(&session).Error; err != nil {
		if err == gorm.ErrRecordNotFound {
			return nil, fmt.Errorf("session not found or expired")
		}
		return nil, fmt.Errorf("failed to get session: %w", err)
	}
	return &session, nil
}

// RevokeSession revokes a user session
func (s *Service) RevokeSession(token string) error {
	if err := s.db.Model(&UserSession{}).Where("token = ?", token).Update("is_active", false).Error; err != nil {
		return fmt.Errorf("failed to revoke session: %w", err)
	}
	return nil
}

// RevokeAllUserSessions revokes all sessions for a user
func (s *Service) RevokeAllUserSessions(userID uint) error {
	if err := s.db.Model(&UserSession{}).Where("user_id = ?", userID).Update("is_active", false).Error; err != nil {
		return fmt.Errorf("failed to revoke user sessions: %w", err)
	}
	return nil
}

// CleanupExpiredSessions removes expired sessions
func (s *Service) CleanupExpiredSessions() error {
	if err := s.db.Where("expires_at < ?", time.Now()).Delete(&UserSession{}).Error; err != nil {
		return fmt.Errorf("failed to cleanup expired sessions: %w", err)
	}
	return nil
}

// Helper function to safely get string from Firebase claims
func getStringFromClaims(claims map[string]interface{}, key, defaultValue string) string {
	if value, ok := claims[key].(string); ok {
		return value
	}
	return defaultValue
}