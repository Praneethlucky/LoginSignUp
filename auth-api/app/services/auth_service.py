from app.repository.auth_repository import AuthRepository

repository = AuthRepository()

class AuthService:

    async def get_users(self, db):

        return await repository.get_users(db)