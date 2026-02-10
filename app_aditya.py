from flask import Flask, render_template, request, redirect, session
import mysql.connector


# ================= CONFIG =================

DB_HOST = "localhost"
DB_USER = "root"
DB_PASS = ""
DB_NAME = "iot_kipas_aditya"


# ================= CONNECT =================

conn = mysql.connector.connect(
    host=DB_HOST,
    user=DB_USER,
    password=DB_PASS
)

cursor = conn.cursor()


# ================= INIT DATABASE =================

cursor.execute(f"CREATE DATABASE IF NOT EXISTS {DB_NAME}")
conn.commit()

conn.database = DB_NAME


# ================= INIT TABLE =================

# User
cursor.execute("""
CREATE TABLE IF NOT EXISTS users_aditya(
    id_user_aditya INT AUTO_INCREMENT PRIMARY KEY,
    username_aditya VARCHAR(50),
    password_aditya VARCHAR(50),
    role_aditya VARCHAR(20)
)
""")

# Sensor
cursor.execute("""
CREATE TABLE IF NOT EXISTS data_sensor_aditya(
    id_data_aditya INT AUTO_INCREMENT PRIMARY KEY,
    suhu_aditya FLOAT,
    kelembapan_aditya FLOAT,
    waktu_aditya TIMESTAMP DEFAULT CURRENT_TIMESTAMP
)
""")

# Setting
cursor.execute("""
CREATE TABLE IF NOT EXISTS pengaturan_aditya(
    id_setting_aditya INT PRIMARY KEY,
    mode_aditya VARCHAR(20),
    batas_suhu_aditya INT
)
""")

conn.commit()


# ================= INSERT DEFAULT =================

cursor.execute("SELECT * FROM users_aditya")
if cursor.fetchone() is None:

    cursor.execute("""
    INSERT INTO users_aditya
    (username_aditya,password_aditya,role_aditya)
    VALUES('admin','12345','admin')
    """)


cursor.execute("SELECT * FROM pengaturan_aditya")
if cursor.fetchone() is None:

    cursor.execute("""
    INSERT INTO pengaturan_aditya
    VALUES(1,'auto',30)
    """)

conn.commit()


# ================= FLASK =================

app = Flask(__name__)
app.secret_key = "aditya123"


# ================= LOGIN =================

@app.route("/", methods=["GET","POST"])
def login():

    if request.method == "POST":

        user = request.form["username"]
        pw = request.form["password"]

        cursor.execute("""
        SELECT * FROM users_aditya
        WHERE username_aditya=%s
        AND password_aditya=%s
        """,(user,pw))

        data = cursor.fetchone()

        if data:

            session["login"]=True
            session["role"]=data[3]

            return redirect("/dashboard")

    return render_template("login_aditya.html")


# ================= DASHBOARD =================

@app.route("/dashboard")
def dashboard():

    if "login" not in session:
        return redirect("/")

    cursor.execute("""
    SELECT * FROM data_sensor_aditya
    ORDER BY id_data_aditya DESC LIMIT 10
    """)

    data = cursor.fetchall()

    cursor.execute("SELECT * FROM pengaturan_aditya")
    setting = cursor.fetchone()

    return render_template(
        "dashboard_aditya.html",
        data=data,
        setting=setting,
        role=session["role"]
    )


# ================= HISTORY =================

@app.route("/history")
def history():

    if "login" not in session:
        return redirect("/")

    cursor.execute("""
    SELECT * FROM data_sensor_aditya
    ORDER BY waktu_aditya DESC
    """)

    data = cursor.fetchall()

    return render_template("history_aditya.html", data=data)


# ================= UPDATE =================

@app.route("/update", methods=["POST"])
def update():

    if session["role"]!="admin":
        return redirect("/dashboard")

    mode = request.form["mode"]
    batas = request.form["batas"]

    cursor.execute("""
    UPDATE pengaturan_aditya
    SET mode_aditya=%s,
        batas_suhu_aditya=%s
    WHERE id_setting_aditya=1
    """,(mode,batas))

    conn.commit()

    return redirect("/dashboard")


# ================= API ESP =================

@app.route("/api/send", methods=["POST"])
def api():

    t = request.form["suhu"]
    h = request.form["kelembapan"]

    cursor.execute("""
    INSERT INTO data_sensor_aditya
    (suhu_aditya,kelembapan_aditya)
    VALUES(%s,%s)
    """,(t,h))

    conn.commit()

    return "OK"


# ================= LOGOUT =================

@app.route("/logout")
def logout():

    session.clear()
    return redirect("/")


# ================= RUN =================

if __name__=="__main__":

    app.run(debug=True)
