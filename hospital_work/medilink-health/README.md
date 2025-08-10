# MediLink Health - Portable Patient Records System

A comprehensive web application for hospital patient records with offline access, doctor authentication, and complete audit trails.

## Features

### 🔐 Authentication & Security
- JWT-based authentication with 15-minute token expiry
- Role-based access control (Doctor, Nurse, Admin, etc.)
- Secure password hashing with bcrypt
- Session management with automatic logout

### 📱 Offline Capabilities
- IndexedDB for local data storage
- Service Worker for offline functionality
- Background sync when connection restored
- Cached patient records and encounters

### 👥 Patient Management
- Comprehensive patient search (ID, name, phone, national ID)
- Detailed patient profiles with medical history
- QR code generation for quick patient identification
- Medical encounter tracking

### 📋 Audit Trail
- Complete activity logging for all user actions
- Patient record edit history
- IP address and timestamp tracking
- Exportable audit reports

### 🏥 Portable Records
- QR codes for patient identification
- Offline access to patient data
- Cross-hospital data sharing capability
- Secure data synchronization

## Tech Stack

### Backend
- **FastAPI** - Modern Python web framework
- **MySQL** - Database (using existing hospital schema)
- **JWT** - Authentication tokens
- **bcrypt** - Password hashing

### Frontend
- **React.js** - User interface
- **IndexedDB** - Offline storage
- **Service Workers** - Offline functionality
- **QR Code** - Patient identification
- **Axios** - API communication

## 🚀 Quick Installation

### One-Click Setup (Recommended)

**Windows:**
```bash
setup.bat
```

**Linux/Mac:**
```bash
chmod +x setup.sh
./setup.sh
```

The setup script will:
- Check prerequisites (Python 3.8+, Node.js)
- Install all dependencies automatically
- Launch both backend and frontend servers
- Provide default login credentials

### Manual Installation

See [QUICKSTART.md](QUICKSTART.md) for detailed manual setup instructions.

**Quick Manual Steps:**
1. Backend: `cd backend && pip install -r requirements.txt && python main.py`
2. Frontend: `cd frontend && npm install && npm start`
3. Import database schema and sample data
4. Access at http://localhost:3000

## Database Schema

The application uses your existing hospital database schema with tables including:
- `users` - Doctor and staff authentication
- `patients` - Patient information
- `patient_encounters` - Medical visits
- `audit_logs` - Complete activity tracking
- `medical_records` - Patient medical history

## Usage

### Doctor Login
1. Access the application at `http://localhost:3000`
2. Enter your username and password
3. Session expires after 15 minutes for security

### Patient Search
1. Use the search page to find patients by:
   - Patient ID
   - Name (first or last)
   - Phone number
   - National ID number
2. Works offline with cached data

### Patient Records
1. View comprehensive patient information
2. Generate QR codes for quick identification
3. Edit patient details (with audit logging)
4. View medical encounter history

### Audit Trail
1. View complete system activity logs
2. Filter by user, patient, action type, or date
3. Export audit reports for compliance
4. Track all patient record changes

## Offline Functionality

### Data Storage
- Patient records cached in IndexedDB
- Medical encounters stored locally
- Audit logs queued for sync

### Sync Process
- Automatic sync when connection restored
- Background sync every 5 minutes
- Manual sync option available
- Conflict resolution for data changes

## Security Features

### Authentication
- JWT tokens with short expiry (15 minutes)
- Secure password storage with bcrypt
- Role-based access control
- Session timeout protection

### Audit Trail
- All user actions logged
- IP address tracking
- Timestamp recording
- Data change tracking (old vs new values)

### Data Protection
- HTTPS enforcement in production
- Local data encryption
- Secure API endpoints
- Input validation and sanitization

## Deployment

### Production Setup

1. **Backend Deployment** (Railway/Render):
```bash
# Set environment variables
DB_HOST=your_production_db_host
DB_NAME=hospital
DB_USER=your_db_user
DB_PASSWORD=your_db_password
SECRET_KEY=your_jwt_secret_key
```

2. **Frontend Deployment** (Vercel/Netlify):
```bash
# Build for production
npm run build

# Set environment variable
REACT_APP_API_URL=https://your-api-domain.com/api
```

3. **Database Setup**:
- Import your existing hospital.sql schema
- Ensure all foreign key constraints are properly set
- Create initial admin user accounts

### SSL Certificate
- Obtain SSL certificate for HTTPS
- Configure domain name
- Set up CORS for frontend domain

## API Endpoints

### Authentication
- `POST /api/auth/login` - Doctor login
- `POST /api/auth/logout` - Logout with audit log

### Patients
- `POST /api/patients/search` - Search patients
- `GET /api/patients/{id}` - Get patient details
- `PUT /api/patients/{id}` - Update patient record
- `GET /api/patients/{id}/encounters` - Get medical encounters
- `POST /api/patients/{id}/encounters` - Create new encounter

### Audit
- `GET /api/audit/logs` - Get audit logs with filters
- `GET /api/audit/patient/{id}/history` - Patient edit history
- `GET /api/audit/user/{id}/activity` - User activity logs
- `GET /api/audit/summary` - Activity summary

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation

## Roadmap

### Upcoming Features
- [ ] Biometric authentication
- [ ] Real-time notifications
- [ ] PDF report generation
- [ ] Mobile app (React Native)
- [ ] Advanced analytics dashboard
- [ ] Multi-language support
- [ ] Integration with medical devices
- [ ] Telemedicine capabilities

### Performance Improvements
- [ ] Database query optimization
- [ ] Caching strategies
- [ ] CDN integration
- [ ] Image compression
- [ ] Lazy loading implementation