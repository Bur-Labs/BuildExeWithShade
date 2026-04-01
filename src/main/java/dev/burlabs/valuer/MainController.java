package dev.burlabs.valuer;

import javafx.fxml.FXML;
import javafx.scene.control.Label;
import javafx.scene.control.TextField;

public class MainController {

    @FXML private TextField inputField;
    @FXML private Label resultLabel;

    @FXML
    private void onCalculate() {
        String text = inputField.getText().trim();
        try {
            double value = Double.parseDouble(text);
            double result = value * 1.2; // placeholder logic — замени своей
            resultLabel.setText(String.format("Result: %.2f", result));
        } catch (NumberFormatException e) {
            resultLabel.setText("Please enter a valid number.");
        }
    }

    @FXML
    private void onClear() {
        inputField.clear();
        resultLabel.setText("");
    }
}
