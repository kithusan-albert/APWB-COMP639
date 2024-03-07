from flask import Blueprint, session, redirect,url_for

admin_page = Blueprint("admin", __name__, static_folder="static", 
                       template_folder="templates")

@admin_page.route("/")
def admin_home():
    # Check if user is logged in and has admin role
    if 'loggedin' in session and session.get('role') == 'admin':
        return "<h1>This is the admin home page</h1>"
    else:
        # Redirect to login page
        return redirect(url_for('login'))

@admin_page.route("/report")
def admin_report():
    if 'loggedin' in session and session.get('role') == 'admin':
        return "<h1>This is the admin home page</h1>"
    else:
        # Redirect to login page
        return redirect(url_for('login'))

@admin_page.route("/manage")
def admin_manage():
    if 'loggedin' in session and session.get('role') == 'admin':
        return "<h1>This is the admin home page</h1>"
    else:
        # Redirect to login page
        return redirect(url_for('login'))