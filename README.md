# Suraksha Backend - Tourist Safety App

A comprehensive Django backend system for a Flutter-based tourist safety application. This backend handles user authentication, safety features, geofencing, panic alerts, emergency contacts, and provides a police dashboard for monitoring and response.

## Features

### 🔐 Authentication Module
- User registration with email/phone validation
- JWT-based authentication
- Secure password handling
- User profile management

### 🛡️ Safety Score System
- AI-powered safety score calculation
- Location-based risk assessment
- Behavior pattern analysis
- Safety recommendations

### 🚨 Panic Button & Alerts
- Real-time panic button functionality
- Automatic geofence breach alerts
- WebSocket-based real-time notifications
- Alert acknowledgment and resolution tracking

### 🗺️ Geofencing System
- Restricted zone management
- Real-time location tracking
- Automatic breach detection
- Circular and polygonal zone support

### 📞 Emergency Contacts & Travel Companions
- Emergency contact management
- Travel companion tracking
- Contact group organization
- Real-time location sharing

### 👮 Police Dashboard
- Real-time alert monitoring
- User cluster visualization
- Detailed user information
- Activity logging and tracking

## Technology Stack

- **Backend**: Django 4.2.7, Django REST Framework
- **Database**: SQLite (development), PostgreSQL (production ready)
- **Real-time**: Django Channels with Redis
- **Authentication**: JWT tokens
- **API**: RESTful APIs with comprehensive documentation
- **WebSocket**: Real-time notifications for police dashboard

## Installation & Setup

### Prerequisites
- Python 3.8+
- Redis server
- Virtual environment (recommended)

### 1. Clone the Repository
```bash
git clone <repository-url>
cd suraksha-backend
```

### 2. Create Virtual Environment
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

### 3. Install Dependencies
```bash
pip install -r requirements.txt
```

### 4. Environment Configuration
Create a `.env` file in the project root:
```env
SECRET_KEY=your-secret-key-here
DEBUG=True
DATABASE_URL=sqlite:///db.sqlite3
REDIS_URL=redis://localhost:6379
```

### 5. Database Setup
```bash
python manage.py makemigrations
python manage.py migrate
python manage.py createsuperuser
```

### 6. Create Dummy Data (Optional)
```bash
# Create dummy users and police officers
python manage.py create_dummy_data --users 50 --police 5

# Create restricted zones
python manage.py create_restricted_zones --zones 20

# Create emergency contacts and travel companions
python manage.py create_contacts --contacts-per-user 3 --companions-per-user 2

# Create dummy alerts and location updates
python manage.py create_dummy_alerts --alerts 10 --locations 100
```

### 7. Start Redis Server
```bash
redis-server
```

### 8. Run the Development Server
```bash
python manage.py runserver
```

The API will be available at `http://localhost:8000/`

## API Endpoints

### Authentication
- `POST /api/auth/register/` - User registration
- `POST /api/auth/login/` - User login
- `POST /api/auth/logout/` - User logout
- `GET /api/auth/profile/` - Get user profile
- `PUT /api/auth/profile/` - Update user profile

### Safety Score
- `GET /api/safety/score/` - Get user safety score
- `POST /api/safety/upload/` - Upload safety data
- `POST /api/safety/recalculate/` - Recalculate safety score

### Panic Alerts
- `POST /api/alerts/panic/` - Create panic alert
- `GET /api/alerts/list/` - List all alerts (police)
- `GET /api/alerts/user/` - Get user's alerts
- `POST /api/alerts/{id}/acknowledge/` - Acknowledge alert
- `POST /api/alerts/{id}/resolve/` - Resolve alert

### Geofencing
- `GET /api/geofencing/zones/` - List restricted zones
- `POST /api/geofencing/location/` - Update user location
- `GET /api/geofencing/breaches/` - List geofence breaches
- `GET /api/geofencing/history/` - Get location history
- `GET /api/geofencing/nearby/` - Get nearby restricted zones

### Emergency Contacts
- `GET /api/contacts/emergency/` - List emergency contacts
- `POST /api/contacts/emergency/` - Create emergency contact
- `GET /api/contacts/companions/` - List travel companions
- `POST /api/contacts/companions/` - Create travel companion
- `GET /api/contacts/summary/` - Get contacts summary
- `GET /api/contacts/search/` - Search contacts

### Police Dashboard
- `GET /api/police/overview/` - Dashboard overview
- `GET /api/police/user-clusters/` - User clusters for map
- `GET /api/police/alerts/` - Active alerts
- `GET /api/police/users/{id}/` - User details
- `GET /api/police/search-users/` - Search users
- `POST /api/police/log-activity/` - Log dashboard activity

## WebSocket Endpoints

### Police Dashboard
- `ws://localhost:8000/ws/police-dashboard/` - Real-time police dashboard updates

## Database Models

### User Model
- Custom user model with additional fields
- Safety score tracking
- Phone number validation
- Email verification

### PanicAlert Model
- Alert types: panic_button, geofence_breach, automatic, manual
- Status tracking: active, acknowledged, resolved
- Location information
- Response tracking

### RestrictedZone Model
- Zone types: high_risk, restricted, dangerous, no_go, warning
- Circular and polygonal zone support
- Alert level configuration
- Geofence breach detection

### EmergencyContact Model
- Contact prioritization
- Relationship tracking
- Primary contact designation
- Contact validation

### TravelCompanion Model
- Real-time location tracking
- Travel status monitoring
- Relationship management
- Location history

## Security Features

- JWT token authentication
- CORS configuration for Flutter app
- Input validation and sanitization
- Secure password handling
- API rate limiting (configurable)
- SQL injection protection
- XSS protection

## Real-time Features

- WebSocket integration for police dashboard
- Real-time panic alert notifications
- Live user location tracking
- Geofence breach alerts
- Dashboard activity updates

## Testing

### Run Tests
```bash
python manage.py test
```

### API Testing
Use tools like Postman or curl to test API endpoints:

```bash
# Register a new user
curl -X POST http://localhost:8000/api/auth/register/ \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "phone_number": "+1234567890",
    "age": 25,
    "first_name": "Test",
    "last_name": "User",
    "password": "securepassword123",
    "password_confirm": "securepassword123"
  }'

# Login
curl -X POST http://localhost:8000/api/auth/login/ \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com",
    "password": "securepassword123"
  }'
```

## Deployment

### Production Settings
1. Set `DEBUG=False` in environment variables
2. Configure proper database (PostgreSQL recommended)
3. Set up Redis server
4. Configure static file serving
5. Set up SSL certificates
6. Configure proper CORS origins

### Docker Deployment (Optional)
```dockerfile
# Dockerfile example
FROM python:3.9
WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]
```

## Monitoring & Logging

- Django logging configuration
- Activity tracking for police dashboard
- Error logging and monitoring
- Performance metrics (configurable)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new features
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For support and questions, please contact the development team or create an issue in the repository.

## Roadmap

- [ ] Machine learning integration for safety score calculation
- [ ] Advanced analytics dashboard
- [ ] Mobile app push notifications
- [ ] Integration with emergency services
- [ ] Multi-language support
- [ ] Advanced geofencing features
- [ ] Real-time chat system
- [ ] Video/audio emergency features