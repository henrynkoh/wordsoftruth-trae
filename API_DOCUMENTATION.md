# Words of Truth API Documentation

## API Format

This API follows the [JSON:API](https://jsonapi.org/) specification. All responses are formatted according to this standard.

## Authentication

All API requests require authentication using a token in the Authorization header.

```
Authorization: Bearer YOUR_TOKEN
```

For simplicity, this demo application uses the user ID as the token. In a production environment, you would use a more secure method like JWT.

## API Endpoints

### Requests

#### List Requests

```
GET /api/v1/requests
```

Returns a list of sermon requests. For admin users, this returns all requests. For regular users, this returns only their own requests.

**Response:**

```json
{
  "data": [
    {
      "id": "1",
      "type": "requests",
      "attributes": {
        "title": "Sermon on Faith",
        "description": "A sermon about faith in difficult times",
        "sourceUrl": "https://example.com/faith-reference",
        "status": "pending",
        "createdAt": "2023-07-13T21:50:23.000Z",
        "updatedAt": "2023-07-13T21:50:23.000Z"
      },
      "relationships": {
        "user": {
          "data": {
            "id": "1",
            "type": "users"
          }
        }
      }
    }
  ],
  "included": [
    {
      "id": "1",
      "type": "users",
      "attributes": {
        "name": "John Doe",
        "email": "john@example.com",
        "role": "viewer"
      }
    }
  ]
}
```

#### Get a Request

```
GET /api/v1/requests/:id
```

Returns a single sermon request. Admin users can access any request. Regular users can only access their own requests.

**Response:**

```json
{
  "data": {
    "id": "1",
    "type": "requests",
    "attributes": {
      "title": "Sermon on Faith",
      "description": "A sermon about faith in difficult times",
      "sourceUrl": "https://example.com/faith-reference",
      "status": "pending",
      "createdAt": "2023-07-13T21:50:23.000Z",
      "updatedAt": "2023-07-13T21:50:23.000Z"
    },
    "relationships": {
      "user": {
        "data": {
          "id": "1",
          "type": "users"
        }
      }
    }
  },
  "included": [
    {
      "id": "1",
      "type": "users",
      "attributes": {
        "name": "John Doe",
        "email": "john@example.com",
        "role": "viewer"
      }
    }
  ]
}
```

#### Create a Request

```
POST /api/v1/requests
```

**Request Body:**

```json
{
  "data": {
    "type": "requests",
    "attributes": {
      "title": "Sermon on Hope",
      "description": "A sermon about hope in difficult times",
      "sourceUrl": "https://example.com/hope-reference"
    }
  }
}
```

**Response:**

```json
{
  "data": {
    "id": "2",
    "type": "requests",
    "attributes": {
      "title": "Sermon on Hope",
      "description": "A sermon about hope in difficult times",
      "sourceUrl": "https://example.com/hope-reference",
      "status": "pending",
      "createdAt": "2023-07-13T21:50:23.000Z",
      "updatedAt": "2023-07-13T21:50:23.000Z"
    },
    "relationships": {
      "user": {
        "data": {
          "id": "1",
          "type": "users"
        }
      }
    }
  },
  "included": [
    {
      "id": "1",
      "type": "users",
      "attributes": {
        "name": "John Doe",
        "email": "john@example.com",
        "role": "viewer"
      }
    }
  ]
}
```

#### Update a Request

```
PUT /api/v1/requests/:id
```

**Request Body:**

```json
{
  "data": {
    "type": "requests",
    "id": "2",
    "attributes": {
      "title": "Updated Sermon on Hope",
      "description": "An updated sermon about hope in difficult times",
      "sourceUrl": "https://example.com/updated-hope-reference",
      "status": "approved"
    }
  }
}
```

**Response:**

```json
{
  "data": {
    "id": "2",
    "type": "requests",
    "attributes": {
      "title": "Updated Sermon on Hope",
      "description": "An updated sermon about hope in difficult times",
      "sourceUrl": "https://example.com/updated-hope-reference",
      "status": "approved",
      "createdAt": "2023-07-13T21:50:23.000Z",
      "updatedAt": "2023-07-13T21:50:23.000Z"
    },
    "relationships": {
      "user": {
        "data": {
          "id": "1",
          "type": "users"
        }
      }
    }
  },
  "included": [
    {
      "id": "1",
      "type": "users",
      "attributes": {
        "name": "John Doe",
        "email": "john@example.com",
        "role": "viewer"
      }
    }
  ]
}
```

### Error Responses

#### Unauthorized

```json
{
  "errors": [
    {
      "status": "401",
      "title": "Unauthorized",
      "detail": "You are not authorized to access this resource"
    }
  ]
}
```

#### Not Found

```json
{
  "errors": [
    {
      "status": "404",
      "title": "Not Found",
      "detail": "Resource not found"
    }
  ]
}
```

#### Validation Error

```json
{
  "errors": [
    {
      "status": "422",
      "title": "Validation Error",
      "detail": "Title can't be blank",
      "source": { "pointer": "/data/attributes/title" }
    },
    {
      "status": "422",
      "title": "Validation Error",
      "detail": "Source URL can't be blank",
      "source": { "pointer": "/data/attributes/sourceUrl" }
    }
  ]
}
```

## Testing the API

You can test the API using curl or any API client like Postman.

```bash
# List requests
curl -H "Authorization: Bearer 1" http://localhost:3000/api/v1/requests

# Get a request
curl -H "Authorization: Bearer 1" http://localhost:3000/api/v1/requests/1

# Create a request
curl -X POST \
  -H "Authorization: Bearer 1" \
  -H "Content-Type: application/vnd.api+json" \
  -H "Accept: application/vnd.api+json" \
  -d '{"data":{"type":"requests","attributes":{"title":"New Sermon","description":"Description","sourceUrl":"https://example.com"}}}' \
  http://localhost:3000/api/v1/requests

# Update a request
curl -X PUT \
  -H "Authorization: Bearer 1" \
  -H "Content-Type: application/vnd.api+json" \
  -H "Accept: application/vnd.api+json" \
  -d '{"data":{"type":"requests","id":"1","attributes":{"title":"Updated Sermon","status":"approved"}}}' \
  http://localhost:3000/api/v1/requests/1
```