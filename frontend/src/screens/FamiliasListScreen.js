// frontend/src/screens/FamiliasListScreen.js
// Tela de exemplo para listar famílias

import React, { useState, useEffect } from 'react';
import {
  View,
  Text,
  FlatList,
  StyleSheet,
  TouchableOpacity,
  ActivityIndicator,
  RefreshControl,
  Alert
} from 'react-native';
import { cepasAPI } from '../services/api';

export default function FamiliasListScreen({ navigation }) {
  const [familias, setFamilias] = useState([]);
  const [loading, setLoading] = useState(true);
  const [refreshing, setRefreshing] = useState(false);

  // Carregar famílias
  const loadFamilias = async () => {
    try {
      setLoading(true);
      const response = await cepasAPI.familias.listar();
      setFamilias(response.data || []);
    } catch (error) {
      console.error('Erro ao carregar famílias:', error);
      Alert.alert('Erro', 'Não foi possível carregar as famílias');
    } finally {
      setLoading(false);
      setRefreshing(false);
    }
  };

  // Carregar ao montar componente
  useEffect(() => {
    loadFamilias();
  }, []);

  // Pull to refresh
  const onRefresh = () => {
    setRefreshing(true);
    loadFamilias();
  };

  // Renderizar item da lista
  const renderItem = ({ item }) => (
    <TouchableOpacity
      style={styles.familiaCard}
      onPress={() => navigation.navigate('FamiliaDetail', { id: item.ID_FAMILIA })}
    >
      <View style={styles.cardHeader}>
        <Text style={styles.familiaName}>{item.NOME_FAMILIA}</Text>
        <Text style={styles.familiaId}>#{item.ID_FAMILIA}</Text>
      </View>

      <View style={styles.cardBody}>
        <Text style={styles.infoText}>
          👤 {item.NOME_RESPONSAVEL || 'Não informado'}
        </Text>
        <Text style={styles.infoText}>
          👨‍👩‍👧‍👦 {item.TOTAL_MEMBROS || 0} membros
        </Text>
        <Text style={styles.infoText}>
          📍 {item.ENDERECO_COMPLETO || 'Endereço não informado'}
        </Text>
        <Text style={styles.infoText}>
          📞 {item.CONTATO || 'Sem contato'}
        </Text>
      </View>

      <View style={styles.cardFooter}>
        <Text style={styles.statusBadge}>
          {item.STATUS_CEPAS || '⭕ Sem crianças'}
        </Text>
        <Text style={styles.dateText}>
          {item.CREATED_AT ? new Date(item.CREATED_AT).toLocaleDateString('pt-BR') : ''}
        </Text>
      </View>
    </TouchableOpacity>
  );

  // Loading inicial
  if (loading && !refreshing) {
    return (
      <View style={styles.centerContainer}>
        <ActivityIndicator size="large" color="#4CAF50" />
        <Text style={styles.loadingText}>Carregando famílias...</Text>
      </View>
    );
  }

  // Lista vazia
  if (!loading && familias.length === 0) {
    return (
      <View style={styles.centerContainer}>
        <Text style={styles.emptyText}>📋</Text>
        <Text style={styles.emptyMessage}>Nenhuma família cadastrada</Text>
        <TouchableOpacity style={styles.addButton} onPress={() => navigation.navigate('FamiliaForm')}>
          <Text style={styles.addButtonText}>➕ Cadastrar Família</Text>
        </TouchableOpacity>
      </View>
    );
  }

  return (
    <View style={styles.container}>
      <View style={styles.header}>
        <Text style={styles.headerTitle}>👨‍👩‍👧‍👦 Famílias CEPAS</Text>
        <Text style={styles.headerSubtitle}>{familias.length} família(s) cadastrada(s)</Text>
      </View>

      <FlatList
        data={familias}
        renderItem={renderItem}
        keyExtractor={(item) => item.ID_FAMILIA.toString()}
        contentContainerStyle={styles.listContainer}
        refreshControl={
          <RefreshControl
            refreshing={refreshing}
            onRefresh={onRefresh}
            colors={['#4CAF50']}
          />
        }
      />

      <TouchableOpacity
        style={styles.fab}
        onPress={() => navigation.navigate('FamiliaForm')}
      >
        <Text style={styles.fabText}>+</Text>
      </TouchableOpacity>
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#f5f5f5',
  },
  centerContainer: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    backgroundColor: '#f5f5f5',
    padding: 20,
  },
  header: {
    backgroundColor: '#4CAF50',
    padding: 20,
    paddingTop: 50,
  },
  headerTitle: {
    fontSize: 24,
    fontWeight: 'bold',
    color: '#fff',
  },
  headerSubtitle: {
    fontSize: 14,
    color: '#fff',
    opacity: 0.9,
    marginTop: 5,
  },
  listContainer: {
    padding: 15,
  },
  familiaCard: {
    backgroundColor: '#fff',
    borderRadius: 10,
    padding: 15,
    marginBottom: 15,
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 2 },
    shadowOpacity: 0.1,
    shadowRadius: 4,
    elevation: 3,
  },
  cardHeader: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
    marginBottom: 10,
    borderBottomWidth: 1,
    borderBottomColor: '#eee',
    paddingBottom: 10,
  },
  familiaName: {
    fontSize: 18,
    fontWeight: 'bold',
    color: '#333',
    flex: 1,
  },
  familiaId: {
    fontSize: 12,
    color: '#999',
  },
  cardBody: {
    marginBottom: 10,
  },
  infoText: {
    fontSize: 14,
    color: '#666',
    marginBottom: 5,
  },
  cardFooter: {
    flexDirection: 'row',
    justifyContent: 'space-between',
    alignItems: 'center',
  },
  statusBadge: {
    fontSize: 12,
    color: '#4CAF50',
    fontWeight: '600',
  },
  dateText: {
    fontSize: 12,
    color: '#999',
  },
  loadingText: {
    marginTop: 10,
    fontSize: 16,
    color: '#666',
  },
  emptyText: {
    fontSize: 60,
    marginBottom: 20,
  },
  emptyMessage: {
    fontSize: 18,
    color: '#666',
    marginBottom: 30,
  },
  addButton: {
    backgroundColor: '#4CAF50',
    paddingHorizontal: 30,
    paddingVertical: 15,
    borderRadius: 25,
  },
  addButtonText: {
    color: '#fff',
    fontSize: 16,
    fontWeight: 'bold',
  },
  fab: {
    position: 'absolute',
    right: 20,
    bottom: 20,
    width: 60,
    height: 60,
    borderRadius: 30,
    backgroundColor: '#4CAF50',
    justifyContent: 'center',
    alignItems: 'center',
    shadowColor: '#000',
    shadowOffset: { width: 0, height: 4 },
    shadowOpacity: 0.3,
    shadowRadius: 5,
    elevation: 8,
  },
  fabText: {
    fontSize: 30,
    color: '#fff',
    fontWeight: 'bold',
  },
});
