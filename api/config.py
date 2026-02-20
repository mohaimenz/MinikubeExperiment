from pydantic_settings import BaseSettings
from typing import Optional


class Settings(BaseSettings):
    # MongoDB settings (individual components)
    MONGODB_HOST: str = "localhost"
    MONGODB_PORT: int = 27017
    MONGODB_USERNAME: Optional[str] = None
    MONGODB_PASSWORD: Optional[str] = None
    DATABASE_NAME: str = "user_management"
    
    # Or use full connection string (overrides above)
    MONGODB_URL: Optional[str] = None
    
    # API settings
    API_V1_STR: str = "/api"
    PROJECT_NAME: str = "User Management API"
    
    class Config:
        env_file = ".env"
        case_sensitive = True
    
    def get_mongodb_url(self) -> str:
        """Construct MongoDB URL with or without authentication"""
        # If full URL is provided, use it
        if self.MONGODB_URL:
            return self.MONGODB_URL
        
        # Otherwise, construct from components
        if self.MONGODB_USERNAME and self.MONGODB_PASSWORD:
            # With authentication
            return f"mongodb://{self.MONGODB_USERNAME}:{self.MONGODB_PASSWORD}@{self.MONGODB_HOST}:{self.MONGODB_PORT}"
        else:
            # Without authentication (local development)
            return f"mongodb://{self.MONGODB_HOST}:{self.MONGODB_PORT}"


settings = Settings()
