# PDF Upload & Extraction Backend

## Features
- Register/Login (JWT)
- Upload PDF (text extraction)
- Per-user limit (5)
- View & soft-delete uploads

## Setup
1. Clone repo
2. `npm install`
3. Set up `.env` with `MONGO_URI` and `JWT_SECRET` 
   - Example:
     ```
     MONGO_URI=mongodb://localhost:27017/pdf-backend-assignment
     JWT_SECRET=top-secret-889
     ```
   - Ensure MongoDB is running locally or update the URI accordingly.
4. `npm start`
5. Look at the `/curl-commands.sh` for example API calls.

## API Endpoints

| Method | Endpoint           | Desc           |
|--------|--------------------|----------------|
| POST   | /api/auth/signup   | Register       |
| POST   | /api/auth/login    | Login          |
| POST   | /api/pdfs/upload   | Upload PDF     |
| GET    | /api/pdfs          | List PDFs      |
| DELETE | /api/pdfs/:id      | Soft Delete    |

