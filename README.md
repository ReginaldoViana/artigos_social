# Artigos Social - Flutter App

Um aplicativo de mídia social para compartilhamento de artigos e posts, desenvolvido com Flutter. O aplicativo permite que usuários criem, leiam e interajam com posts, incluindo imagens e textos.

## 🌟 Funcionalidades

- **Autenticação**
  - Login com email e senha via Firebase
  - Registro de novos usuários
  - Recuperação de senha

- **Posts**
  - Criação de posts com imagens
  - Feed de posts com rolagem infinita
  - Visualização detalhada de posts
  - Upload de imagens da galeria ou câmera
  - Comentários em posts

- **Perfil**
  - Visualização e edição de perfil
  - Histórico de posts do usuário
  - Gerenciamento de conta

## Getting Started

### Pré-requisitos

- Flutter SDK (versão mais recente)
- Dart SDK
- Android Studio/VS Code
- Firebase CLI
- Git

### Configuração

1. Clone o repositório:
```bash
git clone https://github.com/seu-usuario/artigos-social.git
cd artigos-social
```

2. Instale as dependências:
```bash
flutter pub get
```

3. Configure o Firebase:
- Crie um projeto no Firebase Console
- Adicione uma aplicação Android/iOS
- Faça download dos arquivos de configuração:
  - `google-services.json` (Android)
  - `GoogleService-Info.plist` (iOS)
- Coloque os arquivos nas pastas apropriadas:
  - Android: `android/app/`
  - iOS: `ios/Runner/`

4. Execute o app:
```bash
flutter run
```

## 🏗 Arquitetura

O projeto segue os princípios da Clean Architecture com uma estrutura modular:

```
lib/
├── core/                    # Componentes centrais e utilitários
│   ├── error/              # Tratamento de erros
│   ├── network/            # Configuração de rede (Dio)
│   └── utils/              # Funções utilitárias
├── data/                   # Camada de dados
│   ├── datasources/        # Fontes de dados (API, local)
│   ├── models/             # Modelos de dados
│   └── repositories/       # Implementação dos repositórios
├── domain/                 # Regras de negócio
│   ├── entities/           # Entidades do domínio
│   ├── repositories/       # Interfaces dos repositórios
│   └── usecases/          # Casos de uso
└── presentation/          # Interface do usuário
    ├── cubit/             # Gerenciamento de estado
    ├── pages/             # Telas do app
    └── widgets/           # Widgets reutilizáveis
```

### Padrões e Tecnologias

- **Clean Architecture**: Para separação de responsabilidades
- **Cubit/Bloc**: Gerenciamento de estado
- **Repository Pattern**: Abstração da fonte de dados
- **Dio**: Cliente HTTP
- **Firebase**: Autenticação e armazenamento
- **Image Picker**: Seleção de imagens
- **Get It**: Injeção de dependência

## 🧪 Testes

O projeto inclui testes unitários, de integração e de widget:

```bash
# Rodar todos os testes
flutter test

# Rodar testes unitários
flutter test test/unit

# Rodar testes de widget
flutter test test/widget

# Rodar testes de integração
flutter test integration_test
```

## 📱 Screenshots

[Aqui serão adicionados screenshots do app]

## 📚 Documentação Adicional

- [Documentação da API](docs/api.md)
- [Guia de Contribuição](CONTRIBUTING.md)
- [Changelog](CHANGELOG.md)

## 🤝 Contribuição

1. Fork o projeto
2. Crie sua feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está licenciado sob a Licença MIT - veja o arquivo [LICENSE](LICENSE) para detalhes.

## ✨ Autor

**Reginaldo Viana**

* Github: [@reginaldoviana](https://github.com/reginaldoviana)
* LinkedIn: [@reginaldoviana](https://linkedin.com/in/reginaldoviana)
```bash
flutter test integration_test
```

### Test Coverage
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
```

## Libraries and Tools

- **Firebase Auth**: User authentication
- **Cloud Firestore**: User profile storage
- **Dio**: HTTP client for API requests
- **flutter_bloc**: State management
- **get_it**: Dependency injection
- **mocktail**: Mocking for tests
- **cached_network_image**: Image caching
- **json_serializable**: JSON serialization

## API Integration

The app uses the JSONPlaceholder API for posts:
- Base URL: https://jsonplaceholder.typicode.com
- Endpoints:
  - GET /posts: Fetch posts list
  - GET /posts/{id}: Fetch single post
  - GET /users/{id}: Fetch user details

## Error Handling

- Network errors are handled with proper user feedback
- Firebase authentication errors are properly mapped to user-friendly messages
- Offline support with error states and retry mechanisms

## Future Improvements

1. **Features**:
   - Add social media authentication
   - Implement post comments and likes
   - Add offline support with local database
   - Add push notifications

2. **Technical**:
   - Implement CI/CD pipeline
   - Add E2E tests
   - Improve error handling
   - Add analytics and crash reporting

## Performance Considerations

- Implemented pagination for posts list
- Image caching for better performance
- Minimal rebuilds using proper widget structure
- Memory efficient list views

## Contributing

1. Fork the repository
2. Create your feature branch
3. Commit your changes
4. Push to the branch
5. Create a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details

## Contact

For any queries regarding this project, please contact:
[Your Contact Information]
