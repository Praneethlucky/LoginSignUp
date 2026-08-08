from sqlalchemy.ext.asyncio import create_async_engine
from sqlalchemy.ext.asyncio import async_sessionmaker
from sqlalchemy.orm import declarative_base
from urllib.parse import quote_plus

DB_SERVER = "db62973.public.databaseasp.net"
DB_NAME = "db62973"
DB_USER = "db62973"
DB_PASSWORD = "7Rj#Nr@4f=3G"

DATABASE_URL = (
    f"mssql+aioodbc://{quote_plus(DB_USER)}:{quote_plus(DB_PASSWORD)}"
    f"@{DB_SERVER}:1433/{DB_NAME}"
    "?driver=ODBC+Driver+18+for+SQL+Server"
    "&Encrypt=yes"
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