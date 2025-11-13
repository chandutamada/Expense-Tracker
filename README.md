# Expense Tracker Pro

A comprehensive personal expense tracking application built with Flutter, featuring category-wise spending analysis, budget management, and visual analytics.

## Features

### Core Functionality
- **Expense Management**: Add, edit, and delete expenses with categories
- **Category Management**: Predefined categories (Food, Transport, Entertainment, Shopping, Bills, etc.)
- **Budget Tracking**: Set monthly and category-specific budgets with alerts
- **Visual Analytics**: Charts and graphs showing spending patterns
- **Data Persistence**: Local SQLite database for offline storage

### Advanced Features
- **Authentication**: Email/password login with form validation
- **Filtering & Search**: Filter expenses by date range and category
- **Budget Alerts**: Notifications when approaching or exceeding budget limits
- **Export Capabilities**: Export expense data (planned)
- **Dark Mode Support**: Theme switching capability

## Technical Architecture

### State Management
- **MobX**: Reactive state management for all app data
- **Stores**: Separate stores for expenses, categories, authentication, and budgets
- **Observable Data**: Real-time UI updates with reactive programming

### Data Layer
- **SQLite**: Local database for data persistence
- **Models**: Well-structured data models for all entities
- **Services**: Database service for CRUD operations

### UI Components
- **Reusable Widgets**: CustomTextField, ExpenseCard, CategoryChip, DateRangePicker
- **Material Design**: Modern Material Design 3 implementation
- **Responsive Design**: Adaptive layouts for different screen sizes
- **Charts**: Interactive charts using fl_chart library

## Screens
<img width="422" height="843" alt="image" src="https://github.com/user-attachments/assets/4aea3f9e-3cd3-4e3d-8c7d-3256c4272c1a" />
<img width="426" height="861" alt="image" src="https://github.com/user-attachments/assets/eec5a60f-72fc-4193-9999-3d882b52c1c8" />
<img width="428" height="859" alt="image" src="https://github.com/user-attachments/assets/8d19c777-3eaf-42ad-99b8-6cd0acbf598b" />
<img width="427" height="851" alt="image" src="https://github.com/user-attachments/assets/7fc46fa6-2077-4f30-aade-37ba613e28c1" />
<img width="426" height="880" alt="image" src="https://github.com/user-attachments/assets/a378502d-b304-4898-a2ea-33bfdf149723" />



## Project Structure

```
lib/
├── constants/          # App constants and configuration
├── models/            # Data models (Expense, Category, User, Budget)
├── stores/            # MobX stores for state management
├── screens/           # UI screens organized by feature
│   ├── auth/         # Authentication screens
│   ├── dashboard/     # Dashboard with analytics
│   ├── expenses/     # Expense management
│   ├── budget/       # Budget management
│   ├── profile/      # User profile
│   └── main/         # Main navigation
├── services/          # Business logic and data services
├── theme/            # App theming and styling
├── utils/            # Utility functions
└── widgets/          # Reusable UI components
```

## Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd expense_tracker_pro
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate MobX files**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Run the application**
   ```bash
   flutter run
   ```

### Testing

Run the test suite:
```bash
flutter test
```

## Key Dependencies

- **mobx**: State management
- **flutter_mobx**: MobX integration for Flutter
- **sqflite**: Local database
- **fl_chart**: Charts and graphs
- **intl**: Internationalization
- **uuid**: Unique ID generation
- **shared_preferences**: Local storage

## Features Implementation

### Authentication
- Email/password registration and login
- Form validation with error handling
- User session management
- Profile management

### Expense Management
- CRUD operations for expenses
- Category-based organization
- Date-based filtering
- Search functionality
- Receipt attachment support (planned)

### Budget Management
- Monthly budget setting
- Category-specific budgets
- Progress tracking
- Alert system for budget limits
- Visual progress indicators

### Analytics Dashboard
- Monthly spending overview
- Category-wise breakdown
- Budget progress visualization
- Recent expenses list
- Interactive charts

## Testing

The project includes comprehensive testing:

- **Widget Tests**: UI component testing
- **Unit Tests**: Business logic testing
- **Integration Tests**: End-to-end testing (planned)

Run tests:
```bash
flutter test
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests for new functionality
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Future Enhancements

- [ ] Data export (CSV, PDF)
- [ ] Cloud synchronization
- [ ] Receipt scanning with OCR
- [ ] Recurring expense support
- [ ] Multi-currency support
- [ ] Advanced reporting
- [ ] Push notifications
- [ ] Widget support

## Support

For support and questions, please open an issue in the repository.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
