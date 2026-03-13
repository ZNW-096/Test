#!/usr/bin/env bash
set -euo pipefail

# Run this from the Flutter project root

# 1) Base architecture directories
mkdir -p lib/core
mkdir -p lib/services
mkdir -p lib/models
mkdir -p lib/features

# 2) Feature-based structure
mkdir -p lib/features/home/{data,domain,presentation/screens}
mkdir -p lib/features/check_in/{data,domain,presentation/screens}
mkdir -p lib/features/finish_class/{data,domain,presentation/screens}

# 3) Placeholder main screen files
touch lib/features/home/presentation/screens/home_screen.dart
touch lib/features/check_in/presentation/screens/check_in_screen.dart
touch lib/features/finish_class/presentation/screens/finish_class_screen.dart

# 4) Keep otherwise-empty directories tracked (optional)
touch lib/core/.gitkeep
touch lib/services/.gitkeep
touch lib/models/.gitkeep
touch lib/features/home/data/.gitkeep
touch lib/features/home/domain/.gitkeep
touch lib/features/check_in/data/.gitkeep
touch lib/features/check_in/domain/.gitkeep
touch lib/features/finish_class/data/.gitkeep
touch lib/features/finish_class/domain/.gitkeep

echo "Flutter feature-based folder structure created successfully."
