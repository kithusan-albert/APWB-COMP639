from flask import Flask, render_template, request, redirect, session, url_for, Blueprint, current_app
import os
from werkzeug.utils import secure_filename
from flask_hashing import Hashing
from datetime import datetime


from mysql.connector import FieldType
import mysql.connector
import connect
import re, string


# Route declaration for staff page 
staff_page = Blueprint("staff", __name__, static_folder="static", 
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


# Get guide and for given role
@staff_page.route("/guides",methods=['GET','POST'])
def all_guide():
    if 'loggedin' in session and session.get('role') in ['Staff', 'Admin']:
        cursor = getCursor()
        cursor.execute("SELECT * FROM guide")
        guides = cursor.fetchall()
        return render_template('manage_guides_view.html', guides=guides) 
    
    else:
        # Redirect to login page
        return redirect(url_for('login'))
    
# Manage and edit a guide with a given ID
@staff_page.route("/guides/manage/create", methods=['GET','POST'])
def guide_create():

    # Check if user is logged in and has a role of 'Staff' or 'Admin'
    if 'loggedin' in session and session.get('role') in ['Admin', 'Staff']:
    
        # When POST on form the page is submitted
        if request.method == 'POST':
            # Get guide form data
            common_name = request.form['common_name']
            scientific_name = request.form['scientific_name']
            agriculture_item_type = request.form['agriculture_item_type']
            key_characteristics = request.form['key_characteristics']
            biology_description = request.form['biology_description']
            impacts = request.form['impacts']
            control_measures = request.form['control_measures']
            uploaded_file = request.files['image']
            source = request.form['source']

            # Check if an image file is uploaded and rename image
            if uploaded_file.filename != '':
                filename = secure_filename(uploaded_file.filename)
                # Get file extension
                file_extension = os.path.splitext(filename)[1]                
                # Generate a timestamp for image
                timestamp = datetime.now().strftime('%Y%m%d%H%M%S')
                # Rename the file to include agriculture_id and orginal extension
                new_filename = f"img{timestamp}{file_extension}"
                # Save the uploaded file to the /static/guide/ folder
                file_path = file_path = os.path.join('static', 'guide', new_filename)
                uploaded_file.save(file_path)                
                # Update the 'image' variable to be the path of the saved file relative to the static directory
                image = new_filename

            # Insert new guide 
            cursor = getCursor()
            query = """INSERT INTO guide (common_name, scientific_name, agriculture_item_type, key_characteristics, biology, impacts, control, image, source) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)"""
            cursor.execute(query, (common_name, scientific_name, agriculture_item_type, key_characteristics, biology_description, impacts, control_measures, image, source))
            connection.commit()
            return redirect(url_for('staff.all_guide'))
        
     # Render page with details for initial edit or redirect to login if user is not logged in or doesn't have the role
    return render_template('guide_create.html')


# Manage and edit a guide with a given ID
@staff_page.route("/guides/manage/<int:agriculture_id>", methods=['GET','POST'])
def guide_manage(agriculture_id):

    # Check if user is logged in and has a role of 'Staff' or 'Admin'
    if 'loggedin' in session and session.get('role') in ['Admin', 'Staff']:
        cursor = getCursor()
        cursor.execute('SELECT agriculture_id, agriculture_item_type, common_name, scientific_name, key_characteristics, biology, impacts, control, image, source FROM guide WHERE agriculture_id = %s', (agriculture_id,))
        guide_details = cursor.fetchone()  

        agriculture_id = guide_details[0]
        image = guide_details[8]   

        # When POST on form the page is submitted
        if request.method == 'POST':
            # Get guide form data
            common_name = request.form['common_name']
            scientific_name = request.form['scientific_name']
            agriculture_item_type = request.form['agriculture_item_type']
            key_characteristics = request.form['key_characteristics']
            biology_description = request.form['biology_description']
            impacts = request.form['impacts']
            control_measures = request.form['control_measures']
            uploaded_file = request.files['image']
            source = request.form['source']

            # Check if an image file is uploaded and rename image
            if uploaded_file.filename != '':
                filename = secure_filename(uploaded_file.filename)
                # Get file extension
                file_extension = os.path.splitext(filename)[1]                
                # Generate a timestamp for image
                timestamp = datetime.now().strftime('%Y%m%d%H%M%S')
                # Rename the file to include agriculture_id and orginal extension
                new_filename = f"img{agriculture_id}{timestamp}{file_extension}"
                # Save the uploaded file to the /static/guide/ folder
                file_path = file_path = os.path.join('static', 'guide', new_filename)
                uploaded_file.save(file_path)                
                # Update the 'image' variable to be the path of the saved file relative to the static directory
                image = new_filename
            else:
                # Keep orginal image if no changes
                image = image

            # Update guide for given agriculture_id
            query = """UPDATE guide SET common_name = %s, scientific_name = %s, agriculture_item_type = %s, key_characteristics = %s, biology = %s, impacts = %s, control = %s, image = %s, source = %s WHERE agriculture_id = %s"""
            cursor.execute(query, (common_name, scientific_name, agriculture_item_type, key_characteristics, biology_description, impacts, control_measures, image, source, agriculture_id))
            connection.commit()
            msg = 'You have successfully updated guide details!'
                
            return render_template('guide_manage.html', guide_details=guide_details, agriculture_id=agriculture_id, msg=msg) 

    # Render page with details for initial edit or redirect to login if user is not logged in or doesn't have the role
    return render_template('guide_manage.html', guide_details=guide_details, agriculture_id=agriculture_id)


# Delete management for guide ID
@staff_page.route("/guides/manage/delete/<int:agriculture_id>", methods=['GET', 'POST'])
def delete_guides_staff(agriculture_id):
    
    # Check if user is logged in and has a role of 'Staff' or 'Admin'
    if 'loggedin' in session and session.get('role') in ['Staff', 'Admin']:
       
        if request.method == 'POST':
            # Delete guide from the database
            cursor = getCursor()
            print(agriculture_id)
            cursor.execute('DELETE FROM guide WHERE agriculture_id = %s', (agriculture_id,))
            connection.commit()
            return redirect(url_for('staff.all_guide'))
        else:
            return redirect(url_for('staff.all_guide'))
        
    else:
        # User is not logged in, redirect to login page
        return redirect(url_for('login'))



# Get users and for given role
@staff_page.route("/users",methods=['GET','POST'])
def all_users():

    if 'loggedin' in session and session.get('role') == 'Staff':
        cursor = getCursor()
        cursor.execute("SELECT * FROM secureaccount WHERE role = 'User'")
        user_accounts = cursor.fetchall()
        return render_template('manage_users_view.html', user_accounts=user_accounts) 
    
    if 'loggedin' in session and session.get('role') == 'Admin':
        cursor = getCursor()
        cursor.execute("SELECT * FROM secureaccount WHERE role = 'User' OR role = 'Staff' OR role = 'Admin'")
        user_accounts = cursor.fetchall()
        return render_template('manage_users_view.html', user_accounts=user_accounts) 
    
    else:
        # Redirect to login page
        return redirect(url_for('login'))
    

# Admin and staff user management for given ID
@staff_page.route("/users/manage/<int:user_id>", methods=['GET', 'POST'])
def manage_users_staff(user_id):
    
    
    # Check if user is logged in and has a role of 'Staff' or 'Admin'
    if 'loggedin' in session and session.get('role') in ['Staff', 'Admin']:
        
        # Output message
        msg = ''

        # Get user details
        cursor = getCursor()
        cursor.execute('SELECT * FROM secureaccount WHERE id = %s', (user_id,))
        user_accounts = cursor.fetchone()
        cursor.fetchall()

        if request.method == 'POST':
            # Get session in user data
            username = request.form['username']
            email = request.form['email']
            role = request.form['role']
            password = request.form['password']
            user_id = user_id
            
            # Check if email or username already exists
            cursor.execute('SELECT * FROM secureaccount WHERE email = %s AND id != %s', (email, user_id))
            email_exists = cursor.fetchone()
            cursor.execute('SELECT * FROM secureaccount WHERE username = %s AND id != %s', (username, user_id))
            username_exists = cursor.fetchone()
             # Data validation checks
            
            if email_exists:
                msg = 'Email address already exists!'
            elif username_exists:
                msg = 'Username address already exists!'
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
                cursor.execute('UPDATE secureaccount SET username = %s, password = %s, email = %s, role = %s WHERE id = %s', (username, hashed, email, role, user_id))
                connection.commit()
                msg = 'Account modifications have been successfully applied!' 
                return render_template('manage_users_edit.html', user_accounts=user_accounts, user_id=user_id, msg=msg) 

        # Render the manage user template with the user_id
        return render_template('manage_users_edit.html', user_accounts=user_accounts, user_id=user_id, msg=msg)
    else:
        # User is not logged in, redirect to login page
        return redirect(url_for('login'))

# Create user account as an Admin or Staff
@staff_page.route("/users/manage/create", methods=['GET', 'POST'])
def create_users_staff():
    
    # Check if user is logged in and has a role of 'Staff' or 'Admin'
    if 'loggedin' in session and session.get('role') in ['Staff', 'Admin']:
        
        # Output message
        msg = ''

        # Get user details
        cursor = getCursor()

        if request.method == 'POST':
            # Get session in user data
            username = request.form['username']
            email = request.form['email']
            password = request.form['password']
            role = request.form['role']
            
            # Check if email or username already exists
            cursor.execute('SELECT * FROM secureaccount WHERE email = %s', (email,))
            email_exists = cursor.fetchone()
            cursor.execute('SELECT * FROM secureaccount WHERE username = %s', (username,))
            username_exists = cursor.fetchone()
            cursor.fetchall()
             # Data validation checks
            
            if email_exists:
                msg = 'Email address already exists!'
            elif username_exists:
                msg = 'Username address already exists!'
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
                cursor.execute('INSERT INTO secureaccount (username, email, password, role) VALUES (%s, %s, %s, %s)', (username, email, hashed, role))
                connection.commit()
                msg = 'Account has been successfully created!' 
                return render_template('manage_users_create.html', msg=msg) 

        # Render the manage user template with the msg
        return render_template('manage_users_create.html', msg=msg)
    else:
        # User is not logged in, redirect to login page
        return redirect(url_for('login'))


# Admin and staff user management for given ID
@staff_page.route("/users/manage/delete/<int:user_id>", methods=['GET', 'POST'])
def delete_users_staff(user_id):
    
    # Check if user is logged in and has a role of 'Staff' or 'Admin'
    if 'loggedin' in session and session.get('role') in ['Staff', 'Admin']:
        
        if request.method == 'POST':
            # Delete user from the database
            cursor = getCursor()
            cursor.execute('DELETE FROM secureaccount WHERE id = %s', (user_id,))
            connection.commit()
            return redirect(url_for('staff.all_users'))
        else:
            return redirect(url_for('staff.all_users'))
        
    else:
        # User is not logged in, redirect to login page
        return redirect(url_for('login'))

