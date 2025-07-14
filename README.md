# Words of Truth

Words of Truth is a sermon management platform that allows users to browse, search, and request sermons. The application provides a web interface and API for managing sermons, videos, and related content.

## Features

- Sermon management
- Video processing and hosting
- User authentication and authorization
- Sermon requests
- API for integration with external systems

## Technology Stack

- Ruby on Rails 8.0.2
- PostgreSQL
- Tailwind CSS
- Hotwire (Turbo and Stimulus)
- Active Model Serializers (JSON:API)

## Setup

### Prerequisites

- Ruby 3.2.0 or higher
- PostgreSQL 14 or higher
- Node.js and Yarn

### Installation

1. Clone the repository
   ```bash
   git clone https://github.com/yourusername/wordsoftruth.git
   cd wordsoftruth
   ```

2. Install dependencies
   ```bash
   bundle install
   yarn install
   ```

3. Set up the database
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed
   ```

4. Start the server
   ```bash
   rails server
   ```

5. Visit http://localhost:3000 in your browser

## User Roles

- **Admin**: Full access to all features
- **Editor**: Can create and edit sermons, videos, and other content
- **Viewer**: Can browse sermons and submit sermon requests

## Sermon Requests

The application includes a Sermon Requests feature that allows users to request new sermons to be added to the platform. See [SERMON_REQUESTS.md](SERMON_REQUESTS.md) for more details.

## API

The application provides a JSON:API compliant API for integration with external systems. See [API_DOCUMENTATION.md](API_DOCUMENTATION.md) for more details.

## Testing

Run the test suite with:

```bash
rails test
```

## License

This project is licensed under the MIT License - see the LICENSE file for details.
