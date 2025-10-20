// frontend/src/services/firebase.js
// Configuração do Firebase SDK

import { initializeApp } from 'firebase/app';
import { getAuth } from 'firebase/auth';
import { getFunctions, connectFunctionsEmulator } from 'firebase/functions';

// Configuração do Firebase (obter do Firebase Console)
// https://console.firebase.google.com/project/SEU-PROJETO/settings/general
const firebaseConfig = {
  apiKey: "SUA_API_KEY",
  authDomain: "cepas-app-firebase.firebaseapp.com",
  projectId: "cepas-app-firebase",
  storageBucket: "cepas-app-firebase.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abcdef123456"
};

// Inicializa Firebase
const app = initializeApp(firebaseConfig);

// Inicializa serviços
const auth = getAuth(app);
const functions = getFunctions(app);

// Conectar ao emulador local (desenvolvimento)
if (__DEV__ || process.env.NODE_ENV === 'development') {
  console.log('🔧 Usando Firebase Emulators');
  connectFunctionsEmulator(functions, 'localhost', 5001);
}

export { app, auth, functions };
