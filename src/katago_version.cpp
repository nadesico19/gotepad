// SPDX-FileCopyrightText: 2026 Chin Ako <nadesico19@gmail.com>
// SPDX-License-Identifier: MIT

#include "main.h"

#include <sstream>

std::string Version::getKataGoVersion() {
#ifdef GOTEPAD_IOS_METAL
  return "1.19.0";
#else
  return "1.17.1";
#endif
}

std::string Version::getKataGoVersionForHelp() { return "KataGo v" + getKataGoVersion(); }

std::string Version::getKataGoVersionFullInfo() {
  std::ostringstream output{};
  output << getKataGoVersionForHelp() << '\n';
  output << "Git revision: " << getGitRevision() << '\n';
#ifdef GOTEPAD_IOS_METAL
  output << "Using Metal GPU backend\n";
#else
  output << "Using Eigen(CPU) backend\n";
#endif
  return output.str();
}

std::string Version::getGitRevision() { return "embedded-v" + getKataGoVersion(); }

std::string Version::getGitRevisionWithBackend() {
#ifdef GOTEPAD_IOS_METAL
  return getGitRevision() + "-metal";
#else
  return getGitRevision() + "-eigen";
#endif
}
