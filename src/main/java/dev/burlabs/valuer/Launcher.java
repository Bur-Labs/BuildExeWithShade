package dev.burlabs.valuer;

/**
 * Launcher — отдельный класс-точка входа.
 * Нужен для fat-JAR: если main-класс наследует Application,
 * некоторые загрузчики не находят JavaFX. Этот класс делегирует
 * запуск в App, обходя ограничение.
 */
public class Launcher {
    public static void main(String[] args) {
        App.main(args);
    }
}
