const express = require('express');
const oracledb = require('oracledb');
const cors = require('cors');

const app = express();

app.use(cors());
app.use(express.json());

// Configuracion de Oracle Cloud
const config = {
    user: 'ADMIN',
    password: process.env.ORACLE_PASSWORD,
    connectString: 'bibliotecacentral_low',
    configDir: process.env.WALLET_DIR,
    walletLocation: process.env.WALLET_DIR,
    walletPassword: process.env.WALLET_PASSWORD
};

// Consultar datos de Oracle
async function consultar(sql, parametros = []) {
    const conexion = await oracledb.getConnection(config);

    try {
        const resultado = await conexion.execute(
            sql,
            parametros,
            { outFormat: oracledb.OUT_FORMAT_OBJECT }
        );

        return resultado.rows;
    } finally {
        await conexion.close();
    }
}

// Comprobar conexion
app.get('/api/oracle/estado', async (req, res) => {
    try {
        await consultar('SELECT 1 FROM DUAL');
        res.json({ mensaje: 'Oracle conectado correctamente' });
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// Consultar usuarios
app.get('/api/oracle/usuarios', async (req, res) => {
    try {
        res.json(await consultar('SELECT * FROM usuario'));
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// Consultar libros
app.get('/api/oracle/libros', async (req, res) => {
    try {
        res.json(await consultar('SELECT * FROM libro'));
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// Consultar prestamos y multas
app.get('/api/oracle/prestamos', async (req, res) => {
    try {
        res.json(await consultar(`
            SELECT p.*,
            pkg_biblioteca.obtener_multa(p.id_prestamo) AS multa
            FROM prestamo p
        `));
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// Registrar prestamo mediante PL/SQL
app.post('/api/oracle/prestamos', async (req, res) => {
    let conexion;

    try {
        const { id_usuario, id_libro } = req.body;

        if (!Number.isInteger(id_usuario) ||
            !Number.isInteger(id_libro)) {
            return res.status(400).json({
                error: 'Los ID deben ser numeros enteros'
            });
        }

        conexion = await oracledb.getConnection(config);

        await conexion.execute(
            `BEGIN
                pkg_biblioteca.crear_prestamo(
                    :usuario, :libro
                );
            END;`,
            {
                usuario: id_usuario,
                libro: id_libro
            },
            { autoCommit: true }
        );

        res.status(201).json({
            mensaje: 'Prestamo registrado correctamente'
        });

    } catch (error) {
        const estado = error.errorNum === 20002 ? 409 :
                       error.errorNum === 20001 ? 404 : 500;

        res.status(estado).json({ error: error.message });
    } finally {
        if (conexion) await conexion.close();
    }
});

// Iniciar microservicio
app.listen(3001, () => {
    console.log('Microservicio Oracle en puerto 3001');
});