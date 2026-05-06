"""
CrickMetrics - Flask Backend with Role-Based Access Control
Pure Python/Flask - NO JavaScript needed
PostgreSQL Database
Admin: Can view and modify data
User: Can only view data
"""

from flask import Flask, render_template, request, redirect, url_for, jsonify, session, flash
import psycopg2
from psycopg2.extras import RealDictCursor
import os
from dotenv import load_dotenv
import hashlib
from functools import wraps

# Load environment variables
load_dotenv()

app = Flask(__name__)
app.secret_key = os.getenv('SECRET_KEY', 'crickmetrics-secret-key-2024')

# Database configuration
DB_CONFIG = {
    'host': os.getenv('DB_HOST', 'localhost'),
    'port': os.getenv('DB_PORT', '5432'),
    'database': os.getenv('DB_NAME', 'crickmetrics'),
    'user': os.getenv('DB_USER', 'postgres'),
    'password': os.getenv('DB_PASSWORD', 'postgres')
}

def get_db_connection():
    """Create database connection"""
    try:
        conn = psycopg2.connect(**DB_CONFIG)
        return conn
    except Exception as e:
        print(f"Database connection error: {e}")
        return None

def hash_password(password):
    """Hash password using SHA256"""
    return hashlib.sha256(password.encode()).hexdigest()

def login_required(f):
    """Decorator to check if user is logged in"""
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if 'user_id' not in session:
            return redirect(url_for('login_page'))
        return f(*args, **kwargs)
    return decorated_function

def admin_required(f):
    """Decorator to check if user is admin"""
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if 'user_id' not in session:
            return redirect(url_for('login_page'))
        if session.get('role') != 'admin':
            flash('Admin access required for this action.')
            return redirect(url_for('dashboard'))
        return f(*args, **kwargs)
    return decorated_function

# ==================== FRONTEND ROUTES ====================

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/login', methods=['GET', 'POST'])
def login_page():
    if request.method == 'POST':
        username = request.form.get('username')
        password = request.form.get('password')
        
        print(f"Attempting login for username: {username}")
        
        conn = get_db_connection()
        if not conn:
            return render_template('login.html', error="Database connection failed")
        
        try:
            cur = conn.cursor(cursor_factory=RealDictCursor)
            hashed_password = hash_password(password)
            
            print(f"Generated hash: {hashed_password}")
            
            cur.execute(
                'SELECT user_id, username, role FROM users WHERE username = %s AND password = %s',
                (username, hashed_password)
            )
            user = cur.fetchone()
            
            print(f"User found: {user}")
            
            cur.close()
            conn.close()
            
            if user:
                session['user_id'] = user['user_id']
                session['username'] = user['username']
                session['role'] = user['role']
                return redirect(url_for('dashboard'))
            else:
                print("No user found with those credentials")
                return render_template('login.html', error="Invalid credentials")
        except Exception as e:
            return render_template('login.html', error=str(e))
            
    return render_template('login.html')

@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('index'))

@app.route('/dashboard')
@login_required
def dashboard():
    conn = get_db_connection()
    stats = {'teams': 0, 'players': 0, 'seasons': 0, 'venues': 0}
    if conn:
        cur = conn.cursor()
        cur.execute('SELECT COUNT(*) FROM Teams')
        stats['teams'] = cur.fetchone()[0]
        cur.execute('SELECT COUNT(*) FROM Players')
        stats['players'] = cur.fetchone()[0]
        cur.execute('SELECT COUNT(*) FROM Seasons')
        stats['seasons'] = cur.fetchone()[0]
        cur.execute('SELECT COUNT(*) FROM Venues')
        stats['venues'] = cur.fetchone()[0]
        cur.close()
        conn.close()
    return render_template('dashboard.html', stats=stats)

@app.route('/players')
@login_required
def players():
    conn = get_db_connection()
    players_list = []
    if conn:
        cur = conn.cursor(cursor_factory=RealDictCursor)
        cur.execute('SELECT * FROM Players ORDER BY name')
        players_list = cur.fetchall()
        cur.close()
        conn.close()
    return render_template('players.html', players=players_list)

@app.route('/teams')
@login_required
def teams():
    conn = get_db_connection()
    teams_list = []
    if conn:
        cur = conn.cursor(cursor_factory=RealDictCursor)
        cur.execute('SELECT * FROM Teams ORDER BY name')
        teams_list = cur.fetchall()
        cur.close()
        conn.close()
    return render_template('teams.html', teams=teams_list)

@app.route('/matches')
@login_required
def matches():
    conn = get_db_connection()
    matches_list = []
    if conn:
        cur = conn.cursor(cursor_factory=RealDictCursor)
        query = '''
            SELECT m.*, t1.name as team1_name, t2.name as team2_name, v.name as venue_name, s.year as season_year
            FROM Matches m
            JOIN Teams t1 ON m.team1_id = t1.team_id
            JOIN Teams t2 ON m.team2_id = t2.team_id
            JOIN Venues v ON m.venue_id = v.venue_id
            JOIN Seasons s ON m.season_id = s.season_id
            ORDER BY m.match_date DESC
        '''
        cur.execute(query)
        matches_list = cur.fetchall()
        cur.close()
        conn.close()
    return render_template('matches.html', matches=matches_list)

@app.route('/standings')
@login_required
def standings():
    conn = get_db_connection()
    selected_season = request.args.get('season', '2024')
    
    all_seasons = []
    standings_list = []
    
    if conn:
        cur = conn.cursor(cursor_factory=RealDictCursor)
        
        # Get all seasons for dropdown
        cur.execute('SELECT season_id, year FROM seasons ORDER BY year DESC')
        all_seasons = cur.fetchall()
        
        # Get standings for selected season
        query = '''
            SELECT p.*, t.name as team_name, s.year as season_year
            FROM Points_Table p
            JOIN Teams t ON p.team_id = t.team_id
            JOIN Seasons s ON p.season_id = s.season_id
            WHERE s.year = %s
            ORDER BY p.points DESC, p.net_run_rate DESC
        '''
        cur.execute(query, (selected_season,))
        standings_list = cur.fetchall()
        
        cur.close()
        conn.close()
    
    return render_template('standings.html', standings=standings_list, seasons=all_seasons, selected_season=selected_season)

@app.route('/auctions')
@login_required
def auctions():
    conn = get_db_connection()
    auctions_list = []
    if conn:
        cur = conn.cursor(cursor_factory=RealDictCursor)
        query = '''
            SELECT a.*, s.year as season_year
            FROM Auctions a
            JOIN Seasons s ON a.season_id = s.season_id
            ORDER BY s.year DESC
        '''
        cur.execute(query)
        auctions_list = cur.fetchall()
        cur.close()
        conn.close()
    return render_template('auctions.html', auctions=auctions_list)

# ==================== ADMIN ACTIONS ====================

@app.route('/admin/player/add', methods=['POST'])
@admin_required
def add_player():
    name = request.form.get('name')
    nationality = request.form.get('nationality')
    role = request.form.get('role')
    dob = request.form.get('dob')
    jersey = request.form.get('jersey')
    
    conn = get_db_connection()
    if conn:
        cur = conn.cursor()
        cur.execute(
            'INSERT INTO Players (name, nationality, role, date_of_birth, jersey_number) VALUES (%s, %s, %s, %s, %s)',
            (name, nationality, role, dob, jersey)
        )
        conn.commit()
        cur.close()
        conn.close()
    return redirect(url_for('players'))

@app.route('/admin/player/delete/<int:player_id>', methods=['POST'])
@admin_required
def delete_player(player_id):
    conn = get_db_connection()
    if conn:
        cur = conn.cursor()
        cur.execute('DELETE FROM Players WHERE player_id = %s', (player_id,))
        conn.commit()
        cur.close()
        conn.close()
    return redirect(url_for('players'))

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
