function fn() {
  var env = karate.env || 'qa';

  var config = {
    env: env,
    baseUrl: ''
  };

  if (env === 'dev') {
    config.baseUrl = 'https://dev.miapp.com';
  } else if (env === 'qa') {
    config.baseUrl = 'https://serverest.dev';
  } else if (env === 'prod') {
    config.baseUrl = 'https://miapp.com';
  } else {
    karate.log('Ambiente no reconocido:', env, '- se usara QA');
    config.baseUrl = 'https://serverest.dev';
  }

  karate.log('Ejecutando pruebas en ambiente:', config.env);
  karate.log('Base URL:', config.baseUrl);

  return config;
}