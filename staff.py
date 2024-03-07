from flask import Blueprint, session, redirect,url_for

staff_page = Blueprint("staff", __name__, static_folder="static", 
                       template_folder="templates")

@staff_page.route("/")
def staff_home():
    if 'loggedin' in session and session.get('role') == 'staff':
        return "<h1>This is the admin home page</h1>"
    else:
        # Redirect to login page
        return redirect(url_for('login'))

@staff_page.route("/addpest")
def add_Pest():
    if 'loggedin' in session and session.get('role') == 'staff':
        return "<h1>This is the admin home page</h1>"
    else:
        # Redirect to login page
        return redirect(url_for('login'))