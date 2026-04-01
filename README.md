# Valuer `v0.1`

Simple JavaFX + FXML desktop app — `dev.burlabs`.

## Structure

```
valuer/
├── src/main/java/dev/burlabs/valuer/
│   ├── Launcher.java        ← entry point (main-class in JAR)
│   ├── App.java             ← JavaFX Application
│   └── MainController.java  ← FXML controller
├── src/main/resources/dev/burlabs/valuer/
│   ├── main.fxml
│   └── styles.css
├── pom.xml
└── package.bat              ← builds .exe via jpackage
```

## Run (dev)

```bash
mvn javafx:run
```

## Build fat JAR

```bash
mvn clean package
# → target/valuer-0.1.jar
```

## Build EXE (Windows)

Requirements: JDK 17+, Maven, [WiX Toolset](https://wixtoolset.org/) (for installer type)

```bat
package.bat
# → dist/Valuer/Valuer.exe
```

For a full installer wizard change `--type app-image` → `--type exe` in `package.bat`.

## Customise

- Logic lives in `MainController.onCalculate()` — replace the placeholder `value * 1.2` with your own.
- UI in `main.fxml`, styles in `styles.css`.
