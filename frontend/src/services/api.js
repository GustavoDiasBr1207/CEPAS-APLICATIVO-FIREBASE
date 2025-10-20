// frontend/src/services/api.js
// Serviço centralizado para comunicação com Firebase Functions

import { getFunctions, httpsCallable } from 'firebase/functions';
import { getAuth } from 'firebase/auth';

// Inicializa Firebase Functions
const functions = getFunctions();

// URL base das functions (ajustar após deploy)
// Local: http://127.0.0.1:5001/cepas-app-firebase/us-central1/api
// Produção: https://us-central1-cepas-app-firebase.cloudfunctions.net/api

/**
 * Função auxiliar para fazer requisições HTTP às Cloud Functions
 */
async function callFunction(method, path, body = null) {
    try {
        // Pega token de autenticação do usuário atual
        const auth = getAuth();
        const user = auth.currentUser;
        let token = null;

        if (user) {
            token = await user.getIdToken();
        }

        // Chama a function
        const apiFunction = httpsCallable(functions, 'api');
        
        const response = await apiFunction({
            method,
            path,
            body,
            headers: {
                ...(token && { Authorization: `Bearer ${token}` })
            }
        });

        return response.data;
    } catch (error) {
        console.error('Erro na requisição:', error);
        throw error;
    }
}

/**
 * API do CEPAS - Endpoints organizados
 */
export const cepasAPI = {
    // ========================================
    // AUTENTICAÇÃO
    // ========================================
    auth: {
        login: async (username, password) => {
            return callFunction('POST', '/api/login', { username, password });
        }
    },

    // ========================================
    // FAMÍLIAS
    // ========================================
    familias: {
        // Criar família completa (com membros, endereço, etc)
        criarCompleta: async (dadosCompletos) => {
            return callFunction('POST', '/api/familia-completa', dadosCompletos);
        },

        // Listar todas famílias
        listar: async () => {
            return callFunction('GET', '/api/familias');
        },

        // Buscar família específica por ID
        buscar: async (id) => {
            return callFunction('GET', `/api/familia/${id}`);
        },

        // Atualizar família
        atualizar: async (id, dados) => {
            return callFunction('PUT', `/api/familia/${id}`, dados);
        },

        // Deletar família
        deletar: async (id) => {
            return callFunction('DELETE', `/api/familia/${id}`);
        }
    },

    // ========================================
    // CRUD GENÉRICO (Tabelas individuais)
    // ========================================
    dados: {
        // Listar registros de uma tabela
        listar: async (tableName) => {
            return callFunction('GET', `/api/dados/${tableName}`);
        },

        // Buscar registro específico
        buscar: async (tableName, id) => {
            return callFunction('GET', `/api/dados/${tableName}?id=${id}`);
        },

        // Criar novo registro
        criar: async (tableName, dados) => {
            return callFunction('POST', `/api/dados/${tableName}`, dados);
        },

        // Atualizar registro
        atualizar: async (tableName, id, dados) => {
            return callFunction('PUT', `/api/dados/${tableName}/${id}`, dados);
        },

        // Deletar registro
        deletar: async (tableName, id) => {
            return callFunction('DELETE', `/api/dados/${tableName}/${id}`);
        }
    },

    // ========================================
    // MEMBROS
    // ========================================
    membros: {
        listar: async () => {
            return callFunction('GET', '/api/dados/Membro');
        },

        buscar: async (id) => {
            return callFunction('GET', `/api/dados/Membro?id=${id}`);
        },

        criar: async (dados) => {
            return callFunction('POST', '/api/dados/Membro', dados);
        },

        atualizar: async (id, dados) => {
            return callFunction('PUT', `/api/dados/Membro/${id}`, dados);
        },

        deletar: async (id) => {
            return callFunction('DELETE', `/api/dados/Membro/${id}`);
        }
    },

    // ========================================
    // ÁREAS
    // ========================================
    areas: {
        listar: async () => {
            return callFunction('GET', '/api/dados/Area');
        },

        buscar: async (id) => {
            return callFunction('GET', `/api/dados/Area?id=${id}`);
        },

        criar: async (dados) => {
            return callFunction('POST', '/api/dados/Area', dados);
        }
    },

    // ========================================
    // MONITORES
    // ========================================
    monitores: {
        listar: async () => {
            return callFunction('GET', '/api/dados/Monitor');
        },

        buscar: async (id) => {
            return callFunction('GET', `/api/dados/Monitor?id=${id}`);
        },

        criar: async (dados) => {
            return callFunction('POST', '/api/dados/Monitor', dados);
        }
    },

    // ========================================
    // HEALTH CHECK
    // ========================================
    health: async () => {
        return callFunction('GET', '/health');
    }
};

export default cepasAPI;
