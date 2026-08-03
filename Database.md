# Databases
1. User Management

## User Management
1. User Details - Id, First Name, Last Name,  DOB, Pincode, City, State, Country, Created Date, Updated Date .
2. Login - Id, Mobile Number, Email, Password, USD.Id, Email Verified, Mobile Verified.
3. OTP - Id, L.ID, OTP, Generate timestamp, Expiration Date Timestamp, Device Name.
4. Tokens - Id, L.ID, Device, Token, CreatedAt, ExpiresAt, IsRevoked
5. Logs - LogId, UserId, Description, CreatedDate


``bash
python -m uvicorn main:app --reload
``