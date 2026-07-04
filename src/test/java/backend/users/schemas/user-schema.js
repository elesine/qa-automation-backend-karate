function fn() {
  return {
    usuario: {
      nome: '#string',
      email: '#string',
      password: '#string',
      administrador: '#string',
      _id: '#regex [A-Za-z0-9]{16}'
    },

    respuestaCreacion: {
      message: '#string',
      _id: '#regex [A-Za-z0-9]{16}'
    },

    respuestaMensaje: {
      message: '#string'
    },

    listaUsuarios: {
      quantidade: '#number',
      usuarios: '#[]'
    }
  };
}