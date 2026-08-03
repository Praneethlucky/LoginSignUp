import logging
from typing import List, Dict
import models.response_models

import requests


logger = logging.getLogger(__name__)


class PostalCodeClientException(Exception):
    """Custom exception for Postal API failures."""
    pass


class PostalCodeClient:
    BASE_URL = "https://api.postalpincode.in/pincode"

    def __init__(self, timeout: int = 5):
        self.timeout = timeout

        self.session = requests.Session()
        self.session.headers.update({
            "Accept": "application/json",
            "User-Agent": "PostalCodeClient/1.0"
        })

    def get_postal_information(self, pincode: str) -> List[Dict]:
        """
        Fetch postal information using Indian PIN code.

        Args:
            pincode: 6 digit Indian PIN code

        Returns:
            List of post office details

        Raises:
            PostalCodeClientException
        """

        if not pincode.isdigit() or len(pincode) != 6:
            raise PostalCodeClientException(
                "Invalid pincode. Expected 6 digit numeric value."
            )

        url = f"{self.BASE_URL}/{pincode}"

        try:
            logger.info("Calling Postal API for pincode=%s", pincode)

            response = self.session.get(
                url,
                timeout=self.timeout
            )

            response.raise_for_status()

            payload = response.json()

            if not payload:
                raise PostalCodeClientException(
                    "Empty response received from API"
                )

            result = payload[0]

            if result.get("Status") != "Success":
                raise PostalCodeClientException(
                    result.get("Message", "Postal code not found")
                )

            return result.get("PostOffice", [])

        except requests.Timeout:
            raise PostalCodeClientException(
                "Postal API timeout"
            )

        except requests.RequestException as ex:
            raise PostalCodeClientException(
                f"API communication error: {str(ex)}"
            )


if __name__ == "__main__":

    logging.basicConfig(
        level=logging.INFO
    )

    client = PostalCodeClient()

    try:
        offices = client.get_postal_information("500055")

        for office in offices:
            PostalCodeDetails = Post(name = office.get("Name"), )
            
            break

    except PostalCodeClientException as error:
        print(f"Error: {error}")