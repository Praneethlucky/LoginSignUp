from sqlalchemy.ext.asyncio import create_async_engine
from sqlalchemy.ext.asyncio import async_sessionmaker
from sqlalchemy.orm import declarative_base

DATABASE_URL = (
    "mssql+aioodbc://@PRANEETH\\SQLEXPRESS/UserManagementDb"
    "?driver=ODBC+Driver+18+for+SQL+Server"
    "&trusted_connection=yes"
    "&TrustServerCertificate=yes"
)

engine = create_async_engine(

    DATABASE_URL,

    echo=True,

    pool_size=10,

    max_overflow=20,

    future=True

)

SessionLocal = async_sessionmaker(

    bind=engine,

    expire_on_commit=False

)

Base = declarative_base()


async def get_db():

    async with SessionLocal() as session:

        yield session