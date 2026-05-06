# CrickMetrics - Cricket League Management System

**Pure PostgreSQL | Python/Flask | HTML/CSS**

A professional cricket league management system built with PostgreSQL database, Python/Flask backend API, and pure static HTML/CSS frontend.

## 🎯 Project Overview

CrickMetrics is a complete cricket league management system featuring:

✅ **14 PostgreSQL Tables** - Complete database schema
✅ **Python/Flask Backend** - RESTful API endpoints
✅ **Static HTML/CSS Frontend** - Beautiful, responsive UI
✅ **PSL Data** - Pakistan Super League (2016-2024)
✅ **No JavaScript** - Pure HTML/CSS frontend
✅ **No Frameworks** - Clean, straightforward implementation

## 📁 Project Structure

```
crickmetrics_final/
├── backend/
│   ├── app.py                 # Flask application with all API endpoints
│   ├── requirements.txt       # Python dependencies
│   └── .env.example          # Environment variables template
├── frontend/
│   ├── index.html            # Home page
│   ├── dashboard.html        # Dashboard
│   ├── players.html          # Players page
│   ├── teams.html            # Teams page
│   ├── matches.html          # Matches page
│   ├── standings.html        # League standings
│   ├── auctions.html         # Auctions page
│   └── style.css             # Main stylesheet (pure CSS)
├── database/
│   ├── schema.sql            # Database schema (14 tables)
│   └── populate_data.sql     # Sample PSL data
└── README.md                 # This file
```

## 🗄️ Database Schema (14 Tables)

1. **Players** - Player information and profiles
2. **Teams** - PSL team details
3. **Seasons** - League seasons (2016-2024)
4. **Venues** - Cricket stadiums
5. **Matches** - Match records and results
6. **Batting_Stats** - Individual match batting statistics
7. **Bowling_Stats** - Individual match bowling statistics
8. **Career_Batting** - Career batting aggregates
9. **Career_Bowling** - Career bowling aggregates
10. **Contracts** - Player contracts
11. **Auctions** - Auction events
12. **Awards** - Player awards
13. **Points_Table** - League standings
14. **Team_Season_Participation** - Team-Season linking

## 🚀 Quick Start

### Prerequisites

- PostgreSQL 14+ ([Download](https://www.postgresql.org/download/))
- Python 3.8+ ([Download](https://www.python.org/downloads/))
- Any web browser

### Installation Steps

#### Step 1: Create PostgreSQL Database

```bash
# Connect to PostgreSQL
psql -U postgres

# Create database
CREATE DATABASE crickmetrics;

# Exit
\q
```

#### Step 2: Create Tables and Add Data

```bash
# Navigate to database folder
cd database

# Create tables
psql -U postgres -d crickmetrics -f schema.sql

# Add sample data
psql -U postgres -d crickmetrics -f populate_data.sql
```

#### Step 3: Setup Backend

```bash
# Navigate to backend folder
cd backend

# Install dependencies
pip install -r requirements.txt

# Create .env file
# Edit with your PostgreSQL password
echo "DB_HOST=localhost
DB_PORT=5432
DB_NAME=crickmetrics
DB_USER=postgres
DB_PASSWORD=your_password
FLASK_ENV=development
FLASK_DEBUG=True
API_PORT=5000
API_HOST=0.0.0.0" > .env

# Run Flask application
python app.py
```

Backend will start on: `http://localhost:5000`

#### Step 4: Open Frontend

```bash
# Navigate to frontend folder
cd frontend

# Start a simple HTTP server
python -m http.server 8000
```

Open in browser: `http://localhost:8000`

## 📊 API Endpoints

### Players
- `GET /api/players` - Get all players
- `GET /api/players/<id>` - Get specific player
- `GET /api/career-batting/<id>` - Get career batting stats
- `GET /api/career-bowling/<id>` - Get career bowling stats

### Teams
- `GET /api/teams` - Get all teams
- `GET /api/teams/<id>` - Get specific team

### Seasons
- `GET /api/seasons` - Get all seasons

### Matches
- `GET /api/matches` - Get all matches
- `GET /api/batting-stats/<match_id>` - Get batting stats
- `GET /api/bowling-stats/<match_id>` - Get bowling stats

### Venues
- `GET /api/venues` - Get all venues

### Points Table
- `GET /api/points-table/<season_id>` - Get standings

### Auctions
- `GET /api/auctions/<season_id>` - Get auctions

### Contracts
- `GET /api/contracts/<player_id>` - Get contracts

### Awards
- `GET /api/awards/<player_id>` - Get awards

### Health
- `GET /api/health` - Health check

## 🎨 Frontend Pages

1. **Home** (`index.html`) - Welcome page with feature overview
2. **Dashboard** (`dashboard.html`) - System overview and statistics
3. **Players** (`players.html`) - Browse all players
4. **Teams** (`teams.html`) - View all PSL teams
5. **Matches** (`matches.html`) - Match records and results
6. **Standings** (`standings.html`) - League points table
7. **Auctions** (`auctions.html`) - Auction events and contracts

## 💾 Sample Data

The database includes:
- **6 PSL Teams**: Karachi Kings, Lahore Qalandars, Islamabad United, Peshawar Zalmi, Multan Sultans, Quetta Gladiators
- **24 Players**: Various roles (batsmen, bowlers, all-rounders, wicketkeepers)
- **9 Seasons**: PSL 2016-2024
- **8 Venues**: Across Pakistan and UAE
- **10 Sample Matches**: With complete statistics
- **Career Statistics**: For all players

## 🛠️ Technology Stack

| Component | Technology |
|-----------|-----------|
| **Database** | PostgreSQL 14+ |
| **Backend** | Python 3.8+ with Flask |
| **Frontend** | HTML5, CSS3 (NO JavaScript) |
| **API** | RESTful with JSON |

## ⚙️ Configuration

Edit `.env` file in backend folder:

```
DB_HOST=localhost          # PostgreSQL host
DB_PORT=5432              # PostgreSQL port
DB_NAME=crickmetrics      # Database name
DB_USER=postgres          # PostgreSQL user
DB_PASSWORD=your_password # PostgreSQL password
FLASK_ENV=development     # Environment
FLASK_DEBUG=True          # Debug mode
API_PORT=5000             # API port
API_HOST=0.0.0.0          # API host
```

## 🔍 Troubleshooting

### Database Connection Error
- Ensure PostgreSQL is running
- Check credentials in `.env`
- Verify database exists: `psql -U postgres -l`

### Port Already in Use
- Flask: Change `API_PORT` in `.env`
- Frontend: Change port in server command

### Tables Not Created
- Run schema file: `psql -U postgres -d crickmetrics -f schema.sql`
- Check for errors in schema.sql

### API Not Responding
- Ensure Flask backend is running
- Check API URL in frontend
- Check backend logs for errors

## 📝 Features

✅ **Player Management** - Browse and manage player profiles
✅ **Team Management** - View team information and budgets
✅ **Match Tracking** - Track match results and statistics
✅ **League Standings** - View points table and rankings
✅ **Statistics** - Batting and bowling statistics
✅ **Auctions** - Auction events and contracts
✅ **Career Stats** - Player career aggregates
✅ **Responsive Design** - Works on all devices
✅ **Beautiful UI** - Professional styling with CSS

## 🎓 Database Features

- **Normalization**: 3NF normalized schema
- **Indexes**: Performance optimization indexes
- **Foreign Keys**: Referential integrity
- **Constraints**: Data validation
- **Relationships**: Proper table relationships

## 📈 Sample Data Includes

- 6 Teams with owner information
- 24 Players with roles and nationalities
- 9 Complete seasons (2016-2024)
- 8 Venues across Pakistan and UAE
- 10 Sample matches with results
- Batting and bowling statistics
- Career aggregates for players
- League standings and points table
- Auction events and contracts
- Player awards

## 🚀 Deployment

To deploy to production:

1. Set `FLASK_DEBUG=False` in `.env`
2. Use a production WSGI server (Gunicorn, uWSGI)
3. Configure proper database backups
4. Set up SSL/HTTPS
5. Configure proper logging

## 📞 Support

For issues or questions:
1. Check the troubleshooting section
2. Review API endpoints
3. Check browser console for errors
4. Check backend logs for server errors

## 📄 License

MIT License - Free to use and modify

---

**CrickMetrics v1.0** - Pakistan Super League Management System

Built with ❤️ using PostgreSQL, Python/Flask, and HTML/CSS
