package config

import (
	"os"

	"github.com/joho/godotenv"
)

// LoadEnv loads environment variables from .env file
func LoadEnv() error {
	// Load .env file if it exists
	if err := godotenv.Load(); err != nil {
		// Don't return error if .env file doesn't exist in production
		if os.Getenv("APP_ENV") != "production" {
			return err
		}
	}
	return nil
}

// GetEnv gets environment variable with optional default value
func GetEnv(key string, defaultValue ...string) string {
	value := os.Getenv(key)
	if value == "" && len(defaultValue) > 0 {
		return defaultValue[0]
	}
	return value
}

// GetRequiredEnv gets required environment variable, panics if not found
func GetRequiredEnv(key string) string {
	value := os.Getenv(key)
	if value == "" {
		panic("Required environment variable not found: " + key)
	}
	return value
}

// DatabaseConfig holds database configuration
type DatabaseConfig struct {
	Host     string
	Port     string
	User     string
	Password string
	Name     string
}

// GetDatabaseConfig returns database configuration from environment
func GetDatabaseConfig() DatabaseConfig {
	return DatabaseConfig{
		Host:     GetEnv("DB_HOST", "localhost"),
		Port:     GetEnv("DB_PORT", "5432"),
		User:     GetEnv("DB_USER", "postgres"),
		Password: GetEnv("DB_PASSWORD", "XtraAman2025"),
		Name:     GetEnv("DB_NAME", "weselaja_db"),
	}
}

// FirebaseConfig holds Firebase configuration
type FirebaseConfig struct {
	ProjectID     string
	APIKey        string
	StorageBucket string
}

// GetFirebaseConfig returns Firebase configuration from environment
func GetFirebaseConfig() FirebaseConfig {
	return FirebaseConfig{
		ProjectID:     GetEnv("FIREBASE_PROJECT_ID", ""),
		APIKey:        GetEnv("FIREBASE_API_KEY", ""),
		StorageBucket: GetEnv("FIREBASE_STORAGE_BUCKET", ""),
	}
}