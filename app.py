from flask import Flask, render_template, request, redirect, session, url_for
from flask_hashing import Hashing
from datetime import datetime

from admin import admin_page
from staff import staff_page

from mysql.connector import FieldType
import mysql.connector
import connect
import re, string

app = Flask(__name__)

hashing = Hashing(app)  #create an instance of hashing
app.secret_key = '1C367DEFA5BC5DB2388BE99CD686F'

app.register_blueprint(admin_page, url_prefix="/admin")
app.register_blueprint(staff_page, url_prefix="/staff")

def getCursor():
    global dbconn
    global connection
    connection = mysql.connector.connect(user=connect.dbuser, \
    password=connect.dbpass, host=connect.dbhost, auth_plugin='mysql_native_password',\
    database=connect.dbname, autocommit=True)
    dbconn = connection.cursor()
    return dbconn

@app.route('/')
@app.route('/login/', methods=['GET', 'POST'])
def login():
    # Output message if something goes wrong...
    msg = ''
    # Check if "username" and "password" POST requests exist (user submitted form)
    if request.method == 'POST' and 'username' in request.form and 'password' in request.form:
        # Create variables for easy access
        username = request.form['username']
        user_password = request.form['password']
        # Check if account exists using MySQL
        cursor = getCursor()
        cursor.execute('SELECT * FROM secureaccount WHERE username = %s', (username,))
        # Fetch one record and return result
        account = cursor.fetchone()
        if account is not None:
            password = account[2]
            if hashing.check_value(password, user_password, salt='abcd'):
            # If account exists in accounts table 
            # Create session data, we can access this data in other routes
                session['loggedin'] = True
                session['id'] = account[0]
                session['username'] = account[1]
                session['email'] = account[3]
                session['role'] = account[4]
                # Redirect to home page
                return redirect(url_for('home'))
            else:
                #password incorrect
                msg = 'Incorrect password!'
        else:
            # Account doesnt exist or username incorrect
            msg = 'Incorrect username'
    # Show the login form with message (if any)
    return render_template('index.html', msg=msg)

# http://localhost:5000/register - this will be the registration page, we need to use both GET and POST requests
@app.route('/register', methods=['GET', 'POST'])
def register():
    # Output message if something goes wrong...
    msg = ''
    # Check if "username", "password" and "email" POST requests exist (user submitted form)
    if request.method == 'POST' and 'username' in request.form and 'password' in request.form and 'email' in request.form:
        # Create variables for easy access
        username = request.form['username']
        password = request.form['password']
        email = request.form['email']
        # Check if account exists using MySQL
        cursor = getCursor()
        cursor.execute('SELECT * FROM secureaccount WHERE username = %s', (username,))
        account = cursor.fetchone()
        # If account exists show error and validation checks
        if account:
            msg = 'Account already exists!'
        else:
            # Check if email exists
            cursor.execute('SELECT * FROM secureaccount WHERE email = %s', (email,))
            email_account = cursor.fetchone()
            if email_account:
                msg = 'Email address already exists!'
            elif not re.match(r'[^@]+@[^@]+\.[^@]+', email):
                msg = 'Invalid email address!'
            elif not re.match(r'[A-Za-z0-9]+', username):
                msg = 'Username must contain only characters and numbers!'
            elif not username or not password or not email:
                msg = 'Please fill out the form!'
            elif len(password) < 8:
                msg = 'Password must be at least 8 characters long!'
            elif not any(char.isupper() for char in password):
                msg = 'Password must include at least one uppercase letter, one lowercase letter, one digit, and one special character.'
            elif not any(char.islower() for char in password):
                msg = 'Password must include at least one uppercase letter, one lowercase letter, one digit, and one special character.'
            elif not any(char.isdigit() for char in password):
                msg = 'Password must include at least one uppercase letter, one lowercase letter, one digit, and one special character.'
            elif not any(char in string.punctuation for char in password):
                msg = 'Password must include at least one uppercase letter, one lowercase letter, one digit, and one special character.'
            else:
                # Account doesnt exists and the form data is valid, now insert new account into accounts table
                hashed = hashing.hash_value(password, salt='abcd')
                cursor.execute('INSERT INTO secureaccount VALUES (NULL, %s, %s, %s, %s)', (username, hashed, email,'user'))
                connection.commit()
                msg = 'You have successfully registered!'
    elif request.method == 'POST':
        # Form is empty... (no POST data)
        msg = 'Please fill out the form!'
    # Show registration form with message (if any)
    return render_template('register.html', msg=msg)

# http://localhost:5000/home - this will be the home page, only accessible for loggedin users
@app.route('/home')
def home():
    # Check if user is loggedin
    if 'loggedin' in session:
        # User is loggedin show them the home page
        return render_template('home.html', username=session['username'])
    # User is not loggedin redirect to login page
    return redirect(url_for('login'))

# http://localhost:5000/profile - this will be the profile page, only accessible for loggedin users
@app.route('/profile')
def profile():
    # Check if user is logged in
    if 'loggedin' in session:
        # We need all the account info for the user so we can display it on the profile page
        cursor = getCursor()
        cursor.execute('SELECT * FROM secureaccount WHERE id = %s', (session['id'],))
        account = cursor.fetchone()

        # Set account in session
        session['account'] = account

        # Redirect to appropriate page based on user role
        if session.get('role') == 'user':
            return render_template('profile.html', account=account)
        elif session.get('role') == 'admin':
            return redirect(url_for('admin.admin_manage'))
        # elif session.get('role') == 'staff':
        #     return redirect(url_for('admin.staff_manage'))
        
    # User is not logged in, redirect to login page
    return redirect(url_for('login'))



# http://localhost:5000/logout - this will be the logout page
@app.route('/logout')
def logout():
    # Remove session data, this will log the user out
   session.pop('loggedin', None)
   session.pop('id', None)
   session.pop('username', None)
   session.pop('email', None)
   session.pop('role', None)
   # Redirect to login page
   return redirect(url_for('login'))

if __name__ == '__main__':
    app.run(debug=True)