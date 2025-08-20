package auth

import (
	"time"

	"gorm.io/gorm"
)

// User represents a user in the system
type User struct {
	ID          uint           `json:"id" gorm:"primaryKey"`
	UID         string         `json:"uid" gorm:"uniqueIndex;not null"` // Firebase UID
	Email       string         `json:"email" gorm:"uniqueIndex;not null"`
	Name        string         `json:"name" gorm:"not null"`
	PhoneNumber string         `json:"phone_number" gorm:""`
	Role        string         `json:"role" gorm:"not null;default:'user'"` // user, admin, merchant
	IsActive    bool           `json:"is_active" gorm:"default:true"`
	CreatedAt   time.Time      `json:"created_at"`
	UpdatedAt   time.Time      `json:"updated_at"`
	DeletedAt   gorm.DeletedAt `json:"-" gorm:"index"`
}

// UserSession represents an active user session
type UserSession struct {
	ID        uint           `json:"id" gorm:"primaryKey"`
	UserID    uint           `json:"user_id" gorm:"not null"`
	User      User           `json:"user" gorm:"foreignKey:UserID"`
	Token     string         `json:"token" gorm:"uniqueIndex;not null"`
	ExpiresAt time.Time      `json:"expires_at" gorm:"not null"`
	IsActive  bool           `json:"is_active" gorm:"default:true"`
	CreatedAt time.Time      `json:"created_at"`
	UpdatedAt time.Time      `json:"updated_at"`
	DeletedAt gorm.DeletedAt `json:"-" gorm:"index"`
}

// LoginRequest represents a login request
type LoginRequest struct {
	Email    string `json:"email" binding:"required,email"`
	Password string `json:"password" binding:"required,min=6"`
}

// RegisterRequest represents a registration request
type RegisterRequest struct {
	Email       string `json:"email" binding:"required,email"`
	Name        string `json:"name" binding:"required,min=2"`
	PhoneNumber string `json:"phone_number" binding:"omitempty,min=10"`
	Password    string `json:"password" binding:"required,min=6"`
}

// TokenValidationRequest represents a Firebase token validation request
type TokenValidationRequest struct {
	Token string `json:"token" binding:"required"`
}

// AuthResponse represents an authentication response
type AuthResponse struct {
	User        *User  `json:"user"`
	AccessToken string `json:"access_token,omitempty"`
	TokenType   string `json:"token_type,omitempty"`
	ExpiresIn   int    `json:"expires_in,omitempty"`
}

// UserClaims represents JWT claims for user
type UserClaims struct {
	UserID uint   `json:"user_id"`
	Email  string `json:"email"`
	Role   string `json:"role"`
	UID    string `json:"uid"` // Firebase UID
}

// TableName specifies the table name for User model
func (User) TableName() string {
	return "users"
}

// TableName specifies the table name for UserSession model
func (UserSession) TableName() string {
	return "user_sessions"
}