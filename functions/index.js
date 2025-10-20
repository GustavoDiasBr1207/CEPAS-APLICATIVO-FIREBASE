// functions/index.js
// Entry point para Firebase Functions
// Este arquivo expõe seu backend Express como Cloud Function

const functions = require('firebase-functions');
const admin = require('firebase-admin');
const express = require('express');
const cors = require('cors');

// Importar rotas do backend existente
const apiRoutes = require('../backend/routes/apiRoutes');

// Inicializa Oracle (importa para executar configuração do pool)
require('../backend/oracle');

// Inicializa Firebase Admin SDK
admin.initializeApp();

// Cria app Express
const app = express();

// Middlewares
app.use(cors({ origin: true })); // Permite todas origens (ajustar em produção)
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// ============================================
// Middleware de Autenticação Firebase
// ============================================
const authenticateFirebase = async (req, res, next) => {
    try {
        const authHeader = req.headers.authorization;
        
        if (authHeader && authHeader.startsWith('Bearer ')) {
            const token = authHeader.split('Bearer ')[1];
            
            try {
                // Verifica token Firebase
                const decodedToken = await admin.auth().verifyIdToken(token);
                
                // Adiciona usuário ao request
                req.user = {
                    uid: decodedToken.uid,
                    email: decodedToken.email,
                    name: decodedToken.name || decodedToken.email
                };
                
                // Passa email para header x-user (usado pelo backend)
                req.headers['x-user'] = decodedToken.email || decodedToken.uid;
                
                console.log('✅ Usuário autenticado:', req.user.email);
            } catch (error) {
                console.error('❌ Token inválido:', error.message);
                // Continua sem autenticação (rotas públicas podem funcionar)
            }
        }
        
        next();
    } catch (error) {
        console.error('❌ Erro no middleware de autenticação:', error);
        next();
    }
};

// ============================================
// Health Check
// ============================================
app.get('/health', (req, res) => {
    res.json({ 
        status: 'ok', 
        timestamp: new Date().toISOString(),
        service: 'CEPAS Firebase Functions',
        version: '1.0.0'
    });
});

// ============================================
// Rotas do Backend (reutilizando código existente)
// ============================================
app.use('/api', authenticateFirebase, apiRoutes);

// ============================================
// Tratamento de Erros Global
// ============================================
app.use((error, req, res, next) => {
    console.error('❌ Erro não tratado:', error);
    res.status(500).json({
        success: false,
        message: 'Erro interno do servidor',
        error: error.message,
        timestamp: new Date().toISOString()
    });
});

// ============================================
// Exportar como Cloud Function
// ============================================
exports.api = functions
    .region('us-central1') // Região padrão (pode mudar)
    .runWith({
        timeoutSeconds: 540,  // 9 minutos (máximo)
        memory: '2GB',        // Memória (Oracle precisa de mais)
        minInstances: 0,      // Cold start permitido (economiza)
        maxInstances: 10      // Máximo de instâncias simultâneas
    })
    .https.onRequest(app);

// ============================================
// Função para testar conexão Oracle (opcional)
// ============================================
exports.testOracle = functions
    .region('us-central1')
    .https.onRequest(async (req, res) => {
        try {
            const { checkDbConnection } = require('../backend/oracle');
            const isConnected = await checkDbConnection();
            
            res.json({
                success: isConnected,
                message: isConnected 
                    ? 'Conexão Oracle OK' 
                    : 'Falha na conexão Oracle',
                timestamp: new Date().toISOString()
            });
        } catch (error) {
            res.status(500).json({
                success: false,
                error: error.message
            });
        }
    });

console.log('🚀 Firebase Functions carregadas com sucesso');
