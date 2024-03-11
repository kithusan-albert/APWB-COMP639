from flask import Flask, render_template, request, redirect, session, url_for, Blueprint
from flask import redirect, url_for, render_template
from flask_hashing import Hashing
from datetime import datetime
from mysql.connector import FieldType
import mysql.connector
import connect
import re, string

# Route declaration for staff page 
admin_page = Blueprint("admin", __name__, static_folder="static", 
                       template_folder="templates")

#instance of hashing
hashing = Hashing() 

# Mysql declaration
def getCursor():
    global dbconn
    global connection
    connection = mysql.connector.connect(user=connect.dbuser, \
    password=connect.dbpass, host=connect.dbhost, auth_plugin='mysql_native_password',\
    database=connect.dbname, autocommit=True)
    dbconn = connection.cursor()
    return dbconn


# Show different "Settings" page for users, admin and staff
@admin_page.route("/manage")
def admin_manage():
    if 'loggedin' in session and session.get('role') == 'Admin':
        account = session.get('account')
        return render_template(('admin_manage.html'), account=account)
    else:
        # Redirect to login page
        return redirect(url_for('login'))

# Manage own account details, password and email and username
# Only for exisiting users.
@admin_page.route("/manage/accountmanage", methods=['GET', 'POST'])
def account_manage(): # Update logged in profile
    if 'loggedin' in session:
        # Output message
        msg = ''
        
        if request.method == 'POST':
            # Get session in user data
            username = request.form['username']
            email = request.form['email']
            password = request.form['password']
            user_id = session['id']

            # Get logged in users account info
            cursor = getCursor()
            cursor.execute('SELECT * FROM secureaccount WHERE id = %s', (user_id,))
            account = cursor.fetchone()
            # Get exisiting email address
            cursor.execute('SELECT * FROM secureaccount WHERE email = %s', (email,))
            email_exists = cursor.fetchone()
            cursor.fetchall() # Fetch all remaining rows in the cursor to avoid "Unread result found" error

            if not username or not password or not email:
                msg = 'Please fill out all fields!'
            elif email_exists and email_exists[0] != user_id:
                msg = 'Email address already exists!'
            elif not re.match(r'[^@]+@[^@]+\.[^@]+', email):
                msg = 'Invalid email address!'
            elif not re.match(r'[A-Za-z0-9]+', username):
                msg = 'Username must contain only characters and numbers!'
            elif len(password) < 8:
                msg = 'Password must be at least 8 characters long!'
            elif not any(char.isupper() for char in password):
                msg = 'Password must include at least one uppercase letter!'
            elif not any(char.islower() for char in password):
                msg = 'Password must include at least one lowercase letter!'
            elif not any(char.isdigit() for char in password):
                msg = 'Password must include at least one digit!'
            elif not any(char in string.punctuation for char in password):
                msg = 'Password must include at least one special character!'
            else:
                # Account doesn't exist and the form data is valid then update account into accounts table
                hashed = hashing.hash_value(password, salt='abcd')
                cursor.execute('UPDATE secureaccount SET username = %s, email = %s, password = %s WHERE id = %s', (username, email, hashed, session['id']))
                connection.commit()
                msg = 'You have successfully updated your account!'

        else:
            # Account details for form
            cursor = getCursor()
            cursor.execute('SELECT * FROM secureaccount WHERE id = %s', (session['id'],))
            account = cursor.fetchone()

    else:
        # Redirect to login page
        return redirect(url_for('login'))

    return render_template('account_manage.html', account=account, msg=msg)

# Update personal information for logged in user
@admin_page.route("/manage/personalinfomanage", methods=['GET', 'POST'])
def personal_info_manage(): # Update personal info in profile
    if 'loggedin' in session:
        # Output message
        msg = ''
        
        if request.method == 'POST':
             # Get form data
            first_name = request.form['firstname']
            last_name = request.form['lastname']
            address = request.form['address']
            phone_number = request.form['number']
            user_id = session['id']

            # Check if all fields are filled
            if not first_name or not last_name or not address or not phone_number:
                msg = 'Please fill out all fields!'
            else:
                # Update agronomist details
                cursor = getCursor()
                cursor.execute('UPDATE agronomists SET first_name = %s, last_name = %s, address = %s, phone_number = %s WHERE account_id = %s', (first_name, last_name, address, phone_number, user_id))
                connection.commit()
                msg = 'Personal details updated successfully!'
    else:
        # Redirect to login page
        return redirect(url_for('login'))

    return render_template('personal_info_manage.html', msg=msg)