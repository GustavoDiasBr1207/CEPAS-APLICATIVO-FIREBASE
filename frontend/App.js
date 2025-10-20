// frontend/App.js
// Entry point do aplicativo React Native

import React from 'react';
import { StatusBar } from 'expo-status-bar';
import { StyleSheet, Text, View, Button, Alert } from 'react-native';

// Importa configuração Firebase
import './src/services/firebase';
import { cepasAPI } from './src/services/api';

export default function App() {
  const [status, setStatus] = React.useState('Carregando...');

  // Testa conexão com backend
  const testarConexao = async () => {
    try {
      setStatus('Testando conexão...');
      const response = await cepasAPI.health();
      setStatus(`✅ Conectado! ${response.status}`);
      Alert.alert('Sucesso', 'Conexão com backend OK!');
    } catch (error) {
      setStatus('❌ Erro na conexão');
      Alert.alert('Erro', error.message);
    }
  };

  // Testa listagem de famílias
  const listarFamilias = async () => {
    try {
      setStatus('Buscando famílias...');
      const response = await cepasAPI.familias.listar();
      setStatus(`✅ ${response.data?.length || 0} famílias encontradas`);
      Alert.alert('Sucesso', `${response.data?.length || 0} famílias no banco`);
    } catch (error) {
      setStatus('❌ Erro ao buscar famílias');
      Alert.alert('Erro', error.message);
    }
  };

  return (
    <View style={styles.container}>
      <Text style={styles.title}>🏠 CEPAS Mobile</Text>
      <Text style={styles.subtitle}>Aplicativo Firebase + Oracle</Text>
      
      <Text style={styles.status}>{status}</Text>

      <View style={styles.buttonContainer}>
        <Button 
          title="🔌 Testar Conexão" 
          onPress={testarConexao} 
        />
        
        <View style={styles.spacer} />
        
        <Button 
          title="👨‍👩‍👧‍👦 Listar Famílias" 
          onPress={listarFamilias}
          color="#4CAF50"
        />
      </View>

      <StatusBar style="auto" />
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#f5f5f5',
    alignItems: 'center',
    justifyContent: 'center',
    padding: 20,
  },
  title: {
    fontSize: 32,
    fontWeight: 'bold',
    marginBottom: 10,
  },
  subtitle: {
    fontSize: 16,
    color: '#666',
    marginBottom: 30,
  },
  status: {
    fontSize: 18,
    color: '#333',
    marginBottom: 20,
    textAlign: 'center',
  },
  buttonContainer: {
    width: '100%',
    maxWidth: 300,
  },
  spacer: {
    height: 15,
  },
});
