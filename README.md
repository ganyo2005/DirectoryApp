# User Directory App



---

##  Flutter Version

- **Flutter:** 3.41.2
- **Dart:** (Run `flutter --version` to view your installed Dart version)

---

##  Setup Instructions

### 1. Clone the repository

```bash
git clone https://github.com/ganyo2005/DirectoryApp
```

### 2. Navigate to the project directory

```bash
cd user-directory-app
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run the application

Start an Android emulator (or connect a physical device), then run:

```bash
flutter run
```

---

##  Packages Used

| Package | Purpose |
|---------|---------|
| `provider` | State management |
| `http` | Fetching data from the  API |

---

##  Project Structure

```text
lib/
├── models/
├── providers/
├── utils/
├── screen/
├── services/
├── widgets/
└── main.dart

```

---

## Assumptions Made During Development

- An active internet connection is required to retrieve user data.
- The search functionality is **case-insensitive**.
- Users with an empty **website** field are filtered out before being displayed.
- The application assumes the API response follows the structure provided by **JSONPlaceholder**.
- Since the API returns a small dataset (10 users), all users are loaded in a single request instead of implementing pagination.

---


**Ganyo Nicholas**

Flutter Developer