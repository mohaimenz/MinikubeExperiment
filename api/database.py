from motor.motor_asyncio import AsyncIOMotorClient
from config import settings


class Database:
    client: AsyncIOMotorClient = None


db = Database()


async def connect_to_mongo():
    """Connect to MongoDB"""
    try:
        mongodb_url = settings.get_mongodb_url()
        db.client = AsyncIOMotorClient(mongodb_url)
        # Test the connection
        await db.client.admin.command('ping')
        
        # Mask password in output for security
        safe_url = mongodb_url
        if settings.MONGODB_PASSWORD:
            safe_url = mongodb_url.replace(settings.MONGODB_PASSWORD, "****")
        
        print(f"✓ Connected to MongoDB at {safe_url}")
        print(f"✓ Using database: {settings.DATABASE_NAME}")
    except Exception as e:
        print(f"✗ Error connecting to MongoDB: {e}")
        print(f"  Make sure MongoDB is running and credentials are correct")
        raise


async def close_mongo_connection():
    """Close MongoDB connection"""
    if db.client:
        db.client.close()
        print("✓ Closed MongoDB connection")


def get_database():
    """Get database instance (for route handlers)"""
    if db.client is None:
        raise Exception("Database not initialized. Call connect_to_mongo() first.")
    return db.client[settings.DATABASE_NAME]
