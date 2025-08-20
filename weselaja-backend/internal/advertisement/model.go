package advertisement

import (
	"time"

	"github.com/google/uuid"
	"gorm.io/datatypes"
)

// Advertisement represents a targeted advertisement
type Advertisement struct {
	ID                 uuid.UUID      `json:"id" gorm:"type:uuid;default:gen_random_uuid();primaryKey"`
	ImageURL           string         `json:"image_url" gorm:"type:varchar"`
	RedirectURL        string         `json:"redirect_url" gorm:"type:varchar"`
	BusinessCategories datatypes.JSON `json:"business_categories" gorm:"type:jsonb"` // array of string
	TargetProvince     datatypes.JSON `json:"target_province" gorm:"type:jsonb"`     // array of string
	TargetCities       datatypes.JSON `json:"target_cities" gorm:"type:jsonb"`       // array of string
	StartDate          time.Time      `json:"start_date"`
	EndDate            time.Time      `json:"end_date"`
	IsActive           bool           `json:"is_active" gorm:"default:true"`
	CreatedAt          time.Time      `json:"created_at"`
	CreatedBy          string         `json:"created_by" gorm:"type:varchar"`
	UpdatedAt          time.Time      `json:"updated_at"`
	UpdatedBy          string         `json:"updated_by" gorm:"type:varchar"`
}

// TableName sets the table name
func (Advertisement) TableName() string {
	return "advertisements"
}
