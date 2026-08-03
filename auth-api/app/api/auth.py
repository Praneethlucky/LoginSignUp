from fastapi import APIRouter
from fastapi import Depends

from sqlalchemy.ext.asyncio import AsyncSession

from app.database.connection import get_db

from app.services.auth_service import AuthService

router = APIRouter()

service = AuthService()


@router.get("/users")

async def get_users(

    db: AsyncSession = Depends(get_db)

):

    return await service.get_users(db)