# CrickMetrics - Role-Based Access Control Guide

## 🔐 Authentication & Authorization

### Role-Based Access Control (RBAC)

CrickMetrics implements two user roles:

#### **ADMIN Role**
- ✅ View all data
- ✅ Create new records
- ✅ Update existing records
- ✅ Delete records
- ✅ Full system access

#### **USER Role**
- ✅ View all data
- ❌ Cannot create records
- ❌ Cannot update records
- ❌ Cannot delete records
- ✅ Read-only access

### Default Users

| Username | Password | Role |
|----------|----------|------|
| admin | admin123 | Admin |
| user | user123 | User |

**⚠️ IMPORTANT:** Change these default passwords in production!

## 🔑 API Authentication

### Login
```
POST /api/login
Content-Type: application/json

{
  "username": "admin",
  "password": "admin123"
}
```

Response:
```json
{
  "message": "Login successful",
  "user": {
    "user_id": 1,
    "username": "admin",
    "role": "admin"
  }
}
```

### Logout
```
POST /api/logout
```

### Get Current User
```
GET /api/me
```

## 📊 Endpoint Access Control

### View Endpoints (All Users)
- `GET /api/players` - Anyone can view
- `GET /api/teams` - Anyone can view
- `GET /api/matches` - Anyone can view
- `GET /api/standings` - Anyone can view
- All other GET endpoints

### Modify Endpoints (Admin Only)
- `POST /api/players` - Create player (Admin only)
- `PUT /api/players/<id>` - Update player (Admin only)
- `DELETE /api/players/<id>` - Delete player (Admin only)
- `POST /api/teams` - Create team (Admin only)

## 🔒 Security Features

1. **Password Hashing**: SHA256 hashing for passwords
2. **Session Management**: Server-side session tracking
3. **Role Verification**: Every request checks user role
4. **CORS Enabled**: Cross-origin requests allowed
5. **Error Handling**: Proper error messages without exposing sensitive data

## 🚀 Using the System

### For Admin Users
1. Login with admin/admin123
2. Access all pages
3. Can modify data through API
4. Can create new players, teams, etc.

### For Regular Users
1. Login with user/user123
2. Access all pages
3. Can view all data
4. Cannot modify data (read-only)

## 🛠️ Database User Management

### Add New User (PostgreSQL)
```sql
INSERT INTO Users (username, password, role, email) 
VALUES ('newuser', 'hashed_password', 'user', 'email@example.com');
```

### Change User Role
```sql
UPDATE Users SET role = 'admin' WHERE username = 'username';
```

### Delete User
```sql
DELETE FROM Users WHERE username = 'username';
```

## 📝 Password Management

### Hash a Password (Python)
```python
import hashlib
password = "mypassword"
hashed = hashlib.sha256(password.encode()).hexdigest()
print(hashed)
```

### Common Hashes
- admin123 → 8c6976e5b5410415bde908bd4dee15dfb167a9c873fc4bb8a81f6f2ab448a918
- user123 → 60303ae22b998861bce3b28f33eec1be758a213c86c93c076dbe9f558c11c752

## 🔐 Production Recommendations

1. **Change Default Passwords**: Update admin and user passwords immediately
2. **Use Strong Passwords**: Enforce password complexity
3. **Enable HTTPS**: Always use SSL/TLS in production
4. **Session Timeout**: Implement session expiration
5. **Rate Limiting**: Prevent brute force attacks
6. **Audit Logging**: Log all modifications
7. **Database Backup**: Regular backups of user data
8. **Access Control**: Restrict database access
9. **Environment Variables**: Never hardcode credentials
10. **Regular Updates**: Keep dependencies updated

## 🔄 Workflow Examples

### Admin Creating a New Player
1. Admin logs in with admin/admin123
2. Admin calls `POST /api/players` with player data
3. Backend validates admin role
4. Player is created in database
5. Response confirms creation

### User Viewing Players
1. User logs in with user/user123
2. User calls `GET /api/players`
3. Backend returns all players
4. User can view but cannot modify
5. If user tries `POST /api/players`, gets 403 Forbidden

## 📞 Support

For RBAC issues:
1. Verify user exists in database
2. Check user role is correct
3. Ensure password is hashed correctly
4. Check session is active
5. Verify API endpoint permissions

---

**CrickMetrics v2.0** - Role-Based Access Control System
