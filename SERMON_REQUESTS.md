# Sermon Requests Feature

## Overview

The Sermon Requests feature allows users to request new sermons to be added to the Words of Truth platform. This document provides an overview of the feature, its implementation, and how to use it.

## Features

- Users can submit sermon requests with title, description, and source URL
- Admins can review, approve, reject, or mark requests as completed
- Requests are associated with the user who created them
- API endpoints for integration with external systems

## User Roles and Permissions

- **Viewers**: Can create and view their own requests
- **Editors**: Can create and view their own requests
- **Admins**: Can view, approve, reject, and mark as completed all requests

## Database Schema

The `requests` table has the following structure:

- `id`: Primary key
- `title`: String, required
- `description`: Text
- `source_url`: String, required
- `status`: String, one of: pending, approved, rejected, completed
- `user_id`: Foreign key to users table
- `created_at`: Timestamp
- `updated_at`: Timestamp

## Web Interface

### Requests Index

The requests index page (`/requests`) displays a list of sermon requests. For admin users, all requests are shown. For regular users, only their own requests are displayed.

### Request Details

The request details page (`/requests/:id`) shows the full details of a sermon request, including:

- Title
- Description
- Source URL
- Status
- Requestor information
- Creation and update timestamps

Admin users also have buttons to approve, reject, or mark the request as completed.

### Creating a Request

The new request page (`/requests/new`) provides a form for users to submit a new sermon request with the following fields:

- Title (required)
- Description
- Source URL (required)

### Editing a Request

The edit request page (`/requests/:id/edit`) allows users to modify their requests. Admin users can also change the status of a request.

## API

The API endpoints for sermon requests follow the JSON:API specification. See the [API Documentation](API_DOCUMENTATION.md) for details on how to use the API.

## Implementation Details

### Models

- `Request`: Represents a sermon request with validations and associations
- `User`: Associated with requests through a one-to-many relationship

### Controllers

- `RequestsController`: Handles web interface actions
- `Api::V1::RequestsController`: Handles API actions

### Views

- `app/views/requests/index.html.erb`: List of requests
- `app/views/requests/show.html.erb`: Request details
- `app/views/requests/new.html.erb`: Form for creating a request
- `app/views/requests/edit.html.erb`: Form for editing a request

## Testing

Tests for the Sermon Requests feature are located in:

- `test/models/request_test.rb`: Model tests
- `test/controllers/requests_controller_test.rb`: Web controller tests
- `test/controllers/api/v1/requests_controller_test.rb`: API controller tests
- `test/fixtures/requests.yml`: Test fixtures

## Future Enhancements

- Email notifications for status changes
- Ability to attach files to requests
- Integration with sermon creation workflow
- Search and filtering capabilities
- Pagination for large numbers of requests