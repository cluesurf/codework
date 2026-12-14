// Generate HTML API reference docs with Dokka: ./gradlew dokkaGeneratePublicationHtml

/**
 * Adds a percentage tax rate to a base price.
 *
 * @param price Base price before tax.
 * @param rate Tax rate as a decimal fraction (for example `0.08`).
 * @return Total price including tax.
 */
fun addTax(price: Double, rate: Double): Double = price * (1.0 + rate)

fun main() {
    println(addTax(100.0, 0.08))
}
