from flask import Flask, render_template, jsonify

app = Flask(__name__)

@app.route('/')
def home():
    """Ruta principal que muestra el mapa"""
    return render_template('index.html')

@app.route('/api/hello')
def hello_world():
    """API endpoint que retorna información para el mapa"""
    return jsonify({
        'message': 'Hola Mundo',
        'coordinates': {
            'lat': 14.6349,  # Coordenadas de Guatemala
            'lng': -90.5069
        },
        'zoom': 10
    })

@app.route('/api/markers')
def get_markers():
    """Retorna marcadores para mostrar en el mapa"""
    markers = [
        {
            'lat': 14.6349,
            'lng': -90.5069,
            'title': 'Hola Mundo',
            'description': '¡Saludos desde Guatemala!'
        },
        {
            'lat': 14.6505,
            'lng': -90.5138,
            'title': 'Ciudad de Guatemala',
            'description': 'Capital de Guatemala'
        }
    ]
    return jsonify(markers)

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)