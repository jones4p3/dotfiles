# Android SDK, Java 17 und Maestro (App-Entwicklung).
# Jeder Teil wird nur gesetzt, wenn er auf dieser Maschine installiert ist.

# Android SDK: macOS legt es unter ~/Library ab, Linux unter ~/Android
for sdk in "$HOME/Library/Android/sdk" "$HOME/Android/Sdk"; do
  if [[ -d $sdk ]]; then
    export ANDROID_HOME=$sdk
    path+=($ANDROID_HOME/emulator $ANDROID_HOME/platform-tools)
    break
  fi
done
unset sdk

# Java 17 (macOS): nimmt das installierte JDK 17, egal von welchem Anbieter
# und ohne feste Unterversion im Pfad.
jdk=(/Library/Java/JavaVirtualMachines/*-17*.jdk/Contents/Home(N))
(( $#jdk )) && export JAVA_HOME=$jdk[1]
unset jdk

# Maestro (UI-Tests)
[[ -d $HOME/.maestro/bin ]] && path+=($HOME/.maestro/bin)
return 0
