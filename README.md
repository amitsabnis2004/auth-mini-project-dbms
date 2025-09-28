# User Authentication System with Role-Based Access

A secure web application built with Python Flask and PostgreSQL, featuring user authentication and role-based access control. The entire application is containerized using Docker for easy deployment.

## Features

### 🔐 Authentication & Security
- User registration and login system
- Secure password hashing using Werkzeug
- Session management with Flask-Login
- Login attempt logging for security monitoring
- CSRF protection with Flask-WTF

### 👥 Role-Based Access Control
- **Admin**: Full system access, user management, login monitoring, API access
- **Student**: Student area access, course materials, academic features
- **Guest**: Basic dashboard access with limited features

### 🗄️ Database Features
- PostgreSQL database with proper relationships
- User management with activation/deactivation
- Login attempt tracking
- Database migrations support

### 🐳 Docker Integration
- Fully containerized application
- PostgreSQL database container
- Docker Compose for easy orchestration
- Volume persistence for database data

## Project Structure

```
auth-mini-project-dbms/
├── app.py                 # Main Flask application
├── models.py              # Database models
├── forms.py               # WTForms for form handling
├── config.py              # Application configuration
├── requirements.txt       # Python dependencies
├── Dockerfile            # Docker configuration for web app
├── docker-compose.yml    # Docker Compose configuration
├── init.sql              # Database initialization script
├── .env                  # Environment variables
└── templates/            # HTML templates
    ├── base.html         # Base template
    ├── index.html        # Home page
    ├── login.html        # Login form
    ├── signup.html       # Registration form
    ├── dashboard.html    # User dashboard
    ├── admin.html        # Admin panel
    ├── student.html      # Student area
    ├── edit_user.html    # User editing form
    └── profile.html      # User profile
```

## Quick Start

### Prerequisites
- Docker Desktop installed
- Git (to clone the repository)

### Running with Docker (Recommended)

1. **Clone or navigate to the project directory**:
   ```bash
   cd "d:\University\DBMS\auth mini project dbms"
   ```

2. **Start the application**:
   ```bash
   docker-compose up --build
   ```

3. **Access the application**:
   - Web Application: http://localhost:5000
   - PostgreSQL Database: localhost:5432

4. **Default Admin Account**:
   - Username: `admin`
   - Password: `admin123`

### Manual Setup (Alternative)

If you prefer to run without Docker:

1. **Install PostgreSQL** and create a database named `auth_db`

2. **Set up Python environment**:
   ```bash
   python -m venv venv
   venv\Scripts\activate  # On Windows
   pip install -r requirements.txt
   ```

3. **Configure environment variables** in `.env`:
   ```
   DATABASE_URL=postgresql://username:password@localhost:5432/auth_db
   SECRET_KEY=your-secret-key-here
   ```

4. **Run the application**:
   ```bash
   python app.py
   ```

## Usage Guide

### 1. Home Page
- Overview of system features
- Navigation to login/signup

### 2. User Registration
- Create new accounts with username, email, and password
- Choose role: Admin, Student, or Guest
- Form validation and duplicate checking

### 3. User Authentication
- Secure login with username/password
- Session management
- Logout functionality

### 4. Role-Based Features

#### Guest Users
- Basic dashboard access
- Profile viewing
- Limited system features

#### Student Users
- All Guest features
- Access to Student Area
- Course materials and academic features
- Progress tracking

#### Admin Users
- All Student features
- User management (create, edit, activate/deactivate)
- Login attempt monitoring
- API access
- System administration

## API Endpoints

### Authentication Required Endpoints
- `GET /api/users` - List all users (Admin only)

## Database Schema

### Users Table
- `id` - Primary key
- `username` - Unique username
- `email` - Unique email address
- `password_hash` - Hashed password
- `role` - User role (admin, student, guest)
- `created_at` - Account creation timestamp
- `is_active` - Account activation status

### Login Attempts Table
- `id` - Primary key
- `username` - Attempted username
- `ip_address` - Client IP address
- `successful` - Login success status
- `timestamp` - Attempt timestamp

## Security Features

1. **Password Security**:
   - Passwords are hashed using Werkzeug's secure hash functions
   - No plain text password storage

2. **Session Management**:
   - Flask-Login handles secure session management
   - Session timeout and logout functionality

3. **Access Control**:
   - Decorators enforce role-based access
   - Protected routes require authentication

4. **Security Monitoring**:
   - All login attempts are logged
   - Failed login tracking for security analysis

## Development

### Adding New Features
1. Update `models.py` for database changes
2. Create/update forms in `forms.py`
3. Add routes in `app.py`
4. Create/update templates in `templates/`

### Database Migrations
```bash
# Initialize migrations (first time)
flask db init

# Create migration
flask db migrate -m "Description of changes"

# Apply migration
flask db upgrade
```

## Environment Variables

- `DATABASE_URL` - PostgreSQL connection string
- `SECRET_KEY` - Flask secret key for sessions
- `FLASK_ENV` - Environment (development/production)
- `FLASK_DEBUG` - Debug mode (1/0)

## Troubleshooting

### Common Issues

1. **Database Connection Error**:
   - Ensure PostgreSQL is running
   - Check DATABASE_URL in .env
   - Verify database exists

2. **Docker Issues**:
   - Ensure Docker Desktop is running
   - Try `docker-compose down` then `docker-compose up --build`

3. **Port Already in Use**:
   - Check if port 5000 or 5432 is in use
   - Modify ports in docker-compose.yml if needed

### Logs and Debugging
- View application logs: `docker-compose logs web`
- View database logs: `docker-compose logs postgres`
- Access database: `docker exec -it <postgres_container> psql -U admin -d auth_db`

## License

This project is for educational purposes as part of a Database Management Systems course.

## Contributors

Created for University DBMS coursework - Authentication system with role-based access control.
