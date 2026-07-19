# Contributing to Student Marks Management System

Thank you for your interest in contributing! This document provides guidelines and steps for contributing.

## How to Contribute

### 1. Fork the Repository
```bash
git clone https://github.com/Asmit1434/student-marks-management.git
cd student-marks-management
```

### 2. Create a Branch
```bash
git checkout -b feature/your-feature-name
```

### 3. Make Your Changes
- Follow Java naming conventions
- Add Javadoc comments to public methods
- Keep methods under 50 lines

### 4. Test Your Changes
```bash
mvn clean package
mvn cargo:run
```

### 5. Commit Your Changes
```bash
git add .
git commit -m "Add: description of your changes"
```

### 6. Push to Your Fork
```bash
git push origin feature/your-feature-name
```

### 7. Create a Pull Request
- Go to the original repository
- Click "New Pull Request"
- Select your branch
- Add a clear title and description

## Reporting Issues

- Use the GitHub issue tracker
- Include steps to reproduce the issue
- Include expected and actual behavior
- Include Java version and OS

## Code Style

- Follow Java naming conventions
- Use meaningful variable names
- Add Javadoc comments to public methods
- Keep methods under 50 lines

## License

By contributing, you agree that your contributions will be licensed under the MIT License.
