from sqlalchemy import text

class AuthRepository:

    async def get_users(self, db):

        result = await db.execute(

            text("""

            SELECT

                Id,

                FirstName,

                LastName

            FROM Users

            """)

        )

        return result.mappings().all()