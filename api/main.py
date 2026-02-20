from fastapi import FastAPI, HTTPException, status
from fastapi.middleware.cors import CORSMiddleware
from typing import List
from datetime import datetime
from contextlib import asynccontextmanager

from models import User, UserCreate, UserUpdate, UserResponse
from database import connect_to_mongo, close_mongo_connection, get_database
from bson import ObjectId


# Lifespan event handler for startup and shutdown
@asynccontextmanager
async def lifespan(app: FastAPI):
    # Startup: Connect to MongoDB
    await connect_to_mongo()
    yield
    # Shutdown: Close MongoDB connection
    await close_mongo_connection()


app = FastAPI(title="User Management API", lifespan=lifespan)

# CORS configuration
app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000", "http://localhost:5173"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.get("/")
async def root():
    return {"message": "User Management API"}


@app.get("/api/users", response_model=List[UserResponse])
async def get_users():
    """Get all users"""
    try:
        db = get_database()
        users_collection = db["users"]
        users = []
        cursor = users_collection.find()
        async for document in cursor:
            user = UserResponse(
                id=str(document["_id"]),
                firstName=document["firstName"],
                lastName=document["lastName"]
            )
            users.append(user)
        return users
    except Exception as e:
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Error fetching users: {str(e)}"
        )


@app.post("/api/users", response_model=UserResponse, status_code=status.HTTP_201_CREATED)
async def create_user(user: UserCreate):
    """Create a new user"""
    try:
        db = get_database()
        users_collection = db["users"]
        
        # Validate input
        first_name = user.firstName.strip()
        last_name = user.lastName.strip()
        
        if not first_name or not last_name:
            raise HTTPException(
                status_code=status.HTTP_422_UNPROCESSABLE_ENTITY,
                detail="First name and last name cannot be empty"
            )
        
        if len(first_name) > 50 or len(last_name) > 50:
            raise HTTPException(
                status_code=status.HTTP_422_UNPROCESSABLE_ENTITY,
                detail="First name and last name must be 50 characters or less"
            )
        
        # Create user document
        user_doc = {
            "firstName": first_name,
            "lastName": last_name,
            "createdAt": datetime.utcnow(),
            "updatedAt": datetime.utcnow()
        }
        
        result = await users_collection.insert_one(user_doc)
        
        return UserResponse(
            id=str(result.inserted_id),
            firstName=first_name,
            lastName=last_name
        )
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Error creating user: {str(e)}"
        )


@app.put("/api/users/{user_id}", response_model=UserResponse)
async def update_user(user_id: str, user: UserUpdate):
    """Update an existing user"""
    try:
        db = get_database()
        users_collection = db["users"]
        
        # Validate ObjectId
        if not ObjectId.is_valid(user_id):
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="User not found"
            )
        
        # Validate input
        first_name = user.firstName.strip()
        last_name = user.lastName.strip()
        
        if not first_name or not last_name:
            raise HTTPException(
                status_code=status.HTTP_422_UNPROCESSABLE_ENTITY,
                detail="First name and last name cannot be empty"
            )
        
        if len(first_name) > 50 or len(last_name) > 50:
            raise HTTPException(
                status_code=status.HTTP_422_UNPROCESSABLE_ENTITY,
                detail="First name and last name must be 50 characters or less"
            )
        
        # Update user
        update_data = {
            "firstName": first_name,
            "lastName": last_name,
            "updatedAt": datetime.utcnow()
        }
        
        result = await users_collection.update_one(
            {"_id": ObjectId(user_id)},
            {"$set": update_data}
        )
        
        if result.matched_count == 0:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="User not found"
            )
        
        return UserResponse(
            id=user_id,
            firstName=first_name,
            lastName=last_name
        )
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Error updating user: {str(e)}"
        )


@app.delete("/api/users/{user_id}")
async def delete_user(user_id: str):
    """Delete a user"""
    try:
        db = get_database()
        users_collection = db["users"]
        
        # Validate ObjectId
        if not ObjectId.is_valid(user_id):
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="User not found"
            )
        
        result = await users_collection.delete_one({"_id": ObjectId(user_id)})
        
        if result.deleted_count == 0:
            raise HTTPException(
                status_code=status.HTTP_404_NOT_FOUND,
                detail="User not found"
            )
        
        return {"message": "User deleted successfully"}
    except HTTPException:
        raise
    except Exception as e:
        raise HTTPException(
            status_code=status.HTTP_500_INTERNAL_SERVER_ERROR,
            detail=f"Error deleting user: {str(e)}"
        )


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
