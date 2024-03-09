from flask import Flask, render_template, request, redirect, session, url_for, Blueprint
from flask_hashing import Hashing
from datetime import datetime


from mysql.connector import FieldType
import mysql.connector
import connect
import re, string

staff_page = Blueprint("staff", __name__, static_folder="static", 
                       template_folder="templates")

def getCursor():
    global dbconn
    global connection
    connection = mysql.connector.connect(user=connect.dbuser, \
    password=connect.dbpass, host=connect.dbhost, auth_plugin='mysql_native_password',\
    database=connect.dbname, autocommit=True)
    dbconn = connection.cursor()
    return dbconn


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