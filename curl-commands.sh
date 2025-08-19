# Sign up
curl -X POST http://localhost:3000/api/auth/signup \
  -H "Content-Type: application/json" \
  -d '{"username": "sharanam", "password": "chotai@4567##"}'

# Login
curl -X POST http://localhost:3000/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username": "sharanam", "password": "chotai@4567##"}'

# {"token":"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOiI2OGE0NmQ1ZDc3ODc4NGQyMjdjNTJkMTMiLCJpYXQiOjE3NTU2MDYzNjUsImV4cCI6MTc1NTY5Mjc2NX0.diyWJ5iqdD5uHI2UCf9KtEdsF2xxKWUPFjF5F8UVZe8"}
# I am using this above shown token throughout my session, generate yours and replace ALL

# wget https://www.princexml.com/samples/icelandic/dictionary.pdf to download sample pdf file.
# wget https://www.princexml.com/samples/essay.pdf to download another sample pdf file.

# Upload PDF
curl -X POST http://localhost:3000/api/pdfs/upload \
    -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOiI2OGE0NmQ1ZDc3ODc4NGQyMjdjNTJkMTMiLCJpYXQiOjE3NTU2MDYzNjUsImV4cCI6MTc1NTY5Mjc2NX0.diyWJ5iqdD5uHI2UCf9KtEdsF2xxKWUPFjF5F8UVZe8" \
    -F "pdf=@dictionary.pdf"

# Upload another PDF
curl -X POST http://localhost:3000/api/pdfs/upload \
    -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOiI2OGE0NmQ1ZDc3ODc4NGQyMjdjNTJkMTMiLCJpYXQiOjE3NTU2MDYzNjUsImV4cCI6MTc1NTY5Mjc2NX0.diyWJ5iqdD5uHI2UCf9KtEdsF2xxKWUPFjF5F8UVZe8" \
    -F "pdf=@essay.pdf"

# Keep doing the same for 5 times to validate upload limit

# Now list PDFs
curl -X GET http://localhost:3000/api/pdfs \
  -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOiI2OGE0NmQ1ZDc3ODc4NGQyMjdjNTJkMTMiLCJpYXQiOjE3NTU2MDYzNjUsImV4cCI6MTc1NTY5Mjc2NX0.diyWJ5iqdD5uHI2UCf9KtEdsF2xxKWUPFjF5F8UVZe8"

# Mark pdf as deleted, get pdf id from the above command output
curl -X DELETE http://localhost:3000/api/pdfs/68a46e8562cdf7ec1af9eb91 \
    -H "Authorization: Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1aWQiOiI2OGE0NmQ1ZDc3ODc4NGQyMjdjNTJkMTMiLCJpYXQiOjE3NTU2MDYzNjUsImV4cCI6MTc1NTY5Mjc2NX0.diyWJ5iqdD5uHI2UCf9KtEdsF2xxKWUPFjF5F8UVZe8"