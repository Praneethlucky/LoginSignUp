from dataclasses import dataclass
from typing import Optional


@dataclass
class PostalCode:
    name: str
    district: Optional[str] = None
    state: Optional[str] = None
    country: Optional[str] = None

@dataclass
class PostalCodeResponse:
    status: str
    message: str
    postal_code: PostalCode