from flask import Flask, render_template, request, redirect
import mysql.connector

app = Flask(__name__)

# Conexión a MySQL
db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="",
    database="DB_USAT1"
)
cursor = db.cursor(dictionary=True)

# Mostrar todas las tipologias
@app.route('/')
def tipologias():
    cursor.callproc('refrescarTipologias')
    for result in cursor.stored_results():
        tipologias = result.fetchall()
    return render_template('index.html', tipologias=tipologias)

# Agregar tipologia
@app.route('/add_tipologia', methods=['POST'])
def add_tipologia():
    estado = int(request.form['estado'])
    razon = request.form['razon']
    cursor.callproc('agregarTipologia', (estado, razon))
    db.commit()
    return redirect('/')

# Editar tipologia
@app.route('/edit_tipologia/<int:id>', methods=['GET', 'POST'])
def edit_tipologia(id):
    if request.method == 'POST':
        estado = int(request.form['estado'])
        razon = request.form['razon']
        cursor.callproc('actualizarTipologia', (estado, razon, id))
        db.commit()
        return redirect('/')
    else:
        cursor.execute("SELECT * FROM tipologias WHERE id=%s", (id,))
        tipologia = cursor.fetchone()
        return render_template('edit.html', tipologia=tipologia)

# Eliminar tipologia
@app.route('/delete_tipologia/<int:id>')
def delete_tipologia(id):
    cursor.callproc('eliminarTipologia', (id,))
    db.commit()
    return redirect('/')

if __name__ == '__main__':
    app.run(debug=True)